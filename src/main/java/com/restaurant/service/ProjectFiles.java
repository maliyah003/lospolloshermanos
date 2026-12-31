package com.restaurant.service;

import java.io.File;
import java.net.URI;

/**
 * Locates the project's data files wherever the project folder lives, so it can be
 * moved between disks. The app runs from somewhere under the project's target/ folder,
 * so we walk up from there to the folder that contains pom.xml.
 */
final class ProjectFiles {
    private static final File ROOT = findRoot();

    private ProjectFiles() {
    }

    static String path(String relativePath) {
        return new File(ROOT, relativePath).getAbsolutePath();
    }

    private static File findRoot() {
        File workingDir = new File("").getAbsoluteFile();
        File root = findProjectAbove(classFile());
        if (root == null) {
            root = findProjectAbove(workingDir);
        }
        // Deployed outside the project (e.g. a standalone Tomcat): use the working directory
        return root != null ? root : workingDir;
    }

    private static File findProjectAbove(File start) {
        for (File dir = start; dir != null; dir = dir.getParentFile()) {
            if (new File(dir, "pom.xml").isFile()) {
                return dir;
            }
        }
        return null;
    }

    private static File classFile() {
        try {
            return new File(URI.create(ProjectFiles.class.getResource("ProjectFiles.class").toString()));
        } catch (IllegalArgumentException e) {
            return null; // Loaded from inside an archive, so there is no plain file
        }
    }
}
