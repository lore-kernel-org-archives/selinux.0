Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276848;
	b=fTq+7NvkgzPEs8GIEAXvPG6zk3iQeIDGp3FipnNG8t4qYpwAMDbeuBNBgIfC1Xsm1MgE
	 9axiGycCUP6OTbgiCIRWKwTflkGlntRvleRBl1xqHa4P3Km3dS2wUt0ueexxR++/lC1x4
	 zt9gHovGfdLqdbzFqGJxUnMaDLiu8grnHo5gDWq07iwGn5dt5wsRW9IVmAmzniiWosPQw
	 zJrp046fLPDjgirMg+RDJU5dfShY7t2Fy/ykHJMD2sRbiDoZPTwv/QPAHsJ1nUMnWwWew
	 rV8TfvuoO9OUzYJV57rt5vKQM1ptz+7km6TfeEicYXTbgrH4WVkYEWrIQFQHZ8l1W4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DcVR1r2O/GvratBzTAG/j2gaenlHlrYjSaszcYJ/f+Y=;
	b=Ik+2noSc3hisN3/uX6+CqPJnculJ+0NbrISVCKpxyIGPLzlXH2uJZ2Y75eIA8YLMXdVU
	 lPO8pc0jdLEmElc0Vd4YZKeXB4ix6r6p2snLLmc8xoOUA+WZXtmFizou4bPdyRXEUJqSk
	 JIHzglech/LCbmRKS5jmp8vdg4ep5S0AoBpIRI/Mcfv0hDEJK5d7ulbIBBE1roAuqqx7i
	 twUGR92KZiUjwHIthnhIijv7GjY1UDctE+bkIRHYR8CV0D/kSdeFA8tBpxq/TOtuuZgOZ
	 GUgScqVrCcDbsLjy7M7Q57TNJxDbISzPUd5qpgOCw5VQIKn3U5ruUfNvYIWQutLp5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4HzXTW3;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4765B606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4765B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4HzXTW3
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-537548b811aso25123161cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276847; x=1797881647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DcVR1r2O/GvratBzTAG/j2gaenlHlrYjSaszcYJ/f+Y=;
        b=L4HzXTW3kB8gPM5wQk1nhtKeeIHzi+kYz6QTBCMzhGg5v/iJ1lqEsO4sK7P83k3YkK
         K/nneskzUCgYaHjBjdXz+CbnH7A/HejyVgFTUn/5BvJDaNLqgdI22BgWxyopDHIuoCsS
         8vs5u5B405JeDV9M/7KHBujVgSlDPkTxfr0m36q6Lf+OsPy2MTF3XtjHsWHd/X33JXrI
         Aover+Uc+MhWWGitHtvqXM5uwA2pZuMVwxHhRBv87+Ww/bwZjfdhvqc9O46XJEuPRx4/
         lRhuPVCiD+drSsXJUPQ42POx7q0hU9u6NKQ7zCr44NQ2jj23i9y9Ytlb2KY+Bg8fLoRk
         arHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276847; x=1797881647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DcVR1r2O/GvratBzTAG/j2gaenlHlrYjSaszcYJ/f+Y=;
        b=p8Kyh2kevubYMO/lG+BmLYN8jEualk+1VFselR2BwU9yQ+/NDXEd69SAdH4oV4W7hr
         IH+Mi8Fmy3lp27lVXGF4WFRwhNpx1OnLOlu2j9D3dSidxAvus8E1cfmLAUHYWcXj8DEt
         KvhRarPGMvxoSQBlKkPtwW8WYRt/VUhpVRK7MXnZ8m+mQ/5nCRXVdTpqndjav+l3tZlH
         /76XJ5PdBtpOU3H/R14aL5ZgobKQtgPkc4zKxU1ca8L1Y9Bvc0kK4rpWpE6C/xzfghSc
         Tf0SocNXcyiN1vbu5GAKaetRW6DtuZZNfj6Q8nJ3tPXBojqAzVSr1JjOPdvdSqr01apL
         cSjw==
X-Gm-Message-State: APuU4Z88XTMMnIfBcILHCod0FrQHvNeJnD8IrxGqrxvWdPt7QNaiEL7/
	YwU75Gij2cs8e+GkNqodkgT4G/wf0+q9EpUVCQZXYWxdOKamGWXxUfgdcZELlTIV
X-Gm-Gg: AZFdTZeW9kn70toniTmi8IbRuWm6zrH71SfCHCNzAiyWLxxI5EAJ1SlCAXomUKMOHJw
	nIPq0N8ukqUnDjavOzkd/1l63JMbmuTC9cExA49+eO0qy4tkoJQnhIDO3rToRCWx0Z8ffKAOyi+
	Dhxd+/r1J8NZnsDdfBmJsV8Pr/1uTR24awiSVEkY+Dcv/+92P9oi7IwJKezqSxjwyGOnntMAAxO
	5bdEgq2nJalEnlLUuBoND//jPEEPpmwx3jwNJ2OCEuF2ynrB+3ipSebQy3aCqhIbCVL1xRPXOpa
	zh2EAB/1bgnflPgT8bkmbHc2ZrdHT3XLC0CtW8q9WMDnjH+UUmDVueRxnCITfhNuSaE3obGMmyI
	HGODn/X3QFBoxMND0T5LAZHnOejHRqgAtJfy3IeKTCAEzv6wHHRIBoOaOhVh08mIxy0LoAshkwb
	cg/g+FoFJHaiE74S/+8Miv2kTZ9OO4YwVZFdgdjdITwxWUhqLDZUvZkOSs0lSyFKvH9A/zagkm7
	Pu2X/eFvOq+RHaUMuZoJGJ7+KXMnZzcibuH/RtitanHyOwGUYMP6L7VvMuSLCg2z7cop3vxw/l3
	N8Dp8w1CaxQh/4zdL2Ui55PI2xfI5dLBhWhx8bEUPHl4Bt5ymk9F18zNzCQNVWlZHAnY3kAJsZB
	jc1d1RqnrIVTR2Ted27zcJ3/EZPHdnyC6fG/PohsnoSf7hOHFwqWkB7pds145thF3apyf/lmqf0
	+zSHqsgwqZSvsM0p23mu/ipKUptht3mXp8qf03jWKgRZmNEFJBadcdtJTkttcOohVEuc7n1t9kH
	E1V8kyi3Fwc81ph2A==
X-Received: by 2002:a05:622a:a8d4:20b0:560:2aa9:f7dd with SMTP id d75a77b69052e-5602aa9fb76mr23438891cf.37.1797276847103;
        Mon, 14 Dec 2026 11:34:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 31/33] libselinux: let a later entry override a matching <<none>> regex
Date: Mon, 14 Dec 2026 14:32:50 -0500
Message-ID: <20261214193253.234257-31-stephen.smalley.work@gmail.com>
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

The last matching file-context entry wins, and lookup_check_node()
keeps that rule across the spec tree: it walks from the deepest node up
to the root, keeps a regex match from a child node, and lets a later
(inputno, lineno) entry of a parent node replace it. A matching
<<none>> regex entry instead fails the lookup with ENOENT at once, so
the parent nodes are never searched. With

    /mnt/[^/]*/.*   <<none>>                              (file_contexts)
    /mnt(/.*)?      system_u:object_r:samba_share_t:s0    (file_contexts.local)

the first entry is stored in the "mnt" node and the second in the root
node, and selabel_lookup() of /mnt/share/report.txt fails with ENOENT
instead of returning samba_share_t. restorecon and setfiles then leave
the file alone. 3.7 and earlier return samba_share_t.

For a single lookup, keep a <<none>> regex match as the match so far
like any other, and fail with ENOENT only if it is still the last
matching entry after the walk. Partial lookups, the lookups that
collect all matches, and literal entries are unchanged.

Add test_none_precedence to "make -C libselinux test". It checks text
and compiled file contexts, entries in one file and in .local, three
nested nodes, and selabel_lookup() as well as
selabel_lookup_best_match().

Reference: ANT-2026-Y6FX2W9V
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c             |  17 ++-
 libselinux/tests/.gitignore             |   1 +
 libselinux/tests/Makefile               |   7 +-
 libselinux/tests/test_none_precedence.c | 142 ++++++++++++++++++++++++
 4 files changed, 164 insertions(+), 3 deletions(-)
 create mode 100644 libselinux/tests/test_none_precedence.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 52f65dd0fc23..5c506aba77ac 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -2250,7 +2250,13 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 					if (partial)
 						continue;
 
-					goto fail;
+					/*
+					 * A single lookup keeps it as the
+					 * match so far: a later entry in a
+					 * parent node still overrides it.
+					 */
+					if (find_all)
+						goto fail;
 				}
 
 				if (child_regex_match) {
@@ -2299,8 +2305,15 @@ parent_node:
 		continue;
 	}
 
-	if (child_regex_match)
+	if (child_regex_match) {
+		/* <<none>> is the last matching entry */
+		if (strcmp(child_regex_match->lr->ctx_raw, "<<none>>") == 0) {
+			errno = ENOENT;
+			goto fail;
+		}
+
 		return child_regex_match;
+	}
 
 	if (!result)
 		errno = ENOENT;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index eff067d18466..3b56d2355c89 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -26,3 +26,4 @@ test-restorecon-digest
 /test-class-lookup-failure
 /test-restorecon-customizable
 /test-seuser-group-lookup
+/test-none-precedence
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 36282541dbc3..1e62be68f5b3 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence
 	./test-restorecon-digest
 	./test-restorecon-errors
 	./test-restorecon-errno
@@ -56,6 +56,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-class-lookup-failure
 	./test-restorecon-customizable
 	./test-seuser-group-lookup
+	./test-none-precedence ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -75,6 +76,7 @@ clean:
 	rm -f test-class-lookup-failure
 	rm -f test-restorecon-customizable
 	rm -f test-seuser-group-lookup
+	rm -f test-none-precedence
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -146,3 +148,6 @@ test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 
 test-seuser-group-lookup: test_seuser_group_lookup.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=getpwnam_r,--wrap=getgrnam_r,--wrap=getgrouplist,--wrap=malloc,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
+
+test-none-precedence: test_none_precedence.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_none_precedence.c b/libselinux/tests/test_none_precedence.c
new file mode 100644
index 000000000000..d076d2ff9010
--- /dev/null
+++ b/libselinux/tests/test_none_precedence.c
@@ -0,0 +1,142 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <errno.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#define KEY "/mnt/share/report"
+
+#define NONE "<<none>>"
+#define DEFAULT "system_u:object_r:default_t:s0"
+#define REMOVABLE "system_u:object_r:removable_t:s0"
+#define PUBLIC "system_u:object_r:public_content_t:s0"
+#define SHARE "system_u:object_r:samba_share_t:s0"
+
+/* Regex entries matching KEY in the nodes "mnt/share", "mnt" and the root. */
+#define DEEP(ctx) "/mnt/share/.* " ctx "\n"
+#define MID(ctx) "/mnt/[^/]*/.* " ctx "\n"
+#define ROOT(ctx) "/mnt(/.*)? " ctx "\n"
+#define ANY(ctx) "/.* " ctx "\n"
+#define LITERAL(ctx) KEY " " ctx "\n"
+
+static const char *compiler;
+static char paths[2][256];
+static unsigned cases;
+
+static void put(unsigned index, const char *text, unsigned binary)
+{
+	FILE *fp = fopen(paths[index], "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+	if (binary) {
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			execl(compiler, compiler, paths[index], NULL);
+			_exit(127);
+		}
+		int status;
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		/* Force compiled-only loading rather than mtime-based selection. */
+		assert(unlink(paths[index]) == 0);
+	}
+}
+
+static void clear(void)
+{
+	for (unsigned i = 0; i < 2; i++) {
+		char bin[sizeof(paths) + sizeof(".bin")];
+		snprintf(bin, sizeof(bin), "%s.bin", paths[i]);
+		assert(unlink(paths[i]) == 0 || errno == ENOENT);
+		assert(unlink(bin) == 0 || errno == ENOENT);
+	}
+}
+
+/* The last matching entry decides; @expected is NULL if that is <<none>>. */
+static void check(const char *base, const char *local, const char *expected)
+{
+	const char *aliases[] = { "/no/such/alias", NULL };
+
+	for (unsigned binary = 0; binary < 2; binary++) {
+		struct selinux_opt opts[] = { { SELABEL_OPT_PATH, paths[0] } };
+		struct selabel_handle *h;
+
+		clear();
+		put(0, base, binary);
+		if (local)
+			put(1, local, binary);
+		h = selabel_open(SELABEL_CTX_FILE, opts, 1);
+		assert(h);
+
+		for (unsigned best = 0; best < 2; best++) {
+			char *context = NULL;
+			int rc;
+
+			errno = 0;
+			if (best)
+				rc = selabel_lookup_best_match_raw(
+					h, &context, KEY, aliases, S_IFREG);
+			else
+				rc = selabel_lookup_raw(h, &context, KEY,
+							S_IFREG);
+			if (expected) {
+				assert(rc == 0);
+				assert(strcmp(context, expected) == 0);
+				freecon(context);
+			} else {
+				assert(rc < 0 && errno == ENOENT);
+				assert(!context);
+			}
+			cases++;
+		}
+
+		selabel_close(h);
+	}
+}
+
+int main(int argc, char **argv)
+{
+	assert(argc == 2);
+	compiler = argv[1];
+	char dir[] = "/tmp/selinux-none-precedence-XXXXXX";
+	assert(mkdtemp(dir));
+	snprintf(paths[0], sizeof(paths[0]), "%s/contexts", dir);
+	snprintf(paths[1], sizeof(paths[1]), "%s/contexts.local", dir);
+
+	/* A later entry in a parent node overrides an earlier <<none>>. */
+	check(ANY(DEFAULT) MID(NONE), ROOT(SHARE), SHARE);
+	check(MID(NONE) ROOT(SHARE), NULL, SHARE);
+	check(DEEP(NONE) MID(REMOVABLE), NULL, REMOVABLE);
+	check(DEEP(PUBLIC) MID(NONE), ROOT(SHARE), SHARE);
+	check(DEEP(NONE) MID(NONE) ROOT(SHARE), NULL, SHARE);
+
+	/* An earlier entry in a parent node does not. */
+	check(ROOT(SHARE) MID(NONE), NULL, NULL);
+	check(ROOT(SHARE), MID(NONE), NULL);
+	check(MID(REMOVABLE) DEEP(NONE), NULL, NULL);
+	check(ROOT(SHARE) DEEP(PUBLIC), MID(NONE), NULL);
+	check(ROOT(NONE) MID(NONE), NULL, NULL);
+
+	/* A later <<none>> in a parent node overrides earlier entries. */
+	check(MID(REMOVABLE) ROOT(NONE), NULL, NULL);
+	check(DEEP(PUBLIC) MID(NONE) ROOT(NONE), NULL, NULL);
+
+	/* An overridden <<none>> does not hide the entries following it. */
+	check(ROOT(SHARE) MID(NONE) DEEP(PUBLIC), NULL, PUBLIC);
+	check(MID(NONE) ROOT(SHARE), DEEP(PUBLIC), PUBLIC);
+
+	/* A literal entry still takes precedence over all regex entries. */
+	check(LITERAL(NONE), ROOT(SHARE), NULL);
+	check(MID(NONE) LITERAL(PUBLIC), ROOT(SHARE), PUBLIC);
+
+	clear();
+	assert(rmdir(dir) == 0);
+	printf("none-precedence: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

