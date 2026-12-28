Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492082;
	b=UnLjVkQEEmpuYL3wWKxDWET2BK4EUm7zcyEyU4mUjnzwf3txDrTqMfMNf2//CyT2AWzv
	 93iH6TAPhmxMtby0LCgtmJUAfM3M1LOF0UNXIe8ZhleAMCgitZorGHf0j7jcXQPFVZBmE
	 k5+xcc1x539/Q/Zt0QcR5WwmeS+LMdtZqFkmxsq9FDw5TYn7668jiyyCofD/MgFwIY/sO
	 P5maFa3MedZNrTO9woiv6NVhNTkBpPmwxzIqunLs4fLj/riuZ1YKksMtqSv5j6Ro+XuGn
	 IwkI71fHpfkP4O0nYHtIsiRp5xso8gpxWPzgdGubkAAWKXDh3OBPf3VtPmOoqdA0PmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lMH22xdHBccnJmHxL1iDh/X+arsfB3h58UShnUrxODs=;
	b=ISUTQOXkTTRYimtzJFe0ifIPvB/yaEYUuuDcBL36xHuUGD25YGwSRfVVBoQLfQX8gB0r
	 aKMZkXlw/X8oPt0UBWEToMH6y+qlQVx65xTgEajs4Qgu8KRdHXaF9yA9r7NZkKTqMcV0g
	 tZfHx7iYCt47l0BXiVZal+VbJUmtcNaaD+43aQumRbq8LyBKze/ywpfhxtS7HbtKLhQOR
	 Bqy3C/kIkl1d1XiedOKOxNxeijh6GPirBXY1WYSJOy5jfDMKci8VEhLUHJbMkz/5H934A
	 7vIhgmXfdG8OWPN9l9dHV74OUEM8paDpu3pLi6Qg7USbpFaSukbuCJCa1Nr2Dq7lhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFgfUZQI;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F27DF606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F27DF606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bFgfUZQI
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9543c361cb3so691797585a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492081; x=1799096881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lMH22xdHBccnJmHxL1iDh/X+arsfB3h58UShnUrxODs=;
        b=bFgfUZQIdTosiqjPMR6TMYH8xyTNuH8D0jmJqucIVCGwGRETAxnQjV6HIxiPfC+jJj
         WSLYjGYgyXNhwE1qhdEwOG7QwAKeQ8gyiL5h6ffv4pp/aZsFDyi2w/3R2vsIziSqoNt7
         1Z/epwlEW3fh5uPcjn/q6dm46NHSHJxgTyjCuzBDuFDTz/pLzdGSUyWnDx1+F6E6Y/9x
         AHuQZs4Er1NEWbRlEdYyipZAmY+yPCb0IqOAQ5bxKiU4Ze2by8GcaD00LGdrQ52Zjm6J
         NcQua2+RxyHNTlYu1RqwtYWTUV9+t/Tea30ejfi9e4Hmfmpd4k0yuMLfhudL32wgLzkO
         w1pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492081; x=1799096881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lMH22xdHBccnJmHxL1iDh/X+arsfB3h58UShnUrxODs=;
        b=fTW9qdRfgmTsrm8oYa4gJdfpkv26RGsjOmObH1fhBtX3m7gj3/42mQbICbgrLyU7mG
         fHZcSeJvAndUqkQk2yR4/EEeRgZI/9lcCcTZXawalmxpanUAzgEuWfQJQuA2QHvSsi0b
         MDZdZesAHjLIws8r3cFPXlwMn3qwkyKaGCkTEzdrQYDjy+7c4P5CWCeCos73d0jL/TEZ
         mxsWZZqxQBZvKJHnEuIyKMQ8/7lKduaubatLxsPjStPl9CLI3TljxjNloRztbyBpv9nO
         bWM5Pd0+1biJLs7d3nbyNhFIWXkhyD3LOO8pEjsaQ3GvFd0HSCuXNM1B2J2s+qeI38oQ
         UxjQ==
X-Gm-Message-State: AB4q+uEIUX4JuYGg6m6kNMRVsDDVh8gCV69ZOiAiQi6J18tsiSvIk6/Q
	uklm5Axb7UjvPgOt7YidYV19241DrYpKwhsjTENPGsuZmkFGBGrJf7maETWpoFZv
X-Gm-Gg: AZFdTZfM9l1PsQh/2aCYuyF+8OKpmRFNViqqOGgPRuvg66SLqrcN/H0Ws+5GE0cJWY5
	gQzTgWZybZUCABn9af7Pw9JUVXbJyy7qQJ4P1cxc/8mgXfLJND6bblF2Fht9hzijaQacjZyvYBf
	Wm3vaOeo+LIOAb62ZprtdKcsCVF8+N9PUpUppETbpQgkisvr9nFg5b0e1S7+avYI/vV0FQit4cF
	eG7Od2r9nbPou2uFhSEyoaKWWcNoNE8VlPAj3Z4ZM1xvSJxSg/QwzhbGQKjYV0hgxh36KupM39e
	XDBhBcBzHesDoimcQoLfJmUQUk7c9vQxhqNMzomTLOhLD2Kdg3FmAHT1Pzr1WiVIO/Pto2ExyNj
	/iqwwtrJseu9uGuvaIzKqA93708MItYMBLGWbzQQGFr5SDF+QkynTsspjJm+XHxVEUEtzHn+OMX
	1XW6Y0FM7++f7QaGy8QIhEeb98+O7s864XmeUYXM5z0k1vXsM4gPuDZYE9mN4MmnBjjG9nolaIX
	0aSx2EncF7dRSZvzsT3gjgdzJ2sC2ctb4KI8PgNxk1V9GnwWGpqKgY6IBtu+B5jvJpQbcgI5rdO
	AK88GJ8xl1WnuYqLPP3XZguHBuNlnSuEnDNRyVuGV94ucEVR0YiLswTA5Kzxx0iL5508SrfVND7
	gQ2TU6ZIMnM9ZdWn+04rZctuq2S42gQt45dYYBtlnqxh76CfMzNOpYZIawrItPxkoxpN0l4Qq6K
	Be7vYxK7mzSZTlJOXNJpnTWIvqK6ZUk0zVPtStuJAQg+PlMmm5Gk+h3kbRFMN/hK15ptRN
X-Received: by 2002:a05:620a:c41:b0:952:c6c7:7309 with SMTP id af79cd13be357-9562cda2218mr3898572285a.61.1798492080828;
        Mon, 28 Dec 2026 13:08:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:00 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 087/423] libselinux: compare the contexts of entries in selabel_cmp()
Date: Mon, 28 Dec 2026 16:00:38 -0500
Message-ID: <20261228210648.3758819-87-stephen.smalley.work@gmail.com>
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

selabel_cmp() on two file contexts handles takes two entries for the
same entry when their path expression and file kind agree, and never
looks at the context.  Two configurations that differ only in the label
of an entry compare as SELABEL_EQUAL, and one that adds entries and
relabels others compares as a subset or superset:

    $ cat a
    /etc/shadow  --  system_u:object_r:shadow_t:s0
    $ cat b
    /etc/shadow  --  system_u:object_r:public_content_t:s0
    $ selabel_compare a b
    spec a is equal to spec b

although selabel_lookup returns a different context for /etc/shadow
from each.  Text and compiled file contexts behave alike.  Lookups and
labeling are not affected.

The cmp() function that spec_node_cmp() replaced ended the comparison
of each pair of entries with a comparison of their raw contexts and
returned SELABEL_INCOMPARABLE when they differed.  The rework of the
database dropped that; the context is only printed in the messages
since then.

Compare the raw context in the four places where spec_node_cmp() pairs
entries.  Two literal entries with the same path and file kind and
different contexts make the result SELABEL_INCOMPARABLE.  Two regex
entries with different contexts are not paired, in the direct test and
in both searches for a successor, so that the same entry later in the
other list is still found; without the change to the two searches a
relabeled regex entry after an added one is still called a subset.

Not changed, and as before the rework: when a configuration keeps a
regex entry and adds the same expression again further down with
another context, the result is a subset or superset, although the later
entry decides the lookup.

Add a test that compares a reference with 11 configurations in both
directions, for every combination of text and compiled files.

Reference: ANT-2026-Y8QWM3OK
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c       |  16 +++-
 libselinux/tests/.gitignore       |   1 +
 libselinux/tests/Makefile         |   7 +-
 libselinux/tests/test_label_cmp.c | 127 ++++++++++++++++++++++++++++++
 4 files changed, 147 insertions(+), 4 deletions(-)
 create mode 100644 libselinux/tests/test_label_cmp.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 3021057e8e08..b8695d58b860 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -3152,6 +3152,10 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 						    "file_kind", iter1, iter2);
 			}
 
+			if (strcmp(lspec1->lr.ctx_raw, lspec2->lr.ctx_raw) != 0)
+				return lspec_incomp(node1->stem, lspec1, lspec2,
+						    "ctx_raw", iter1, iter2);
+
 			iter1++;
 			iter2++;
 		}
@@ -3193,7 +3197,9 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 			bool found_successor;
 
 			if (rspec1->file_kind == rspec2->file_kind &&
-			    strcmp(rspec1->regex_str, rspec2->regex_str) == 0) {
+			    strcmp(rspec1->regex_str, rspec2->regex_str) == 0 &&
+			    strcmp(rspec1->lr.ctx_raw, rspec2->lr.ctx_raw) ==
+				    0) {
 				iter1++;
 				iter2++;
 				continue;
@@ -3220,7 +3226,9 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 
 				if (rspec1->file_kind == successor->file_kind &&
 				    strcmp(rspec1->regex_str,
-					   successor->regex_str) == 0) {
+					   successor->regex_str) == 0 &&
+				    strcmp(rspec1->lr.ctx_raw,
+					   successor->lr.ctx_raw) == 0) {
 					result = SELABEL_SUBSET;
 					iter1++;
 					iter2 = i + 1;
@@ -3239,7 +3247,9 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 
 				if (successor->file_kind == rspec2->file_kind &&
 				    strcmp(successor->regex_str,
-					   rspec2->regex_str) == 0) {
+					   rspec2->regex_str) == 0 &&
+				    strcmp(successor->lr.ctx_raw,
+					   rspec2->lr.ctx_raw) == 0) {
 					result = SELABEL_SUPERSET;
 					iter1 = i + 1;
 					iter2++;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index bae0240cb7b4..e1235f88f884 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -35,6 +35,7 @@ test-restorecon-digest
 /test-regex-stems
 /test-label-read-error
 /test-default-lookup-error
+/test-label-cmp
 /test-literal-order
 /test-restorecon-openat2
 /test-mutex-init-missing
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index c887b1641c85..46b5db5f2ecd 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-literal-duplicates
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-label-cmp test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-literal-duplicates
 	./test-restorecon-digest
 	./test-restorecon-stale-digest
 	./test-restorecon-errors
@@ -65,6 +65,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-regex-stems ../utils/sefcontext_compile
 	./test-label-read-error ../utils/sefcontext_compile
 	./test-default-lookup-error ../utils/sefcontext_compile
+	./test-label-cmp ../utils/sefcontext_compile
 	./test-literal-order ../utils/sefcontext_compile
 	./test-restorecon-openat2
 	./test-mutex-init-missing
@@ -80,6 +81,7 @@ clean:
 	rm -f test-label-fallback
 	rm -f test-optional-files
 	rm -f test-default-lookup-error
+	rm -f test-label-cmp
 	rm -f test-load-policy-version
 	rm -f test-auxiliary-duplicates
 	rm -f test-android-specfiles android-label.o android-backend.o
@@ -213,6 +215,9 @@ test-regex-stems: test_regex_stems.c ../src/libselinux.a
 test-label-read-error: test_label_read_error.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getline,--wrap=__getdelim $(PCRE_LDLIBS) -ldl -pthread
 
+test-label-cmp: test_label_cmp.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test-literal-order: test_literal_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_label_cmp.c b/libselinux/tests/test_label_cmp.c
new file mode 100644
index 000000000000..6b49c6f74b25
--- /dev/null
+++ b/libselinux/tests/test_label_cmp.c
@@ -0,0 +1,127 @@
+#define _GNU_SOURCE
+#include <assert.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/wait.h>
+#include <unistd.h>
+
+#define ETC "/etc(/.*)? system_u:object_r:etc_t:s0\n"
+#define MAIL "/etc/mail(/.*)? system_u:object_r:etc_mail_t:s0\n"
+#define SSH "/etc/ssh(/.*)? system_u:object_r:sshd_key_t:s0\n"
+#define SSH_RELABELED "/etc/ssh(/.*)? system_u:object_r:public_content_t:s0\n"
+#define GSHADOW "/etc/gshadow -- system_u:object_r:shadow_t:s0\n"
+#define SHADOW "/etc/shadow -- system_u:object_r:shadow_t:s0\n"
+#define SHADOW_RELABELED \
+	"/etc/shadow -- system_u:object_r:public_content_t:s0\n"
+
+static const char reference[] = ETC SSH SHADOW;
+
+/* What selabel_cmp(reference, rules) has to answer. */
+static const struct {
+	const char *rules;
+	enum selabel_cmp_result expected;
+} cases[] = {
+	{ ETC SSH SHADOW, SELABEL_EQUAL },
+	{ ETC SSH SHADOW GSHADOW, SELABEL_SUBSET },
+	{ ETC MAIL SSH SHADOW, SELABEL_SUBSET },
+	{ ETC MAIL SSH SHADOW GSHADOW, SELABEL_SUBSET },
+	/* The reference's ssh entry is kept, after a twin with another label. */
+	{ ETC SSH_RELABELED SSH SHADOW, SELABEL_SUBSET },
+	{ ETC SSH SHADOW_RELABELED, SELABEL_INCOMPARABLE },
+	{ ETC SSH SHADOW_RELABELED GSHADOW, SELABEL_INCOMPARABLE },
+	{ ETC SSH "/etc/shadow -- <<none>>\n", SELABEL_INCOMPARABLE },
+	{ ETC SSH_RELABELED SHADOW, SELABEL_INCOMPARABLE },
+	/* The added literal decides subset/superset before the regexes. */
+	{ ETC SSH_RELABELED SHADOW GSHADOW, SELABEL_INCOMPARABLE },
+	/* The added regex sends the relabeled one to the successor search. */
+	{ ETC MAIL SSH_RELABELED SHADOW, SELABEL_INCOMPARABLE },
+};
+
+static const char *compiler;
+
+static int quiet(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+static struct selabel_handle *load(const char *path, const char *rules,
+				   unsigned binary)
+{
+	const struct selinux_opt opts[] = { { SELABEL_OPT_PATH, path } };
+	char bin[256];
+	FILE *fp = fopen(path, "we");
+	assert(fp && fputs(rules, fp) >= 0 && fclose(fp) == 0);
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
+		/* With the text gone only the compiled file can be loaded. */
+		assert(unlink(path) == 0);
+	}
+	struct selabel_handle *h = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	assert(h);
+	snprintf(bin, sizeof(bin), "%s.bin", path);
+	assert(unlink(binary ? bin : path) == 0);
+	return h;
+}
+
+static enum selabel_cmp_result reverse(enum selabel_cmp_result result)
+{
+	if (result == SELABEL_SUBSET)
+		return SELABEL_SUPERSET;
+	if (result == SELABEL_SUPERSET)
+		return SELABEL_SUBSET;
+	return result;
+}
+
+int main(int argc, char **argv)
+{
+	unsigned failures = 0, total = 0;
+	char path[128];
+
+	assert(argc == 2);
+	compiler = argv[1];
+	char dir[] = "/tmp/selinux-label-cmp-XXXXXX";
+	assert(mkdtemp(dir));
+	snprintf(path, sizeof(path), "%s/contexts", dir);
+	union selinux_callback cb = { .func_log = quiet };
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+	for (unsigned i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		/* Bit 0: the reference is compiled; bit 1: the other one is. */
+		for (unsigned binary = 0; binary < 4; binary++) {
+			struct selabel_handle *h1 =
+				load(path, reference, binary & 1);
+			struct selabel_handle *h2 =
+				load(path, cases[i].rules, binary & 2);
+			enum selabel_cmp_result forward = selabel_cmp(h1, h2);
+			enum selabel_cmp_result backward = selabel_cmp(h2, h1);
+			if (forward != cases[i].expected ||
+			    backward != reverse(cases[i].expected)) {
+				fprintf(stderr,
+					"label-cmp: case %u binary %u: got %d/%d, expected %d/%d\n",
+					i, binary, forward, backward,
+					cases[i].expected,
+					reverse(cases[i].expected));
+				failures++;
+			}
+			selabel_close(h2);
+			selabel_close(h1);
+			total++;
+		}
+	}
+	assert(rmdir(dir) == 0);
+	if (failures)
+		return 1;
+	printf("label-cmp: %u cases passed\n", total);
+	return 0;
+}
-- 
2.56.1

