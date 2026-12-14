Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276839;
	b=CAVh0qOlZWE3/E9uVN3UVHCz3V9ZyvZLtHQ6XhgJ3ynsolgK//rMywLAD8ROag0Tq8Ri
	 cvkxL9OMOTm+oqcBMP+9Gwo3c/IoRcyXcu2+5v+e6CRWBlajbavg0PiMlRmfTbkoSqBgo
	 F/n1+dqFv905Yv2PrafP5Fg1BSruYhz+Xp/4o32EJBcdaBxsWslGk9tXbhZ+30TKDM9Q6
	 y3nQOHJI1ga00a7CSOkrPU6qfptikMyembJsHqS3ga1ro3NZfMV8DN7jSXLS1foaG8yli
	 O6vHRWmEWKGqAHzt1PgW6Q9NbzIs0fYsO4/t9+qXQ+XF4tDdStls8MvFEHRVztoqmOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
	b=skeboMGnEptquBmVLGP2mqFUZTNbZBomk/54uq2eNodnjZKh/oVuunKs++f+Kxy6RfaH
	 gylq/Hh9r8fhAHSxeucgovvc7gttamF/leAzERuEuSVzXX4ELXLi+wYgQ5ISHWN31H3l0
	 MOFT5vilKnpouWK7I1aREFELTeRy2UyE6MNe65NAzTaqlL1t9PysZ0f3s4g3m7t32dilE
	 iSRdj96CCfEKQFjLh081KCAABiXB8zovEh/DgxS2OWZzCDrmonB9lbg/K3LH4TxGYg6r9
	 sXTYpjDv48OoSAg02otS4xFj/VysPOTqaAzy6Znl/XMQCvcrKiF8BHVR1RANbo3jhOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFD8GRzP;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAFE606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFD8GRzP
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so38995201cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276837; x=1797881637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
        b=LFD8GRzPBSTa5j3ImqEKzXnMe7Uu65rJ32jQRyDMPWHkwy+Ykg1aHL2ifzuJcvt9Mv
         4ntu8t80e+Io744Mq4VMWmdeE98y6Ybsoy/cTrUi3LAFdZXqQwcQweqZoUymVi1S9TMI
         R6EWJIj+0nDPODji3AE9I5JwRWLekD6jZnuwdkDXnxDq4Hk8xjkNmkvUyYm56qIkT9Rv
         xDYcDiTGpCBb+S1npZdiqpSztEf6/Cel/CnrzEI83xw8LtAjbOJcP+AKEJ7CYJxFtHVI
         9MF6MXwcQxFDbgxhgOElzc6a1EYTyyUFTxOPLRuf/M0B6XZqEU1iH+aqPQj+6Hd7D9Oi
         BP/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276837; x=1797881637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
        b=i1iTa/xow2wiEnpZVtYfzoIamAdhFrwY+TZSG8NdU+RxyFdAShcthyNWwze0L8dx45
         Yu4bt+cT0yYTw90ThtiNMjxEz3M4wl3QzH43Bl7gr49XqF+qqdDIQsv03LQza7Z/pO3U
         RDbG4XEgZDtVVCLEek3kmXqlZ2CCJkZqo/C8FfkypEA5BAcLOXfYckjU14N1UDr2XBH3
         Uw48ZJppgMD4GCDUII26bA6MkhKwPhVrTiqFVReEV8gv0hXONq8YJjh7ItxMXtWJHNLX
         YcSx4DYR53owCm04oTyjl/M1i+L/SRzud9bpFY4vqhxkleJeMskjNUSaRNzGmXgkBi+t
         kCcQ==
X-Gm-Message-State: APuU4Z8nIIQYDoIyEmIBKSFj4G2SnOypFuxuvi+jU9yxzOXzu39xV7gv
	SEhwcLjg6E3tyxlNVxbcPjFfZLWDkl8hJ9qEWl3F6yd5EEfNKlohuwcU92PBW12q
X-Gm-Gg: AZFdTZefwn/pNWwi7FowNsDlBMgFrqL6eCZA/MWurFUyfW+poXuZAH2vVBgnDZTG6vC
	XdodoI76OkBQfZsBU8h7S+1EbbU7C7ELgWwvrqbEHAHxJHo2QHTGQyCdXt3PZkLhal6BMC61dI2
	iV94H0C42kix3Qna5tKM3j+stYqSeZHF3Ujim993ctkKbFUJPXyNhrypcL8LDTPvsKrEzJgFqdl
	BEpaaeTCaSYuysAu3OtqxDF5uPDyiyg0rKIcHvjSm8pIRCewNk/265G+SO8Z/rqeoBtG6+EIt/L
	mJiNOqxhf0OGFEVX8s/IXUYfiJ9456gAC/lUH+FvFaFD3bbLfAm5zJmt+VA0jiUfk85KfWMtLiF
	GFn35Xcn+YXB2soEiCu0jPVnlOHw89pQ00GDU5H9+uaLDxW03bOZiDg6GUcoJsERehwRwMkiW3J
	t/DxosOz2U4lrXiJbNhyvblVK8znRmdCJswzSluvPCFzf3+DIQQT2YUgKAg+Z+jlel51lg9UXWM
	b7F2w9pRIifzhyyevc6uCVA1c5wgczKLk4yaKRkNTW7vlw8eNA8twTflDQiuZhynGm1r2sRuIbU
	tO9CEqnm9vxOgKd+AMn86NN0jSlyDGPi9Pj42K5nUTZ4PNh4SA0mdheermXq44boq0PzJoOCy8I
	PpL2pqn6xbwV5BkRnXHA+wTiwm7KhYocVte1qS/WnMp3yaZTfUau97/49zaBcXwtXxg50prPivf
	9bnVgaL53Vv/TWApHUygAPp86rqlKfwzXqN/zv81I6geIkpV00J076CfhlD4wVo8vYbisZckF5e
	+EeMkcWtsWXztItqiI=
X-Received: by 2002:ac8:7615:0:b0:560:2320:8ab3 with SMTP id d75a77b69052e-56023209307mr49762461cf.3.1797276837332;
        Mon, 14 Dec 2026 11:33:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 13/33] libselinux: keep Python chcon(recursive=True) inside the tree it is given
Date: Mon, 14 Dec 2026 14:32:32 -0500
Message-ID: <20261214193253.234257-13-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

selinux.chcon(path, context, recursive=True) walks the tree with
os.walk() and calls lsetfilecon() on the joined pathnames. os.walk()
checks that a subdirectory is not a symbolic link when it has listed the
parent, but opens it by name later, and lsetfilecon() only refrains from
following the last component of a pathname. A process that can write to
the tree can therefore replace a subdirectory that has been checked but
not yet visited by a symbolic link, and chcon() then sets the context on
everything in the directory that the link points to.

sandbox calls chcon() this way on the -H, -T and -R directories at the
start of every session with mounts. A program of another session that
runs at the same time with the same home or runtime directory and level
can write to it at that time, and so can make the launcher give files of
the user outside of the sandbox the sandbox file context. (Since commit
717463e8d514 ("sandbox/seunshare: run the sandbox in its own PID
namespace"), nothing of a session outlives it, so the sessions must
overlap.) The helper has walked
by pathname since it was added in commit 537721089af4.

Walk with os.fwalk() instead. It opens each directory relative to the
descriptor of its parent and verifies with lstat() and fstat() that it
opened the directory it listed. Name each entry relative to that
descriptor, as /proc/self/fd/<fd>/<name>, so that no directory which the
other process controls is looked up a second time. Like
selinux_restorecon(3) since commit 67bc978bfaf9 ("libselinux:
restorecon: revisit pinning files to avoid TOCTOU issues"), keep using
pathnames when /proc is not mounted, so that callers in such a chroot or
mount namespace continue to work as before.

Unlike os.walk(), os.fwalk() does not descend into a starting point that
is a symbolic link and opens a starting point that is not a directory.
Resolve path first and only walk directories, so that a symbolic link to
a directory is still walked and any other file is still only labeled
itself. One difference remains: a directory argument that cannot be
opened now raises OSError instead of being skipped silently.

Add a test that replaces a directory by a symbolic link in the middle of
the walk and checks that nothing outside of the tree is labeled, along
with tests of the entries labeled in an ordinary tree, with a symbolic
link or a non-directory as argument, and without /proc.

Reference: ANT-2026-NYJ0TZTP
Fixes: 537721089af4 ("Add chcon method to libselinux python bindings")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinuxswig_python.i      |  17 ++-
 libselinux/tests/Makefile                |   1 +
 libselinux/tests/test_chcon_recursive.py | 137 +++++++++++++++++++++++
 3 files changed, 152 insertions(+), 3 deletions(-)
 create mode 100644 libselinux/tests/test_chcon_recursive.py

diff --git a/libselinux/src/selinuxswig_python.i b/libselinux/src/selinuxswig_python.i
index e3f98a49ef0a..0984d5a9f338 100644
--- a/libselinux/src/selinuxswig_python.i
+++ b/libselinux/src/selinuxswig_python.i
@@ -46,10 +46,21 @@ def restorecon(path, recursive=False, verbose=False, force=False, nthreads=1):
     selinux_restorecon_parallel(os.path.expanduser(path), restorecon_flags, nthreads)
 
 def chcon(path, context, recursive=False):
-    """ Set the SELinux context on a given path """
+    """ Set the SELinux context on a given path
+
+    Keyword arguments:
+    recursive -- Also set the context on everything below path, without
+    following symbolic links (default False). Each entry is named relative to
+    the open descriptor of its directory in /proc/self/fd, so that a directory
+    replaced by a symbolic link during the walk does not lead outside of path.
+    Without /proc, pathnames are used as in selinux_restorecon(3).
+    """
     lsetfilecon(path, context)
-    if recursive:
-        for root, dirs, files in os.walk(path):
+    if recursive and os.path.isdir(path):
+        have_proc = os.path.isdir("/proc/self/fd")
+        for root, dirs, files, dirfd in os.fwalk(os.path.realpath(path)):
+            if have_proc:
+                root = "/proc/self/fd/%d" % dirfd
             for name in files + dirs:
                 lsetfilecon(os.path.join(root, name), context)
 
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 38f6ed7c7b40..ea2002143837 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -42,6 +42,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-auxiliary-duplicates ../utils/sefcontext_compile
 	./test-android-specfiles
 	$(PYTHON) test_policy_open.py
+	$(PYTHON) test_chcon_recursive.py
 	./test-regex-tls
 	./test-policy-root-boundary
 	./test-match-limit
diff --git a/libselinux/tests/test_chcon_recursive.py b/libselinux/tests/test_chcon_recursive.py
new file mode 100644
index 000000000000..565980e49a84
--- /dev/null
+++ b/libselinux/tests/test_chcon_recursive.py
@@ -0,0 +1,137 @@
+import ast
+import os
+from pathlib import Path
+import tempfile
+import unittest
+from unittest import mock
+
+
+if os.environ.get("SELINUX_TEST_BINDING"):
+    import selinux
+    chcon = selinux.chcon
+else:
+    # Exercise the exact helper without requiring a built Python extension.
+    source = (Path(__file__).resolve().parents[1] / "src" /
+              "selinuxswig_python.i").read_text()
+    code = source.split("%pythoncode %{", 1)[1].split("%}", 1)[0]
+    function = next(node for node in ast.parse(code).body
+                    if isinstance(node, ast.FunctionDef) and
+                    node.name == "chcon")
+    namespace = {"os": os}
+    exec(compile(ast.Module(body=[function], type_ignores=[]),
+                 "selinuxswig_python.i", "exec"), namespace)
+    chcon = namespace["chcon"]
+
+CONTEXT = "system_u:object_r:test_t:s0"
+
+
+class ChconRecursiveTests(unittest.TestCase):
+    def setUp(self):
+        directory = tempfile.TemporaryDirectory()
+        self.addCleanup(directory.cleanup)
+        self.base = os.path.realpath(directory.name)
+        self.tree = os.path.join(self.base, "tree")
+        self.outside = os.path.join(self.base, "outside")
+        for name in ["tree/a/sub", "tree/b", "outside/dir"]:
+            os.makedirs(os.path.join(self.base, name))
+        for name in ["tree/file", "tree/a/file", "tree/a/sub/file",
+                     "tree/b/file", "outside/file", "outside/dir/file"]:
+            Path(self.base, name).touch()
+
+        # Stand in for lsetfilecon(): record the file each call would label.
+        # Like lsetfilecon(), resolve every component except the last one.
+        self.labelled = []
+        self.requested = []
+        self.on_label = None
+        patcher = mock.patch.dict(chcon.__globals__,
+                                  {"lsetfilecon": self.lsetfilecon})
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def lsetfilecon(self, path, context):
+        self.assertEqual(context, CONTEXT)
+        parent, name = os.path.split(path)
+        target = os.path.join(os.path.realpath(parent), name)
+        os.lstat(target)
+        self.requested.append(path)
+        self.labelled.append(target)
+        if self.on_label:
+            self.on_label(target)
+
+    def paths(self, *names):
+        return sorted(os.path.join(self.base, name) for name in names)
+
+    def test_not_recursive(self):
+        chcon(self.tree, CONTEXT)
+        self.assertEqual(self.labelled, [self.tree])
+
+    def test_recursive(self):
+        os.symlink(self.outside, os.path.join(self.tree, "dirlink"))
+        os.symlink("missing", os.path.join(self.tree, "a", "dangling"))
+        chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled[0], self.tree)
+        self.assertEqual(sorted(self.labelled),
+                         self.paths("tree", "tree/a", "tree/a/dangling",
+                                    "tree/a/file", "tree/a/sub",
+                                    "tree/a/sub/file", "tree/b",
+                                    "tree/b/file", "tree/dirlink",
+                                    "tree/file"))
+
+    def test_recursive_without_proc(self):
+        isdir = os.path.isdir
+
+        def isdir_without_proc(path):
+            return not path.startswith("/proc/") and isdir(path)
+
+        with mock.patch("os.path.isdir", isdir_without_proc):
+            chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(sorted(self.requested),
+                         self.paths("tree", "tree/a", "tree/a/file",
+                                    "tree/a/sub", "tree/a/sub/file",
+                                    "tree/b", "tree/b/file", "tree/file"))
+
+    def test_recursive_symlink_argument(self):
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        chcon(link, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled[0], link)
+        self.assertEqual(sorted(self.labelled),
+                         self.paths("link", "tree/a", "tree/a/file",
+                                    "tree/a/sub", "tree/a/sub/file",
+                                    "tree/b", "tree/b/file", "tree/file"))
+
+    def test_recursive_not_a_directory(self):
+        for name in ["file", "dangling"]:
+            with self.subTest(name=name):
+                path = os.path.join(self.tree, name)
+                if name == "dangling":
+                    os.symlink("missing", path)
+                self.labelled.clear()
+                chcon(path, CONTEXT, recursive=True)
+                self.assertEqual(self.labelled, [path])
+
+    def test_recursive_directory_replaced_by_symlink(self):
+        subdirs = self.paths("tree/a", "tree/b")
+        replaced = []
+
+        def replace_unvisited_directory(target):
+            # The walk has entered the first subdirectory and has already
+            # seen that the other one is a directory: swap that one now.
+            parent = os.path.dirname(target)
+            if replaced or parent not in subdirs:
+                return
+            victim = subdirs[1 - subdirs.index(parent)]
+            os.rename(victim, os.path.join(self.base, "moved"))
+            os.symlink(self.outside, victim)
+            replaced.append(victim)
+
+        self.on_label = replace_unvisited_directory
+        chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(len(replaced), 1)
+        escaped = [path for path in self.labelled
+                   if not (path + os.sep).startswith(self.tree + os.sep)]
+        self.assertEqual(escaped, [])
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

