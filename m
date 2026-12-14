Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275867;
	b=cM49mTTlWKOo5nllUQ9xubf2YzlnK8BcEwhMRqlAx00osZuRBKEmbXXyPj4ArELS8Yop
	 RwNR277IvkgkOiabDT1vRSWDJXIGq2brkn92MJ/rvPmccuaBs5mV26avS6g8K4rS+/OnF
	 A300YpkDExkEHGb3rRnPAkcQGqB1fqSpgj6NSP+Pbnk3mwNJKMB4WVdw6rbrsxq/mod8b
	 orhrtVgFL15T08pUBRk5gqLcKKPbsbzgfeD0FSXjHHpn8eXNJnJSDpw4Eg1MnezN5l6Qb
	 HPAZHqRVEgdZyz4O4ULkWi5soO5W5OWHIs42LLdv4qeDVFY6MySypDFTpmK2Vn+QgyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
	b=uMf4ZjQuli0VS5M9Xpa9KdW6EuOFImkNwt83XXrx/mMncI11hdiLgY2cHqE7Dotn8YjC
	 KXAuY1qXmAL9l/ofn/D07iFd3mMhU8TOxXNmeO0N4Sypm7HN8IIBPc9/mMG8HB0+7rrLm
	 Gdl3gtbDgQPBaw1ecSORhLkAOP8benv2k+OydrFMdccqQIEkfujiAd89E7ceMAqSnbaGy
	 TOKFaCXsiNLavAV9PG7H6G0EOvoQah+LNZ3RiMsy3VYOgqK0BrtX5yws1HDcODW5BVpT3
	 OfC7DSY5eQI8xcwnZhGeB7CNnhvj24ojYWwyhgYA2AFBVWdZKvj6idyaR4AUcXdgPng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS34iqJk;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530F3606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS34iqJk
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5364042eecfso49011021cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275866; x=1797880666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
        b=uS34iqJkLj1c8WjxaNWDck16KXDn4FRYAuPWb8xOtuQ2SKvSkXLkFavJWn8EER5pi+
         xcYGvFBG0euMANtfetzZQkj6VKQdAGZsLAVoO8xvBzoxn0DRvpazkiReqR/ddZSNDvPH
         0Pzt58m2QwVTjlmSWHyRXA5TFolCkvylD+vt+KqHTrfc6rGV4dHdklz++k3r+3OhmVJq
         L6Wo6MbAa44AgrbIwGIw8wrNqNkvAJp5krkkkI9LFvUZZp++gy1Iv449rylSyo40aCw+
         BdHSa3Dw0wDCnQHtjv5/UAkBBJjYB+gYqNUQ/3MBXi24SzPNdltY1K6MRVmuY4saV902
         Y1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275866; x=1797880666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WCBzap7xnPYHa0R/oV7mk8jX3tSg4cyU2xQx0asSIKQ=;
        b=1Cnv39yIKkzOkr+0qGspo2z+jQfXJtcofiX3MLIzOh+Qj01hpidCoP08bBLUURBIqa
         2vm+fVXpLEOqqWRO+v7b/JeprRr4SU58lsXRiDe/LWYO6MKgJ+aSvDyL6j8WrWGByYl/
         Zwt00f/6nfa9ByzgwnAdbKzEiIKdG2Vv2KYG7il3y8SfPkkhjY91+cY3Y2c7g2emAEX8
         BCMbjLduCi6scYnWVle59HV0YuEmgnWVzMo04hrk5F7Zf4V6s4iOsLPoWxhebRGa5TJ9
         ybcUQ2fGExnBRpS3aAYxrqd2kEagMD1CL2j8aDkj+rtmzFJ3dfiQoZlewwsrbAtxKOyC
         i7QQ==
X-Gm-Message-State: APuU4Z9+Xw86chb9bLjWpeDDFZTrKLkTsAJqOi2ymZwLaf5vVgW7/9Ue
	4HiK0LiuonKB+nyaB9OOoqCUAfchQFC8v3RyyMndg3EEzYV00P28ujg/cpEl3vYJ
X-Gm-Gg: AZFdTZfNb5csDnalAdN3y3OLJnedBbpbmXq1nWZSY0vWLc7u4mTk7sC8CIGOevZjbzO
	7F/C3rMkp7iGGJ9/bc8laU8uFUxXytOmcrHezoNLOiOsQ56TLRcafX9WAo0Z/MnXtYRgGXOm/PM
	hF3mSJjXq4zKjQy86wsAow6dzNyq6m5gJl546zrxQccy7cqiUAOx/TJ4RFNmxlIlqVvtqZKzJTR
	psxfCUc8MTkH1eif8lSAmx83cxsFUkMaukVCLuiB9MMgN83QQncEAwT9khFw1o3j/4GDFduQ48c
	E/6ICyHN+OGBFv78sSkqKymlBetgRYzHg8DiIQ18Mc2yY4lnzlFujXcLfpPXK9Q18RWRPEpUUUx
	ur8IOXse/wF5/oZfY901gK9nyda74I1B2RRQyAQf0tHt5jn/xctbFQhA+EsYF0adGeP7upCgWyp
	XGGVQCaGkx7v46iKw2pYAcxGu6rWe9P0vxnnS5eh7b6eVAJIyeh4SJb2avfM2yeBU0lHWl4M7V9
	fBzIR8J0ajCoZJ6hKvMLA3On7qf6WvVig5hlctEdAEF5Qln2bAp8n1hFa/byn6ycGy6iYOy19hl
	8MF5P3oHdi6bjIiJjClxRRjcPlP8gt86hgjCu4VmVRPKmMFF6bj2ioKkKWHsoXRB6XXHCJnYvd6
	aQe91C4IuAClTpH6mQY23HIc+ZyUoIlfqD0PL/Qi/b2lTPZOywu+yQNh1ahzXr2Apx8FkWLDEmK
	nG9PMswZbBpj08VUYg+zuvzrSpR8M72H9Nde6PPq5D12eaN64DyEc7yBSxUgrWQJ8Mqb+N
X-Received: by 2002:a05:622a:580f:b0:55c:6662:8f2e with SMTP id d75a77b69052e-5602fde302emr424321cf.30.1797275866162;
        Mon, 14 Dec 2026 11:17:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 13/33] libselinux: keep Python chcon(recursive=True) inside the tree it is given
Date: Mon, 14 Dec 2026 14:16:41 -0500
Message-ID: <20261214191702.217800-13-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

