Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492109;
	b=jICkhYvGa+JS0ma/YqetmwEMjPMt6S/9T6bhYW+luoqfDBH+qOsuUczg/I0iYFR6GwG2
	 V2FPQu4uCXz0gwXk4bB6VFadbUF7BmBBLxJVnOn0ePsAa5hhZZvOZVHFGb7Ox3rHBx8YR
	 JX9AUpm7xP431P3l/KVHGqAcCtr8n47NQtBH2Ha1DEFYVN/pPfFmTWhskxOphHJTXQ5pY
	 JXJtZMrIeMhhrlCAERcypGZMx5W78P0Zc2srYsrU0FBy53QYap2DbexlGcmC6hGONHsrv
	 3c/KaAQEC2AgdfGn29zoOfNGxsLDWCibmT5qp6Tm9JGlT9TsWR7Qtxa1xZWxkvJARrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nq9EvANlZ8pr2b42OhqTY3ipAB9Tq1fgqfrf/CBJ7dg=;
	b=B7AuxuP4HTj/kKFXyl0oZYB+Ar/NSPMq7fj9B7gBTNYTdkfT/EWgC7boLYuHBcRCWtmK
	 aoFSzMYlGhqAGLjcRMh/jQaFvPis0SQRsOp0ZUK/yS839ulHlEGwKMgx1sNnL/w8joLtf
	 PlJD272dTLBCRwislczi04TE+g6retv1yxu/ZZVhzVfDXCpzLnMB82ry9PrGf3Irpa6RX
	 drBYRh7Pm8XjSR7Sn18BafTjCbOKbFCZXf4/6fx64xDstiaZ9gyHNLUry1SpqTpfOQL/A
	 SOfqVpAK/Y+0DIgszbWRGk4e51dFT47bzq27EgZJXEvdB/lWRKbmUAo4Ap/qNFrAHzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhETGrUx;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E70606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E70606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhETGrUx
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5603e0fe3bcso64482201cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492108; x=1799096908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nq9EvANlZ8pr2b42OhqTY3ipAB9Tq1fgqfrf/CBJ7dg=;
        b=QhETGrUxbaCXXMyIFlJV+PyNj/vF4zd/hdGQW8cUUiNzmqGOHmDu6Jl3Z0NJsSYiEn
         U1Z/0Aly1O/ScxulTnLFQTJ9W5Ylnh6HfZMrhLhqJYIA+sRw3wZ7KmDsRVK5LiAdDmis
         qU2lcFVcCqFYkg01WV007Kr8gboPZJb39lR2V5FVUHbdwJdN3cy16aCM2AFCiajDPhQ4
         gQRlyN4PX4RJ0ieOBtsyjf6a2BkRDNl7+qofTWozru7J7Zku9lpmkIFd5sPMYrL+U7W3
         AR3FVUzKdwmlByr7c6/7moRB8bPGwUhDBMi/mwgGytlwCzPAzlUQy2OAKIpjkiduYe3H
         RnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492108; x=1799096908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nq9EvANlZ8pr2b42OhqTY3ipAB9Tq1fgqfrf/CBJ7dg=;
        b=LOOwCcDBoAnWpAAJ90+4cH5O8H475l5WiYRsV144ixFZehfP+yPqDQXqaSds52OM3k
         1QsuXwxGY1EmZDdyYcj9xmWpp6+LmgBkxXeMHdtPDi6wbR/FosU4KF6pWFGkCfK/AO/P
         T0YdPHVZ+Q6FYFpmIlLUREZq4XU1XOdM6N0iTLsda3iXc97Z1CbZytLaaKBMxXgk0pVP
         HranqSAXlaJ6MeFo25k/zG/wmbNaaEihm244pNIzP+YeeMK+LeqzPL2EjGXr1xNkQ2RI
         avOTrboN0Mug1SW2IZVFrU3K8f4iOuCglHPL0mEbxMaG6KTGGl3zDdcdKHPJHAEtOTIb
         hZ2A==
X-Gm-Message-State: AB4q+uF2zT8u18tJ1bjmprCMhWFOQcuTlQ6a2OXwR/nIqqTnM0vH9qsx
	TnHSs2t/x5IoqHFpZHfRuojKwTyITJJok8ZrRecWH6X3yyQXwyMiG8LXwr/PPKIO
X-Gm-Gg: AZFdTZeBOHgDu2zdDTu0DsaumDv7HDCD8UTlRAEMbqFl1JUmH6VZ/aS8r+kOSrhavUM
	PQezgoFch1+6YfNm2U7SBFGA6va6f8sc5rHD9g6k7CJnYj0gOGZy6v03pl0WuBvMAgs+uSmf9kD
	qdgNfuVvgqGRzLkFOvvtUjfSMq4/eRw+g4Xt2fW7jZOOOzMXtxUQiDH7KGlmTuY+vk5nakxfpMM
	Fr8yfF+ehmeD56pn5csADrzrHa0coD+T9mqvr3NaOJ/E+rjUx3mEPBcaQkGJoGu+UZHrT66Okde
	PYFX9+3kQpDwTrWUiP4gM9leUhZY/rj6fPTFj8ZG0srDwMyIgkRVPNWScSXxSyM4klOuNr0clcp
	clsOcuw6DRDCnCGgZk/e300jLsvyL+bp9Bc4acQ+nPXFNd9bjJC7NLdf3Th6HIeM6PRCUE/cjk4
	4m/VsdENnEbeTlx/tD9YAcyM2L2ewZkcwiuOETHUXRR0rua4Rk2rOGXhl79FQWgbD+ap1kMzJ2z
	0KddmmVRPQiwyqPdmKEgWCl3X5eSJj1pgIHBknkvUfOJpdRCkLi+zmcGiRl7lqise1GAWI5sVGt
	rUukQaySNFl8TMhyD3Z6RqEN12MVuMtKqmIXjLilu5WTLdNdoUsF0G9HtKcGx+5qVqml1kva3IY
	c6DL4b3ToV8Q2EsLIt6cYGq1C1d8KyHkSI/I/04uD4zUwN+hcSx9/X+UnF7YAIwPMZeqPvKlDMc
	qjjYb91uBvOOfZP0mQEQLNfsS553uyZocyTuZ51z1o5G1wWIfFf8lCDuqCGKdt9/4TFiy3
X-Received: by 2002:a05:620a:2699:b0:95f:d652:8d7c with SMTP id af79cd13be357-95fd6528e34mr1357047985a.55.1798492107991;
        Mon, 28 Dec 2026 13:08:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 130/423] libsepol/cil: refuse a macro or block that "in after" puts in a macro
Date: Mon, 28 Dec 2026 16:01:21 -0500
Message-ID: <20261228210648.3758819-130-stephen.smalley.work@gmail.com>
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

A macro may hold neither a block nor another macro, and secilc refuses
both when an in-statement adds them:

    (macro setup ())
    (in setup (macro helper () (allow t self (file (write)))))

    macro is not allowed in macro

With "in after" the same statement compiles without a message.

The check is made for the nodes that the resolve walk visits below a
macro, and after the pass for the after in-statements the walk does
not enter macros any more.  The contents of those statements are only
copied into their targets once the walk of that pass is over, so no
walk sees what they put into a macro.

Enter macros for one more pass.  That pass resolves calls, and leaves
the calls inside of a macro alone.

Fixes: 68573634b4c3 ("libsepol/cil: Improve in-statement to allow use after inheritance")
Reference: ANT-2026-CBZXMKTF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c |   6 +-
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-in-macro.c | 173 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-in-macro.h |  10 ++
 4 files changed, 190 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-in-macro.c
 create mode 100644 libsepol/tests/test-cil-in-macro.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 7d9f432f4d1d..8959df7d73a2 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -4401,7 +4401,11 @@ static int __cil_resolve_ast_node_helper(struct cil_tree_node *node,
 	}
 
 	if (node->flavor == CIL_MACRO) {
-		if (pass > CIL_PASS_IN_AFTER) {
+		/* The contents of after in-statements are only copied once the
+		 * CIL_PASS_IN_AFTER walk is over, so keep entering macros for
+		 * one more pass to check what was added to them.
+		 */
+		if (pass > CIL_PASS_CALL1) {
 			*finished = CIL_TREE_SKIP_HEAD;
 			rc = SEPOL_OK;
 			goto exit;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 492c0edf64b3..f9c361321ba3 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -52,6 +52,7 @@
 #include "test-cil-policy.h"
 #include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-emptied.h"
+#include "test-cil-in-macro.h"
 #include "test-cil-write-ast-classorder.h"
 
 #include <CUnit/Basic.h>
@@ -129,6 +130,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_policy);
 	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_emptied);
+	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_write_ast_classorder);
 
 	if (verbose)
diff --git a/libsepol/tests/test-cil-in-macro.c b/libsepol/tests/test-cil-in-macro.c
new file mode 100644
index 000000000000..37b18eb3cab1
--- /dev/null
+++ b/libsepol/tests/test-cil-in-macro.c
@@ -0,0 +1,173 @@
+#include "test-cil-in-macro.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read write))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(macro helper ()\n"
+			   "  (allow kernel_t self (file (write))))\n";
+
+/* An after in-statement may still add what a macro is allowed to contain. */
+static const char after_allowed[] = "(macro setup ())\n"
+				    "(in after setup\n"
+				    "  (type t)\n"
+				    "  (call helper))\n"
+				    "(block b\n"
+				    "  (call setup))\n";
+
+static const char before_macro[] = "(macro setup ())\n"
+				   "(in before setup\n"
+				   "  (macro helper ()))\n"
+				   "(block b\n"
+				   "  (call setup)\n"
+				   "  (call helper))\n";
+
+static const char after_macro[] = "(macro setup ())\n"
+				  "(in after setup\n"
+				  "  (macro helper ()))\n"
+				  "(block b\n"
+				  "  (call setup)\n"
+				  "  (call helper))\n";
+
+static const char after_block[] = "(macro setup ())\n"
+				  "(in after setup\n"
+				  "  (block sub))\n"
+				  "(block b\n"
+				  "  (call setup))\n";
+
+/* The calls come first, so they are expanded before the macro is reached. */
+static const char after_call_first[] = "(block b\n"
+				       "  (call setup)\n"
+				       "  (call helper))\n"
+				       "(macro setup ())\n"
+				       "(in after setup\n"
+				       "  (macro helper ()))\n";
+
+/* The target macro is only there after the blockinherit has been resolved. */
+static const char after_inherited[] = "(block t\n"
+				      "  (blockabstract t)\n"
+				      "  (macro setup ()))\n"
+				      "(block b\n"
+				      "  (blockinherit t)\n"
+				      "  (call setup)\n"
+				      "  (call helper))\n"
+				      "(in after b.setup\n"
+				      "  (macro helper ()))\n";
+
+/* The target is an optional in a macro that nothing calls. */
+static const char after_optional[] = "(macro setup ()\n"
+				     "  (optional o\n"
+				     "    (call helper)))\n"
+				     "(in after setup.o\n"
+				     "  (macro helper ()))\n";
+
+static const char *expected_msg;
+static int expected_msg_found;
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (!expected_msg)
+		fprintf(stderr, "%s", msg);
+	else if (strstr(msg, expected_msg))
+		expected_msg_found = 1;
+}
+
+int cil_in_macro_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_in_macro_test_cleanup(void)
+{
+	return 0;
+}
+
+/* With msg, compiling cil has to fail and log msg; without, it has to work. */
+static void test_compile(const char *cil, const char *msg)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "in.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	expected_msg = msg;
+	expected_msg_found = 0;
+	rc = cil_compile(db);
+	expected_msg = NULL;
+
+	if (msg) {
+		CU_ASSERT(rc != SEPOL_OK);
+		CU_ASSERT(expected_msg_found);
+	} else {
+		CU_ASSERT(rc == SEPOL_OK);
+	}
+
+	cil_db_destroy(&db);
+}
+
+static void test_cil_in_macro_allowed(void)
+{
+	test_compile(after_allowed, NULL);
+}
+
+static void test_cil_in_macro_before(void)
+{
+	test_compile(before_macro, "macro is not allowed in macro");
+}
+
+static void test_cil_in_macro_after(void)
+{
+	test_compile(after_macro, "macro is not allowed in macro");
+	test_compile(after_block, "block is not allowed in macro");
+	test_compile(after_call_first, "macro is not allowed in macro");
+	test_compile(after_inherited, "macro is not allowed in macro");
+	test_compile(after_optional, "macro is not allowed in macro");
+}
+
+int cil_in_macro_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_in_macro_allowed",
+				test_cil_in_macro_allowed)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_in_macro_before",
+				test_cil_in_macro_before)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_in_macro_after", test_cil_in_macro_after)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-in-macro.h b/libsepol/tests/test-cil-in-macro.h
new file mode 100644
index 000000000000..98bd98c883fe
--- /dev/null
+++ b/libsepol/tests/test-cil-in-macro.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_IN_MACRO_H__
+#define TEST_CIL_IN_MACRO_H__
+
+#include <CUnit/Basic.h>
+
+int cil_in_macro_test_init(void);
+int cil_in_macro_test_cleanup(void);
+int cil_in_macro_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

