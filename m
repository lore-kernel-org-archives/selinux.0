Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492037;
	b=BvgxFMriHHJQHIM4MUAfYPI+GVFqdWD2QYpdYU74RgIm6cy3otLaoR2UCuisvTRXSUzB
	 hOp6zGW9b+gDa2apGVGRSNTvBRPCHrhnZLkcQ8ANwPu2aMfhKxqvoHbOF5HG0vXsPuZUS
	 Siwey5TUyUYJJeqWp6rz+uwjexv/0DvTauEQNCVc+C9LY986bzzCFTH1tRi1hiLej1TUq
	 7N8oFIgUvmHlBCZu/OLj0Wu9hmrlJZYJ57YdT4BV44cJL3KiZXUH40YszqBPTupEmCnWL
	 RRHsDOUAzJYsvnPlhoqtqUaL2bR3LWQIlE+qiH/2t6pEz8Dg4NqPOkkWdSLHKNip0IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XxOVpf+CAMMLFNN7UUiZlNGkov3G7MG41SoXsiZGEE0=;
	b=ykoeEhjB33Yn43Yk/FkI6iTpHs3kdStbl0HWEVfx7lIZHWsirtdplTQNujNHj6Oxo/pf
	 l6lPDpyHvRww4SBnD4z6QzC9CdqtYYueCXBOV1SZHXFPKjQYxC20Whc2HuQttBDZlWNht
	 blRDcvw47VY8wZxOx+FjCNt1u4w7520bVO8EbUyEdlpWzTJtN2rSzYFhzxPAbdLyb/K2K
	 8kryachNs8zeUFix4ZXDW8wQxDMlaDHr2N5FdyaN2lmiB1zK1QfgLAcrC/muj/fYWNJB8
	 XG96aPyhUhviQQRY9SG0QTnZxBwgKymhfWY2+qSAB7d7VhmpiIZicuSDpSD0TpIO0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSO0XCnl;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5510606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5510606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSO0XCnl
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-954596b8e8cso609860785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492036; x=1799096836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XxOVpf+CAMMLFNN7UUiZlNGkov3G7MG41SoXsiZGEE0=;
        b=KSO0XCnlAJpwD9zua3W65f9vwUume76U34VMJZkSKn9DYnaI/rZWxQysAL81qIFnVE
         GCqPFYlFkdXvtMqmmGme6szCY6MBoZdzF8V0nAPX4hrXCubBWcZWjXCCF/baIecah+mX
         YwR/6ps/1MXKSBLyLSyIS4aCZTSE0p8MlqqSWDAoUoVJ8Lt9wQAcKftqSW6yq32hqaOL
         VLGgfvkz5NcVP+Za4FOTmvYmZBLM1j7u2TfavQxQChT51whBTfHSbWCpKGGqwOHZnniC
         CrgG7fsJRE9nX7URa35ZY75eNqCd8DIIIhOqI7bNSdBcnxIx/QoSGRqear/B5A6DOTzn
         01LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492036; x=1799096836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XxOVpf+CAMMLFNN7UUiZlNGkov3G7MG41SoXsiZGEE0=;
        b=xtm00ujpqghEQeeuYQnJXRvPgkcnMchm9ph4xdRJ4xu8BvS+juFJ+mJivOf9gMUWvp
         GKP7fmPXnHn1IEoN6MYiUIK8xRs75EMxN5KJkSO/AoKOXDtr/ovuWG0USjokJhCzKQoA
         IOdhHG90NC0br52WdUCw7pYkLvualin76IPHQKcaJF8KT1fc5ZIdc/lEhg9r7HSAcb1e
         KT6tA7+uYyT2wrkF7n29B6/Jrvb/V3E4Yo/sHtSW47jBj5Otknol8Z7NKpehA/LNCs9W
         SlN+JG7wFNVJ8heFFQAjPUP1339YlTKFQS9ZXJgUU3RgssDZFOwKxboOZGKoSduWEkAm
         sm+A==
X-Gm-Message-State: AB4q+uHNt87K5o8ARMR7BjvKhQ1t/4Lkw3hjODsHasebOQ7M4pzVC+Ky
	RMxPwJ/W/7d38Iv9sMUOyo0I2bl5tz+cJwTTtodUZf0LEgzSYFYDocA+TAXPjXF8
X-Gm-Gg: AZFdTZfbebnVLuZGRyMgF0vneevLvE5L0EE5PYqdGHLAcdXC78BIQo+hEneUszNfMJ9
	cUECRnKEHNzRWYzw2DSTEL3XwacjeEZq4UakrnvCEyDNJZrnYuVGXCVQqEz3bd/Wq67Du3eOX7B
	xutcEP5DkaikaN86KPqdnx3nXb4DvE8QNb9i0GtwwCr41ZRoi7mG+TSGL72k+GGq35p7fZtMdNk
	sKkLjyosTXa/BoQwTV+q6UWbU7eVoW2j9Xz+rq2BrlaYhzzCb3oAHeQXWVCdl1Hoo1tPFgODjCR
	mtb4Wfs/nxwLpNdOmEUbD4FPTgvzT78b2biDzvXOHiYVcPFcHIJLKeChMW7LH8pgbsbbxtOEB1M
	0nbxA3oo0IAf/yY5gcg7AFShbIpV/M2NTYfG9kK3CRlTaUtBb1Q40b3ISf+MrvpFj7jYM9Gp96l
	dRvH6Ws1MwweLzc5lPZP8QH8gH+z/kDFIBkQH6vNc9ttws/iw/eiMJ7JZUEzDCNo0d6stPC1kOK
	lQPD0yK/wyuB7NjRWKS0REX8dBB31kPwv6hXqaQpAtrukpiFtWNonKdQd4wzCojpD2i6+/yRSYn
	KIgH3UEesn3tIQz3mXjYmr6Wm2lt/KfKkfH4BhxsI3p28RxuwBIbWciUplH20ZvdnEli76KTeUS
	iJf6jce0T7vLhaj5nyPdoAnUNlJmtkr26g3R/wrG/ksenMe5apcXO02jTQS2v1OXv0kuSDxqME9
	EOKYKjDur+4i3KmZLMxdmyHvDpphyS/CmL/HHwJ5D3lsvQbE9ThHZqgLq5le2yZnAJd16u
X-Received: by 2002:a05:620a:a78d:b0:951:ff81:1d96 with SMTP id af79cd13be357-9562d089ecemr2580572185a.72.1798492035862;
        Mon, 28 Dec 2026 13:07:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 010/423] sandbox: keep the temporary directories of the sandbox private
Date: Mon, 28 Dec 2026 15:59:21 -0500
Message-ID: <20261228210648.3758819-10-stephen.smalley.work@gmail.com>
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

Without -H, -T or -R sandbox creates the home, tmp and runtime
directories of the sandbox directly in /tmp.  The home and the runtime
directory are mounted in the sandbox, and the sandboxed program owns
them: the mode 0700 that mkdtemp() gave them is the program's to
change, and the policy allows it.  A program in the sandbox can so open
the home to the other users of the system for as long as the sandbox
runs, pass them what it was given, and, where /tmp is not mounted
nosuid, leave a set-user-ID copy of a shell there that runs as the user
outside of the sandbox.

Create the three directories in one directory in /tmp instead, which
belongs to the user, keeps the default label and is not mounted in the
sandbox.  The program cannot reach that directory to change its mode,
so other users are kept out whatever the mode of the directories below
it becomes.  The directories are now /tmp/.sandbox_XXXXXXXX/home, tmp
and runuser, and are removed together.

A directory given with -H or -R stays where it is: say in sandbox(8)
and seunshare(8) that it should be in a directory that only the user
can search, and have the example in seunshare(8) do that.

Fixes: 31edb319affb ("policycoreutils: sandbox: rewrite /tmp handling")
Reference: ANT-2026-68TRUD8M
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/sandbox         | 37 +++++++++++++++++++++++--------------
 sandbox/sandbox.8       |  3 +++
 sandbox/seunshare.8     |  8 ++++++--
 sandbox/test_sandbox.py | 26 ++++++++++++++++++++++++++
 4 files changed, 58 insertions(+), 16 deletions(-)

diff --git a/sandbox/sandbox b/sandbox/sandbox
index cee353c506df..2f80d1d1b2d6 100644
--- a/sandbox/sandbox
+++ b/sandbox/sandbox
@@ -426,6 +426,7 @@ class Sandbox:
         self.__mount = False
         self.__level = None
         self.__reservation = None
+        self.__topdir = None
         self.__homedir = None
         self.__tmpdir = None
         self.__runuserdir = None
@@ -741,21 +742,37 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
         self.__execcon = "%s:%s:%s:%s" % (con[0], con[1], self.setype, level)
         self.__filecon = "%s:object_r:sandbox_file_t:%s" % (con[0], level)
 
+    def __mkdtemp(self, name):
+        # The sandboxed program owns the directories that are mounted for
+        # it, so their mode is its to change.  Create them in a directory
+        # of the user which is not mounted in the sandbox and does not have
+        # the label of the sandbox, so that the mode of that directory
+        # keeps other users out whatever the program does.
+        if not self.__topdir:
+            selinux.setfscreatecon(None)
+            try:
+                self.__topdir = mkdtemp(dir="/tmp", prefix=".sandbox_")
+            finally:
+                selinux.setfscreatecon(self.__filecon)
+        path = os.path.join(self.__topdir, name)
+        os.mkdir(path, 0o700)
+        return path
+
     def __setup_dir(self):
         selinux.setfscreatecon(self.__filecon)
         if self.__options.homedir:
             self.__homedir = self.__options.homedir
         else:
-            self.__homedir = mkdtemp(dir="/tmp", prefix=".sandbox_home_")
+            self.__homedir = self.__mkdtemp("home")
 
         if self.__options.tmpdir:
             self.__tmpdir = self.__options.tmpdir
         else:
-            self.__tmpdir = mkdtemp(dir="/tmp", prefix=".sandbox_tmp_")
+            self.__tmpdir = self.__mkdtemp("tmp")
         if self.__options.runuserdir:
             self.__runuserdir = self.__options.runuserdir
         else:
-            self.__runuserdir = mkdtemp(dir="/tmp", prefix=".sandbox_runuser_")
+            self.__runuserdir = self.__mkdtemp("runuser")
         self.__copyfiles()
         selinux.chcon(self.__homedir, self.__filecon, recursive=True)
         selinux.chcon(self.__tmpdir, self.__filecon, recursive=True)
@@ -843,18 +860,10 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
                 # Keep the directories: they hold the only edited copy.
                 return 1
 
-            if self.__homedir and not self.__options.homedir:
-                if self.__options.shred:
-                    self.shred(self.__homedir)
-                shutil.rmtree(self.__homedir)
-            if self.__tmpdir and not self.__options.tmpdir:
-                if self.__options.shred:
-                    self.shred(self.__tmpdir)
-                shutil.rmtree(self.__tmpdir)
-            if self.__runuserdir and not self.__options.runuserdir:
+            if self.__topdir:
                 if self.__options.shred:
-                    self.shred(self.__runuserdir)
-                shutil.rmtree(self.__runuserdir)
+                    self.shred(self.__topdir)
+                shutil.rmtree(self.__topdir)
 
     def shred(self, path):
         for root, dirs, files, dirfd in os.fwalk(path, follow_symlinks=False):
diff --git a/sandbox/sandbox.8 b/sandbox/sandbox.8
index 2f4778c6aae0..97e798e0abb5 100644
--- a/sandbox/sandbox.8
+++ b/sandbox/sandbox.8
@@ -36,6 +36,9 @@ and can have left symbolic links there.
 .B sandbox
 refuses a file name, given as an argument of the command or with \-i or \-I, that leads through
 a symbolic link in such a directory to a file outside of it which would be copied into the sandbox.
+The sandboxed program owns the directories that are mounted for it and can change their mode.
+The temporary directories are therefore created in a directory that only the user can search;
+a directory given with \-H or \-R should be in such a directory as well.
 .TP
 \fB\-i\fR \fB\-\-include\fR
 Copy this file into the appropriate temporary sandbox directory. Command can be repeated.
diff --git a/sandbox/seunshare.8 b/sandbox/seunshare.8
index 95eb9c88e1af..814e11038821 100644
--- a/sandbox/seunshare.8
+++ b/sandbox/seunshare.8
@@ -20,6 +20,10 @@ Use alternate temporary directory to mount on /tmp. tmpdir must be owned by the
 .TP
 \fB\-r\ runuserdir
 Use alternate temporary directory to mount on XDG_RUNTIME_DIR (/run/user/$UID). runuserdir must be owned by the user
+.PP
+The application owns homedir and runuserdir and can change their mode, so
+that other users can reach what it puts there unless these directories are
+in a directory that only the user can search.
 .TP
 \fB\-C --capabilities\fR
 Retained for compatibility; has no effect. seunshare always drops all
@@ -39,8 +43,8 @@ Verbose output
 .SH EXAMPLE
 .nf
 Run bash with temporary /home and /tmp directory
-# USERHOMEDIR=`mktemp -d /tmp/home.XXXXXX`; USERTEMPDIR=`mktemp -d /tmp/temp.XXXXXX`
-# seunshare -v -h ${USERHOMEDIR} -t ${USERTEMPDIR} -- /bin/bash
+# TOPDIR=`mktemp -d /tmp/seunshare.XXXXXX`; mkdir ${TOPDIR}/home ${TOPDIR}/tmp
+# seunshare -v -h ${TOPDIR}/home -t ${TOPDIR}/tmp -- /bin/bash
 
 .SH "SEE ALSO"
 .TP
diff --git a/sandbox/test_sandbox.py b/sandbox/test_sandbox.py
index fd327b770760..5a3d892b3bf8 100644
--- a/sandbox/test_sandbox.py
+++ b/sandbox/test_sandbox.py
@@ -1,4 +1,5 @@
 import unittest
+import glob
 import importlib.machinery
 import importlib.util
 import os
@@ -109,6 +110,31 @@ class SandboxTests(unittest.TestCase):
         out, err = p.communicate()
         self.assertSuccess(p.returncode, err)
 
+    def test_dirs_closed_to_others(self):
+        "Verify that the sandbox cannot open its directories to other users"
+        before = set(glob.glob("/tmp/.sandbox_*"))
+        p = Popen([sys.executable, 'sandbox', '-M', '/bin/sh', '-c',
+                   'chmod 777 "$HOME"; echo ready; read line'],
+                  stdin=PIPE, stdout=PIPE, stderr=PIPE)
+        if p.stdout.readline() != b'ready\n':
+            # stderr is only read here: it is empty while all is well
+            out, err = p.communicate()
+            self.fail("sandbox did not run the command: %r" % err)
+        try:
+            ours = [d for d in set(glob.glob("/tmp/.sandbox_*")) - before
+                    if os.lstat(d).st_uid == os.getuid()]
+            self.assertTrue(ours)
+            opened = 0
+            for d in ours:
+                self.assertEqual(os.lstat(d).st_mode & 0o077, 0, d)
+                opened += len([b for b in glob.glob(d + "/*")
+                               if os.lstat(b).st_mode & 0o007 == 0o007])
+            # the chmod did work, on a directory below
+            self.assertEqual(opened, 1)
+        finally:
+            out, err = p.communicate(b'\n')
+        self.assertSuccess(p.returncode, err)
+
     def test_link_out_of_homedir(self):
         "Verify that a link in the homedir to a file outside is not followed"
         homedir = mkdtemp(dir="/tmp", prefix=".sandbox_test")
-- 
2.56.1

