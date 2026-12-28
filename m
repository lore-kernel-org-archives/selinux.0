Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492035;
	b=RUi6VMe/Tr/uWRLu4wLCZKig7JWg1KavLuwgnWtcc+IXv3eGrmPQ9nporI3cbdPmnzmB
	 RarPwo14NihpilVe7h5VLMX9AQLE/qhsWANxy4saYNstLkFyeThW+mPNvxNiXibp+WzV7
	 qcOU1ekBxwHp1ymUDGQr+oq4g3knNCSDxRmyDTcQv57P3IYXXDHD5Mx03kGbWf2aoiP23
	 9EL4YGVLyVPSEP4PBmJBMVCYjikIRmcAYkQ2VG+iasOuUTLgvcVAP4QHSCR95uuNWmgcR
	 FCIIoTflvz47nAM3upzGB2ZvqhVwpdvrrR//X29fWtJlVlR9E7ZFxVNI7dnaiFlTnIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ylXwuFrra+SWgJU9Cz2Jqm6HFOt/NR3U/DDPSIivFxI=;
	b=fHgLIXigbXwX5xSjMca25IgOThYwIVIyVh8BGvf0isZIW3A4WtkdiKdVW/bYGTw9RIbS
	 /gsJZkAc9S6wFY8giP5Z/OIdwCstJrKsXgYyoe1xTO/Aatgj2y0g5EExnw5ObuVHe7TH5
	 nHIOuBqxD1SYD6wIj9feZb734p7Il6zMXSrR3wurfMa2rQZeScsPwP6M7BN10CkoZKmbC
	 7P4qTbcXsAg45tAMF06OZL1/j6g3uP4FV10IUzgMCbeo5m13KvWeodN0sfyCx/WAQLVmW
	 8zEz9w9ig/vtPzIKi65jX6FiQDZAUYb8ZtmqkKz+UDuEwojzoupeun096gMuCGJpE3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gI577hEy;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD50606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD50606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gI577hEy
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95270c9b52eso632321185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492034; x=1799096834; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ylXwuFrra+SWgJU9Cz2Jqm6HFOt/NR3U/DDPSIivFxI=;
        b=gI577hEyT8IrTlRao20a1J/KLUy+GCSGBYXjY9fgvb2r1NXPHmOlRjsNFtO0xfPmSv
         Ob0FNZDDcQzJyrnov6xqF7Qa5kKJM1UhLISRWeFtgXle2n8dlK1hwzYP5ImeL5bLAQbj
         X9NuSHDqQEb26ShwfKEcJ0GLhLGjBzsaUdY2PtXuMQ4sYHSSgSsA9u0GtJ1Q07LhhBP2
         aLM7d07G2kTVLoKoyzgm5ephogWI6e2TV+ZMwjC+2eGYmDLLHdRXM+Una7SD/lJr0gkE
         sFHewf2hu+fPcBW18CAWAiCebMJKgIcnyXrCEViEue2relmvhZANBIccrRfIsaVPOhDC
         JwNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492034; x=1799096834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ylXwuFrra+SWgJU9Cz2Jqm6HFOt/NR3U/DDPSIivFxI=;
        b=uJZOsImo8jew8x3uHCvtqRyHOSpJ50F4zERALfblvpUYwFBptDqYnCf+yCfmpqBGqI
         7ENUqFY/RS/r3KZ7GeLgCjZNHjvl7KXArmBys1l1lsvHWA27OcVb3g8zon8pKMWL8oT6
         WjMidlTMm68iBZLl/ouGggcdhpn3kEsbb0WlOHA8ZVgWdklA+iLKYhbKbmy7konElcCw
         2qbuotuxQlrTF8N8v7GmM8kJxTrFapjDm62UEjFRub++7KNEWY8ExS34SxIV0GHfugH5
         eLver1/iDkj4bEaygtYE+hT+CU0zmd1KqGdwMtD+fLYoTsjG8IgIcXGno6ts/hraZqf5
         9NhA==
X-Gm-Message-State: AB4q+uFlB7+StKe25LeP4+7FQC3RlN8DMi6BpKfoH853cAdEj/6RQ+zr
	YYHzcIqgDsrftRvzHAaTpmPZ6NHA5pK85KD7UTqD5RgcoMkPIOWC+MmAGp4r6AAT
X-Gm-Gg: AZFdTZcQqD82NbBmobIHp2WAMC2BFa5VhgtyIZpRMFsjO/SzCGxeJvHmkSOZ7nznjSk
	y6BXA6va/x/IlqjVKcyIHC9l6zqK4bbwqddMQT6DRcYzzT0aJpDmxI5bMuYj41jXGYVVS3mIONB
	Ie+cHrPi4HwdsdPFJTFGTpAeuX90u5HzAegOUfaLSPq0T1v0lGsuNMlkw7kqvGwoo6Gkr2vtcCL
	pWYBuWPvM7wEEA4MChI1Vn2WxxbZRoH8yfQhRwxlRthmLh4eaAmfatjYBgmAomUk/DocaXo7sxo
	3vjUC/TXxei/c6AAGB5maos01BhggpdUmzOLnXVy7SVPDrWy27/bSffbFKoW98VNhxMfPhaO4rd
	zzxshJd5qfHEXhrOz2JIIVOjkTSm2S2bkALyqZkOMQUprv4ZOjSWKA12fBkpQxUowgdgFLOWjdn
	060LQ5VD2cd/gfEvlr8iR0YEvqSTA0RA7iguNLCY73EmOfvG5xPZECocr8d9JUJ5eQRVDF8F5U1
	ccqkNTgr3RbXuTI9FkfVma4IlRBhL8nxXlHHDQXBaex0rE8C5cZUj8rU17a1CireglV4V/ZdVKd
	EduCZJjvTxSziazmInIzfC5H8UkJ2ZeqHu3dgjSoZ6XQ8OnDqc6A0zRHOjkDLF2r9S3j743NGAZ
	WDWRyqygqXENX9maSvdHmjEIRd3RSpo2oceNKVN38qyKrLpJSCMtGp0sIadkPgWZkzJKYxHRWRd
	x1UFsP0VpFCIbTGHbY9QtpTgwZ9vKhaRyKjBnHG/ISCqF0/kRGoYhAmMs8yiw4RDEP3OJ/
X-Received: by 2002:a05:620a:408c:b0:949:57b4:387a with SMTP id af79cd13be357-9562ad920bcmr3855922685a.36.1798492033914;
        Mon, 28 Dec 2026 13:07:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 007/423] newrole: start the command without a controlling terminal if stdin is not one
Date: Mon, 28 Dec 2026 15:59:18 -0500
Message-ID: <20261228210648.3758819-7-stephen.smalley.work@gmail.com>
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

newrole relabels the terminal of the caller for the new context only if
it is standard input, and checks it against securetty_types for -l only
then. With standard input from a pipe or a file, the new shell or
command still has the terminal of the caller as its controlling
terminal: it opens it as /dev/tty, where its label is not looked at,
and where the kernel permits TIOCSTI, it puts input on it that the
shell of the caller reads in the old context. With -l that is a flow of
information between two levels on a terminal that was neither relabeled
nor checked.

Give up the controlling terminal in the child in that case, with
TIOCNOTTY. The child is not a session leader, so this affects only the
child and what it starts, it stays in the foreground process group and
is still ended by an interrupt typed at the terminal, and it cannot get
the terminal back. A shell that reads its commands from something that
is not a terminal does no job control, so none is lost. Where /dev/tty
cannot be used, start a session instead.

newrole only knows of a terminal on standard input by its name. Where
ttyname() fails for one, as it does for a pseudoterminal of a devpts
instance that is not mounted in /dev/pts, newrole warned and went on:
the terminal was not relabeled, not checked for -l and, being a
terminal, not given up either. Fail in that case. Standard input that
is not a terminal is still accepted without a name.

Whether it is a terminal cannot be asked with isatty(): like ttyname()
it asks the line discipline, which every process that has the terminal
open can change. With N_NULL both fail on a terminal as they do on a
pipe, so a caller that set it would have newrole take the terminal for
none, and the new shell or command, which keeps standard input, sets
N_TTY again and uses it. Ask for the window size as well, which the
terminal answers itself whatever the line discipline, and fail for
every terminal that has no name.

Without a name, pass "?" as the terminal to audit_log_user_message().
Given NULL, libaudit looks for a terminal on standard input, output
and error itself and puts the name of one that newrole has not looked
at into the record.

Nothing else changes when standard input is a terminal: an interactive
shell needs it as its controlling terminal. Say in newrole.1 what that
means with -l, that the kernel permits TIOCSTI unless it is configured
otherwise, that a policy rule against it has to cover /dev/tty, and that
a virtual console has a second way to do the same before Linux 6.7.

Reference: ANT-2026-CS7FDNYM
Reference: ANT-2026-YAF9ETR6
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/Makefile                      |   1 +
 policycoreutils/newrole/Makefile              |  10 +-
 policycoreutils/newrole/newrole.1             |  32 ++-
 policycoreutils/newrole/newrole.c             |  86 ++++++-
 .../newrole/tests/test_controlling_tty.c      | 231 ++++++++++++++++++
 6 files changed, 347 insertions(+), 14 deletions(-)
 create mode 100644 policycoreutils/newrole/tests/test_controlling_tty.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 33e7414cbc7c..8b9a30850e4f 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -1,5 +1,6 @@
 load_policy/load_policy
 newrole/newrole
+newrole/tests/test_controlling_tty
 run_init/open_init_pty
 run_init/run_init
 secon/secon
diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 5d8a83ac6c30..20215c07850e 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -17,5 +17,6 @@ test:
 	bash ./tests/test_fixfiles_exclude.sh
 	(cd setfiles && $(MAKE) setfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
+	(cd newrole && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/newrole/Makefile b/policycoreutils/newrole/Makefile
index fcd2661ff28d..9edd5f4b160a 100644
--- a/policycoreutils/newrole/Makefile
+++ b/policycoreutils/newrole/Makefile
@@ -84,8 +84,16 @@ else
 endif
 endif
 
+tests/test_controlling_tty: tests/test_controlling_tty.c newrole.c $(EXTRA_OBJS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
+
+TESTS = tests/test_controlling_tty
+
+test: $(TESTS)
+	for t in $(TESTS) ; do ./$$t || exit 1 ; done
+
 clean:
-	rm -f newrole *.o 
+	rm -f newrole *.o tests/test_controlling_tty
 
 relabel: install
 	/sbin/restorecon $(DESTDIR)$(BINDIR)/newrole
diff --git a/policycoreutils/newrole/newrole.1 b/policycoreutils/newrole/newrole.1
index a98a2ff2d6ee..9c4bd633aada 100644
--- a/policycoreutils/newrole/newrole.1
+++ b/policycoreutils/newrole/newrole.1
@@ -101,24 +101,42 @@ relabeled in that case.
 Whether the level change itself is allowed is determined by the SELinux
 policy.
 .PP
-If the caller has a controlling terminal, the new shell or command
-shares it.
+If standard input is not a terminal, the new shell or command is started
+without a controlling terminal:
+.I /dev/tty
+is not available to it.
+.PP
+If standard input is a terminal, the new shell or command shares it with
+the caller as its controlling terminal.
+.B newrole
+fails if it cannot get the name of that terminal.
 On systems that permit the
 .B TIOCSTI
-ioctl, a program in the new context can leave input on that terminal
-for the caller's shell to read in its original context after
+ioctl, a program in the new context can put input on that terminal, which
+the caller's shell reads in its original context when
 .B newrole
-exits.
+is stopped or has exited.
+With
+.BR \-l ,
+this is a flow of information between the two levels that the policy does
+not control.
 .PP
 When running untrusted programs in the new context, use a dedicated
 terminal that no shell in the original context will read afterward,
 or configure SELinux policy to deny
 .B TIOCSTI
-to the new domain.
+to the new domain, both on its terminals and on
+.IR /dev/tty .
 Since Linux 6.2, setting
 .I dev.tty.legacy_tiocsti
 to 0 blocks this ioctl for processes without
-.BR CAP_SYS_ADMIN .
+.BR CAP_SYS_ADMIN ;
+the default of this setting is taken from the kernel configuration
+.RB ( CONFIG_LEGACY_TIOCSTI ),
+and permits the ioctl unless that was changed.
+On a virtual console, a process without
+.B CAP_SYS_ADMIN
+can also paste the selection as input before Linux 6.7.
 .SH EXAMPLE
 .br
 Changing role:
diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index a81c35866734..169cfdba8459 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -60,6 +60,7 @@
 #include <stdlib.h> /* for malloc(), realloc(), free() */
 #include <pwd.h> /* for getpwuid() */
 #include <ctype.h>
+#include <sys/ioctl.h> /* for TIOCGWINSZ, TIOCNOTTY */
 #include <sys/types.h> /* to make getuid() and getpwuid() happy */
 #include <sys/wait.h> /* for wait() */
 #include <getopt.h> /* for getopt_long() form of getopt() */
@@ -720,8 +721,9 @@ static int send_audit_message(int success, const char *old_context,
 		rc = -1;
 		goto out;
 	}
+	/* Without a name, libaudit would look for a terminal itself. */
 	rc = audit_log_user_message(audit_fd, AUDIT_USER_ROLE_CHANGE, msg, NULL,
-				    NULL, ttyn, success);
+				    NULL, ttyn ? ttyn : "?", success);
 	if (rc <= 0) {
 		fprintf(stderr, _("Error sending audit message.\n"));
 		rc = -1;
@@ -957,9 +959,12 @@ static int parse_command_line_arguments(int argc, char **argv, char *ttyn,
 			 * master, so relabeling only the pty would allow an
 			 * uncontrolled flow between the two levels.  This
 			 * is not intended to restrict where newrole -l may be
-			 * run from: if ttyn is NULL, relabel_tty() relabels
-			 * nothing and there is nothing to check.  Policy
-			 * controls the level change itself.
+			 * run from: if ttyn is NULL, standard input is not a
+			 * terminal (get_tty_name()), relabel_tty() relabels
+			 * nothing, and the new process does not keep the
+			 * controlling terminal of the caller
+			 * (drop_controlling_tty()).
+			 * Policy controls the level change itself.
 			 */
 			if (ttyn) {
 				if (fgetfilecon(STDIN_FILENO, &tty_con) >= 0) {
@@ -1078,6 +1083,67 @@ err_free:
 	return -1;
 }
 
+/*
+ * Set *ttyn to the name of the terminal on standard input, or to NULL if
+ * standard input is not a terminal. Returns zero on success, non-zero if
+ * standard input is a terminal whose name cannot be told.
+ *
+ * Such a terminal could not be relabeled for the new context, nor checked
+ * for a change of level, and the new shell or command would have it all
+ * the same, also as its controlling terminal: see drop_controlling_tty().
+ *
+ * ttyname() and isatty() ask the line discipline of the terminal, which
+ * any process that has the terminal open can change: with one that answers
+ * nothing (N_NULL) both fail on a terminal as they do on a pipe, and the
+ * new shell or command only has to set the usual one again. The window
+ * size is kept by the terminal itself, whatever the line discipline; a
+ * terminal that has been hung up does not have it, nor anything else.
+ */
+static int get_tty_name(char **ttyn)
+{
+	struct winsize ws;
+
+	*ttyn = ttyname(STDIN_FILENO);
+	if (*ttyn && **ttyn != '\0')
+		return 0;
+
+	*ttyn = NULL;
+	if (isatty(STDIN_FILENO) || !ioctl(STDIN_FILENO, TIOCGWINSZ, &ws))
+		return -1;
+	return 0;
+}
+
+/*
+ * Give up the controlling terminal, for this process and for those that it
+ * starts. Returns zero on success, non-zero otherwise.
+ *
+ * The terminal of the caller is relabeled for the new context only if it is
+ * standard input. Otherwise the new shell or command has no business with
+ * it, but would still reach it as /dev/tty, whatever its label is, and
+ * could put input on it for the shell of the caller (TIOCSTI).
+ *
+ * A process that is not a session leader gives up the terminal for itself
+ * only and stays in its process group, so the signals of the terminal still
+ * reach it, and it cannot get the terminal back.
+ */
+static int drop_controlling_tty(void)
+{
+	int fd, rc;
+
+	fd = open("/dev/tty", O_RDONLY | O_NOCTTY | O_CLOEXEC);
+	if (fd < 0 && errno == ENXIO)
+		return 0; /* there is none */
+	if (fd >= 0) {
+		rc = ioctl(fd, TIOCNOTTY);
+		close(fd);
+		if (!rc)
+			return 0;
+	}
+
+	/* a session of its own has no controlling terminal either */
+	return setsid() < 0 ? -1 : 0;
+}
+
 /**
  * Take care of any signal setup
  */
@@ -1212,8 +1278,12 @@ int main(int argc, char *argv[])
 		return -1;
 	}
 
-	ttyn = ttyname(STDIN_FILENO);
-	if (!ttyn || *ttyn == '\0') {
+	if (get_tty_name(&ttyn)) {
+		fprintf(stderr,
+			_("Error!  Could not retrieve the name of the terminal.\n"));
+		return -1;
+	}
+	if (!ttyn) {
 		fprintf(stderr,
 			_("Warning!  Could not retrieve tty information.\n"));
 	}
@@ -1394,6 +1464,10 @@ int main(int argc, char *argv[])
 			fprintf(stderr, _("Could not replace descriptors.\n"));
 			goto err_close_pam;
 		}
+	} else if (drop_controlling_tty()) {
+		fprintf(stderr,
+			_("Could not give up the controlling terminal.\n"));
+		goto err_close_pam;
 	}
 	/*
 	 * Step 5:  Execute a new shell with the new context in `new_context'. 
diff --git a/policycoreutils/newrole/tests/test_controlling_tty.c b/policycoreutils/newrole/tests/test_controlling_tty.c
new file mode 100644
index 000000000000..5d63596e56b2
--- /dev/null
+++ b/policycoreutils/newrole/tests/test_controlling_tty.c
@@ -0,0 +1,231 @@
+/*
+ * Check that newrole can detach the new shell or command from the
+ * controlling terminal of the caller.
+ *
+ * newrole does this if standard input is not a terminal: no terminal is
+ * relabeled for the new context then, but the new process would still reach
+ * the terminal of the caller as /dev/tty. The process has to stay in its
+ * process group, so that an interrupt typed at the terminal still ends it.
+ * A terminal on standard input that has no name is refused: it would be
+ * neither relabeled nor given up. That includes one whose line discipline
+ * has it look like no terminal.
+ *
+ * newrole.c is compiled into the test. A pseudoterminal is made the
+ * controlling terminal of a session that the test starts, so neither
+ * SELinux nor a privilege is needed.
+ */
+#define _GNU_SOURCE
+#include <sys/ioctl.h>
+#include <sys/wait.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+/* The line discipline that answers nothing, since Linux 4.14 */
+#ifndef N_NULL
+#define N_NULL 27
+#endif
+
+/* What ttyname() fails with, if anything, e.g. for a terminal of a devpts
+ * that is not mounted here. */
+static int ttyname_errno;
+
+static char *test_ttyname(int fd)
+{
+	if (ttyname_errno) {
+		errno = ttyname_errno;
+		return NULL;
+	}
+	return ttyname(fd);
+}
+
+/* main() of newrole.c is not used here */
+int newrole_main(int argc, char *argv[]);
+#define main newrole_main
+#define ttyname test_ttyname
+#include "../newrole.c"
+#undef ttyname
+#undef main
+
+static int failures;
+
+static void check(const char *what, int ok)
+{
+	dprintf(STDOUT_FILENO, "%s: %s\n", ok ? "ok" : "FAIL", what);
+	if (!ok)
+		failures++;
+}
+
+static int have_dev_tty(void)
+{
+	int fd = open("/dev/tty", O_RDWR | O_NOCTTY);
+
+	if (fd < 0)
+		return 0;
+	close(fd);
+	return 1;
+}
+
+/* What the new shell or command is: a child of the process on the terminal. */
+__attribute__((noreturn)) static void command(const char *slave_name, int ready)
+{
+	pid_t session = getsid(0), group = getpgrp();
+	int fd;
+
+	char *name;
+	int fds[2], ldisc;
+
+	/* standard input: the terminal, then a pipe */
+	fd = open(slave_name, O_RDWR);
+	if (fd < 0 || pipe(fds) < 0 || dup2(fd, STDIN_FILENO) < 0)
+		_exit(2);
+	close(fd);
+	check("a terminal on standard input has its name",
+	      !get_tty_name(&name) && name && !strcmp(name, slave_name));
+	ttyname_errno = ENODEV;
+	check("a terminal without a name is refused", get_tty_name(&name));
+	ttyname_errno = 0;
+
+	/*
+	 * Any process on the terminal can set a line discipline with which
+	 * the terminal answers neither ttyname() nor isatty(), and the
+	 * command can set the usual one again.
+	 */
+	ldisc = N_NULL;
+	if (ioctl(STDIN_FILENO, TIOCSETD, &ldisc) < 0) {
+		dprintf(STDOUT_FILENO, "skip: no N_NULL line discipline: %s\n",
+			strerror(errno));
+	} else {
+		check("the terminal looks like none with N_NULL",
+		      !isatty(STDIN_FILENO) && !ttyname(STDIN_FILENO));
+		check("a terminal with N_NULL is refused",
+		      get_tty_name(&name) && !name);
+		ldisc = N_TTY;
+		check("the terminal is one again with N_TTY",
+		      !ioctl(STDIN_FILENO, TIOCSETD, &ldisc) &&
+			      isatty(STDIN_FILENO));
+		check("and has its name", !get_tty_name(&name) && name &&
+						  !strcmp(name, slave_name));
+	}
+
+	ttyname_errno = ENODEV;
+	if (dup2(fds[0], STDIN_FILENO) < 0)
+		_exit(2);
+	check("a pipe has no name and is not refused",
+	      !get_tty_name(&name) && !name);
+	ttyname_errno = 0;
+	check("nor without the failure", !get_tty_name(&name) && !name);
+	close(fds[0]);
+	close(fds[1]);
+
+	check("the command has the terminal at first", have_dev_tty());
+	check("the terminal is given up", !drop_controlling_tty());
+	check("/dev/tty is gone", !have_dev_tty() && errno == ENXIO);
+	check("the command is in its session and process group",
+	      getsid(0) == session && getpgrp() == group);
+
+	/* opening the terminal by its name does not bring it back */
+	fd = open(slave_name, O_RDWR);
+	check("the terminal does not come back by opening it",
+	      fd >= 0 && !have_dev_tty() && ioctl(fd, TIOCSCTTY, 0) < 0 &&
+		      !have_dev_tty());
+
+	if (fork() == 0)
+		_exit(have_dev_tty());
+	wait(&fd);
+	check("a child of the command has no /dev/tty either",
+	      WIFEXITED(fd) && WEXITSTATUS(fd) == 0);
+
+	check("nothing to give up is not an error", !drop_controlling_tty());
+
+	/* wait for the interrupt that is typed at the terminal */
+	if (write(ready, failures ? "F" : "K", 1) != 1)
+		_exit(2);
+	sleep(10);
+	_exit(3);
+}
+
+/* What newrole and the shell of the caller are: the session of a terminal. */
+__attribute__((noreturn)) static void session(int master,
+					      const char *slave_name)
+{
+	int fd, status, ready[2];
+	char result = '?';
+	pid_t pid;
+
+	if (setsid() < 0 || (fd = open(slave_name, O_RDWR)) < 0 ||
+	    (ioctl(fd, TIOCSCTTY, 0) < 0 && !have_dev_tty()) ||
+	    pipe(ready) < 0) {
+		perror("session");
+		_exit(1);
+	}
+	signal(SIGINT, SIG_IGN);
+
+	pid = fork();
+	if (pid < 0)
+		_exit(1);
+	if (pid == 0) {
+		signal(SIGINT, SIG_DFL);
+		close(ready[0]);
+		command(slave_name, ready[1]);
+	}
+	close(ready[1]);
+	if (read(ready[0], &result, 1) != 1 || result != 'K')
+		failures++;
+
+	/* Ctrl-C */
+	if (write(master, "\003", 1) != 1)
+		failures++;
+	if (waitpid(pid, &status, 0) != pid)
+		_exit(1);
+	check("an interrupt at the terminal still ends the command",
+	      WIFSIGNALED(status) && WTERMSIG(status) == SIGINT);
+	check("the caller keeps the terminal", have_dev_tty());
+	_exit(failures ? 1 : 0);
+}
+
+int main(void)
+{
+	int master, status;
+	char *slave_name;
+	pid_t pid;
+
+	master = posix_openpt(O_RDWR | O_NOCTTY);
+	if (master < 0 || grantpt(master) || unlockpt(master) ||
+	    !(slave_name = ptsname(master))) {
+		perror("pty");
+		return 2;
+	}
+
+	pid = fork();
+	if (pid < 0)
+		return 2;
+	if (pid == 0)
+		session(master, slave_name);
+	if (waitpid(pid, &status, 0) != pid)
+		return 2;
+	if (!WIFEXITED(status) || WEXITSTATUS(status))
+		failures++;
+
+	/* without any terminal: a session of its own, as under cron */
+	pid = fork();
+	if (pid < 0)
+		return 2;
+	if (pid == 0) {
+		if (setsid() < 0)
+			_exit(2);
+		check("no controlling terminal is not an error",
+		      !have_dev_tty() && !drop_controlling_tty());
+		_exit(failures ? 1 : 0);
+	}
+	if (waitpid(pid, &status, 0) != pid)
+		return 2;
+	if (!WIFEXITED(status) || WEXITSTATUS(status))
+		failures++;
+
+	return failures ? 1 : 0;
+}
-- 
2.56.1

