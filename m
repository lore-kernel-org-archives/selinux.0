Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492076;
	b=i/fdIZIwjPLBiJhQChgj/68xjevOFnskYVgPoxZdmY48HWlKN1e/8wcyPsT/KdLDsjlz
	 usjbkgz6hdcxF4QWbTdKwR5QugT8iOidTJyll9eBgHn325dcFYECvSjo5gfVbjjokqQTF
	 xiU4LRooJmcWbrpdVe1z6+dd6TSVJIF4d4Ryo9yZzr8gUEZaGIWAakgHcs2tvci+srtQz
	 mmnslQS78I9RmeLt0mAO6pp6ZuP4d5hj1Z44NPoEW9KhD+9ZfWSPIJ/wUvh6dR3UmvISF
	 RQv8wZJm5P2Mu0MK9VdBMWCMh6nPqDIQ95vctfHxXgaN1laD3RYvp5RIm9Q0BKxCXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pfpmTSNYmSYEpRWVMBTvPWzAJe6d5Nvoj5MJ5Aa56/M=;
	b=Zan6gmxNIbwWSXEkL0n9O84AGOix3u5apGB34bnbk9hkLrsCx81bVmb1zo6BfP21SR3Z
	 Q/95Cp0ZS3EJOuMKCqn1BKPkLPyk26PjEV9Cshq/u85YZfO0oRFgzVLGe7IQKhcH+wnow
	 2f/1t55AMTkYej5coEdFWGVBdrjpXEv/9SgjVLEDU73GkRFGmqBPdaJaCenBaQD3FbFpD
	 l3QaJWQJeQNG+CCOWFRH0u82pfnhsBzfBJwxZXpQQm5Lnk2sHDdXCpnTXrb+mr9miHlXi
	 T8n9zJiUfsO0xJ++tme2hh7aws+ETgWZNKV+oYi9WHvId8OCXFGiNTCwW/HuCHtoWNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2SAp+YT;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E29606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E29606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2SAp+YT
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-952863b7614so887672885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492074; x=1799096874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pfpmTSNYmSYEpRWVMBTvPWzAJe6d5Nvoj5MJ5Aa56/M=;
        b=b2SAp+YTcznvgNNGAIiTlKxWQB9TFuarJgHuvHIVqzB4dmY9DUmVBItIWzyE5PX0RW
         P+RFluKw7fVtN6kvAuHvZkGDfQR2Wtxn7Qw1otYW6Aeq2tA7h/MyC8nYPbQbcI7Q8G89
         DW2JZppmqsccLpTde3J1M6nM0bTM1OCU9VyvbdV/ws5utGReB083cqLri+s1cfGTCYyO
         7zSrf34WOvm/GHlA4d5wC3Zm7QhmV8A6bcyuN7/c/cJ8cNvEWIEwCOnh7jJ5ft63i28L
         cEy6DmaigKsfyGIXwn6FeIqdCIgCPDFXawNK7+dLMIZ5769ZmPcFGgutIKzwBagB57Jp
         3cEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492074; x=1799096874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pfpmTSNYmSYEpRWVMBTvPWzAJe6d5Nvoj5MJ5Aa56/M=;
        b=Vnsvn8IpRPW4eIYXxgJ0srJ0kTNUvgUFiY/IVFVCiFWx9l88v6vkyDr4RvEJ1vMAbw
         rk6zX8grzFHOdpWxQeG2mPAwoRvBVihUhk3Ik+6hcpXV+G/Vvm8JAIuF040vtAPHh+XZ
         nn8Pr+QytgkpBo41maGRfxyDWQWJ8pVVuep8NA4CXxzmYjyibvGtVjWQG6G1tC0l4iPv
         93B6IHrMAxwosnf0Hg6L7Pbd/rPKdQiqQdwNO6B73CNjksYFlWDX61W10HyuzADa567s
         6wDc1C5WpHAIZosJNr6OOQUIXSnVSVX+R8DbkSEaicDkj0xD3jeeo/BvmPULfGCVKsn5
         215w==
X-Gm-Message-State: AB4q+uG/Z3paTgg2eYz7t65h5Q/EiWNdAbWalz6URjL8XJq43C211VbN
	N4VyFVbsOAaCqvC3qmolZCGvZdENYui8irhQT05qv0Y1E47Of0aRz+rGv/KGEnjm
X-Gm-Gg: AZFdTZdh0rR9O43Ax0iJTGeDY8RH/t2C4DNI8hLjw6/Qp5ZoMI4fefxX76fRrv5sVwD
	7W4joqDazVcgrvjt424ji/EkO4d2LKIz1Wol3V+KSTqnUvYPGaSjA++7wuoTrICA7ANNdmersIn
	LKJHQshgIg0FS7SHIjCaVp/nxHiRL3LbimwxMuSXqKBeOM6570hoQFVWhjgtokUqL1N0CI3BGtD
	iETF2dIjLVkdZfUbBvJZzGZQRpYk1X78pFv0XE6K1hepoMYug6/fmJ7AaF2+g9UYgXErI1eZN4Z
	TfeyKYaKelK6j2NLb4b8ISrNDfxsYmK4uIkcD7/013lRWNMsQKZXSiMRK6nBnXaLhCpj9aY+BTD
	2SThbDCgx/84q6m9fW10Qc8uxdAgnS1+XqNZ6BwJ/0UUFL/r5GLF2A6mAWGcgUbIACrm1E07+B1
	4IwHrDSmncv2/ssfRlf859yawKgXNLpSKG35gAuj2ccnzOapDh7g6EaiVXmHz2cljymr8I9p2Oq
	Out8Afb3OLOh95cCHXxR1x/lJsAMIYMRJ9gTcGDIwPb5D361RQXN5PEQypBurdq4kScKp3CCsCB
	qvNxNhPeQbaT4oAns8JPcUbQrEROcL31VtBwH9YkoPFO7EBRiAi3ngCakMMaD5eNRsWmmbFZU0H
	5x0oQL6NZkGU2OFytiClZMSiNb8cwK6cIdQOjnXl1mJ5mKTQcyLdyJIrMkYiNq8xxPUwVqKStJp
	3jFfCvbfA0k4Ku5l3vJ/l8iWyJmM97ayNQjseNQl9b1b0cR/k75IgBNHkVKwA8bfbq9IOB6DBKx
	qVngacksw6cTFSWkw==
X-Received: by 2002:a05:620a:31a3:b0:954:f292:c4a4 with SMTP id af79cd13be357-9562c6cf904mr3875106985a.72.1798492074500;
        Mon, 28 Dec 2026 13:07:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 076/423] setfiles: restorecon -c: count the files of all pathnames
Date: Mon, 28 Dec 2026 16:00:27 -0500
Message-ID: <20261228210648.3758819-76-stephen.smalley.work@gmail.com>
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

With more than one pathname, a pattern or -f, restorecon -c reports the
files of the last pathname only, and its exit status follows that
count.  With a and b to relabel and c labeled correctly,

    # restorecon -c a b c
    Relabeled 0 files

and the exit status is 1, which stands for no file relabeled.

main() prints selinux_restorecon_get_relabeled_files(), the count of
the last call of selinux_restorecon_parallel(), and there is one call
for each pathname.  The sum of the calls is kept in relabeled_files and
not used.

Print the sum and take the exit status from it.  Add the count of a
call to it also when the call fails, so that the files that a walk
relabeled before an error are reported as they are for one pathname.

Reference: ANT-2026-6N3RE3WK
Fixes: f6e525083877 ("restorecon: Add option to count relabeled files")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/Makefile                      |   1 +
 policycoreutils/setfiles/Makefile             |  13 +-
 policycoreutils/setfiles/restore.c            |   5 +-
 policycoreutils/setfiles/setfiles.c           |   6 +-
 .../setfiles/tests/test_restorecon_count.c    | 148 ++++++++++++++++++
 6 files changed, 167 insertions(+), 7 deletions(-)
 create mode 100644 policycoreutils/setfiles/tests/test_restorecon_count.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 1c11db0af3d5..978f8806a1e4 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -11,6 +11,7 @@ sestatus/tests/test-sestatus-errors
 setfiles/restorecon
 setfiles/restorecon_xattr
 setfiles/setfiles
+setfiles/tests/test-restorecon-count
 setsebool/setsebool
 unsetfiles/unsetfiles
 hll/pp/pp
diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index baec3afccc26..91ae96a92b25 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -17,6 +17,7 @@ test:
 	(cd setfiles && $(MAKE) setfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_exclude.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
+	(cd setfiles && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	(cd sestatus && $(MAKE) test)
 	(cd newrole && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
diff --git a/policycoreutils/setfiles/Makefile b/policycoreutils/setfiles/Makefile
index aa3e80fc11c7..af1efb11f2cf 100644
--- a/policycoreutils/setfiles/Makefile
+++ b/policycoreutils/setfiles/Makefile
@@ -24,6 +24,17 @@ restorecon: setfiles
 
 restorecon_xattr: restorecon_xattr.o restore.o
 
+TEST_WRAPS = main is_selinux_enabled selabel_open selabel_close \
+	selinux_restorecon_set_sehandle selinux_restorecon_parallel \
+	selinux_restorecon_get_relabeled_files
+COMMA := ,
+
+tests/test-restorecon-count: tests/test_restorecon_count.c setfiles.c restore.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(TEST_WRAPS)) $(LDLIBS)
+
+test: tests/test-restorecon-count
+	./tests/test-restorecon-count
+
 install: all
 	[ -d $(DESTDIR)$(MANDIR)/man8 ] || mkdir -p $(DESTDIR)$(MANDIR)/man8
 	-mkdir -p $(DESTDIR)$(SBINDIR)
@@ -41,7 +52,7 @@ install: all
 	done
 
 clean:
-	rm -f setfiles restorecon restorecon_xattr *.o
+	rm -f setfiles restorecon restorecon_xattr *.o tests/test-restorecon-count
 
 relabel: install
 	$(DESTDIR)$(SBINDIR)/restorecon $(DESTDIR)$(SBINDIR)/setfiles $(DESTDIR)$(SBINDIR)/restorecon_xattr
diff --git a/policycoreutils/setfiles/restore.c b/policycoreutils/setfiles/restore.c
index b014883e5a39..af92d9ed538d 100644
--- a/policycoreutils/setfiles/restore.c
+++ b/policycoreutils/setfiles/restore.c
@@ -81,13 +81,14 @@ int process_path(const char *path, struct restore_opts *opts, size_t nthreads,
 
 	rc = selinux_restorecon_parallel(path, opts->restorecon_flags,
 					 nthreads);
+	/* Files relabeled before a failure still count. */
+	if (opts->restorecon_flags & SELINUX_RESTORECON_COUNT_RELABELED)
+		*relabeled_files += selinux_restorecon_get_relabeled_files();
 	if (rc < 0)
 		return rc;
 
 	if (opts->restorecon_flags & SELINUX_RESTORECON_COUNT_ERRORS)
 		*skipped_errors += selinux_restorecon_get_skipped_errors();
-	if (opts->restorecon_flags & SELINUX_RESTORECON_COUNT_RELABELED)
-		*relabeled_files += selinux_restorecon_get_relabeled_files();
 
 	return 0;
 }
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index c505d9372671..93dbe4aec276 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -746,12 +746,10 @@ int main(int argc, char **argv)
 
 	/* Output relabeled file count if requested */
 	if (r_opts.count_relabeled) {
-		long unsigned relabeled_count =
-			selinux_restorecon_get_relabeled_files();
-		printf("Relabeled %lu files\n", relabeled_count);
+		printf("Relabeled %lu files\n", relabeled_files);
 
 		/* Set exit code to 0 if at least one file was relabeled */
-		exit(errors ? -1 : relabeled_count ? 0 : 1);
+		exit(errors ? -1 : relabeled_files ? 0 : 1);
 	}
 
 	exit(errors ? -1 : skipped_errors ? 1 : 0);
diff --git a/policycoreutils/setfiles/tests/test_restorecon_count.c b/policycoreutils/setfiles/tests/test_restorecon_count.c
new file mode 100644
index 000000000000..9b8e890a31d8
--- /dev/null
+++ b/policycoreutils/setfiles/tests/test_restorecon_count.c
@@ -0,0 +1,148 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+/*
+ * Run restorecon's main() against a stand-in for selinux_restorecon(3) and
+ * check what -c reports for several pathnames.  Each pathname is the number
+ * of files the stand-in relabels for it, and a trailing '!' makes that call
+ * fail afterwards.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+#define MAX_ARGS 8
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
+long unsigned __wrap_selinux_restorecon_get_relabeled_files(void);
+
+/* As in libselinux, the count of the most recent call only. */
+static long unsigned relabeled_files;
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
+	char *end;
+
+	(void)nthreads;
+	assert(restorecon_flags & SELINUX_RESTORECON_COUNT_RELABELED);
+	relabeled_files = strtoul(pathname, &end, 10);
+	return *end == '!' ? -1 : 0;
+}
+
+long unsigned __wrap_selinux_restorecon_get_relabeled_files(void)
+{
+	return relabeled_files;
+}
+
+struct test_case {
+	const char *argv[MAX_ARGS];
+	const char *input;
+	long unsigned relabeled;
+	int status;
+};
+
+static const struct test_case tests[] = {
+	{ { "restorecon", "-c", "1", "1", "0" }, NULL, 2, 0 },
+	{ { "restorecon", "-c", "0", "2", "3" }, NULL, 5, 0 },
+	{ { "restorecon", "-c", "1" }, NULL, 1, 0 },
+	{ { "restorecon", "-c", "0", "0" }, NULL, 0, 1 },
+	{ { "restorecon", "-c", "1", "2!", "0" }, NULL, 3, 255 },
+	{ { "restorecon", "-c", "-f", "-" }, "1\n1\n0\n", 2, 0 },
+};
+
+static void run_case(const struct test_case *test)
+{
+	char output[64] = "", expected[64];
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
+		int in[2], argc;
+
+		alarm(15);
+		for (argc = 0; argc < MAX_ARGS && test->argv[argc]; argc++)
+			assert((argv[argc] = strdup(test->argv[argc])));
+		if (test->input) {
+			len = strlen(test->input);
+			assert(pipe(in) == 0);
+			assert(write(in[1], test->input, len) == (ssize_t)len);
+			assert(dup2(in[0], STDIN_FILENO) == STDIN_FILENO);
+			assert(close(in[0]) == 0 && close(in[1]) == 0);
+		}
+		assert(dup2(out[1], STDOUT_FILENO) == STDOUT_FILENO);
+		assert(close(out[0]) == 0 && close(out[1]) == 0);
+		exit(__real_main(argc, argv));
+	}
+	assert(close(out[1]) == 0);
+	while ((rc = read(out[0], output + len, sizeof(output) - 1 - len)) > 0)
+		len += rc;
+	assert(rc == 0 && close(out[0]) == 0);
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(snprintf(expected, sizeof(expected), "Relabeled %lu files\n",
+			test->relabeled) > 0);
+	assert(strcmp(output, expected) == 0);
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
+	printf("Restorecon relabeled counts: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

