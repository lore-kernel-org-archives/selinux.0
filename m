Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276841;
	b=w7I4CDsnaPP/sRGqixfMLXwToh+ggQteoebSPkY0lmDP5zIS9rxXYmxIjWcZy+Q4FcDJ
	 oH0ux3A0Vc2rrLmB/TN/uu2jn0KmBeScrPq7r95nWIUR+S9hEaqDLJgQ4lgOhho9yzfGI
	 Ta2LaK4ZbxvISSpzpFQFohkhDZW9ApzCfIXsIBP7GF4eNDQIDUUw8onDze5qswjPx/6sp
	 VOhEbalOMnpi920/+yk0ev+6sxXHjtEBjJF8LHx4jzDXIYzEwK2ks1AZQ1Tf4Iq7G/Dk2
	 CMhX+WUif6snBzujmy6VtNg4N6EMCXPqEBzLgVLXIjRq1t34PX2RyXo1Albtm5X2lkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
	b=mvPqUQceD+k+r5NASo7AqaMSL1LhNzXBH5TGCsjnHFglNwPgHSpLUHYd72FZZ9/Q6lZl
	 ZRvdNFIy5hOisRYrwa2tQQoEtEyrzYcdpm/J/InTVb/SohIHxu240DIsrUvBHJofKtc7t
	 3blxCgN3OAGsWdJ5xALMDy+26zehsyS81NmQPd6DPnM5QaHRnRHEBwbFuBg5xL04AMG3h
	 dFNdJkOujL6k5C9arkdKpttKrdC2ieJiCaW7xWsISkG0FOuY1LU18T5g2Cmo6fd1TiRIf
	 5TwaWPZ9ogLTF+PndJ+EtVJQ40ttZZPz6DAMrNGyJk1iUufP0mki1gY3CG8CRdXEjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekghekoR;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D098606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D098606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekghekoR
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55f19d45cf4so20212321cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276840; x=1797881640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=ekghekoRT7VX4EPPR+Vmx4/gFMbHlxXsf6GgiYVsByBp7S/OktccNXMp8B2Y8j4V43
         aKvFaVYfIFRoFCG7V7X4lDWLdFOG8slWjmkcKAaSbb7hsGn9ul872Yf088uvGUPxcbBy
         lTtKF0zTlkV3VbZZUWNIv3L49bowxoH7S81eqzXrv0pI3/q9PhRTlqVACD8SNYNBq3pS
         XcEvrxHvK8lBq3sS5Dqrk5NOfv9nIggmIfnIetDUBT9ySsWx0jhkNbX/UKY3vBz/s6UD
         HnRxNqtrkEjmSHm9HCnN17Ebcpz79xN+W4OetQ6NWpQ+O378fFXO5zZ0KSSIqfWEz/yj
         XdcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276840; x=1797881640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=t4FEJ2wusl5quGDQhZIIw3bUGfBx2ARk/Ebsu26dnDZ9jhrLWqjuI2Zcqr+5gl3f6f
         6pn9MD4cmXJXD1eyXFbq5OHigGvVEZ+Wj8/+UOqz1vXBk/9CMaqZ5afmBQewINGE0tgp
         KaYGG+/tHdHkfqOPkQx8n896y+MQawMrqAc7PTJEvqlovjN53tYt4O5tJrRoJlNS2kM+
         XX+KhEis2I5zVdRtThqRKeoe1pnEd2nfjdmvN3j54pfBm0R9S/xLQvUKbw835Fuu/+iA
         +ZtGl5LWX0rNdNTnsy75ksu0weyJf3B5V0vdbe35U+kMGyRPbBh5k4UPg9PhUuyxT1DV
         EkVQ==
X-Gm-Message-State: APuU4Z8X+SxpRMPbfSFn/NB98hFePjzMtgkmWVdbA/fK7C1x3B5K/GS7
	RFKImyddjGLTSrNDdNX+A7c4qygMevOhOnfI+ECuOfF0SB0Nho2/LSwcpZbtr2NN
X-Gm-Gg: AZFdTZf2HVDJ2GqS0jzh+mGaopP0FV1YrsyizoJNnZVS3pMkgYtWTpp8rImqjsMz/ha
	S3KHiIBiVHM4CqQLy4pD+05T6HxDPKk+0Em+7pT8FpoUZCn14/i0CIUxWgOuyUfsca3PQgHJZJu
	Q56ijB6rLyyv/YtRE5VByfgXkvwr3NtOD89KEWAMCi4BSnvKAd5ZUCvDu+VQh/mYdKJGhFbawP7
	meG2mxDtK5U9OztLnHOrXwhySpw6TkjwpPiOXNgDoe2Fpyrwmq3bkE4vgcognQU0U2dXbEabPxP
	wZyQYIKUFF6Q4B71lI5loiYGKVz9KlRKJyVWq+iQlwAvMmMbx6vTuUjm21GXXcBwnDJRv/JeBiY
	geGGf20bcNRNODteqNt/CjjKcO84FX0MQD9Ls3UKUA/f2kSjQmsFbiGetA0ybJrXXR3/TKrjUwE
	fmlcVs93ThZNldZt/QG5XiUmbumP1dBPfUYySztbUWA9b1VIZJKFaNM3cu7v/fGO7pz+HXIA3p7
	3ZL7nZBdw91IRtk9QJ3SKT5SERF/wdB+OAZ/yKDXvGvSqTRL22NL6h2fNQndaGqIk2Jk3XytTdJ
	TM5fXe1NwSoBJcvKnysLQ2Ck6sMiDmSksSn4aJhbDQXbgRDTPvDraH1GHZRLzSJp+c0nmX7yPE8
	fpIVHdtnpE45JXME2dgwCWoaDx+V0CfzB06q9Y3fkfhPdps8/u1xdDccjudUo486P6JctMdqliW
	0j2YgZHybTnANhKmOKrxloNTP94LJaNlEsXBjAeoK37rKE1hSMG8WIIhxy+QuFJIlZpYR15punq
	k1iOeOKn1OEZH1Qvw==
X-Received: by 2002:ac8:5d09:0:b0:536:6902:daea with SMTP id d75a77b69052e-5602fdffa87mr1216951cf.23.1797276840006;
        Mon, 14 Dec 2026 11:34:00 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 18/33] libsepol: strip all trailing NOTs when normalizing a conditional
Date: Mon, 14 Dec 2026 14:32:37 -0500
Message-ID: <20261214193253.234257-18-stephen.smalley.work@gmail.com>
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

