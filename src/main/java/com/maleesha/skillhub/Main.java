package com.maleesha.skillhub;

import org.apache.catalina.Context;
import org.apache.catalina.WebResourceRoot;
import org.apache.catalina.startup.Tomcat;
import org.apache.catalina.webresources.DirResourceSet;
import org.apache.catalina.webresources.StandardRoot;

import java.io.File;

/**
 * Starts SkillHub on an embedded Tomcat 10.1 so it can be run directly from IntelliJ.
 * Run this class, then open http://localhost:8080/SkillHub/
 *
 * (For the final submission the app is still packaged as SkillHub.war and deployed to Tomcat.)
 */
public class Main {

    public static void main(String[] args) throws Exception {
        Tomcat tomcat = new Tomcat();
        tomcat.setPort(Integer.getInteger("port", 8080)); // default 8080, change with -Dport=xxxx
        tomcat.setBaseDir(new File("target/tomcat").getAbsolutePath());
        tomcat.getConnector(); // creates the default HTTP connector

        // web content (JSPs, CSS, WEB-INF/web.xml)
        String webappDir = new File("src/main/webapp").getAbsolutePath();
        Context context = tomcat.addWebapp("/SkillHub", webappDir);

        // compiled servlets, filters and listeners
        WebResourceRoot resources = new StandardRoot(context);
        resources.addPreResources(new DirResourceSet(resources, "/WEB-INF/classes",
                new File("target/classes").getAbsolutePath(), "/"));
        context.setResources(resources);

        tomcat.start();
        System.out.println("SkillHub is running at http://localhost:" + tomcat.getConnector().getPort() + "/SkillHub/");
        tomcat.getServer().await();
    }
}
