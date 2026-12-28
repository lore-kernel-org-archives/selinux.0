Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492078;
	b=PJVQTaQdzpJhP/TtmB/91c5TAWgtk1f0vAxk/qX6Z4a0FWhFxpfM/Mw1Gfe+MMHzMGyt
	 BIxPEGUwgHllP+JQuNQ5laUC6kMw+XaEpY3/Q+2Q4ykPNM0AvrfghZYkROK7mCAcftJTd
	 pcrKPCxsgh/ygbNNHrN8gnFXn7vP2NFmEIf1LkM9FQLF8itgjXJICcYZS7knPrfcd3Tl/
	 t+4uHezl32u6HLjV/7MJUQDLV7Nf0FTSVM8I0hSDk7NBScoiBUPNIgR/JslUSzHW0yQ3A
	 nAN0hOZcqwX2IEyTHVy8IHwPzp+bjfjC8C/bpgoFjhMnDLTrq0DKA0IEo50BPxMj9hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQpnhrgUSxDms8pnYYCCi3cnFyuV6NYHjW2bRH4lDO8=;
	b=u9ZU+ybK+Rzvj9TThuetWq2SS5Up8UF3tClJbWLqsSxjq3LGS9nFstbDL8ec36/cikoX
	 TcV8UOLB+tOqtv4+66E5QjpWa7fg6GNMChYQRygbfey69OMuBXy00iP4ZnVT0hVppiUUU
	 oAOHhAa2QrjVQZxDq7XMoXQ4UvQBNnTBX1d+I3sseTdAdV+rxu8e5BlpSQ/cKh7qE9CgL
	 +V8DxrCnJG2+Ng8kQmUJLmqxOwk3y4RAOxxHGztjKtZp1C0aELpciS90kCMc8st2b0PIb
	 mIBOQJvjhYPFGqbqREqfU+JYYlAY1iVNovrkpzdbGG12ncBuKznz7+aZlIgH9y7MpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nz4PZh0H;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A196C606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A196C606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nz4PZh0H
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94caa6bc4d1so767059685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492077; x=1799096877; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQpnhrgUSxDms8pnYYCCi3cnFyuV6NYHjW2bRH4lDO8=;
        b=nz4PZh0HitOVO/lOZEj23KhhRomJragVR5Bn+C595FYOTrwH9RjT1CefY+voWofyRE
         mURpwEhV3/VJCw9qaaodwQuRPPffKeN1gR98fw6EXy+9EuDASAMefQb6LxXIpWLFIW7O
         gRhPh/Z+oWO1SNHh6wC/iO8lhqWcil2HdNAe2q/vqBla2a5pYkXxl8RmU/Vof0IfD5IQ
         XmMMFV48Zgifq+KkoDGZKj0dGjZt3FN2sdbcpisqFSa32BkjTKvWlTvPwF9aRz6RAPET
         G2BpGrMZtB8tOFbm2iDICOlKJwwQM6zhde2kNcmNjXuqcqCvNqCXxvh04B9FdfcCQBsp
         EsPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492077; x=1799096877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jQpnhrgUSxDms8pnYYCCi3cnFyuV6NYHjW2bRH4lDO8=;
        b=AdkXIyHDBDYw1kFtjfd9rPtVsOkLLdIoZm0ucUVTP+eQX/voRtwIlb0uFzBgfmtJ3F
         rrGtrDqgCqOSYrUUnxHl7bO+Y10ZbCfNMOBwNm3fjI7bvmbC/BbZx55xy/ZuUjlAe4JA
         1cX0TlcMVIw/vYP3uTObf443ZiHfksEeU7NdPY77OnsO5iAbULua9CK6X587Dz/QlAN9
         2BDgh6zxIDwtC4vLcMOLMMt9U+t7g2DLUIZRIBusdiEx6vv/CHZRhXrLaLebXt/Cs3on
         C62F/BZsiJ+AsjLwumew8+O7GD0hzJdKZrMwcX/kxeFkT6RHxBQXAOkFACcI+1MNi4if
         Pfyg==
X-Gm-Message-State: AB4q+uFi0j3AQB+tg4SY9g3jNRBEFL940rQ7VmbOSi0bsrWPEli+ZIBU
	dPnA3e2whbs2cWdiz7VOSDf+obLZyh2gAx8v63u9tcoF8pfiThmiQfARGV0hgk+P
X-Gm-Gg: AZFdTZeyauvi2g+2gM+AuUE19UjEY9A7JdGuKdhWVtBuO74z8MB39e3H8dGg8x0hOyc
	om+74WnNttHlDYrMg5i8yAO3051dKcY3/90I72nj6ellTRjs4FwKfkweaYL+n4iJx+QknXeKHj4
	Xb5qbX/2NogNEoLZI0E7b73u0iY0Us5lggrekCGuj7lc/ASRfF/Nt78PDbArQrvkAiJXfTDHnG5
	2OvoFRYZg1fMcwFeSZwx+yqO9gt70J+8RHjQ1zjGQdW1GcklCqux63cXHBTw/AB0TnRD62tSRn8
	9aq20/jMDZvClMXWHOT1dFMiDOpfudygr1uEVfzzO45FY7PQ3SeZEf+R6R+UXeZVoQjRCl3bxcF
	9UE1IbgLIKDTVu1F60bnh0pWX8/JU1XAWVEUrf/fU0gwEdWPFbQh+wzqZ+GfDiPmrX+Xj60TlRV
	5dhFiU6SI7hs7Ek/ymJW2acwHIoMjmzux171GAScladUxk0oFJG4+NOXJhBeAgwPEt1lgLlF+9b
	zw0Vf/r/znVXXyTtXNMvYCq5hsGwCUSwuP4yU/1p7YwVlv701pgZghRWezvRpjrHbI7r5A/y4Xf
	VjNQBb726b1wZjiwENV3GnLIeoXRHz2uwrfV3wuJVlpkAaqULA/0cVAAfArvmpOeDHnFTUnyzQX
	xTXmGrmm5cZF9buPFsEVH3NYxBkP9TMlv7GT+OiMUi5ZOK8OrUPkAWp/Zp5L978SkjmAYN9I5PD
	Ugb1zqw76q1Lw7CyquK5VybZMzLVl5E7phMPTnGVroETMwVqYFHh2tUNmpJd+ifE3UErSZ
X-Received: by 2002:a05:620a:5405:10b0:93f:5519:5e87 with SMTP id af79cd13be357-95629264339mr2735277585a.4.1798492076667;
        Mon, 28 Dec 2026 13:07:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 080/423] libselinux: find duplicate literal entries that are not next to each other
Date: Mon, 28 Dec 2026 16:00:31 -0500
Message-ID: <20261228210648.3758819-80-stephen.smalley.work@gmail.com>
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

A file contexts file with two entries for one path and file type is
refused when it is validated, as by setfiles and setfiles -c.  It is
accepted when an entry for another file type of the same path stands
between the two:

    /a  -d  system_u:object_r:first_t:s0
    /a  -l  system_u:object_r:first_t:s0
    /a  -d  system_u:object_r:second_t:s0

setfiles -c exits with status 0 and no message, and a lookup uses one
of the two contexts for the directory.

nodups_spec_node() compares each literal entry with the next one of
the sorted array.  That found every pair while the entries of a path
were sorted by file type.  Since commit 981101939158 ("libselinux:
prioritize local literal fcontext definitions") they are sorted by
input file and no longer by file type, so that two entries of one type
can have others between them.

Compare each entry with all the later entries for the same path.

Reference: ANT-2026-1HINZ0YM
Fixes: 981101939158 ("libselinux: prioritize local literal fcontext definitions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c                |   9 +-
 libselinux/tests/.gitignore                |   1 +
 libselinux/tests/Makefile                  |   7 +-
 libselinux/tests/test_literal_duplicates.c | 113 +++++++++++++++++++++
 4 files changed, 125 insertions(+), 5 deletions(-)
 create mode 100644 libselinux/tests/test_literal_duplicates.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 2b0fe4b41bf9..3021057e8e08 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -111,16 +111,17 @@ static int nodups_spec_node(const struct selabel_handle *rec,
 {
 	int rc = 0;
 
-	if (node->literal_specs_num > 1) {
-		for (uint32_t i = 0; i < node->literal_specs_num - 1; i++) {
+	for (uint32_t i = 0; i < node->literal_specs_num; i++) {
+		for (uint32_t j = i + 1; j < node->literal_specs_num; j++) {
 			const struct literal_spec *node1 =
 				&node->literal_specs[i];
 			const struct literal_spec *node2 =
-				&node->literal_specs[i + 1];
+				&node->literal_specs[j];
 
+			/* Equal paths are contiguous, equal kinds are not */
 			if (strcmp(node1->literal_match,
 				   node2->literal_match) != 0)
-				continue;
+				break;
 
 			if (node1->file_kind != LABEL_FILE_KIND_ALL &&
 			    node2->file_kind != LABEL_FILE_KIND_ALL &&
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 9775cb81d5b7..bae0240cb7b4 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -39,5 +39,6 @@ test-restorecon-digest
 /test-restorecon-openat2
 /test-mutex-init-missing
 /test-restorecon-relabeled
+/test-literal-duplicates
 /test-digest-none
 /test-restorecon-foreign-proc
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 72d1024f55fd..c887b1641c85 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-literal-duplicates
 	./test-restorecon-digest
 	./test-restorecon-stale-digest
 	./test-restorecon-errors
@@ -69,6 +69,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-openat2
 	./test-mutex-init-missing
 	./test-restorecon-relabeled
+	./test-literal-duplicates ../utils/sefcontext_compile
 	./test-digest-none
 	./test-restorecon-foreign-proc
 
@@ -103,6 +104,7 @@ clean:
 	rm -f test-restorecon-openat2
 	rm -f test-mutex-init-missing
 	rm -f test-restorecon-relabeled
+	rm -f test-literal-duplicates
 	rm -f test-digest-none
 	rm -f test-restorecon-foreign-proc
 
@@ -223,6 +225,9 @@ test-mutex-init-missing: test_mutex_init_missing.c ../src/libselinux.a
 test-restorecon-relabeled: test_restorecon_relabeled.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
+test-literal-duplicates: test_literal_duplicates.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_literal_duplicates.c b/libselinux/tests/test_literal_duplicates.c
new file mode 100644
index 000000000000..632edbeabbd4
--- /dev/null
+++ b/libselinux/tests/test_literal_duplicates.c
@@ -0,0 +1,113 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#define FIRST " system_u:object_r:first_t:s0\n"
+#define SECOND " system_u:object_r:second_t:s0\n"
+
+static const struct {
+	const char *input[2];
+	bool reject;
+} cases[] = {
+	/* One path and kind twice, next to each other or with others between */
+	{ { "/a -d" FIRST "/a -d" SECOND "/a -l" FIRST }, true },
+	{ { "/a -d" FIRST "/a -l" FIRST "/a -d" SECOND }, true },
+	{ { "/a -d" FIRST "/a -l" FIRST "/a -d" FIRST }, true },
+	{ { "/a -d" FIRST "/a -l" FIRST "/a --" FIRST "/a -d" SECOND }, true },
+	{ { "/a --" FIRST "/a -d" FIRST "/a -l" FIRST "/a -d" SECOND }, true },
+	{ { "/a -d" FIRST "/b -d" FIRST "/a -l" FIRST "/a -d" SECOND }, true },
+	{ { "/x/a -d" FIRST "/x/a -l" FIRST "/x/a -d" SECOND }, true },
+	{ { "/a-b -d" FIRST "/a-b -l" FIRST "/a\\-b -d" SECOND }, true },
+	/* Two inputs, one of which conflicts with itself */
+	{ { "/a -d" FIRST "/a -l" FIRST "/a -d" SECOND, "/a -d" FIRST }, true },
+	{ { "/a -d" FIRST, "/a -d" FIRST "/a -l" FIRST "/a -d" SECOND }, true },
+	/* Different kinds, different paths, and a later input overriding */
+	{ { "/a -d" FIRST "/a -l" SECOND "/a --" FIRST }, false },
+	{ { "/a -d" FIRST "/a -l" FIRST "/b -d" SECOND }, false },
+	{ { "/a -d" FIRST "/a -l" FIRST, "/a -d" SECOND "/a -l" SECOND },
+	  false },
+};
+
+static const char *compiler;
+static char paths[2][256], bins[2][256];
+
+static int validate(char **ctx)
+{
+	assert(ctx && *ctx);
+	return 0;
+}
+
+static void put(const char *path, const char *text, bool binary)
+{
+	FILE *fp = fopen(path, "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+	if (binary) {
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			execl(compiler, compiler, path, NULL);
+			_exit(127);
+		}
+		int status;
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		/* Leave only the compiled file to be loaded */
+		assert(unlink(path) == 0);
+	}
+}
+
+static void check(unsigned n, bool binary)
+{
+	const char *const *input = cases[n].input;
+	struct selinux_opt opts[] = {
+		{ SELABEL_OPT_PATH, paths[0] },
+		{ SELABEL_OPT_PATH, input[1] ? paths[1] : NULL },
+		{ SELABEL_OPT_VALIDATE, "1" },
+	};
+
+	for (unsigned i = 0; i < 2 && input[i]; i++)
+		put(paths[i], input[i], binary);
+
+	errno = 0;
+	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, opts, 3);
+	assert(!h == cases[n].reject);
+	if (h)
+		selabel_close(h);
+	else
+		assert(errno == EINVAL);
+
+	for (unsigned i = 0; i < 2 && input[i]; i++)
+		assert(unlink(binary ? bins[i] : paths[i]) == 0);
+}
+
+int main(int argc, char **argv)
+{
+	const unsigned count = sizeof(cases) / sizeof(cases[0]);
+	char dir[] = "/tmp/selinux-literal-dups-XXXXXX";
+	union selinux_callback cb = { .func_validate = validate };
+
+	assert(argc == 2);
+	compiler = argv[1];
+	assert(mkdtemp(dir));
+	for (unsigned i = 0; i < 2; i++) {
+		snprintf(paths[i], sizeof(paths[i]), "%s/fc%u", dir, i);
+		snprintf(bins[i], sizeof(bins[i]), "%s/fc%u.bin", dir, i);
+	}
+	selinux_set_callback(SELINUX_CB_VALIDATE, cb);
+
+	for (unsigned n = 0; n < count; n++) {
+		check(n, false);
+		check(n, true);
+	}
+
+	assert(rmdir(dir) == 0);
+	printf("literal-duplicates: %u cases passed\n", 2 * count);
+	return 0;
+}
-- 
2.56.1

