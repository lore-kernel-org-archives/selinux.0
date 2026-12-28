Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492193;
	b=u+u8pOp2rasDPaW6Iab7J6qYlYB4wv+i1a0T3q5QSPoPOgkvPLni9s2jzWncpuQP6358
	 Tdj4EdEfeaQAbhsAH6ZZk36wQ/v358FE1Hw5+xHkpTUdGsjnB56IJBvCGWBDEcSflYAel
	 XgQefFOaC3lc45zAk3PYtAeAKm/sjcsDdQ2usT3Cx1pEgjhwgseQGMAWfD04zLXH0iDW6
	 wIieDtuoB8fjmvoThPRp/5ceDZPV0ZyQy68UhVqsf5Kq0XoT0Ptr49Gqealb4/9jaSX7v
	 W4qdns1aB5pJigEbiFXJRubwhj/KF8u62wraLnCuIB5MioJy/GopfKywlh9cwt/x+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ShB7QgiIVcIVwBTOr9Ky+L83JXQyDqK0w7Kj4++13Bk=;
	b=NeyVFYiPneJVn93BEfa4Jq6wMjfWzrLOCtvzJ5hcuw8ZjaHPLRep0XsbSCpOXbnqlX9O
	 7sapT40khEBjd1mEiW7vlaTjJC1pFr9cp3wFgAyAzLJhIDkkAZlwL5bfzyfnb38fJlof/
	 sOF4UIr4oww5fffihBtAMApMrcYcxRUgv74Psv4Vr3tpX8bkZOEt8N6K4WCYTk7X2HCRs
	 5RAR0p1zNc1UN9VRmxDzgXh/wywl4t0BqZS3eqmgDTESYsujZxZK5WCn9XATCll8oUYBt
	 RpUx9FzmC7LS5Gdgw+8+QUuNt4V5kKxLmBTAHdNnamvFj4O+I6gBUhJER3JRKHUvgHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qs5HmZ0v;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E02606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E02606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qs5HmZ0v
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-952643d2dffso734750485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492192; x=1799096992; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ShB7QgiIVcIVwBTOr9Ky+L83JXQyDqK0w7Kj4++13Bk=;
        b=qs5HmZ0vZKx66/12WIG6FADnSD82hMR7xlqd7YWV7vA/FKvOO1nyIYu+PWeapdZS2m
         bEPsMmPDOIlKPJb49nykB74h5IfV02Zdsp79bAXoxA9EpJCr5puAUCLSbsNIogJ0Nuvl
         EvysGGzW7qa+a5rgHib4m+Q7GCC5ucBJl0+buY8OAO5jEVmNZJFvdTeuqdmu+5vVwloB
         VEapbypzXAK2Oz6mSQBTLWdGKjI1Jj8ovdARwlTPGjXhc5hRKchknfpPtpVxQxBv5pZ0
         sW8bpqSzKuahJLIGKlqVRyALMTzcx7ba2ptHl4s5eLK+sZGB1BrlZ/d6ACKqbmIV5LLK
         yCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492192; x=1799096992;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ShB7QgiIVcIVwBTOr9Ky+L83JXQyDqK0w7Kj4++13Bk=;
        b=IMzq97pQ1wFn4UQMJGfQ7I2KpGNajMShFVxDlIyuTzlGEHVfDjhOn85ilF0BxiC3zD
         oo1jny8fmWLkiQSUjx+TIZhiJT0fZtjO/F+a87HeA+6H2DXk+dZwei+7e/8NzaOk2H26
         9K99yoUtwLkRSn5hITbHq7qB40pw8cdIfN8K5Y3kDgmSDL/bFLWAeTUEIiNl+wNsYCn0
         7UvaPUcwVDGZkhDBSpfby83Fm9Kn/+el4VPcM7YMRlzHzJu1iXXTGAzKi8w1DypDyfHZ
         eT+TsStXANmVKpkd9wgm5ztQPvoDAYxGXz00NFMf9iWt8m6H+GYHpvgY4jzBLbqVkma8
         +GGQ==
X-Gm-Message-State: AB4q+uFMNZ86Zf9LG71DRQDjF138XKQrngI3lvx1+7e9U0jxBbwERhQr
	QcFLJnAwyPHSa0QiMWuGElXbO8TDay6cYhvg2lsDXUnaWTxLisNWXBGRJm/fXIbi
X-Gm-Gg: AZFdTZdCou6ybwSAiCAh2+AX0yulDIYkT0/JNhaCunwT9ta5ddk1s+ha7mwk6mKKx5d
	Bi5Tzah2m6+0VDqRuIUFoGPqP26EhVfw10ekXwG9J58dHhSH3IDaZw3/EnmUGHcR/PglBYfQDoP
	WBmRKBUB6z5zIln2Ssk0klLu0H/izbFREk2SNROaJ3VEBYq4WReTF7VGEApe+cOGUhhrtIFhGlP
	PquWU1sdLW9oOexOWm+JgBUudYZ7ZRmpgZOxRFPeFRe56MkPiK7+3ILAEaXiiBHoDJKBEnnvs+N
	zyEuT6kQFapNjNHzj0Kyvfisf/333GzaXkP4Ygcx4IuL0NS9GvCgJeitSkrPRe9rp7o+3pvfOLf
	mVtRvZ7xUTLblMqUZF9/nN42JJFEeIqZbNfyXT3MGgzgOU9v05TO8yeFK+vVk7WgCoTy4MvNPka
	wetz3jamAj2Q2/TwCN2+7KfAK03I8vdr1H39zgLg8V3+1207HXOIxnZSO3yyMpBp8Qk+QeLxIFr
	YKKvTLDUz5n8u+ARKMKBzUHTsJ1skXWdho6m5BmJ59lttB1NlDKfsQ3UvMiuS1ALePv/0MzpNZe
	n7+//xZ1EsVE+WZQiDGjsGJrqYhOIMEkPRHPAPFMaUD5Yk8r/DeFKbvrc+Gssy5pigirBw7PEyS
	C21jS/n6itYmxfKCwWvNBQ/GPjz7bs84xQs4/ZA4hq9rbL1rrr9CYDXRL6JTW9CkwfOKR3Ht1ha
	xcTSlii6XqJCBwaRIiJIsEJPE9K5HnmwEXikgPH1yaPIRNuEGYvOkegEuqaxdpKNmuZLp9
X-Received: by 2002:a05:620a:44ca:b0:94c:a27a:6006 with SMTP id af79cd13be357-956292640dbmr3882049385a.1.1798492191834;
        Mon, 28 Dec 2026 13:09:51 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 274/423] sandbox/seunshare: have rsync list the -t directory as the caller
Date: Mon, 28 Dec 2026 16:03:45 -0500
Message-ID: <20261228210648.3758819-274-stephen.smalley.work@gmail.com>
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

To copy the files of the -t directory into the sandbox, seunshare lists
the directory and gives rsync, which runs as the caller, one argument
for each entry: the name of the directory, a slash and the entry.

The listing is made with the fsuid of the caller, but with the
capabilities of seunshare, and CAP_SYS_PTRACE lists directories that
are not listed for the caller. In /proc/PID/map_files of a process that
has since executed a set-user-ID program, each entry is the address
range of a mapping, and the caller reads them from the command line of
rsync.

rsync looks up the name of the directory again. A program in another
sandbox of the caller, whose home directory the -t directory is in, can
put a symbolic link to the real home directory there once the listing
is done, and rsync then copies the files of that name from there into
the new sandbox, where the program gets at them when they are copied
back.

List the directory in the process that becomes rsync, after it has
dropped all privileges and has made the directory, which seunshare
holds open since it checked it, its working directory, and name the
entries relative to that, as the copy back does.

The test is skipped where a process cannot drop its capabilities the
way seunshare does, as in the user namespace of some containers: the
mounts that the test needs work there, and seunshare still cannot run.

Reference: ANT-2026-N9ZEG9ZP
Reference: ANT-2026-ASEBXS8Q
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                       |   1 +
 sandbox/seunshare.c                    |  96 +++++++-----
 sandbox/tests/test_seunshare_tmpdir.py | 197 +++++++++++++++++++++++++
 3 files changed, 259 insertions(+), 35 deletions(-)
 create mode 100644 sandbox/tests/test_seunshare_tmpdir.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index e910d3490dbf..53a2b6125d03 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -50,6 +50,7 @@ test: seunshare tests/fail_caps.so
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
 	@$(PYTHON) tests/test_seunshare_sockets.py -v
+	@$(PYTHON) tests/test_seunshare_tmpdir.py -v
 	@$(PYTHON) tests/test_seunshare_user_name.py -v
 	@$(PYTHON) tests/test_empty_name.py -v
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index fbd4ccc627a2..882cac4b0afe 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -240,6 +240,53 @@ static int spawn_command(char **cmd, uid_t uid, int cwd_fd)
 	return status;
 }
 
+static int rsynccmd(const char *src, const char *dst, char ***cmd);
+
+/*
+ * Copy what is in the directory src_fd, which is src, to dst with rsync.
+ *
+ * The directory is read by the process that becomes rsync, once it has
+ * dropped all privileges and is in that directory. With CAP_SYS_PTRACE, a
+ * directory like /proc/PID/map_files lists for seunshare what it does not
+ * list for the caller, and each name is an argument of a command that the
+ * caller can read.
+ */
+static int copy_in(int src_fd, const char *src, const char *dst, uid_t uid)
+{
+	char **cmd = NULL;
+	int childpid;
+	int status = -1;
+
+	childpid = fork();
+	if (childpid == -1) {
+		perror(_("Unable to fork"));
+		return status;
+	}
+
+	if (childpid == 0) {
+		if (drop_privs(uid) != 0)
+			exit(-1);
+
+		if (fchdir(src_fd) < 0) {
+			perror(_("Unable to change working directory"));
+			exit(-1);
+		}
+
+		if (rsynccmd(src, dst, &cmd) < 0)
+			exit(-1);
+
+		if (verbose > 1)
+			printf("spawn_command: %s\n", cmd[0]);
+
+		status = execv(cmd[0], cmd);
+		exit(status);
+	}
+
+	waitpid(childpid, &status, 0);
+	status_to_retval(status, status);
+	return status;
+}
+
 /**
  * Check file/directory ownership, struct stat * must be passed to the
  * functions.
@@ -543,31 +590,22 @@ static void free_args(char **args)
  * that it still is the directory that was validated, and list the files
  * using that fd.
  */
-static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
-		    char ***cmd)
+/*
+ * Build the rsync command that copies what is in the current directory,
+ * which is src, to dst. The names are relative to the current directory:
+ * rsync is to copy from the directory that was checked, and not from what
+ * the name of that directory leads to by the time rsync looks it up.
+ */
+static int rsynccmd(const char *src, const char *dst, char ***cmd)
 {
 	char **args;
 	struct dirent *entry;
-	struct stat sb;
 	DIR *dir;
-	int fd;
 	size_t capacity, index;
 
-	fd = pin_dir(src, &sb);
-	if (fd < 0)
-		return -1;
-
-	if (sb.st_dev != src_st->st_dev || sb.st_ino != src_st->st_ino) {
-		fprintf(stderr, _("%s was replaced by a different directory\n"),
-			src);
-		close(fd);
-		return -1;
-	}
-
-	dir = fdopendir(fd);
+	dir = opendir(".");
 	if (!dir) {
 		fprintf(stderr, _("Failed to open %s: %m\n"), src);
-		close(fd);
 		return -1;
 	}
 
@@ -615,7 +653,7 @@ static int rsynccmd(const char *src, struct stat *src_st, const char *dst,
 			args = resized;
 			*cmd = resized;
 		}
-		if (asprintf(&args[index], "%s/%s", src, entry->d_name) == -1) {
+		if (asprintf(&args[index], "./%s", entry->d_name) == -1) {
 			args[index] = NULL;
 			goto err;
 		}
@@ -890,12 +928,11 @@ err:
  * of the tmpdir then does not decide who reaches it.  That directory is
  * returned pinned as @parent_fd, for cleanup_tmpdir().
  */
-static char *create_tmpdir(const char *src, struct stat *src_st,
+static char *create_tmpdir(const char *src, int src_fd, struct stat *src_st,
 			   struct stat *out_st, int *parent_fd,
 			   struct passwd *pwd, const char *execcon)
 {
 	char *parent = NULL, *tmpdir = NULL;
-	char **cmd = NULL;
 	int fd_p = -1, fd_t = -1, fd_s = -1;
 	struct stat tmp_st;
 	char *con = NULL;
@@ -1025,18 +1062,7 @@ static char *create_tmpdir(const char *src, struct stat *src_st,
 		}
 	}
 
-	if (setfsuid_checked(0, pwd->pw_uid) < 0)
-		goto err;
-
-	if (rsynccmd(src, src_st, tmpdir, &cmd) < 0) {
-		goto err;
-	}
-
-	/* ok to not reach this if there is an error */
-	if (setfsuid_checked(pwd->pw_uid, 0) < 0)
-		goto err;
-
-	if (spawn_command(cmd, pwd->pw_uid, -1) != 0) {
+	if (copy_in(src_fd, src, tmpdir, pwd->pw_uid) != 0) {
 		fprintf(stderr,
 			_("Failed to populate runtime temporary directory\n"));
 		cleanup_tmpdir(tmpdir, fd_p, -1, pwd, 0);
@@ -1070,7 +1096,6 @@ good:
 		close(fd_t);
 	if (fd_s >= 0)
 		close(fd_s);
-	free_args(cmd);
 	freecon(con);
 	con = NULL;
 	return tmpdir;
@@ -1664,8 +1689,9 @@ int main(int argc, char **argv)
 
 	/* create runtime tmpdir */
 	if (tmpdir_s) {
-		tmpdir_r = create_tmpdir(tmpdir_s, &st_tmpdir_s, &st_tmpdir_r,
-					 &fd_tmpdir_p, pwd, execcon);
+		tmpdir_r = create_tmpdir(tmpdir_s, fd_tmpdir_s, &st_tmpdir_s,
+					 &st_tmpdir_r, &fd_tmpdir_p, pwd,
+					 execcon);
 		if (!tmpdir_r) {
 			fprintf(stderr,
 				_("Failed to create runtime temporary directory\n"));
diff --git a/sandbox/tests/test_seunshare_tmpdir.py b/sandbox/tests/test_seunshare_tmpdir.py
new file mode 100644
index 000000000000..cc3b0f98e64b
--- /dev/null
+++ b/sandbox/tests/test_seunshare_tmpdir.py
@@ -0,0 +1,197 @@
+"""Check how seunshare -t copies the files of the directory into the sandbox.
+
+seunshare listed the directory itself and gave rsync, which runs as the
+caller, one argument for each file, with the name of the directory in it.
+The listing was made with the capabilities of seunshare, which show names
+that the caller cannot list, and rsync looked up the name of the directory
+again, where a program in another sandbox may have put something else by
+then.
+
+rsync is replaced here by a program that records what it is asked to copy.
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace, with a mount namespace of its own.
+"""
+import json
+import os
+import pwd
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+HOME = pwd.getpwuid(0).pw_dir
+TOP = "/tmp/seunshare-test"
+TMPDIR = TOP + "/tmp"
+ELSEWHERE = TOP + "/elsewhere"
+RECORD = TOP + "/record"
+REPLACE = TOP + "/replace"
+
+RSYNC = """#!%s
+import json, os, shutil, sys
+
+args = sys.argv[1:]
+if "--delete" in args:
+    sys.exit(0)  # the copy back when the sandbox ends
+sources, target = args[args.index("--") + 1:-1], args[-1]
+if os.path.exists(%r):
+    # what a program in another sandbox does when the directory is listed
+    os.rename(%r, %r)
+    os.symlink(%r, %r)
+copied = {}
+for source in sources:
+    try:
+        if os.path.getsize(source) < 100:
+            with open(source) as f:
+                copied[os.path.basename(source)] = f.read()
+            shutil.copy(source, target)
+    except OSError:
+        pass
+with open(%r, "w") as f:
+    json.dump({"sources": sources, "copied": copied}, f)
+""" % (sys.executable, REPLACE, TMPDIR, TMPDIR + ".away", ELSEWHERE, TMPDIR,
+       RECORD)
+
+# a process whose mappings only a privileged process may list
+HIDDEN = """
+import ctypes, sys, time
+
+ctypes.CDLL(None).prctl(4, 0)  # PR_SET_DUMPABLE
+print("ready", flush=True)
+time.sleep(600)
+"""
+
+
+def seunshare(tmpdir):
+    "Return the exit status and the output of the command, and the record"
+    if os.path.exists(RECORD):
+        os.unlink(RECORD)
+    p = subprocess.run(["./seunshare", "-h", HOME, "-t", tmpdir, "--",
+                        "/usr/bin/cat", "/tmp/note"],
+                       stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
+                       stderr=subprocess.PIPE, universal_newlines=True,
+                       timeout=60)
+    record = None
+    if os.path.exists(RECORD):
+        with open(RECORD) as f:
+            record = json.load(f)
+    return p.returncode, p.stdout, record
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
+class SeunshareTmpdirTests(unittest.TestCase):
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
+        os.makedirs(TMPDIR)
+        os.makedirs(ELSEWHERE)
+        for directory, text in ((TMPDIR, "of the directory"),
+                                (ELSEWHERE, "from elsewhere")):
+            with open(directory + "/note", "w") as f:
+                f.write(text)
+        with open(TOP + "/rsync", "w") as f:
+            f.write(RSYNC)
+        os.chmod(TOP + "/rsync", 0o755)
+        if not os.path.exists("/usr/bin/rsync"):
+            # rsync is not installed: make a /usr/bin that it can be added to
+            os.mkdir(TOP + "/upper")
+            os.mkdir(TOP + "/work")
+            if subprocess.call(["mount", "-t", "overlay", "-o",
+                                "lowerdir=/usr/bin,upperdir=%s/upper,workdir=%s/work"
+                                % (TOP, TOP), "overlay", "/usr/bin"]):
+                raise unittest.SkipTest("mount does not work here")
+            with open("/usr/bin/rsync", "w"):
+                pass
+        if subprocess.call(["mount", "--bind", TOP + "/rsync",
+                            "/usr/bin/rsync"]):
+            raise unittest.SkipTest("mount does not work here")
+
+    def tearDown(self):
+        if os.path.exists(REPLACE):
+            os.unlink(REPLACE)
+        if os.path.islink(TMPDIR):
+            os.unlink(TMPDIR)
+            os.rename(TMPDIR + ".away", TMPDIR)
+
+    def test_copy(self):
+        "Verify that the files of the directory are in /tmp of the sandbox"
+        status, output, record = seunshare(TMPDIR)
+        self.assertEqual((status, output), (0, "of the directory"))
+        self.assertEqual(record["copied"], {"note": "of the directory"})
+
+    def test_replaced_directory(self):
+        "Verify that the files are copied from the directory that was listed"
+        with open(REPLACE, "w"):
+            pass
+        status, output, record = seunshare(TMPDIR)
+        self.assertTrue(os.path.islink(TMPDIR))
+        self.assertEqual(record["copied"], {"note": "of the directory"})
+
+    def test_listing(self):
+        "Verify that the directory is listed with the rights of the caller"
+        # the processes of this PID namespace
+        if subprocess.call(["mount", "-t", "proc", "proc", "/proc"]):
+            self.skipTest("mount does not work here")
+        hidden = subprocess.Popen([sys.executable, "-c", HIDDEN],
+                                  stdout=subprocess.PIPE)
+        self.addCleanup(hidden.wait)
+        self.addCleanup(hidden.kill)
+        self.addCleanup(hidden.stdout.close)
+        hidden.stdout.readline()
+        directory = "/proc/%d/map_files" % hidden.pid
+        self.assertTrue(os.listdir(directory))
+        # without capabilities, the mappings are not listed
+        listing = subprocess.run(["setpriv", "--bounding-set=-all",
+                                  "--inh-caps=-all", "ls", directory],
+                                 stdout=subprocess.PIPE,
+                                 stderr=subprocess.DEVNULL)
+        if listing.returncode == 0:
+            self.skipTest("the mappings are listed for anyone here")
+        status, output, record = seunshare(directory)
+        self.assertNotEqual(status, 0)
+        self.assertIsNone(record)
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

