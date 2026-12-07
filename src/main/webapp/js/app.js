/*
 * SkillHub - small UI helpers (plain JavaScript, no libraries).
 *
 * 1. Confirmation dialog : add data-confirm="message" to a <form> or <a>
 *                          optional: data-confirm-title, data-confirm-button, data-confirm-type="primary"
 * 2. Toast messages      : success alerts pop up in the corner and hide after a few seconds
 * 3. Dismissible alerts  : error alerts get a close (x) button
 * 4. Show / hide password: every password field gets a "Show" button
 * 5. Loading buttons     : the submit button is disabled while the form is being sent
 */
document.addEventListener('DOMContentLoaded', function () {

    /* ---------- 1. confirmation dialog ---------- */

    var dialog = document.createElement('dialog');
    dialog.className = 'modal';
    dialog.innerHTML =
        '<div class="modal-icon"></div>' +
        '<h3 class="modal-title"></h3>' +
        '<p class="modal-text"></p>' +
        '<div class="modal-actions">' +
        '  <button type="button" class="btn btn-secondary" data-close>Cancel</button>' +
        '  <button type="button" class="btn modal-ok"></button>' +
        '</div>';
    document.body.appendChild(dialog);

    var okButton = dialog.querySelector('.modal-ok');
    var onConfirm = null;

    function openConfirm(el, action) {
        var type = el.dataset.confirmType || 'danger';
        dialog.querySelector('.modal-icon').className = 'modal-icon modal-icon-' + type;
        dialog.querySelector('.modal-icon').textContent = type === 'danger' ? '!' : '?';
        dialog.querySelector('.modal-title').textContent = el.dataset.confirmTitle || 'Are you sure?';
        dialog.querySelector('.modal-text').textContent = el.dataset.confirm;
        okButton.textContent = el.dataset.confirmButton || 'Confirm';
        okButton.className = 'btn modal-ok ' + (type === 'danger' ? 'btn-danger' : 'btn-primary');
        onConfirm = action;
        dialog.showModal();
        okButton.focus();
    }

    okButton.addEventListener('click', function () {
        dialog.close();
        if (onConfirm) onConfirm();
    });
    dialog.querySelector('[data-close]').addEventListener('click', function () {
        dialog.close();
    });
    // click on the dark background closes the dialog (Esc works by default)
    dialog.addEventListener('click', function (e) {
        if (e.target === dialog) dialog.close();
    });

    document.querySelectorAll('form[data-confirm]').forEach(function (form) {
        form.addEventListener('submit', function (e) {
            e.preventDefault();
            openConfirm(form, function () {
                setLoading(form);
                form.submit(); // form.submit() does not fire the submit event again
            });
        });
    });

    document.querySelectorAll('a[data-confirm]').forEach(function (link) {
        link.addEventListener('click', function (e) {
            e.preventDefault();
            openConfirm(link, function () {
                window.location.href = link.href;
            });
        });
    });

    /* ---------- 2 + 3. toasts and dismissible alerts ---------- */

    var toasts = document.createElement('div');
    toasts.className = 'toasts';
    document.body.appendChild(toasts);

    function addCloseButton(alert) {
        var close = document.createElement('button');
        close.type = 'button';
        close.className = 'alert-close';
        close.setAttribute('aria-label', 'Close');
        close.innerHTML = '&times;';
        close.addEventListener('click', function () {
            hide(alert);
        });
        alert.appendChild(close);
    }

    function hide(alert) {
        alert.classList.add('is-hiding');
        setTimeout(function () { alert.remove(); }, 250);
    }

    document.querySelectorAll('.app .alert-success').forEach(function (alert) {
        alert.classList.add('toast');
        toasts.appendChild(alert); // move it into the corner
        addCloseButton(alert);
        setTimeout(function () { hide(alert); }, 4000);
    });

    document.querySelectorAll('.alert-error').forEach(addCloseButton);

    /* ---------- 4. show / hide password ---------- */

    document.querySelectorAll('input[type="password"]').forEach(function (input) {
        var wrap = document.createElement('div');
        wrap.className = 'password-wrap';
        input.parentNode.insertBefore(wrap, input);
        wrap.appendChild(input);

        var toggle = document.createElement('button');
        toggle.type = 'button';
        toggle.className = 'password-toggle';
        toggle.textContent = 'Show';
        toggle.addEventListener('click', function () {
            var hidden = input.type === 'password';
            input.type = hidden ? 'text' : 'password';
            toggle.textContent = hidden ? 'Hide' : 'Show';
            input.focus();
        });
        wrap.appendChild(toggle);
    });

    /* ---------- 5. loading state on submit ---------- */

    function setLoading(form) {
        var button = form.querySelector('button[type="submit"]');
        if (button) {
            button.disabled = true;
            button.classList.add('is-loading');
        }
    }

    document.querySelectorAll('form:not([data-confirm])').forEach(function (form) {
        form.addEventListener('submit', function () {
            setLoading(form);
        });
    });

    // when the user comes back with the browser "Back" button, enable the buttons again
    window.addEventListener('pageshow', function (e) {
        if (e.persisted) {
            document.querySelectorAll('button.is-loading').forEach(function (b) {
                b.disabled = false;
                b.classList.remove('is-loading');
            });
        }
    });
});
