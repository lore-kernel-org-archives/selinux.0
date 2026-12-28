Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492044;
	b=Se6LGkzS5I2+4UcY+hLc6pnFtchDoDATBP8tkQCwvk3sbReTBOVnXntI7/g9F9Oum1xx
	 YAbhkhlMe8aSqE/urxWC3uDHQjrFmyhIqxyUxIrQX9zTgC1kd2/hXZZ07L/5ly6o6ibB3
	 f3qMdq0+zTD+mFNM6QcgLaq8qlbhnF/xGCtLMCYvZ0uePGkz+ax8XLKOJztadS8+wasoA
	 3ysrvGadLs57mE3LFnNEvXgSDSM3rHTmUSyFxyRgl83Z/XZn1/Odb4jIap3jiYoupPH9J
	 ylcKvokTO4JRw0+Zo2izKLEHBXY3xJYLNThkKf64zZpD++V/hfzuPUC4NYohS2X4QkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZJ466wlCDJNbXNdU0bDtmFAv/cZqrJ2nRFlwXMO1Mmc=;
	b=ldGaBjDwZXq68okBuio9efFbpsui6Kp6Y7KK5gcYDGbTb9nmOnke8r96sNHwToJODxAO
	 4cacKmRV5A+HUAsKmr/27LXMybS/i7aVKuHT/l9jLrLPaPzjGJqLHbu/TGICU+0T6sF1Q
	 DklgC7ZS3Mwgs4IXFUDZENhfFNHT74TnDHIYPJ3hIQfUOaKwa+2BCkZdYo+NuYChVDVMY
	 sAKtj4SNaav98i+PVJUSNqeRdzCUIPDSbJbjc4OP6seKx8dfQsgCn752ULt7CuXjfRGEC
	 9UOaEgszwTRdEOIPyQEoxbflFqhUMDCrrzIs/QFskj+Ezflaik7q0wMe+qSZ6FVz8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqHzkNoe;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455B9606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455B9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqHzkNoe
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95284f2cf2aso575088785a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492043; x=1799096843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZJ466wlCDJNbXNdU0bDtmFAv/cZqrJ2nRFlwXMO1Mmc=;
        b=QqHzkNoebNmnh/7iUK8WMM29y8UrpXJDG6zCzNUVP5G/yfXsf+2n+6oaAUjCXZfVYw
         vn4piOQ969wEboVXnzr3DOWEcSAsL5jN+thy+5ovild9CXPrXBhXljOuHyvAbWEHKPX1
         tqREWSS7hFqEEN2qEjk1fX8BKPzyQT01z2G00tjM8WBB+uL87vXBk5wH4gMkuB9W4zfU
         +nQAnneXXsRrYMKGzE5xDVWr0fJIXsSNYcSUROcjKwr72gLMhtL1IDINzRAzfXHe5+DP
         MLYNuqAq3WJkW32WtjdImYpLESleR9O6c5JLoTFZn5VlzRLK0mVZM4p5L1jhQ6oHvrZf
         Yx5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492043; x=1799096843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZJ466wlCDJNbXNdU0bDtmFAv/cZqrJ2nRFlwXMO1Mmc=;
        b=zaoCDJTCggsHEuITb7BFAlSLfZxN8EGEXEUEb6d0wSdNpHotFUsdqWIG9Ex+kDDrYv
         FLIO2kCrG0shjnjA6TaUVlh+tLOfzKqOPeQtLMv+TvDey8I+I2QRWtG07FffL+wEcoPU
         7r3EiNa9OwIaiG2Hf0nmd0RE6xVpGKuJLTJRTIqwX38HNw58Wz0Nr8mh0bEJsJneuehb
         RCh6gcLHquN66zDzFsDYjctcBh8KIQ3zGJz84pSr+F94g2QpiE6zTBObECy1o7REOyQj
         xWw/yrRrJM9I8IbazDZhbQGYBkAKTA89x1ivRPzedo26SNLzXvw0YzNEacDwRe4NbZEk
         UbUA==
X-Gm-Message-State: AB4q+uG3IDOnAmgFdSD9CUeztBpE9pBZHROCPp3lfD6pOHxxJBFxOWdq
	sgmRgutF7kxrOJczW2Wq74MlRyHC1G82blNCBB5TwaBRJXhVbAb3coU2CCBfo/Nl
X-Gm-Gg: AZFdTZeAev96j7fxyK3D2Ndzu+bzmwKrtHBzH9v8IhFuwWpDh5mAvKzOUjJQU+gYbeL
	QWFG/rXkauWslePE/YDklJWJobzCPZlJWNw4cKLUytLkR5hQrGPgAdVj/9Hc8KRrh3aHFlU8jQT
	d7tTDk0kt7hKlidcTIRF3s2ZCJMMMJwR7hKRI+8wxP+VGJGkzcF+OVUTcy0BVVQ8xqzWCBDDPgM
	aRU7rqip8BonogMuFOOnPL2x5xe7Ja5NUxwqHmYus4al/+ByMJSaMiuPw0HHG+72iZtpoH1a2c5
	UNOpEOATFGq0gGui8+1O7ke5nscNc1sY/BEBVUkLUzQCeNJ2ohSBR5rel022XT66hBPrjlXSlcQ
	nlO5djFkCWPVeWO1yUb0jNYx2Wr4DBxhtnwtA36OF/WU7eNpyoo5kVsLllPGryIQt/1oWiV1cSf
	vjRHgsCHAfHnS1zD+HNf7htVneKA02gMBrXdq6OTGHuymMxH2qr6/Y19s5QwQGMtHyyVVDluFL/
	GLdxenKBpwibjutDC+NwCkSjrOhjEIeaNmxfKk9c0EbtsqZ6G2VZoujFS91g0ytdKvtHyNDCSh6
	eOKTA50LsA878etZUmujMhNx9dKWs0W35tnRS7CXtmxZ8VxDOZz2eNE3TztM1MWVxuOTDtkzwj/
	VUfEaF9Vd5Gn/ZbsQp5OJO3duLTLkogkNjHc5Coaw4fhwkN7lg/a+FtC0xoOakK0I2+L76VG6tz
	LfMId6K5QkixZCvIsPgZ3eOraFrPRw+BvaK3jQ3GQhh4ZMvovAPc30KPZmkGRf3eZwM9LF
X-Received: by 2002:a05:620a:6786:b0:949:6027:7580 with SMTP id af79cd13be357-9562d656530mr2745989285a.83.1798492043211;
        Mon, 28 Dec 2026 13:07:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 022/423] newrole: only take the name of a device in /dev for the terminal
Date: Mon, 28 Dec 2026 15:59:33 -0500
Message-ID: <20261228210648.3758819-22-stephen.smalley.work@gmail.com>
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

newrole gives the name that ttyname() returns for standard input to PAM
as PAM_TTY and to libaudit, which writes it into the USER_ROLE_CHANGE
record as it is. ttyname() returns the name that the terminal was
opened by if that name leads to the terminal at the time of the call.
A caller that can mount in a user namespace of its own opens its
terminal through a directory of its choice there, and leaves a symbolic
link to the terminal at the same path outside. With a directory called
"pts res=failed terminal=", the record of a role change that succeeded
has a res=failed field before the real one, and with a 0x1d byte in the
name, auparse does not show the rest of the record.

Refuse to go on with a name that is not a path in /dev made of letters,
digits and "/", "-", "_" and ".", and keep the name in a buffer of
newrole, where a later ttyname() call of a PAM module does not replace
it.

Reference: ANT-2026-F3GAVI5B
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/newrole/newrole.c             | 46 +++++++++--
 .../newrole/tests/test_controlling_tty.c      | 77 +++++++++++++++----
 2 files changed, 98 insertions(+), 25 deletions(-)

diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index 169cfdba8459..a9785ca8f5b1 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -1084,28 +1084,32 @@ err_free:
 }
 
 /*
- * Set *ttyn to the name of the terminal on standard input, or to NULL if
- * standard input is not a terminal. Returns zero on success, non-zero if
- * standard input is a terminal whose name cannot be told.
+ * Set *ttyn to the name of the terminal on standard input, in buf, or to
+ * NULL if standard input is not a terminal. Returns zero on success,
+ * non-zero if standard input is a terminal whose name cannot be told.
  *
  * Such a terminal could not be relabeled for the new context, nor checked
  * for a change of level, and the new shell or command would have it all
  * the same, also as its controlling terminal: see drop_controlling_tty().
  *
- * ttyname() and isatty() ask the line discipline of the terminal, which
+ * ttyname_r() and isatty() ask the line discipline of the terminal, which
  * any process that has the terminal open can change: with one that answers
  * nothing (N_NULL) both fail on a terminal as they do on a pipe, and the
  * new shell or command only has to set the usual one again. The window
  * size is kept by the terminal itself, whatever the line discipline; a
  * terminal that has been hung up does not have it, nor anything else.
+ *
+ * The name is kept in a buffer of newrole: a PAM module that calls
+ * ttyname() would replace what that function returns.
  */
-static int get_tty_name(char **ttyn)
+static int get_tty_name(char *buf, size_t size, char **ttyn)
 {
 	struct winsize ws;
 
-	*ttyn = ttyname(STDIN_FILENO);
-	if (*ttyn && **ttyn != '\0')
+	if (!ttyname_r(STDIN_FILENO, buf, size) && buf[0] != '\0') {
+		*ttyn = buf;
 		return 0;
+	}
 
 	*ttyn = NULL;
 	if (isatty(STDIN_FILENO) || !ioctl(STDIN_FILENO, TIOCGWINSZ, &ws))
@@ -1113,6 +1117,27 @@ static int get_tty_name(char **ttyn)
 	return 0;
 }
 
+/*
+ * Return whether the name is one that a terminal device has: a path in
+ * /dev, of letters, digits and "/", "-", "_" and ".", without "..".
+ *
+ * The name goes to PAM and into the audit record as it is. ttyname() also
+ * returns the name that the caller opened the terminal by, if that still
+ * leads to the terminal, and the caller can make that a name with spaces and
+ * with fields of an audit record in it.
+ */
+static int tty_name_ok(const char *name)
+{
+	if (strncmp(name, "/dev/", 5) != 0 || strstr(name, ".."))
+		return 0;
+
+	for (const char *p = name; *p; p++) {
+		if (!isalnum((unsigned char)*p) && !strchr("/-_.", *p))
+			return 0;
+	}
+	return 1;
+}
+
 /*
  * Give up the controlling terminal, for this process and for those that it
  * starts. Returns zero on success, non-zero otherwise.
@@ -1205,6 +1230,7 @@ int main(int argc, char *argv[])
 
 	struct passwd pw; /* struct derived from passwd file line */
 	char *ttyn = NULL; /* tty path */
+	char ttyn_buf[256];
 
 	char **old_environ;
 	int preserve_environment;
@@ -1278,7 +1304,7 @@ int main(int argc, char *argv[])
 		return -1;
 	}
 
-	if (get_tty_name(&ttyn)) {
+	if (get_tty_name(ttyn_buf, sizeof(ttyn_buf), &ttyn)) {
 		fprintf(stderr,
 			_("Error!  Could not retrieve the name of the terminal.\n"));
 		return -1;
@@ -1286,6 +1312,10 @@ int main(int argc, char *argv[])
 	if (!ttyn) {
 		fprintf(stderr,
 			_("Warning!  Could not retrieve tty information.\n"));
+	} else if (!tty_name_ok(ttyn)) {
+		fprintf(stderr,
+			_("Error!  The name of the terminal is not that of a device in /dev.\n"));
+		return -1;
 	}
 
 	if (parse_command_line_arguments(argc, argv, ttyn, old_context,
diff --git a/policycoreutils/newrole/tests/test_controlling_tty.c b/policycoreutils/newrole/tests/test_controlling_tty.c
index 5d63596e56b2..a40a4af5e561 100644
--- a/policycoreutils/newrole/tests/test_controlling_tty.c
+++ b/policycoreutils/newrole/tests/test_controlling_tty.c
@@ -10,6 +10,11 @@
  * neither relabeled nor given up. That includes one whose line discipline
  * has it look like no terminal.
  *
+ * The name of the terminal goes to PAM and into the audit record. The caller
+ * can open the terminal by a name of its choice, with spaces and with fields
+ * of an audit record in it, and ttyname() returns that name; newrole only
+ * takes the name of a device in /dev.
+ *
  * newrole.c is compiled into the test. A pseudoterminal is made the
  * controlling terminal of a session that the test starts, so neither
  * SELinux nor a privilege is needed.
@@ -30,25 +35,23 @@
 #define N_NULL 27
 #endif
 
-/* What ttyname() fails with, if anything, e.g. for a terminal of a devpts
+/* What ttyname_r() fails with, if anything, e.g. for a terminal of a devpts
  * that is not mounted here. */
 static int ttyname_errno;
 
-static char *test_ttyname(int fd)
+static int test_ttyname_r(int fd, char *buf, size_t size)
 {
-	if (ttyname_errno) {
-		errno = ttyname_errno;
-		return NULL;
-	}
-	return ttyname(fd);
+	if (ttyname_errno)
+		return ttyname_errno;
+	return ttyname_r(fd, buf, size);
 }
 
 /* main() of newrole.c is not used here */
 int newrole_main(int argc, char *argv[]);
 #define main newrole_main
-#define ttyname test_ttyname
+#define ttyname_r test_ttyname_r
 #include "../newrole.c"
-#undef ttyname
+#undef ttyname_r
 #undef main
 
 static int failures;
@@ -70,13 +73,31 @@ static int have_dev_tty(void)
 	return 1;
 }
 
+static void check_name(const char *name, int accepted)
+{
+	char what[256];
+	size_t n = 0;
+
+	n += snprintf(what, sizeof(what), "the name ");
+	for (const char *p = name; *p && n < sizeof(what) - 20; p++) {
+		if (*p > 0x20 && *p < 0x7f)
+			what[n++] = *p;
+		else
+			n += snprintf(what + n, sizeof(what) - n, "\\%03o",
+				      (unsigned char)*p);
+	}
+	snprintf(what + n, sizeof(what) - n, " is %s",
+		 accepted ? "taken" : "refused");
+	check(what, tty_name_ok(name) == accepted);
+}
+
 /* What the new shell or command is: a child of the process on the terminal. */
 __attribute__((noreturn)) static void command(const char *slave_name, int ready)
 {
 	pid_t session = getsid(0), group = getpgrp();
 	int fd;
 
-	char *name;
+	char buf[64], *name;
 	int fds[2], ldisc;
 
 	/* standard input: the terminal, then a pipe */
@@ -85,10 +106,30 @@ __attribute__((noreturn)) static void command(const char *slave_name, int ready)
 		_exit(2);
 	close(fd);
 	check("a terminal on standard input has its name",
-	      !get_tty_name(&name) && name && !strcmp(name, slave_name));
+	      !get_tty_name(buf, sizeof(buf), &name) && name &&
+		      !strcmp(name, slave_name));
 	ttyname_errno = ENODEV;
-	check("a terminal without a name is refused", get_tty_name(&name));
+	check("a terminal without a name is refused",
+	      get_tty_name(buf, sizeof(buf), &name));
 	ttyname_errno = 0;
+	check("a terminal with a name that is too long is refused",
+	      get_tty_name(buf, 4, &name));
+
+	check_name("/dev/pts/0", 1);
+	check_name("/dev/tty1", 1);
+	check_name("/dev/ttyS0", 1);
+	check_name("/dev/console", 1);
+	check_name("/dev/lxc/tty1", 1);
+	check_name("/dev/serial/by-id/usb-FTDI_FT232R-if00-port0", 1);
+	check_name(slave_name, 1);
+	check_name("/tmp/tmpdir/pts res=failed terminal=/1", 0);
+	check_name("/dev/shm/pts res=failed terminal=/1", 0);
+	check_name("/dev/shm/pts\x1d/1", 0);
+	check_name("/dev/pts/1\n", 0);
+	check_name("/dev/shm/a=b/1", 0);
+	check_name("/tmp/pts/1", 0);
+	check_name("/dev/../tmp/pts/1", 0);
+	check_name("pts/1", 0);
 
 	/*
 	 * Any process on the terminal can set a line discipline with which
@@ -103,22 +144,24 @@ __attribute__((noreturn)) static void command(const char *slave_name, int ready)
 		check("the terminal looks like none with N_NULL",
 		      !isatty(STDIN_FILENO) && !ttyname(STDIN_FILENO));
 		check("a terminal with N_NULL is refused",
-		      get_tty_name(&name) && !name);
+		      get_tty_name(buf, sizeof(buf), &name) && !name);
 		ldisc = N_TTY;
 		check("the terminal is one again with N_TTY",
 		      !ioctl(STDIN_FILENO, TIOCSETD, &ldisc) &&
 			      isatty(STDIN_FILENO));
-		check("and has its name", !get_tty_name(&name) && name &&
-						  !strcmp(name, slave_name));
+		check("and has its name",
+		      !get_tty_name(buf, sizeof(buf), &name) && name &&
+			      !strcmp(name, slave_name));
 	}
 
 	ttyname_errno = ENODEV;
 	if (dup2(fds[0], STDIN_FILENO) < 0)
 		_exit(2);
 	check("a pipe has no name and is not refused",
-	      !get_tty_name(&name) && !name);
+	      !get_tty_name(buf, sizeof(buf), &name) && !name);
 	ttyname_errno = 0;
-	check("nor without the failure", !get_tty_name(&name) && !name);
+	check("nor without the failure",
+	      !get_tty_name(buf, sizeof(buf), &name) && !name);
 	close(fds[0]);
 	close(fds[1]);
 
-- 
2.56.1

