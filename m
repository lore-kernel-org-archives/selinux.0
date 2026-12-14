Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275877;
	b=GzNMHiurI1w1Y8uMDEmlF1+8mBcAV2pmyM2zyxiiHU57RhpFBn2AsTTtKn9rXlMDyN0z
	 KCx+pi3LtfXH0V8OmEoluZP2Va1Kjxxi0JOwBP/lNuz1xoS9AB8dA1SHpC0EDciH13AoY
	 1ffam398CoyHWQ1+VOa7Nlw/JdLqOWskZvNYJDQ973l6G+hZIeEPCIfLJyY56LS+azdUN
	 mtYuLExNAf9fj1yLkNuvAfw8vjFJQ3eVzkrlwBfnnsoz6q5sy6SqadzV4Sr1pf08vTKh8
	 1vJhJAJ8irYO2dWCiY1KBSJ+6Vr4AUz4iFhEwJOeGe9mcpD5SAa51dd+m4Jjq3hA5ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aSyUypgjAMRIQzuKcjaxFpWw2aMVaw6/scl+E0DgnFY=;
	b=Rvt+NblHtoE4EDL8vtzgFyRSrbILFuBX5TBGouM7CIKO8sst8saV2BBsk9s+JHyrNVPJ
	 Py26b+LVnaqnaYA0hEPGi74kqtdqqTJv0OD/5BvIKRlyTKMXg+X+Fb/fCIw61bU64dxTe
	 l5hzaDN5ZMwLSsSnj8Fd1rCFDtHLqNxEMdnGAgPNPY43kpW+N0VMqJU+fdnGHRoOzs90K
	 lmtp7+zzSCaJ1/xJAZykG6LaSNVQHnxiJoCvqerWl14Lo9+x5RS5H7BkLvBtk3zuYBfER
	 O5dkeu+wA3W8bc2+p0wj4sozFFfG384RU639GlA9V48tK/1Nl/56F/cgxSiOIy1I5sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4o5FTKc;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6776B606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6776B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4o5FTKc
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e717f7c9fso38406821cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275876; x=1797880676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSyUypgjAMRIQzuKcjaxFpWw2aMVaw6/scl+E0DgnFY=;
        b=N4o5FTKcuPxMDHQEkQKGCKXJrrWGb9cHyCbF9wuj+dJKmsC1mPq5sZpLQV61Veu7Vo
         OU8XXoJF/LeF9Q3XRyxPd1Npb7ex9m46ouEhU5h/NzV+1PkdDiytiOfWT2usvidfUEY+
         3NGJLGPrp8+kWGt28I3QMZSzsAg4RK/2LfazlWjlQWW9EhAc0kHf0OzARONZ7DB47flv
         jW8ZtCyA7+9nYexWJOkAjBtH0GMJRsg6CkPjTMSS/04rRm9kD5HJ9UusV+fkQ+VAmUB9
         onI4EjEUd/HIch8eKfOuPrGItMym2FqvkibQwPJPKBe+IujvTo0ajGlQhniiikt35Q43
         3dEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275876; x=1797880676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aSyUypgjAMRIQzuKcjaxFpWw2aMVaw6/scl+E0DgnFY=;
        b=kzS35MrhMY20IfRg4sVEPxp2GbT489/RJH4pds8knkymWnKKMfuFEYkqfl8klo1Oo3
         nUaIVb4DanLnTJnWrFNaAkcNiry1UtrbR24lICJ85eN642uw934gmkcrCVYFQVRy9nR0
         NQnCI9Kgo/x5imIZz9CNsGn+beI3BTzD/pJN3PVRyBPXVxc3dyZmTUUbkHiT1PKUijzg
         lVVn7ISEZQP0bSWFDx19t9X8FJqxVPOeiuh8VP/n6X5wTVrJFjQBqHjLg3B86BHKgZWb
         Ym7IpdGPtF+r6hjX76DiYt/63bQdUxn8Bifvc/BQY56xls5XIsYrT81ZrICaOxvxCfcE
         SXmw==
X-Gm-Message-State: APuU4Z9anvkPVjeXGpd4U79IPTzsA7IM2eAThjmDD1lhofnLXGZLx0Qf
	o0nH3w3H1CHMDrCF5bmNy9fpCsufF/v5j+AO1NduZ2IDijIdIeOXdTrzvVAJl6T6
X-Gm-Gg: AZFdTZcbrgNO9JTStK95U0J5SVdqbbGUDp36SG7gMCAV0zKGC5oerGyDIlL9meSD+A/
	keeElacyuJZSsTJWkXs7xhCdJ6/PRhz1eIENiUxwWTY3uoK0lo9W7cQYsM+9qmf0VB3RUDGI9tX
	GF5f9G0Zwijf5erWTMNxf7Aitw3s8zSUI7wwQpPJmKIeEmlIllVikFlXXLgnng1v/zgfNEjuI2U
	WF2gi/cZLcJ3BPHVgSbTd0K8lr8PfyRm3//ttcy4V9PD8RvRghNxu3pPKFIEjGVpCThg01Hvc7n
	IfMRtxAMIfZUNzvIcLx2sr9lXnXUv3/SUG0yL++y9iSRHiOhDNyGwq0hUx8Ylmgr24R0owoJXZd
	rFLZYcvzrKR/ksSpWOhQ7FIR71Vk1L+n8BYjoU/H/BkkuJd97TZL+1lbEWrJwnLfb60oxdZaRDm
	i1regO9DneTK8CpkNjf/xupQTUTRTaFsmFRp5xdP56XABatVexfZZe71Lnupo3P6LxIqm88iHnu
	Zqv77/6vmV8X019NvfENyBu4LI3tABMHXDcnTylArmaYW/V1+3WUjkCMLH8ZqF9uFBgCcKg0ZQc
	gqoR8f1D+vu6ekNKq2WhUx+6m6gbUYNDGeFERhkp7MwKJc+Z4rFUxGoA6CPnrISrmcwgTuL/ghw
	z3wkGOaCtUjcwmWTwXihCBKlWfFcNrVTfzYodUUhjlDIu0BrMCY1VwoibPehCf1BXNOUkW86HP2
	vtoNeevy24eFGnqN0m6u486E97+qs7fl7mAJU/2X35UaxgyeNYLCEk5GX8NWj6tMQ2foet
X-Received: by 2002:a05:622a:5a08:b0:55d:1944:a2ab with SMTP id d75a77b69052e-55eab5c4380mr122957081cf.49.1797275876171;
        Mon, 14 Dec 2026 11:17:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 33/33] libselinux: fail selabel_open() when a file_contexts file cannot be read
Date: Mon, 14 Dec 2026 14:17:01 -0500
Message-ID: <20261214191702.217800-33-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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
index 000000000000..a2e0337a4b65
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
+	assert(fprintf(fp, "/etc/shadow\t%s%s", SPECIFIC,
+		       newline ? "\n" : "") > 0);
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

