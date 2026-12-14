Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276849;
	b=CyiXP1Pj5uMMEfxU7KO4XhRIZwOdSlRPcZFGosE38PfVRdiHlDWRmrNZODyt/sTYc4C2
	 +uMYyS5WZAA9jg+MpQysfj8/0BanAX357BAx9dnYQ3vd9NBRvnOrJqh1BUdB7l2V+t/lO
	 pLEHzB9Pe1rEXwuy5M4LzUByH0Njo5yEvgLpbkxPACm2S/K+i81YxwR/EwBglU3u+rXnM
	 QorhZjH5P7O8YsrP6uuYlxluQJ6iDFilWOCbYZ9SjrGq0v0a6VnoQE8+v4q48J6ccmHkv
	 UT9Uypo9qxZv+oi68/UziQlYedozmKYejJlqdR3TFADu+fqF91JuulRz25DHqu/n0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNKSnK39Y2htjyuYPz9V9UgLXxEXitnB3llQXOfj4k4=;
	b=lIsRDJidqQ3UNTSOgs3ED1kpSF22uFOdRiooqrsC0e2fpy1+AZJMnw5WqHR187vccAGO
	 0xOr52jYVVoQlnsCYdrsSB93le8+9XHikGKq1vm091ls0x5Ozb80+WoP0+H1eUmvL4WSz
	 v+Mlo6a751UfLJ9Oawo3pUmPy2QI8zlZemH0oxP6Ega0vdjzx1ad3GX4igy1i8r3LgZa6
	 n74D+/D7v7wSPBBH4rQnbv7JqZJhNClX72KhdU4tA8DkwuhKVqqqRruJh5mlC44RfrStH
	 Xst5Ij8zg/sgwTCt17FSYqMptko8SCqUvQst5wXYPQCwMO0PDvb4ogE4TrZN4RkbQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo+JMUH2;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D6EB606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D6EB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vo+JMUH2
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55e31e33b00so33811391cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276848; x=1797881648; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNKSnK39Y2htjyuYPz9V9UgLXxEXitnB3llQXOfj4k4=;
        b=vo+JMUH2oNRkttKIvN3YA5lbzMublnppS3Wlbh+MEnB9guJB/tbEoxYyNaITJccLKf
         ntO7PMGZR6YA9MflBScXa7cVzOduvcfamx+KpriNqOicEQWgVHAJy+UgRopYz852N7Hj
         9cc/+B9dNVj2XbWbGarWmNrmd5WXKLUWVSk+GxuEmX1MY5aRWs39eiuBVl6La96LSKW0
         OeLOF51yoKnwe0IfJbbqnyjsizk6FwTqYZpvGdt5m9EizXAvl+FxjKXB4mzyf5+fTSaw
         iQW1OC9wxs3CQ88Vwv6Hd+zVh8ry/EY8JVm3yYJeid0oetkdpsElms9F66rwlsPNzpVQ
         Bieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276848; x=1797881648;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNKSnK39Y2htjyuYPz9V9UgLXxEXitnB3llQXOfj4k4=;
        b=mFx1lDXaOp4kfM7lAP5CDXMMoeD5vjI5CEg9e9kbGdHsBdd11notkTU63CV7U0XcRN
         7K7AVugTNYBqZsZ1Xo8oLr1wh+CDTvqdSMvl1nHCwrspt1ZF5QTw3uTmZV5LeM6t2G+i
         vusgMpG06ydj1B2Yv/UvqFG8N2rD7PStK370a34080aAbUUVY9MiKSgnaj2y9ixFPYad
         tr1assDipyXKHYrUbI90hK41MJcvZT224vWOqp+G85GImV7BuoyKVx+puUTfyB+41NzF
         UKVumItbIyJRSPHD3T7gu3a5zNBEaNkZUGigzb+K2CgDJSVGM76pFB8I1gcR6Fe6pHD1
         4ncA==
X-Gm-Message-State: APuU4Z/jMG8vyaW3SQrHF8CNDDEKu6wQw/D8jp/g8SpJPTJHMKysW0//
	GA6z6RnFZPlGlgoSJBVIv6tgMk8uNzAvB/+8s+5uXB3vZiScayzouBGgxJdws5PT
X-Gm-Gg: AZFdTZe7RRyvKhL+6adtPFCYj97c+/qJFqrWCKrPiD4639WccOTPt7Y7nbudx3zoLra
	PhKiZmksagNldFS+RCLs8qX2m+Wl8pO79KegIqdWuW0oHDdu7by8dJLHbRr9DcNnounM8PUS8Mx
	aQ2Mzm0vl8T1V6pWWYQyCsAgnUn1XDjwc2ABx141P//7CoqMjWzuetSePU5nlVY1Uq9n6NeBeIg
	0/m2BukHI+VvPgqlrZMUtcahJe2TssaAf74N5ELvM5nkWcWV6dMhEqrYXtrqer+97tAZDEnEiLX
	Z7h3iNPihua8tmVd6mBfYniziqQ0f/zrDPYFZqo1tvoJlS8ntHQmQw20KbZdo6SJrypVym528dq
	Npr7tSxCmXns6BQc0O9C7FK/lLAWnlL/GsPq8njjBF0MkS1M4QLxXeVFo+Wkgg3rp7Io5GmTVan
	mxgvpfH3Z+LIMb7yiDBF6cHTPhdZSCAXJZrWVEGrpXMifZMQyj+MdLFbu/SGsUQm5eUkGhYdCqb
	u4/bLvhrDK6HZi51AvsRyY5iTsocmY2AsR12l0xjjaNCwhKZazObaS5i6xtwdILlbdyKsgWyVVe
	DG0yEFDrTtw0uxJH/hGuoGrC/qoJXMAtsBJzxTy6yfuxrbuIkJ1lKAltcQccUSUmicbWxOYxMp4
	SwVsclGD9CQZVslYjT1dBgxekXhS68KINlwOZUQ/L8tjaYj7fVAgBeQC46CKA5okzxs/a1f/8cW
	KfaCehZxjs285GVI73Wb4k+DWcWGC9org4aI2cut4hQ5+syFbBSsxuFETZ6ZvMmbRDbyf3
X-Received: by 2002:a05:622a:2615:b0:560:2632:c9a4 with SMTP id d75a77b69052e-5602fe409eemr853171cf.49.1797276848157;
        Mon, 14 Dec 2026 11:34:08 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 33/33] libselinux: fail selabel_open() when a file_contexts file cannot be read
Date: Mon, 14 Dec 2026 14:32:52 -0500
Message-ID: <20261214193253.234257-33-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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
it is ENOMEM: errno is stale if the stream was already in error, and
init() ignores ENOENT for optional files. A failed fread() in
fcontext_is_binary() also leaves the stream in error, so a .bin file
that cannot be read is now rejected as well, and process_file() falls
back to the text file.

selabel_open() now fails where it returned a handle with part of the
entries, or none, e.g. for a directory given as the spec file. When
process_file() falls back to another file, the entries read before the
error are kept, as they already are when load_mmap() fails; a handle
that validates its entries then reports them as duplicates.

Add test_label_read_error to "make -C libselinux test", with read
errors and getline() ENOMEM in the main and .local file, with and
without a final newline.

Reference: ANT-2026-1U6TE69Z
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c              |  18 +++
 libselinux/tests/.gitignore              |   1 +
 libselinux/tests/Makefile                |   7 +-
 libselinux/tests/test_label_read_error.c | 172 +++++++++++++++++++++++
 4 files changed, 197 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_label_read_error.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 5c506aba77ac..7e53786f03be 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -228,6 +228,24 @@ FUZZ_EXTERN int process_text_file(FILE *fp, const char *prefix,
 		if (rc)
 			goto out;
 	}
+
+	/*
+	 * getline(3) also returns -1 on a read or allocation failure, not
+	 * only at end of file: do not accept a partially read file.
+	 */
+	if (ferror(fp) || !feof(fp)) {
+		/*
+		 * errno is stale if the stream was already in error, and
+		 * ENOENT would make init() skip an optional file.
+		 */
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
index 3a458cdf020a..3a34165902c0 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -28,3 +28,4 @@ test-restorecon-digest
 /test-seuser-group-lookup
 /test-none-precedence
 /test-regex-stems
+/test-label-read-error
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index cb0999cc4299..77d4797aa72a 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -58,6 +58,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
+	./test-label-read-error
 
 clean:
 	rm -f test-context-level
@@ -79,6 +80,7 @@ clean:
 	rm -f test-seuser-group-lookup
 	rm -f test-none-precedence
 	rm -f test-regex-stems
+	rm -f test-label-read-error
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -156,3 +158,6 @@ test-none-precedence: test_none_precedence.c ../src/libselinux.a
 
 test-regex-stems: test_regex_stems.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
+test-label-read-error: test_label_read_error.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_label_read_error.c b/libselinux/tests/test_label_read_error.c
new file mode 100644
index 000000000000..d7bf4be4a668
--- /dev/null
+++ b/libselinux/tests/test_label_read_error.c
@@ -0,0 +1,172 @@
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
+static unsigned int faults, errors;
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
+	return 0;
+}
+
+/*
+ * A generic rule, optionally the failure point, and a more specific rule that
+ * is only reached by reading the file to its end.
+ */
+static void write_specs(const char *path, bool marker, bool newline)
+{
+	FILE *fp = fopen(path, "we");
+
+	assert(fp);
+	assert(fprintf(fp, "/.*\t%s\n", GENERIC) > 0);
+	if (marker)
+		assert(fputs(MARKER, fp) >= 0);
+	for (size_t len = 0; len < PADDING; len += 64)
+		assert(fprintf(fp, "#%062d\n", 0) == 64);
+	assert(fprintf(fp, "/etc/shadow\t%s%s", SPECIFIC, newline ? "\n" : "") >
+	       0);
+	assert(fclose(fp) == 0);
+}
+
+/* input: 0 = the specification file itself, 1 = its optional .local file */
+static void run_case(enum fault mode, unsigned int input, bool newline)
+{
+	char dir[] = "/tmp/label-read-error-XXXXXX";
+	char fc[64], local[80];
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, fc } };
+	struct selabel_handle *handle;
+	char *context = NULL;
+	int error, rc;
+
+	assert(mkdtemp(dir));
+	assert(snprintf(fc, sizeof(fc), "%s/file_contexts", dir) > 0);
+	assert(snprintf(local, sizeof(local), "%s.local", fc) > 0);
+	write_specs(fc, mode != FAULT_NONE && input == 0, newline);
+	if (input == 1)
+		write_specs(local, mode != FAULT_NONE, newline);
+	dir_fd = open(dir, O_RDONLY | O_DIRECTORY | O_CLOEXEC);
+	assert(dir_fd >= 0);
+
+	fault = mode;
+	faults = errors = 0;
+	errno = 0;
+	handle = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	error = errno;
+	fault = FAULT_NONE;
+	assert(!pending);
+
+	if (mode == FAULT_NONE) {
+		assert(handle && faults == 0 && errors == 0);
+	} else {
+		/* A partially read file must not be used. */
+		assert(handle == NULL);
+		assert(error == (mode == FAULT_ALLOC ? ENOMEM : EIO));
+		assert(faults > 0 && errors > 0);
+
+		/* The same files load once they can be read. */
+		handle = selabel_open(SELABEL_CTX_FILE, opts, 1);
+		assert(handle);
+	}
+	rc = selabel_lookup_raw(handle, &context, "/etc/shadow", S_IFREG);
+	assert(rc == 0 && !strcmp(context, SPECIFIC));
+	free(context);
+	selabel_close(handle);
+
+	assert(close(dir_fd) == 0);
+	assert(unlink(local) == 0 || input == 0);
+	assert(unlink(fc) == 0 && rmdir(dir) == 0);
+}
+
+int main(void)
+{
+	union selinux_callback cb = { .func_log = log_callback };
+	unsigned int cases = 0;
+
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	for (unsigned int newline = 0; newline < 2; newline++) {
+		for (unsigned int input = 0; input < 2; input++) {
+			run_case(FAULT_NONE, input, newline);
+			run_case(FAULT_READ, input, newline);
+			run_case(FAULT_ALLOC, input, newline);
+			cases += 3;
+		}
+	}
+
+	printf("Label read error: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

