Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492152;
	b=Alne9jH2N4OWvdEVNcTh1QdhBDl8baPNMJdFHckQgMtgUAuPKbMd9H9xN5osR+4klz5h
	 mWFXeDcPWF9rpX40v0JKy7UZCtZmQ4MWGK3CV+HKEX6r3UyQJl/o7u73ULAZFSIhVAfMc
	 RO2C1ccOQ+JauHczLYCrCCIaZsB7Ci5ak5WtA1M5dn5H2wLXv3UOOv67WHGh5n+byPd57
	 eFXr0nTluqtrkI9dAwLRrFCpnhrDiojOSa4a/lhTWJJ2TLn2wn7blX9h+mstJ0KNwp7jF
	 0i2xHl5TX4UgyBfbd6w2+yngxTlBiWLfBxBG35KTucKVHOq+qLsHzuDHX87JwLcerZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PWde+BI/idz5opkm1GJRVDG5KZkshiiRfZtMKpzNKp4=;
	b=B27FHdhK7aYQImczUNRFV3/ClFEsQdvevfwFP3F7w+zkvo+mXyP4TTWGOL9vMYtzmzOM
	 vwprQxrD/hvulH0OKOHU3xuvXNxjGeS3Iyy4WDScos+DkzBK3Keu9kMGGm/BcjBpLnT6j
	 ZM6XD++oEGkPw8eyTZ/sBvdCqHB5QQEZQ7Sq1sRWy4oBOaZLm5eZyAOhusmj/UwGxN0HR
	 jPpT3u8ARpAMdX2Xfnjp4HgQBy3cW6EunMKYyPCF7sOZLKxT/x/fkLtcQ5DlALptknJd/
	 6O4B/tj/EXFTCTet8VYDcn3mhqvPu5fPd9upHPpETqVHz5JSyCGy7QbZyYMu0tdaBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1653S9L;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E082E606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E082E606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1653S9L
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-954564905e3so688042885a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492151; x=1799096951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PWde+BI/idz5opkm1GJRVDG5KZkshiiRfZtMKpzNKp4=;
        b=g1653S9L7WL+9bYW8ylpNem2Y2rTcYkakhw/Mex1eZWcglvA4cVZJ1+uSGyQNp01uJ
         j8IePqYt+nagPV3M0KLq63g396KjsYaXF/R4+n9N4AZyZIpLyxxq6fggiYbZXy33ayxM
         2NGgn+pHF5MdQd6mLufo8ZgV5Q4AkHRmE6OtRavlGgw3mu/HSZh9UylFHe8QjMpbMpyP
         w2p/qG2jNR23W1GsFPSWLH8Tcum5ZtYPqiID6NMQNpV/W7NTw8KQ4vd6oV3dm47/dU1i
         CMMKF5JUE79ArC4QEkVjQFCVkvdrE/hH7kJEOzldkMxC3sg09nQOEergdvTRx0SE9pdl
         ltOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492151; x=1799096951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PWde+BI/idz5opkm1GJRVDG5KZkshiiRfZtMKpzNKp4=;
        b=pNKKy5hKkzLjaLAf+crsGHIibJSRQNo+ouLfxwletMFlRKjBDcx7d2l28gCWV6u4Pl
         r1xCjcYE5/WBHi2FvtktnhWnU9s6vwSezaBVsW03MPRRhg09Jkyw0diwMKSEriWvtLXK
         JAglKQ9cN8PFFq9RXsKqquorkBrJPRCQ2qHjMMvITdj1UhSDn4pBkhfz6Yc+7nM41WmS
         /AeWBBnUppQxJeceJ/DnilW2q+9IApgfMxE1a3n9aAVqx8BTB8KQm9iX7ympOq1hOEOj
         FBtTaFF2q4bFtOv7nUyqsJuARir25fd4yNNH69FQp9bZIzDRCRa6uHNXa7BWYocTp/Z9
         lC+g==
X-Gm-Message-State: AB4q+uGJeTeh3+kUYyDltZ8YEL2hKgOF8UB1CAEXyp4TBBP5Ir1tkxqu
	zTFglsHV4/AbFRTOlNb7+IM62/QQJ2TdabArzV7yy+EeQvBICwtazfQXvVkS5aNi
X-Gm-Gg: AZFdTZe847/GZ1lxOl7WfTkf+2AslnxfAOhJTHIykGXh+Z5cGeTTf3Eoi8/NkB3X/+q
	HNuu9TtS5xlXfHWwCrOrpxvv2nBb/xFOyyffJeeRu+uunAuQdKFiN4Dr0Ll7OBYhdJbT1AyMjDx
	hZ4sWC1jW2RlRjGP9qM8/KvMHQazLleagq8LsV0UfefFFawaK0hwtuis9ROqfKz7Zjlme+pvGvi
	UGYe9kkkf2UYteE6vlQw65AEc7Fuoo77bsslGZP7illNF8kvEnCCBhXPhBiOzbR5ErdjlMbJtkJ
	CZmbLTuRRLBEWcojEbfbzvkWOkV31z1VmzrwfBPJ8uY/h0+2hmMV1CBgWYs9lx6qjVz7MiyClQU
	m6VbrKquISmkatqwWvebyXhvWbScbR4L9uKZj0VG+iwy0nHpJqHg1ghJ8erVRMPO4Ed/jTBlHbZ
	Y56HC0ct7kWx+Tm3LvHj3UnLjmjYzCFBKMYM66J7bRWf0m3FQGnxOqJmRuU+X0b66H5oYeMnRsK
	AWFsD3pUKMrhbxz65FN78cJCtDRFf/dsoISzRe2k8X+66rq9y6tbhEmMM+Zs9PqQH0uiAJ4hXGT
	KzMgon5YSuHwrBk8mYVuNbCIQoc4lB+Fxi2hM+amNT2AvivRQngPDQL2Ju+KH9+LzP0eHZKcikQ
	A2MxoKr2PLsDQtZXFxPch97YDq0b475diOVb96IwFDoF5iahKTUlDJX+OmifuOS9n3khZxngA/f
	HrwyRTmM7Fr+XwamH3D2mKo0QD/MV6wd3TuvDEmBPrkgiltKW9QnxYoN+qfD7fjiaLmFAK
X-Received: by 2002:a05:620a:a70f:b0:949:bda2:194d with SMTP id af79cd13be357-9562c9bc295mr3078766685a.83.1798492150830;
        Mon, 28 Dec 2026 13:09:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 203/423] open_init_pty: pass the end of the input on to the program
Date: Mon, 28 Dec 2026 16:02:34 -0500
Message-ID: <20261228210648.3758819-203-stephen.smalley.work@gmail.com>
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

A program that is run by open_init_pty, or by run_init through it,
and reads its input to the end never gets there when the input is
not a terminal:

    $ open_init_pty sh -c 'read answer; echo "read returned $?"' </dev/null
    (hangs)
    $ printf 'a\nb\n' | open_init_pty cat
    a
    b
    (hangs)

After three reads of nothing, open_init_pty stops watching its
standard input, and that is all it does about it.  The program keeps
waiting for input on the pseudo terminal, and open_init_pty waits
for the program.

Once the input has ended and all of it was written to the pseudo
terminal, write the end-of-file character there, ten times a second
for as long as the program runs.  A character that no read takes
within about a millisecond is discarded again, so that it is not
found later as a NUL byte by a program that changes the terminal
mode.  After a last line without a newline, the first character
completes that line and is left in place.

This is only done while the pseudo terminal is in canonical mode and
has an end-of-file character.  The mode that a program has set is
not changed, so a program that waits for input in another mode still
waits; the manual page says so.

A closed standard input is replaced by /dev/null, as the master of
the pseudo terminal would otherwise become descriptor 0 and be read
as the input.

Fixes: 055cc407fcc3 ("run_init: Use a ring buffer in open_init_pty")
Reference: ANT-2026-KL47CKLI
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   2 +
 policycoreutils/run_init/open_init_pty.8      |   8 ++
 policycoreutils/run_init/open_init_pty.c      | 118 +++++++++++++++++-
 .../tests/test_open_init_pty_eof.sh           |  57 +++++++++
 4 files changed, 183 insertions(+), 2 deletions(-)
 create mode 100644 policycoreutils/tests/test_open_init_pty_eof.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index acbbe825172f..47358ea40a2e 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -26,6 +26,8 @@ test:
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_spec_file.sh
 	(cd semodule && $(MAKE) semodule)
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
+	(cd run_init && $(MAKE) open_init_pty)
+	sh ./tests/test_open_init_pty_eof.sh
 	(cd unsetfiles && $(MAKE) unsetfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(PYTHON) ./tests/test_unsetfiles_swap.py
 	MAKE="$(MAKE)" sh ./tests/test_localedir.sh
diff --git a/policycoreutils/run_init/open_init_pty.8 b/policycoreutils/run_init/open_init_pty.8
index 8bfb9d69afe7..00f49ce08863 100644
--- a/policycoreutils/run_init/open_init_pty.8
+++ b/policycoreutils/run_init/open_init_pty.8
@@ -43,6 +43,14 @@ output of the child process to the physical terminal.
 It sets up the pseudo terminal properly based on the physical terminal
 attributes, and then sets the user's terminal to RAW mode, taking care
 to reset it on exit.
+.PP
+When the standard input has come to its end and everything read from it
+has been handed to the child process, the end of input is signalled to
+the child with an end-of-file character on the pseudo terminal, each time
+that the child reads from it.
+This is only done while the pseudo terminal is in canonical mode.
+A program that has switched the pseudo terminal to another mode and waits
+for input there is not told that the input has ended.
 .SH AUTHOR
 This manual page was written by Manoj Srivastava <srivasta@debian.org>,
 for the Debian GNU/Linux system.
diff --git a/policycoreutils/run_init/open_init_pty.c b/policycoreutils/run_init/open_init_pty.c
index bd65c991faa7..f52c23805f4f 100644
--- a/policycoreutils/run_init/open_init_pty.c
+++ b/policycoreutils/run_init/open_init_pty.c
@@ -26,6 +26,8 @@
  * * arch-tag: a5583d39-72b9-4cdf-ba1b-5678ea4cbe20
  */
 
+#define _GNU_SOURCE /* ptsname() */
+
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -38,12 +40,16 @@
 #include <pty.h> /* for forkpty */
 #include <termios.h>
 #include <fcntl.h>
+#include <poll.h>
+#include <time.h>
 
+#include <sys/ioctl.h>
 #include <sys/select.h>
 #include <sys/wait.h>
 
 #define MAXRETR 3 /* The max number of IO retries on a fd */
 #define BUFSIZE 2048 /* The ring buffer size */
+#define EOF_INTERVAL 100 /* ms from one try at signalling EOF to the next */
 
 static struct termios saved_termios;
 static int saved_fd = -1;
@@ -107,6 +113,7 @@ struct ring_buffer {
 	char *rptr;
 	size_t size; /* the number of bytes allocated for buf */
 	size_t count;
+	char last; /* the last byte that was read into the buffer */
 };
 
 static void rb_init(struct ring_buffer *b, char *buf, size_t size)
@@ -114,6 +121,7 @@ static void rb_init(struct ring_buffer *b, char *buf, size_t size)
 	b->buf = b->wptr = b->rptr = buf;
 	b->size = size;
 	b->count = 0;
+	b->last = 0;
 }
 
 static int rb_isempty(struct ring_buffer *b)
@@ -152,6 +160,7 @@ static ssize_t rb_read(struct ring_buffer *b, int fd)
 	if (n <= 0)
 		return n;
 
+	b->last = b->wptr[n - 1];
 	b->wptr += n;
 	b->count += n;
 	if (b->buf + b->size <= b->wptr)
@@ -215,6 +224,81 @@ static void setfd_atexit(void)
 	return;
 }
 
+static long long now_ms(void)
+{
+	struct timespec ts = { 0 };
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
+}
+
+/*
+ * Tell the program on the pty that its input is over.  There is no way to
+ * close one direction of a pty; the line discipline only offers the EOF
+ * character, which means something in canonical mode alone and makes just
+ * one read(2) return.  Hence the caller comes here every EOF_INTERVAL from
+ * the moment stdin has ended and everything read from it was passed on.
+ *
+ * A pty that is not in canonical mode is left alone: the program has set
+ * the mode that it wants, and there the character would be input like any
+ * other.
+ */
+static void send_eof(int pty_master, int *unfinished_line)
+{
+	struct termios attr;
+	struct pollfd slave = { .fd = -1, .events = POLLIN };
+	const int flags = O_RDONLY | O_NOCTTY | O_NONBLOCK;
+	const char *name;
+	int i;
+
+	/* Opened per call: held open, it would mask the master's EIO. */
+#ifdef TIOCGPTPEER
+	slave.fd = ioctl(pty_master, TIOCGPTPEER, flags);
+#endif
+	if (slave.fd < 0) {
+		name = ptsname(pty_master);
+		if (name)
+			slave.fd = open(name, flags);
+	}
+	if (slave.fd < 0)
+		return;
+
+	/* Input, or an earlier EOF character, is still unread: not yet. */
+	if (poll(&slave, 1, 0) != 0 || tcgetattr(slave.fd, &attr) < 0)
+		goto out;
+
+	if (!(attr.c_lflag & ICANON) || attr.c_cc[VEOF] == _POSIX_VDISABLE)
+		goto out;
+
+	if (write(pty_master, &attr.c_cc[VEOF], 1) != 1)
+		goto out;
+
+	/*
+	 * After a last line without a newline, the first EOF character
+	 * hands that line to the program, and has to stay until the line is
+	 * read.  A program that leaves canonical mode before it reads the
+	 * line finds a NUL byte after it.
+	 */
+	if (*unfinished_line) {
+		*unfinished_line = 0;
+		goto out;
+	}
+
+	/*
+	 * The input now holds the EOF character and nothing else.  Unless a
+	 * reader takes it shortly, discard it again: left there, it turns
+	 * into a NUL byte should the program switch to non-canonical mode.
+	 */
+	for (i = 0; i < 5; i++) {
+		usleep(200);
+		if (poll(&slave, 1, 0) == 0)
+			goto out;
+	}
+	tcflush(slave.fd, TCIFLUSH);
+out:
+	close(slave.fd);
+}
+
 static void sigchld_handler(int asig __attribute__((unused)))
 {
 }
@@ -237,6 +321,9 @@ int main(int argc, char *argv[])
 	unsigned err_n_stdout = 0;
 
 	int done = 0;
+	long long next_eof = 0;
+	/* the input so far does not end in a newline */
+	int unfinished_line = 0;
 
 	/* the ring buffers */
 	char inbuf_mem[BUFSIZE];
@@ -257,6 +344,13 @@ int main(int argc, char *argv[])
 		exit(EX_OSERR);
 	}
 
+	/* Fill a closed stdin, or the pty master would get descriptor 0. */
+	if (fcntl(STDIN_FILENO, F_GETFD) < 0 &&
+	    open("/dev/null", O_RDONLY) < 0) {
+		perror("open(/dev/null)");
+		exit(EX_OSERR);
+	}
+
 	if (isatty(STDIN_FILENO)) {
 		/* get terminal parameters associated with stdout */
 		if (tcgetattr(STDOUT_FILENO, &tty_attr) < 0) {
@@ -321,6 +415,7 @@ int main(int argc, char *argv[])
 	do {
 		/* Accept events only on fds, that we can handle now. */
 		int do_select = 0;
+		struct timeval eof_timer, *timeout = NULL;
 		FD_ZERO(&readfds);
 		FD_ZERO(&writefds);
 
@@ -344,6 +439,23 @@ int main(int argc, char *argv[])
 			do_select = 1;
 		}
 
+		/* stdin is over and fully relayed: let the program know. */
+		if (!done && err_n_stdin >= MAXRETR && rb_isempty(&inbuf) &&
+		    err_n_rpty < MAXRETR && err_n_wpty < MAXRETR) {
+			long long now = now_ms();
+
+			if (now >= next_eof) {
+				/* First let the child set up the pty. */
+				if (next_eof)
+					send_eof(pty_master, &unfinished_line);
+				next_eof = now + EOF_INTERVAL;
+			}
+			eof_timer.tv_sec = 0;
+			eof_timer.tv_usec = (next_eof - now) * 1000;
+			timeout = &eof_timer;
+			do_select = 1;
+		}
+
 		if (!do_select) {
 #ifdef DEBUG
 			fprintf(stderr,
@@ -356,8 +468,8 @@ int main(int argc, char *argv[])
 		}
 
 		errno = 0;
-		int select_rc =
-			select(pty_master + 1, &readfds, &writefds, NULL, NULL);
+		int select_rc = select(pty_master + 1, &readfds, &writefds,
+				       NULL, timeout);
 		if (select_rc < 0 && errno != EINTR) {
 			perror("select()");
 			exit(EX_IOERR);
@@ -409,6 +521,8 @@ int main(int argc, char *argv[])
 			if (n == 0 ||
 			    (n < 0 && errno != EINTR && errno != EAGAIN))
 				err_n_stdin++;
+			if (n > 0)
+				unfinished_line = inbuf.last != '\n';
 #ifdef DEBUG
 			if (n >= 0)
 				fprintf(stderr, "%d bytes read from stdin\n",
diff --git a/policycoreutils/tests/test_open_init_pty_eof.sh b/policycoreutils/tests/test_open_init_pty_eof.sh
new file mode 100644
index 000000000000..cdfa936d9054
--- /dev/null
+++ b/policycoreutils/tests/test_open_init_pty_eof.sh
@@ -0,0 +1,57 @@
+#!/bin/sh
+#
+# When the standard input of open_init_pty ends, the program it runs has to
+# see the end of its input too, and has to read exactly what was sent, with
+# nothing put in.  Each script below checks by itself what it has read and
+# reports it through its exit status.  A script that keeps waiting for input
+# is stopped by timeout(1), which gives status 124.
+#
+set -u
+
+OPEN_INIT_PTY=${OPEN_INIT_PTY:-./run_init/open_init_pty}
+
+# Keep the freshly built libraries away from the system tools run below.
+unset LD_LIBRARY_PATH
+
+if ! "$OPEN_INIT_PTY" true < /dev/null; then
+    echo "SKIP: $OPEN_INIT_PTY cannot get a pseudo terminal"
+    exit 0
+fi
+
+# check NAME EXPECTED_STATUS SCRIPT; the script's input is the input of check
+check() {
+    timeout 20 "$OPEN_INIT_PTY" sh -c "$3" > /dev/null
+    status=$?
+    if [ "$status" -ne "$2" ]; then
+        echo "FAIL: $1: expected status $2, got $status" >&2
+        return 1
+    fi
+    echo "PASS: $1"
+}
+
+failed=0
+
+printf 'yes\n' | check 'answer' 0 'read a && [ "$a" = yes ]' || failed=1
+check 'no input' 0 '! read a && ! read b' < /dev/null || failed=1
+check 'closed stdin' 0 '! read a' <&- || failed=1
+printf 'a\nb\n' | check 'lines' 0 \
+    '[ "$(cat)" = "$(printf "a\nb")" ]' || failed=1
+printf 'a\nb' | check 'unfinished line' 0 \
+    '[ "$(cat)" = "$(printf "a\nb")" ]' || failed=1
+printf 'a\n' | check 'late reader' 0 \
+    'sleep 1; [ "$(wc -c)" -eq 2 ]' || failed=1
+check 'read from /dev/tty' 0 \
+    '[ "$(wc -c < /dev/tty)" -eq 0 ]' < /dev/null || failed=1
+check 'program that does not read' 3 \
+    'sleep 1; exit 3' < /dev/null || failed=1
+# Not in canonical mode nothing is put in: these reads end by themselves.
+printf 'ab\n' | check 'non-canonical mode' 0 \
+    'stty -icanon min 0 time 10 && [ "$(cat)" = ab ]' || failed=1
+check 'non-canonical mode, read with timeout' 0 \
+    'stty -icanon min 0 time 10 && [ "$(wc -c)" -eq 0 ]' < /dev/null || failed=1
+check 'back in canonical mode' 0 \
+    'stty -icanon; sleep 1; stty icanon; ! read a' < /dev/null || failed=1
+check 'still a terminal' 0 \
+    '! read a && [ -t 0 ] && stty > /dev/null' < /dev/null || failed=1
+
+exit $failed
-- 
2.56.1

