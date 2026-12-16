Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438218;
	b=YCMJX16oP8JzHDNbFWNT+UN7JhJ0lbLxciL5whFKAqew777wwWtiunuRX4GXcfw9r5Dz
	 V0b6OSMur2waiV1iAYSMtFktpj7JtqH60R0QbU1t19duDCTAzxVnb4CFmCVyu1Q2hIBi1
	 uD/yBO/2jIuCiF6XNIJf/9ezri0gvOevseAo09vZSrOZ6FBC3nByeEa2fxToxuwpq4tFX
	 DaZkIOHWSLh5G94Nuo4cLb/z5ysJTCw6JnMt3ooMHsWgNQgFdScS63PG0iAB6dogYe+W8
	 YnRjCUgqDPSPhEUDfNFT4kB/KrDxa6gA+tN9fJ5c8NDl8HHFdwXfwDqocXg4zaCUfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K8ZmD6AQscrIGBEAXkpY/ikdckNTuucla3PvksQYmKw=;
	b=Asp0C1W9j4hcHE7Ldi3Mgnzel7wuByEV0tMH6+6JqrXafUJf3npHG3KKj/7VgGYCYtsB
	 R2aExjIrgu1O1rQpqVrdXOy4VoR6Lq4Rb2S4QYO6OhqHt2G51Uwaq3CjMq4h97W4oJoz1
	 eQhoENCfsJrtFL0fwjllwXp4TR8PvdkHYtCptdxZGhFQu1CxEZUAx03qUM0V2HOTu6s1l
	 nOscLHMW8Qe9Sp2rtceNSeehJa+ezGE/WORX/n/NK0f+LaOf+IE5a4uxs4UTrKHW0cx2E
	 nGM2PiTUeA87AxOlqzYKhUtdwCljNc/N6txVVybwnemziINhGnAlLa5g7/AYkLrvc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxEhHAyf;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BAD606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxEhHAyf
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53644ab1f7bso17683941cf.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438217; x=1798043017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K8ZmD6AQscrIGBEAXkpY/ikdckNTuucla3PvksQYmKw=;
        b=gxEhHAyfjIXvX+B7Z9Yzi07MloV0PAo3WNHr9T3oaHUHvvlPiP6Q1VULt86P7Voy5c
         3ieOkd6EnyMedEbaWNchhwHTph6qVW0U0D/VgTrV2boSmd1M9uvCpGUixKxLArSl3xrc
         uBuE6/9re0lvOEkwOnQymQT1vdHGIgqDBAntW4/qpLPQdCjI8PRlzz3semiqxlFm2jOC
         u/sod5sQCvclh5PHEZ0sdzvjNhLz7sDzYeoy5U+rwiSuMT24UM82sr4LO7QOJnE77b1K
         19YOaiZrq6YCYRA56DyHzh0lcsztaQgQ5tEqz+VBJKeqSyX430oRTxDzfwBKgXVAXrrZ
         +boA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438217; x=1798043017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K8ZmD6AQscrIGBEAXkpY/ikdckNTuucla3PvksQYmKw=;
        b=2BD5ljihBoJb/tKhnh7755BzpJ/MF4n4MqPHLTpm9R9sRWI3c2DCtsmcOXadv3Q4ig
         Ufl6I7PwlIYZa+5kfHNdpY8DNa8VEXNVx8EwDbKxhcgFW4Jg/LS0TfD/7AOEX/jvGz4S
         1zi/lUA1t6tID9TNZm4Ez5tkt69THIgFxMjaOYo3lHC9op3R2n655F8YTjiv3Ux7lpRB
         m7Pa/oid3RjaKDhmvFV05A7BpxMJo5K5sTvviaJfPV6IkUzJ6vdddcmIvvHHKoCAr72m
         g4xhuIdMgquyjmaRVZw/uKjsrJJ0yGmUUukBZ92GWLfg/uHMja4shaUWTpfTwEvD+ci4
         SGkg==
X-Gm-Message-State: AB4q+uFDOUh0Z4Gs4qCewMTDLGIWcajwrWR7JyuG3dmxy5MKzBvXt7Jf
	fxMpWWkKZzTranwRKtCBsM+7SodX9H0vZX/hES08wDqRVqhlccdKzwSqu+6Gr0JC
X-Gm-Gg: AZFdTZdX6dGsI87fc79xAlT+cxcETOA3EEiQtVYSH0wUabLPBuZjLEkw4Jtg3jgt8v5
	cl7sGMQcmY17S9sT0wnL03wkiGjwwqv6RUTVHhVtw07cM7Ac/g+zZqIn1QXYFpgwBQk9I/mM/gB
	jP/5vIxUwWNXRj6SLvAzWp3c0iTMpEfT92toUHUk3zlVqiH9DOUa1zTtZCyfaIr+HOAEPKPijgG
	mS7A/cPjJLPxhnECwq0Vq/0EqBF7VSxQFuW8a2rRGRQ/EgJWG8wFXcW/QfnwcVlwtYvM1HU4XXL
	67gS8aA6wuFy3rw7C1UUnG/S9yFS76q+lxfGT4+FT4yC1Ky8xMjUPUuXUBG2xqkCE1+3/HwfE7w
	2KdypQgPdjk2M1HqWbV82c2wx/Ax9/c2hOYYBhamfXtlowk6vV/YmIde68N0zunlhit6OS4LoH7
	VseMurTq/+sb4dPVwZ4Cm/EFtfgmcmcQylEh1XINHh1oaV24ifvbLVrN9dWcW+qLkYxPPgJFJAo
	6tKVB/qbt9ntu2B/c2SWpyehz19DmGg+cv6VY/BFwZf18gyiLj0dKHCbIrHYKo/qfus1L+dY96n
	Rpbn+317oPGzvTu/aGag0owb1wYhRXWumjIOtQvXJsksM9jkgV5gpb4Oc7WBT9IL83abhDRh1bo
	VD9+Pfxf4qrOPGy99EuspJ7yJvMn4z5VVBRI43qyNXUMtMtm1GtH5tZ7kxsBx2VI/KcA3Ipay5S
	uEVKqeyTUrSm8yw/Vp8w3KYg1biKlZ1ohsW14/RUJOrm1R7Creu6arNq6FnZq90b4VBU2OiQ==
X-Received: by 2002:a05:622b:306:b0:55e:2f20:a993 with SMTP id d75a77b69052e-5603dcd6396mr47021791cf.49.1797438216454;
        Wed, 16 Dec 2026 08:23:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 7/9] libselinux: keep Python chcon(recursive=True) inside the tree it is given
Date: Wed, 16 Dec 2026 11:23:14 -0500
Message-ID: <20261216162317.923345-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
References: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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
descriptor, so that replacing it has no effect. Compare it with the
directory that was found at first and raise OSError before anything is
labeled if it is another one. O_NOFOLLOW alone does not protect the
directory in "dir/" or "dir/.". Keep following a symbolic link that is
given as path: the link is labeled itself, and the directory that it led
to when it was opened is walked. A link that is already there when chcon()
is called cannot be told from one that is meant. Any other file is still
only labeled itself. One difference remains: a directory that cannot be
opened now raises OSError, before anything is labeled, instead of being
skipped silently.

Keep the names in the type of path, str or bytes, as os.walk() does.

Add tests that replace the directory given, in several spellings, the
target of a symbolic link given, or a directory in the middle of the walk
by a symbolic link and check that nothing outside of the tree is labeled,
along with tests of the entries labeled in an ordinary tree, with a
symbolic link or a non-directory as argument, with bytes, and without
/proc.

Reference: ANT-2026-NYJ0TZTP
Fixes: 537721089af4 ("Add chcon method to libselinux python bindings")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinuxswig_python.i      |  58 ++++-
 libselinux/tests/Makefile                |   1 +
 libselinux/tests/test_chcon_recursive.py | 275 +++++++++++++++++++++++
 3 files changed, 331 insertions(+), 3 deletions(-)
 create mode 100644 libselinux/tests/test_chcon_recursive.py

diff --git a/libselinux/src/selinuxswig_python.i b/libselinux/src/selinuxswig_python.i
index e3f98a49ef0a..bf806e3fd2e9 100644
--- a/libselinux/src/selinuxswig_python.i
+++ b/libselinux/src/selinuxswig_python.i
@@ -46,12 +46,64 @@ def restorecon(path, recursive=False, verbose=False, force=False, nthreads=1):
     selinux_restorecon_parallel(os.path.expanduser(path), restorecon_flags, nthreads)
 
 def chcon(path, context, recursive=False):
-    """ Set the SELinux context on a given path """
-    lsetfilecon(path, context)
+    """ Set the SELinux context on a given path
+
+    Keyword arguments:
+    recursive -- Also set the context on everything below path, without
+    following symbolic links, except for path itself (default False). The
+    directory is opened before anything is labeled, and each entry is named
+    relative to the open descriptor of its directory in /proc/self/fd, so that
+    a directory replaced by a symbolic link in the meantime does not lead
+    outside of path. Without /proc, pathnames are used for the entries as in
+    selinux_restorecon(3). If path is replaced before it is opened, OSError is
+    raised and nothing is labeled.
+    """
+    import errno
+    import stat
+
     if recursive:
-        for root, dirs, files in os.walk(path):
+        # Look at path once: it could be replaced before a second look.
+        observed = os.lstat(path)
+        is_link = stat.S_ISLNK(observed.st_mode)
+        if is_link:
+            try:
+                observed = os.stat(path)
+            except OSError:
+                pass
+        recursive = stat.S_ISDIR(observed.st_mode)
+    if not recursive:
+        lsetfilecon(path, context)
+        return
+
+    # A symbolic link given as path is followed, but only here.
+    flags = os.O_RDONLY | os.O_DIRECTORY | os.O_CLOEXEC
+    top = os.open(path, flags if is_link else flags | os.O_NOFOLLOW)
+    try:
+        # O_NOFOLLOW does not apply to the directory in "dir/" or "dir/.".
+        if not os.path.samestat(observed, os.fstat(top)):
+            raise OSError(errno.ESTALE, "Directory was replaced", path)
+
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
index d743bfa200ba..d1c2e39c86b4 100644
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
index 000000000000..d3c373bd3696
--- /dev/null
+++ b/libselinux/tests/test_chcon_recursive.py
@@ -0,0 +1,275 @@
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
+        # Only without anything after the name does O_NOFOLLOW apply to it.
+        names = [self.tree + end for end in ["", "/", "//", "/.", "/./",
+                                             "/a/.."]]
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        names += [link, link + "/"]
+        moved = os.path.join(self.base, "moved")
+        os.mkdir(os.path.join(self.outside, "a"))
+        real_open = os.open
+
+        for name in names + [os.fsencode(name) for name in names]:
+            replaced = []
+
+            def replace_and_open(path, *args, **kwargs):
+                if path == name:
+                    os.rename(self.tree, moved)
+                    os.symlink(self.outside, self.tree)
+                    replaced.append(path)
+                return real_open(path, *args, **kwargs)
+
+            with self.subTest(name=name):
+                with mock.patch("os.open", replace_and_open):
+                    with self.assertRaises(OSError):
+                        chcon(name, CONTEXT, recursive=True)
+                self.assertEqual(replaced, [name])
+                self.assertEqual(self.labelled, [])
+            os.unlink(self.tree)
+            os.rename(moved, self.tree)
+
+    def test_recursive_root_replaced_after_first_look(self):
+        moved = os.path.join(self.base, "moved")
+        real_lstat = os.lstat
+        for end in ["", "/", "/."]:
+            name = self.tree + end
+            replaced = []
+
+            def lstat_and_replace(path, *args, **kwargs):
+                result = real_lstat(path, *args, **kwargs)
+                if path == name and not replaced:
+                    replaced.append(path)
+                    os.rename(self.tree, moved)
+                    os.symlink(self.outside, self.tree)
+                return result
+
+            with self.subTest(name=name):
+                with mock.patch("os.lstat", lstat_and_replace):
+                    with self.assertRaises(OSError):
+                        chcon(name, CONTEXT, recursive=True)
+                self.assertEqual(replaced, [name])
+                self.assertEqual(self.labelled, [])
+            os.unlink(self.tree)
+            os.rename(moved, self.tree)
+
+    def test_recursive_spellings(self):
+        expected = self.paths("tree", "tree/a", "tree/a/file", "tree/a/sub",
+                              "tree/a/sub/file", "tree/b", "tree/b/file",
+                              "tree/file")
+        # ".." is the parent of the directory that a link leads to.
+        os.symlink("../tree/a", os.path.join(self.outside, "link"))
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        for name in [self.tree + "/", self.tree + "/.", self.tree + "/a/..",
+                     link + "/", self.outside + "/link/.."]:
+            with self.subTest(name=name):
+                self.labelled.clear()
+                chcon(name, CONTEXT, recursive=True)
+                self.assertEqual(self.labelled[0], self.tree)
+                self.assertEqual(sorted(self.labelled), expected)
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

