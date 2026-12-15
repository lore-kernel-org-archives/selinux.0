Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365422;
	b=g/ybLUmTc0aiSQhYzVYnSshYvXFZx0dZMDQde+toSbxvrwIJdpES0U9kUTtL68y7SAcE
	 uPT8h30Vp8A2rumAxRpQNUlaEH+LYN6A+mPd6igLSGFBkkFFq0va+2sZw3YqaQvf4stHQ
	 bLA/1BvKUcVcXHJQuZEEkAQ3rLpvHohq2WxJ/vOkUa7qmY1gw2DNjE6Z76PLpis3ij0la
	 lURXoFxg6uXIxJzpxMSxapfzmQd22uIzlH4cfYnNAqR+9i6SX5Q61Ro95LVlpx3DQFf/F
	 4mfOhbHApzkQWPsj9R58J/51oSvwYPJYzcnrX7OmGAjRbyU2hjeU6xmzSb/gOvZhnIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OTS4wgcaYhIdM/yrD5RfAhvfjBLg/yK4iYrqLRXkNNU=;
	b=3XID1pWenCfONhmC/IdBHHoLKSMHNPl3jyWahgpYCaB6PtQYNgctRY1P3I0P7ascYcNQ
	 75x+G3djT6qqA407cpPnamsTNQ9NnXiDLOvZXawAUMfurh46KN3pTq2bpc9wDMNVOyx1Y
	 pFTKL77liLZsv6uOjuNQ6Awl0CGA+cCdwbr+zc8tthmIZsNGwlCF7W+l/9kszrmdZL9qC
	 R3NMipLZ809uv25bzSgjkLOVag6uVV/Pvm/NJ0L2Hv9DRqAw+6qOYPtt2rS2axMZ41MGA
	 xIw6OEFnylmGkylsGOiHiEkAFfL36Tl1Zu6XHM7K5+OCYWZXp02ADLuGNPAvrrvOHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwQupxZM;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29780606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29780606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwQupxZM
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso125549685a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365421; x=1797970221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTS4wgcaYhIdM/yrD5RfAhvfjBLg/yK4iYrqLRXkNNU=;
        b=PwQupxZMTsjZNp/Ldh17rLaQuWJKWBDwwWB5fTQU7/QZvTQaomKgYqVpA72M94h8af
         BREapL9HcQNPCEqug/DF1p+1x9Bk8C9VUSKSenckMFtUS4X8vfwf0/BVfaLZNFp0xzeY
         cs2KoOxfbSLfmPsm2jbihHsEJhsloDwPTm1apaZ9ZSRhYshEKnmZvmCax6KeOIGis0cr
         TyDtLxhv25FEAYZ0zVVIxu3aiUUwm9u6gAs4TzHaVG4DkPfaTT3kI9guIZvNGTWsw4S8
         oCup+oHxUW5jdymIQ4nyH9UqtP0SCVSpl7PA4M7NzaS4wnNJ+dG6zHouV/HI4spIn/yq
         SGYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365421; x=1797970221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OTS4wgcaYhIdM/yrD5RfAhvfjBLg/yK4iYrqLRXkNNU=;
        b=HIlnPdP8Ndx65vmZnFs4YXGAAow1pb9uZG711BnLMUk7+wjgtpBYas5gn2TyslmKBn
         S1AXEgbqDBc9/3HT3LWEkfNqT0uttE0mORi7p5o1T+uyLx6axXtG0eBOL4J0dXA5wm5O
         NKxSzh99ERGVLenWj1Sii5kiie5cnB7HC1Ufv3L5PWgmXqZ780LM6elaGJArR9zMkrJ6
         TULIYgSF0C+NJBVka0mFZUHJC3PC9lo/9fcqCMTHu293sDbVkJm1YQ9QDDabZN5me/Xq
         gpfyU5w+EAauNczp5N5oA8BTAwCW1BHy6facihTAP/qo9EzoSl7ZxIgjLAZGTVF1nGVR
         KjLA==
X-Gm-Message-State: AB4q+uEewcQoUDH9Ahru06l3FPbC06MTO4UUSejCNJXeqH1umgMDUbfg
	QlCWT6a2vJuAt+r+2sjxW40OICy/lyPjAsSREfXeVzQSbpaHKuOX2D9fLtKJTNWk
X-Gm-Gg: AZFdTZcP8OR3PZJrouAHh+1k68sTZw9nE9uJtYODcCyrH8zr5w4ywg/ryjy92yDgj2n
	vE5zJOVO+hZ9osw6lcRF8fG5zFximuGnLInEFiLdHUBIp7YMrVEQJMFZcixPT2r432v2sqznRM0
	wl4GOWvKqBnzr2gDHObbSBwmXw+KmXoc04DCT3Slv03FPcUPSz5YWmqGWskdnHbbtdk3A/e1PBO
	Ltwy+fKYJL1A93+MGdSi1Xq6sD3W4OiLSpBQL9i9MMCvKURyfuyPP5Pk5yjFABhdPe9Tym8FsiM
	/M8hVRg2z7oBIXV10tQQCWR1qfUbbD9qHZBezi2nHX4Ir/0sq54M34ZDuHRZGAA7LaEee67U4fr
	5Id0lTkE7ZEDgGtWNK9a+BnlMZA2cnZYz2b9a7NvyxDcrEGwWnF7HioiCCK2nFzMBs4P4BPbffH
	VhOfgaHKZ/fXB9cGdxMjZqWXn0CmGHxmOSK+MPia9MlPvUoY1OJmUcVGEuPEX50zVXzCnneLbel
	GD1DWl+9pdRmasKrOgzYf+ES2+k/S6ef8+a9BnxnPJOyeOrfKEBnH0jTIRAqeFOJ6omWiy9xbsl
	Tg8l6/ntHqHIvaNt6Opfdmg3282HDk0wpZMppRhnib1zo1UURRyDZRXHxQaxAyMkjebYWD+kLCh
	1ikXCTwAb875zVx1HdzFPFjamvIq/Gm80NEXwPMzo7uLBS3oc9xmMjLyHpQoyQU5gvViYbG2/Ev
	/+VnhDMKzEZAlJyIF4XK1bO7Xi4Ly8vwiP8DQEHBZSasttHcFppTbPz+Sz/fY+H8baTy2Duj8PM
	vhqT+w3lhVQFua0UQ==
X-Received: by 2002:a05:620a:c44:b0:93e:90e0:d2f2 with SMTP id af79cd13be357-94d4952fademr46875385a.41.1797365421014;
        Tue, 15 Dec 2026 12:10:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:20 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 42/42] libselinux: detect read errors in file_contexts files
Date: Tue, 15 Dec 2026 15:09:37 -0500
Message-ID: <20261215200938.397364-42-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

Add test_label_read_error to "make -C libselinux test", with read
errors and getline() ENOMEM in the main file, in the optional ones and in
a .local file given with SELABEL_OPT_PATH, with and without a final
newline, and in a text file that is newer than its .bin.

Reference: ANT-2026-1U6TE69Z
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c              |  15 ++
 libselinux/tests/.gitignore              |   1 +
 libselinux/tests/Makefile                |   7 +-
 libselinux/tests/test_label_read_error.c | 256 +++++++++++++++++++++++
 4 files changed, 278 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_label_read_error.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 066e04c3b244..0c8e9c3c8fc0 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -238,6 +238,21 @@ FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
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
+		if (errno != ENOMEM)
+			errno = EIO;
+		COMPAT_LOG(SELINUX_ERROR, "%s:  read error after line %u: %m\n",
+			   path, lineno);
+		rc = -1;
+		goto out;
+	}
+
 	rc = 0;
 out:
 	free(line_buf);
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 15d985d39eef..9256fb198152 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -32,3 +32,4 @@ test-restorecon-digest
 /test-seuser-group-lookup
 /test-none-precedence
 /test-regex-stems
+/test-label-read-error
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index fd3329ab6293..72fe801730d1 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -62,6 +62,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
+	./test-label-read-error ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -87,6 +88,7 @@ clean:
 	rm -f test-seuser-group-lookup
 	rm -f test-none-precedence
 	rm -f test-regex-stems
+	rm -f test-label-read-error
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -179,3 +181,6 @@ test-none-precedence: test_none_precedence.c ../src/libselinux.a
 
 test-regex-stems: test_regex_stems.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test-label-read-error: test_label_read_error.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_label_read_error.c b/libselinux/tests/test_label_read_error.c
new file mode 100644
index 000000000000..26cc8263502e
--- /dev/null
+++ b/libselinux/tests/test_label_read_error.c
@@ -0,0 +1,256 @@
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
+		faults++;
+		errno = ENOMEM;
+		return -1;
+	}
+
+	rc = __real___getdelim(line, n, delim, fp);
+	if (fault != FAULT_NONE && rc > 0 && !strcmp(*line, MARKER)) {
+		if (fault == FAULT_ALLOC) {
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
+			assert(error == (mode == FAULT_ALLOC ? ENOMEM : EIO));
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
+			cases += 3;
+		}
+	}
+	run_fallback(argv[1], FAULT_READ);
+	run_fallback(argv[1], FAULT_ALLOC);
+	cases += 2;
+
+	printf("Label read error: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

