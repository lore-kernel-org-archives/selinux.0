Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365412;
	b=Ai/4QPm2XlyKEG4daiOKZc36qyE1oZNncDcs2Z2XOmekV5Ek9dZMAWeJy7a3DLja0S0R
	 accgnEAaWa/eBVaTWXaSuGSEfMbgb4zNlMP8QhM6ljR8P47sP1d1vjJuiqAOjKAVrmvka
	 F78a4rEpsASD91vXwGQr/fZOGEX2U/aOOVdkm+h1dRBSCF5BvlNUqoP3bRDBQRrH4Tvaa
	 MaqNn92QKx/+tEjTYMg+lJ2UMbOvQmLQ420S6RTI48xQzFJeEDMlJzrtQgqasBuFyDoOh
	 qJYLhqhQgslHgo44kyYIbv5QuKWjJOMhEVcw5qSf4vOzoOA/Q/mKyba2oCerUDsOI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
	b=i9BSjhYm+UFetFtnAEy6URss2jvVHGHuBlMjDdG3NNOX0y+MADkXqUIOs0q2QzrnWl7E
	 Ce3lJbFNZcFUaoY9hj3dRWzJt6wsRw4dFHPRqc7NGhjastTv7cFVWhp2uqhXFbO4DaYkc
	 V8d2PN6bKlvUCmbqCCs4wF+/WFW12VQ/SiArqxzIcdo6dkk4pfcx3VPkymhGa2r6ZqnhN
	 t/dbJs7VGBRlHaJIX5anqwGIOn1lEHS0BRodwQNn9GrliAgH2+N+Mwy1YIqFvZFZCYVI3
	 jPLg0TUvXEQobsMAAkfiwtQcs70+c34MyzweXbsnqYHul6Rqxs52pZEbEaGsE5lgKKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2bILTmO;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5C9606A327
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2bILTmO
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94958650b09so115873285a.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365411; x=1797970211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=u2bILTmOgnn1RhS261XvDX7d2fWX3YZBAAzjWsOx4TM20gxkfA+IiJewspHDKnrKQm
         /ZU2Qodk+s8edstG/TAmaJMIQ9HEnfhgbk4yQnrD4joWsqDYRexwf8YDlL9z1EdQ2pcL
         PCnc0tHZymmcNxRCMi0MSyNB51+/AYfHzOT3qFm7vrC0jGJ5kDIs6nC/Tn+CgfWVlRpu
         hFFuYIbxB9VwWgwivp2RpJP3dbF6I2qknrumEQYg8Hfy+7qBrArhHLNY2HNfvRArJunb
         /Ltp4LM3ofsnnWY1YxyuesPErTi4OzamRaO39rr4W7kLrBEKRbq5/kyBWVzYD4Lw6ojx
         EIqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365411; x=1797970211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yHl0KbExCHIFRmEcJ2Htqk5Yt5TwnseLZDTKxCXc20Q=;
        b=obkx2NVFbVWoFgeUwPW15cfIdy12q5CJiyCqXZwLq4pRuCSG49cs/VQ5B2/Q0pf+OS
         2nnwoX4flS7rfHmHUDJqsuRU2/LplunWjyGVJRLnkIDEAMNuySKLEJgDN3/weeAqY/iG
         esI5g5WNFZsCwYfmKynCuNE8YrG8AVJ3z1D3IkM+XFAjKo8a8m5wjwSF+gdPcmM8InAg
         pmRC3UkGSsy58qUStONBhUT0IB1N/nvd4ho0zgY+0MshVebT1KXPElaVf8S+2/taF9gs
         G3Cp3Kih6qOIuTD4ZIMQW5p4jBkp+xTGEQrRnowjVdl97dvQKX3lyxgwzSbnIC2RoYH4
         tbOQ==
X-Gm-Message-State: AB4q+uE4JuIzmnjOIyaZuw0kJprlvMBV3SH5lHdPdMISA/RPfjywaC5t
	nrFsvLu7Y+7ykRMbOWb11+BPX/Rk+Wkc5qCQQ0t9axtMosdcPj0GiWY8Kv8ehtpl
X-Gm-Gg: AZFdTZep6SO/jrvH86oOJzNiDxU5G1jgvYlywKQq75JdecMGf7EsSsYHjRj70dT3BNH
	owm0WNfyF1nqs9z0UwXUkhabrQrjagbCy6PbHz65fasF5fXM+uWrddUCdnWuTNJZH+M7FyIJrP1
	EciDUhM46EaXcmCv5Vx4jNcM/V11vhqJLooEo/sn0IvhCax4tkhnVkq4brvwS4YwURri2nKA+s5
	9sX501/s6W27as/0AWUFDaHPiFupovMPbKZcHNbzC/71oBbZKxX7leiORLEXp8DaEiTgfoktFn+
	6IQ7gGOEopNgpLh87yFwlBxydqr+O1k3nx+xfevgz6/76ZUWCbX1v5b5ISPBDwvKikmdtWHkLqb
	s6dZLLjTN9UnqGxgu0O+srPNYHYNxuIFDEd3TlKfcmPUnX9DdPrLfzkvurI4rdzS15HQhyOV/5z
	WDDeXQoDV3AgGKy24eRfs0IcUeFQ47A0smMaBb93o38lfZ16nxQr+jIP5r2UcsorhfAOy90ZHZx
	oLUpQD4JJNt9wEYQ53FqXKMFlwianPnLNta8P6Kd683uTYe+yAqFt6KydhIDYcb316fVQTT0FDF
	yn/p1FoArt8viu0Hl5Z0QGRw5za2vc1DD5zmTQUSOVv4OtM6NR54VkaKgPWdI5B5CTKz+akCEEA
	qvB99sQDwXIjiR2YC2PBIk4WKStsMvJ66PrabcLJZvAo8sYa4d8ZE6wvSg74kCpHrB5G+MrWUMf
	Dk+2So5DCvm2KpQabAcXNf084XyNZ/mlXFbv5MygYMy6aespQO2NVBpSwjwfNvTseaaSyiZAH5G
	uJktH7Fzz1v/s33sQ==
X-Received: by 2002:a05:620a:440c:b0:93c:8544:6ad8 with SMTP id af79cd13be357-94d4762f8cfmr49289885a.28.1797365411092;
        Tue, 15 Dec 2026 12:10:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 27/42] libsepol: strip all trailing NOTs when normalizing a conditional
Date: Tue, 15 Dec 2026 15:09:22 -0500
Message-ID: <20261215200938.397364-27-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

