Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492102;
	b=SI683uC411t51DhrJW4VtRkV4tVQ9X0Qs3odzJEyDdGyabvG8XjZZB37hTilyxFwCX2W
	 qUm7jVw5o/SK8bsI+anavnImUTu56lo3h/Fy+zOYF9zYqUoFTuIGtMC85dK188utGLNOW
	 dvRfuXNEnXLXfN/rllebiyeoawiiSHGyH7NLhi5EoUxFnbLqLhh1o3DeHnKlgHW1OXfa6
	 oa/g9SqEGTzoa9yACCCAA5bEOjkYXcZbl6FFsSkBJpYQZ/b9+WvE53fw6uje0FzXAyhxl
	 HG5kJtrq1ToiJviHuQnNZsX8DXA8H/Qo5SwsmroX5GRSM/yQryOG2ZYYfD0z9Aeyhfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V43PPX+agOXaHbTJhzv03R9tua8zD0/qKfHwlupi7YM=;
	b=aKBngKz+U+j1+l3nuSucr6HRCKu6/ZbVVimtMk197M5Njr9rL/+1xjX/ssUpooqJ2Llf
	 sKVEVjpDx/U+nbL80PwEtVRTRMZft40UTnoaKlxdeG7J7uVkeoR4PVSWjR/XrHHxJP03z
	 yuo37LI9q8TXAvVc+ivkGQKxteaib1rcbL5ld/NwKPceFWG9E9zXvM1HvO6Adtvm16ygn
	 YYWJ7A45vCtsiN3HIrskH6GLyMj+LjM7z8+i5ZiQWYoFlGy3m4kphdrAAJ+miTE5BzJIq
	 TWahgSX4TQUwhlrXFPdTedpAMEIAwT/OghQaZ7NSy7BIqK6Mju9bf5LpTb2J4Nri5OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F33BSLvV;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31264606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31264606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F33BSLvV
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952863b7614so887709485a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492101; x=1799096901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V43PPX+agOXaHbTJhzv03R9tua8zD0/qKfHwlupi7YM=;
        b=F33BSLvVG31RbxvAzwSH5NUIz5C/coBh974MscYIyfD8kUJWfRvZ6T29eAhuI3RPl9
         re1gj+TYJEKnI9YQLokafPVcgTRl7xJ+LJGuogNXNNkpvbDW4id0qbb727GxF35OP84w
         PF46F2IoBd09AHI1BCo75DNPG0EdPvW7VnTc8oGlSH1pk3ySb/oJeCor3pmmhgyIkh//
         FdwxBEMZM9hPbyQ39c7KMqZFey535iKhIbShyW0w1xZu0U1aSMy0clrP6R/ZLZ10Px3z
         Bt9PSYMQp7+FZLWLZKb8YhM5sTDs+3wA89WWv4pLyKSaAuJkz8xg/CpTJlFHF0kmEksL
         IOHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492101; x=1799096901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V43PPX+agOXaHbTJhzv03R9tua8zD0/qKfHwlupi7YM=;
        b=Kuko3rB48cLHQgIQ6J0YxqQsiughjLakRutzHWel9eaTeZdUZe4u7wgGHa2gWScrU2
         CEmj9q6fSuLFzKCAEjGlb0k3CF/x4WkHgAfgDkQ2H+fjN5AhSs586VqHXjdibE3A73PI
         8KwpqtGa8bhHTxb4BAmQWDbON97F0bxqfnf4fWcKhmLI9ZR1qZsYPGX54yO8O/74kcRp
         TKWKkDShd6dZ4S0CtyZsiarKwF2tjC6Cf/QBmGQnQp1lUH3pACnMx4oWA0CODFs7brJm
         rBIJDx0DfUl+J7xuBnD05B2nqVI+L8JAjgP++yF9DwSUrPzgFTz8W6gMfmiYPQnXmld0
         vVGQ==
X-Gm-Message-State: AB4q+uHFGN3+XhPIpJvnOdVpL53B4U1Ji6c+VebV9mFMMR6mc/XoHDia
	ARjXEVawQtAeCmOccdyc5Lqky5PTium5ZlI2FYCmGhA3Fa3MWoe6H01I5OsLlqnC
X-Gm-Gg: AZFdTZd/xgHRXEnGpmTIEUMtisl80Mj/fo08zfMMtM5H4DmKkk9C2e36zYBfFnEHNi7
	qauqmzhQd6PimpUmb6Jv06eRge1hoyFfxGcjpynSNxjleLC1PeGCAyjtGr6fLLwf8F1YN7nWopK
	4VjKJbmsXp1EY9KcsPb+NbfyKr4V1gkY519FmLMJXSnFCrm+XL7y2oY84bwK7zaPVJvziVmSt0U
	buAGxsiyrA9SULtVm7oNJuSpP60uE1r9TQIqd/PItW4J7itsUZZTH02lV1nYLuwY35CkIU4x0GF
	MgJVi/rUnaxkSbvTSk31X/fJo8rpaPuvnNpBXbD7hKO8Eob2n1jO7ojyUFtKHFOVkBGD5aG4bxW
	aaWpBdm3NUfRbJggb5S1OSD7gwfVWwpUTsLxpTeQz+r3zgcBLSj8OuCL3x4uvkDPUmRBG+cJgv0
	85Ko7LavREJJKdXIAfLhg2Q3kvTCXawjuh5I9sadM49B79STlzbVz+mHxt9WukIUQXvr0s3VBSu
	y8opYr8yvPxzzcqgfWb5rII1EGr1Gg4VA0nCaus0F47+YkrKS43VBP/n80djWD0Chk1CZuohES+
	iJBbNXM6nUfre29iJe6dHCrt0otU2fvSE2nVwclvGDiKzfIHihe22KB6JqHmyVzpKv1KuPNiHjo
	zf6GR3wM5Omj+vm7i8CxdTgVkEksX3bWsw2pRVaP1b1WRuM1n2oFwgLI3/uYepzoK71S0ABlr0k
	whDzb7NVJeAJbyxAAQ88vkcZz+Vp+neQ55AVT4eHSWZZmAS2fonLC4UbKsUUTf9dy2P0qI
X-Received: by 2002:a05:620a:f04:b0:949:64c2:1630 with SMTP id af79cd13be357-9562c0f88cbmr3941481285a.47.1798492101208;
        Mon, 28 Dec 2026 13:08:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 119/423] setfiles: -C: record a mass relabel that skipped files as failed
Date: Mon, 28 Dec 2026 16:01:10 -0500
Message-ID: <20261228210648.3758819-119-stephen.smalley.work@gmail.com>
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

With -C, setfiles counts the files that it could not label and goes
on, and exits with status 1 when there were any.  The audit record of
a mass relabel still says res=success then:

    # setfiles -C file_contexts /
    setfiles: Path name too long under ..., skipping.
    # echo $?
    1

    type=FS_RELABEL ... op=mass relabel ... res=success

Without -C the same walk is recorded as res=failed.  The result is
taken from the return value of the walk alone, which is 0 for counted
errors.  Take the count into account as the exit status does.

Fixes: 2b6f7e969cf6 ("setfiles: introduce the -C option for distinguishing file tree walk errors")
Reference: ANT-2026-WZLSL5WB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/setfiles/Makefile             |  18 +-
 policycoreutils/setfiles/setfiles.c           |   2 +-
 .../setfiles/tests/test_setfiles_audit.c      | 180 ++++++++++++++++++
 4 files changed, 199 insertions(+), 2 deletions(-)
 create mode 100644 policycoreutils/setfiles/tests/test_setfiles_audit.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 978f8806a1e4..93a67ffd303d 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -12,6 +12,7 @@ setfiles/restorecon
 setfiles/restorecon_xattr
 setfiles/setfiles
 setfiles/tests/test-restorecon-count
+setfiles/tests/test-setfiles-audit
 setsebool/setsebool
 unsetfiles/unsetfiles
 hll/pp/pp
diff --git a/policycoreutils/setfiles/Makefile b/policycoreutils/setfiles/Makefile
index af1efb11f2cf..a88876a90baf 100644
--- a/policycoreutils/setfiles/Makefile
+++ b/policycoreutils/setfiles/Makefile
@@ -32,9 +32,25 @@ COMMA := ,
 tests/test-restorecon-count: tests/test_restorecon_count.c setfiles.c restore.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TEST_WRAPS)) $(LDLIBS)
 
+AUDIT_TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
+	selinux_restorecon_set_sehandle selinux_restorecon_parallel \
+	selinux_restorecon_get_skipped_errors \
+	audit_open audit_close audit_log_user_message
+
+tests/test-setfiles-audit: tests/test_setfiles_audit.c setfiles.c restore.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(AUDIT_TEST_WRAPS)) $(LDLIBS)
+
 test: tests/test-restorecon-count
 	./tests/test-restorecon-count
 
+# The audit record is only sent in a build with libaudit.
+ifeq ($(AUDITH), y)
+test: test-setfiles-audit
+.PHONY: test-setfiles-audit
+test-setfiles-audit: tests/test-setfiles-audit
+	./tests/test-setfiles-audit
+endif
+
 install: all
 	[ -d $(DESTDIR)$(MANDIR)/man8 ] || mkdir -p $(DESTDIR)$(MANDIR)/man8
 	-mkdir -p $(DESTDIR)$(SBINDIR)
@@ -52,7 +68,7 @@ install: all
 	done
 
 clean:
-	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count
+	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count tests/test-setfiles-audit
 
 relabel: install
 	$(DESTDIR)$(SBINDIR)/restorecon $(DESTDIR)$(SBINDIR)/setfiles $(DESTDIR)$(SBINDIR)/restorecon_xattr
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 93dbe4aec276..d14a681647ab 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -733,7 +733,7 @@ int main(int argc, char **argv)
 	}
 
 	if (r_opts.mass_relabel && !r_opts.nochange)
-		audit_mass_relabel(errors);
+		audit_mass_relabel(errors || skipped_errors);
 
 	if (warn_no_match)
 		selabel_stats(r_opts.hnd);
diff --git a/policycoreutils/setfiles/tests/test_setfiles_audit.c b/policycoreutils/setfiles/tests/test_setfiles_audit.c
new file mode 100644
index 000000000000..518e6df4edcf
--- /dev/null
+++ b/policycoreutils/setfiles/tests/test_setfiles_audit.c
@@ -0,0 +1,180 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * Run setfiles' main() on "/" against stand-ins for selinux_restorecon(3)
+ * and libaudit, and check the result of the audit record for the mass
+ * relabel.  With -C a file that cannot be labeled is counted and the walk
+ * goes on, and the record must still say that the relabel failed.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <libaudit.h>
+#include <selinux/selinux.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+#define MAX_ARGS 6
+
+int __real_main(int argc, char **argv);
+int __wrap_main(void);
+int __wrap_is_selinux_enabled(void);
+struct selabel_handle *__wrap_selabel_open(unsigned int backend,
+					   const struct selinux_opt *opts,
+					   unsigned nopts);
+void __wrap_selabel_close(struct selabel_handle *handle);
+void __wrap_selinux_restorecon_set_sehandle(struct selabel_handle *handle);
+int __wrap_selinux_restorecon_parallel(const char *pathname,
+				       unsigned int restorecon_flags,
+				       size_t nthreads);
+long unsigned __wrap_selinux_restorecon_get_skipped_errors(void);
+int __wrap_audit_open(void);
+void __wrap_audit_close(int fd);
+int __wrap_audit_log_user_message(int audit_fd, int type, const char *message,
+				  const char *hostname, const char *addr,
+				  const char *tty, int result);
+
+struct test_case {
+	const char *argv[MAX_ARGS];
+	/* what the walk returns, and the files that it could not label */
+	int walk_rc;
+	long unsigned skipped;
+	/* "S" for a record of success, "F" for one of failure, "" for none */
+	const char *records;
+	int status;
+};
+
+static const struct test_case *current;
+static int record_fd = -1;
+
+int __wrap_is_selinux_enabled(void)
+{
+	return 1;
+}
+
+struct selabel_handle *__wrap_selabel_open(unsigned int backend,
+					   const struct selinux_opt *opts,
+					   unsigned nopts)
+{
+	static long handle;
+
+	(void)backend;
+	(void)opts;
+	(void)nopts;
+	return (void *)&handle;
+}
+
+void __wrap_selabel_close(struct selabel_handle *handle)
+{
+	(void)handle;
+}
+
+void __wrap_selinux_restorecon_set_sehandle(struct selabel_handle *handle)
+{
+	(void)handle;
+}
+
+int __wrap_selinux_restorecon_parallel(const char *pathname,
+				       unsigned int restorecon_flags,
+				       size_t nthreads)
+{
+	(void)nthreads;
+	assert(strcmp(pathname, "/") == 0);
+	assert(restorecon_flags & SELINUX_RESTORECON_MASS_RELABEL);
+	/* files are only skipped and counted when the caller asks for it */
+	if (current->skipped)
+		assert(restorecon_flags & SELINUX_RESTORECON_COUNT_ERRORS);
+	return current->walk_rc;
+}
+
+long unsigned __wrap_selinux_restorecon_get_skipped_errors(void)
+{
+	return current->skipped;
+}
+
+int __wrap_audit_open(void)
+{
+	return record_fd;
+}
+
+void __wrap_audit_close(int fd)
+{
+	assert(fd == record_fd);
+}
+
+int __wrap_audit_log_user_message(int audit_fd, int type, const char *message,
+				  const char *hostname, const char *addr,
+				  const char *tty, int result)
+{
+	(void)hostname;
+	(void)addr;
+	(void)tty;
+	assert(audit_fd == record_fd);
+	assert(type == 2309); /* AUDIT_FS_RELABEL */
+	assert(strcmp(message, "op=mass relabel") == 0);
+	assert(write(record_fd, result ? "S" : "F", 1) == 1);
+	return 1;
+}
+
+/* The spec file is not read by the stand-ins, but has to be a file. */
+#define SPEC "/proc/self/exe"
+
+static const struct test_case tests[] = {
+	{ { "setfiles", SPEC, "/" }, 0, 0, "S", 0 },
+	{ { "setfiles", SPEC, "/" }, -1, 0, "F", 255 },
+	{ { "setfiles", "-C", SPEC, "/" }, 0, 0, "S", 0 },
+	{ { "setfiles", "-C", SPEC, "/" }, 0, 2, "F", 1 },
+	{ { "setfiles", "-C", SPEC, "/" }, -1, 2, "F", 255 },
+	/* nothing is relabeled with -n, and nothing is recorded */
+	{ { "setfiles", "-n", SPEC, "/" }, 0, 0, "", 0 },
+};
+
+static void run_case(const struct test_case *test)
+{
+	char records[8] = "";
+	size_t len = 0;
+	ssize_t rc;
+	int out[2], status;
+	pid_t pid;
+
+	assert(pipe(out) == 0);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		char *argv[MAX_ARGS + 1] = { NULL };
+		int argc;
+
+		alarm(15);
+		for (argc = 0; argc < MAX_ARGS && test->argv[argc]; argc++)
+			assert((argv[argc] = strdup(test->argv[argc])));
+		assert(close(out[0]) == 0);
+		current = test;
+		record_fd = out[1];
+		exit(__real_main(argc, argv));
+	}
+	assert(close(out[1]) == 0);
+	while ((rc = read(out[0], records + len, sizeof(records) - 1 - len)) >
+	       0)
+		len += rc;
+	assert(rc == 0 && close(out[0]) == 0);
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(strcmp(records, test->records) == 0);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == test->status);
+}
+
+int __wrap_main(void)
+{
+	unsigned int cases = 0;
+
+	for (size_t i = 0; i < sizeof(tests) / sizeof(tests[0]); i++) {
+		run_case(&tests[i]);
+		cases++;
+	}
+	printf("setfiles mass relabel audit records: %u cases passed.\n",
+	       cases);
+	return 0;
+}
-- 
2.56.1

