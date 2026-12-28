Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492111;
	b=kDMOZpK5hRAumLMl/28VfcHdaOW4mbjqXf072DDM6/ZcQ1HE5L9iciIOmnao2aNmw/Xg
	 DBQjTTCbxw7OKI5iEjEAKz46ThNovFQivf/qr/1X3MeWN6XRl0N2tS2oarM/w3T78659K
	 RNTemI/Wr1QtROEQhGXzuOCwv9bkNbVOkFghqEJOSQsOaOcBmwTJZeiuuKaVMTU3NRTgI
	 Yo+cvn0c+D5w9D7nxcsr5JBn2S5pmum3UlIQQRUvXRpSfFaJxyTn+GToCCtoEqN2SuAag
	 fl/J+ayoNQjxi642M2uADrjFDkpPS6WWLwH78LD64yFYJyF8oNXn+BUeftIZggauX2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aJv77nMUtT9gStisffw53pjy4Uudefo+OUwuzeh/mVc=;
	b=s+s14hQ+cWl3nbDVLS6dILxFrOhm6/xuWAAs1YVCDwwYKxD8VEarRlI13lgw4VqsIFNm
	 hKxvwmQthJ2a7iG/6PqMRW+/YEDX97uAn2TI6qspHXAm60qAbfbD+cKCooxnEezw2PjPU
	 QC7GQcrEzJZvfjmL3wsawNu5pVcr+iXBIP9zzj5Zuhnmk+L3KW/eiaXWCpdd4VNXziTLr
	 XdseLMkolBIrU05W/FeWWasLtex7jLbkG9kk/rogGpX4z677ZavC6BGQcw8YIUVkR+NC4
	 S+HNaWbLVuhOlzFZNR2WFntQl7F3sEc1pYRLdCYj5KJuBjFPPvCkElZdT1vA3uLkorQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t42qpamE;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F67E606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F67E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t42qpamE
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-953020da262so852555885a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492110; x=1799096910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aJv77nMUtT9gStisffw53pjy4Uudefo+OUwuzeh/mVc=;
        b=t42qpamE6crZMg4VRnflCmn1FqKhRWK+rj3xxavFgbcYntlQLqJA485SBrbFFFNiRT
         16xKTJg/yBOgioiX6ppbUgbbj4Hvh+Odu/aM0S7z5lM+DZ9KFRxNM2dIdsXNmQajIL9i
         Hr8azGefuCJKMqgfsO3SxZ4d9V10ncCYOKv23/S5pCUAnThalw18Tn4iT2rVDvp+QvMf
         +1wnVtXU4VToSpnoYHll3Q/pcPS2p3YRSnBPaNEaazq5fGgYnRkeqw7ByaRSRLLTM6Jp
         bRYF3ubqrAC7aT2jRuJMtKYGoCk+mlbVvjXtUC8hNeRCmHKqoJ2GzbYVtpxhoc8B9bdg
         vEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492110; x=1799096910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aJv77nMUtT9gStisffw53pjy4Uudefo+OUwuzeh/mVc=;
        b=GvwETTeS7oREb0H+XH4Sg2voJ6a589QxGcHiEBaZeWzi7UvvJPx5vdQrH+bgQQzq/S
         sBmKfAnRcFk1+Fqdi/L2iueV+3mKohrxEsqu2Vxqq8Ej2eE7dBC1vuC1x++oB7FSeRIq
         v3eul54d0CrctjmLNng9QzPPSu5jF2HOWx3CXSPmpJmldJR61XG4u7VDNrxOqEaGmvg3
         rBIqT2qNFUurCa3F8ofvTXCUU+aMkLBvQXRZmMDj5npgvHXvkVudiaUwZqqvjyE7HJX4
         p0qv2O68nNVJkxDfjVGHrAMjf3F12Y50s2TTqR9PzndC1Q0RknHC0OYGh2giR+d+sllQ
         2vJg==
X-Gm-Message-State: AB4q+uHUN8ABEB4t9WUHmQM9w8ypQm1kCsIC2AHgU3vReI2fYEs9WSBO
	ltEj0psKjqT785qLyGnrFvQn/itTJcGD2EUBvaWXVBr1+2GT23R/FdP026xZHo0n
X-Gm-Gg: AZFdTZePfivASTKPlExWcme+ZRY257kXcHbrvWm0ad+67qFZPtOP6IhMvhX/JcwWr5c
	EbATnYjsLb2W4UJ+Wv410zQtK+1S4gCuc2+4YyWyZh4gUNqJ3boWexAQIgHLzV7gpJVsRBBfICg
	kWYFqa7xy59wFaKh7F3qrj3Aig/azD4uxaHg4mjkZw2IaPZc9ThAadTbwGyG0AoNKaRVcuR2jvL
	5x4Fr/8Cq5bbM0HhadMd7Mfp+ML47drVANnp1qwMsG3Z/8bRyEvX4GXHG6iyOvPtMh+4baGs+RY
	6XOQ5YVi5MFCqlQZVJzLOg7lo8TX3rg8bfjwYUIlWBfElkRTdW/3vnr0X56Z+9Zk7WiahrDuID8
	yTY7HPPQb8OtNgdNXYxeg2ML298VSxyKdsTv5bw9dNLkl8gVwZdfdy17FLEBFo32vxrKtTOXdtW
	7ZXMeucppJjHTXPKBTQmIjO12xb706pscqsWzrrcLWo2sVvqZWyjtbFW9iM0Og2+2soIvyPLjPT
	2DF0Lz8qRstoSKVeMRdLuT3fQwsnVC4Q3xHUlxuK1xROSoBvgypmd7+jW0U9MSm8/BHkziH/4qL
	C+t5pSLJnEHJD6e0XRNkXWOUzPb7IyBTt5qn99qsOCZekTSOFL8SopBHoVCeZGLMU+hf0cA2vua
	sZ3xJfXV0JSZ2UO51zP+6Gqo48fsEZtizFDdZ4h1msQKEk/a1x6buNcYM6KntMR0g/IYwz79YTf
	DQ1mRWxXOEyg7Sj2kulXK+ehlGRBgWUg1di4zyB/E3SPYkepYnhK4tjLHeNOQ8YNuAfzhMRw==
X-Received: by 2002:a05:620a:290c:b0:93f:43a4:a47e with SMTP id af79cd13be357-9562af804b2mr4088594385a.43.1798492110280;
        Mon, 28 Dec 2026 13:08:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 134/423] libsepol/cil: write the numbers of Xen statements as unsigned in the AST
Date: Mon, 28 Dec 2026 16:01:25 -0500
Message-ID: <20261228210648.3758819-134-stephen.smalley.work@gmail.com>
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

secil2tree writes a device number, port or memory address of a Xen
policy from 2^31, or 2^63 for iomemcon, as a negative number:

    (pcidevicecon 4294967295 ...)

becomes

    (pcidevicecon -1 ...)

which cannot be read as CIL.  The values are unsigned and were
written with the formats of signed ones.

Use the unsigned formats, also for the pkey and port numbers, which
are unsigned as well but never that large.

Fixes: 0b31424ac714 ("libsepol/cil: Create functions to write the CIL AST")
Reference: ANT-2026-RRZ4Y3NT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c             |  16 +--
 libsepol/tests/libsepol-tests.c              |   2 +
 libsepol/tests/test-cil-write-ast-unsigned.c | 141 +++++++++++++++++++
 libsepol/tests/test-cil-write-ast-unsigned.h |  10 ++
 4 files changed, 161 insertions(+), 8 deletions(-)
 create mode 100644 libsepol/tests/test-cil-write-ast-unsigned.c
 create mode 100644 libsepol/tests/test-cil-write-ast-unsigned.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index 7496bdf3560f..3d3e3fad4645 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -1475,7 +1475,7 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	case CIL_IBPKEYCON: {
 		struct cil_ibpkeycon *ibpkeycon = node->data;
 		fprintf(out, "(ibpkeycon %s ", ibpkeycon->subnet_prefix_str);
-		fprintf(out, "(%d %d) ", ibpkeycon->pkey_low,
+		fprintf(out, "(%u %u) ", ibpkeycon->pkey_low,
 			ibpkeycon->pkey_high);
 		if (ibpkeycon->context)
 			write_context(out, ibpkeycon->context, CIL_TRUE);
@@ -1498,9 +1498,9 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 		else
 			fprintf(out, "<?PROTOCOL> ");
 		if (portcon->port_low == portcon->port_high)
-			fprintf(out, "%d ", portcon->port_low);
+			fprintf(out, "%u ", portcon->port_low);
 		else
-			fprintf(out, "(%d %d) ", portcon->port_low,
+			fprintf(out, "(%u %u) ", portcon->port_low,
 				portcon->port_high);
 		if (portcon->context)
 			write_context(out, portcon->context, CIL_TRUE);
@@ -1596,7 +1596,7 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	}
 	case CIL_PIRQCON: {
 		struct cil_pirqcon *pirqcon = node->data;
-		fprintf(out, "(pirqcon %d ", pirqcon->pirq);
+		fprintf(out, "(pirqcon %u ", pirqcon->pirq);
 		if (pirqcon->context)
 			write_context(out, pirqcon->context, CIL_TRUE);
 		else
@@ -1606,7 +1606,7 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	}
 	case CIL_IOMEMCON: {
 		struct cil_iomemcon *iomemcon = node->data;
-		fprintf(out, "(iomemcon (%" PRId64 " %" PRId64 ") ",
+		fprintf(out, "(iomemcon (%" PRIu64 " %" PRIu64 ") ",
 			iomemcon->iomem_low, iomemcon->iomem_high);
 		if (iomemcon->context)
 			write_context(out, iomemcon->context, CIL_TRUE);
@@ -1619,9 +1619,9 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 		struct cil_ioportcon *ioportcon = node->data;
 		fprintf(out, "(ioportcon ");
 		if (ioportcon->ioport_low == ioportcon->ioport_high)
-			fprintf(out, "%d ", ioportcon->ioport_low);
+			fprintf(out, "%u ", ioportcon->ioport_low);
 		else
-			fprintf(out, "(%d %d) ", ioportcon->ioport_low,
+			fprintf(out, "(%u %u) ", ioportcon->ioport_low,
 				ioportcon->ioport_high);
 
 		if (ioportcon->context)
@@ -1633,7 +1633,7 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	}
 	case CIL_PCIDEVICECON: {
 		struct cil_pcidevicecon *pcidevicecon = node->data;
-		fprintf(out, "(pcidevicecon %d ", pcidevicecon->dev);
+		fprintf(out, "(pcidevicecon %u ", pcidevicecon->dev);
 		if (pcidevicecon->context)
 			write_context(out, pcidevicecon->context, CIL_TRUE);
 		else
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 8f5b42cfa14b..b0c617d57be2 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -56,6 +56,7 @@
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
+#include "test-cil-write-ast-unsigned.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -136,6 +137,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
+	DECLARE_SUITE(cil_write_ast_unsigned);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-write-ast-unsigned.c b/libsepol/tests/test-cil-write-ast-unsigned.c
new file mode 100644
index 000000000000..e489eaaceab3
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-unsigned.c
@@ -0,0 +1,141 @@
+#include "test-cil-write-ast-unsigned.h"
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
+			   "(classorder (file))\n"
+			   "(sid xen)\n"
+			   "(sidorder (xen))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(type t)\n"
+			   "(userrole u r)\n"
+			   "(roletype r t)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(sidcontext xen (u r t ((s0) (s0))))\n"
+			   "(allow t self (file (read)))\n";
+
+#define CONTEXT "(u r t ((s0) (s0)))"
+
+/* Xen statements whose numbers need the most significant bit. */
+static const char *const xen_statements[] = {
+	"(pcidevicecon 2147483648 " CONTEXT ")\n",
+	"(pcidevicecon 4294967295 " CONTEXT ")\n",
+	"(ioportcon 2147483648 " CONTEXT ")\n",
+	"(ioportcon (2147483649 4294967295) " CONTEXT ")\n",
+	"(iomemcon (9223372036854775808 18446744073709551615) " CONTEXT ")\n",
+};
+
+int cil_write_ast_unsigned_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_unsigned_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * The AST writer has to print the statement exactly as given, and its
+ * output has to compile into a Xen policy again.
+ */
+static void test_statement(int (*write_ast)(FILE *, cil_db_t *),
+			   const char *statement)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "xen.cil", statement, strlen(statement));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(write_ast(out, db) == SEPOL_OK);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+	cil_db_destroy(&db);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, statement));
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_target_platform(db, SEPOL_TARGET_XEN);
+
+	rc = cil_add_file(db, "ast.cil", buf, len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+	free(buf);
+}
+
+static void test_xen_statements(int (*write_ast)(FILE *, cil_db_t *))
+{
+	size_t i;
+
+	for (i = 0; i < sizeof(xen_statements) / sizeof(*xen_statements); i++)
+		test_statement(write_ast, xen_statements[i]);
+}
+
+static void test_cil_write_build_ast_unsigned(void)
+{
+	test_xen_statements(cil_write_build_ast);
+}
+
+static void test_cil_write_resolve_ast_unsigned(void)
+{
+	test_xen_statements(cil_write_resolve_ast);
+}
+
+static void test_cil_write_post_ast_unsigned(void)
+{
+	test_xen_statements(cil_write_post_ast);
+}
+
+int cil_write_ast_unsigned_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_build_ast_unsigned",
+				test_cil_write_build_ast_unsigned)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_resolve_ast_unsigned",
+				test_cil_write_resolve_ast_unsigned)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_post_ast_unsigned",
+				test_cil_write_post_ast_unsigned)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-unsigned.h b/libsepol/tests/test-cil-write-ast-unsigned.h
new file mode 100644
index 000000000000..ec36253a6d1b
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-unsigned.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_UNSIGNED_H__
+#define TEST_CIL_WRITE_AST_UNSIGNED_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_unsigned_test_init(void);
+int cil_write_ast_unsigned_test_cleanup(void);
+int cil_write_ast_unsigned_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

