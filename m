Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492051;
	b=FlIdztx4c+A6fmrLyGrXLCtjItkSMAF8hcCZnKYtIUAk3lQlwCQ0KFxnxc2PtTMAees7
	 7TCm311LOVKrVa0AJrAvh1uRO/OTG4KxgKLNqomwbIUG4rIRKJRLe15BLKabkQaubfBXB
	 NnrvHnDgN3aEDFCWmMJ7HdkXDK1/ddY+aEA6NSfjU1nUCBPk4c18J+5bxm7Olu3GpmZn1
	 EPaeC0Jfi5n7iB/h5g2Uw+L48W714UNT5GDF99r95uOJop2zV/hLQ8Ysq+fre38HFgS4d
	 rFZtZXGUHzBaVYt68sqHd+WK2iNVHFdf3TmooEjXWSlD2EQAfxSdr6bgpGgnjg+uvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JnB1Ifm7iGa/jsRt1ACBFAMEfB6Iw6DBxp/wa0dI7ic=;
	b=iJHzAy9aCoOYieGdTY1eTscsOS3ufsOZbswD8g7m4oiGkcwxSrhzxxZCMsalqNUL+qmE
	 6Y0JN1sBlNPmNcbyApDvs7FxEfAwJJ5oqRuZOnc0DDanEVEtUQDYGbsoZP9q/h9VXjzDn
	 PpMQiNmkI2XPt2/Yv1ea61QJdiWeu08zpX1GpKoGudzjkZxVb/6FcZX+HkYN39pZABphI
	 IceCb8yyXuA+nlp7syG25b/jpI2zNkRsWz5HJBoZldcvIebO1MlkbcoExAZpL73Qj7gU0
	 tqFPoGAjc4u2qR1ms4U23ZApQRqxcrrw053WUWvQ2DFm/scEIxvI0z+qcBsesheQBuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CG2xpArQ;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E6C606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E6C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CG2xpArQ
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c3441515fso736598985a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492050; x=1799096850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JnB1Ifm7iGa/jsRt1ACBFAMEfB6Iw6DBxp/wa0dI7ic=;
        b=CG2xpArQCf0zSItiUwd67jQBo2LZAjhkek7lLVFSgrcHzLq33GJ/10GwFlG1Z9JpLV
         giXdvTXw5rG7FGb7yPhjc8d7DLRMEtl0ESAP1Dfbi3+VyuoLmt9nxvP1TV+zw5eZA/aL
         XUnS/AkqzaiKETYR0rL3HhAjVxfrV8eUDiBJvJWV+x9R96bFrDzVPFINyfERQUU0Qnlj
         GuFxQE/VhTZCTzzTf29DMs+5Kv4BfmFI4vWsSqDTbrcuv7bGGReOcS5cODu5GYnHipWo
         PZCIXwdIAI5MgTqGWX+RAj8aw79dSLjxTmVGiwbuvVY8t5Idmd2tnU3SF5NpiEe1ZrI1
         QQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492050; x=1799096850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JnB1Ifm7iGa/jsRt1ACBFAMEfB6Iw6DBxp/wa0dI7ic=;
        b=OvaD5HDp/9SiBupJmDVFqkZpo/+6M/USdRjfrBjWagiXubUSM4r5ahRnq7q337gcWa
         TXC1IU4CtZuC7q5oiVxzwemf8a3IsbZOjjZOecdDw2B5Jwz+K/62+daTDwmde8InZRa7
         K7gDyyA81dPFj6r+5LngfiG7hFTq12RslRta08fLGYupT1A9wDaYkNsETMzGUb6xSJ1Z
         Jup9UFqpfMEejTKGBm1dF4jU8aHDTZITyyZbpEJj7LI3DznGktpJFseoZ7uq1VGL1aAU
         tQKv38aeP4P6IzYyw48H/L7iulEYWseqcGQBm+WXhEpfmI0YMFSrb8bpWB66XBOeK4Gi
         0FcA==
X-Gm-Message-State: AB4q+uGyGjbdrN9lF1c2MaWMIY8cey8Kf/wEEOt4HMb6/tHXReARZbve
	AdWImdeoh0DahBFCYWvOIH8EGg+hRGq7u7nQEbgnTFWneg7j3DqqwiDtpePxx6Zn
X-Gm-Gg: AZFdTZeN8uVt2lVnwwU/Vv7Ut2mv9nTthvmXX8cQkzHUlR3DmDNjnl4G62vRi8e2QSX
	b4nz3+mU00rDnyLz8bZdLeKht/DhEadfsnJPJQMStYvEXPca4b0ytXya/QTDND3+HlnSys6C+Di
	vqhhNGZA9hnyyl4EA8GTe3Iq3mGp8pUnGmFUdKG0ANbuD0Z0ZqUQxiHMdl7NOpeLs7GxyfwCsXJ
	xM7mk2WZ1gT+ucNsKgTCebgzS+SjzeDBZ+m10lFvxnHxBDhm7vodz2PU1i5h0FK4HMDDbcq7lgG
	jPf6tfh8ZsldFCC1f08He981iK/bZJ2LD7o+kGzPJYEpi0NVhaJ4Ap2m/wLJmrS0pMujJNvogtY
	7tQcId0ijjXDmS7YFERQ7OAAW776MkaUHN1f7CurKrjGlLSzlxDZ/n1eaFgL+ETHmEK4ojv8BrG
	jthotk3SLrukuSZx499dd87kbQrJtuoay7ea5z3pdF3Kw/PWohB5EAcxCg+2Xa5xfAaYLAlZskc
	Hqag7Yql9AbsEKBnC0hRBgFNHNkqz7nvkCQ7KPD45EmMaLrZpC7gtH9MeiLuLS2a3Z+zjDoa10i
	SezaIxLOGNO4ZKILBXfUeWGNQZBEd/Ri2c7G1f3p580CYj0baKyyAYVl6YlwH6sYCwHwaPlIC5r
	5qNLv6KcFzo4IXp8GHYrdxHJuCi7I7CosbQDcDdysus9QDwrk0xI1Gxc54vB3ylXLKKjWf2oSxj
	j1dGAhQwtuvd7tZuDBAhMSebggYVC8/7dqh3pNpzMunw08XeOcC9FIFTANAvlAEL7uyfvDkMRb6
	oaBXegCCYTxKii/mA==
X-Received: by 2002:a05:620a:471e:b0:953:d442:5efb with SMTP id af79cd13be357-9562bf08162mr3930300285a.25.1798492050503;
        Mon, 28 Dec 2026 13:07:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 035/423] newrole: do not ask the line discipline whether the tty was hung up
Date: Mon, 28 Dec 2026 15:59:46 -0500
Message-ID: <20261228210648.3758819-35-stephen.smalley.work@gmail.com>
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

Since commit 257c7f47dfb3 ("newrole: verify that the fd refers to a
tty"), restore_tty_label() leaves the terminal alone if isatty() fails
on it, because a terminal that has been hung up may be someone else's
by then. isatty() is the TCGETS ioctl, which is answered by the line
discipline, and the command that newrole runs may select another one:
with N_NULL, TCGETS fails on a terminal that has not been hung up. A
command that does so before it exits, and has a process left behind
select N_TTY again later, keeps the terminal at the label of the new
context, and newrole exits with status 0 and without a message.

Ask for the window size instead. The terminal itself answers that,
whatever the line discipline, and it fails after a hangup as well.

Fixes: 257c7f47dfb3 ("newrole: verify that the fd refers to a tty")
Reference: ANT-2026-8V58PJCF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/newrole/Makefile              |   7 +-
 policycoreutils/newrole/newrole.c             |  10 +-
 .../newrole/tests/test_tty_label.c            | 118 ++++++++++++++++++
 4 files changed, 133 insertions(+), 3 deletions(-)
 create mode 100644 policycoreutils/newrole/tests/test_tty_label.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 8b9a30850e4f..7f15051a1a07 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -1,5 +1,6 @@
 load_policy/load_policy
 newrole/newrole
+newrole/tests/test_tty_label
 newrole/tests/test_controlling_tty
 run_init/open_init_pty
 run_init/run_init
diff --git a/policycoreutils/newrole/Makefile b/policycoreutils/newrole/Makefile
index 9edd5f4b160a..e655d21c2b3b 100644
--- a/policycoreutils/newrole/Makefile
+++ b/policycoreutils/newrole/Makefile
@@ -84,16 +84,19 @@ else
 endif
 endif
 
+tests/test_tty_label: tests/test_tty_label.c newrole.c $(EXTRA_OBJS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
+
 tests/test_controlling_tty: tests/test_controlling_tty.c newrole.c $(EXTRA_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
 
-TESTS = tests/test_controlling_tty
+TESTS = tests/test_tty_label tests/test_controlling_tty
 
 test: $(TESTS)
 	for t in $(TESTS) ; do ./$$t || exit 1 ; done
 
 clean:
-	rm -f newrole *.o tests/test_controlling_tty
+	rm -f newrole *.o tests/test_tty_label tests/test_controlling_tty
 
 relabel: install
 	/sbin/restorecon $(DESTDIR)$(BINDIR)/newrole
diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index a9785ca8f5b1..a8168c83643f 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -848,6 +848,7 @@ static int restore_tty_label(int fd, const char *ttyn, const char *tty_context,
 {
 	int rc = 0;
 	char *chk_tty_context = NULL;
+	struct winsize ws;
 
 	if (!ttyn)
 		goto skip_relabel;
@@ -855,7 +856,14 @@ static int restore_tty_label(int fd, const char *ttyn, const char *tty_context,
 	if (!new_tty_context)
 		goto skip_relabel;
 
-	if (!isatty(fd))
+	/*
+	 * Leave a terminal that has been hung up alone, it may be someone
+	 * else's by now. isatty() does not tell: it asks the line discipline,
+	 * which the command was free to change, and so fails on a terminal
+	 * that is still ours as well. The window size is kept by the terminal
+	 * itself, whatever the line discipline.
+	 */
+	if (ioctl(fd, TIOCGWINSZ, &ws) < 0)
 		goto skip_relabel;
 
 	/* Verify that the tty still has the context set by newrole. */
diff --git a/policycoreutils/newrole/tests/test_tty_label.c b/policycoreutils/newrole/tests/test_tty_label.c
new file mode 100644
index 000000000000..7fd9f3afb223
--- /dev/null
+++ b/policycoreutils/newrole/tests/test_tty_label.c
@@ -0,0 +1,118 @@
+/*
+ * Check that newrole gives a terminal its label back when the command has
+ * ended, unless the terminal has been hung up in the meantime.
+ *
+ * The command has the terminal and may select any line discipline for it.
+ * With the null line discipline, isatty() fails on a terminal that has not
+ * been hung up, and restore_tty_label() left the label of the new context on
+ * it without a word.
+ *
+ * newrole.c is compiled into the test, with the calls that read and set the
+ * label replaced, so that neither SELinux nor a privilege is needed.
+ */
+#define _GNU_SOURCE
+#include <sys/ioctl.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+/* main() of newrole.c is not used here */
+int newrole_main(int argc, char *argv[]);
+#define main newrole_main
+#define fgetfilecon_raw test_fgetfilecon_raw
+#define fsetfilecon_raw test_fsetfilecon_raw
+#include "../newrole.c"
+#undef main
+
+#ifndef N_NULL
+#define N_NULL 27
+#endif
+
+#define OLD "user_u:object_r:user_devpts_t:s2"
+#define NEW "user_u:object_r:user_devpts_t:s0"
+
+static char label[128];
+
+int test_fgetfilecon_raw(int fd __attribute__((unused)), char **con)
+{
+	*con = strdup(label);
+	return *con ? (int)strlen(label) : -1;
+}
+
+int test_fsetfilecon_raw(int fd __attribute__((unused)), const char *con)
+{
+	snprintf(label, sizeof(label), "%s", con);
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
+/* Open a pseudoterminal, which is not made the controlling terminal. */
+static int open_pty(int *master)
+{
+	int fd;
+
+	*master = posix_openpt(O_RDWR | O_NOCTTY);
+	if (*master < 0 || grantpt(*master) < 0 || unlockpt(*master) < 0) {
+		perror("posix_openpt");
+		exit(1);
+	}
+	fd = open(ptsname(*master), O_RDWR | O_NOCTTY);
+	if (fd < 0) {
+		perror(ptsname(*master));
+		exit(1);
+	}
+	return fd;
+}
+
+/* Have newrole restore the label of a terminal that has the new one. */
+static int restore(int fd)
+{
+	snprintf(label, sizeof(label), "%s", NEW);
+	return restore_tty_label(fd, "the terminal", OLD, NEW);
+}
+
+int main(void)
+{
+	int fd, master, rc;
+	int ldisc = N_NULL;
+
+	fd = open_pty(&master);
+	rc = restore(fd);
+	check("the label of the terminal is restored",
+	      rc == 0 && !strcmp(label, OLD));
+
+	if (ioctl(fd, TIOCSETD, &ldisc) < 0) {
+		printf("skip: no null line discipline: %s\n", strerror(errno));
+	} else {
+		rc = restore(fd);
+		check("the label is restored with the null line discipline",
+		      rc == 0 && !strcmp(label, OLD));
+	}
+
+	/* the end of the master hangs the terminal up */
+	close(master);
+	rc = restore(fd);
+	check("the label of a terminal that was hung up is left alone",
+	      rc == 0 && !strcmp(label, NEW));
+	close(fd);
+
+	fd = open_pty(&master);
+	snprintf(label, sizeof(label), "%s", "user_u:object_r:other_t:s0");
+	rc = restore_tty_label(fd, "the terminal", OLD, NEW);
+	check("a label that newrole did not set is left alone",
+	      rc != 0 && strcmp(label, OLD));
+	close(fd);
+	close(master);
+
+	return failures ? 1 : 0;
+}
-- 
2.56.1

