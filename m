Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492086;
	b=Bn/7FterZoxs4CAKJ5Zp4IeQn0hD2vhEQ9VqWVvEz8FpDxAO9R6sgySzbzaSPYTyWqqn
	 RyXFUXEbKg4FMgspSI57tGayXPb+vny3o2x+2H42lew8M1H3sBdajDNrMSmm7TMaPqlbH
	 n/RVG6zQk5GqSNuSVP2RBarhlzzQBsKQJRFUt+DsWTdG92ptLC+X72ZP/dw4ozCdpCxoM
	 EZP+iLXlDMVZvKiE07s9jam1eTzpIt7NX2e98XPFmE++BtF64aCWBCx/Wtwts+GGGPreE
	 R/x7zZN1rpZP3iLnNd2ZiTkPmazVYgNuE6ie3de615GiYE3WbSefROdaiVjJeGzLFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SPxXnw/QsLDNd5fPbsQUQJdBeDBo0rrv+zX2QJ/SG+U=;
	b=zgo6mAY0Tyc70b8NtfmbyhnuZS9LMoosyhsWpKxDWKzkZCMocl+hN6dUFgGdIYJud1Uh
	 7Rk+67FqYv7s9rX8V7zMwzFQCeUssVd8MtuIWjoFoxW8Bl5RVzOyKl7gObnaqMcTD/b9H
	 Cm0/z5z+qycO1p1E7yTunVf3g+KXk3skhRyOYMSW+eNLDK8zKrGUqjZAGJLoXoNbMA7R4
	 FXr2xnDXulk7CtBmOG/hDJapb5qZqRZUrdZ1B+Mn3oB7NI9QMyfBNzexOVyZf82PEjmfV
	 jjRnmiLaCjV95KA86ezVBj3BGD+JR9viYuR+24gk+JdgC6MbFAlhQ+uXa0FFxgM37Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJDyEWvt;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC5C606A69D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC5C606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJDyEWvt
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94f7bb4890dso930396885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492085; x=1799096885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SPxXnw/QsLDNd5fPbsQUQJdBeDBo0rrv+zX2QJ/SG+U=;
        b=nJDyEWvt4/qDiAIwwPckX+Zy8W7B1oqjgmkoPV1MHbYr1Vg42PS/JltBF+l/qjheCR
         Lf+5rmsLj8S3BG+PoA9M9EwMH3LymKy0NOukBkfyaYjroZUXKPHcQk7pcbUW9DzJq3aP
         8W4U9uHb4hcIrRvFj0LiuQfaXB0e2E21t6qjZr3YeVgUTX7BxLBeQnoKqfyjfVQEkQp0
         v09XLMXSsIlo954CDF5u0VQFlKQaoL0BCV8rwRDQMdbvuR1wOs4Qbq2EFWA9nwboRph6
         rqgR7jLcGxB+fS/sIxCqx02jU3oyWvI433P0zWPGLG/jvMOshaKGMiJjk37psfK7ukPB
         K24g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492085; x=1799096885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SPxXnw/QsLDNd5fPbsQUQJdBeDBo0rrv+zX2QJ/SG+U=;
        b=lxMdh4c82vngGKCD8T22xtz99qR6JmlqGpRS/9ruXTmHhIxSAeI9IgJRAMTA8rYhma
         fi5IEtfhhhUnyAJy/rRq3NvKz1wPYvbt+O8+5J0rcMlFOhePizvezTtImx55r/NVKTUq
         FRzxq8FN/TxETTPmMic+P19YUUrH9ZEw0mgqq9otPd3J7kd4MFQZPwEgkmt3E2VxenBi
         ypE2+gXtmy0EZnmUSvStLcMBltGABYpqiyRN/mIlYIxTtxWaYxMHsRc3z4KPXXV3QSmX
         OKdMpkXpuyo4bwnBqkp7YpitMUzKor8ujqswkoma4DLfsCkPkX5r5vDE0/IiItvmJBFX
         2Ifg==
X-Gm-Message-State: AB4q+uGqgEQeiBUXIWmh1KEobeYrGil3lM0ChYY7MRnyjC4yhCpriO+J
	NjRGDPA+++6dvYewa/8Es1VjgnI0rz+F8/1ybjme+FUaVWXTCA4krAjRg2nwCcfE
X-Gm-Gg: AZFdTZfXei4wbSr+xuNa8kihD0aek5ISdli/LpGBb/423uX0QpTaSQnY8wi+5RmTSA6
	DASITlSwvWVMXyDpG+XY2xarEycEUqcwpbK8QEVi6pOQXsgkjST0iIlg/hMcW6LBm94ljINuwJs
	Q70689gM5PZUKTg2UdHfwUrNAmWuHVG0rrtqhrGnlaJXSpQqCTNNjPumeFnZsp6O7c8ZDOXlk2A
	r66X6Tw5csNUpx8K00RHBUnTMmsnhlOFb2mjiftPnuXZRI7nE1RHGsGu1UF40TqEO6tsdoFyewl
	/idnnseMjomdZBSdFNHScAY5WaxnRAHINlXd5lyMPKQMc288cXY0voBVEcnEAH1Df84DXZyu3Uy
	sZJhUIbknHj31PMaX05VdQjM5JeqahYOo3mV1JhUldqATqwfSuJ4QuOKBhMLhpZ4wOItfrSjzp8
	TuxGHHGOwfI0Bh1EESqBPvZhD5x4ejCwua2ZyPwxBdxPrCO9cMEDYDwHG4gp2wrFVjYTS3+Qk/c
	iNlw5ygN3djGVgMtsCEM7uifj9rkTSjujN6dZrgmzk0YWrDCSrmXXAt419KF4zAuWiAGwwN7o+P
	07FOhIxOmdAJjGp8jApZnU+6DJCa98rqFYh5nuonRxv3SPbIpcpDYdqf9rxn1bmYLYAOW2CQgcG
	nW9iCnEssvybYrPEEMwo1/YR4smQc5jDB/7L1/RmbrsDSnY3oUqY7bhvDx/NmNrm7esKMZQzoSK
	skQLVmExmwa71m8KNOYx2xHzmTEk121zITpmscLJhcIwKTXnrrT2dXT4rD9LjMvHPL2+pz
X-Received: by 2002:a05:620a:290c:b0:93f:43a4:a47e with SMTP id af79cd13be357-9562af804b2mr4088308585a.43.1798492084980;
        Mon, 28 Dec 2026 13:08:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 094/423] sandbox/seunshare: mount only sockets for -W and -P
Date: Mon, 28 Dec 2026 16:00:45 -0500
Message-ID: <20261228210648.3758819-94-stephen.smalley.work@gmail.com>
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

The name given with -W, and pipewire-0 for -P, is looked up in
XDG_RUNTIME_DIR, which the caller sets and only has to own, and
whatever is found there is bind-mounted in the sandbox. A directory is
mounted without the mounts below it: with XDG_RUNTIME_DIR=$HOME,
"-W projects" shows the command what a mount below ~/projects hides,
and lets it write to what one makes read-only. "-W ." does the same for
all of XDG_RUNTIME_DIR. Commit 1a53ab01 made the bind of the home
directory recursive for this reason, but did not change this one.

Refuse what is not a socket, before a mount point is made for it. A
socket has nothing mounted below it, and nothing else is to be mounted
here.

The test is skipped where a process cannot drop its capabilities the
way seunshare does, as in the user namespace of some containers: the
mounts that the test needs work there, and seunshare still cannot run.

Fixes: ec9e0c7bb0a3 ("seunshare: Add [ -P pipewiresocket ] [ -W waylandsocket ] options")
Reference: ANT-2026-GIKYCEVX
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                        |   1 +
 sandbox/seunshare.c                     |  10 +-
 sandbox/tests/test_seunshare_sockets.py | 138 ++++++++++++++++++++++++
 3 files changed, 148 insertions(+), 1 deletion(-)
 create mode 100644 sandbox/tests/test_seunshare_sockets.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index aff462d0d8b9..befc239eae1c 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -49,6 +49,7 @@ tests/fail_caps.so: tests/fail_caps.c
 test: seunshare tests/fail_caps.so
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
+	@$(PYTHON) tests/test_seunshare_sockets.py -v
 	@$(PYTHON) tests/test_seunshare_user_name.py -v
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index 9a2281193057..fbd4ccc627a2 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -453,7 +453,7 @@ static int seunshare_mount(const char *src, int src_fd, const char *dst,
 }
 
 /**
- * Bind-mount a file named @src_name in directory @src_dirfd on
+ * Bind-mount a socket named @src_name in directory @src_dirfd on
  * a file named @dst_name in directory @dst_dirfd, creating @dst_name
  * if it doesn't already exist.
  */
@@ -479,6 +479,14 @@ static int seunshare_mount_file(uid_t uid, int src_dirfd, const char *src_name,
 	}
 	if (check_owner_uid(uid, src_name, &sb))
 		goto out;
+	/*
+	 * A directory would be mounted without the mounts below it, and show
+	 * what those mounts hide or make read-only.
+	 */
+	if (!S_ISSOCK(sb.st_mode)) {
+		fprintf(stderr, _("Error: %s is not a socket\n"), src_name);
+		goto out;
+	}
 
 	dst_fd = openat(dst_dirfd, dst_name, O_PATH | O_NOFOLLOW | O_CLOEXEC);
 	if (dst_fd < 0 && errno == ENOENT)
diff --git a/sandbox/tests/test_seunshare_sockets.py b/sandbox/tests/test_seunshare_sockets.py
new file mode 100644
index 000000000000..f5ece0c428a4
--- /dev/null
+++ b/sandbox/tests/test_seunshare_sockets.py
@@ -0,0 +1,138 @@
+"""Check that seunshare -W and -P mount sockets only.
+
+The name is looked up in XDG_RUNTIME_DIR, which the caller chooses. A
+directory there was mounted in the sandbox without the mounts below it, so
+that the command saw what those mounts hide.
+
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace, with a mount namespace of its own.
+"""
+import os
+import pwd
+import socket
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+HOME = pwd.getpwuid(0).pw_dir
+TOP = "/tmp/seunshare-test"
+RUNTIME = TOP + "/runtime"
+RUNUSER = TOP + "/runuser"
+
+# what the command finds at a name in its XDG_RUNTIME_DIR
+LOOK = """
+import os, stat, sys
+
+path = os.path.join(os.environ["XDG_RUNTIME_DIR"], sys.argv[1])
+if stat.S_ISSOCK(os.lstat(path).st_mode):
+    print("socket")
+for top, dirs, files in os.walk(path):
+    for name in files:
+        with open(os.path.join(top, name)) as f:
+            print(f.read())
+"""
+
+
+def seunshare(option, name):
+    "Return the exit status and the output of the command, and the messages"
+    cmd = ["./seunshare", "-h", HOME, "-r", RUNUSER, option, name,
+           "--", sys.executable, "-c", LOOK, name]
+    p = subprocess.run(cmd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
+                       stderr=subprocess.PIPE, universal_newlines=True,
+                       env=dict(os.environ, XDG_RUNTIME_DIR=RUNTIME),
+                       timeout=60)
+    return p.returncode, p.stdout, p.stderr
+
+
+# The exit status of the probe below when the capabilities cannot be dropped:
+# not one that Python ends with for an error of the probe itself.
+NO_CAPABILITY_DROP = 77
+
+# What seunshare does first, see drop_caps() there.
+CAPABILITY_DROP = """
+import ctypes, sys
+NO_CAPABILITY_DROP = %d
+capng = ctypes.CDLL("libcap-ng.so.0")
+CAPS = 16    # CAPNG_SELECT_CAPS
+if capng.capng_have_capabilities(CAPS) != 0:    # CAPNG_NONE
+    capng.capng_clear(CAPS)
+    if capng.capng_lock() == -1 or capng.capng_apply(CAPS) == -1:
+        sys.exit(NO_CAPABILITY_DROP)
+""" % NO_CAPABILITY_DROP
+
+
+def require_capability_drop():
+    """Skip where a process cannot drop its capabilities the way seunshare
+    does, as in the user namespace of some containers: the mounts work
+    there, and seunshare still cannot run."""
+    status = subprocess.call([sys.executable, "-c", CAPABILITY_DROP])
+    if status == NO_CAPABILITY_DROP:
+        raise unittest.SkipTest("capabilities cannot be dropped here")
+    if status != 0:
+        raise RuntimeError("the probe of the capability drop failed")
+
+
+class SeunshareSocketTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        require_capability_drop()
+        # seunshare refuses directories that its caller does not own
+        if os.stat(HOME).st_uid != 0:
+            if subprocess.call(["mount", "-t", "tmpfs", "tmpfs", HOME]):
+                raise unittest.SkipTest("mount does not work here")
+        # nothing is made in the /tmp of the system
+        if subprocess.call(["mount", "-t", "tmpfs", "-o", "mode=1777",
+                            "tmpfs", "/tmp"]):
+            raise unittest.SkipTest("mount does not work here")
+        os.makedirs(RUNTIME + "/projects/keys")
+        os.makedirs(RUNTIME + "/pipewire-0")
+        os.makedirs(RUNUSER + "/projects")
+        os.makedirs(RUNUSER + "/pipewire")
+        for name in ("file", "projects/keys/key", "pipewire-0/key"):
+            with open(os.path.join(RUNTIME, name), "w") as f:
+                f.write("hidden")
+        # mounts over the keys, as an administrator may have made them
+        for name in ("projects/keys", "pipewire-0"):
+            if subprocess.call(["mount", "-t", "tmpfs", "tmpfs",
+                                os.path.join(RUNTIME, name)]):
+                raise unittest.SkipTest("mount does not work here")
+        cls.socket = socket.socket(socket.AF_UNIX)
+        cls.socket.bind(RUNTIME + "/wayland-9")
+
+    def refused(self, option, name, source=None):
+        status, output, messages = seunshare(option, name)
+        self.assertEqual((status, output), (255, ""))
+        self.assertIn("%s is not a socket" % (source or name), messages)
+
+    def test_socket(self):
+        "Verify that a socket is mounted in the sandbox"
+        self.assertEqual(seunshare("-W", "wayland-9"), (0, "socket\n", ""))
+
+    def test_directory(self):
+        "Verify that a directory is not mounted without the mounts below it"
+        self.refused("-W", "projects")
+
+    def test_runtime_directory(self):
+        "Verify that XDG_RUNTIME_DIR itself is not mounted"
+        self.refused("-W", ".")
+
+    def test_pipewire_directory(self):
+        "Verify that a directory in the place of the PipeWire socket is not mounted"
+        self.refused("-P", "pipewire", "pipewire-0")
+
+    def test_file(self):
+        "Verify that a file is refused before a mount point is made for it"
+        self.refused("-W", "file")
+        self.assertFalse(os.path.lexists(RUNUSER + "/file"))
+
+
+if __name__ == "__main__":
+    if os.getpid() == 1:
+        os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
+        unittest.main()
+    elif subprocess.call(UNSHARE + ["true"]) == 0:
+        os.execvp(UNSHARE[0], UNSHARE + [sys.executable] + sys.argv)
+    else:
+        print("User namespaces are required for this test")
-- 
2.56.1

