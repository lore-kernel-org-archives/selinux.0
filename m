Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492163;
	b=WWvWz24GOAY62JTjv7bW+ilr3sVA9MzUxphx0Nn7Bopr05IaP1QmVIDYLMhkjdge5tuy
	 rpwcMV8FkIsTkCPduTouQsaWVkz1Pt6RRTpy7OUOmsPVafn9Cc0y+2v0BjtkCOCFlrb3E
	 NC5UZ6t7T0argVP4PQvI0mIJ8Dr9IvPiMXggWSCicYt9mz3oSmVpBBvG/NLfWuwVPNavC
	 Q8IxWjXaHa4CTzCJjKTh581Barrby1qSSNiC4DWejpL9e+2HUQSg4YWj+qEucZKQGRqL2
	 wdw0WIm1dYEVYqdbZMOVaJ/aIQ9I8LXCnhPFLoJvpUXRpVrNmhLeTyfLYFTes9CnpFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o+sF99y0TGfganelKUfJ3uAbw4IMRZt5DB3KSWV5W3Q=;
	b=AYyqGuB4JSk2hYnw/mVAIJ18A9rWEgzYaAFh5ZcUK5wd4Io6xFXBshqpwuIDFnmdhxOr
	 Z7mTzbL2bkA4YZbSofVm4LpSN+9UQ1RPYp1DdRb1q2POt9sNEdkYCluBTV9xva8Bzl2OW
	 OZqbknckNfUYVbEV34Pnyqbp40wvE/5LP5F3lLnwwesgsB6zXe3lQtlmINPSGDy7HCoSX
	 B7eDjakwMoQu+v69wlw67pAi8cUUlZtUTdrAWr/3QJa9dGvkGnCWBJPZjugCuHcIGQ8OS
	 QbsWwezKEnmtVbvkHMKLOZpeZvBbIG6KpiXV1LCq2/3cpCvyhS82AKCuQ6Sx5I7AiyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KdYoea/E";
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 440E9606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 440E9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KdYoea/E
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b0361b7cfso551682685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492162; x=1799096962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+sF99y0TGfganelKUfJ3uAbw4IMRZt5DB3KSWV5W3Q=;
        b=KdYoea/EIbjEESVe7PmlHnZoQT20llrA+Ygh/OjO2pDGy5NfteUfgGZchKUNLZnIAJ
         j/5xEr7nmSwcijERw6smUvHytyMsVB6Tm+T4e4KO1ouO/XcfyHiwl6TgUcF1XOhbPAvW
         ZIQkkbe9O62iUoc1SieggfDNxRkrcVGRwNBoVRztFbH3g1ir+mJoHBDBn51OqFZaYR5e
         otH0h2+Ajp2UNszsZJcpkXoPttK34lVtodbPaUwODQsA7DJSJfsrUEEiYGzeScaotTGL
         0feSAF409uqChDuDjadUJKfMmetlBEXdCvEea/nkRCo7VhHGsjvUa1ltl0XgTHHv2Evy
         abnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492162; x=1799096962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+sF99y0TGfganelKUfJ3uAbw4IMRZt5DB3KSWV5W3Q=;
        b=QBZr5kBf2E6B712NipJyzfPLslB9ppjZ4Z8QBmkt8Q7zXZN3T3fXGiZsAmhHd25CX+
         euelJvvKsWh1xDJrUGFktLLdkK+ZSLuXporgBPpeRKCIJ+kxFA0428A+gpfSy8Jp/hb+
         u/1ICVWtlM30dpYq9TqNL/PBfKcPA1wrg0DnWPAt7grSPqW9DYUcVnhlCaFz0Och+ZmG
         dNKZ7NV1M8Azl47f4qVv1a1ygI2Z2O6aiiezO65WiCkV7x426S/EUPUWLVs0UlWKAEpI
         YAf0Inp3Vkt5+DzwQtKt6cfCkUPFHXjy9q1fP9cdyZGmu7QVVh4A8XWMR3LEyq0Ny8uX
         Qlow==
X-Gm-Message-State: AB4q+uFH6frEBDQanqjMW1hinHCkFDJvYSOqA7gHCGHtvQZn139t74eV
	TqapN7qHdNylOEBwlg6wEpOqLnuwyj+wF1nSB0V9exgT/eyHskh5AlfcwCKEMlPk
X-Gm-Gg: AZFdTZfwRHX+90XppAjtJstrX+zKCvlsKv0uW/2EfAVNH/EJCQ0mGVVNIj4V1qomWiz
	rbwxj7eoQL3blnyF7uh7O+K9GFvde+0o8uyTrKVoFXOIkj4ow8XZdhCNwtLjjlkwcHMH53Xfi9+
	ikmzrj3xc+K+RshelR9b8dgglnNjRXLQWxNMxvjMwQZnoKbTQvkIwbwdHIXX6IydCgHHdpVr6xo
	WKBefkrwGYkkstPjNrKux8mzIlHYCV80MY+e4V11xiEBfTazAC3Vp6o1xPGrdvmDZ/0s9CKGz3H
	kcZeUZ7q6irFGFaH9e4/FIoPbsdOpuWXiSTOGx+XbH0ZiAlESzAjXs2je1aaDDzZrz5iUsd0Ujh
	Ap286EuNsOWEeM8w6K90OAW6v2eD65asNq+xYyAZmiqFho0OFS37Z1eJaVJBA71+THNJ2aZwJMS
	chs2Nwjro6uglyf5BDZbB18T6cPaKtoZ6c3KEKtxYDAJaaqtmtmOBDNydTdkx3sC+3TaFhioay5
	BDheX+tPy06wdObdfU7jc+mvFtn81TFuqhsnCIKWPCtimOKvNxI5Nc8BMN1veZLVbRqaAkZRoG0
	ffIWqG37fktcmqvQkofHmAp3KebYUdNIGxUZVbJG/mSnYbufDQvf7wyZQjXzLM+y3GWA/XNY32n
	oCY7qrQXOHd5sIGoRM87YysAPB4d7A03FJ+vWZg+VnUq/2VXJRKmVul2O6UqJJ0mCwFxoZkqNyV
	2Y9eAMbF/Glv6vCURV/m9udcefhDlTpQfsRn5ZbXpmNqWNCOaDDs4aXLIC/6k2xWHWgREg
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id af79cd13be357-9562ac99be5mr3828311885a.36.1798492162316;
        Mon, 28 Dec 2026 13:09:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 223/423] newrole: fail when the class of the terminal cannot be looked up
Date: Mon, 28 Dec 2026 16:02:54 -0500
Message-ID: <20261228210648.3758819-223-stephen.smalley.work@gmail.com>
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

newrole asks for the label that the terminal gets with the new
context, with the class that string_to_security_class() returns for
chr_file.  That is 0 when the lookup fails, for instance because no
more files can be opened.  No type_change rule is for a class 0, so
the answer is a label with the type that the terminal has now, and the
shell of the new role is started on a terminal with the type of the old
one, in enforcing mode as well, with no message.

Treat a class of 0 as the other failures to get the new label: an
error in enforcing mode, a warning and no relabel otherwise.

Reference: ANT-2026-TX5GX1PP
Fixes: 76913d8adb61 ("Deprecate use of flask.h and av_permissions.h.")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/newrole/Makefile              |   6 +-
 policycoreutils/newrole/newrole.c             |  13 +-
 .../newrole/tests/test_tty_class.c            | 153 ++++++++++++++++++
 4 files changed, 169 insertions(+), 4 deletions(-)
 create mode 100644 policycoreutils/newrole/tests/test_tty_class.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index db1c6569d6ea..39a480259000 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -1,5 +1,6 @@
 load_policy/load_policy
 newrole/newrole
+newrole/tests/test_tty_class
 newrole/tests/test_tty_label
 newrole/tests/test_controlling_tty
 run_init/open_init_pty
diff --git a/policycoreutils/newrole/Makefile b/policycoreutils/newrole/Makefile
index 54574acb4899..c807fe03fb9e 100644
--- a/policycoreutils/newrole/Makefile
+++ b/policycoreutils/newrole/Makefile
@@ -87,16 +87,20 @@ endif
 tests/test_tty_label: tests/test_tty_label.c newrole.c $(EXTRA_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
 
+tests/test_tty_class: tests/test_tty_class.c newrole.c $(EXTRA_OBJS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
+
 tests/test_controlling_tty: tests/test_controlling_tty.c newrole.c $(EXTRA_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(EXTRA_OBJS) $(LDLIBS)
 
 TESTS = tests/test_tty_label tests/test_controlling_tty
+TESTS += tests/test_tty_class
 
 test: $(TESTS)
 	for t in $(TESTS) ; do ./$$t || exit 1 ; done
 
 clean:
-	rm -f newrole *.o tests/test_tty_label tests/test_controlling_tty
+	rm -f newrole *.o tests/test_tty_label tests/test_tty_class tests/test_controlling_tty
 
 relabel: install
 	/sbin/restorecon $(DESTDIR)$(BINDIR)/newrole
diff --git a/policycoreutils/newrole/newrole.c b/policycoreutils/newrole/newrole.c
index a8168c83643f..7afc8c516d8a 100644
--- a/policycoreutils/newrole/newrole.c
+++ b/policycoreutils/newrole/newrole.c
@@ -764,6 +764,7 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 	char *tty_con = NULL;
 	char *new_tty_con = NULL;
 	char *raw_context = NULL;
+	security_class_t tty_class;
 
 	if (!ttyn)
 		return 0;
@@ -798,10 +799,16 @@ static int relabel_tty(const char *ttyn, const char *new_context,
 			goto close_fd;
 	}
 
+	/*
+	 * 0 is not a class: the lookup failed. No type_change rule is for
+	 * it, and the answer would be a label with the type that the
+	 * terminal has now.
+	 */
+	tty_class = string_to_security_class("chr_file");
 	if (tty_con &&
-	    (selinux_trans_to_raw_context(new_context, &raw_context) < 0 ||
-	     security_compute_relabel_raw(raw_context, tty_con,
-					  string_to_security_class("chr_file"),
+	    (!tty_class ||
+	     selinux_trans_to_raw_context(new_context, &raw_context) < 0 ||
+	     security_compute_relabel_raw(raw_context, tty_con, tty_class,
 					  &new_tty_con) < 0)) {
 		fprintf(stderr,
 			_("%s!  Could not get new context for %s, "
diff --git a/policycoreutils/newrole/tests/test_tty_class.c b/policycoreutils/newrole/tests/test_tty_class.c
new file mode 100644
index 000000000000..8994c6c77fd1
--- /dev/null
+++ b/policycoreutils/newrole/tests/test_tty_class.c
@@ -0,0 +1,153 @@
+/*
+ * Check that newrole does not ask for the new label of the terminal when it
+ * could not look up the class of the terminal.
+ *
+ * string_to_security_class() returns 0 when the lookup fails, for instance
+ * because no more files can be opened. No type_change rule is for a class 0,
+ * and the answer to the question is a label with the type that the terminal
+ * already has: newrole went on with the old type on the terminal, in
+ * enforcing mode as well, and without a word.
+ *
+ * newrole.c is compiled into the test, with the calls to libselinux
+ * replaced, so that neither SELinux nor a privilege is needed.
+ */
+#define _GNU_SOURCE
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
+#define selinux_trans_to_raw_context test_trans_to_raw_context
+#define security_compute_relabel_raw test_compute_relabel_raw
+#define string_to_security_class test_string_to_security_class
+#include "../newrole.c"
+#undef main
+
+#define CONTEXT "staff_u:sysadm_r:sysadm_t:s0"
+#define OLD "staff_u:object_r:user_devpts_t:s0"
+#define NEW "staff_u:object_r:sysadm_devpts_t:s0"
+#define CHR_FILE 7
+
+static security_class_t class;
+static int asked, set;
+static char label[128];
+
+security_class_t test_string_to_security_class(const char *name)
+{
+	if (strcmp(name, "chr_file"))
+		exit(2);
+	if (!class)
+		errno = EMFILE;
+	return class;
+}
+
+int test_fgetfilecon_raw(int fd __attribute__((unused)), char **con)
+{
+	*con = strdup(label);
+	return *con ? (int)strlen(label) : -1;
+}
+
+int test_fsetfilecon_raw(int fd __attribute__((unused)), const char *con)
+{
+	set++;
+	snprintf(label, sizeof(label), "%s", con);
+	return 0;
+}
+
+int test_trans_to_raw_context(const char *trans, char **rawp)
+{
+	*rawp = strdup(trans);
+	return *rawp ? 0 : -1;
+}
+
+/* As the kernel does: the type only changes for the class of the terminal. */
+int test_compute_relabel_raw(const char *scon __attribute__((unused)),
+			     const char *tcon, security_class_t tclass,
+			     char **newcon)
+{
+	asked++;
+	*newcon = strdup(tclass == CHR_FILE ? NEW : tcon);
+	return *newcon ? 0 : -1;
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
+/* Run relabel_tty() for a terminal that has the old label. */
+static int relabel(security_class_t tclass, int enforcing, char **old,
+		   char **new)
+{
+	class = tclass;
+	asked = set = 0;
+	*old = *new = NULL;
+	snprintf(label, sizeof(label), "%s", OLD);
+	return relabel_tty("the terminal", CONTEXT, old, new, enforcing);
+}
+
+int main(void)
+{
+	char *old, *new;
+	int fd, master;
+
+	/* relabel_tty() wants the terminal on standard input */
+	master = posix_openpt(O_RDWR | O_NOCTTY);
+	if (master < 0 || grantpt(master) < 0 || unlockpt(master) < 0) {
+		perror("posix_openpt");
+		return 1;
+	}
+	fd = open(ptsname(master), O_RDWR | O_NOCTTY);
+	if (fd < 0 || dup2(fd, STDIN_FILENO) < 0) {
+		perror(ptsname(master));
+		return 1;
+	}
+	close(fd);
+	/* the messages of newrole are not looked at */
+	if (!freopen("/dev/null", "w", stderr))
+		return 1;
+
+	for (int enforcing = 0; enforcing < 2; enforcing++) {
+		fd = relabel(CHR_FILE, enforcing, &old, &new);
+		check(enforcing ? "the terminal is relabeled, enforcing" :
+				  "the terminal is relabeled, permissive",
+		      fd >= 0 && asked == 1 && set == 1 &&
+			      !strcmp(label, NEW) && old && !strcmp(old, OLD) &&
+			      new && !strcmp(new, NEW));
+		if (fd >= 0)
+			close(fd);
+		freecon(old);
+		freecon(new);
+	}
+
+	fd = relabel(0, 1, &old, &new);
+	check("without the class, newrole fails in enforcing mode",
+	      fd < 0 && !asked && !set && !strcmp(label, OLD));
+	if (fd >= 0) {
+		close(fd);
+		freecon(old);
+		freecon(new);
+	}
+
+	fd = relabel(0, 0, &old, &new);
+	check("without the class, the terminal is left alone in permissive mode",
+	      fd >= 0 && !asked && !set && !strcmp(label, OLD) && old &&
+		      !strcmp(old, OLD) && !new);
+	if (fd >= 0)
+		close(fd);
+	freecon(old);
+	freecon(new);
+
+	close(master);
+	return failures ? 1 : 0;
+}
-- 
2.56.1

