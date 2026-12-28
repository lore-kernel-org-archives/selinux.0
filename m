Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492077;
	b=iUnlkO2TQOsx398161jkmMtqubbBdgQ6Y2h4K4/F7kgbD/x9k/01yrgGFKQoAO5v85lg
	 ASbzkZ+MhLWz67ko6pDeo2voHN0R64O/of+c8Shb4kt+yRFmVFKBMAY2EIXwy4Xx5EeaO
	 e9u9igy2S7QMZs6E7D0677dFNhzOxsWazKZL+21HCHBeojEkXMW/6sL3eYwU3voIM/FM+
	 fazemLFzdTmgE1MhyUzawD7MLfxR2NbenXU06LW0rH+UcPMBJkiVgEqGvX7lGasxpt37F
	 WOLfS9byN2uqB416nVhmNsA3p8G8YaluWaekbkpB27EdeA0d6iYE8KMeMYSSBrqd1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ahdg1twH+eOeJ8+cuo0py66jSIICdB65YNJ0PndE/2g=;
	b=m/QJULfIQc51hKf1kN3899GleHmPdivy3WEGVSfgal/Z3EB3cRRp4aMqDki0AUUHrXth
	 gKnzgBtcXJ/Eajva2DTRyrK+/tS3LPprXWtgI6+YGO70cSPmN2yYVSRCWTYIkBdGlSZ/a
	 xljYro841w4DOvQ/9KZLu2vuuCDTPIKWjVpwoJJm1UvKOxmUP6CVZbwWiKVJ/TnAI/iG9
	 u5MA9E/4MMToaCIkxHRA2eh8t9eQadxzS3qoAWkM7qKj3FaVZ/NDYBs0AJqA3gXbtHwP2
	 9nsFtvu4K4BLw4kUqNCNyDZ/FKuno6tWF3QYiWGt5RSjn1lLsLdLbgRXw7FFobHF5VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4kVLrPe;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABACE606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABACE606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q4kVLrPe
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-9524f0aecfdso711596185a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492076; x=1799096876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ahdg1twH+eOeJ8+cuo0py66jSIICdB65YNJ0PndE/2g=;
        b=q4kVLrPeB3Nh7/u+Dc2cqHaSSkGdxg7nCPTkXJrTthckqdnR8Por9uLlaXNjVSDNx5
         4DAULAIW9fuggp6FprhXNVuTUgMtWdhXBQLp+9Ve4nPMp6ifLF8FbW5WkDuRtbkFxH2z
         KmwNaEQ+HmOQUNK6NZBIgUpjGmW8rKUbV5ZB2f3p3gFQl+gLSMnK58pO72d8CiyaV7vj
         Isnd0CI3+Hp9vVFokt7ZCcysNIz4pwLeVvVTSofxfwBa9xw7ftIh1PalTRPMmDR1rbhB
         L8ejhSj1SJLBV5QltWiaXKUj6boqHo8xqaRJvWryRfVh/XNqdaLsaJO6ljCi4h2dACNt
         6JLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492076; x=1799096876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ahdg1twH+eOeJ8+cuo0py66jSIICdB65YNJ0PndE/2g=;
        b=Exnkszhrdusbl826oOGkSPr0HK01sHA3bYoaqqC0EG7hFrlM6aWyGddAbo6dwTDqNs
         DjKT1ORSl+HhoUYkqcZrX2FUy7mczt3uj1Dn2tubXFrJg8Zyk/MtyMsux0A2t9ou8MhK
         u9FDOfrexgLnWkTgKW/5j5uAxC8ML4Y8V+4UU/hxhxpGdd/dqGj916rRvnDqH8UX32S2
         DQy453TsbrMg5gYdERHOgZbXE6abDrl8rtiJlYmHNnNBtOz5D7Gt87OcWSjq+9jw7Jrt
         KHFs2zIFOwwT2N+KZgrhzJAz2sj8K4Cu6I7ngZk4Q4UfiZ48AHA4SBm/DrgYCzT67IMN
         INcw==
X-Gm-Message-State: AB4q+uH8pFVnF8AfTnHCHKvuMvkWyM/MfFmzedZ784fMtbfwF8JJS7BY
	GJH7R+Pbn1uQ0bL7+CoCBBksD2G9mDmYmVVGJOkg70Uo62xicgV1X1BlaD/adbTu
X-Gm-Gg: AZFdTZe/F/UnDSCMr8xyQ1s4rzkevuXm6RBs17vxWfYX6f5xC6RhUVPJ71DkEU4xn8H
	+3+gVSGFnE5Nlnv9QoRjBMYNAVVvtEQe+me21eqpLr9zlOjaequkjn2+Gt0l8OCD/YMJHAULuMj
	0he0LPlJDlWrStpRfChyM707VYpgtxeoYL31knkRjV7Qu6Gw9rzUE/UbJVFvaa9nb112fOrQ980
	H2bM1Aq3/stpasW0IM1OJ5CQ8npiO2YuR06i3Opb+aOr2WgHD18GPVg5Ff4ql6X+eSb3At3M+4L
	pddavAzg4OpI7WV+HpSO5ER5RHp6hERlhXmdu5JzXFQfelMWx/ysW4czoay9c4PKedV/6Q2YdCG
	XH3LavSpYe+ieu9lH73Z9WM/waBdIq4X5L4kKNEtBhg8k9Jf4ZJTAh4sf+QXcGggQSLrZ2vr1X+
	AWfc5hMEBPWeDK7GjrAAJckKyhQJFvKoMNZiAIVB+H6PlbruxosAfzHASIIFqVJ9u+zWIJcBUpB
	dXxbdIxRfHpW0cdobtQBmyW5VxP7DoY2aZKx5V4lhEAI+xOZACuf5z4Dzp53c+t60fPvRb/4A3h
	dgUOj9jUDn2jgCyUDJWXqm72vXW/8dlnAdbNgpV0AcRtY1x4Pr/SCC1l9KbCQYhvzC4RjwUmus1
	8dTwOTov+mc6QBOTTwUjslNfutnM+5uL4cpnPbshcgzBIixrz2cD8yFeVTDSj7vdYHhlpO/ptOk
	vO5ssRUURMAii5fHz51zCNajB0Mu2E/W6kmKmjGY6nuk6kVKbz/hxdFsztxU5foCqy7iQq
X-Received: by 2002:a05:620a:4502:b0:964:2580:500 with SMTP id af79cd13be357-964258009ffmr803674985a.79.1798492075562;
        Mon, 28 Dec 2026 13:07:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 078/423] libselinux: use the last of the entries for a literal path in a file
Date: Mon, 28 Dec 2026 16:00:29 -0500
Message-ID: <20261228210648.3758819-78-stephen.smalley.work@gmail.com>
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

When one file has two entries for the same literal path that differ in
the file type, or in how the path is written, a lookup returns the
first of them that fits.  After

    # semanage fcontext -a -t httpd_sys_content_t /srv/web/secret
    # semanage fcontext -a -f f -t vault_key_t /srv/web/secret

setfiles and restorecon still label the regular file /srv/web/secret
with httpd_sys_content_t, and nothing says that the second entry has
no effect.  setfiles(8) and semanage-fcontext(8) say that the last
entry that matches is used, which is what happens for a regular
expression, and what happened for a literal path up to 3.7.

compare_literal_spec() orders the entries for a path by the number of
the file that they are from.  Entries of the same file compare equal,
qsort() of glibc leaves them in the order of the file, and the search
takes the first.  Before commit 981101939158 ("libselinux: prioritize
local literal fcontext definitions") the file type was compared
instead, so that an entry with a type came before one without; an
earlier entry with a type, and one of two ways to write the same path,
have won since commit 92306daf5219 ("libselinux: rework selabel_file(5)
database").

Order the entries of a file for the same path by their position in it,
the later one first.  A compiled file has no line numbers but holds the
entries of a path in the order of the sort, so take the position there
from the index.  The format of the compiled file does not change; one
written by an earlier sefcontext_compile keeps its order until it is
compiled again.

The message about different contexts for the same path now names the
two contexts in the other order.

Reference: ANT-2026-DY2XKP27
Fixes: 981101939158 ("libselinux: prioritize local literal fcontext definitions")
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c           |   6 +
 libselinux/src/label_file.h           |  10 ++
 libselinux/tests/.gitignore           |   1 +
 libselinux/tests/Makefile             |   7 +-
 libselinux/tests/test_literal_order.c | 170 ++++++++++++++++++++++++++
 5 files changed, 193 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_literal_order.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index d5708532fd6d..2b0fe4b41bf9 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -865,6 +865,12 @@ static int load_mmap_spec_node(struct mmap_area *mmap_area, const char *path,
 						    ctx_array);
 			if (rc)
 				return -1;
+
+			/*
+			 * Line numbers are not stored, but specs with the
+			 * same literal match are written in priority order.
+			 */
+			node->literal_specs[i].order = lspec_num - i;
 		}
 	}
 
diff --git a/libselinux/src/label_file.h b/libselinux/src/label_file.h
index d01fb8f3a7ab..70581d434119 100644
--- a/libselinux/src/label_file.h
+++ b/libselinux/src/label_file.h
@@ -103,6 +103,7 @@ struct literal_spec {
 	struct selabel_lookup_rec lr; /* contexts for lookup result */
 	char *regex_str; /* original regular expression string for diagnostics */
 	char *literal_match; /* simplified string from regular expression */
+	uint32_t order; /* Position in source file (higher means added later) */
 	uint16_t prefix_len; /* length of fixed path prefix, i.e. length of the literal match */
 	uint8_t inputno; /* Input number of source file */
 	uint8_t file_kind; /* file type */
@@ -380,6 +381,14 @@ static inline int compare_literal_spec(const void *p1, const void *p2)
 
 	/* Order by input number (higher number means added later, means higher priority) */
 	ret = spaceship_cmp(l1->inputno, l2->inputno);
+	if (ret)
+		return -ret;
+
+	/*
+	 * Order by position within the input (later means higher priority),
+	 * like regex specs, which are matched in reverse input order.
+	 */
+	ret = spaceship_cmp(l1->order, l2->order);
 	return -ret;
 }
 
@@ -831,6 +840,7 @@ static int insert_spec(const struct selabel_handle *rec,
 			.regex_str = regex,
 			.prefix_len = prefix_len,
 			.literal_match = literal_regex,
+			.order = lineno,
 			.inputno = inputno,
 			.file_kind = file_kind,
 			.any_matches = false,
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 7ac937f9f2cd..9775cb81d5b7 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -35,6 +35,7 @@ test-restorecon-digest
 /test-regex-stems
 /test-label-read-error
 /test-default-lookup-error
+/test-literal-order
 /test-restorecon-openat2
 /test-mutex-init-missing
 /test-restorecon-relabeled
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index b2b4823cfd63..72d1024f55fd 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled
 	./test-restorecon-digest
 	./test-restorecon-stale-digest
 	./test-restorecon-errors
@@ -65,6 +65,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-regex-stems ../utils/sefcontext_compile
 	./test-label-read-error ../utils/sefcontext_compile
 	./test-default-lookup-error ../utils/sefcontext_compile
+	./test-literal-order ../utils/sefcontext_compile
 	./test-restorecon-openat2
 	./test-mutex-init-missing
 	./test-restorecon-relabeled
@@ -98,6 +99,7 @@ clean:
 	rm -f test-none-precedence
 	rm -f test-regex-stems
 	rm -f test-label-read-error
+	rm -f test-literal-order
 	rm -f test-restorecon-openat2
 	rm -f test-mutex-init-missing
 	rm -f test-restorecon-relabeled
@@ -209,6 +211,9 @@ test-regex-stems: test_regex_stems.c ../src/libselinux.a
 test-label-read-error: test_label_read_error.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
 
+test-literal-order: test_literal_order.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test-restorecon-openat2: test_restorecon_openat2.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_literal_order.c b/libselinux/tests/test_literal_order.c
new file mode 100644
index 000000000000..c3117bc4d6ea
--- /dev/null
+++ b/libselinux/tests/test_literal_order.c
@@ -0,0 +1,170 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+/*
+ * Of several specifications in one input file that match a path, the last
+ * one is used. This holds for literal paths as it does for regular
+ * expressions, and for compiled inputs as it does for text.
+ */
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
+static struct selabel_handle *open_handle(void)
+{
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, paths[0] } };
+	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	assert(h);
+	return h;
+}
+
+/* Put the rules into the primary file or into its .local customizations. */
+static struct selabel_handle *open_rules(const char *rules, unsigned local,
+					 unsigned binary)
+{
+	const char *other = "/other system_u:object_r:other_t:s0\n";
+	clear();
+	put(0, local ? other : rules, binary);
+	if (local)
+		put(1, rules, binary);
+	return open_handle();
+}
+
+static void check(struct selabel_handle *h, const char *path, int mode,
+		  const char *expected)
+{
+	char *context = NULL;
+	assert(selabel_lookup_raw(h, &context, path, mode) == 0);
+	assert(strstr(context, expected));
+	freecon(context);
+	cases++;
+}
+
+static void same_input(unsigned local, unsigned binary)
+{
+	struct selabel_handle *h;
+
+	/* Older entry for all file kinds, newer entry for regular files. */
+	h = open_rules("/srv/key system_u:object_r:old_t:s0\n"
+		       "/srv/key -- system_u:object_r:new_t:s0\n"
+		       "/srv/tok.* system_u:object_r:old_t:s0\n"
+		       "/srv/tok.* -- system_u:object_r:new_t:s0\n",
+		       local, binary);
+	check(h, "/srv/key", S_IFREG, ":new_t:");
+	check(h, "/srv/key", S_IFDIR, ":old_t:");
+	check(h, "/srv/token", S_IFREG, ":new_t:");
+	check(h, "/srv/token", S_IFDIR, ":old_t:");
+	selabel_close(h);
+
+	/* Older entry for regular files, newer entry for all file kinds. */
+	h = open_rules("/srv/key -- system_u:object_r:old_t:s0\n"
+		       "/srv/key system_u:object_r:new_t:s0\n"
+		       "/srv/tok.* -- system_u:object_r:old_t:s0\n"
+		       "/srv/tok.* system_u:object_r:new_t:s0\n",
+		       local, binary);
+	check(h, "/srv/key", S_IFREG, ":new_t:");
+	check(h, "/srv/key", S_IFDIR, ":new_t:");
+	check(h, "/srv/token", S_IFREG, ":new_t:");
+	check(h, "/srv/token", S_IFDIR, ":new_t:");
+	selabel_close(h);
+
+	/* Two spellings of one literal path, in either order. */
+	h = open_rules("/srv/a\\-b system_u:object_r:old_t:s0\n"
+		       "/srv/a-b system_u:object_r:new_t:s0\n"
+		       "/srv/c-d system_u:object_r:old_t:s0\n"
+		       "/srv/c\\-d system_u:object_r:new_t:s0\n",
+		       local, binary);
+	check(h, "/srv/a-b", S_IFREG, ":new_t:");
+	check(h, "/srv/c-d", S_IFREG, ":new_t:");
+	selabel_close(h);
+
+	/* More than two entries, mixed with entries for other paths. */
+	h = open_rules("/srv/key system_u:object_r:first_t:s0\n"
+		       "/srv/aaa system_u:object_r:other_t:s0\n"
+		       "/srv/key -d system_u:object_r:dir_t:s0\n"
+		       "/srv/key -- system_u:object_r:second_t:s0\n"
+		       "/srv/zzz system_u:object_r:other_t:s0\n"
+		       "/srv/key -- system_u:object_r:third_t:s0\n"
+		       "/srv/key -l system_u:object_r:link_t:s0\n",
+		       local, binary);
+	check(h, "/srv/key", S_IFREG, ":third_t:");
+	check(h, "/srv/key", S_IFDIR, ":dir_t:");
+	check(h, "/srv/key", S_IFLNK, ":link_t:");
+	check(h, "/srv/key", S_IFIFO, ":first_t:");
+	selabel_close(h);
+}
+
+/* A later input keeps its priority whatever the line numbers are. */
+static void later_input(unsigned binary)
+{
+	const char *base = "\n\n\n/srv/key system_u:object_r:old_t:s0\n"
+			   "/srv/key system_u:object_r:new_t:s0\n";
+	struct selabel_handle *h;
+
+	clear();
+	put(0, base, binary);
+	put(1, "/srv/key system_u:object_r:local_t:s0\n", binary);
+	h = open_handle();
+	check(h, "/srv/key", S_IFREG, ":local_t:");
+	selabel_close(h);
+}
+
+int main(int argc, char **argv)
+{
+	assert(argc == 2);
+	compiler = argv[1];
+	char dir[] = "/tmp/selinux-literal-order-XXXXXX";
+	assert(mkdtemp(dir));
+	snprintf(paths[0], sizeof(paths[0]), "%s/contexts", dir);
+	snprintf(paths[1], sizeof(paths[1]), "%s/contexts.local", dir);
+	for (unsigned binary = 0; binary < 2; binary++) {
+		for (unsigned local = 0; local < 2; local++)
+			same_input(local, binary);
+		later_input(binary);
+	}
+	clear();
+	assert(rmdir(dir) == 0);
+	printf("literal-order: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

