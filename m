Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437741;
	b=uIxO0GUEsDiqBKU5Y6fywUgkAjQKRqxD4Xb0XNVM/QFrZX9vll9g/pYbeuiwidA0Emm2
	 pGhL1wsOmunzlg1LJvn4nozxwLUnUAsI6QVhNlKR9hyODWq4C4vpzvqtaWSNjDyyl9hDC
	 U2BEaD4u+PCy7VE7jJdbgdA+blr52Arb9k/CTWFIe/zvaLojOStxgVCtbkjAF5w9fSH1X
	 HfxeNCMEiRfB78f6N9EHbrYG7X4HOow0HfayDU4IRL8LNU+n7mSzBpxHGggIn8kqyCR4W
	 m1PK9NOWrJvdtXyOcPzhmJyp5+uOJq2457D6pHJppp+w8fpviDwjGkuRJuuDU4HtEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
	b=whGr7a0Y5wmziuAtPCP0/rDsfzeHNpzxclUxPt4MQ9GebpACySJwWl8ndb+EbVWet0BX
	 +BQAJLZoCVDrdSUopwVfwGY91E0C/II76oJQmWFb43007QOGlgO/is6jMzDq6edC09FP+
	 krG3haOAUOXECK2onVSctm0zksVcTePmtaYb5BDSRC6YD2YV2zAtldkU9AbNTN3gl5spV
	 39xbU0NmnD/K1x7EBEggNA0cnaUWz1X5atfNj4f4pbCOrWQvQFZWLRAQmL4TXJPUGtTNb
	 lfWzex7A8iSLw9zgCYbEbMRXFinhQMjP4QrEG/kVK2ra9oiAn/YnRYaveYMxGcZIBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL4dAwDh;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8FF606A32E
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kL4dAwDh
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923e570583cso16143186d6.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437740; x=1798042540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=kL4dAwDh/4SZzf/2cMVVWGgWMMMGgRghjuAmgIuXkWFu77tpOknACEuZtA1gi9fRKB
         5t0Sbd3aUrWKY/ugR+GAsToM97uYMS+xkA1YD0vUnqbB4/h/c7Hq9KKAtuB2GATE+95x
         t5pYoARLGH38n59IN26vMn/CiolfsSWm8Z3F8mSw9+gB2Wn0N3V49Jjdd0Z8fMp+HFkf
         yu0IcWGrSokekC672TrBW0oO4GY23lnx9tEwh4MR3xvS/pKTbXxPXV08pSbH6yrJfD0s
         cmCOYiq00U12v8SLjFab/ta67PIiLxUE/+7R8rERiVijZLEuzAGpUXx0VdLyt+cCL4N2
         4ivg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437740; x=1798042540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=xvFWvrrwx7GHYIwtfAn9RDtdj8vgODxpE2XqE5qkBHcqWZYsidzotRRZl3o6lwDYgB
         DBPqWK7m5IHoWAYftyQWqiZOT+Cpiso7uS9ouKTjffJSXi7KeKRGUV06lLJtzOrmUghL
         +IW0v2BWmj6S5bf2gXNpN+MEk0nOUf5NU1+HM/8R/gtre7LRXTisaz4fYqAvUUZmcTd4
         7D9sqGWvB6zkRCyBIM6R8esE1USkc9wDRH0YQt8gOxEFf6sB2tBHsR7mR9TlEnYB+Tbq
         uKjfJdy29lkS+m9OtVb2scEY5vjeeRUff0Yz92QoLNYsIGANP5lJio7eO3JTO5bLXTte
         XqPQ==
X-Gm-Message-State: AB4q+uE2tc1l3kv1DJL95VxhmUW2Cw1VH4ACAtuDZRot9fKnP6GFgLiW
	9oJRBonVBDIDCwuPZosXz6SVpf/qfbt2QiV7TVzjpMGSF26/aCo8KmuUYP3/gZT9
X-Gm-Gg: AZFdTZflgc8FZzoNIxjuJx3jZveioxgcJq5v3KVqKSUD9EYyrCiZ5gVmwr6ZyroRGZA
	YEX/B8dEXA1f9/tcaWrZwgolVreqMz7BKrPtUDeTeUbdaLjxuIlT13R/PbiUCYL4nWjv8E3UCrn
	9ySnykrIABlWOCrGGCGEPv3WM7iSmE0WNEtMd4INoBl78MJi+t+vIWQNamHH0yuGWN+3i77zzaG
	oWqpVFWNXP5FLc/RNfDPccRjcxQWO2hBwKv7h2TithujKi5zYgPLJyH3yBImbjSK5dSgO5yx+TZ
	Mip6PBjEuNt8XkrJa14coHlvnagLHZfyX+cnShSmkbHM9mZIt6miVVzKkcwq7W0zDdKHizwai7P
	62VuM6XjGzU8BlWNWNklrk8ys8ANkSQE8b8C6OAkLj0Ek2hO+OEmFt24RXgAEVJExuV6X60Io3J
	/svVJXS2OEeetNgQF8ePncesfV+KF8HdvMx841zfQ/E/6MxjVjXe9dOJcOV8nxnvjnjJlNJGnam
	R2G8AnUZqlVMBt9KqufxMCO+PcW0PKe5nIrKnb14bb9GI//Uq42gWOktWRxHXVtz5Lv92pb4vGD
	PyOZJC6UJEfFBA4bg69fifl5i6Dfvjl1ussLEN0BoPg460yArW2cRroahgoyFXG0RuW2+fSu0jX
	fnZwLm3BtcaFy1tGABF4L5UGvxHGqRkdN7D3z1A4BL7oJEdjvfw9L5vyW3Un5aBbaJJt8E3Bzak
	ktPkHFoOe0NrVt7lLi9OXGA03cTuB7+Y6xkItV/tDf7i/hBwJ625SlEjzo40DImmhXIswT
X-Received: by 2002:a05:6214:43c1:b0:924:498f:65fd with SMTP id 6a1803df08f44-924498f669bmr748236d6.42.1797437740388;
        Wed, 16 Dec 2026 08:15:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 20/34] libsepol: strip all trailing NOTs when normalizing a conditional
Date: Wed, 16 Dec 2026 11:14:55 -0500
Message-ID: <20261216161510.920406-20-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

cond_normalize_expr() turns "!expr" into "expr" and swaps the true and
false lists, but it removes only one NOT per call. A conditional compiled
by checkpolicy passes through it four times: in define_conditional(), in
cond_normalize() during linking, and twice in cond_node_copy() during
expansion. The last of these, in cond_node_map_bools(), works on a
temporary node from cond_node_create() that has the expression but none
of the rule lists, and the node of the output policy is then looked up by
the expression of that temporary node. If a NOT is still left at that
point it is removed from the copy while the swap exchanges two NULL
pointers, and the rules end up in the wrong branches of the output node.

As a result

    bool b false;
    if (!(!(!(!b)))) {
            allow a_t b_t:file write;
    }

is compiled to "if (b) { } else { allow a_t b_t:file write; }" without
any diagnostic. This happens for every conditional enclosed in four or
more NOTs, and in three if it only has an else branch, because
define_conditional() then adds a NOT of its own.

Remove every trailing NOT in one call and swap the lists once for each,
so that a normalized expression never ends in a NOT and normalizing it
again changes nothing. The CIL compiler calls it once and derives the
swap from the lists, so it was and remains correct; the expressions it
writes for such conditionals no longer keep the remaining NOTs.

Add a test that compiles, links and expands conditionals with zero to
eight NOTs, for both default values of the boolean and for a conditional
that only has an else branch, and checks which rules are enabled.

Reference: ANT-2026-17MJSD55
Fixes: 13cd4c896068 ("initial import from svn trunk revision 2950")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/conditional.c                    |  25 ++--
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-cond-normalize/nested-not.conf       |  64 ++++++++++
 libsepol/tests/test-cond-normalize.c          | 113 ++++++++++++++++++
 libsepol/tests/test-cond-normalize.h          |  10 ++
 5 files changed, 205 insertions(+), 9 deletions(-)
 create mode 100644 libsepol/tests/policies/test-cond-normalize/nested-not.conf
 create mode 100644 libsepol/tests/test-cond-normalize.c
 create mode 100644 libsepol/tests/test-cond-normalize.h

diff --git a/libsepol/src/conditional.c b/libsepol/src/conditional.c
index 248500fe2630..67f3d4777bed 100644
--- a/libsepol/src/conditional.c
+++ b/libsepol/src/conditional.c
@@ -353,16 +353,23 @@ int cond_normalize_expr(policydb_t *p, cond_node_t *cn)
 	memset(cn->bool_ids, 0, sizeof(cn->bool_ids));
 	cn->expr_pre_comp = 0x0;
 
-	/* take care of !expr case */
-	ne = NULL;
-	e = cn->expr;
+	/*
+	 * take care of !expr case: strip every trailing not, so that
+	 * normalizing the result again (e.g. a copy without the rule
+	 * lists during expansion) finds nothing left to swap
+	 */
+	for (;;) {
+		ne = NULL;
+		e = cn->expr;
+
+		/* because it's RPN look at last element */
+		while (e->next != NULL) {
+			ne = e;
+			e = e->next;
+		}
+		if (e->expr_type != COND_NOT)
+			break;
 
-	/* because it's RPN look at last element */
-	while (e->next != NULL) {
-		ne = e;
-		e = e->next;
-	}
-	if (e->expr_type == COND_NOT) {
 		if (ne) {
 			ne->next = NULL;
 		} else { /* ne should never be NULL */
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index e0d4b143e098..996b054a3e5a 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -19,6 +19,7 @@
  */
 
 #include "test-cond.h"
+#include "test-cond-normalize.h"
 #include "test-ebitmap.h"
 #include "test-linker.h"
 #include "test-expander.h"
@@ -73,6 +74,7 @@ static bool do_tests(int interactive, int verbose)
 
 	DECLARE_SUITE(ebitmap);
 	DECLARE_SUITE(cond);
+	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(expander);
 	DECLARE_SUITE(deps);
diff --git a/libsepol/tests/policies/test-cond-normalize/nested-not.conf b/libsepol/tests/policies/test-cond-normalize/nested-not.conf
new file mode 100644
index 000000000000..97b914be9085
--- /dev/null
+++ b/libsepol/tests/policies/test-cond-normalize/nested-not.conf
@@ -0,0 +1,64 @@
+class process
+class file
+
+sid kernel
+
+class process { transition }
+class file { read }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+# Source types name the branch that holds the rule.
+type true_t;
+type false_t;
+
+# nested_not_test(number of NOTs, the NOTs)
+#
+# Every conditional has a boolean of its own, as conditionals with equivalent
+# expressions are merged into the first one seen.
+define(`nested_not_test',`
+bool off$1_b false;
+bool on$1_b true;
+bool else$1_b false;
+type off$1_t;
+type on$1_t;
+type else$1_t;
+if ($2 off$1_b) {
+	allow true_t off$1_t : file read;
+} else {
+	allow false_t off$1_t : file read;
+}
+if ($2 on$1_b) {
+	allow true_t on$1_t : file read;
+} else {
+	allow false_t on$1_t : file read;
+}
+if ($2 else$1_b) {
+} else {
+	allow false_t else$1_t : file read;
+}
+')
+
+nested_not_test(0, )
+nested_not_test(1, !)
+nested_not_test(2, ! !)
+nested_not_test(3, ! ! !)
+nested_not_test(4, ! ! ! !)
+nested_not_test(5, ! ! ! ! !)
+nested_not_test(6, ! ! ! ! ! !)
+nested_not_test(7, ! ! ! ! ! ! !)
+nested_not_test(8, ! ! ! ! ! ! ! !)
+
+type sys_isid;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-cond-normalize.c b/libsepol/tests/test-cond-normalize.c
new file mode 100644
index 000000000000..458243cc9b3f
--- /dev/null
+++ b/libsepol/tests/test-cond-normalize.c
@@ -0,0 +1,113 @@
+#include "test-cond-normalize.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+
+#define MAX_NOTS 8
+
+extern int mls;
+
+int cond_normalize_test_init(void)
+{
+	return 0;
+}
+
+int cond_normalize_test_cleanup(void)
+{
+	return 0;
+}
+
+static void check_rule(policydb_t *p, const char *src, const char *tgt,
+		       int enabled)
+{
+	const type_datum_t *stype, *ttype;
+	const class_datum_t *tclass;
+	avtab_key_t key;
+	avtab_ptr_t node;
+	int actual;
+
+	stype = hashtab_search(p->p_types.table, src);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(p->p_types.table, tgt);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	tclass = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	key.source_type = stype->s.value;
+	key.target_type = ttype->s.value;
+	key.target_class = tclass->s.value;
+	key.specified = AVTAB_ALLOWED;
+
+	node = avtab_search_node(&p->te_cond_avtab, &key);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(node);
+
+	actual = !!(node->key.specified & AVTAB_ENABLED);
+	CU_ASSERT_EQUAL(actual, enabled);
+	if (actual != enabled)
+		fprintf(stderr, "allow %s %s:file read; is %s, expected %s\n",
+			src, tgt, actual ? "enabled" : "disabled",
+			enabled ? "enabled" : "disabled");
+}
+
+/*
+ * A conditional expression is normalized several times on its way from the
+ * source policy to the kernel policy, the last time on a copy that has no
+ * rule lists. Each rule must stay in the branch it was written in, however
+ * many NOTs enclose the expression.
+ */
+static void test_cond_normalize_nested_not(void)
+{
+	policydb_t basemod, expanded;
+	char tgt[16];
+	unsigned int nots;
+	int odd;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-cond-normalize",
+			     "nested-not.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	for (nots = 0; nots <= MAX_NOTS; nots++) {
+		odd = nots % 2;
+
+		/* the boolean is false, an odd number of NOTs makes it true */
+		snprintf(tgt, sizeof(tgt), "off%u_t", nots);
+		check_rule(&expanded, "true_t", tgt, odd);
+		check_rule(&expanded, "false_t", tgt, !odd);
+
+		/* the boolean is true, an odd number of NOTs makes it false */
+		snprintf(tgt, sizeof(tgt), "on%u_t", nots);
+		check_rule(&expanded, "true_t", tgt, !odd);
+		check_rule(&expanded, "false_t", tgt, odd);
+
+		/* only an else branch: the compiler adds a NOT of its own */
+		snprintf(tgt, sizeof(tgt), "else%u_t", nots);
+		check_rule(&expanded, "false_t", tgt, !odd);
+	}
+
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+}
+
+int cond_normalize_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cond_normalize_nested_not",
+				test_cond_normalize_nested_not)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cond-normalize.h b/libsepol/tests/test-cond-normalize.h
new file mode 100644
index 000000000000..45f56c2cada7
--- /dev/null
+++ b/libsepol/tests/test-cond-normalize.h
@@ -0,0 +1,10 @@
+#ifndef TEST_COND_NORMALIZE_H__
+#define TEST_COND_NORMALIZE_H__
+
+#include <CUnit/Basic.h>
+
+int cond_normalize_test_init(void);
+int cond_normalize_test_cleanup(void);
+int cond_normalize_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

