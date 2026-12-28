Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492067;
	b=S1+BD8jDBkp04lkSeW1sI3k1T5s5oyJairnRia+U1aJm12WlPkeASmVFp2b07CKrJQUb
	 ELaVmMzpBMaSp7gI/FtZ6qb1bom7AXXODpmxBAnryUOExUD0SIEQNWzSaETxGUDM4bPJ7
	 z1mLxTa7rg09HuYNYpHSubb9exP00mw6qhCtRUhDc9oLVy1Y/nkqUAER8kkkIhae3SpQM
	 yK9sh9kUXFBv5PfSXeEWMkKTDLAfGHdc4TZEp9jbWx0skt9IgYWgEK1Yn64+RkZzxPtR7
	 G1bfLCKMysW4vFqe6go7mjloHU7CfAONfupkg4dSFE+fk3VbtrhdixOnwDbowxAcg5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WInud9upp3SdAwD+oaeOB1BG1fbM+W23JMb2NOYQB0M=;
	b=FGnqVHnLXzC6tgJ8XMBZ5/U0rUMJNJwiCHIumzyafP2PzDtvgJcAADPX+CYi0CvoaMGJ
	 WK34dGOuBm9m3vL9LWlQxEgg5ZRqTDCZ+eyLiWlXvOBXxBFNeFy4xIs62CFY8yiA209EJ
	 eB5fKhk+9Jufmbpl2oGPlcdoNBCpGWdh6PonGMvqYnXxuH7vcr/t6TItki486WSeEYPNh
	 hiVdtpuD7IWX2mrXyWriX6h9Kdikm65ubvuYnfr977DaP74hul1eHdYDWQNlOMs1VUOy1
	 5rxJsZ/WhvI1zI74UpJYoEZQaYAaNhnr7pU/Y513dVSDWm7xzKGX4HZJ/FaFG+Bo8VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMk0Ytby;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A92606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A92606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMk0Ytby
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9545d18b1bdso622511885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492066; x=1799096866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WInud9upp3SdAwD+oaeOB1BG1fbM+W23JMb2NOYQB0M=;
        b=vMk0YtbyoUDaF5DzL6cuRIeUdmnVMtJnOKOjUIUrng/eQxdqSEMzQftiRaB74HhiET
         TncP/fFe2Sv62UcUwQz0sEctuLqT4ACNVPoyLsrIeC1S6Voi+yGNTd5hjbsD/18Ttaus
         Y9Va2EBeghNYBmnsgTGQ10EElWt9lRpGZcMNyHrsdcECIBzTpqjbj1/qv6GtaEb2lLMs
         LDZ+62JvSOXX09VuVcNSZvnRjOH8OkOi/BoBWdK6r8D2K9mEQSH/nm7xytjtYSzfsj9G
         JZomJSvbyC/PeFULL6QKBrFGz2ExpShGtE9CZULVlVjBwq8Qu+/IQLfBq9jkvqkAR1SZ
         D46g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492066; x=1799096866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WInud9upp3SdAwD+oaeOB1BG1fbM+W23JMb2NOYQB0M=;
        b=z58tVXF5KZF/bGtKlC14t4S8V0NxNtxTDnB6qPIsNZuRMzqdUx7hoRRywqFJGwITE1
         O3Z9w7TY2tziNFZJc1ojpSonFP+XAJMUDV8QwjixAoS12hhLRfUQkE6MOY2a65G0rj/J
         +8P2U2wy+ONSPL2HCI4MjKriUFFu9QBf0lEgpmMTZwFnUASZC03vX3JDXboaXW5wf6eq
         CNOutSOLLOhoFmWiSAMUg0xCoZBBMlr4Qma5iLleD4rH73pyVRtaJj87SIv5MgfNZqdM
         u+pFn8P25CCzHzANkW+Ywq8XoLmu37t90UFp2ZdzsM/iGW2WYRwhMqM3Pf9vmoZx4/hb
         NbBw==
X-Gm-Message-State: AB4q+uE0+zTXbY967IUG/yGotVQNSkru36pO0b6/Ul1jQmQklaielY6v
	BpvYiXLrmUtTnpHb/yc+qrltjlvhM+ilG75sezfPSu4ndxpzdxevzqjiRrqDpPO6
X-Gm-Gg: AZFdTZc03lubHSsml+k2lxqs2C6WYfzNcuvenMPJLUz45lPL3QSlY7uzySS4n/lyk7S
	uoFhOgjcXV3dixJ0g3s1BONrABRv5eFRoKUGTHUy71g6BsGP8BncbNRyy4sp6y637LtzEvDNGU+
	GmdGcVGlZF1RbkUXftqMozasc9jCe+ic8gA+HyWXFsGQS+xnxuG+JGnwwL6AcCKnrhHmkPnpZML
	ZiVbARVyQ9iRKPzZxaTAVdrlmSxzSsJnlYCFfRegVejuK/RI6APC8R8nR2vGNwe42Lko5Bs0MPZ
	M0+mFFvNAKC+uFw6UPrCS3R24etCp1UkDbPTrrkuT9H4ucLzufGAVxltCLKsEdmz2xxMk2Q5tyB
	xFZAjBcYbzJ0FRqVgNuj8JQ0Vv5+c22pZ2DPEHjfJpjLvnzNgYopsq1IiOaTmavbGzy8VUF0JYm
	jY8Zo6HMd1ZQw+dUhbPwQ6MASGJ5PGxF9UbrqYJw5CN5tUQkyhEKnTO7C3YMVs+W/jYI/bRI5Vc
	sITlJZ3hAy6iJbfcTV2SKJYeMywLiOEYZxdJBotjjbY5mKwmpjcdLVvOOZJ8y7ry3L1UbQUUMI2
	NjrsmlEO0NkCU5OyYgTajk9i1UOXoIdANZKz14NOQQcXxhvvfruQ4WW1ZPrmyTNDYb6IDdygWte
	p6hDOWk5ZMz0dpaOV/isG1WX068zppJul+NPtTyAOC7M9WmCGg0Dq9M+cnSo98tOItpt8qWVOgu
	ZjM25+gSSETuK80OepbR39HyFz4CIS4P6+vuW3+MvBuhDluWvzs1qcAOGv1mnCmioJJe5K
X-Received: by 2002:a05:620a:c41:b0:955:58a1:57e4 with SMTP id af79cd13be357-9562a6c5ffemr3513056985a.15.1798492066529;
        Mon, 28 Dec 2026 13:07:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 062/423] restorecond: do not end the user instance when it is sent input
Date: Mon, 28 Dec 2026 16:00:13 -0500
Message-ID: <20261228210648.3758819-62-stephen.smalley.work@gmail.com>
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

"restorecond -u" that finds no session bus watches its standard input,
to end when its terminal goes away.  It ends, with status 0, as soon as
anything arrives there, such as a line that is typed in the terminal
that it was started from, or a byte on a pipe.  Files in the watched
directories are then no longer relabeled.

The callback of the watch reads until a read gives nothing, and takes
that for the end of the input.  The input is not blocking, so after
the last of the data the read says that there is no more for now
(G_IO_STATUS_AGAIN), which gives nothing as well.

End only when the read says that the input is at its end or fails.
Input is still read and dropped, the end of the input (Ctrl-D in a
terminal) still ends restorecond, and so does a hangup.

Reference: ANT-2026-FNZKB6K4
Fixes: 749a3d819d6e ("restorecond: create a separate io channel callback for stdin")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 restorecond/.gitignore              |   1 +
 restorecond/Makefile                |   8 +-
 restorecond/tests/test_user_stdin.c | 141 ++++++++++++++++++++++++++++
 restorecond/user.c                  |  17 ++--
 4 files changed, 159 insertions(+), 8 deletions(-)
 create mode 100644 restorecond/tests/test_user_stdin.c

diff --git a/restorecond/.gitignore b/restorecond/.gitignore
index e4553747618b..2edddf869e3b 100644
--- a/restorecond/.gitignore
+++ b/restorecond/.gitignore
@@ -1,4 +1,5 @@
 restorecond
 tests/test_watch_dots
+tests/test_user_stdin
 tests/test_log_escape
 tests/test_watch_openat2
diff --git a/restorecond/Makefile b/restorecond/Makefile
index f222c82472f5..066692be8acb 100644
--- a/restorecond/Makefile
+++ b/restorecond/Makefile
@@ -57,7 +57,7 @@ relabel: install
 	/sbin/restorecon $(DESTDIR)$(SBINDIR)/restorecond 
 
 clean:
-	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_watch_openat2
+	-rm -f restorecond *.o *~ tests/test_watch_dots tests/test_log_escape tests/test_user_stdin tests/test_watch_openat2
 
 tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
@@ -65,10 +65,14 @@ tests/test_watch_dots: tests/test_watch_dots.c watch.c stringslist.o restorecond
 tests/test_log_escape: tests/test_log_escape.c watch.c stringslist.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< stringslist.o $(LDLIBS)
 
+tests/test_user_stdin: tests/test_user_stdin.c user.c restorecond.h
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LDLIBS)
+
 tests/test_watch_openat2: tests/test_watch_openat2.c watch.o stringslist.o utmpwatcher.o restorecond.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< watch.o stringslist.o utmpwatcher.o $(LDLIBS)
 
-test: tests/test_watch_dots tests/test_log_escape tests/test_watch_openat2
+test: tests/test_watch_dots tests/test_log_escape tests/test_user_stdin tests/test_watch_openat2
 	./tests/test_watch_dots
 	./tests/test_log_escape
+	./tests/test_user_stdin
 	./tests/test_watch_openat2
diff --git a/restorecond/tests/test_user_stdin.c b/restorecond/tests/test_user_stdin.c
new file mode 100644
index 000000000000..572bacff024a
--- /dev/null
+++ b/restorecond/tests/test_user_stdin.c
@@ -0,0 +1,141 @@
+/*
+ * Check that the user instance of restorecond, which watches its standard
+ * input to end with its terminal, does not end when it is sent input.
+ *
+ * user.c is compiled into the test. A child process has a pipe for its
+ * standard input, set up as local_server() does it, and calls the callback
+ * of the watch as the main loop would.
+ */
+#define _GNU_SOURCE
+#include <sys/wait.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+#include "../user.c"
+
+int debug_mode = 0;
+int run_as_user = 1;
+int master_wd = -1;
+const char *homedir = "/";
+volatile sig_atomic_t terminate = 0;
+
+void exitApp(const char *msg)
+{
+	perror(msg);
+	exit(2);
+}
+
+void read_config(int fd __attribute__((unused)),
+		 const char *watch_file __attribute__((unused)))
+{
+}
+
+int watch_list_find(int wd __attribute__((unused)),
+		    const char *file __attribute__((unused)))
+{
+	return 0;
+}
+
+int watch_list_isempty(void)
+{
+	return 0;
+}
+
+static int failures;
+
+static void check(const char *what, int ok)
+{
+	printf("%s: %s\n", ok ? "ok" : "FAIL", what);
+	if (!ok)
+		failures++;
+}
+
+/*
+ * The child reports each call of the callback that returns with a byte on
+ * @report and exits with 3 if the last one returns.
+ */
+static void __attribute__((__noreturn__)) child(int report, int close_input)
+{
+	GIOChannel *in;
+	int input[2], out_fd;
+
+	/*
+	 * The pipe is made here, and not before the fork: the input ends
+	 * when no process has it open for writing any more.
+	 */
+	if (pipe(input) < 0 || dup2(input[0], 0) < 0)
+		_exit(2);
+	close(input[0]);
+	out_fd = input[1];
+	in = g_io_channel_unix_new(0);
+	g_io_channel_set_encoding(in, NULL, NULL);
+	g_io_channel_set_flags(
+		in, g_io_channel_get_flags(in) | G_IO_FLAG_NONBLOCK, NULL);
+
+	/* a line that is typed, and nothing after it yet */
+	if (write(out_fd, "ls\n", 3) != 3)
+		_exit(2);
+	if (!stdin_callback(in, G_IO_IN, NULL))
+		_exit(2);
+	if (write(report, "1", 1) != 1)
+		_exit(2);
+
+	/* more than one read of the callback holds */
+	for (int i = 0; i < 100; i++) {
+		if (write(out_fd, "0123456789", 10) != 10)
+			_exit(2);
+	}
+	if (!stdin_callback(in, G_IO_IN, NULL))
+		_exit(2);
+	if (write(report, "2", 1) != 1)
+		_exit(2);
+
+	if (close_input) {
+		/* the end of the input, with some input before it */
+		if (write(out_fd, "x", 1) != 1)
+			_exit(2);
+		close(out_fd);
+		stdin_callback(in, G_IO_IN, NULL);
+	} else {
+		/* the terminal goes away */
+		stdin_callback(in, G_IO_HUP, NULL);
+	}
+	_exit(3);
+}
+
+static void run(const char *what, int close_input)
+{
+	int report[2], status;
+	char seen[8] = "";
+	pid_t pid;
+
+	if (pipe(report) < 0)
+		exitApp("pipe");
+	fflush(stdout);
+	pid = fork();
+	if (pid < 0)
+		exitApp("fork");
+	if (pid == 0) {
+		close(report[0]);
+		child(report[1], close_input);
+	}
+	close(report[1]);
+	if (waitpid(pid, &status, 0) != pid)
+		exitApp("waitpid");
+	if (read(report[0], seen, sizeof(seen) - 1) < 0)
+		exitApp("read");
+	close(report[0]);
+
+	check("input does not end restorecond", !strcmp(seen, "12"));
+	check(what, WIFEXITED(status) && WEXITSTATUS(status) == 0);
+}
+
+int main(void)
+{
+	run("the end of the input ends it", 1);
+	run("a hangup of the terminal ends it", 0);
+	return failures ? 1 : 0;
+}
diff --git a/restorecond/user.c b/restorecond/user.c
index b84f1c504827..30236784ed10 100644
--- a/restorecond/user.c
+++ b/restorecond/user.c
@@ -171,15 +171,20 @@ static gboolean stdin_callback(GIOChannel *source, GIOCondition condition,
 {
 	char buffer[256];
 	gsize bytes_read;
+	GIOStatus status;
 
 	if (condition & G_IO_IN) {
 		/* Data is available. */
-		while (g_io_channel_read_chars(source, buffer, sizeof(buffer),
-					       &bytes_read,
-					       NULL) == G_IO_STATUS_NORMAL &&
-		       bytes_read > 0)
-			;
-		if (bytes_read == 0)
+		do {
+			status = g_io_channel_read_chars(source, buffer,
+							 sizeof(buffer),
+							 &bytes_read, NULL);
+		} while (status == G_IO_STATUS_NORMAL && bytes_read > 0);
+		/*
+		 * The input is not blocking: that there is no more of it for
+		 * now (G_IO_STATUS_AGAIN) is not its end.
+		 */
+		if (status == G_IO_STATUS_EOF || status == G_IO_STATUS_ERROR)
 			exit(0);
 	}
 
-- 
2.56.1

