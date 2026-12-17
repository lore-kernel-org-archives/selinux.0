Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531652;
	b=I1enZKRqKB0loKeYv8mbSKSseVCqgpAG7R4VhQ2uFz8lwCo7hx4trc/vve+nwatMSaEq
	 8YmbTtTqwkUb86uZrviW0wS88wLONT120++aZULtjB0NWzmkxk2JdZP3R2oMPE1L9spmI
	 SULUJ9BZIm2CL9R66KOEUXli6Ag0Y/8Pv+kcMPmuI2HWC9ESEI063SEJlEJiOstVrItmb
	 TQrhWdTXUHMnJwL5RNa+4f/Vrp6DXhVEiBZcMsGryoXg+D3h45KqS8Y+I70A+03BiV3Bc
	 zMQqBJB+rbb9H0pm2rQL7NQVVL3D0VZOb0sBPkq9YqyRMZsQ2yqlxlyPzssmEXCi7Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5cNJWz/SUhIqeWCkfceH15YMscb74kPfLOK0urBQHPc=;
	b=WOaDjf1fKEsifCSLuvTI7dNVJ0M8OHU2MxRNeDrZq1Zc/pEy0CYm8eRqpCZYhn083B+W
	 rmJq7nMgB4EPuaQq8ZnW+zItM1S6PezfnynHNVq2nwDlipSUJ52vcr6naJMkXDWypSj66
	 2zd265EOi9aOp2hzuY1A2fciCzZVC8Br17GFH7Bonjumj95lGeH8TD5O+T3osWeLyHdqK
	 KfXS2W92zIFhQmEbL+vtRyuNABO2lrLfCndfEWeriOBsypz8oV/OrJPAXHD0odSrL8DVY
	 9uYhvand8/Zm98Sw2BB7w8LuVKDwBGccsrq+edXL6v7QsCVquFrb2mvKU7NCJmWJSvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYPSI1qe;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A189606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A189606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYPSI1qe
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5361e313e63so11221861cf.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531650; x=1798136450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5cNJWz/SUhIqeWCkfceH15YMscb74kPfLOK0urBQHPc=;
        b=RYPSI1qerdU6rH91BRkUFHgoiCuuHW7QyLyU3VFYRfeBSdG9Ua70wMREXVGwI80lj3
         Klk6Q4dCBmNT+D1kSbVabMCuoRRC5Qglle2URfEPvI6Dh/K9x9I4UzXR55Zwa+ZeGUhn
         FxmrMawj2xYkIUGz8uoZMatyaC9EHmLm0TBuUmkzinzl1hOWe6JE40oHuBuHo/DJGcax
         A8drFQ8JijFESJcXWVmBt8v9wfmxLV7f/RiijMkRUfNMKXHUwC8lg2gSAvRsrzT0gxNN
         WgGeI17Vm2iEgZ0YDBkk4JYtKKr7RH/gITDWB0tf2/h5jAYOIMMKOxMZBOERdQuFCNpq
         e4jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531650; x=1798136450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5cNJWz/SUhIqeWCkfceH15YMscb74kPfLOK0urBQHPc=;
        b=GmvaCKeINsKdO1toDds3zb+VHoDlis/I1WagReJbEKdvZ0EC8sSa62uI7e0BcjRiny
         Syvjyf2P/PJ8yTH7452pR2L0NLG/MIq2Q2nrF/EpbO2+1LAlgNtVxsKs6uBNNEpUO9dY
         Voeytv7MZfkouhleSSLXNR2LbHsLQsaP2MxJiwoHW+nNT6tylaxSTdPNuFh44vnsHxU0
         ihaYSXVs/aZJn1suuDMM38NuwvFFqE3p1Qg8mtf1eiZhKJhBD32J8UJV73bkfBhgjexp
         gEz0tIHfDyZmLTxyCYTTqRSK5oh9kN+lhS6aeh6/6yG7e8xoOEt7i7Xb4FLUw+Ru6duC
         mUww==
X-Gm-Message-State: AB4q+uFHPGoys+tFWKdbgzLCZsVzR1Z6dsF1spFo7tGvqp8uD1RbST6p
	XtYbMJQGlPdrm2+xLhUfGj5gooHDYTYTMfWBXCx7dSQCz+3OgTFCUOxLL8hSdplQ
X-Gm-Gg: AZFdTZeD/X+Max0KdpEj3JpgSnzpa6ysW7mAvZi+FBaC66NtG0N1uNs2wMu/oAgMOi7
	q1pd5YqH1Xq32zg++ZOud5thnT9ui0QSinW+d2SnCvkPGsS5VJhtnCpUG5ch7IMrPIKYIsoYGrN
	7V65kH2SqnWyEs2NnXGJmKHk9rDuHVZ/eGzTivBXUUtTJW51W+mC+717s/x49U/zulmwE5VnAmk
	TzbNny1jjpiP73oHKZlIMwpDXCOX8D49dL+MWUslDhbgpJ4OJDuEaV8DvWK8yyGONKe9H33e536
	POrp5F2MsLYzFd+7WsDv52ijn5Z9HuaprBgpWa9+UDHT1C58qA1G5vnqCZ9XOFgS98W1iEDAu1q
	AIa2beorKIKz/yPgQosPs6U503M9RcT2FNJ9hRxUqo+jPCtCw0JtcLhN0aROBhsnLgApu/mym36
	iIOTULAhw/W+4OgjeP9ypPQ0i38TZOdu+k3l93en0KmXcGir4ZPBU/U7l/NTUHvZwjPUUxBRqE5
	UOLzPQBnuXo5FEZNupFsDFkNYLjucUNy1GPKrbZNPrVGHcyYz0DvI5LSA+rc9XXPv0rhiVI55yc
	veyT1x+bO5pyyLD3KILKqHbcZ+9O1q4XGuR/RqBUuy4EKl9jjM6GNB2emGpaAnMiO+i4MVi1dgT
	ajnycqYAvCSJwNCt80Pg9VE9pK9JAVpmhWINtn6x1MmwR9MKeispvQKysN6NpT6jlO8TpTA2FpR
	9J+IdL+XFZb+xp8pAK6XbKYUqROfmMQ6JGiR2d5cwAS8zrZ96cQ78CJuwssKzIPlEvHQnU
X-Received: by 2002:ac8:5d09:0:b0:55d:bd82:16b3 with SMTP id d75a77b69052e-56050afee66mr44006831cf.77.1797531650329;
        Thu, 17 Dec 2026 10:20:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 05/13] libselinux: detect read errors in file_contexts files
Date: Thu, 17 Dec 2026 13:20:22 -0500
Message-ID: <20261217182031.1937041-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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

process_text_file() reads a file_contexts file with getline(3) and
returns success once getline() returns -1. But getline() also returns
-1 when read(2) or an allocation fails, so a file cut short by an error
is accepted as complete. Lookups of paths whose entries were not read
then fall back to an earlier, more generic entry, and restorecon and
setfiles relabel those files with it.

After the loop, fail unless the end of the file was reached without an
error. Log the file and the last line read, and set errno to EIO unless
it is ENOMEM: errno is stale if the stream was already in error. A failed
fread() in fcontext_is_binary() also leaves the stream in error, so a
.bin file that cannot be read is now rejected as well, and process_file()
falls back to the text file.

If there is no other file to fall back to, selabel_open() now fails where
it returned a handle with part of the entries, or none, e.g. for a
directory given as the spec file. The exception are the .homedirs and
.local files that selabel_open() looks for by itself: they are optional,
and one that cannot be read is ignored with a warning like one that
cannot be opened. None of its entries are used then. Running out of
memory is an error for these, too.

process_file() of sefcontext_compile has the same loop. The entries read
before the error are compiled and the exit status is 0, so an existing
file_contexts.bin is replaced by one that lacks the rest, and libselinux
prefers it over a file_contexts file that is not newer. Report the error
and fail there, too: no output is written then, and an existing .bin is
left alone.

Add test_label_read_error to "make -C libselinux test", with read
errors and getline() ENOMEM, with the error indicator clear or, as in
glibc 2.43 and later, set, in the main file, in the optional ones and in
a .local file given with SELABEL_OPT_PATH, with and without a final
newline, and in a text file that is newer than its .bin, and with
sefcontext_compile given a directory.

Reference: ANT-2026-1U6TE69Z
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Fixes: dac8b32c1781 ("libselinux: utils: new file context regex compiler")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c              |  18 ++
 libselinux/tests/.gitignore              |   1 +
 libselinux/tests/Makefile                |   7 +-
 libselinux/tests/test_label_read_error.c | 294 +++++++++++++++++++++++
 libselinux/utils/sefcontext_compile.c    |  10 +
 5 files changed, 329 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_label_read_error.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index c9c1882fdec6..1378442e0538 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -257,6 +257,24 @@ FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 		if (rc)
 			goto out;
 	}
+
+	/*
+	 * getline(3) also returns -1 on a read or allocation failure, not
+	 * only at end of file: do not accept a partially read file.
+	 */
+	if (ferror(fp) || !feof(fp)) {
+		/* errno is stale if the stream was already in error. */
+		const int error = errno == ENOMEM ? ENOMEM : EIO;
+
+		errno = error;
+		COMPAT_LOG(SELINUX_ERROR, "%s:  read error after line %u: %m\n",
+			   path, lineno);
+		/* The caller depends on it, and logging may change it. */
+		errno = error;
+		rc = -1;
+		goto out;
+	}
+
 	rc = 0;
 out:
 	free(line_buf);
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 1cecf66df764..3dd549132308 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -31,3 +31,4 @@ test-restorecon-digest
 /test-customizable-load
 /test-none-precedence
 /test-regex-stems
+/test-label-read-error
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 764b96065451..caefe553a789 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence test-regex-stems
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-none-precedence test-regex-stems test-label-read-error
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -60,6 +60,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-customizable-load
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
+	./test-label-read-error ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -84,6 +85,7 @@ clean:
 	rm -f test-customizable-load
 	rm -f test-none-precedence
 	rm -f test-regex-stems
+	rm -f test-label-read-error
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -173,3 +175,6 @@ test-none-precedence: test_none_precedence.c ../src/libselinux.a
 
 test-regex-stems: test_regex_stems.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test-label-read-error: test_label_read_error.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_label_read_error.c b/libselinux/tests/test_label_read_error.c
new file mode 100644
index 000000000000..4a1f317412cd
--- /dev/null
+++ b/libselinux/tests/test_label_read_error.c
@@ -0,0 +1,294 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdarg.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+/* The read following this line of a specification file fails. */
+#define MARKER "# fail after this line\n"
+/* More than any stdio buffer, so that the next rule is never buffered. */
+#define PADDING (1024 * 1024)
+
+#define GENERIC "system_u:object_r:default_t:s0"
+#define SPECIFIC "system_u:object_r:shadow_t:s0"
+#define OPTIONAL "system_u:object_r:local_t:s0"
+
+enum fault {
+	FAULT_NONE,
+	/* read(2) fails: the stream error indicator is set */
+	FAULT_READ,
+	/* getline(3) cannot allocate: errno is all there is to tell */
+	FAULT_ALLOC,
+	/* ... with glibc 2.43 and later the error indicator is set as well */
+	FAULT_ALLOC_INDICATOR,
+};
+
+static enum fault fault;
+static bool pending;
+static int dir_fd = -1;
+static unsigned int faults, errors, warnings;
+
+/* getline(3) is an inline wrapper of __getdelim() in optimized glibc builds. */
+ssize_t __real___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp);
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp);
+
+static ssize_t next_line(char **line, size_t *n, int delim, FILE *fp)
+{
+	ssize_t rc;
+
+	if (pending) {
+		pending = false;
+		if (fault == FAULT_ALLOC_INDICATOR) {
+			/* Get it set by a read that fails. */
+			assert(dup2(dir_fd, fileno(fp)) == fileno(fp));
+			while (__real___getdelim(line, n, delim, fp) > 0)
+				;
+			assert(ferror(fp));
+		}
+		faults++;
+		errno = ENOMEM;
+		return -1;
+	}
+
+	rc = __real___getdelim(line, n, delim, fp);
+	if (fault != FAULT_NONE && rc > 0 && !strcmp(*line, MARKER)) {
+		if (fault != FAULT_READ) {
+			pending = true;
+		} else {
+			/* Reads from a directory fail with EISDIR. */
+			assert(dup2(dir_fd, fileno(fp)) == fileno(fp));
+			faults++;
+		}
+	}
+	return rc;
+}
+
+ssize_t __wrap___getdelim(char **line, size_t *n, int delim, FILE *fp)
+{
+	return next_line(line, n, delim, fp);
+}
+
+ssize_t __wrap_getline(char **line, size_t *n, FILE *fp)
+{
+	return next_line(line, n, '\n', fp);
+}
+
+static int __attribute__((format(printf, 2, 3)))
+log_callback(int type, const char *fmt, ...)
+{
+	(void)fmt;
+	if (type == SELINUX_ERROR)
+		errors++;
+	else if (type == SELINUX_WARNING)
+		warnings++;
+	/* A callback may change errno. */
+	errno = EBADF;
+	return 0;
+}
+
+/*
+ * A generic rule, optionally the failure point, and a more specific rule that
+ * is only reached by reading the file to its end.
+ */
+static void write_specs(const char *path, const char *early,
+			const char *specific, bool marker, bool newline)
+{
+	FILE *fp = fopen(path, "we");
+
+	assert(fp);
+	assert(fprintf(fp, "%s\n", early) > 0);
+	if (marker)
+		assert(fputs(MARKER, fp) >= 0);
+	for (size_t len = 0; len < PADDING; len += 64)
+		assert(fprintf(fp, "#%062d\n", 0) == 64);
+	assert(fprintf(fp, "/etc/shadow\t%s%s", specific, newline ? "\n" : "") >
+	       0);
+	assert(fclose(fp) == 0);
+}
+
+static void check_lookup(struct selabel_handle *handle, const char *path,
+			 const char *expected)
+{
+	char *context = NULL;
+
+	assert(selabel_lookup_raw(handle, &context, path, S_IFREG) == 0);
+	assert(!strcmp(context, expected));
+	free(context);
+}
+
+/* The file that cannot be read */
+enum input {
+	MAIN,
+	LOCAL, /* the optional .local file */
+	HOMEDIRS, /* the optional .homedirs file */
+	EXPLICIT, /* the .local file, given as another specification file */
+	INPUTS
+};
+
+static void run_case(enum fault mode, enum input input, bool newline)
+{
+	char dir[] = "/tmp/label-read-error-XXXXXX";
+	char fc[64], other[80];
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, fc },
+		{ SELABEL_OPT_PATH, input == EXPLICIT ? other : NULL },
+	};
+	struct selabel_handle *handle;
+	/* An optional file that cannot be read is ignored, as a whole. */
+	const bool ignored = mode == FAULT_READ &&
+			     (input == LOCAL || input == HOMEDIRS);
+	int error;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", dir) > 0);
+	assert(snprintf(other, sizeof(other), "%s.%s", fc,
+			input == HOMEDIRS ? "homedirs" : "local") > 0);
+	write_specs(fc, "/.*\t" GENERIC, SPECIFIC,
+		    mode != FAULT_NONE && input == MAIN, newline);
+	if (input != MAIN)
+		write_specs(other, "/early\t" OPTIONAL, OPTIONAL,
+			    mode != FAULT_NONE, newline);
+	dir_fd = open(dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	assert(dir_fd >= 0);
+
+	fault = mode;
+	faults = errors = warnings = 0;
+	errno = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 2);
+	error = errno;
+	fault = FAULT_NONE;
+	assert(!pending);
+
+	if (mode == FAULT_NONE) {
+		assert(handle && faults == 0 && errors == 0 && warnings == 0);
+	} else {
+		assert(faults > 0 && errors > 0);
+		if (ignored) {
+			assert(handle && warnings == 1);
+			check_lookup(handle, "/early", GENERIC);
+			check_lookup(handle, "/etc/shadow", SPECIFIC);
+			selabel_close(handle);
+		} else {
+			/* A partially read file must not be used. */
+			assert(handle == NULL);
+			assert(error == (mode == FAULT_READ ? EIO : ENOMEM));
+		}
+
+		/* The same files load once they can be read. */
+		handle = selabel_open(SELABEL_CTX_FILE, opts, 2);
+		assert(handle);
+	}
+	check_lookup(handle, "/early", input == MAIN ? GENERIC : OPTIONAL);
+	check_lookup(handle, "/etc/shadow",
+		     input == MAIN ? SPECIFIC : OPTIONAL);
+	selabel_close(handle);
+
+	assert(close(dir_fd) == 0);
+	assert(unlink(other) == 0 || input == MAIN);
+	assert(unlink(fc) == 0 && rmdir(dir) == 0);
+}
+
+/* The .bin is used instead of a newer text file that cannot be read. */
+static void run_fallback(const char *compiler, enum fault mode)
+{
+	char dir[] = "/tmp/label-read-error-XXXXXX";
+	char fc[64], bin[80];
+	const struct timespec newer[] = { { 2000000000, 0 },
+					  { 2000000000, 0 } };
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, fc } };
+	struct selabel_handle *handle;
+	int status;
+	pid_t pid;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", dir) > 0);
+	assert(snprintf(bin, sizeof(bin), "%s.bin", fc) > 0);
+	write_specs(fc, "/.*\t" GENERIC, SPECIFIC, false, true);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		execl(compiler, compiler, fc, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	write_specs(fc, "/early\t" OPTIONAL, OPTIONAL, true, true);
+	assert(utimensat(AT_FDCWD, fc, newer, 0) == 0);
+	dir_fd = open(dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	assert(dir_fd >= 0);
+
+	fault = mode;
+	faults = errors = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	fault = FAULT_NONE;
+	assert(handle && faults == 1 && errors == 1);
+	check_lookup(handle, "/early", GENERIC);
+	check_lookup(handle, "/etc/shadow", SPECIFIC);
+	selabel_close(handle);
+
+	assert(close(dir_fd) == 0);
+	assert(unlink(bin) == 0 && unlink(fc) == 0 && rmdir(dir) == 0);
+}
+
+/* The compiler must not write a .bin for a file that it cannot read. */
+static void run_compiler(const char *compiler)
+{
+	char dir[] = "/tmp/label-read-error-XXXXXX";
+	char bin[64];
+	int status;
+	pid_t pid;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(bin, sizeof(bin), "%s.bin", dir) > 0);
+	pid = fork();
+	assert(pid >= 0);
+	if (!pid) {
+		/* A directory can be opened, but reading it fails. */
+		execl(compiler, compiler, dir, (char *)NULL);
+		_exit(127);
+	}
+	assert(waitpid(pid, &status, 0) == pid);
+	assert(WIFEXITED(status) && WEXITSTATUS(status) != 0 &&
+	       WEXITSTATUS(status) != 127);
+	assert(access(bin, F_OK) < 0 && errno == ENOENT);
+	assert(rmdir(dir) == 0);
+}
+
+int main(int argc, char **argv)
+{
+	union selinux_callback cb = { .func_log = log_callback };
+	unsigned int cases = 0;
+
+	assert(argc == 2);
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	for (unsigned int newline = 0; newline < 2; newline++) {
+		for (unsigned int input = 0; input < INPUTS; input++) {
+			run_case(FAULT_NONE, input, newline);
+			run_case(FAULT_READ, input, newline);
+			run_case(FAULT_ALLOC, input, newline);
+			run_case(FAULT_ALLOC_INDICATOR, input, newline);
+			cases += 4;
+		}
+	}
+	run_fallback(argv[1], FAULT_READ);
+	run_fallback(argv[1], FAULT_ALLOC);
+	run_fallback(argv[1], FAULT_ALLOC_INDICATOR);
+	run_compiler(argv[1]);
+	cases += 4;
+
+	printf("Label read error: %u cases passed.\n", cases);
+	return 0;
+}
diff --git a/libselinux/utils/sefcontext_compile.c b/libselinux/utils/sefcontext_compile.c
index 44728ec6835d..a46e13b0587d 100644
--- a/libselinux/utils/sefcontext_compile.c
+++ b/libselinux/utils/sefcontext_compile.c
@@ -60,6 +60,16 @@ static int process_file(struct selabel_handle *rec, const char *filename)
 			goto out;
 		}
 	}
+
+	/*
+	 * getline(3) also returns -1 on a read or allocation failure, not
+	 * only at end of file: do not compile a partially read file.
+	 */
+	if (ferror(context_file) || !feof(context_file)) {
+		fprintf(stderr, "Error reading %s after line %u: %m\n",
+			filename, line_num);
+		rc = -1;
+	}
 out:
 	free(line_buf);
 	fclose(context_file);
-- 
2.56.1

