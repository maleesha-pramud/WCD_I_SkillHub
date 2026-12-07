// Small helper that drives headless Microsoft Edge through the Chrome DevTools Protocol.
// Usage:
//   node cdp.mjs shots <outDir>          -> takes screenshots of the running app (port 8081)
//   node cdp.mjs pdf <in.html> <out.pdf> -> prints an HTML file to PDF
import { spawn } from "node:child_process";
import { writeFileSync, mkdirSync } from "node:fs";
import { pathToFileURL } from "node:url";
import { tmpdir } from "node:os";
import { join, resolve } from "node:path";

const EDGE = "C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe";
const PORT = 9333;
const BASE = "http://localhost:8081/SkillHub";
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

const profile = join(tmpdir(), "skillhub-report-edge");
const edge = spawn(EDGE, [
  "--headless=new", `--remote-debugging-port=${PORT}`, `--user-data-dir=${profile}`,
  "--no-first-run", "--disable-gpu", "--hide-scrollbars", "about:blank",
], { stdio: "ignore" });

async function pageSocket() {
  for (let i = 0; i < 50; i++) {
    try {
      const list = await (await fetch(`http://127.0.0.1:${PORT}/json/list`)).json();
      const page = list.find((t) => t.type === "page");
      if (page) return page.webSocketDebuggerUrl;
    } catch { /* not ready yet */ }
    await sleep(200);
  }
  throw new Error("Edge did not start");
}

const ws = new WebSocket(await pageSocket());
await new Promise((r) => ws.addEventListener("open", r, { once: true }));
let nextId = 1;
const waiting = new Map();
const listeners = [];
ws.addEventListener("message", (e) => {
  const msg = JSON.parse(e.data);
  if (msg.id && waiting.has(msg.id)) {
    const { ok, fail } = waiting.get(msg.id);
    waiting.delete(msg.id);
    msg.error ? fail(new Error(msg.error.message)) : ok(msg.result);
  } else if (msg.method) {
    listeners.forEach((l) => l(msg));
  }
});
const send = (method, params = {}) => new Promise((ok, fail) => {
  const id = nextId++;
  waiting.set(id, { ok, fail });
  ws.send(JSON.stringify({ id, method, params }));
});
const loaded = () => new Promise((r) => {
  const l = (m) => { if (m.method === "Page.loadEventFired") { listeners.splice(listeners.indexOf(l), 1); r(); } };
  listeners.push(l);
});
const js = async (expr) => (await send("Runtime.evaluate", { expression: expr, awaitPromise: true })).result.value;

async function go(url) {
  const done = loaded();
  await send("Page.navigate", { url });
  await done;
  await sleep(400);
}
async function submit(expr) { // run JS that submits a form, then wait for the next page
  const done = loaded();
  await js(expr);
  await done;
  await sleep(400);
}
async function shot(dir, name) {
  const { data } = await send("Page.captureScreenshot", { format: "png" });
  writeFileSync(join(dir, name + ".png"), Buffer.from(data, "base64"));
  console.log("saved", name);
}
const fill = (sel, val) => `document.querySelector(${JSON.stringify(sel)}).value=${JSON.stringify(val)};`;
const login = (u, p) => fill("[name=username]", u) + fill("[name=password]", p) +
  "document.querySelector('form').submit();";

await send("Page.enable");
await send("Runtime.enable");

const [mode, a, b] = process.argv.slice(2);
try {
  if (mode === "shots") {
    const dir = resolve(a);
    mkdirSync(dir, { recursive: true });
    await send("Emulation.setDeviceMetricsOverride", { width: 1280, height: 760, deviceScaleFactor: 1, mobile: false });

    await go(BASE + "/"); await shot(dir, "01-home");
    await go(BASE + "/register");
    await submit(fill("[name=fullName]", "Saman <script>") + fill("[name=username]", "new user") +
      fill("[name=email]", "abc") + fill("[name=password]", "abc123") + fill("[name=confirmPassword]", "abc123") +
      "document.querySelector('form').submit();");
    await shot(dir, "02-register-validation");
    await go(BASE + "/login");
    await submit(login("student1", "wrong"));
    await shot(dir, "03-login-error");

    // student
    await go(BASE + "/login");
    await js(fill("[name=username]", "kamal@gmail.com") + fill("[name=password]", "1234"));
    await shot(dir, "04-login-email");
    await submit("document.querySelector('form').submit();");
    await shot(dir, "05-student-dashboard");
    await go(BASE + "/student/courses"); await shot(dir, "06-student-courses");
    await js("document.querySelector('form[data-confirm] button')?.click()");
    await sleep(500); await shot(dir, "07-confirm-dialog");
    await go(BASE + "/admin/dashboard"); await shot(dir, "08-forbidden-403");
    await go(BASE + "/logout"); await shot(dir, "09-logout");
    await go(BASE + "/student/dashboard"); await shot(dir, "10-redirect-to-login");

    // admin
    await go(BASE + "/login");
    await submit(login("admin", "admin123"));
    await shot(dir, "11-admin-dashboard");
    await go(BASE + "/admin/trainers"); await shot(dir, "12-trainers");
    await go(BASE + "/admin/trainers?edit=2"); await shot(dir, "13-trainer-edit");
    await go(BASE + "/admin/courses"); await shot(dir, "14-manage-courses");
    await go(BASE + "/admin/attendance?courseId=1"); await shot(dir, "15-attendance");
    await go(BASE + "/no-such-page"); await shot(dir, "16-not-found-404");
  } else if (mode === "pdf") {
    await go(pathToFileURL(resolve(a)).href);
    await sleep(800);
    const { data } = await send("Page.printToPDF", {
      printBackground: true, preferCSSPageSize: true, generateTaggedPDF: true, generateDocumentOutline: true,
      displayHeaderFooter: true,
      headerTemplate: "<div></div>",
      footerTemplate: '<div style="width:100%;font-size:9px;color:#666;text-align:center;font-family:Arial">' +
        '<span class="pageNumber"></span></div>',
      marginTop: 0.75, marginBottom: 0.75, marginLeft: 0.8, marginRight: 0.8,
    });
    writeFileSync(resolve(b), Buffer.from(data, "base64"));
    console.log("saved", b);
  }
} finally {
  ws.close();
  edge.kill();
}
