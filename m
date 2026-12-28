Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492114;
	b=T7pFth+XS76D7YIFXHNlFbv9DRTISju8P3qO+lpcvBOht+JAdBKarNNWTbW/aWZ0m2K+
	 CP8lkNNx10xOea+TEaAdn4wo5m0eJ8pUf8uomWGF87EAL52vbfavQMsO+QqpDUalrto78
	 ZFdAITItZK3NxCpRTikK7/0BB7nOtJ5KOiS99lCYlPH2WB7xEOFHDd6dWsc/fVTdfCwpD
	 TbXzsBqg9PEW3maqoeN9z3IFw93MTDKu4gASaYBR1oeABb5yyYrpbpL4tY19uHxxAzKOu
	 yjuYRdTmV3AodxRpOJhqWOvYqj1RRHhVXV4hvUuwRrvXNrTZdYSva7ACNnBV8OsPoHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1uC9bgoULvkwVqokskF3ZyAlvFodw+gObDhJZLqjFmA=;
	b=kuDxny+7fOhnpmW3aDJjl9/XYXFV/xoSPugI4f6mKeRZpM8n/z74o4jgLtXbABKGnvVb
	 3yvYIRJIQrCJ+j2y9tpeKBDCRuqJY+PIqgybtYQrPtB0NqhmxcoL+LKkQNUOkYUsP0gYe
	 ROIDys/R+aenAN8n8DRYRoaXxvi0U4sOWMf09uJUW+iji6NvJZZbSDtqlJ8B2L/agrSOA
	 YK5j3P7U/CPqtW+JopsqUl5FM6NYq7kG6OQsjQxEpB1tirT3Ckh32S7VWQdAz9bb9kogh
	 0I/j9BfklXprRKK5ZTqsVe02Z6uCTDJCW/oOiC/ocDHhAY87dP/6JnYNgO6kZF/Nomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2VXaWPE;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69210606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69210606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2VXaWPE
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-952e8420bdbso584617885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492113; x=1799096913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uC9bgoULvkwVqokskF3ZyAlvFodw+gObDhJZLqjFmA=;
        b=V2VXaWPETILuwlWYfin5lUEQj38JVO+evUOACSMZshrj5tYecO8FeqcpQKoyAcICXg
         dXp31mxgET7I7vENpbuNIy+NI1P8DaNKFh4T3Vfh+8cr9/czU7btwtkVeIrUD0qY9bmZ
         k7BLLw06aQTHNqFGvhDgYot48+TbZPnzXal2/59dvU9mXCDcrTgSCvzeS78ECghowMh/
         6V1WsjLfboDEKJdxKQbbaf+0+QZKH/pk4EfHaFNnRaxXfSqcfYbprhtC4RcEmKAO92T1
         rB+n9TjtQznOsK/A5a0iJBmSI2N9PTbM2VsByp6k5crFfU1CETQSr/0FPS9EWooCJlmS
         q0+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492113; x=1799096913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uC9bgoULvkwVqokskF3ZyAlvFodw+gObDhJZLqjFmA=;
        b=y1Mt+gXrJApCAaguHoMgt9YkCfEDYTRlyhxn+LhEStN3drce7YDyvq8iydU+kMSvY1
         vAaYAqWgGtM4NN364cJKIiwFd0uSay45xPXOFX8cVyV5HJVZHVkkicJezWYm+I1tnav7
         kOL96l0XTt5STvKmU1PZl9P35/tSN8DUTbhhBk8nIFH3LEokqDpaMbjrMEu6PGZ5Q8PU
         G38tcBGW2+anmF1Ib3aoUVIPKX1REMrlTSlsUO0qUMI5/nXypo8frD9GU7GNJ4HvWzqk
         YNaK4TuGExixtxhcjOKKTPaM5uE2gKmDr6wwGHTiyCvWzchzHNNlTEJHiA8rrRa6nzUt
         lu3w==
X-Gm-Message-State: AB4q+uGXR+D+J+JeUeHnTpkmQXGfZ0ZVfcQxIi3vWMs66AIefaD16NNG
	SV8a34VnDY/qYPcFotRWGLD1iUPVM5rkChwFGbuB20nCceKkkjOJMnfmSxAus9aL
X-Gm-Gg: AZFdTZdA4NrqRQIFh7gIUsQeNPC1hSyFc4ms2KQMyXZkuNJ7heUYkICPYaJBuFyaZY1
	VX7t405OI4OQyZQXJER0gOKSbq2OeLDbR7GsHvNi08xntEXNeaEtZnGsYj1vvGuVi3wNw1+89Oo
	wl517UjLG6b/k5uHGBmWWT0Hv2NbwUqHe+PVyflOKA/daelOuU61uKTBCn8SzVaA2TBNRl+cNpe
	hUZJIRConTb+8LnNA9MLmhE00HjfSAynk54GEM7Y7lF77Nhuu6GDFBM+eOIEirp9SJSZmxb5na5
	cgwJBHZNlLSnne1BtIbhSRlGKkLoSbCztpQYtasJueCD+LILgKvGcGoA92YY4Lgt+DIZFlKqklH
	7tS5RhqIkqgchKd3ar2Ge3iBbvwT89T0OJw4POc7qrM/KliFbyJJQPdDLZniNIVXDJhCu+kGQ7m
	6KSzXSPTOs3CaAE3L11FaV8Iu0j0hLCk77YLyIe9hiGu1oFIRSw8BRySYQfglFNt3Wsh6Eio/Ca
	nRGrunIbtdcFBi5MAJAdR9nv0rx2xtdIsBIfn3py/9rgK+amQQ15ubXbVj6W1QR2rLYkRpSaKTw
	glJQWnas61RTxU0JRRHe2R2mZluP7DK+5kR59X6ntHnFBObQTaM2Bc8NH6dEEg7s5IcKLK/J4Rf
	Xwa/zg2MAQV+jrsI1PkWvbY9EhfnAfBjd+SmF2pXeLXBVdoLbMJLU0iSLlpV0ODoywu0g5sGUWc
	Qe1v/oaqZNDJwodqXqzBhsncouR9VEWn9Sg+jtlrDSLjOTt+v0qaKaZTsTCxkIiRytzkdf
X-Received: by 2002:a05:620a:408d:b0:949:7759:7fb2 with SMTP id af79cd13be357-9562c9bb1a7mr4112252685a.47.1798492113301;
        Mon, 28 Dec 2026 13:08:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 139/423] setfiles: do not let a wildcard match . and ..
Date: Mon, 28 Dec 2026 16:01:30 -0500
Message-ID: <20261228210648.3758819-139-stephen.smalley.work@gmail.com>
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

setfiles and restorecon expand each pathname with glob(3) and
GLOB_PERIOD, so that a wildcard matches the hidden files as well.  It
then also matches "." and "..", and those matches are only left out
when they follow a slash.  A name such as "*" or ".*", which the shell
hands on as it is when nothing matches it, is expanded to the
directory and its parent, and the tree around the current directory
is relabeled:

    # cd /srv/demo/alice; ls -A
    .bashrc
    # setfiles -n -v file_contexts '*'
    Would relabel /srv/demo/alice from ...
    Would relabel /srv/demo/alice/.bashrc from ...
    Would relabel /srv/demo from ...
    Would relabel /srv/demo/bob from ...
    Would relabel /srv/demo/bob/ledger from ...

The same test leaves out a name that is written with "/." or "/.." at
its end, such as "dir/.": nothing is relabeled, nothing is said and
the exit status is 0.

Have glob(3) read the directories through functions that leave out "."
and "..", so that no wildcard matches them, and take every pathname
that it returns.  A "." or ".." that is written in the name does not
come from reading a directory and is kept.  Where the C library has no
GLOB_ALTDIRFUNC, leave out a pathname that ends in "." or ".." unless
it is the name as it was given.  A name of which nothing is left is
taken as it is, as one that matches nothing.

Reference: ANT-2026-SE9FYSB5
Fixes: 17c577ace7fc ("policycoreutils: setfiles: use glob to handle ~ and . in filenames")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/setfiles/Makefile             |   8 +-
 policycoreutils/setfiles/restore.c            | 107 ++++++++++++-
 .../setfiles/tests/test_glob_dots.c           | 149 ++++++++++++++++++
 4 files changed, 255 insertions(+), 10 deletions(-)
 create mode 100644 policycoreutils/setfiles/tests/test_glob_dots.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 93a67ffd303d..035b39c6e16d 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -11,6 +11,7 @@ sestatus/tests/test-sestatus-errors
 setfiles/restorecon
 setfiles/restorecon_xattr
 setfiles/setfiles
+setfiles/tests/test-glob-dots
 setfiles/tests/test-restorecon-count
 setfiles/tests/test-setfiles-audit
 setsebool/setsebool
diff --git a/policycoreutils/setfiles/Makefile b/policycoreutils/setfiles/Makefile
index a88876a90baf..82d0d9ba41f4 100644
--- a/policycoreutils/setfiles/Makefile
+++ b/policycoreutils/setfiles/Makefile
@@ -32,6 +32,9 @@ COMMA := ,
 tests/test-restorecon-count: tests/test_restorecon_count.c setfiles.c restore.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TEST_WRAPS)) $(LDLIBS)
 
+tests/test-glob-dots: tests/test_glob_dots.c restore.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=selinux_restorecon_parallel $(LDLIBS)
+
 AUDIT_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
 	selinux_restorecon_set_sehandle selinux_restorecon_parallel \
 	selinux_restorecon_get_skipped_errors \
@@ -40,8 +43,9 @@ AUDIT_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
 tests/test-setfiles-audit: tests/test_setfiles_audit.c setfiles.c restore.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(AUDIT_TEST_WRAPS)) $(LDLIBS)
 
-test: tests/test-restorecon-count
+test: tests/test-restorecon-count tests/test-glob-dots
 	./tests/test-restorecon-count
+	./tests/test-glob-dots
 
 # The audit record is only sent in a build with libaudit.
 ifeq ($(AUDITH), y)
@@ -68,7 +72,7 @@ install: all
 	done
 
 clean:
-	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count tests/test-setfiles-audit
+	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count tests/test-glob-dots tests/test-setfiles-audit
 
 relabel: install
 	$(DESTDIR)$(SBINDIR)/restorecon $(DESTDIR)$(SBINDIR)/setfiles $(DESTDIR)$(SBINDIR)/restorecon_xattr
diff --git a/policycoreutils/setfiles/restore.c b/policycoreutils/setfiles/restore.c
index af92d9ed538d..b69b7ed7c425 100644
--- a/policycoreutils/setfiles/restore.c
+++ b/policycoreutils/setfiles/restore.c
@@ -4,7 +4,10 @@
  */
 
 #include "restore.h"
+#include <dirent.h>
 #include <glob.h>
+#include <stdbool.h>
+#include <sys/stat.h>
 
 #ifndef GLOB_BRACE
 #define GLOB_BRACE 0
@@ -93,34 +96,122 @@ int process_path(const char *path, struct restore_opts *opts, size_t nthreads,
 	return 0;
 }
 
+/*
+ * With GLOB_PERIOD a wildcard matches the names "." and ".." as well, and
+ * the match of ".." is the parent directory: "*" would relabel the tree
+ * around the current directory. Only a "." or ".." that is written in the
+ * name is meant.
+ */
+#ifdef GLOB_ALTDIRFUNC
+/*
+ * Have glob(3) read the directories through these functions, which leave
+ * the two names out. It does not read a directory for a part of the name
+ * that has no wildcard, so that one is found as before.
+ */
+static void *glob_opendir(const char *name)
+{
+	return opendir(name);
+}
+
+static struct dirent *glob_readdir(void *dir)
+{
+	struct dirent *entry;
+
+	do {
+		entry = readdir(dir);
+	} while (entry && (strcmp(entry->d_name, ".") == 0 ||
+			   strcmp(entry->d_name, "..") == 0));
+
+	return entry;
+}
+
+static void glob_closedir(void *dir)
+{
+	closedir(dir);
+}
+
+static int glob_lstat(const char *restrict path, struct stat *restrict sb)
+{
+	return lstat(path, sb);
+}
+
+static int glob_stat(const char *restrict path, struct stat *restrict sb)
+{
+	return stat(path, sb);
+}
+
+static int glob_flags(glob_t *globbuf)
+{
+	globbuf->gl_opendir = glob_opendir;
+	globbuf->gl_readdir = glob_readdir;
+	globbuf->gl_closedir = glob_closedir;
+	globbuf->gl_lstat = glob_lstat;
+	globbuf->gl_stat = glob_stat;
+
+	return GLOB_ALTDIRFUNC;
+}
+
+static bool glob_matched_dot(const char *name __attribute__((unused)),
+			     const char *path __attribute__((unused)))
+{
+	return false;
+}
+#else
+static int glob_flags(glob_t *globbuf __attribute__((unused)))
+{
+	return 0;
+}
+
+/*
+ * Without a way to keep the two names from glob(3), go by the spelling:
+ * a path that ends in one of them and is not the name as it was given.
+ */
+static bool glob_matched_dot(const char *name, const char *path)
+{
+	const char *last = strrchr(path, '/');
+
+	last = last ? last + 1 : path;
+
+	return (strcmp(last, ".") == 0 || strcmp(last, "..") == 0) &&
+	       strcmp(name, path) != 0;
+}
+#endif
+
 int process_glob(char *name, struct restore_opts *opts, size_t nthreads,
 		 long unsigned *skipped_errors, long unsigned *relabeled_files)
 {
 	glob_t globbuf;
-	size_t i, len;
-	int rc, errors;
+	size_t i, taken = 0;
+	int rc, errors, flags;
 
 	memset(&globbuf, 0, sizeof(globbuf));
+	flags = glob_flags(&globbuf);
 
 	errors = glob(name,
-		      GLOB_TILDE | GLOB_PERIOD | GLOB_NOCHECK | GLOB_BRACE,
+		      GLOB_TILDE | GLOB_PERIOD | GLOB_NOCHECK | GLOB_BRACE |
+			      flags,
 		      NULL, &globbuf);
 	if (errors)
 		return errors;
 
 	for (i = 0; i < globbuf.gl_pathc; i++) {
-		len = strlen(globbuf.gl_pathv[i]);
-		if (len > 2 && strcmp(&globbuf.gl_pathv[i][len - 2], "/.") == 0)
-			continue;
-		if (len > 3 &&
-		    strcmp(&globbuf.gl_pathv[i][len - 3], "/..") == 0)
+		if (glob_matched_dot(name, globbuf.gl_pathv[i]))
 			continue;
+		taken++;
 		rc = process_path(globbuf.gl_pathv[i], opts, nthreads,
 				  skipped_errors, relabeled_files);
 		if (rc < 0)
 			errors = rc;
 	}
 
+	/* Nothing else matched: take the name as it is, as GLOB_NOCHECK does. */
+	if (!taken) {
+		rc = process_path(name, opts, nthreads, skipped_errors,
+				  relabeled_files);
+		if (rc < 0)
+			errors = rc;
+	}
+
 	globfree(&globbuf);
 
 	return errors;
diff --git a/policycoreutils/setfiles/tests/test_glob_dots.c b/policycoreutils/setfiles/tests/test_glob_dots.c
new file mode 100644
index 000000000000..e9876e12a1d9
--- /dev/null
+++ b/policycoreutils/setfiles/tests/test_glob_dots.c
@@ -0,0 +1,149 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * Check which pathnames process_glob() hands on for a name with wildcards:
+ * "." and ".." only where they are written in the name, never as the match
+ * of a wildcard, which would be the directory itself or its parent.
+ * selinux_restorecon_parallel(3) is replaced by a stand-in that notes the
+ * pathnames, so nothing is relabeled.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <fcntl.h>
+#include <glob.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/restorecon.h>
+
+#include "../restore.h"
+
+int __wrap_selinux_restorecon_parallel(const char *pathname,
+				       unsigned int restorecon_flags,
+				       size_t nthreads);
+
+/* the pathnames of the calls, each followed by a space */
+static char seen[512];
+
+int __wrap_selinux_restorecon_parallel(const char *pathname,
+				       unsigned int restorecon_flags,
+				       size_t nthreads)
+{
+	size_t len = strlen(seen);
+
+	(void)restorecon_flags;
+	(void)nthreads;
+	assert(len + strlen(pathname) + 2 <= sizeof(seen));
+	sprintf(seen + len, "%s ", pathname);
+	return 0;
+}
+
+static unsigned int check(const char *name, const char *expected)
+{
+	struct restore_opts opts;
+	long unsigned skipped = 0, relabeled = 0;
+	char *operand = strdup(name);
+
+	assert(operand);
+	memset(&opts, 0, sizeof(opts));
+	seen[0] = '\0';
+	assert(process_glob(operand, &opts, 1, &skipped, &relabeled) == 0);
+	if (strcmp(seen, expected) != 0) {
+		fprintf(stderr, "%s: got \"%s\", expected \"%s\"\n", name, seen,
+			expected);
+		abort();
+	}
+	free(operand);
+	return 1;
+}
+
+static void make_file(const char *path)
+{
+	int fd = open(path, O_WRONLY | O_CREAT | O_EXCL, 0600);
+
+	assert(fd >= 0 && close(fd) == 0);
+}
+
+int main(void)
+{
+	char tmp[] = "/tmp/setfiles-glob-XXXXXX";
+	unsigned int cases = 0;
+
+	/*
+	 * alice/.bashrc  alice/docs/.draft  alice/docs/plan  alice/notes
+	 * bob/ledger  dots/.hidden  empty/
+	 */
+	assert(mkdtemp(tmp));
+	assert(chdir(tmp) == 0);
+	assert(mkdir("alice", 0700) == 0 && mkdir("alice/docs", 0700) == 0);
+	assert(mkdir("bob", 0700) == 0 && mkdir("dots", 0700) == 0);
+	assert(mkdir("empty", 0700) == 0);
+	make_file("alice/.bashrc");
+	make_file("alice/docs/.draft");
+	make_file("alice/docs/plan");
+	make_file("alice/notes");
+	make_file("bob/ledger");
+	make_file("dots/.hidden");
+
+	/* A wildcard matches the hidden files, but not "." and "..". */
+	assert(chdir("alice") == 0);
+	cases += check("*", ".bashrc docs notes ");
+	cases += check(".*", ".bashrc ");
+	cases += check("./*", "./.bashrc ./docs ./notes ");
+	cases += check("../*", "../alice ../bob ../dots ../empty ");
+	/* nothing has a name of two characters: the name is taken as it is */
+	cases += check("??", "?? ");
+
+	assert(chdir("../dots") == 0);
+	cases += check("*", ".hidden ");
+	assert(chdir("../empty") == 0);
+	cases += check("*", "* ");
+	cases += check(".*", ".* ");
+
+	/* What is written in the name is kept. */
+	assert(chdir("../alice") == 0);
+	cases += check(".", ". ");
+	cases += check("..", ".. ");
+	cases += check("./.", "./. ");
+	cases += check("docs/..", "docs/.. ");
+	cases += check("../bob/.", "../bob/. ");
+	cases += check("../..", "../.. ");
+	cases += check("notes", "notes ");
+	cases += check("missing", "missing ");
+#ifdef GLOB_BRACE
+	cases += check("{../bob,../dots}", "../bob ../dots ");
+#endif
+
+#ifdef GLOB_ALTDIRFUNC
+	/*
+	 * These need glob(3) to read the directories through the functions
+	 * of setfiles. Where it cannot, a "." or ".." at the end of what a
+	 * name expands to is taken for the match of a wildcard.
+	 */
+#ifdef GLOB_BRACE
+	cases += check("{..,notes}", ".. notes ");
+#endif
+	cases += check("*/*", "docs/.draft docs/plan ");
+	cases += check("../*/*",
+		       "../alice/.bashrc ../alice/docs ../alice/notes "
+		       "../bob/ledger ../dots/.hidden ");
+	cases += check("*/.", "docs/. ");
+	cases += check("*/..", "docs/.. ");
+#endif
+
+	assert(chdir(tmp) == 0);
+	assert(unlink("alice/.bashrc") == 0);
+	assert(unlink("alice/docs/.draft") == 0);
+	assert(unlink("alice/docs/plan") == 0);
+	assert(unlink("alice/notes") == 0);
+	assert(unlink("bob/ledger") == 0);
+	assert(unlink("dots/.hidden") == 0);
+	assert(rmdir("alice/docs") == 0 && rmdir("alice") == 0);
+	assert(rmdir("bob") == 0 && rmdir("dots") == 0 && rmdir("empty") == 0);
+	assert(chdir("/") == 0 && rmdir(tmp) == 0);
+
+	printf("setfiles glob: %u names passed\n", cases);
+	return 0;
+}
-- 
2.56.1

