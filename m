Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492135;
	b=YKorfIsXAhoz+7hO3jQgmX7TNuHmqfNZoEUUarTz0+wj6OuICTd3F1X4In21K59ACxLO
	 8kP7gKiV77uoxWiRi31rDm+rFbZ9dhrWyST3af5MPWgpsRjWnuFLTLGJCPpeHOrcP9ETF
	 2zt1hjX5ieI9gz+ezL9RUoGUnzznjNHqYFlDgG5Y0XmgcaOftCgVuBQh1OjMf14JNpFRp
	 lWodZGtvNnvAWNIwjCjN95QbC1jsRcYHHl25jKVRCAohWl7oOY8krfeXyyUkxYrddfxEy
	 1Z2y1mE2DrX7IRbkQdV+iyKhxL5Z83qZEXmBwYmm4VC9pDNffJ68CwmeLPRAz/86VFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OAcl+yfmc3vOFTwwNtFoh/wGi1/ot6khf3usJUEVL50=;
	b=bq2pUut08HZC598kOKiWob0ezfnvE0zfLjVtwuYIA5SkHlXFLmLhG0E/ArGV/L50Mox+
	 eTh8wEWzPYeEfZjrzl5l7kNpmHiv/57eRb2pgLC93W26ZcAcYhSnGPuYAc1CjHzoWG27o
	 o/PSUBSE8cyNNB07E2qmOGAcTADgf5XOicSEe1UIS7zHaKRmflCmpnFUXVweKq9w15k98
	 swCpzneXjply9CWR9bDt44kQMTQwarWmhAiPrst7xyMFeRLbrIpjmxfZKrVePMixunO4K
	 nw+EqDlUcqjcopGVBpZYEABYm9UkcnXUDIvXbNNCw1+qbPJ3zWL6favDkFYPNxUEXwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/dsPmKw";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0321606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0321606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/dsPmKw
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-95270c9b52eso632425585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492134; x=1799096934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OAcl+yfmc3vOFTwwNtFoh/wGi1/ot6khf3usJUEVL50=;
        b=y/dsPmKwwJYbbc6nM82neuvN3+weRH4PxIxCFUKAB/kyintzDyij2L/jl7YPOeILHf
         pptTY/V0d8TYXyhTMVo6XgU0pVXBom2BUL14TixxyyiD8h9fAX3vFYUTeI/henW5KvEy
         iuHDrYYct/bDKH2agNseugc6tgUKJsUwPAkgaT/pqt4ZTbEXpRsh8kr0P4BMrslkKp0/
         OreibQI7jIMgXHvN8JvUTWs63/tcOVZzebt15/NinK1ukoe93UhPnQGZMzvOdxBlz8Bc
         qSYm9sO1WFM9CNR9iVG88ca8pQ0bOJbsXSx8mRgBz0ZfmZ049pRVibSfqf8zAAx4/DOT
         ik7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492134; x=1799096934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OAcl+yfmc3vOFTwwNtFoh/wGi1/ot6khf3usJUEVL50=;
        b=ThONlhkzAhrHvKfsmoM7V8XIMycIfMLYWE+ixfDJaHRHK8fNexSUFpLJYO67LlnUw+
         FCtreQF6A17vb7ntlnTXVUrZRk6mhZ5fY5PsRW4W9FcqLKMeoPkKu3Q0TLEc4SLsxbpn
         Vkgrfee+i20c0FksHTzJUlF0BtjNWygXhXbVuMYKi+rdDfrelCwiPb2IMlEo/u9vwheW
         26RK5Pb4ONDq/UELPWo/cBZL2KBZnky99pKeLKC6w1ARlGz2IZYTgm8XkT0slyptIwd4
         WB6wMnhuAaL66iBQNhejgBTaMpoL3RsYxv9I7VF1qIjh8x4J+AxgoJge+j2kkV3R+lEt
         mMEQ==
X-Gm-Message-State: AB4q+uHZFUz2huVYpHD61HmjH+vI632/CsqvG1bR7lRVynnl0Jgjr/K4
	2xKM6Jd4MwRTsUsZrvBpFYSXOQOF8f9a8JxarFJ7ipFeiOrgBpxw9guB44z3WrfI
X-Gm-Gg: AZFdTZfq1/yL+SSAd/tg0298XjbDwdpeuqG5jwJhV4xRPojLsB1d+lSJjt9mZpOfXDv
	1gkRCIubfbJnNeTsAxQnUay4/i/XvdDE+B/ha+HjDq7wNUhQjQzwdv9Mkr7fqPSdPVoEU0KBCtf
	D1kBmqDu17Nzq2Y2OqPt05YqtO8tNuvz3RDzGbrIeAvxpHF+V7+DlP37uM54rYaMV6N1p6JLqp8
	mIa2+kaxUppSppXAI5sHe/D2RQozwVLQ2Os9aur7/klMRF7V3qpY0SpnhCXxkj7YzhgoxWAwhyU
	WxRxFrGpvyEPXUVlihmm1FjyR31uA6PePjY5bHcehgHcNgEI4zqyiIHSJeqF5o15qsHPlCUHoCl
	NdWLXbOQPcvqtjbw9+hJ7DFwirWP71lg+l00QrMWkhHGso98tKtWzZ9sY2qqvFQA+v7w9nS7sQe
	kedb9Zankddu/yigjXEy2MqALLBbQfc+Z6bPnsY8Vr91EWKVtj2dwZ9zgj7J7bYUt9n4O5+dZBc
	pgeOIk5v2+GQIhYPkRkYaC2xVTczk0wLhkmzwCPbJkCJi2zYzsH9e7DsZKHaYUWt8C4wUGyG2oS
	5r6i7IA65XP2/OtjaL4VtB2MWAaPEI2YYLv4ZUQPz1bFbNs/z680gxL/Yuq7O3QMpX0sD+//PV0
	OPbtAzbHfHTcV+c0m5uCjC0CqinjFHNOqxMnizFXocZ0NpY2aytU0m2XCM5rYN8aZHd+hOwSZhr
	t/ripdvokspMt7QrxB8ZdPwVCqWvpQndHUrhzA+51Y5hWIR0WmvhoisCyC5++YdClqB+Mm
X-Received: by 2002:a05:620a:440f:b0:950:fc70:1b67 with SMTP id af79cd13be357-95627c1e8acmr3629412585a.4.1798492133663;
        Mon, 28 Dec 2026 13:08:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 174/423] libsepol: write no booleanif without rules when converting to CIL
Date: Mon, 28 Dec 2026 16:02:05 -0500
Message-ID: <20261228210648.3758819-174-stephen.smalley.work@gmail.com>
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

A kernel policy can hold a conditional without any rule, e.g. when
the only rule of the conditional is for a set of types that turns out
to be empty and the policy was built without optimization.
"checkpolicy -C" on such a binary policy writes

    (booleanif b
    )

and secilc refuses it, as a booleanif needs a true or a false block.

Leave these conditionals out, as the converter for modules does.  The
boolean is still declared.

Fixes: 70a480bfcd46 ("libsepol: Add ability to convert binary policy to CIL")
Reference: ANT-2026-PJ6J61XQ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_cil.c                  |  5 ++
 libsepol/tests/libsepol-tests.c               |  2 +
 .../test-kernel-to-cil/empty-cond.conf        | 33 +++++++
 libsepol/tests/test-kernel-to-cil-cond.c      | 90 +++++++++++++++++++
 libsepol/tests/test-kernel-to-cil-cond.h      | 10 +++
 5 files changed, 140 insertions(+)
 create mode 100644 libsepol/tests/policies/test-kernel-to-cil/empty-cond.conf
 create mode 100644 libsepol/tests/test-kernel-to-cil-cond.c
 create mode 100644 libsepol/tests/test-kernel-to-cil-cond.h

diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index 9c984cfeebdd..6bd4220d7ad5 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -2369,6 +2369,11 @@ static int write_cond_nodes_to_cil(FILE *out, struct policydb *pdb)
 		expr = cond_data[i].expr;
 		cond = cond_data[i].cond;
 
+		/* CIL requires a booleanif to have a true or a false block */
+		if (cond->true_list == NULL && cond->false_list == NULL) {
+			continue;
+		}
+
 		sepol_printf(out, "(booleanif %s\n", expr);
 
 		if (cond->true_list != NULL) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b69b670dda3d..a59ddece682c 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -61,6 +61,7 @@
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
 #include "test-cil-levels.h"
+#include "test-kernel-to-cil-cond.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -153,6 +154,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_levels);
+	DECLARE_SUITE(kernel_to_cil_cond);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/policies/test-kernel-to-cil/empty-cond.conf b/libsepol/tests/policies/test-kernel-to-cil/empty-cond.conf
new file mode 100644
index 000000000000..4a66c2eec979
--- /dev/null
+++ b/libsepol/tests/policies/test-kernel-to-cil/empty-cond.conf
@@ -0,0 +1,33 @@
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
+type sys_isid;
+type cond_tgt_t;
+bool empty_cond_bool false;
+bool used_cond_bool false;
+allow sys_isid self : process transition;
+# the type set is empty, so this conditional is left without any rule
+if (empty_cond_bool) {
+	allow { sys_isid -sys_isid } cond_tgt_t : file read;
+}
+if (used_cond_bool) {
+	allow sys_isid cond_tgt_t : file read;
+}
+role sys_role;
+role sys_role types { sys_isid cond_tgt_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-kernel-to-cil-cond.c b/libsepol/tests/test-kernel-to-cil-cond.c
new file mode 100644
index 000000000000..0b569832b9d0
--- /dev/null
+++ b/libsepol/tests/test-kernel-to-cil-cond.c
@@ -0,0 +1,90 @@
+#include "test-kernel-to-cil-cond.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/kernel_to_cil.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+int kernel_to_cil_cond_test_init(void)
+{
+	return 0;
+}
+
+int kernel_to_cil_cond_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * A conditional whose only rule is on an empty type set is kept in the kernel
+ * policy without any rule. CIL has no syntax for a booleanif without a true
+ * or false block, so the CIL writer must leave such a conditional out; what
+ * it writes has to be accepted by the CIL compiler.
+ */
+static void test_kernel_to_cil_empty_cond(void)
+{
+	policydb_t basemod, expanded;
+	cond_node_t *cond;
+	cil_db_t *db;
+	char *buf = NULL;
+	size_t len = 0;
+	unsigned int empty = 0;
+	FILE *out;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-kernel-to-cil",
+			     "empty-cond.conf"))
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
+	for (cond = expanded.cond_list; cond != NULL; cond = cond->next) {
+		if (cond->true_list == NULL && cond->false_list == NULL)
+			empty++;
+	}
+	CU_ASSERT_EQUAL(empty, 1);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_cil(out, &expanded) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "(boolean empty_cond_bool false)\n"));
+	CU_ASSERT_PTR_NULL(strstr(buf, "(booleanif empty_cond_bool"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(booleanif used_cond_bool\n"));
+
+	cil_db_init(&db);
+	CU_ASSERT(cil_add_file(db, "empty-cond.cil", buf, len) == 0);
+	CU_ASSERT(cil_compile(db) == 0);
+	cil_db_destroy(&db);
+
+	free(buf);
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+}
+
+int kernel_to_cil_cond_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "kernel_to_cil_empty_cond",
+				test_kernel_to_cil_empty_cond)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-kernel-to-cil-cond.h b/libsepol/tests/test-kernel-to-cil-cond.h
new file mode 100644
index 000000000000..edfc60718cb4
--- /dev/null
+++ b/libsepol/tests/test-kernel-to-cil-cond.h
@@ -0,0 +1,10 @@
+#ifndef TEST_KERNEL_TO_CIL_COND_H__
+#define TEST_KERNEL_TO_CIL_COND_H__
+
+#include <CUnit/Basic.h>
+
+int kernel_to_cil_cond_test_init(void);
+int kernel_to_cil_cond_test_cleanup(void);
+int kernel_to_cil_cond_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

