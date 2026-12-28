Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492083;
	b=ky4RfouD0W6JioptpRGANAJkhkyGR9OkhBgUEKXsVBsYmz9n4/NRnuYbAhwMKn2BT2y5
	 IhBd8NSjlNKPENNRf3yz8rLaW5juUW8ZOesSQ2R6MziNTQ2NLRQscdBKlNPspNCuqpq4O
	 6LOH/ytH/LrumJUR8Ht7MiU9CG0rrcQBkyMlsJsVITYluGmaINxQi2djxjX2EiH2UPR/R
	 r67oFl0yg4LPy1JqBkhLkRMoKuWxcFd94H2HKihURyNDZkG1b1RV2eg7333nmJZhN39tM
	 bpQsDL3bkKD/oaGNXeRbFBkPEH6OfqoMdcr2BJsl0QYXO7TtscKLzNfBvGhcx13wq8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=43o+3rB5qu4WC7B5m6mpJGeBVkNu9oZveJ6hMsUJnnA=;
	b=oKkMWawZtEKQRR9YnL3JheqjAW0BCkv8xc4JtdTx0B6/7B5+Gy28QmEKR/n/ZqS5SO0t
	 d8AcrvoHI7U2HbXIe5hZFmOAC2sJwR2SvWaGsiOR3AeLdqnGyRYIfW5q/S0QC3RJGoS68
	 jEpZNELRFDVazzz8yS8oeTvJo1NAVaGcT5pqF1uI0IB3BAMdUYUmiBNeApsjJy9APE4hB
	 IC7xakvxIiyukReyi0R3JcEkjjCDLg6xfP+37a+vGrwep4gfczfHKvoWy9w5db+3zbDzO
	 rJ9L5Ezsx8WDpUAuxaluCwNkyoYqL6s67byAW+rEw2tnTtiGE1mu4/eVsHHbUODOt9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c7X/aJH6";
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D862606A6A1
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D862606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c7X/aJH6
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93a40a9a01aso761963885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492082; x=1799096882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=43o+3rB5qu4WC7B5m6mpJGeBVkNu9oZveJ6hMsUJnnA=;
        b=c7X/aJH6YAfFVynOf+4PkwSGiE7bBx52vO26hu/mUJ47+zbZ+klMlxPmtVqP3JPXqr
         3BSIFDYxfBDLoUVM6Y1Q8gLZ/5ptJ9w9zP+GR8fOmpSgiJcQlgPedjrPUyDBmm4eYpI0
         TQOKYyHU9QNR3BMFVujunfvrM/dj4hAnlfYvifaf3fIIOZwDqkrrt7gNe40wEIffOWEY
         rveiRLBoHwWCo0gTKrMkk5DWtT8J4MFTCVklRphWnL0G5IIW3pqxonQEuWA3eAkW1/Av
         IYIVj6Q32EtVFE+PnW8tQVrE1+ep1yH66JvlfTvWXI3mJfUydiBBaWEILI1iylazt22X
         guOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492082; x=1799096882;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=43o+3rB5qu4WC7B5m6mpJGeBVkNu9oZveJ6hMsUJnnA=;
        b=kF9jO0fiR4tUyY+BUkZye2CwtQZyPwmL50NZXbSILVXY6aE/IB2pCetu9OcOAZU2Rv
         d25f4A+qTGWmjUHpaIXA1P++Kf9VpF2WYc6iCsWwaB7wp/Ud/RfsCmSnr0124pvWM8mV
         S1I9lL6nVy9VC2ra9gUcZDopTpYYld4N1fvYN4kZRUh1zkAs0eYuwNoFPEnQJsYld//e
         EMVO5SMD3YwpY+bj20cFs5WuQx7h3+lypoqU/3IUVH1sKhS6y9nSRo9vsLLw/OtMd3o2
         lXKuJS5Qrtw6hYBRMHSDAwBxuvD+yozqxlVMBOtt536D1z5Lw38h+WXfjC5uGudag1sY
         8g6A==
X-Gm-Message-State: AB4q+uFe6Rgi87soHPz39uTx5OEjk4/A1j2yTJJ/vjGFxc0H6gDpAu5J
	mOSXFHs7FB/GdaWVaG/15QpFBSpx7U/Ts9PTCv1YWzQBwdQjJpUYfsDEb+/+5Zgu
X-Gm-Gg: AZFdTZdZ/k0L8u55DvBIs+PUhbrDuX+W5+pRWvqn/pwgVsAuJaj0gYYscoAKqV1KQSM
	klOMRa2BuE0g8Si5dDiYf1hGZbTSWuq3TwUYoVh83jRidcu3ez8FGA+XLOfctf5reI4zJdrzX99
	t9J+OEpYjt5x21oBi4jDblg7tVbr9DoQBkXbR3NvZW9a0Po89hAJhakCFiFQGg2nWjxwZ4EwD2S
	mbf9pMaGJBmFVaFHL0SpNM0+iRxO4Xc1jK7X8I05f0M13qPmFuWYnCE5dby1uNHNKrN46CvaKol
	NOZX36NMWz2t593YeSkiMLrNaVJKnjo92QYN0DGYE96R/OqTiyMhxCEUJ1/Z4TAN9uvkI+bPFo8
	CgzwOCv/ByYLRXf6XXNkso9j/dP/Gi3SllhjrMyV4wfEKp7m27mbSICSD9i0C6TFj9r0n3DqXrf
	bi24DJ+/Z215ysRepE18UO7D3AWdKV3CeLJNmW29WjsJR9ggi2crQ414bXVBdZYso6sB4botKmN
	gxd/uLEREMt0lpG2UKJU/sUEfT8LuSd76Le0TysXYNzEfH3xxiK5Qb/aitKqjbc6R9TP+NtCyJW
	CRW4I1lIFDlFAHmZUY0Qe/iUmcramw8+B0KapiTDXCCkie414faQ4LDHyzFAWsZmHe1O0g9RhmU
	ToCn0wT8yafU6729vyzqjaLM7UsQpnI9U0Z5G4FTVrzXCoNfx9ZPa2jJC+0vC8ct/aZHH5slUfA
	+SzoPgx4A1Pf3U7vhtKB1Pf9QFhUyx9S5jzD8eVGo0RTAyyRWDGMFyUPSRd3WnrQtT2B4C
X-Received: by 2002:a05:620a:44c2:b0:949:8ee5:6faa with SMTP id af79cd13be357-95628c99974mr3358364685a.4.1798492081958;
        Mon, 28 Dec 2026 13:08:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 089/423] libselinux: let the order of the entries count in the digest of a directory
Date: Mon, 28 Dec 2026 16:00:40 -0500
Message-ID: <20261228210648.3758819-89-stephen.smalley.work@gmail.com>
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

"restorecon -D" and "setfiles -D" skip a directory tree whose stored
digest (security.sehash) matches the file context entries that apply
to it.  A change in the order of two entries is not always noticed.
With

    /srv/vault/.*\.key   system_u:object_r:secret_t:s0
    /srv/vault/app/.*    system_u:object_r:public_t:s0

/srv/vault/app/site.key is public_t, and secret_t when the two lines
are the other way round, or when the first is moved to
file_contexts.local.  The digest of /srv/vault is the same in all
three cases, so the next run with -D says

    Skipping restorecon on directory(/srv/vault)

and the file keeps its label.

The digest is made from the list of the entries that partially match
the directory, in the order of the list, which goes through the tree
of the entries node by node.  A lookup takes, of the regular
expressions of different nodes that match, the one that comes last in
the input files.  Two entries of different nodes can change places in
the input without changing places in the list.

Keep the input file and the line of an entry with a regular expression
in the result of a lookup, and put the entries with regular
expressions into the digest in the order of the input, after the
literal ones, which a lookup prefers wherever they are.  The order
goes into the digest and not the line numbers, so a line that is added
somewhere else does not change it.

When there is no memory for the sorted list, there is no digest, and
the directory is relabeled.

The digests that earlier releases stored for most directories no
longer match, which costs one complete run.

Reference: ANT-2026-T2MB0948
Fixes: 92306daf5219 ("libselinux: rework selabel_file(5) database")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c               |  58 +++++++-
 libselinux/src/label_file.h               |   2 +
 libselinux/tests/.gitignore               |   1 +
 libselinux/tests/Makefile                 |   6 +
 libselinux/tests/test_digest_rule_order.c | 171 ++++++++++++++++++++++
 5 files changed, 237 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_digest_rule_order.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index b8695d58b860..ee1d38e6fdc6 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -2276,6 +2276,8 @@ static struct lookup_result *all_node_specs(struct spec_node *node,
 
 		*r = (struct lookup_result){
 			.regex_str = rspec->regex_str,
+			.lineno = rspec->lineno,
+			.inputno = rspec->inputno,
 			.prefix_len = rspec->prefix_len,
 			.file_kind = rspec->file_kind,
 			.lr = &rspec->lr,
@@ -2499,6 +2501,8 @@ static struct lookup_result *lookup_check_node(struct spec_node *node,
 
 				*r = (struct lookup_result){
 					.regex_str = rspec->regex_str,
+					.lineno = rspec->lineno,
+					.inputno = rspec->inputno,
 					.prefix_len = rspec->prefix_len,
 					.file_kind = rspec->file_kind,
 					.lr = &rspec->lr,
@@ -2845,6 +2849,22 @@ oom:
 	return false;
 }
 
+/* Order regex matches the way lookup prefers them: the last one wins */
+static int compare_regex_result(const void *p1, const void *p2)
+{
+	const struct lookup_result *r1 =
+		*(const struct lookup_result *const *)p1;
+	const struct lookup_result *r2 =
+		*(const struct lookup_result *const *)p2;
+	int ret;
+
+	ret = spaceship_cmp(r1->inputno, r2->inputno);
+	if (ret)
+		return ret;
+
+	return spaceship_cmp(r1->lineno, r2->lineno);
+}
+
 static bool hash_all_partial_matches(struct selabel_handle *rec,
 				     const char *key, uint8_t *digest)
 {
@@ -2861,6 +2881,40 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 		return false;
 	}
 
+	/*
+	 * The matches are listed node by node, but lookup decides between
+	 * regex specs of different nodes by their input order. Hash the regex
+	 * matches in that order, after the literal ones which always take
+	 * precedence, so that the digest changes whenever the precedence does.
+	 */
+	const struct lookup_result **ordered;
+	size_t matches_num = 0, literals_num = 0, literal_idx, regex_idx;
+
+	for (const struct lookup_result *m = matches; m; m = m->next) {
+		matches_num++;
+		if (!m->has_meta_chars)
+			literals_num++;
+	}
+
+	/* without the list there is no digest, and the caller relabels */
+	ordered = calloc(matches_num, sizeof(*ordered));
+	if (!ordered) {
+		free_lookup_result(matches);
+		return false;
+	}
+
+	literal_idx = 0;
+	regex_idx = literals_num;
+	for (const struct lookup_result *m = matches; m; m = m->next) {
+		if (m->has_meta_chars)
+			ordered[regex_idx++] = m;
+		else
+			ordered[literal_idx++] = m;
+	}
+
+	qsort(ordered + literals_num, matches_num - literals_num,
+	      sizeof(*ordered), compare_regex_result);
+
 	/*
 	 * <<none>> entries override less specific ones, so they are part of
 	 * the digest, but on their own they do not label anything.
@@ -2869,7 +2923,8 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 	Sha1Context context;
 	Sha1Initialise(&context);
 
-	for (const struct lookup_result *m = matches; m; m = m->next) {
+	for (size_t i = 0; i < matches_num; i++) {
+		const struct lookup_result *m = ordered[i];
 		const char *regex_str = m->regex_str;
 		uint8_t file_kind = m->file_kind;
 		const char *ctx_raw = m->lr->ctx_raw;
@@ -2882,6 +2937,7 @@ static bool hash_all_partial_matches(struct selabel_handle *rec,
 		Sha1Update(&context, ctx_raw, strlen(ctx_raw) + 1);
 	}
 
+	free(ordered);
 	free_lookup_result(matches);
 
 	if (!any_context) {
diff --git a/libselinux/src/label_file.h b/libselinux/src/label_file.h
index 70581d434119..418793671f44 100644
--- a/libselinux/src/label_file.h
+++ b/libselinux/src/label_file.h
@@ -53,7 +53,9 @@
 struct lookup_result {
 	const char *regex_str;
 	struct selabel_lookup_rec *lr;
+	uint32_t lineno; /* only set for regex specs */
 	uint16_t prefix_len;
+	uint8_t inputno; /* only set for regex specs */
 	uint8_t file_kind;
 	bool has_meta_chars;
 	struct lookup_result *next;
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index e1235f88f884..59ffd90823d8 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -42,4 +42,5 @@ test-restorecon-digest
 /test-restorecon-relabeled
 /test-literal-duplicates
 /test-digest-none
+/test-digest-rule-order
 /test-restorecon-foreign-proc
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 46b5db5f2ecd..f4bdbe379b27 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -72,6 +72,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-restorecon-relabeled
 	./test-literal-duplicates ../utils/sefcontext_compile
 	./test-digest-none
+	./test-digest-rule-order
 	./test-restorecon-foreign-proc
 
 clean:
@@ -108,6 +109,7 @@ clean:
 	rm -f test-restorecon-relabeled
 	rm -f test-literal-duplicates
 	rm -f test-digest-none
+	rm -f test-digest-rule-order
 	rm -f test-restorecon-foreign-proc
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
@@ -237,6 +239,10 @@ test: test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
 
+test: test-digest-rule-order
+test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-restorecon-foreign-proc
 test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS) statfs statfs64) $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_digest_rule_order.c b/libselinux/tests/test_digest_rule_order.c
new file mode 100644
index 000000000000..646cbc152065
--- /dev/null
+++ b/libselinux/tests/test_digest_rule_order.c
@@ -0,0 +1,171 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include <selinux/selinux.h>
+
+#define DIGEST_LEN 20
+#define CTX(type) " system_u:object_r:" type ":s0\n"
+
+/* Regex specs stored in the spec nodes srv/vault and srv/vault/app. */
+#define KEY_RULE "/srv/vault/.*\\.key" CTX("secret_t")
+#define APP_RULE "/srv/vault/app/.*" CTX("public_t")
+/* A second regex spec stored in the same node as KEY_RULE. */
+#define PEM_RULE "/srv/vault/.*\\.(key|pem)" CTX("public_t")
+/* A literal spec, preferred over any regex spec regardless of the order. */
+#define LITERAL_RULE "/srv/vault/app/site\\.key" CTX("literal_t")
+#define OTHER_RULE "/opt/other(/.*)?" CTX("other_t")
+
+static const char file[] = "/srv/vault/app/site.key";
+static const char *const dirs[] = { "/", "/srv", "/srv/vault",
+				    "/srv/vault/app" };
+#define DIRS_NUM (sizeof(dirs) / sizeof(dirs[0]))
+
+struct result {
+	uint8_t digests[DIRS_NUM][DIGEST_LEN];
+	char type[32];
+};
+
+static char fc[64], local[64];
+
+static void put(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "w");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+}
+
+/*
+ * Load the given file_contexts and file_contexts.local, and return the type
+ * assigned to the file together with the digests of the directories above it.
+ */
+static struct result load(const char *base_rules, const char *local_rules)
+{
+	struct selinux_opt opts[] = { { SELABEL_OPT_PATH, fc } };
+	struct selabel_handle *h;
+	struct result res;
+	char *context = NULL, *type, *end;
+
+	put(fc, base_rules);
+	put(local, local_rules);
+
+	h = selabel_open(SELABEL_CTX_FILE, opts, 1);
+	assert(h);
+
+	assert(selabel_lookup_raw(h, &context, file, 0) == 0);
+	type = strstr(context, ":object_r:");
+	assert(type);
+	type += strlen(":object_r:");
+	end = strchr(type, ':');
+	assert(end && (size_t)(end - type) < sizeof(res.type));
+	memcpy(res.type, type, end - type);
+	res.type[end - type] = '\0';
+	freecon(context);
+
+	for (size_t i = 0; i < DIRS_NUM; i++) {
+		uint8_t *digest = res.digests[i];
+
+		assert(selabel_hash_all_partial_matches(h, dirs[i], digest));
+	}
+
+	selabel_close(h);
+	return res;
+}
+
+/* Count the directories whose digest differs between the two results. */
+static size_t changed_dirs(const struct result *r1, const struct result *r2)
+{
+	size_t num = 0;
+
+	for (size_t i = 0; i < DIRS_NUM; i++) {
+		if (memcmp(r1->digests[i], r2->digests[i], DIGEST_LEN) != 0)
+			num++;
+	}
+
+	return num;
+}
+
+/*
+ * A directory whose stored digest still matches is skipped by restorecon, so
+ * the digest of every directory above the file has to change whenever the
+ * label of the file does.
+ */
+static void check(const struct result *r1, const struct result *r2,
+		  const char *type1, const char *type2)
+{
+	bool changed = strcmp(type1, type2) != 0;
+
+	assert(strcmp(r1->type, type1) == 0);
+	assert(strcmp(r2->type, type2) == 0);
+	assert(changed_dirs(r1, r2) == (changed ? DIRS_NUM : 0));
+}
+
+int main(void)
+{
+	char tmp[] = "/tmp/digest-rule-order-XXXXXX";
+	struct result r1, r2;
+	unsigned cases = 0;
+
+	assert(mkdtemp(tmp));
+	snprintf(fc, sizeof(fc), "%s/fc", tmp);
+	snprintf(local, sizeof(local), "%s/fc.local", tmp);
+
+	/* Two regex specs of different nodes swapped within one file. */
+	r1 = load(KEY_RULE APP_RULE, "");
+	r2 = load(APP_RULE KEY_RULE, "");
+	check(&r1, &r2, "public_t", "secret_t");
+	cases++;
+
+	/* The same swap in file_contexts.local. */
+	r1 = load(OTHER_RULE, KEY_RULE APP_RULE);
+	r2 = load(OTHER_RULE, APP_RULE KEY_RULE);
+	check(&r1, &r2, "public_t", "secret_t");
+	cases++;
+
+	/* One of the two moved to the later file, and the other one. */
+	r1 = load(KEY_RULE APP_RULE, "");
+	r2 = load(APP_RULE, KEY_RULE);
+	check(&r1, &r2, "public_t", "secret_t");
+	r1 = load(KEY_RULE, APP_RULE);
+	check(&r1, &r2, "public_t", "secret_t");
+	cases += 2;
+
+	/* Two regex specs of the same node swapped. */
+	r1 = load(KEY_RULE PEM_RULE, "");
+	r2 = load(PEM_RULE KEY_RULE, "");
+	check(&r1, &r2, "public_t", "secret_t");
+	cases++;
+
+	/* The same swap, which changes the label of /srv/vault/other.key. */
+	r1 = load(KEY_RULE PEM_RULE APP_RULE, "");
+	r2 = load(PEM_RULE KEY_RULE APP_RULE, "");
+	assert(strcmp(r1.type, "public_t") == 0);
+	assert(strcmp(r2.type, "public_t") == 0);
+	assert(memcmp(r1.digests[2], r2.digests[2], DIGEST_LEN) != 0);
+	cases++;
+
+	/* A literal spec wins wherever it is. */
+	r1 = load(LITERAL_RULE KEY_RULE APP_RULE, "");
+	r2 = load(KEY_RULE APP_RULE LITERAL_RULE, "");
+	check(&r1, &r2, "literal_t", "literal_t");
+	cases++;
+
+	/* Only the order counts, not the line numbers. */
+	r1 = load(KEY_RULE APP_RULE, "");
+	r2 = load("# comment\n\n" KEY_RULE "\n" APP_RULE, "");
+	check(&r1, &r2, "public_t", "public_t");
+	r1 = load(APP_RULE, KEY_RULE);
+	r2 = load("\n" APP_RULE, "# comment\n" KEY_RULE);
+	check(&r1, &r2, "secret_t", "secret_t");
+	cases += 2;
+
+	assert(unlink(fc) == 0 && unlink(local) == 0 && rmdir(tmp) == 0);
+	printf("Digest rule order: %u scenarios passed.\n", cases);
+	return 0;
+}
-- 
2.56.1

