Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492110;
	b=KFSvrbOT5MEpPhJXZrSqyWa6AkaHwRUbsBrdaHP31g8qUVzW5JJ8S0wTKFN1oD7+9zQM
	 vP77TcJ5Sx9nusNd5bWYTSiHNGeAC0ND4ObI2w9dQGQeBhiAqQozgUkLFgRU2DRqQN4Wq
	 FXmDraIDZSde2w5bwDicaMr/f4Wyiw3cTLRFCaBlcCN9gtsD+RKvI9DzB4GXsAARPQDQG
	 yWDxwIIbfvxpwRCPivd57IOwgMryQKmWJbHpI3qlJmuaPj5uX+541DVJ4hQ3ziGIe6r77
	 RCDh/1FKFrRx+Acjp8jg/nSAO2VdQ37uJbUiWm5QaSnijyCw1GB0uF3mgrLiUkHpf6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=40Ivpk6zB3D/8+fJ7700nY64qNNisNzmQvZSNGPdTjQ=;
	b=Hy8G4lZkrHgfzkbtdQk0/JFIBSPGO8yyADSlxLOCndb7X3oMQlJowqr3b/VGgadaj0MZ
	 s4s5inBXRDtzHwnEIpSpg5M5guJEsWmW1PqmWXSOfl/xeAKc3AIka0IDf2xlTb+mcb3Uv
	 98WDuH8gXSQXggZj8w8uDR6b5ql1cBaf5FzkW981UQbKa/yTH1iUkJHDHYtzc8CpQVfGS
	 W2GH8pbmT9ECnYRfV4xLCnO6J8sv7MIwAhBL/wpsM5zd2Hb8xZWZzpSTeIVLGcLT1LG7w
	 DQbtRbZKCOZXXDC0xE6ZevDkrjYzyvaxVHqbNgyCaVjf7qPT3sb7m5ZaW4N5N2SEEtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWTgSf88;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E2A606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E2A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWTgSf88
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-954596b8e8cso609933685a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492109; x=1799096909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=40Ivpk6zB3D/8+fJ7700nY64qNNisNzmQvZSNGPdTjQ=;
        b=YWTgSf88NN9zislwTALfzG8CJYzKjGuKvx8LKterpRNZCpvTyW/S3bklSplUZv3KFV
         AJLi70liluyKoo8QHpNd+mkM1FAwJoGfzLq2NhfFtjgrAV4p5Cy7Ou3QZO3QfWgWjcJh
         p269gHAVZwgKmsYPt+MscTsBE2bgovSDav1hbqq1R8LWnyfZVIw4HIClX1d/d7nncg78
         Ob34LI8i+CGj8vXhDbqBJbJyQbPPViXbP0ksNfuhdKOcawETt1HMtXD8NRNyGdR1oaSD
         xLnW6Stj0XDps1ZwsZg87jQhtYrREjNoB/kvYeq7/uFZmP7TNrF2XsMJLS3PCDED1cVY
         otxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492109; x=1799096909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=40Ivpk6zB3D/8+fJ7700nY64qNNisNzmQvZSNGPdTjQ=;
        b=aMrkZu35D5qX+ZtgJzDa6+Y70uh7uVJ7E9fmegkMBbzFxrirZrn4cPurHTuOCVjMtj
         G7aOYM+WVfYUiL1UoDj0/Wa5AZ+qMQxr3NNYNAa9+vOC9SNu5dS06PmbaVmrkIO22l05
         RPxKdYUf4pmOclEUB9x5tsbIzSjiLh5pTgPNYriyPrIvGPoDZWF9pwp/bVnI1oLxk/hW
         HBX+UdwVvTRdL8ez+cLh5UqHF8WgxqvJxMnjiEPDI6LepAKYwGAhUpMe119z5FQglQPP
         yG1bDodQWbbAKEx9KXhZUMUVhukLn0ugQggpP2Q+Zh2eCHx9Kr1C50qnlhFDebC5YPJk
         QwDg==
X-Gm-Message-State: AB4q+uHvZvg/9q2nhKQ+y4zdeeXF20uRBg95snWBGBbq+dRIKZyLBf4c
	j4OyyH8cw/2rVRUHNeljRUBzBlKsDOiI1141LYYBKemrzrS6pLz684WTHZ3MEuKO
X-Gm-Gg: AZFdTZcK5ZY0cM0DSiB4kti5KxMoIuU5SSKpuwwe1ucznnMn3BqNSNDmjIiB8ic5oK8
	keLlWIIDJ7d0Xj6Ud81daYoFF5SAX9Y92LRDnlL/igWswg5AgmKCSEDSnEAMb1A6I7UTG1DOCt9
	YTdmEaJ6N5ao8c1Uyw98btetS6Xv4tMHcFSKLnJ9aXBXl6Z+1Dm+fLTsAcaGi7KCc+F/fAApdhI
	Gowxj4L1aqzzGoeeHVCGe48barRMLyCPOWkmsPvWQQtA2fWrJe6+Fvwg5UPKYWk0ZknVxa/HUFp
	PrO/XUKPhv1HGwlIUg+lBnw6EFytusipQzZ6P8IKwYxqCCD2W3MF5aXTb/b2qRiLj2LkvTiUlKP
	ldtRTWBeeVGPFBVeKkmBAfOtdFEYzWCUim9oypRNXrEMfEkblbxsGonnQhBoTp9LVtKi+TO3JYO
	UvX6xpECsF2VGJGDDOph5LJwOC7eGrUWCXJzaZeJOs37qq0gyQ3W5vIhpnA5QSh8cNEhC8N5ZQC
	HWpsyzNDFOAqeq9Va14pd5mco3XTmoAVanVckJk8GId+Wwk1mzDynHK0u/lmLZmQHsW7r4Id7AZ
	yh7twEe4KDOtz1K/ByHlzHWo+JHMwPMTsB1+vBwBz99n/sYVyxKvPkFvBgfivtmHUF6b9L84re/
	x8UDsUZov+w/Gfok5WSCMlZTRTPupP0pWs9XebRSbgPMHs0E4iZs8e7zsZc1M40KoPkUBFtjXzq
	rUApGrj62kqjX7qG50eY15O/w2sVi/pFgsOZitHHsHm3lzqOHw3MfeAXYgA7lJcISjdxAP
X-Received: by 2002:a05:620a:170d:b0:94a:70bf:23a4 with SMTP id af79cd13be357-9562c9bdd74mr3869373185a.50.1798492109176;
        Mon, 28 Dec 2026 13:08:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 132/423] libsepol/cil: close a resolved blockinherit once in the written AST
Date: Mon, 28 Dec 2026 16:01:23 -0500
Message-ID: <20261228210648.3758819-132-stephen.smalley.work@gmail.com>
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

secil2tree -A resolve and -A post write one closing parenthesis too
many for a blockinherit of a block that has statements:

    (block web
        (blockinherit template)
            (type web.data_t)
            )
        )

and the output cannot be read as CIL.  After resolution the copied
statements are children of the blockinherit, which is closed when its
last child has been written, and it was closed on its own line too.

Close it on its line only when it has no children, as the other
statements that may have children.

Fixes: 0b31424ac714 ("libsepol/cil: Create functions to write the CIL AST")
Reference: ANT-2026-VYV4QRAZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c              |   5 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/test-cil-write-ast-blockinherit.c   | 160 ++++++++++++++++++
 .../tests/test-cil-write-ast-blockinherit.h   |  10 ++
 4 files changed, 176 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-write-ast-blockinherit.c
 create mode 100644 libsepol/tests/test-cil-write-ast-blockinherit.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index fba9dec03085..f7afe0f511bf 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -609,9 +609,12 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 	}
 	case CIL_BLOCKINHERIT: {
 		struct cil_blockinherit *inherit = node->data;
-		fprintf(out, "(blockinherit %s)\n",
+		fprintf(out, "(blockinherit %s",
 			datum_or_str(DATUM(inherit->block),
 				     inherit->block_str));
+		if (!node->cl_head)
+			fprintf(out, ")");
+		fprintf(out, "\n");
 		break;
 	}
 	case CIL_IN: {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index f9c361321ba3..e2c474cebcf8 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -54,6 +54,7 @@
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
 #include "test-cil-write-ast-classorder.h"
+#include "test-cil-write-ast-blockinherit.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -132,6 +133,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_write_ast_classorder);
+	DECLARE_SUITE(cil_write_ast_blockinherit);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-write-ast-blockinherit.c b/libsepol/tests/test-cil-write-ast-blockinherit.c
new file mode 100644
index 000000000000..ad080a8539fa
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-blockinherit.c
@@ -0,0 +1,160 @@
+#include "test-cil-write-ast-blockinherit.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#define POLICY_NAME "blockinherit.cil"
+
+static const char policy[] =
+	"(class CLASS (PERM))\n"
+	"(classorder (CLASS))\n"
+	"(sid SID)\n"
+	"(sidorder (SID))\n"
+	"(user USER)\n"
+	"(role ROLE)\n"
+	"(type TYPE)\n"
+	"(category CAT)\n"
+	"(categoryorder (CAT))\n"
+	"(sensitivity SENS)\n"
+	"(sensitivityorder (SENS))\n"
+	"(sensitivitycategory SENS (CAT))\n"
+	"(allow TYPE self (CLASS (PERM)))\n"
+	"(roletype ROLE TYPE)\n"
+	"(userrole USER ROLE)\n"
+	"(userlevel USER (SENS))\n"
+	"(userrange USER ((SENS)(SENS (CAT))))\n"
+	"(sidcontext SID (USER ROLE TYPE ((SENS)(SENS))))\n"
+	"(block template\n"
+	"    (type data_t))\n"
+	"(block empty)\n"
+	"(block web\n"
+	"    (blockinherit template))\n"
+	"(block mail\n"
+	"    (blockinherit empty))\n";
+
+int cil_write_ast_blockinherit_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_blockinherit_test_cleanup(void)
+{
+	return 0;
+}
+
+static char *write_ast(int (*write_fn)(FILE *out, cil_db_t *db),
+		       const char *name, const char *data, size_t size)
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	CU_ASSERT_FATAL(cil_add_file(db, name, data, size) == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(write_fn(out, db) == SEPOL_OK);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	cil_db_destroy(&db);
+
+	return buf;
+}
+
+static int paren_depth(const char *str)
+{
+	int depth = 0;
+
+	for (; *str; str++) {
+		if (*str == '(') {
+			depth++;
+		} else if (*str == ')') {
+			if (depth == 0)
+				return -1;
+			depth--;
+		}
+	}
+
+	return depth;
+}
+
+/*
+ * The statements of an inherited block are copied below the blockinherit
+ * node when it is resolved, so the writer must keep the blockinherit open
+ * until they have been written, as it does for a call.
+ */
+static void check_blockinherit(int (*write_fn)(FILE *out, cil_db_t *db))
+{
+	char *ast, *parse;
+
+	ast = write_ast(write_fn, POLICY_NAME, policy, strlen(policy));
+
+	CU_ASSERT(paren_depth(ast) == 0);
+	CU_ASSERT_PTR_NOT_NULL(strstr(ast, "(block web\n"
+					   "    (blockinherit template\n"
+					   "        (type web.data_t)\n"
+					   "    )\n"
+					   ")\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(ast, "(block mail\n"
+					   "    (blockinherit empty)\n"
+					   ")\n"));
+
+	/* what has been written must be readable by the CIL parser */
+	parse = write_ast(cil_write_parse_ast, POLICY_NAME, ast, strlen(ast));
+	CU_ASSERT(paren_depth(parse) == 0);
+
+	free(parse);
+	free(ast);
+}
+
+static void test_cil_write_ast_blockinherit_build(void)
+{
+	char *ast;
+
+	ast = write_ast(cil_write_build_ast, POLICY_NAME, policy,
+			strlen(policy));
+
+	CU_ASSERT(paren_depth(ast) == 0);
+	CU_ASSERT_PTR_NOT_NULL(strstr(ast, "(block web\n"
+					   "    (blockinherit template)\n"
+					   ")\n"));
+
+	free(ast);
+}
+
+static void test_cil_write_ast_blockinherit_resolve(void)
+{
+	check_blockinherit(cil_write_resolve_ast);
+}
+
+static void test_cil_write_ast_blockinherit_post(void)
+{
+	check_blockinherit(cil_write_post_ast);
+}
+
+int cil_write_ast_blockinherit_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_ast_blockinherit_build",
+				test_cil_write_ast_blockinherit_build)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_blockinherit_resolve",
+				test_cil_write_ast_blockinherit_resolve)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_blockinherit_post",
+				test_cil_write_ast_blockinherit_post)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-blockinherit.h b/libsepol/tests/test-cil-write-ast-blockinherit.h
new file mode 100644
index 000000000000..45f65fe6edaf
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-blockinherit.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_BLOCKINHERIT_H__
+#define TEST_CIL_WRITE_AST_BLOCKINHERIT_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_blockinherit_test_init(void);
+int cil_write_ast_blockinherit_test_cleanup(void);
+int cil_write_ast_blockinherit_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

