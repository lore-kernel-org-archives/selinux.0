Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492042;
	b=pH00Aj6npzR45gvaffM05z+SpT8NHFRoUy9O2/Jik9MSAJhOFleFrHucHT3Ukl8ccJy4
	 AT0U07MA3ri6SI1TYdy/FYtenFTvd5JlWGe/Cje3HsGIDUrQ6Bcn0TKkYQePXEbkh9zNy
	 1uZQzV4iA8gzYuP4p5y/LcNwjrwJvV5LXWNFK5i9uGocxilVkZgqcOb+kpS4axUPvLRK2
	 YCD9c7hPLlsiKdteoltTLpKJNm+jBVv/fb6oAh000FPsvnSoqVCqpP6cUv0ou9K5sunXq
	 BhoYtjOjjEUgZJjqGSccUxztk0txnRsbySr3RhlC/V3RziXcB4X2wx2i+r2pJQP/7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rbCrg/RHiYKdwXQ1uCRR0wdgVqfkip+vTMTa6reKQbY=;
	b=XnkQn02MvJ0OfMLgW8sEn3xtTmDktTONBC0cEOz+wEjglFBNtgP2J/LUbbR2+HdJqKI2
	 vd7zT6S5W8D3cIJWlc1irXtaBtST3/vDguHI2rESLjPeVsVldOCTpsEfAwH7V0pvKS3TU
	 cj+bgvWNSyvQLN/vcdndFD4B9BYYVdxYPk4GQlj/88FsJrB7sLrnK7kj6abQro0vG1cny
	 n5UIZWpDkkkh4e3eslRe50LACGdsMhEtjPOXb1/U77EYVaPfVlXCwm13EgvjP7c+dz+Eq
	 OuH8XCtNNpzA7CJ1xCtX+ZvDta4rNN9HHc+HpqQFqnh41xSBehLmCKZgJ5kxNW8nvvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBA4qG8o;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622D1606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 622D1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBA4qG8o
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-954596b8e8cso609866285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492040; x=1799096840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rbCrg/RHiYKdwXQ1uCRR0wdgVqfkip+vTMTa6reKQbY=;
        b=ZBA4qG8opM1tG7gaBptdQSdq2cdkeydJbjczoNQUJPzyGbA9HVPlIk8/BoZ11Pta+y
         69hP9Bmu8jKlcnni8JabQDUTww9gOG+7c9H+y736eKKY02A29/iAtZHv4q/PPckVu2ZX
         jxzII5kn5vPZ/soSx4Pw1MGj3t6Uz54K9k3RQiV97H2opUpmd5pWnAAtVJbPgXOWB42d
         PPNIGLenHA/qh05zC3YVJXveG5NxX3I0BCjkuG+bI1i1r1oomTs6Y9oX/htD3zOL7C4e
         pDrPFB7EC3uE11eDFwSgEbE3HxRV67KuhI/aPrCDqDDvQ5/Au5v3efvRYbWGxT9R+wO1
         LOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492040; x=1799096840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rbCrg/RHiYKdwXQ1uCRR0wdgVqfkip+vTMTa6reKQbY=;
        b=tHgmqK6NmQ+ArLbjkRxIXXlAsqEhnNtx7YXmeeCINFstvmCgYsiCGVpqXtygeLjP4l
         ke6dfUsQmSzdH6gKgDD/aW9ISbLiM5wbogr85ZiZOrt/Q4nbenpy2cv1R3dqrGBdR816
         WxjWMh6+yq8pdCZnjHSyLu00XeENn5uBEKQxF9yVzWTaJOqV5VkMWrcvmeFmWrReJirm
         N7G3OeCnDPtIIeQmE71zWFYytU9RISk27eTeGwVwWdHmOtJkhtyrfJZfsxOXn2Pj4mkb
         H5bPHVjJL7rvwnPqfy+XVcv0ZGjuneO2eZek5RbNAsERWtLR/Oxn4RlSoKu4hjozwqEZ
         ul3w==
X-Gm-Message-State: AB4q+uHIi8LTDitWM6L5hCQES64PN01Psq8cOzM5NSjPgUGzyZPLggPY
	FRMmsGp3b3IrrFNzLwYpS1VUb2ueTX7ZNkxKCAfea2IzcRzAfVeggPiIYAwHX8bw
X-Gm-Gg: AZFdTZdOhA+5JRRPXCBGsAVnbL63AgpCQMjxPQzBHZ55xMnHlhKl1Q2vmFC5Sj7cqn4
	V0CM/7VX84AKO9giqA7geJnAKVApCYlCskAJETtem3kZNFW14LeYvyUZ7KCk4dI0nNubi7a4AVP
	/9msqovN3FkqhyviReVlXNr6RHkHB5tpaD6KbzfSyv0FsNGO5GePcmk2KFJJ+dr1Y9+IFwP7Ov8
	q6rwvYQXiM/OReT6ID81o3XOsw1LiyNLNslul5mlIx2iKLtry+L5whoOYCAZl4ylEAelhfYIlDH
	CePlJfyg8c72qOJcNSIUts2UeLguBPfzNOH4aukx0Lu+XtBLdPJz7QM8owp6qJCiPHDD6BXdPTa
	n5XRqIIayad8xk4NRiwynzXNKVBRUUy3WYuOZYSitVqHCxJbGijVrZ3zQIs8ztGCMfxkWyOxWAH
	Vu0+wMYWTrX4aWXGisntAkjcdK2calH3XFExHgnS2D7K323iGT4QC2ajl/YYTNxDW+wOqfxGX5t
	wpV8DfUlT1HBSyZhpTCg6RbAAIVVqIE3tItAVbqgi/ANM8PqrRNTMjhLOSwvZeQjpaJsva6WKuq
	QuJ0+gz6dy2xwDR4056gvtVLaFAW/XSjFk8pIjmvBun40y/vYvy7nPzPnV4mk1Q04redso3qEMg
	PbvrxyTn3UDDGAIvVy2nRSNNySqzUZWotYRSgeLn//G3i86vtSMvMFiMIx9a4e63ajzi4sOVBGt
	9ZcKx/INjRlWa+e0bicP1Z0PEVFywj7/6lyti58Ys8uip85JMDt3zvUnc4njVH2nJbRw2B
X-Received: by 2002:a05:620a:d95:b0:964:8e23:9a8a with SMTP id af79cd13be357-9648e239f00mr740969285a.1.1798492040136;
        Mon, 28 Dec 2026 13:07:20 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 017/423] sandbox/seunshare: run the command under an init of seunshare's own
Date: Mon, 28 Dec 2026 15:59:28 -0500
Message-ID: <20261228210648.3758819-17-stephen.smalley.work@gmail.com>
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

seunshare runs the command as the init of a PID namespace, so that the
kernel kills what the command leaves behind, and waits for an
intermediate process outside the namespace which forks the command and
relays its exit status. This has drawbacks:

- The kernel spares an init the signals which it does not handle.
  Ctrl-C no longer ends "seunshare -h DIR -- /bin/sleep 600", and a
  SIGTERM from "killall -Z", which seunshare recommends, is lost.
- The orphans of the namespace become children of the command, which
  hardly any command reaps.
- The intermediate process is in the process group of the command and
  runs as the same user. A command which signals its own process
  group, with kill(0, SIGKILL) for one, ends the intermediate process
  but not itself, being the init: seunshare returns while the command
  runs on.
- seunshare has no hold on the init of the namespace. It can only
  signal the process group, and for that the policy has to let it
  signal the domain of the sandbox.

Make the process which sets up the sandbox the init of the namespace.
seunshare starts it with clone(CLONE_NEWPID | SIGCHLD), as its own
child, and it takes the new session. It forks the command, which alone
takes the context of the sandbox, waits as the intermediate process
did, reaping whatever exits, and exits with the status of the command,
upon which the kernel kills the rest of the namespace. A ptrace stop of
a child that made it its tracer now has it end the sandbox by exiting,
with the status of a SIGKILL as before.

Nothing in the namespace can end this init, since it handles no signal,
and it keeps the domain of seunshare. seunshare forwards SIGINT to its
process group and waits for it as before.

When the setup of seunshare itself failed after the sandbox had been
started, which is when it cannot drop its capabilities, it returned an
error and left the sandbox running, with nothing waiting for it. That
is older than this change, but the caller relies on the sandbox being
gone when seunshare returns. Kill the init, with which the kernel ends
the namespace, and wait for it. On that error, and when the sandbox
cannot be started at all, also remove the runtime temporary directory,
which was left in /tmp, without copying it back to the -t directory.

The test is skipped where a process cannot drop its capabilities the
way seunshare does, as in the user namespace of some containers: the
mounts that the test needs work there, and seunshare still cannot run.

Reference: ANT-2026-EKODICEF
Reference: ANT-2026-GMQ3SZ4U
Fixes: 717463e8d514 ("sandbox/seunshare: run the sandbox in its own PID namespace")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 sandbox/Makefile                        |   8 +-
 sandbox/seunshare.8                     |  14 ++
 sandbox/seunshare.c                     | 216 +++++++++++---------
 sandbox/tests/fail_caps.c               |  38 ++++
 sandbox/tests/test_seunshare_signals.py | 253 ++++++++++++++++++++++++
 5 files changed, 438 insertions(+), 91 deletions(-)
 create mode 100644 sandbox/tests/fail_caps.c
 create mode 100644 sandbox/tests/test_seunshare_signals.py

diff --git a/sandbox/Makefile b/sandbox/Makefile
index 2b09f63b460e..51b1731d03c6 100644
--- a/sandbox/Makefile
+++ b/sandbox/Makefile
@@ -43,7 +43,10 @@ install: all
 	install -m 644 sandbox.conf $(DESTDIR)$(SYSCONFDIR)/sandbox
 	(cd po && $(MAKE) $@)
 
-test: seunshare
+tests/fail_caps.so: tests/fail_caps.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -shared -fPIC -o $@ $< -ldl
+
+test: seunshare tests/fail_caps.so
 	@$(PYTHON) test_sandbox.py -v
 	@$(PYTHON) tests/test_o_path.py -v
 	@$(PYTHON) tests/test_seunshare_user_name.py -v
@@ -51,9 +54,10 @@ test: seunshare
 	@$(PYTHON) tests/test_seunshare_ptrace.py -v
 	@$(PYTHON) test_sandboxX.py -v
 	@$(PYTHON) tests/test_save_prompt.py -v
+	@$(PYTHON) tests/test_seunshare_signals.py -v
 
 clean:
-	-rm -f seunshare *.o *~
+	-rm -f seunshare *.o *~ tests/*.so
 	(cd po && $(MAKE) $@)
 
 relabel:
diff --git a/sandbox/seunshare.8 b/sandbox/seunshare.8
index 814e11038821..9123ca2269e8 100644
--- a/sandbox/seunshare.8
+++ b/sandbox/seunshare.8
@@ -10,6 +10,20 @@ seunshare \- Run cmd with alternate homedir, tmpdir and/or SELinux context
 Run the
 .I executable
 within the specified context, using custom home directory and /tmp directory. The seunshare command unshares from the default namespace, then mounts the specified homedir and tmpdir over the default homedir and /tmp. Finally it tells the kernel to execute the application under the specified SELinux context.
+.PP
+The
+.I executable
+runs in a new PID namespace, in a session of its own. The first process of
+the namespace is a process of
+.B seunshare
+that waits for the
+.IR executable :
+when the
+.I executable
+exits, every process that is left in the namespace is killed.
+.B seunshare
+passes SIGINT on to the process group of the
+.IR executable .
 
 .TP
 \fB\-h homedir\fR
diff --git a/sandbox/seunshare.c b/sandbox/seunshare.c
index b6b5d2d00ef8..3d45d37259e8 100644
--- a/sandbox/seunshare.c
+++ b/sandbox/seunshare.c
@@ -15,6 +15,7 @@
 #include <sys/xattr.h>
 #include <syslog.h>
 #include <sys/mount.h>
+#include <sys/mman.h>
 #ifdef __NR_openat2
 #include <linux/openat2.h>
 #endif
@@ -62,6 +63,7 @@
 #endif
 
 #define DEFAULT_PATH "/usr/bin:/bin"
+#define SANDBOX_STACK_SIZE (1024 * 1024)
 #define USAGE_STRING \
 	_("USAGE: seunshare [ -v ] [ -C ] [ -k ] [ -t tmpdir ] [ -h homedir ] \
 [ -r runuserdir ] [ -P pipewiresocket ] [ -W waylandsocket ] [ -Z CONTEXT ] -- executable [args] ")
@@ -893,6 +895,41 @@ good:
 	return tmpdir;
 }
 
+/**
+ * As the init of the PID namespace, wait until the command is gone and
+ * return its exit status. The exit of this process then has the kernel kill
+ * what the command has left behind.
+ *
+ * Only the exit of the command ends the wait. Any thread of the command can
+ * make this process its tracer with PTRACE_TRACEME: waitpid() then also
+ * returns for the stops of that thread, and the exit of the command is not
+ * reported until the thread has been reaped, so wait for any child.
+ */
+static int wait_for_command(pid_t cmd)
+{
+	pid_t pid;
+	int status;
+
+	for (;;) {
+		/* this reaps the orphans of the namespace as well */
+		pid = waitpid(-1, &status, __WALL);
+		if (pid < 0 && errno == EINTR)
+			continue;
+		if (pid < 0)
+			return -1;
+		/*
+		 * Nobody would resume a stopped tracee, so end the sandbox
+		 * as a SIGKILL would.
+		 */
+		if (WIFSTOPPED(status))
+			return 128 + SIGKILL;
+		if (pid == cmd)
+			break;
+	}
+	status_to_retval(status, status);
+	return status;
+}
+
 /* What the sandbox takes over from main(). */
 struct sandbox_args {
 	uid_t uid;
@@ -911,8 +948,13 @@ struct sandbox_args {
 };
 
 /**
- * Set up the namespace of the sandbox and run the command in it. This does
- * not return.
+ * Set up the sandbox, run the command in it and stay as the init of the PID
+ * namespace until the command is gone. This is the start function of clone()
+ * and does not return.
+ *
+ * The command is not the init itself: an init is spared the signals which it
+ * does not handle, has to reap the orphans of its namespace, and can only be
+ * ended by a signal that the policy allows seunshare for its domain.
  */
 static int sandbox_init(void *arg)
 {
@@ -940,6 +982,24 @@ static int sandbox_init(void *arg)
 	int fd_runuserdir_s = -1, fd_runtime_dir = -1;
 	int fd_tmpdir_r = -1, fd_tmp = -1, fd_var_tmp = -1;
 	struct stat sb;
+	pid_t cmd_pid = -1;
+
+	/*
+	 * PID 1 of the new namespace. The handler of seunshare is not for
+	 * this process nor for the command. It handles no signal, so that
+	 * nothing in the namespace can end it.
+	 */
+	signal(SIGINT, SIG_DFL);
+
+	/*
+	 * Take a new session, so that the terminal signals seunshare alone
+	 * and its kill(-child, ...) addresses this process group, which the
+	 * command and its well-behaved descendants stay in.
+	 */
+	if (setsid() == (pid_t)-1) {
+		perror(_("setsid"));
+		goto childerr;
+	}
 
 	if (unshare(CLONE_NEWNS) < 0) {
 		perror(_("Failed to unshare"));
@@ -1161,24 +1221,38 @@ static int sandbox_init(void *arg)
 		goto childerr;
 	}
 
-	/* selinux context */
-	if (execcon) {
-		/* try dyntransition, since no_new_privs can interfere
-		 * with setexeccon */
-		if (setcon(execcon) != 0) {
-			/* failed; fall back to setexeccon */
-			if (setexeccon(execcon) != 0) {
-				fprintf(stderr,
-					_("Could not set exec context to %s. %s\n"),
-					execcon, strerror(errno));
-				goto childerr;
+	/*
+	 * Only the command takes the context of the sandbox. This process
+	 * keeps that of seunshare, which may therefore signal it whatever
+	 * the policy says about the domain of the sandbox.
+	 */
+	fflush(NULL);
+	cmd_pid = fork();
+	if (cmd_pid == -1) {
+		perror(_("Unable to fork"));
+		goto childerr;
+	}
+
+	if (cmd_pid == 0) {
+		/* selinux context */
+		if (execcon) {
+			/* try dyntransition, since no_new_privs can interfere
+			 * with setexeccon */
+			if (setcon(execcon) != 0) {
+				/* failed; fall back to setexeccon */
+				if (setexeccon(execcon) != 0) {
+					fprintf(stderr,
+						_("Could not set exec context to %s. %s\n"),
+						execcon, strerror(errno));
+					goto childerr;
+				}
 			}
 		}
-	}
 
-	execv(cmd[0], cmd);
-	fprintf(stderr, _("Failed to execute command %s: %s\n"), cmd[0],
-		strerror(errno));
+		execv(cmd[0], cmd);
+		fprintf(stderr, _("Failed to execute command %s: %s\n"), cmd[0],
+			strerror(errno));
+	}
 childerr:
 	if (fd_homedir_s >= 0)
 		close(fd_homedir_s);
@@ -1199,6 +1273,8 @@ childerr:
 	free(LANG);
 	free(RUNTIME_DIR);
 	free(XDG_SESSION_TYPE);
+	if (cmd_pid > 0)
+		exit(wait_for_command(cmd_pid));
 	exit(-1);
 }
 
@@ -1226,6 +1302,7 @@ int main(int argc, char **argv)
 	int fd;
 	int fd_tmpdir_s = -1;
 	struct sandbox_args args;
+	char *stack;
 
 	const struct option long_options[] = {
 		{ "homedir", 1, NULL, 'h' },	  { "tmpdir", 1, NULL, 't' },
@@ -1406,85 +1483,41 @@ int main(int argc, char **argv)
 	args.execcon = execcon;
 	args.cmd = argv + optind;
 
-	/* spawn child process */
-	child = fork();
+	/*
+	 * Start the sandbox in a PID namespace of its own. Its init waits
+	 * for the command and exits with its status. The kernel then
+	 * SIGKILLs every other process of the namespace regardless of
+	 * process group, and does so before the exit is reported here.
+	 */
+	stack = mmap(NULL, 2 * SANDBOX_STACK_SIZE, PROT_READ | PROT_WRITE,
+		     MAP_PRIVATE | MAP_ANONYMOUS | MAP_STACK, -1, 0);
+	if (stack == MAP_FAILED) {
+		perror(_("Unable to allocate the stack of the sandbox"));
+		goto err;
+	}
+	/* The middle is right for either direction of stack growth. */
+	child = clone(sandbox_init, stack + SANDBOX_STACK_SIZE,
+		      CLONE_NEWPID | SIGCHLD, &args);
 	if (child == -1) {
-		perror(_("Unable to fork"));
+		perror(_("Failed to create PID namespace"));
+		munmap(stack, 2 * SANDBOX_STACK_SIZE);
 		goto err;
 	}
+	/* The sandbox runs on a copy of it. */
+	munmap(stack, 2 * SANDBOX_STACK_SIZE);
 
-	if (child == 0) {
-		pid_t sandbox;
-
+	if (drop_caps() == -1) {
 		/*
-		 * Put the sandbox in its own PID namespace so that when its
-		 * init (the sandboxed command) exits, the kernel SIGKILLs
-		 * every remaining descendant regardless of process group,
-		 * and does so before the parent's waitpid() can return.
-		 *
-		 * unshare(CLONE_NEWPID) affects subsequent children only,
-		 * so fork once more; this intermediate process is what the
-		 * parent waits on and just relays the sandbox exit status.
-		 * Take a new session first so the parent's kill(-child, ...)
-		 * addresses this process group, which the sandbox and its
-		 * well-behaved descendants stay in.
+		 * The sandbox is running, and the caller is told that it
+		 * failed: do not leave it behind. With its init the kernel
+		 * kills everything in the namespace. If it cannot be ended,
+		 * still do not return before it is gone.
 		 */
-		if (setsid() == (pid_t)-1) {
-			perror(_("setsid"));
-			exit(-1);
-		}
-		if (unshare(CLONE_NEWPID) < 0) {
-			perror(_("Failed to create PID namespace"));
-			exit(-1);
-		}
-		sandbox = fork();
-		if (sandbox == -1) {
-			perror(_("Unable to fork"));
-			exit(-1);
-		}
-		if (sandbox > 0) {
-			pid_t pid;
-			int st;
-
-			/*
-			 * Ignore forwarded signals so this process outlives
-			 * the sandbox and the PID namespace guarantee holds;
-			 * the process-group signal reaches the sandbox
-			 * directly.
-			 */
-			signal(SIGINT, SIG_IGN);
-			signal(SIGHUP, SIG_IGN);
-			signal(SIGTERM, SIG_IGN);
-			signal(SIGQUIT, SIG_IGN);
-
-			/*
-			 * Only the exit of the sandbox ends the wait. Any
-			 * thread of the sandbox can make this process its
-			 * tracer with PTRACE_TRACEME: waitpid() then also
-			 * returns for the stops of that thread, and the exit
-			 * of the sandbox is not reported until the thread has
-			 * been reaped, so wait for any child. Nobody would
-			 * resume a stopped tracee, so kill the sandbox.
-			 */
-			do {
-				pid = waitpid(-1, &st, __WALL);
-				if (pid < 0 && errno == EINTR)
-					continue;
-				if (pid < 0)
-					exit(-1);
-				if (WIFSTOPPED(st))
-					kill(sandbox, SIGKILL);
-			} while (pid != sandbox || WIFSTOPPED(st));
-			status_to_retval(st, st);
-			exit(st);
-		}
-
-		/* PID 1 in the new namespace from here on. */
-		exit(sandbox_init(&args));
-	}
-
-	if (drop_caps() == -1)
+		if (kill(child, SIGKILL) < 0)
+			perror(_("Failed to end the sandbox"));
+		(void)wait_for_sandbox();
 		goto err;
+	}
 
 	status = wait_for_sandbox();
 
@@ -1495,8 +1528,13 @@ int main(int argc, char **argv)
 
 	if (tmpdir_r)
 		cleanup_tmpdir(tmpdir_r, fd_tmpdir_s, pwd, 1);
+	goto out;
 
 err:
+	/* No command has run to its end: there is nothing to copy back. */
+	if (tmpdir_r)
+		cleanup_tmpdir(tmpdir_r, fd_tmpdir_s, pwd, 0);
+out:
 	if (fd_tmpdir_s >= 0)
 		close(fd_tmpdir_s);
 	free(tmpdir_r);
diff --git a/sandbox/tests/fail_caps.c b/sandbox/tests/fail_caps.c
new file mode 100644
index 000000000000..7e9973ebc3f5
--- /dev/null
+++ b/sandbox/tests/fail_caps.c
@@ -0,0 +1,38 @@
+/*
+ * Preloaded into seunshare by test_seunshare_signals.py: seunshare itself
+ * fails to drop its capabilities. The helpers that it forks and the
+ * processes in the PID namespace of the sandbox do not.
+ */
+#define _GNU_SOURCE
+#include <cap-ng.h>
+#include <dlfcn.h>
+#include <string.h>
+#include <unistd.h>
+
+static char seunshare_ns[64];
+static pid_t seunshare_pid;
+
+static void pid_namespace(char *buf, size_t size)
+{
+	ssize_t len = readlink("/proc/self/ns/pid", buf, size - 1);
+
+	buf[len > 0 ? len : 0] = '\0';
+}
+
+__attribute__((constructor)) static void init(void)
+{
+	pid_namespace(seunshare_ns, sizeof(seunshare_ns));
+	seunshare_pid = getpid();
+}
+
+int capng_apply(capng_select_t set)
+{
+	int (*real)(capng_select_t) =
+		(int (*)(capng_select_t))dlsym(RTLD_NEXT, "capng_apply");
+	char ns[64];
+
+	pid_namespace(ns, sizeof(ns));
+	if (ns[0] && !strcmp(ns, seunshare_ns) && getpid() == seunshare_pid)
+		return -1;
+	return real(set);
+}
diff --git a/sandbox/tests/test_seunshare_signals.py b/sandbox/tests/test_seunshare_signals.py
new file mode 100644
index 000000000000..bbc40b88e5c1
--- /dev/null
+++ b/sandbox/tests/test_seunshare_signals.py
@@ -0,0 +1,253 @@
+"""Check what signals do to seunshare and to the sandbox.
+
+seunshare has to be run by root, so everything here runs as uid 0 of a user
+namespace. It is also a PID namespace, so that a process which a failing test
+lets escape is killed when the test run ends.
+
+The mount namespace alone still has the directories of the system, so nothing
+is put into /tmp before a tmpfs is mounted on it. Nothing is removed in the
+end: it goes away with the namespace.
+"""
+import glob
+import os
+import pwd
+import signal
+import subprocess
+import sys
+import unittest
+
+UNSHARE = ["unshare", "--user", "--map-root-user", "--mount",
+           "--pid", "--fork", "--kill-child"]
+HOME = pwd.getpwuid(0).pw_dir
+TMPDIR = "/tmp/seunshare-test"
+KILLED = 128 + signal.SIGKILL
+
+PROLOGUE = """
+import os, signal, sys, time
+
+ALL = (signal.SIGINT, signal.SIGTERM, signal.SIGQUIT, signal.SIGHUP)
+
+def dispositions(action):
+    for sig in ALL:
+        signal.signal(sig, action)
+
+def ready():
+    print("ready", flush=True)
+    while True:
+        time.sleep(60)
+
+def interrupted(sig, frame):
+    print("interrupted", flush=True)
+    os._exit(5)
+"""
+DEFAULT = "dispositions(signal.SIG_DFL)"
+# a descendant in a session of its own, which no signal for the process group
+# of the sandbox reaches; the command goes on once it is ready
+DAEMON = """
+r, w = os.pipe()
+if os.fork() == 0:
+    os.setsid()
+    os.close(r)
+    print("ready", flush=True)
+    os.close(w)
+    while True:
+        time.sleep(60)
+os.close(w)
+os.read(r, 1)
+"""
+# a process whose parent is gone before it ends: only the init of the PID
+# namespace can reap it
+ORPHAN = """
+r, w = os.pipe()
+if os.fork() == 0:
+    if os.fork() == 0:
+        os.write(w, b"%d" % os.getpid())
+    os._exit(0)
+os.wait()
+os.close(w)
+orphan = int(os.read(r, 20))
+print("ready", flush=True)
+for _ in range(100):
+    try:
+        os.kill(orphan, 0)
+    except ProcessLookupError:
+        print("reaped", flush=True)
+        break
+    time.sleep(0.05)
+"""
+
+
+def mount_tmpfs(where, *options):
+    """Mount an empty tmpfs on the directory, or skip what needs it."""
+    if subprocess.call(["mount", "-t", "tmpfs"] + list(options) +
+                       ["tmpfs", where]) != 0:
+        raise unittest.SkipTest("cannot mount a tmpfs on %s" % where)
+
+
+class Seunshare:
+    """A command under seunshare which has said that it is ready."""
+
+    def __init__(self, *code, tmpdir=False, wait=True,
+                 stdin=subprocess.DEVNULL, env=None):
+        cmd = ["./seunshare", "-h", HOME]
+        if tmpdir:
+            cmd += ["-t", TMPDIR]
+        cmd += ["--", sys.executable, "-c", "\n".join((PROLOGUE,) + code)]
+        # unbuffered: what readline() read ahead would be lost to
+        # communicate()
+        self.p = subprocess.Popen(cmd, stdin=stdin, stdout=subprocess.PIPE,
+                                  bufsize=0, env=env)
+        for _ in range(code.count(DAEMON) + 1 if wait else 0):
+            if self.p.stdout.readline() != b"ready\n":
+                # the mounts worked and capabilities can be dropped:
+                # nothing that seunshare needs is missing
+                raise AssertionError("seunshare did not start the command")
+
+    def send(self, sig):
+        self.p.send_signal(sig)
+
+    def running(self, seconds):
+        try:
+            self.p.wait(timeout=seconds)
+        except subprocess.TimeoutExpired:
+            return True
+        return False
+
+    def result(self):
+        """Return the exit status of seunshare and what the sandbox still
+        wrote, or "left" for it if something in it has outlived seunshare."""
+        try:
+            status = self.p.wait(timeout=30)
+        except subprocess.TimeoutExpired:
+            self.p.kill()
+            raise
+        try:
+            return status, self.p.communicate(timeout=5)[0]
+        except subprocess.TimeoutExpired:
+            return status, "left"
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
+class SeunshareSignalTests(unittest.TestCase):
+    @classmethod
+    def setUpClass(cls):
+        require_capability_drop()
+        # seunshare refuses directories that its caller does not own
+        if os.stat(HOME).st_uid != 0:
+            mount_tmpfs(HOME)
+        mount_tmpfs("/tmp", "-o", "mode=1777")
+        os.mkdir(TMPDIR)
+
+    def test_interrupt_is_forwarded(self):
+        "Verify that the command still gets a SIGINT and ends in its own way"
+        box = Seunshare("signal.signal(signal.SIGINT, interrupted)", "ready()")
+        box.send(signal.SIGINT)
+        self.assertEqual(box.result(), (5, b"interrupted\n"))
+
+    def test_interrupt_ends_plain_command(self):
+        "Verify that SIGINT ends a command which does not handle it"
+        box = Seunshare(DEFAULT, "ready()")
+        box.send(signal.SIGINT)
+        self.assertEqual(box.result(), (128 + signal.SIGINT, b""))
+
+    def test_exit_reaches_other_sessions(self):
+        "Verify that nothing of the sandbox is left once the command has exited"
+        box = Seunshare(DAEMON, 'print("ready", flush=True)', "sys.exit(3)")
+        self.assertEqual(box.result(), (3, b""))
+
+    def test_signal_for_own_group(self):
+        "Verify that a signal which the command sends to its process group does not end seunshare"
+        box = Seunshare("signal.signal(signal.SIGUSR1, signal.SIG_IGN)",
+                        'print("ready", flush=True)',
+                        "os.kill(0, signal.SIGUSR1)",
+                        'print(input())', stdin=subprocess.PIPE)
+        self.assertTrue(box.running(1))
+        box.p.stdin.write(b"typed later\n")
+        box.p.stdin.close()
+        # communicate() would flush it
+        box.p.stdin = None
+        self.assertEqual(box.result(), (0, b"typed later\n"))
+
+    def test_kill_for_own_group(self):
+        "Verify that nothing is left when the command kills its process group"
+        box = Seunshare(DAEMON, 'print("ready", flush=True)',
+                        "os.kill(0, signal.SIGKILL)")
+        self.assertEqual(box.result(), (KILLED, b""))
+
+    def test_orphans_are_reaped(self):
+        "Verify that the command is not left with the orphans of the sandbox"
+        box = Seunshare(ORPHAN, "sys.exit(3)")
+        self.assertEqual(box.result(), (3, b"reaped\n"))
+
+    def test_setup_failure_after_start(self):
+        "Verify that nothing is left of a sandbox whose setup fails after it has started"
+        # relative: the mount on /tmp may have hidden the absolute name
+        shim = "tests/fail_caps.so"
+        if not os.path.exists(shim):
+            self.skipTest("%s is not built" % shim)
+        with open(os.path.join(TMPDIR, "kept"), "w") as fd:
+            fd.write("kept\n")
+        # The command would go on, write to stdout and remove the file.
+        box = Seunshare(DAEMON, 'os.unlink("/tmp/kept")', "ready()",
+                        tmpdir=True, wait=False,
+                        env=dict(os.environ, LD_PRELOAD=shim))
+        status, left = box.result()
+        self.assertEqual(status, 255)
+        self.assertNotEqual(left, "left")
+        self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
+        # Nothing was copied back, whether the command got that far or not.
+        self.assertTrue(os.path.exists(os.path.join(TMPDIR, "kept")))
+
+    def test_setup_failure_before_start(self):
+        "Verify that the runtime tmpdir is removed when no sandbox can be started"
+        limit = "/proc/sys/user/max_pid_namespaces"
+        try:
+            with open(limit) as fd:
+                saved = fd.read()
+            with open(limit, "w") as fd:
+                fd.write("0\n")
+        except OSError:
+            self.skipTest("cannot limit the PID namespaces")
+        try:
+            box = Seunshare("ready()", tmpdir=True, wait=False)
+            self.assertEqual(box.result(), (255, b""))
+        finally:
+            with open(limit, "w") as fd:
+                fd.write(saved)
+        self.assertEqual(glob.glob("/tmp/.sandbox-*"), [])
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

