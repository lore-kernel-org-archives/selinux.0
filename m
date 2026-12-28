Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492173;
	b=c3gXc5cHDc77aEYeAQRBjmNu/gDQrQUirqyanFNmpU9gaUgPTRp8qwb9jEuAqeWQgLbY
	 j+lVuSQ2a9k7yf6+OZRj5hjcGbNymkjcjgqB4WAgiuFbQc7VqIh0MQN91SLbiLLIfJ7j8
	 Qbkae5X1Cy0BDqADg9s8LnBlEaPJCGu8MVG/Jv7ulWwqYeCM7Eva6j3YWj2yNMo5PVlL9
	 mPy2knpV1NHsGpbnsrriQnfO/nHoHT7yUfKY64ZycZMtx+CpI8SxVoy5ElzAx19TdPWxz
	 Jqf/9bp10fpzL11QVkxll5OANR1PJT4+FkClAXeKaJFNaan3zNTelelx67xpfup/C8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAlTebRud4Z0g4sIIIZseFpbl4EzKCiVxEumcJwMb6w=;
	b=Qr9L8xPrB9C19UnBt5Lg0nns49ZUJ/FbnXp0chBDYyYD0RV4b+qvqQBvF2XmWOjsSBCd
	 70xmy+6eYnWIvxyeZsfyey+5aTcBGE6zxv8+U5Pco++Wnnhmr+7VGfzG6dKT/t3NS9vWM
	 w3wN4MaaQ9CKA4Buu2Bdm1NPMFz6zme0C671J4W//awgV5NNVUY6UR4Z/gETZTXNz5mIJ
	 TrKFl7tQuBsrC82iqjxH4/XDr+g1kiw0YyWffrlHOut/7c/GBY9WlRVa8gOn+68AWNd0i
	 V50YZZw9yg516bfaxJF7NSAz1+F5hgURdFHyGSzCn3ecgFnRPOocdwJd9MCqU/dcNqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEurFvta;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6CE606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6CE606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEurFvta
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9528b562a48so671864585a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492172; x=1799096972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAlTebRud4Z0g4sIIIZseFpbl4EzKCiVxEumcJwMb6w=;
        b=NEurFvta1aPwmojp4DIaB2aTkSeS8g+mSbZFKNbrSSOog8U48aR1rhWRqDcQJxtTxU
         CPygg+RQLRaQbRad8Ch3JP9y4mfEti5rPR/rcLx8QenQhG6eGwBrVk4D6PX6i3wof5ON
         xn3QJtnexFN24+99VpXJkLvLy0q4wXt1qtQ/dO9nC7pUnMafPpBvrjULOugoDbjr5YYO
         MzqC1kHCirWzfqEyVj0a/i80h/i1k7Kd4FP03DTIys1Byu7FnNKr9+Ka4liH6DB3CUTp
         kkC3buewLSFz3pU/eECKsioNGXwyHwP+QEJtiCmcKcyRVsNNMoN+VRZ2+4AdDfdZRehZ
         Nvfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492172; x=1799096972;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAlTebRud4Z0g4sIIIZseFpbl4EzKCiVxEumcJwMb6w=;
        b=I+CtOLN7/cYoUY15XrknAXG/z4IamAafKtKzEBk1YrWID+64OV/x4ne655hqfJqcj4
         ev3jBL55/8f6KcE0yUdudZWgGuymtNnW5PNntsowwTMBYxV/0z3ByH0F9WGafM1vO9ty
         hnVwIKfAZ+9tNmkcc+UzJn5pEv2O/CHgI4TLJPv/Jkb8M6msC55ZflDkP/opVipxU10U
         3J2Hyo8hUHJCWaKkn8TPkWnfEJVNCMvsfHlzdZx4WftUTBqzhPCri3+XcPX998QdEGkw
         AHkxGpvg4h0PruH6B8355xFTtrjWyoFRkkj30nsOJCMjBLvHh/HwRuh9DG9t1LIaPjf2
         NaFw==
X-Gm-Message-State: AB4q+uGp+wV4CO9G32DUCDwtfd15pqjln5U+5EjlLpDKhXz5fdsTSxOZ
	JbgaF8ewaNwXAPL3DNkWjsrWrKM/6zwEht/f0AgjxXXZzKqk00sHGT9+PRedSQqI
X-Gm-Gg: AZFdTZffQom5VPQjgaUQjby2nx8FMy5UvT8L4eG75GHaaybiG/uUX9UpvI9t4E37vll
	RV0HsVbKypyo2bDIRPMezoxvyX02ksl5ixG1SypnLhFtOuzWZeMWJPlmfevUvLbgmrI9vjbpk4l
	QykKty/eex8fiFbfPzoJ/pHkmpir0RzyzM8mEYYv6c0dCfPy2tVeozaKztwb11v1HeDAYODS0pn
	TWxaqEVyurpeHdja7rhYZaMteGeUZ43a6vu/YyUAH9qazGHXl7pgqiURJRsiTgoVnLZ60M6JNcm
	SEjxCn6xo79l7NkOiJ/+coFY/OcYqhutYO5YJftW8Upyn1VhTDc15n8LohrDpIBpR8BNLumRjk8
	lZOrqeRYpS1MTllkmw1a1iq3EmHY/yQYczYy0cR71Uljk57O2GOp9unvE0Mcq2B8Np0VkbbN+51
	/HdMVAOFf36h7Gh444FM1AWGR2dMeH4mKSVFfNxpmHgoH7D1hArUNDNlnVgyrci/C5r7F63enMr
	UFmcRSUPNEMwQPPfSIwHyQJahaBfINP24AeuobubQgckMwMLEzr5qSh198MJtMO7f0gQovmjWD6
	xj7/1+IFeNmcjv7C5RyFaLKn0vgQs+IJh/kT2mk5txc6QCKW/9Wpw0Blp0mlyxFC6NMwQqXlt4u
	KhNub+4ar9ASTMIUijr44/JHi44yKorRuFMaJULqKpEQQSFScfDY1z09Ktus8iNbyYTNzZWIhnG
	tOckWzEW+Zb7I834uZP/VcLk7lB8FsTSyIH7Cp7U0V996NH+VmKPFQYkoKX/lHJAtbC+DA
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr4498296785a.36.1798492172087;
        Mon, 28 Dec 2026 13:09:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 240/423] libsepol/cil: check the categories of a context against the user's range
Date: Mon, 28 Dec 2026 16:03:11 -0500
Message-ID: <20261228210648.3758819-240-stephen.smalley.work@gmail.com>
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

secilc compiles a context whose range has a category that the range
of its user does not have:

    (userrange u ((s0) (s0 (c0))))
    (portcon tcp 22 (u r t ((s0) (s0 (c0 c1)))))

and libsepol refuses to read the policy that is written:

    libsepol.context_read_and_validate: invalid security context

The range of a context is compared with the range of its user by
the sensitivities alone.  Compare the categories as well: the low
level of the context needs all categories of the user's low level,
and its high level may have none but those of the user's high level.
As in libsepol, a context with the role object_r may have other
categories.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-DF4E9X8E
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c     |  33 +++++++
 libsepol/tests/libsepol-tests.c   |   2 +
 libsepol/tests/test-cil-context.c | 153 ++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-context.h |  10 ++
 4 files changed, 198 insertions(+)
 create mode 100644 libsepol/tests/test-cil-context.c
 create mode 100644 libsepol/tests/test-cil-context.h

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index 8d1ff9177bce..662458e4fc93 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1222,6 +1222,39 @@ static int __cil_verify_context(struct cil_db *db, struct cil_context *ctx)
 		}
 	}
 
+	/*
+	 * The categories have to be within the user's range as well: the low
+	 * level needs every category of the user's low level and the high
+	 * level may only have categories of the user's high level. As in
+	 * mls_context_isvalid(), this does not apply to object_r.
+	 */
+	if (role->datum.fqn != CIL_KEY_OBJECT_R && user_low->cats != NULL) {
+		cil_list_for_each(curr, user_low->cats->datum_expr) {
+			if (ctx_low->cats == NULL ||
+			    !__cil_is_cat_in_cats(curr->data, ctx_low->cats)) {
+				cil_log(CIL_ERR,
+					"Range %s is invalid for user %s\n",
+					range_name, ctx->user_str);
+				rc = SEPOL_ERR;
+				goto exit;
+			}
+		}
+	}
+
+	if (role->datum.fqn != CIL_KEY_OBJECT_R && ctx_high->cats != NULL) {
+		cil_list_for_each(curr, ctx_high->cats->datum_expr) {
+			if (user_high->cats == NULL ||
+			    !__cil_is_cat_in_cats(curr->data,
+						  user_high->cats)) {
+				cil_log(CIL_ERR,
+					"Range %s is invalid for user %s\n",
+					range_name, ctx->user_str);
+				rc = SEPOL_ERR;
+				goto exit;
+			}
+		}
+	}
+
 	return SEPOL_OK;
 exit:
 	cil_log(CIL_ERR, "Invalid context\n");
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 6b843297458d..2393b5caaf0d 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -86,6 +86,7 @@
 #include "test-cil-tunableif.h"
 #include "test-cil-userlevel-range.h"
 #include "test-cil-template.h"
+#include "test-cil-context.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -203,6 +204,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_tunableif);
 	DECLARE_SUITE(cil_userlevel_range);
 	DECLARE_SUITE(cil_template);
+	DECLARE_SUITE(cil_context);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-context.c b/libsepol/tests/test-cil-context.c
new file mode 100644
index 000000000000..4aae229ccf63
--- /dev/null
+++ b/libsepol/tests/test-cil-context.c
@@ -0,0 +1,153 @@
+#include "test-cil-context.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+/*
+ * staff may use s0 - s0:c0 and secadm s0:c0 - s0:c0,c1, both with the roles r
+ * and object_r.
+ */
+static const char base_policy[] =
+	"(mls true)\n"
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(category c0)\n"
+	"(category c1)\n"
+	"(categoryorder (c0 c1))\n"
+	"(sensitivitycategory s0 (c0 c1))\n"
+	"(type t)\n"
+	"(role r)\n"
+	"(role object_r)\n"
+	"(roletype r t)\n"
+	"(roletype object_r t)\n"
+	"(allow t self (file (read)))\n"
+	"(user staff)\n"
+	"(userrole staff r)\n"
+	"(userrole staff object_r)\n"
+	"(userlevel staff (s0))\n"
+	"(userrange staff ((s0) (s0 (c0))))\n"
+	"(user secadm)\n"
+	"(userrole secadm r)\n"
+	"(userrole secadm object_r)\n"
+	"(userlevel secadm (s0 (c0)))\n"
+	"(userrange secadm ((s0 (c0)) (s0 (c0 c1))))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sidcontext kernel (staff r t ((s0) (s0))))\n";
+
+static void quiet_log_handler(__attribute__((unused)) int lvl,
+			      __attribute__((unused)) const char *msg)
+{
+}
+
+int cil_context_test_init(void)
+{
+	cil_set_log_handler(quiet_log_handler);
+	return 0;
+}
+
+int cil_context_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy together with the given statements. What compiles
+ * must also make a binary policy that libsepol reads: sepol_policydb_to_image()
+ * writes the policy and reads it back.
+ */
+static int compile_with(const char *statements)
+{
+	struct cil_db *db = NULL;
+	sepol_policydb_t *pdb = NULL;
+	void *image = NULL;
+	size_t len = 0;
+	int rc;
+
+	cil_db_init(&db);
+
+	CU_ASSERT_FATAL(cil_add_file(db, "base", base_policy,
+				     strlen(base_policy)) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_add_file(db, "statements", statements,
+				     strlen(statements)) == SEPOL_OK);
+
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK) {
+		CU_ASSERT_FATAL(cil_build_policydb(db, &pdb) == SEPOL_OK);
+		CU_ASSERT(sepol_policydb_to_image(NULL, pdb, &image, &len) ==
+			  0);
+	}
+
+	free(image);
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/* Whether a portcon statement with the given context compiles. */
+static int valid(const char *user, const char *role, const char *low,
+		 const char *high)
+{
+	char statement[128];
+
+	snprintf(statement, sizeof(statement),
+		 "(portcon tcp 1 (%s %s t (%s %s)))", user, role, low, high);
+
+	return compile_with(statement) == SEPOL_OK;
+}
+
+/*
+ * The range of a context has to be within the range of its user, which
+ * includes the categories: the low level needs the categories of the user's
+ * low level and the high level may not have any but those of the user's high
+ * level. libsepol refuses to read a policy with any other context, unless its
+ * role is object_r.
+ */
+static void test_cil_context_user_range_categories(void)
+{
+	/* within the user's range */
+	CU_ASSERT_TRUE(valid("staff", "r", "(s0)", "(s0)"));
+	CU_ASSERT_TRUE(valid("staff", "r", "(s0)", "(s0 (c0))"));
+	CU_ASSERT_TRUE(valid("secadm", "r", "(s0 (c0))", "(s0 (c0))"));
+	CU_ASSERT_TRUE(valid("secadm", "r", "(s0 (c0 c1))", "(s0 (c0 c1))"));
+
+	/* high level with a category that the user's high level lacks */
+	CU_ASSERT_FALSE(valid("staff", "r", "(s0)", "(s0 (c1))"));
+	CU_ASSERT_FALSE(valid("staff", "r", "(s0)", "(s0 (range c0 c1))"));
+
+	/* low level without a category of the user's low level */
+	CU_ASSERT_FALSE(valid("secadm", "r", "(s0)", "(s0 (c0))"));
+	CU_ASSERT_FALSE(valid("secadm", "r", "(s0 (c1))", "(s0 (c0 c1))"));
+
+	/* object_r contexts are not held to the user's range */
+	CU_ASSERT_TRUE(valid("staff", "object_r", "(s0)", "(s0 (c1))"));
+	CU_ASSERT_TRUE(valid("secadm", "object_r", "(s0)", "(s0)"));
+
+	/* named ranges and contexts */
+	CU_ASSERT(compile_with("(levelrange lr ((s0) (s0 (c1))))\n"
+			       "(context ctx (staff r t lr))\n"
+			       "(portcon tcp 1 ctx)\n") != SEPOL_OK);
+
+	/* another labeling statement */
+	CU_ASSERT(compile_with("(sid unlabeled)\n"
+			       "(sidorder (kernel unlabeled))\n"
+			       "(sidcontext unlabeled\n"
+			       " (staff r t ((s0) (s0 (c1)))))\n") != SEPOL_OK);
+}
+
+int cil_context_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_context_user_range_categories",
+				test_cil_context_user_range_categories)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-context.h b/libsepol/tests/test-cil-context.h
new file mode 100644
index 000000000000..2d72cde6dfd4
--- /dev/null
+++ b/libsepol/tests/test-cil-context.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CONTEXT_H__
+#define TEST_CIL_CONTEXT_H__
+
+#include <CUnit/Basic.h>
+
+int cil_context_test_init(void);
+int cil_context_test_cleanup(void);
+int cil_context_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

