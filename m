Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492084;
	b=pn9sofmnuISDMM4IDKEJPrOTqalleSB/Nrnkud5yRUilx/pfPpHtYGMLBgY/p3PVtBcn
	 ClfvS8fJ+HMYvWV8nBPlOzXH402GgBKxBHsd+MHiE9X311fu2H2b5cS4wbUEPJLKmmgX3
	 hhVTLoQR6pMbk+4SlI9f7ZACyhZ128nfpimJaWJVmJP7ZP/yJxM6Mi11f6Hke6J5uWTrD
	 U6FITFrFkVyTDOGgZwyG/18YcZneZHBPzm8ygrNbtCeKw4qmyp0ArAs2m3qk3N0/4A/jm
	 2LOSOLVngq3Kqusemudb76kjbqDGgVZLxjnEFAswFbwNoz6vdn7GXd4n8po0/eJCj9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UrQqQKDjFqe2J9Z67LVDiauMkG3A7vhSPiBkSAzSUlg=;
	b=udoyEPLpnY93lZ7yqIOOwszWTE0QLL6eOrC3Y7o0lOTxTD1FtOzncLOzromjEILw86eM
	 xmy08tY4W6370zPK07FZ6Qo4i5/ey++6ROjOHGCC+c8BMe4cIIIw4LErd5n/9ec+VgnLv
	 gYLCZbQW5VyCu4WRJH/DwqLtA8hrkot0id2V9wRTIjHrTWDyNLAzkezKVr9cx15ZFRDWB
	 RGzn5l4/7uaacTOCtGvNBJubfrFG1vWPcxAQ8R3xnkRn37BJyZSbVZokZeg/PVCbrCuXh
	 oqZoKjkACQOqfwCpnj+mt/NiOuRFbwh75Tp1SrxKVsUwLFUSYDEUyMEu4xz7PbxufLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0A7WDwRh;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48447606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48447606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0A7WDwRh
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952863b7614so887684685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492083; x=1799096883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UrQqQKDjFqe2J9Z67LVDiauMkG3A7vhSPiBkSAzSUlg=;
        b=0A7WDwRh6+5+k0MAmWJq2mWkZ5ahca4bELkLv+krMJ8R3i8UaWG8uCtQFTc9cqShIa
         o5cOBsEDGqrR4rGXEZX/oKHruHYItAsaI7Xct9Ot7gjDEmHWLI804AOU1cedPZgz93HT
         qqUfQwmFUntsaJijdSRleee9IO0Ogk2hEVuQ2UCI+w1eECzTaRmjJ/hCIknqu/B5fJH0
         hwnN5fcu9ZS7iyUBEgbzFAJZMxwkw+s5svWzhUNHeC6NXZ0L7aS3A+xzRcRE4+5raADi
         +i4Xaq6e5aNdXLyvBm6QJQiabio3QryaXJnieXV5I00HGZM9Q4B0nsDfbSNmbGfp4hNO
         Zg4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492083; x=1799096883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UrQqQKDjFqe2J9Z67LVDiauMkG3A7vhSPiBkSAzSUlg=;
        b=fBov0L+6zO8cpZboKDsY0R5mMyBKFgpVCjfkFo0XH8fy3OETa14AcO/JCoOjMUA+Iu
         HDOBYorM+qy1MgzmoWk8qE6s/AwlYojw0XYSEJBHmLu3YRI2emLr7MvYcTvQKwkz0tz/
         k0Q62q2dNG9D/1Im3xk0BwsVJ63fmBY+26lXJLGi23wSrthcG+14tFviA3AFn3il8uIa
         n9mnEjMDKL+YSI5jvoZfCbGK+THMEVq5zpwwxi1sLkz2oTJZpgoHOudYG0lajtPN4NUa
         2Ad2vnvf7jmHaga+3SPOZpaIsqd/5sC1+D8F48AMCmvXwoTqFnbukLIfkI0Ux9X1HnM0
         y7+w==
X-Gm-Message-State: AB4q+uHmU5T8VLrAL00CA4Jx6mi87kJiy2OAYa48Y5eR1Q9wzgKq4KmL
	QUmbp2pLNfswU2czA021R8oTQuNSBv0IR2VJKK3B8R+SzhMkwWLYr7qQoF9nDZdy
X-Gm-Gg: AZFdTZeqtZhtcunWNPNM06/fxfAuJaD+xsgjRZYKEjbGOfPVap21RYZlEwvriG9Uq1P
	FAEVbfJ6qROvBGD+lSUT5SKEon8BdaeQkt5UrdWzJ6nq1ywp4eml0jpg5C60D2uyRm5vkEOvg6I
	A0v8mjuQ+W3917oafI61w2slGvcQVl0dM/uIpcxzTO7ub5TS4crfPiMUWFUQAUGXiNI77FDOPc0
	R5k29s5FEL0SR8yf8us2A9N+7RwYhTqNx65P9hIFwiYYOhzgdwWWmv4QEu+EgjeZ7Ollxm3NAlR
	RdbVhkFkl6E5VxFNMZu5u+/znXIO6rtC6cxxqdf/T2T+v+xtuf/lxXrYoMVm0rUeHdETkaiemj1
	EEY+BWh/pN2EP0MMNx4UnzdzRiHTXwHOKVNsdO3Pu57DhI3zhyvJEE3CvN0j+spWQ4RX2LIOXU0
	psHpiaYSmjobnthp0RqZ0VskskZDOYUdnELoGEmPfsoBvbjbVxMIrviZwuB7NyJmUfHqdaZbusk
	JEP24Qcig8KjzciLmVgs/w1fmKUV7U/5259+6PBENdvzIq01BRpYVR3s8pGAb893rdUAzXX6UiU
	NQtoTErWSgZlAeBfll5Dkn0xvBxKTTCtYgXLH3RiyLy6AetSQDL0ASwwiACXW59NeP3sgOlLtpI
	PezT78CnGNRbMBMLVSnQv9i0/nxi3nEbOz0xOXaeZz06YYsbEqy8tNGe+6IXkBvlPfYnSmqo8WC
	XYpWUdHZG1JzosAVwqlqlpxTkjrAxEEE4NaFyvS9wicVIPHa2lQLNSfL1Mi2HAn4Cf8jwN
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr4129210785a.66.1798492083212;
        Mon, 28 Dec 2026 13:08:03 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 091/423] unsetfiles: do not look a walked entry up by its pathname again
Date: Mon, 28 Dec 2026 16:00:42 -0500
Message-ID: <20261228210648.3758819-91-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

unsetfiles -r walks a tree by directory descriptor, but reads and
removes the label of each entry by its full pathname.  Every
directory in that name is looked up again, so the owner of a
directory in the tree can replace it by a symbolic link while it is
walked, and unsetfiles then removes the labels of the files that the
link leads to:

    # unsetfiles -r -v /home
    ...
    Removing label of /home/user/tree/bait/salaries.db

with bait by then a link to a directory outside of /home.

Open each entry once with O_PATH and O_NOFOLLOW in the directory
that is being walked, read and remove its label through
/proc/self/fd, and descend through that descriptor.  Without /proc
the pathname is used as before, as in selinux_restorecon(); the
manual page says so.

The test blocks unsetfiles on its output to exchange the directory at
a known point.  It is skipped where the caller cannot set a label or
the file system does not keep it.

Fixes: 0faf3433e872 ("policycoreutils: introduce unsetfiles")
Reference: ANT-2026-8I51YTFK
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   3 +
 policycoreutils/tests/test_unsetfiles_swap.py | 138 ++++++++++++++++++
 policycoreutils/unsetfiles/unsetfiles.1       |   7 +
 policycoreutils/unsetfiles/unsetfiles.c       |  47 +++++-
 4 files changed, 190 insertions(+), 5 deletions(-)
 create mode 100644 policycoreutils/tests/test_unsetfiles_swap.py

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 91ae96a92b25..5aafbfeae707 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -1,6 +1,7 @@
 SUBDIRS = setfiles load_policy newrole run_init secon sestatus semodule setsebool scripts po man hll unsetfiles
 
 PKG_CONFIG ?= pkg-config
+PYTHON ?= python3
 
 LIBSELINUX_LDLIBS := $(shell PKG_CONFIG_PATH="$(PKG_CONFIG_PATH):../libselinux/src" $(PKG_CONFIG) --libs libselinux)
 LIBSEMANAGE_LDLIBS := $(shell PKG_CONFIG_PATH="$(PKG_CONFIG_PATH):../libsemanage/src" $(PKG_CONFIG) --libs libsemanage)
@@ -25,3 +26,5 @@ test:
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_spec_file.sh
 	(cd semodule && $(MAKE) semodule)
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
+	(cd unsetfiles && $(MAKE) unsetfiles)
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(PYTHON) ./tests/test_unsetfiles_swap.py
diff --git a/policycoreutils/tests/test_unsetfiles_swap.py b/policycoreutils/tests/test_unsetfiles_swap.py
new file mode 100644
index 000000000000..e14d56024f67
--- /dev/null
+++ b/policycoreutils/tests/test_unsetfiles_swap.py
@@ -0,0 +1,138 @@
+"""Regression tests for the file tree walk of unsetfiles -r.
+
+unsetfiles -r is typically run by root over trees that contain directories
+owned by other users.  The labels it removes must be those of the entries of
+the directories it has opened, even if one of these directories is replaced
+by a symbolic link while it is being walked.
+"""
+import fcntl
+import os
+import subprocess
+import tempfile
+import unittest
+
+UNSETFILES = os.environ.get("UNSETFILES") or os.path.join(
+    os.path.dirname(os.path.abspath(__file__)), "..", "unsetfiles", "unsetfiles")
+XATTR = "security.selinux"
+LABEL = b"system_u:object_r:unsetfiles_test_t:s0\0"
+F_SETPIPE_SZ = getattr(fcntl, "F_SETPIPE_SZ", 1031)
+
+# The verbose output for the swapped directory must exceed what unsetfiles can
+# write without being read: one pipe buffer (shrunk to a page below) and two
+# stdio buffers.  Each line is longer than 32 bytes.
+ENTRIES = 4096
+
+
+def has_label(path):
+    return XATTR in os.listxattr(path, follow_symlinks=False)
+
+
+def set_label(path):
+    os.setxattr(path, XATTR, LABEL, follow_symlinks=False)
+
+
+class UnsetfilesWalkTests(unittest.TestCase):
+    def setUp(self):
+        if not hasattr(os, "setxattr"):
+            self.skipTest("extended attributes are not supported")
+
+        directory = tempfile.TemporaryDirectory()
+        self.addCleanup(directory.cleanup)
+        self.tree = os.path.join(directory.name, "tree")
+        self.outside = os.path.join(directory.name, "outside")
+        os.mkdir(self.tree)
+        os.mkdir(self.outside)
+
+        # unsetfiles refuses to work while SELinux is enabled.
+        probe = subprocess.run([UNSETFILES, "-n", self.tree],
+                               stdout=subprocess.PIPE, stderr=subprocess.PIPE,
+                               universal_newlines=True)
+        if probe.returncode != 0 and "SELinux enabled system" in probe.stderr:
+            self.skipTest("SELinux is enabled")
+        self.assertEqual(probe.returncode, 0, probe.stderr)
+
+        # Setting labels requires privileges and an xattr capable filesystem.
+        try:
+            set_label(self.tree)
+            set_label(self.outside)
+        except OSError as err:
+            self.skipTest("cannot set %s: %s" % (XATTR, err))
+        # A filesystem can take the label and still not list it.
+        if not (has_label(self.tree) and has_label(self.outside)):
+            self.skipTest("%s is not kept on this filesystem" % XATTR)
+
+    def test_entry_types(self):
+        """Labels of all kinds of entries are removed, links are not followed."""
+        names = ("file", "directory", "directory/file", "fifo", "link")
+        entries = [os.path.join(self.tree, name) for name in names]
+        secret = os.path.join(self.outside, "secret")
+        open(entries[0], "w").close()
+        os.mkdir(entries[1])
+        open(entries[2], "w").close()
+        os.mkfifo(entries[3])
+        os.symlink(self.outside, entries[4])
+        open(secret, "w").close()
+        for path in entries[:4] + [secret]:
+            set_label(path)
+        try:
+            set_label(entries[4])
+        except OSError:
+            # Not all filesystems support labels on symbolic links.
+            pass
+
+        subprocess.check_call([UNSETFILES, "-r", self.tree])
+
+        labelled = [path for path in [self.tree] + entries if has_label(path)]
+        self.assertEqual(labelled, [])
+        self.assertTrue(has_label(self.outside))
+        self.assertTrue(has_label(secret))
+
+    def test_directory_swapped_for_symlink(self):
+        """A directory replaced by a symbolic link while walked is not followed."""
+        if not os.path.isdir("/proc/self/fd"):
+            self.skipTest("/proc is not mounted, files cannot be pinned")
+
+        bait = os.path.join(self.tree, "bait")
+        moved = os.path.join(self.tree, "moved")
+        names = ["entry%04d" % number for number in range(ENTRIES)]
+        os.mkdir(bait)
+        for directory in (bait, self.outside):
+            for name in names:
+                path = os.path.join(directory, name)
+                open(path, "w").close()
+                set_label(path)
+
+        # Let unsetfiles block on its verbose output while it walks bait, so
+        # that the directory can be swapped at a well defined point.
+        rfd, wfd = os.pipe()
+        try:
+            fcntl.fcntl(wfd, F_SETPIPE_SZ, 4096)
+        except OSError:
+            pass
+        walk = subprocess.Popen([UNSETFILES, "-r", "-v", self.tree], stdout=wfd)
+        os.close(wfd)
+        try:
+            # The first output arrives once unsetfiles has opened bait and
+            # handled some of its entries.
+            self.assertNotEqual(os.read(rfd, 1), b"")
+            os.rename(bait, moved)
+            os.symlink(self.outside, bait)
+            self.assertIsNone(walk.poll(), "walk finished before the swap")
+            while os.read(rfd, 65536):
+                pass
+        finally:
+            os.close(rfd)
+            status = walk.wait()
+        self.assertEqual(status, 0)
+
+        stripped = [name for name in names
+                    if not has_label(os.path.join(self.outside, name))]
+        self.assertEqual(len(stripped), 0,
+                         "%d labels outside of the tree were removed" % len(stripped))
+        kept = [name for name in names if has_label(os.path.join(moved, name))]
+        self.assertEqual(len(kept), 0,
+                         "%d labels in the tree were not removed" % len(kept))
+
+
+if __name__ == "__main__":
+    unittest.main()
diff --git a/policycoreutils/unsetfiles/unsetfiles.1 b/policycoreutils/unsetfiles/unsetfiles.1
index 49d0c821409d..d8c5b3358388 100644
--- a/policycoreutils/unsetfiles/unsetfiles.1
+++ b/policycoreutils/unsetfiles/unsetfiles.1
@@ -14,6 +14,13 @@ cleaning extended file attributes after disabling SELinux.
 .B unsetfiles
 will only work on SELinux disabled systems, since removing file security
 contexts is not supported by SELinux.
+.P
+.B unsetfiles
+accesses the files of a directory tree via file descriptors, so that
+directories replaced by symbolic links while the tree is processed cannot
+redirect it to files outside of the tree.  This requires
+.I /proc
+to be mounted; otherwise files are accessed by their path names.
 
 .SH OPTIONS
 .TP
diff --git a/policycoreutils/unsetfiles/unsetfiles.c b/policycoreutils/unsetfiles/unsetfiles.c
index 41c1f57c243d..131636251613 100644
--- a/policycoreutils/unsetfiles/unsetfiles.c
+++ b/policycoreutils/unsetfiles/unsetfiles.c
@@ -9,6 +9,7 @@
 #include <string.h>
 #include <sys/stat.h>
 #include <sys/types.h>
+#include <sys/vfs.h>
 #include <sys/xattr.h>
 #include <unistd.h>
 
@@ -31,11 +32,40 @@ static void usage(const char *progname)
 static void unset(int atfd, const char *path, const char *fullpath,
 		  bool dry_run, bool recursive, bool verbose, dev_t root_dev)
 {
+	static int have_proc = -1;
+	char procpath[32];
 	ssize_t ret;
-	int fd, rc;
+	int pathfd, fd, rc;
 	DIR *dir;
 
-	ret = lgetxattr(fullpath, XATTR_NAME_SELINUX, NULL, 0);
+	/*
+	 * Pin the entry relative to the directory being walked.  Looking up
+	 * fullpath again would traverse parent directories that might have
+	 * been replaced by symbolic links in the meantime.
+	 */
+	pathfd = openat(atfd, path, O_PATH | O_NOFOLLOW | O_CLOEXEC);
+	if (pathfd < 0) {
+		fprintf(stderr, "Failed to open %s:  %m\n", fullpath);
+		return;
+	}
+
+	/*
+	 * The xattr system calls do not accept O_PATH descriptors, so access
+	 * the pinned entry via /proc/self/fd if /proc is mounted, like
+	 * selinux_restorecon(3), and keep using the path name otherwise.
+	 */
+	if (have_proc < 0) {
+		struct statfs sfs;
+
+		have_proc = statfs("/proc", &sfs) == 0 &&
+			    sfs.f_type == PROC_SUPER_MAGIC;
+	}
+	snprintf(procpath, sizeof(procpath), "/proc/self/fd/%d", pathfd);
+
+	if (have_proc)
+		ret = getxattr(procpath, XATTR_NAME_SELINUX, NULL, 0);
+	else
+		ret = lgetxattr(fullpath, XATTR_NAME_SELINUX, NULL, 0);
 	if (ret <= 0) {
 		if (errno != ENODATA && errno != ENOTSUP)
 			fprintf(stderr,
@@ -51,7 +81,10 @@ static void unset(int atfd, const char *path, const char *fullpath,
 			if (verbose)
 				printf("Removing label of %s\n", fullpath);
 
-			rc = lremovexattr(fullpath, XATTR_NAME_SELINUX);
+			if (have_proc)
+				rc = removexattr(procpath, XATTR_NAME_SELINUX);
+			else
+				rc = lremovexattr(fullpath, XATTR_NAME_SELINUX);
 			if (rc < 0)
 				fprintf(stderr,
 					"Failed to remove SELinux label of %s:  %m\n",
@@ -59,16 +92,20 @@ static void unset(int atfd, const char *path, const char *fullpath,
 		}
 	}
 
-	if (!recursive)
+	if (!recursive) {
+		close(pathfd);
 		return;
+	}
 
-	fd = openat(atfd, path,
+	fd = openat(pathfd, ".",
 		    O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
 	if (fd < 0) {
 		if (errno != ENOTDIR)
 			fprintf(stderr, "Failed to open %s:  %m\n", fullpath);
+		close(pathfd);
 		return;
 	}
+	close(pathfd);
 
 	if (root_dev != (dev_t)-1) {
 		struct stat sb;
-- 
2.56.1

