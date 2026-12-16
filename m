Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452782;
	b=a42rZlZTXc4WitTAwjSqGhvNZag28J5IBTiwlgCLjOoTv0nkfWMcq22qTidZ9IaEK/Ct
	 eDWNoaxYla0aAOyHT2nCVaY9IhZCGd9Xbu4rxHqqPefEAgxaZ6AgQfvxJ15q1w89Hw6j1
	 1velpalVqfkpsOASZc3rJFggEImCm5XudCJvTZs3C2+xAIm7TbiLsxDQXnMj4YkI4c1a1
	 x/yXL1Y09WakmarKMvavEFk7j6z8IyfYdl01tMHLwGm/IEtjkVHOSW50iYm5g/2MSyRLR
	 l3K0oesSXDHzFH9rAkq+CUNKQ4lcmnA64aMT1RxW6uV5amjNd7wMwujr6h9jtcB+PuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mgwhMHmVKsYS8q6k2D3oUEKWvOOXBj86foJGYQ7wFAo=;
	b=rsZE86v0GCREpAnEclmS6XPOhC3SAGTfRXUQUuKPItdIL79QK0kh+PLpqqDyVY2L+gfh
	 /0hCUVt762A/bY9cRPjpx5wrAfvDpPUUdNIHLEB0wIbcZ/odvZ2CuXeT3Co0V7QOvBrZS
	 wOpBWNQDv8cVgX6CfSVo6TpIJu96qfPdgSyCejGwDAQIxPT7G4VZpopEOLj/7Q+HqXKDq
	 FGmdRFv5oN/bmcekcNntZa3CEC2/VQYxHOs6ILjueeZrQiaq/xZRZhwmbgqUc8KNEZiSx
	 zxv98AkfEugxWti9wLEOZpm+iNfvjQO89fPpImdzxAZZe1nMq3RipRMSbEi4WxmzwNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i06IKr3w;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABC4606A6B0
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABC4606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i06IKr3w
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5603d476bc8so809581cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452778; x=1798057578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mgwhMHmVKsYS8q6k2D3oUEKWvOOXBj86foJGYQ7wFAo=;
        b=i06IKr3wxbzoX9K+qBSmsi7j5YCsFBjAgNZjzosZ3kSdlsES2ezB7IgMQsP29ELhYK
         kNjrzkx+5yPn76CXp4wWzi4lgXqt3AXWDYkUj/+CvCNT87BS7VjgNi89Dxc4iwuetwkG
         f1v/lAPnk9NFt4szvpV/XVi/kls8vdq7TWFNi2IQw8ivQAKQs+xJ1Q3dUBv3My+2JH0F
         M05NEnfxk+aq5RHqBrvzkRGypOdDqp/se3wVWaHOk3R1fd439TIh8+MYBusWcz6s5ngC
         TJJzBemPZ88SsuPsFBSfd0etzqP4ugCnCtP8btq6EN9caB7nreyMS3ASoYyxxG+Qgrl7
         zaBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452778; x=1798057578;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mgwhMHmVKsYS8q6k2D3oUEKWvOOXBj86foJGYQ7wFAo=;
        b=S8PdIuSNHWpYHpsMTbyLrKtdl8EwW2WFNocDLBb1MG8H5gfIaGzdIVAElamZKsHDtg
         An3TQh0T9YnRm0n7oLvJzHuFD2KPi/BF4nDfrzB40JcWy6tfk1lj0t2o7wXZ0riX6bdV
         umsh7r4A4UiutbsnS2EnFLPon3vm0DAVBFVcmUxa4vfvhV2nZpFB/QWT9CFGRBwx7vfT
         KxB85AOhuYWcEn6/tfamEx/n+6FaC85wl8vlyYloys8dy0o+yG2StytEu23rQVpvXpaE
         qL2nx1ZcbNwoxqqC9NxmC52tkoHbpqk+5UWCNkxcMtDgypPUeF9Jxx3vjRFNiu0tu78t
         fn4w==
X-Gm-Message-State: AB4q+uEP96PlP+HEevtshElReCtmJdrkua7359cg748980iJ1oJULv03
	gIXxOPa0Xq1Co/97C7U/qSyYzp0Syr6/0GcFCzNnoMzCHAK8/S3nOMBIHkhEf4sS
X-Gm-Gg: AZFdTZcod5miTvoA3wO/ZjNAErZrVof8M0ZY5uvwqsz3nFUQlEXxNepmeqzYpdUmted
	lWJnvR65L4jSdJZt7J+LygT6Jo0TSx5VcAIGHAvcUllRGrWUdbtZj25lmNDXsio6IcgtggZ4qMY
	AjOkZdWRO7MTvrbIIgkgHJTHLolHhO3XYaBa02A1YrfmQCHlwYM6kwjaN+6luo7zS/kw+IpAm0Z
	NtXKLS5lFbpPMI6UD2Fat2b/b1PGwypQrLR4rNF1K2AGbPWwwX9C34LiUO2wfu1EFj0KtoYVRWw
	XinDQZ35uca5q+B+xYPXKaeWwIXeE9hCxzmv6Dw1BxpevUkHIXDUluqKV6IANP8csuqvXSS4+wV
	jmp4V0tfRP5uF7/wltbCQdUtfxZdmWaNiCsWVbIj/+foyTXCn4eJz96jIIntrwXiHD1mi6Fe2Jw
	6AfIS7osL+0azb/XD7WC7KYg3y/RXeb5EDaKBuG25Ma51tzN9YRIsZOE1TbS2aIGzkicJM1vKV0
	slDPLUTBPHZsUBFX5hydA6dcEQQmh3Kx4a2CMbL4Mz1jmDSt0h161icsgbGG8TfVuGtL00L3P5F
	PMS7Wc1DgmqKdDWexRhmCDnRbHMnbND1RwY4osuWf7ujhl9wXGFkS5NoFIxuWP2IyaRYpGMFjSi
	bnJDuWfrYh2w1goSZxFlxzQIVri+6SMmhnn1Dst3wTvTJgEXzcaX7ZgQPUoxmcVCxx3IO7FoRYC
	Azf5bRIACnKRXAkFbdJuv41cUfBodQZAEMPO5KAkEfCWxalH91S0LiwH6w5rPdkBR2B1Pg
X-Received: by 2002:a05:622a:8595:b0:55d:2caf:ae7c with SMTP id d75a77b69052e-5603dd93cacmr56679201cf.19.1797452778274;
        Wed, 16 Dec 2026 12:26:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 09/11] libselinux: keep Python chcon(recursive=True) inside the tree it is given
Date: Wed, 16 Dec 2026 15:25:52 -0500
Message-ID: <20261216202554.1160380-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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

The path given is looked up by name several times as well. Open its parent
directory and, relative to that, the file itself with O_PATH and O_NOFOLLOW
before anything is labeled, so that there is one lookup that decides what
is labeled. Open the directory to walk through the descriptor of the parent,
and compare it with the one that was found: raise OSError if it is another
one. O_NOFOLLOW alone does not protect the directory in "dir/" or "dir/.".

Keep following a symbolic link that is given as path: the link is labeled
itself, and the directory that it leads to is walked. Read its target from
the descriptor, so that a link that replaces it, or its parent, is not
followed instead, and label the link through the descriptor, too:
lsetfilecon() on the pathname would label whatever has that name by then.
Still let the kernel follow the link to open the directory, as it may refuse
that because of fs.protected_symlinks. A link that is already there at the
first lookup cannot be told from one that is meant, and neither can a link
that has replaced the target before that is looked up.

Any other file is still only labeled itself, but also through its
descriptor. Without /proc, a link or such a file has to be labeled by name,
since fsetfilecon() needs it for a descriptor opened with O_PATH. One
difference remains: a directory that cannot be opened now raises OSError,
before anything is labeled, instead of being skipped silently.

Keep the names in the type of path, str or bytes, as os.walk() does.

PyPy does not define os.O_PATH, so use the generic Linux value there.

Add tests that replace the path given, in several spellings, its parent, the
target of a symbolic link given, or a directory in the middle of the walk
and check that nothing outside of the tree is labeled, along with tests of
the entries labeled in an ordinary tree, with a symbolic link or a
non-directory as argument, with bytes, and without /proc.

Reference: ANT-2026-NYJ0TZTP
Fixes: 537721089af4 ("Add chcon method to libselinux python bindings")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinuxswig_python.i      |  86 +++++-
 libselinux/tests/Makefile                |   1 +
 libselinux/tests/test_chcon_recursive.py | 375 +++++++++++++++++++++++
 3 files changed, 458 insertions(+), 4 deletions(-)
 create mode 100644 libselinux/tests/test_chcon_recursive.py

diff --git a/libselinux/src/selinuxswig_python.i b/libselinux/src/selinuxswig_python.i
index e3f98a49ef0a..58c5785cb3f5 100644
--- a/libselinux/src/selinuxswig_python.i
+++ b/libselinux/src/selinuxswig_python.i
@@ -46,12 +46,90 @@ def restorecon(path, recursive=False, verbose=False, force=False, nthreads=1):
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
+    following symbolic links, except for path itself (default False). Path is
+    looked up once, before anything is labeled, and each entry is named relative
+    to the open descriptor of its directory in /proc/self/fd, so that a file
+    replaced by a symbolic link in the meantime does not lead outside of the
+    directory. If path is a symbolic link, the link that was found is labeled,
+    and the directory is the one that it leads to when its target is looked up
+    next. If path is replaced before the directory is opened, either this has
+    no effect, or OSError is raised and nothing is labeled. Without /proc,
+    pathnames are used for the entries, as in selinux_restorecon(3), and for
+    path itself unless it is a directory.
+    """
+    import errno
+    import stat
+
+    if not recursive:
+        lsetfilecon(path, context)
+        return
+    if not path:
+        raise OSError(errno.ENOENT, os.strerror(errno.ENOENT), path)
+
+    # Names must be of the type of path, str or bytes.
+    dot = b"." if isinstance(path, bytes) else "."
+    have_proc = os.path.isdir("/proc/self/fd")
+    # PyPy lacks os.O_PATH.
+    O_PATH = getattr(os, "O_PATH", 0o10000000)
+    fds = []
+
+    def open_fd(name, flags, dir_fd=None):
+        fds.append(os.open(name, flags | os.O_CLOEXEC, dir_fd=dir_fd))
+        return fds[-1]
+
+    try:
+        # Look at path once: it could be replaced before a second look. Keep
+        # its parent, too, as the target of a link can be relative to it.
+        parent = open_fd(os.path.dirname(path) or dot,
+                         O_PATH | os.O_DIRECTORY)
+        name = os.path.basename(path) or dot
+        pinned = open_fd(name, O_PATH | os.O_NOFOLLOW, parent)
+        observed = os.fstat(pinned)
+        is_link = stat.S_ISLNK(observed.st_mode)
+        if is_link:
+            try:
+                observed = os.stat(os.readlink(dot[:0], dir_fd=pinned),
+                                   dir_fd=parent)
+            except OSError:
+                pass
+
+        top = None
+        if stat.S_ISDIR(observed.st_mode):
+            # Let the kernel follow the link: it may refuse to, see
+            # fs.protected_symlinks in proc_sys_fs(5).
+            top = open_fd(name, os.O_RDONLY | os.O_DIRECTORY |
+                          (0 if is_link else os.O_NOFOLLOW), parent)
+            if not os.path.samestat(observed, os.fstat(top)):
+                raise OSError(errno.ESTALE, "Directory was replaced", path)
+            if not have_proc:
+                realpath = os.path.realpath(path)
+
+        if top is not None and not is_link:
+            fsetfilecon(top, context)
+        elif have_proc:
+            # This needs /proc for a descriptor opened with O_PATH.
+            fsetfilecon(pinned, context)
+        else:
+            lsetfilecon(path, context)
+        if top is None:
+            return
+
+        for root, dirs, files, dirfd in os.fwalk(dot, dir_fd=top):
+            if have_proc:
+                root = "/proc/self/fd/%d" % dirfd
+                if isinstance(path, bytes):
+                    root = os.fsencode(root)
+            else:
+                root = os.path.normpath(os.path.join(realpath, root))
             for name in files + dirs:
                 lsetfilecon(os.path.join(root, name), context)
+    finally:
+        for fd in fds:
+            os.close(fd)
 
 def copytree(src, dest):
     """ An SELinux-friendly shutil.copytree method """
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 0707e5e1c594..e8e5ac64ca45 100644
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
index 000000000000..672375365dc1
--- /dev/null
+++ b/libselinux/tests/test_chcon_recursive.py
@@ -0,0 +1,375 @@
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
+        self.inodes = []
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
+        self.inodes.append(os.lstat(target).st_ino)
+        self.requested.append(path)
+        self.record(target)
+
+    def fsetfilecon(self, fd, context):
+        self.assertEqual(context, CONTEXT)
+        target = os.readlink("/proc/self/fd/%d" % fd)
+        self.inodes.append(os.fstat(fd).st_ino)
+        self.requested.append(target)
+        self.record(target)
+
+    def record(self, target):
+        self.labelled.append(os.fsdecode(target))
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
+            self.assertEqual(sorted(self.requested),
+                             self.paths("tree", "tree/a", "tree/a/file",
+                                        "tree/a/sub", "tree/a/sub/file",
+                                        "tree/b", "tree/b/file", "tree/file"))
+
+            # The link and a file can only be labeled by name then.
+            link = os.path.join(self.base, "link")
+            os.symlink("tree", link)
+            for path in [link, os.path.join(self.tree, "file")]:
+                self.requested.clear()
+                chcon(path, CONTEXT, recursive=True)
+                self.assertEqual(self.requested[0], path)
+
+    def test_recursive_without_o_path(self):
+        # As with PyPy, which does not define it.
+        if hasattr(os, "O_PATH"):
+            self.addCleanup(setattr, os, "O_PATH", os.O_PATH)
+            del os.O_PATH
+        link = os.path.join(self.base, "link")
+        os.symlink("tree", link)
+        chcon(link, CONTEXT, recursive=True)
+        self.assertEqual(self.labelled[0], link)
+        self.assertEqual(len(self.labelled), 8)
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
+    def chcon_and_replace(self, path, after, replace):
+        """ Call chcon() and replace() once, after so many calls of open(): the
+        parent of path, path itself and the directory to walk """
+        real_open = os.open
+        calls = []
+
+        def open_and_replace(*args, **kwargs):
+            fd = real_open(*args, **kwargs)
+            calls.append(args[0])
+            if len(calls) == after:
+                replace()
+            return fd
+
+        with mock.patch("os.open", open_and_replace):
+            try:
+                chcon(path, CONTEXT, recursive=True)
+            finally:
+                self.assertGreaterEqual(len(calls), after)
+
+    def test_recursive_root_replaced(self):
+        moved = os.path.join(self.base, "moved")
+        os.mkdir(os.path.join(self.outside, "a"))
+
+        def replace():
+            os.rename(self.tree, moved)
+            os.symlink(self.outside, self.tree)
+
+        names = [self.tree + end for end in ["", "/", "//", "/.", "/./",
+                                             "/a/.."]]
+        for name in names + [os.fsencode(name) for name in names]:
+            for after in [2, 3]:
+                with self.subTest(name=name, after=after):
+                    self.labelled.clear()
+                    if after == 2 and not name[len(self.tree):]:
+                        with self.assertRaises(OSError):
+                            self.chcon_and_replace(name, after, replace)
+                        self.assertEqual(self.labelled, [])
+                    else:
+                        # The directory has been opened already.
+                        self.chcon_and_replace(name, after, replace)
+                        self.assertEqual(self.labelled[0], moved)
+                        self.assert_inside(moved)
+                        self.assertEqual(len(self.labelled), 8)
+                os.unlink(self.tree)
+                os.rename(moved, self.tree)
+
+    def linked_tree(self):
+        """ A link to tree, and a file of the same name in outside """
+        parent = os.path.join(self.base, "parent")
+        os.mkdir(parent)
+        link = os.path.join(parent, "link")
+        os.symlink("../tree", link)
+        Path(self.outside, "link").touch()
+        return parent, link
+
+    def check_link_replaced(self, replace, restore, fails):
+        """ Replace a link given as path after it has been looked at, and after
+        the directory has been opened """
+        _, link = self.linked_tree()
+        inode = os.lstat(link).st_ino
+        for name in [link, os.fsencode(link)]:
+            for after in [2, 3]:
+                with self.subTest(name=name, after=after):
+                    self.labelled.clear()
+                    self.inodes.clear()
+                    if after == 2 and fails:
+                        with self.assertRaises(OSError):
+                            self.chcon_and_replace(name, after, replace)
+                        self.assertEqual(self.labelled, [])
+                    else:
+                        self.chcon_and_replace(name, after, replace)
+                        self.assertEqual(self.inodes[0], inode)
+                        self.assertEqual(sorted(self.labelled[1:]),
+                                         self.paths("tree/a", "tree/a/file",
+                                                    "tree/a/sub",
+                                                    "tree/a/sub/file",
+                                                    "tree/b", "tree/b/file",
+                                                    "tree/file"))
+                restore()
+
+    def test_recursive_symlink_argument_replaced(self):
+        link = os.path.join(self.base, "parent", "link")
+        moved = os.path.join(self.base, "moved")
+
+        def replace():
+            os.rename(link, moved)
+            os.symlink("../outside", link)
+
+        self.check_link_replaced(replace, lambda: os.rename(moved, link), True)
+
+    def test_recursive_symlink_argument_replaced_by_file(self):
+        link = os.path.join(self.base, "parent", "link")
+        moved = os.path.join(self.base, "moved")
+
+        def replace():
+            os.rename(link, moved)
+            os.link(os.path.join(self.outside, "link"), link)
+
+        self.check_link_replaced(replace, lambda: os.rename(moved, link), True)
+
+    def test_recursive_symlink_parent_replaced(self):
+        parent = os.path.join(self.base, "parent")
+        moved = os.path.join(self.base, "moved")
+
+        def replace():
+            os.rename(parent, moved)
+            os.symlink("outside", parent)
+
+        def restore():
+            os.unlink(parent)
+            os.rename(moved, parent)
+
+        self.check_link_replaced(replace, restore, False)
+
+    def test_recursive_file_replaced(self):
+        path = os.path.join(self.tree, "file")
+        moved = os.path.join(self.base, "moved")
+
+        def replace():
+            os.rename(path, moved)
+            os.link(os.path.join(self.outside, "file"), path)
+
+        self.chcon_and_replace(path, 2, replace)
+        self.assertEqual(self.labelled, [moved])
+
+    def test_recursive_missing(self):
+        for name in ["", b"", os.path.join(self.base, "missing"),
+                     os.path.join(self.tree, "file", "")]:
+            with self.subTest(name=name):
+                with self.assertRaises(OSError):
+                    chcon(name, CONTEXT, recursive=True)
+                self.assertEqual(self.labelled, [])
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

