Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492116;
	b=PkBprLMuYWQ1Dc4yI3pvKo48fDH5LZbvQu3ZZ6hTou5NQGA+HEFPzTVHBrVx/oZa8Ycx
	 cztZnIXq0ONIHjp4thlfRxNhvqNF0twRV9UZ2RARceiF5oZuD2DUWfFR7CtgdYlp+YAkc
	 AknYTzGeTrfP5p+5CAM5AzGQq8ENUVgMjhPg44AzyLKcXHBVcOx49LC/umeG8eCxxRIoR
	 ojIyoBA17l5OOTLhpkO6W9r2mL8KVrG1oF6ssAtXDlmEGepkL/COL15ldxqsKK7zt3kCm
	 0P1MARGZ+UvDDNRgqFVMtE/PmkGBhfZ+tXXYl3AQ08bmIovpDkQH5Ah9DmjrRmnhHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7oRvjLkfxHOXP+a7z9Uw2JPYu2ZGrIprIeInYNFCnQM=;
	b=xuSDZit6XwOXJVGAJ5/Y8Pv2An4syy2W8cVCdjq+TdsqNuI59bRJ+1Z7tk/TNa7r0OXy
	 VkiqVJQgAqQJWWTY8h2zw4EOYIlWz74ZflZxc5lfX/T5dQEv83zRd+9vSCJ3z2BR2Idce
	 2shDuA6bO8U4aZ/P2Qp/ecPEsHuDVIx5QY9V3pU+tC8E1jaUVZx5SoQJU5h3nJz88KQf+
	 8u7AaRewaxZm/K42UoqI+i6+s0ysS6HuzrfeHxXikSisjaQI81iYr7dz1JHnrArWVxRtW
	 q0rcFLFo0QsIHHE8p+py1gV4ESBLBLw0AlhAQjzhhLP727rnssKV/+5Ysu2ixCVVRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0X3ut8z;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D848606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D848606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0X3ut8z
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-95460a4e78cso689563785a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492115; x=1799096915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oRvjLkfxHOXP+a7z9Uw2JPYu2ZGrIprIeInYNFCnQM=;
        b=I0X3ut8zjok2/aa4gW5Afe6W+gm/EWrL52NxWq2lMnjz47QRzQbgjJ5u07GzQQ/NbP
         kbQluY2mLghb+jqBJxTgiStFANFJ5/dgNixLOvor10QmwkcgGJE8dZljLS0iATcuqC2U
         7CCzvBBQwjsHqaWgdJWJ5PyMLKMFPBJCNk/Tq1AUpF+EQygiLkqiNuS54rurZDzwN8Wl
         vy3VuBKrKKObeQmH+MTO9JhY3zCimST1Q3udeMIej+JAIRXd2Whx8kqPZ/2By2ZTNHmS
         HevMiHASoZa4bZ6seOpUaRDDDQJkQlxcR4erupDCiC3XjO9u3w0tZGDu/q5RT/BJzuKZ
         OaaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492115; x=1799096915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oRvjLkfxHOXP+a7z9Uw2JPYu2ZGrIprIeInYNFCnQM=;
        b=R2IwA/R072p56hVoUwft+f8zZAj5/M/+zPh7fUQ+xpcv0x12g5Zm5Zf6N4PkT97Ouf
         +eDUlX2er/EvUxRZ+IyCuvu4xMIhyw5C5IpNOC+u5vQac4uIsCLaYIynRTEvHotoQZcQ
         gsDU4GEqf68RZ/35wYnfC6qLg/1jvnsEM4RTM/I5w4y0EAuXE6J0kq/SO1hTdjgZXETP
         ennQvLHxOdINVvvFYKdPapJdw2PRgqRA4WyIRbEBHmIoukYzuZMnWleg6e932Zb9zuyI
         qgfjdX+EKfsPCHia5ibJMuTPV/06El/6l7ipqHlFlhd33WjMXUGGyxxT4auYTwg4EWHl
         BH2Q==
X-Gm-Message-State: AB4q+uFvW434IJVRq4DMTkBoUneaxFPREP+MazEdoxfXHz0hhDyrFGJU
	LA5FeBIRYFjuUWO3snlc4LNJrQYOrf6e7oVX320huhqX1XI4nEvvaYG7ZfV/Id0t
X-Gm-Gg: AZFdTZc+QrPm4aC4tQ22zNpJliFuTfm6IXNvdKl5vIWZ0dg+IJd4sEObniVqf1JrMG2
	afu2BGzUvLoRk1IteVSuc1J+v46Jmr36sMAf3nqcL4YMcYx6lX23b/WkatfOIbqnftYcFnPNyuq
	H9m1SBPkd6ZxGGf0Z/vUuFLdUYhVcRr9GH3kx93hFUccNfJSBRRBFcQ7EoEXmuYImu7T5qIR42s
	1whn/mr3/Q8Ey9jDDnLmw+M7rEG7gaOwg9vrIvmIonZJJBQO3LdgToGybvhQceGbyZlrnK3+qvt
	JVfqfjoftCgDoQw79/OPWpfMStbH88sG6Q9XeoKrdNTokm53eUmw2tDIeZhH22fJn5EVFy49Qf/
	uuoao0mAXPVosKW0DIUtun/g9oN1rxKBQ6F/WXXvJkZEHgJhjDJi7xTiJDfj02NUiDcCT3RmrYw
	LYQw1MPWsWwk79UbWKhNvWqxR1fIGYYILbXcXUuV3vhGiFjGCr84WvxXDbtYhEW+8lRaPhw6Dot
	AFpdTdYokHJgAe68DGKGhKbzTKvmwu9dCjXLgZA7uPPyw3pOD5fMnLL0lpmOAq9zxt/qSo8I/j5
	2AIZCKV6wTzBqwZ6SkSySyGOdnCTj9QDWs1VOeh3pisHEgYTRjbBLfXxcBNPHSFcGsz2MFbcSfd
	5jYc1FTFM44tdBnZchXzfssvfKjeAj0Xv93gDiZFSRdohb4IQLCafBr/quBIxXQhfvafEpFMDrc
	sOsZQKbnWf8S1rZ4WDlO6f1xgpVV9unBPRtisbdXR7HJotrgC3i1hsznkoUyTPR8wnhOSN
X-Received: by 2002:a05:620a:258f:b0:944:941:c060 with SMTP id af79cd13be357-9562b2684e2mr3873760185a.15.1798492115193;
        Mon, 28 Dec 2026 13:08:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 142/423] libsepol/cil: check the depth of validatetrans expressions
Date: Mon, 28 Dec 2026 16:01:33 -0500
Message-ID: <20261228210648.3758819-142-stephen.smalley.work@gmail.com>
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

secilc compiles a validatetrans or mlsvalidatetrans statement whose
expression needs more than CEXPR_MAXDEPTH entries on the evaluation
stack, e.g. six comparisons nested to the right, without a message.
libsepol does not read the policy that is written, and no tool that
fails on it names the statement.

The expression of a constrain statement is validated before it is
added to the binary policy, the one of a validatetrans statement is
not.  Validate it as well.

Fixes: 685f577aa01e ("libsepol/cil: Validate constraint expressions before adding to binary policy")
Reference: ANT-2026-7JOWZ1UE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c           |   8 ++
 libsepol/tests/libsepol-tests.c         |   2 +
 libsepol/tests/test-cil-validatetrans.c | 141 ++++++++++++++++++++++++
 libsepol/tests/test-cil-validatetrans.h |  10 ++
 4 files changed, 161 insertions(+)
 create mode 100644 libsepol/tests/test-cil-validatetrans.c
 create mode 100644 libsepol/tests/test-cil-validatetrans.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 48ae1eeb715b..4a32d27c6b6e 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -3688,6 +3688,14 @@ cil_validatetrans_to_policydb(policydb_t *pdb, const struct cil_db *db,
 			free(sepol_validatetrans);
 			goto exit;
 		}
+
+		rc = __cil_validate_constrain_expr(sepol_expr);
+		if (rc != SEPOL_OK) {
+			constraint_expr_destroy(sepol_expr);
+			free(sepol_validatetrans);
+			goto exit;
+		}
+
 		sepol_validatetrans->expr = sepol_expr;
 
 		sepol_validatetrans->next = sepol_class->validatetrans;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 7c2aea9afd3d..7f2c1a10d177 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -54,6 +54,7 @@
 #include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
+#include "test-cil-validatetrans.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
@@ -136,6 +137,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
+	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
diff --git a/libsepol/tests/test-cil-validatetrans.c b/libsepol/tests/test-cil-validatetrans.c
new file mode 100644
index 000000000000..fa30289f1c41
--- /dev/null
+++ b/libsepol/tests/test-cil-validatetrans.c
@@ -0,0 +1,141 @@
+#include "test-cil-validatetrans.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read))\n"
+			   "(class dir (read))\n"
+			   "(classorder (file dir))\n"
+			   "(classmap files (read))\n"
+			   "(classmapping files read (file (read)))\n"
+			   "(classmapping files read (dir (read)))\n"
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
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(allow t self (file (read)))\n";
+
+/* Right-nested, five operands: the stack grows to exactly CEXPR_MAXDEPTH. */
+static const char max_depth[] = "(or (eq u1 u2) (or (eq r1 r2) (or (eq t1 t2)\n"
+				"  (or (eq u1 u) (eq t3 t)))))";
+
+/* Left-nested, six operands: the stack never holds more than two entries. */
+static const char left_nested[] = "(or (or (or (or (or (eq u1 u2) (eq r1 r2))\n"
+				  "  (eq t1 t2)) (eq u1 u)) (eq r1 r))\n"
+				  "  (eq t3 t))";
+
+/* Right-nested, six operands: one stack entry more than CEXPR_MAXDEPTH. */
+static const char too_deep[] = "(or (eq u1 u2) (or (eq r1 r2) (or (eq t1 t2)\n"
+			       "  (or (eq u1 u) (or (eq r1 r) (eq t3 t))))))";
+
+int cil_validatetrans_test_init(void)
+{
+	return 0;
+}
+
+int cil_validatetrans_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy with one rule. When valid is set, the binary policy
+ * must be generated and readable again; otherwise generating it must fail.
+ */
+static void test_rule(const char *keyword, const char *class, const char *expr,
+		      int valid)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	char cil[256];
+	void *data = NULL;
+	size_t len;
+	int rc;
+
+	rc = snprintf(cil, sizeof(cil), "(%s %s %s)\n", keyword, class, expr);
+	CU_ASSERT_FATAL(rc > 0 && (size_t)rc < sizeof(cil));
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "rule.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	rc = cil_build_policydb(db, &sepol_db);
+	if (valid) {
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		/* Writing the image also parses it again as a check. */
+		rc = sepol_policydb_to_image(NULL, sepol_db, &data, &len);
+		CU_ASSERT(rc == 0);
+	} else {
+		CU_ASSERT(rc != SEPOL_OK);
+	}
+
+	free(data);
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_validatetrans_depth(void)
+{
+	test_rule("validatetrans", "file", max_depth, 1);
+	test_rule("validatetrans", "file", left_nested, 1);
+	test_rule("validatetrans", "file", too_deep, 0);
+}
+
+static void test_cil_validatetrans_classmap_depth(void)
+{
+	test_rule("validatetrans", "files", max_depth, 1);
+	test_rule("validatetrans", "files", left_nested, 1);
+	test_rule("validatetrans", "files", too_deep, 0);
+}
+
+static void test_cil_mlsvalidatetrans_depth(void)
+{
+	test_rule("mlsvalidatetrans", "file", max_depth, 1);
+	test_rule("mlsvalidatetrans", "file", left_nested, 1);
+	/* Without MLS the statement is left out of the binary policy. */
+	test_rule("mlsvalidatetrans", "file", too_deep, !mls);
+}
+
+int cil_validatetrans_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_validatetrans_depth",
+				test_cil_validatetrans_depth)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_validatetrans_classmap_depth",
+				test_cil_validatetrans_classmap_depth)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_mlsvalidatetrans_depth",
+				test_cil_mlsvalidatetrans_depth)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-validatetrans.h b/libsepol/tests/test-cil-validatetrans.h
new file mode 100644
index 000000000000..3b1e445eaab0
--- /dev/null
+++ b/libsepol/tests/test-cil-validatetrans.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_VALIDATETRANS_H__
+#define TEST_CIL_VALIDATETRANS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_validatetrans_test_init(void);
+int cil_validatetrans_test_cleanup(void);
+int cil_validatetrans_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

