Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365409;
	b=r0d0wAwi0ZEkJ/FZaB1KyOMI/6VR/tKt4XLQj4YLE+HqTHrTOorTXqsrdKH/Fk40sNCx
	 gOM5aoHgkdkTiW3JP57wAqNC3/4BNXliP7wg0bYA52B+qV8/Hc4TmLbidd2yQS0fcSyhN
	 4wOGronJcT5tLNpkBuUysrcZf7+wHXvYLDNS+PulxT2RMKAn09G5GfKswSgDtcevrtYME
	 AZTm1mHF4mIC5MKoga8c4aRU1I+V904N9V3ziI4ny+dfHg1LUTkJXt4b3mDDJOWAsrDmr
	 iGtBp7mNe3CPDkVKBqy/Wdvn9OBet0HnCGj+9Pm7NZi9SvHtCpcNNHR0OTegLV9lYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sqsLtOIMf+WVcO2rq0Aqc/TAiLHo/sJdwBhIssgkQ2Q=;
	b=OfI07u2Ggu1x8O4vmL6DYCE33Mn0zany3JGaDM8mj2FpcjO446MeyQGcYQPXDQFx0rBC
	 dRYMX3EzEbPqTL3a7BG0ePbnKcs/E7+OdKOtZvrB9wtCip8vbV9FvqBnfTrARPw1ITAHq
	 0Hq1HtFruW55E6eZN95A8L4Q/73KnDWkKP59gsXbt8Kw+YuAziZ1jzio6LtMI+KWoJpG4
	 2hHhojda14BabE1che9Uyd2BKreC4n1/Lz7OIl4XHCwcT14phWgj8MPQYm6B5+Oc3JPKQ
	 62b0Je+y969bnx8PSPSd14Rb0MpAuSKtriDqY7HIhghLRcnC2SyVKqwvLW/1Y+RL+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxsPmts4;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4007606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4007606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxsPmts4
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-923e49b8d97so8297436d6.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365408; x=1797970208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqsLtOIMf+WVcO2rq0Aqc/TAiLHo/sJdwBhIssgkQ2Q=;
        b=zxsPmts48w+05d0r86iO6Tsj8Gsf40c3KCje16iG/AVgazYThmZBzAaHgpfuhIpRZM
         Rv6UfEDzd58js3kb3hySLZZLYo3sZr76u2ApeRTDtZn81LpGTsQpBD2z6m/hD35f+OnQ
         vIefx+93m9BW32TBJ5H1m/TX93xT3ub08E1et1RC3JRcm8Qd40Q4RMRnLjSWWE/w/CRH
         JB4GvAwxejyt2sJNb/ofmR9CGrhFnsBn5qxuNwn3aVtr2ILVZVn2dyL7NQT3nYSLNO0u
         j4CJr2Edkfgd9ZbNkEdmQRize6Cquq9WfabnXWO9EvJ2Guu+z1Clpx7xXAP4yIstAagL
         cxqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365408; x=1797970208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sqsLtOIMf+WVcO2rq0Aqc/TAiLHo/sJdwBhIssgkQ2Q=;
        b=EAoONwV2CqppWe7qyX5Bb20fTh53SxJkz9Iiq8AH6LKKaAfABazjSbgEFKfvccn9aZ
         MMMyu+SmaLyP/JsIeN0KOLPfYsjA3AuYsoBihmnTRsmYotdxf4FOGRjeUH4adM3agnmf
         HHFIqJ9gV09K8NLcPzN6wgxJEof2Nl9Wktnk8lAhYCHi1xTEYb8aqoVxynvdHGxMTgF6
         OrxPJsSo/KNDyeGc7WzI2BHPHeelgoI8oKT8z9IRwsXOHZaSuqzMcUKoEZAC8RvxyGq+
         tF+BhN9c7mJyzLnvSNwMDxQe/TZ4vZiUny2vviOOw8HoMBYQAd1OUQS6w4v65DINCD6k
         UbHQ==
X-Gm-Message-State: AB4q+uHVoa+Y93jKwQwXVm2kwyepF3PPULlPQIh5tv5H2stGYQAniU2z
	VktmvE6Rh9eIpTHZI2pQLTlCx/pOgmVLRyjbZME19jVAc5UXNwOUHLBHAXqzu0Gw
X-Gm-Gg: AZFdTZfymewFwqL+7+PPTwe/v1i500GOVKSFwaFPax7tB5BfCH2EJ7A0OZ99AxdcDW7
	ZxUjznVsoHsIKN6UM+zLyEEoJfUjF1mA9nhCiEvHBLsS3e8+x5hx33XUzdEjSUSdfJtS0wiZqMi
	yWecLExSCTpy0TwdQw/nPaBOp4EMUMZyhNM+O8x3do4AFz+B6yqizS08zV1z35Y+Ez/jcdEawNG
	31liyZC6WIHragnyhjgpgkEi0Es0uxJzodYnArkGAL29WWCkgf5X1fSJdia+1oFfTXasW6wVLU6
	CNta/k33r6MspkXKuJWdWCyJvu7AataKaRxg0MQIc+WPBJ59Sbq9E9rEPEWWxmGSECHXh0G9/fy
	K1rJ3D9zqJLS2qxz+Yx0gtuX8q20gy9ZX8PlK4dmu2xblgDa43NoE8NYYJHTlQWRno5wh1GdBi4
	haBXPlQSff2NaH1cKqk4m6blclVHKuLAVSI/hzlCktNRKn/acPlKdwEu0EkXf0r9p+daAJHO002
	ZZip4vRT/PaDmk1xKO2Cj40mEv4TvXQythFtsAkIpxsCRj37pRV9houvFyYtWDlESTqBirO77r9
	csGpenoIM6I9IeFAfzFel6NwlQyBQRvGopd+cxmkHboOf6sS3RaFwPSTLObYg6oV3XU9Uy1rIEI
	v/P0uA0R7myEr8G5YeEcFlyU+93nBt5han5Ip3QP2rAihw0HUr9Wk3Qg3mIR8nB37H9vBY3oQ2H
	ayi6RpSWyL9LJQGbv0vzj/Dnpse0IhMK9OMEHuyqCFCyeJYDRNdAxSimCxjGoqimHfdXSF
X-Received: by 2002:a05:620a:630a:20b0:93e:8614:bbe7 with SMTP id af79cd13be357-94d45a27c6dmr39955185a.12.1797365407556;
        Tue, 15 Dec 2026 12:10:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 22/42] libselinux: keep Python chcon(recursive=True) inside the tree it is given
Date: Tue, 15 Dec 2026 15:09:17 -0500
Message-ID: <20261215200938.397364-22-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

The directory given is looked up by name several times as well. Open it
before anything is labeled, label it and start the walk through that
descriptor, so that replacing it has no effect. Do not follow a symbolic
link that takes the place of the directory before it is opened, but keep
following one that is given as path: the link is labeled itself, and the
directory that it led to when it was opened is walked. A link that is
already there when chcon() is called cannot be told from one that is
meant. Any other file is still only labeled itself. One difference
remains: a directory that cannot be opened now raises OSError, before
anything is labeled, instead of being skipped silently.

Keep the names in the type of path, str or bytes, as os.walk() does.

Add tests that replace the directory given, the target of a symbolic
link given, or a directory in the middle of the walk by a symbolic link
and check that nothing outside of the tree is labeled, along with tests
of the entries labeled in an ordinary tree, with a symbolic link or a
non-directory as argument, with bytes, and without /proc.

Reference: ANT-2026-NYJ0TZTP
Fixes: 537721089af4 ("Add chcon method to libselinux python bindings")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinuxswig_python.i      |  43 ++++-
 libselinux/tests/Makefile                |   1 +
 libselinux/tests/test_chcon_recursive.py | 219 +++++++++++++++++++++++
 3 files changed, 259 insertions(+), 4 deletions(-)
 create mode 100644 libselinux/tests/test_chcon_recursive.py

diff --git a/libselinux/src/selinuxswig_python.i b/libselinux/src/selinuxswig_python.i
index e3f98a49ef0a..92daa846ad3c 100644
--- a/libselinux/src/selinuxswig_python.i
+++ b/libselinux/src/selinuxswig_python.i
@@ -46,12 +46,47 @@ def restorecon(path, recursive=False, verbose=False, force=False, nthreads=1):
     selinux_restorecon_parallel(os.path.expanduser(path), restorecon_flags, nthreads)
 
 def chcon(path, context, recursive=False):
-    """ Set the SELinux context on a given path """
-    lsetfilecon(path, context)
-    if recursive:
-        for root, dirs, files in os.walk(path):
+    """ Set the SELinux context on a given path
+
+    Keyword arguments:
+    recursive -- Also set the context on everything below path, without
+    following symbolic links, except for path itself (default False). The
+    directory is opened before anything is labeled, and each entry is named
+    relative to the open descriptor of its directory in /proc/self/fd, so that
+    a directory replaced by a symbolic link in the meantime does not lead
+    outside of path. Without /proc, pathnames are used for the entries as in
+    selinux_restorecon(3).
+    """
+    is_link = os.path.islink(path)
+    if not recursive or not os.path.isdir(path):
+        lsetfilecon(path, context)
+        return
+
+    # A symbolic link given as path is followed, but only here.
+    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_CLOEXEC
+    top = os.open(path, flags if is_link else flags | os.O_NOFOLLOW)
+    try:
+        realpath = os.path.realpath(path)
+        if is_link:
+            lsetfilecon(path, context)
+        else:
+            fsetfilecon(top, context)
+
+        # Names must be of the type of path, str or bytes.
+        is_bytes = isinstance(path, bytes)
+        have_proc = os.path.isdir("/proc/self/fd")
+        for root, dirs, files, dirfd in os.fwalk(b"." if is_bytes else ".",
+                                                 dir_fd=top):
+            if have_proc:
+                root = "/proc/self/fd/%d" % dirfd
+                if is_bytes:
+                    root = os.fsencode(root)
+            else:
+                root = os.path.normpath(os.path.join(realpath, root))
             for name in files + dirs:
                 lsetfilecon(os.path.join(root, name), context)
+    finally:
+        os.close(top)
 
 def copytree(src, dest):
     """ An SELinux-friendly shutil.copytree method """
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 1d69853ef601..e350cca699bd 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -44,6 +44,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-auxiliary-duplicates ../utils/sefcontext_compile
 	./test-android-specfiles
 	$(PYTHON) test_policy_open.py
+	$(PYTHON) test_chcon_recursive.py
 	./test-regex-tls
 	./test-policy-root-boundary
 	./test-match-limit
diff --git a/libselinux/tests/test_chcon_recursive.py b/libselinux/tests/test_chcon_recursive.py
new file mode 100644
index 000000000000..6231aad60a59
--- /dev/null
+++ b/libselinux/tests/test_chcon_recursive.py
@@ -0,0 +1,219 @@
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
+                                  {"lsetfilecon": self.lsetfilecon,
+                                   "fsetfilecon": self.fsetfilecon})
+        patcher.start()
+        self.addCleanup(patcher.stop)
+
+    def lsetfilecon(self, path, context):
+        self.assertEqual(context, CONTEXT)
+        parent, name = os.path.split(path)
+        target = os.path.join(os.path.realpath(parent), name)
+        os.lstat(target)
+        self.requested.append(path)
+        self.record(target)
+
+    def fsetfilecon(self, fd, context):
+        self.assertEqual(context, CONTEXT)
+        target = os.readlink("/proc/self/fd/%d" % fd)
+        self.requested.append(target)
+        self.record(target)
+
+    def record(self, target):
+        self.labelled.append(target)
+        if self.on_label:
+            self.on_label(target)
+
+    def assert_inside(self, *trees):
+        escaped = [path for path in self.labelled
+                   if not any((path + os.sep).startswith(tree + os.sep)
+                              for tree in trees)]
+        self.assertEqual(escaped, [])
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
+        self.assert_inside(self.tree)
+
+    def replace_once(self, victim, moved):
+        """ Replace victim by a link to outside after the first label """
+        def replace(target):
+            self.on_label = None
+            os.rename(victim, moved)
+            os.symlink(self.outside, victim)
+        self.on_label = replace
+
+    def test_recursive_root_replaced_by_symlink(self):
+        moved = os.path.join(self.base, "moved")
+        self.replace_once(self.tree, moved)
+        chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled[0], self.tree)
+        self.assert_inside(self.tree, moved)
+        self.assertIn(os.path.join(moved, "a/sub/file"), self.labelled)
+
+    def test_recursive_root_replaced_before_open(self):
+        real_open = os.open
+
+        def replace_and_open(path, *args, **kwargs):
+            if path == self.tree:
+                os.rename(self.tree, os.path.join(self.base, "moved"))
+                os.symlink(self.outside, self.tree)
+            return real_open(path, *args, **kwargs)
+
+        with mock.patch("os.open", replace_and_open):
+            with self.assertRaises(OSError):
+                chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled, [])
+
+    def test_recursive_symlink_target_replaced(self):
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        moved = os.path.join(self.base, "moved")
+        self.replace_once(self.tree, moved)
+        chcon(link, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled[0], link)
+        self.assert_inside(link, moved)
+        self.assertIn(os.path.join(moved, "a/sub/file"), self.labelled)
+
+    def test_recursive_symlink_replaced(self):
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        self.replace_once(link, os.path.join(self.base, "moved"))
+        chcon(link, CONTEXT, recursive=True)
+        self.assert_inside(link, self.tree)
+        self.assertIn(os.path.join(self.tree, "a/sub/file"), self.labelled)
+
+    def test_recursive_bytes(self):
+        isdir = os.path.isdir
+        for proc in [True, False]:
+            with self.subTest(proc=proc):
+                self.labelled.clear()
+                with mock.patch("os.path.isdir", lambda path:
+                                (proc or path != "/proc/self/fd") and
+                                isdir(path)):
+                    chcon(os.fsencode(self.tree), CONTEXT, recursive=True)
+                self.assertEqual(sorted(map(os.fsdecode, self.labelled)),
+                                 self.paths("tree", "tree/a", "tree/a/file",
+                                            "tree/a/sub", "tree/a/sub/file",
+                                            "tree/b", "tree/b/file",
+                                            "tree/file"))
+
+    def test_recursive_descriptors(self):
+        before = len(os.listdir("/proc/self/fd"))
+        chcon(self.tree, CONTEXT, recursive=True)
+        self.assertEqual(len(os.listdir("/proc/self/fd")), before)
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

