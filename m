Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492075;
	b=BFCFvkXTcY9rL8sfTuTfNfAi5rbzzDa8n6xG5XHRP/hfLwt6WQZDoqaXWAO1eQgtif0n
	 Jb7+u1Xaa03yXlunl4hoNC7X1xp/l4m2XmJ1RvfMKqbAXeFoi2nJgVHVXfAUABPdN976z
	 LpreCaqwIq9qsK/g2L2r0Yd9Py4DwkqVfiD8UqTY1KtTQHR0ipUY7LxYzZYUg55i9LuDb
	 WVplkh+ZOE0smPvn62O+XfYOsOH8A66SyPx1byT9TWonB22fNPgiBrIIHbBi+v017KCYm
	 V4AAdvdcRL/DT6NyxS6/VhcTst53rfsn8ls5FVuuUfPrF2rhFYwMxTclQF9MO6ACk9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=weqJ9W12ZxEtU1QkmX3k2kxr2AJB17zZWmU5eOA3qAw=;
	b=Yq2SuHuKxmMRb4OZfOPdUCxkVmgXjoCSiIrqm/+Dx3D2rmojs/wSjEpBp+C0OTX2oO9T
	 TFOw3NiXoFd2nFne4ENyNEupsphSi+Sj4cDjwsD+rt6my4YxponfvsoatMS7pSmZ8GKLH
	 ZKKqE/iXK6xcaGviCP+X7pWjsnNaoqNwwFQ+CRIBop+4IaIABTAQCpGyBqVpb4LMun6us
	 Fuc1KWhOtM1JbHJXKZlhGP/rOemmPxFgorbitt+zCy8WX1PspqnPYmtEHK26NbvN+aB1r
	 iWJm5bNwrNawoubWwIOs/GlB0p23GVnJyW/LHqeBN/P3XAG0CHk8DD17/1byVjDf7ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rM+xJWZC;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05D1606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05D1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rM+xJWZC
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952863b7614so887672385a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492074; x=1799096874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=weqJ9W12ZxEtU1QkmX3k2kxr2AJB17zZWmU5eOA3qAw=;
        b=rM+xJWZCmseAoI8xQjKaZjAzPr911TDoTGIhTVUmtIhcRpzEFMqH0bd7kfR4sbV9lG
         VVQYjrVE6XhZrXPVhUc9bQp9zhFhNpWX8iMTjz3VTKkBWfEXjhHIaMEBfJ8O5e3sASzs
         0xadm7JuTkpuwu/pSifewRoUGBBVNV4P8pLmh9HQ/9s80QEZl53bOD19hlfzVoELRn50
         hiNfVyqIZ2JAP1Wr/j/rQ0PptrhzHREp/rNtPjHYfbMWI3wcL1cJ4yy0235gFW8TVaNJ
         Gc2q11Z5HUYL/VqvH7z9/YKch60bNhXj8kxD2Zsy/ywRuuSOZgbRsEfEkxTy/fmoHWCX
         NgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492074; x=1799096874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=weqJ9W12ZxEtU1QkmX3k2kxr2AJB17zZWmU5eOA3qAw=;
        b=Klpy/rU1yOkrd09Fnh8EXck2uiE8GTCzl9d23/eR66SwVnaCG4CkTOLpJfv0wUQQsG
         3mBSDbH5+0Fs85w+M+WXJyZ5/0yScjK9OI+/salCR8kWwyBcZGVRzspiObrNuMCAGb9a
         J1kwmsu3L5heUPGsuvCmgvmYwFEpWbcgxOob7cqKY8UniJKhnAYoUgIRVXon2d9odx0o
         5uQUmyG1MTkipgLoKkqwDUe2HGc24+zgFJ8RLBLKSefCoMCouZ4RLQFYKz/pMLMyMkaq
         x6urtq6kG9pmnWLiSBl8e/TrIVkRgsVmyKJ+D6B5UZOhury6sIcG3aJ3dCu1uhfdXTxW
         EF4A==
X-Gm-Message-State: AB4q+uGFnBj+vi5unJ/3Jx8G7DT7sJ6Ka/zJsfErBzEVnV3HTNpp6zEk
	FqHmjq+1HLh8OOImw9uQq7MReojVqUmERYyTSe7EwAcAQvp6DL/wlIgUnCIgM8Ui
X-Gm-Gg: AZFdTZetFaeGuYxdo3OO/lFGxRw8IwRZt8IDA05upzbsVYlYr1bhRiOy3S9fz/Icd+0
	+pp2dhqz+YD6hqcdtklk3/fNs36iOHMVswreQS93XAlk0wlWhhXELAXalV+Zwfeg3LXLTSAuUYW
	AjCq5+FeOuCKYHgM/H3fP8JRZucElTDigMyoa00qs/9yPwN0ST9Ui18/Bby62Hb1Vy+HQE7Ef/C
	bI0zOdU2T5iIFx+myyXUxBIfLHF4l4DL18ZkYjmGxpjLF9jmiObyas6MYKDZqnyMesTvt2iu0R4
	nsMS7nWh1QQKI1d8tl7XZflPM20uHtcTI+SnZWQ8FmomslFeujA2gpMwahkG8+3X7lxtrcGj9r+
	7Tvg86SAzw0AJa9EnQ767b3g1VA7URYFi5j1mLXyBqOj+SA6ycv5nFn8cRqg95U3N90InJO9aAC
	dVYkueqFVGBLZWdBRAkPncWyfL2nTquGP98qyBaSkTmQBTIWW6Qv2eYu1Hpl2QjQBPaGMv4dgps
	h11fabjlyd5g1mxPwhfrJu2/oHTkQ3vdx0binXzvcJjozIaOEdWia+fHKqx+7UYolErxM5zPgKV
	fLWDmaxIHuEQLyQPQoxyXJPpUuGhUFu57npaA52EDU8Erymw93l9woHu48EXCVyE2st4G9AMm8x
	BFDIPhbj2fCl4RSdEDmeD0NfZu4y4xONS/KRn/RwRLip/v4GKbuIlYLUZDlNXfaoRw9rDgipLXx
	6iGGjFVPBLNQsN36UNYbJ12oJpWj6xYxji7pNae1INmrbUdtPI+AlNeWszGRl+7REYcOuE
X-Received: by 2002:a05:620a:460a:b0:949:721a:184e with SMTP id af79cd13be357-9562ba39291mr4002308785a.36.1798492074010;
        Mon, 28 Dec 2026 13:07:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 075/423] libselinux: selinux_restorecon: reset the count of relabeled files
Date: Mon, 28 Dec 2026 16:00:26 -0500
Message-ID: <20261228210648.3758819-75-stephen.smalley.work@gmail.com>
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

selinux_restorecon_get_relabeled_files() returns the count of the call
before the last one when the last call returned early, as it does for a
path that does not exist with SELINUX_RESTORECON_IGNORE_NOENTRY: the
count is stored at the end of a call only.

Reset it at the start of a call, where the count of skipped errors is
reset since commit d7d0eda44264 ("libselinux: publish restorecon error
counts on every successful call").

Reference: ANT-2026-6N3RE3WK
Fixes: f6e525083877 ("restorecon: Add option to count relabeled files")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c          |   1 +
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   7 +-
 libselinux/tests/test_restorecon_relabeled.c | 141 +++++++++++++++++++
 4 files changed, 149 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_restorecon_relabeled.c

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index d4165ddd0d66..8b24ffb67f64 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1705,6 +1705,7 @@ static int selinux_restorecon_common(const char *pathname_orig,
 	fc_count = 0;
 	progress_total = 0;
 	skipped_errors = 0;
+	relabeled_files = 0;
 
 	if (state.flags.verbose && state.flags.progress)
 		state.flags.verbose = false;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index cf7e6426b4da..7ac937f9f2cd 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -37,5 +37,6 @@ test-restorecon-digest
 /test-default-lookup-error
 /test-restorecon-openat2
 /test-mutex-init-missing
+/test-restorecon-relabeled
 /test-digest-none
 /test-restorecon-foreign-proc
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index bfd22ac53184..b2b4823cfd63 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2 test-mutex-init-missing
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled
 	./test-restorecon-digest
 	./test-restorecon-stale-digest
 	./test-restorecon-errors
@@ -67,6 +67,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-default-lookup-error ../utils/sefcontext_compile
 	./test-restorecon-openat2
 	./test-mutex-init-missing
+	./test-restorecon-relabeled
 	./test-digest-none
 	./test-restorecon-foreign-proc
 
@@ -99,6 +100,7 @@ clean:
 	rm -f test-label-read-error
 	rm -f test-restorecon-openat2
 	rm -f test-mutex-init-missing
+	rm -f test-restorecon-relabeled
 	rm -f test-digest-none
 	rm -f test-restorecon-foreign-proc
 
@@ -213,6 +215,9 @@ test-restorecon-openat2: test_restorecon_openat2.c ../src/libselinux.a
 test-mutex-init-missing: test_mutex_init_missing.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_lock,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw $(PCRE_LDLIBS) -ldl -pthread
 
+test-restorecon-relabeled: test_restorecon_relabeled.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_relabeled.c b/libselinux/tests/test_restorecon_relabeled.c
new file mode 100644
index 000000000000..684f48ba07df
--- /dev/null
+++ b/libselinux/tests/test_restorecon_relabeled.c
@@ -0,0 +1,141 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/restorecon.h>
+
+int __wrap_getfilecon_raw(const char *path, char **context);
+int __wrap_lgetfilecon_raw(const char *path, char **context);
+int __wrap_setfilecon_raw(const char *path, const char *context);
+int __wrap_lsetfilecon_raw(const char *path, const char *context);
+
+/* Every file is unlabeled, so every file visited is relabeled. */
+int __wrap_getfilecon_raw(const char *path, char **context)
+{
+	(void)path;
+	*context = NULL;
+	errno = ENODATA;
+	return -1;
+}
+
+int __wrap_lgetfilecon_raw(const char *path, char **context)
+{
+	return __wrap_getfilecon_raw(path, context);
+}
+
+int __wrap_setfilecon_raw(const char *path, const char *context)
+{
+	(void)path;
+	(void)context;
+	return 0;
+}
+
+int __wrap_lsetfilecon_raw(const char *path, const char *context)
+{
+	return __wrap_setfilecon_raw(path, context);
+}
+
+enum test_case {
+	SUCCESSIVE_FILE,
+	RECURSIVE_DIRECTORY,
+	MISSING_FILE,
+	MISSING_REALPATH_FILE,
+	MISSING_REALPATH_PARENT,
+	CASE_COUNT
+};
+
+static void run_case(size_t threads, enum test_case test)
+{
+	char root[] = "/tmp/restorecon-relabeled-XXXXXX";
+	char file[256], fc[256], missing[256], missing_parent[256];
+	unsigned int flags = SELINUX_RESTORECON_IGNORE_MOUNTS |
+			     SELINUX_RESTORECON_SET_SPECFILE_CTX |
+			     SELINUX_RESTORECON_SKIP_DIGEST |
+			     SELINUX_RESTORECON_COUNT_RELABELED;
+	unsigned long expected = 0;
+	const char *path = file;
+
+	alarm(15);
+	assert(mkdtemp(root));
+	assert(snprintf(file, sizeof(file), "%s/child", root) > 0);
+	assert(snprintf(fc, sizeof(fc), "%s.fc", root) > 0);
+	assert(snprintf(missing, sizeof(missing), "%s/missing", root) > 0);
+	assert(snprintf(missing_parent, sizeof(missing_parent),
+			"%s/missing/child", root) > 0);
+	int fd = open(file, O_CREAT | O_EXCL | O_WRONLY, 0600);
+	assert(fd >= 0 && close(fd) == 0);
+	FILE *fp = fopen(fc, "w");
+	assert(fp);
+	assert(fprintf(fp, "%s(/.*)? system_u:object_r:test_t:s0\n", root) > 0);
+	assert(fclose(fp) == 0);
+	struct selinux_opt option = { SELABEL_OPT_PATH, fc };
+	struct selabel_handle *handle =
+		selabel_open(SELABEL_CTX_FILE, &option, 1);
+	assert(handle);
+	selinux_restorecon_set_sehandle(handle);
+
+	/* Seed a nonzero count that the call under test must not keep. */
+	assert(selinux_restorecon(file, flags) == 0);
+	assert(selinux_restorecon_get_relabeled_files() == 1);
+
+	switch (test) {
+	case SUCCESSIVE_FILE:
+		expected = 1;
+		break;
+	case RECURSIVE_DIRECTORY:
+		path = root;
+		flags |= SELINUX_RESTORECON_RECURSE;
+		expected = 2;
+		break;
+	case MISSING_REALPATH_PARENT:
+		path = missing_parent;
+		flags |= SELINUX_RESTORECON_REALPATH;
+		flags |= SELINUX_RESTORECON_IGNORE_NOENTRY;
+		break;
+	case MISSING_REALPATH_FILE:
+		flags |= SELINUX_RESTORECON_REALPATH;
+		/* fall through */
+	case MISSING_FILE:
+		path = missing;
+		flags |= SELINUX_RESTORECON_IGNORE_NOENTRY;
+		break;
+	case CASE_COUNT:
+		abort();
+	}
+	int rc = threads == 1 ?
+			 selinux_restorecon(path, flags) :
+			 selinux_restorecon_parallel(path, flags, threads);
+	assert(rc == 0);
+	assert(selinux_restorecon_get_relabeled_files() == expected);
+	assert(unlink(file) == 0 && rmdir(root) == 0 && unlink(fc) == 0);
+	selinux_restorecon_set_sehandle(NULL);
+}
+
+int main(void)
+{
+	const size_t threads[] = { 1, 2 };
+	unsigned int cases = 0;
+	for (size_t i = 0; i < sizeof(threads) / sizeof(threads[0]); i++) {
+		for (int test = 0; test < CASE_COUNT; test++) {
+			pid_t pid = fork();
+			int status;
+			assert(pid >= 0);
+			if (!pid) {
+				run_case(threads[i], test);
+				_exit(0);
+			}
+			assert(waitpid(pid, &status, 0) == pid);
+			assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+			cases++;
+		}
+	}
+	printf("Restorecon relabeled counts: %u cases passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

