Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492107;
	b=yLEotxT3Mnm4hwFvLpt/uZtL0U5f9rIAFzIgxNK0riNt6Z7XAKPkYwFaLZZZlrrVqZSj
	 xE6Q3DeVfo8kOmvIYLoun65SIuJjGLkR9VHgpPamJ8GKwjfutgxaI1Z8BbLeSdRYxmHPp
	 xRjDzSXwprs4lLDcpqlghuFSzxcNwP9A+kmk3ydMN/e0TBHlHjP1g2xvlgUnOArAK4kU/
	 MfmwNTql4K9xEvRVNXnPnbAjk3oKJ5/8Jki26tE+UtA4qHwtBURCVJxU8GgaAR12qkSjs
	 NWHaboq+XYGoqJIOvqMG/quXQ/QjRpHFKbl0kT7EcCFxKJCMbi1KY2TCOV3d7K7sK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xU6Dd2U/pTd2ANNWQX2f6uWn7Ih1rfZgEE0zSPnQN0U=;
	b=lD/cg1H3wHArsK/fpbFWBDLNrc1PWmeKzzc6lMllLrn7SuUFBNOl5xTEO8bWmKbo8mJ8
	 DnkjGOOCd2hXjIt0am1Hp8p7lLeewlaogl2x+uIm3CKTkr6ePhBRB4goDLCfw1q0m9nty
	 LE1BPKVbVuxsx52gmMnDpNGRKFTfl+PMHdz9VDJQ10o7n5ogXpgCHgQ4UvN4X9jEsvWIC
	 0eikJV6S8W1VFR/dycmC5j7AXxpDj2MEw+uyOUPcNPCIonIhMTIXmkBc+KDXKffvnCj7z
	 +Ll3Fs4z0iQOS7smhu3DCMVp0OERIMnB+oEfOTxckma/ZifirxOZOwV085+flJyniCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsteInQh;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB749606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB749606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CsteInQh
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-952c36154ceso565357285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492106; x=1799096906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xU6Dd2U/pTd2ANNWQX2f6uWn7Ih1rfZgEE0zSPnQN0U=;
        b=CsteInQhTKO5LhrEWpEROrQwAgLgZPrfNpaZRnb9lrdNWHFY3reRu7HxYDzXCkTWBs
         ta4xjTvwP81NA0+1xz5WpdcHfRy/KVT9eGvKEgn7PH2gLtcS1Bpm+2z/ITOtu1ZHFWET
         ekudu7KQT4IYctVT0vnTpMGG96Hr1SHLM3JelAdm0GB6Dw3NWMahEQhbyxCadthVLFnR
         PUA7zeEWctq9sbLw0tjymy+yqE5GT69TrH4lX1whLbnU4gGuscMr7wGyqYfrSGxuCWHD
         J+DqdKV63/mbi7bRtYdxnKO9nnmwjRzu7PyXE8GEs0Tmp6Uc95/5wGQlR+nFDKr8lWOq
         luAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492106; x=1799096906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xU6Dd2U/pTd2ANNWQX2f6uWn7Ih1rfZgEE0zSPnQN0U=;
        b=SdghFaL8uJkJcHLVHR4Ap7l6HzHkSxemaiOVORvSFaWVMZqgmA1RMWSrvt+yaRsuu/
         SVX7pk2B53o1AUPuTdGB3n7RzqZzvIIPnP6bWCLf1Vcc9a6wye4DpmkHGFn/GeSmaIzo
         Hos0rFvdRp1QfN7ZKKgnyWIFmH7BTOv4kASc5AcFX75M36eFqknaScEK98sq4EypZqRZ
         HDGTF5jv93I+wu/oqgskUrMaTqBSHc04zWOLtmsA/UdtZ0eWZcDhMs30UIbSptREej5U
         att5m9jv/QptQVbdOm35T+LDh7TX65yhmWTKxUplb+Mltef1YF8+HWy2fD+EPszrdB3D
         M4ow==
X-Gm-Message-State: AB4q+uGFnRk7cmMhCuX+nnfvh0QCccbcNyrkS3frZQjodTRu6w0xhDjN
	KHzwmdNcIc4SEzwL5Ny3av/k89PY3NwxaR5Jv4oyq8TJlB0Utq1jWL4a1BEYjm6y
X-Gm-Gg: AZFdTZcB/RpmBrqZ7EyhARIWe7tV6BcTlsFqvjB6LRoaE1XAbknge+w0U8v0YYXE44P
	ysISgL9b2BbM7cWT+gNsoVay7MFoPc2AZdwV2QGBzyO55I9oHbwWWDkCjAgCDzT1JYJXolOriPL
	Rw+zUERMERP/UJ0IgJVMBQ+IVPRwh6jd3sOjF4NoEt0hGPtAbqlrNMkApIiHpyPdSTp9LIweJ1R
	gJ/nyGfGe+4DFuZChrZsFtk6vAR35BNsGNLe59HMlJzXX+BsgBEs+G2lZ8AsXgc55UTue2Roc3A
	GEjL1vxpapOL2JkL47bIPYRPQam2f+LwN7dtIR80JhcIKv8Cz4Kmg6xWpdeZBqkmw6imm/mkwJq
	Gbr95K2pfmEjBAOBSOYjniWtxYHXzDnnTshzuUPON/lDXuhTUlr3RAzVbXhzjo/+hHMXzYkHsVx
	Tb9VP3ynxuyk8Rgmbej4M4/Nte+TdQcRImq+vYKT2PlDjFvW3EHZ7BSx4SG6EoRTI8i+GAWOMtA
	7wy4mNVtfGY+mVhPP31BaY3cvIfO7RnYT/Va4RkogES9KreOJhMAV2nx/evD5q9554M/TBDvTfD
	UBJZysAtaZCm1CE3zbAdKNn5LYY01bAtXgT/ucf/idzp2CTxTuLsZb/PU++qeSbd+nfneYzVBO1
	YSf7QSJNShH/Uq+kpuk1ERlxb2cOZIVjCAqG7QfqXM7tzqaS7DgM0hi+q8nog8k+FYvc+Sjgd7e
	he0DQyVv9+YqMnuxfJeApx+HTGXYK6NVFDbX50nb8lvE5LHh38VbLkwsllZ6GhXzWPsmlV
X-Received: by 2002:a05:620a:690d:b0:939:6de6:9518 with SMTP id af79cd13be357-9562c001eddmr3946201185a.47.1798492105747;
        Mon, 28 Dec 2026 13:08:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 126/423] libsepol/cil: quote the strings that need it when writing the parse tree
Date: Mon, 28 Dec 2026 16:01:17 -0500
Message-ID: <20261228210648.3758819-126-stephen.smalley.work@gmail.com>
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

"secil2tree -A parse" writes a string without its quotes unless it
holds white space, and what it writes often does not compile.  From

    (filecon "/srv/www(/.*)?" any ())

it writes the path bare, which is read back as the symbol /srv/www, a
list and the symbol ?:

    Bad filecon declaration

The parser drops the quotes of a quoted string, and the writer puts
them back only around a string with white space in it.

Quote every string that the lexer would not read as one symbol: the
empty string and any string with a character that a symbol cannot
have.

Not changed: the arguments of a call in the tree after the build
phase, which write_call_args_tree() writes.

Reference: ANT-2026-02Z8HOG8
Fixes: 0b31424ac714 ("libsepol/cil: Create functions to write the CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c    |  26 +++---
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-write-ast.c | 139 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-write-ast.h |  10 ++
 4 files changed, 166 insertions(+), 11 deletions(-)
 create mode 100644 libsepol/tests/test-cil-write-ast.c
 create mode 100644 libsepol/tests/test-cil-write-ast.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index 879fd82d25b2..7b95a93317e2 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -30,7 +30,6 @@
 #include <stdio.h>
 #include <stdint.h>
 #include <inttypes.h>
-#include <ctype.h>
 
 #include "cil_internal.h"
 #include "cil_flavor.h"
@@ -1712,18 +1711,23 @@ static int __write_parse_ast_node_helper(struct cil_tree_node *node,
 		else
 			fprintf(args->out, "()\n");
 	} else {
+		/* The characters of an unquoted symbol, see cil_lexer.l */
+		static const char symbol_chars[] =
+			"abcdefghijklmnopqrstuvwxyz"
+			"ABCDEFGHIJKLMNOPQRSTUVWXYZ"
+			"0123456789"
+			"[].@=/*-_$%+!|&^:~`#{}'<>?,";
 		char *str = (char *)node->data;
-		size_t len = strlen(str);
-		size_t i;
 
-		for (i = 0; i < len; i++) {
-			if (isspace((unsigned char)str[i])) {
-				fprintf(args->out, "\"%s\"\n", str);
-				return SEPOL_OK;
-			}
-		}
-
-		fprintf(args->out, "%s\n", (char *)node->data);
+		/*
+		 * The parser drops the quotes of a quoted string, so
+		 * quote everything that would not be read back as a
+		 * single symbol, including the empty string.
+		 */
+		if (str[0] == '\0' || str[strspn(str, symbol_chars)] != '\0')
+			fprintf(args->out, "\"%s\"\n", str);
+		else
+			fprintf(args->out, "%s\n", str);
 	}
 
 	return SEPOL_OK;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index d2959f1b3c1c..05dced510a06 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -47,6 +47,7 @@
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 #include "test-cil-genfscon.h"
+#include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
 #include "test-cil-write-ast-classorder.h"
 
@@ -120,6 +121,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(cil_genfscon);
+	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
 	DECLARE_SUITE(cil_write_ast_classorder);
 
diff --git a/libsepol/tests/test-cil-write-ast.c b/libsepol/tests/test-cil-write-ast.c
new file mode 100644
index 000000000000..04d39f7e0222
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast.c
@@ -0,0 +1,139 @@
+#include "test-cil-write-ast.h"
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
+/* A minimal policy with strings that are only valid when quoted */
+static const char quoting_policy[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user system_u)\n"
+	"(role object_r)\n"
+	"(type www_t)\n"
+	"(type tmp_t)\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(allow www_t self (file (read)))\n"
+	"(roletype object_r www_t)\n"
+	"(roletype object_r tmp_t)\n"
+	"(userrole system_u object_r)\n"
+	"(userlevel system_u (s0))\n"
+	"(userrange system_u ((s0) (s0)))\n"
+	"(context www_con (system_u object_r www_t ((s0) (s0))))\n"
+	"(sidcontext kernel www_con)\n"
+	"(typetransition www_t tmp_t file \"a;b\" www_t)\n"
+	"(filecon \"/srv/www(/.*)?\" any www_con)\n"
+	"(filecon \"/srv/my files\" file www_con)\n"
+	"(filecon \"/usr/lib/.*\\.so\" file www_con)\n"
+	"(filecon \"\" any www_con)\n";
+
+int cil_write_ast_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Compile a CIL policy to its file contexts and its binary policy */
+static int compile_cil(const char *name, const char *data, size_t size,
+		       char **fc, size_t *fc_len, void **image,
+		       size_t *image_len)
+{
+	struct cil_db *db = NULL;
+	sepol_policydb_t *pdb = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, name, data, size);
+	if (rc == 0)
+		rc = cil_compile(db);
+	if (rc == 0)
+		rc = cil_build_policydb(db, &pdb);
+	if (rc == 0)
+		rc = cil_filecons_to_string(db, fc, fc_len);
+	if (rc == 0)
+		rc = sepol_policydb_to_image(NULL, pdb, image, image_len);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/*
+ * The parser stores a quoted string without its quotes, so the writer of the
+ * parse tree must quote every string that is not a valid symbol. Otherwise
+ * its output does not compile or, with a ';', compiles to another policy.
+ */
+static void test_cil_write_parse_ast_quoting(void)
+{
+	struct cil_db *db = NULL;
+	char *parse = NULL, *fc1 = NULL, *fc2 = NULL;
+	void *image1 = NULL, *image2 = NULL;
+	size_t parse_len = 0, fc1_len = 0, fc2_len = 0;
+	size_t image1_len = 0, image2_len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	CU_ASSERT_FATAL(cil_add_file(db, "quoting.cil", quoting_policy,
+				     strlen(quoting_policy)) == 0);
+
+	out = open_memstream(&parse, &parse_len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(cil_write_parse_ast(out, db) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(parse);
+	cil_db_destroy(&db);
+
+	/* one token per line: strings are quoted, symbols are not */
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " \"/srv/www(/.*)?\"\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " \"/srv/my files\"\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " \"/usr/lib/.*\\.so\"\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " \"a;b\"\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " \"\"\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " filecon\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(parse, " www_t\n"));
+
+	/* the parse tree compiles to the same policy as its source */
+	CU_ASSERT(compile_cil("quoting.cil", quoting_policy,
+			      strlen(quoting_policy), &fc1, &fc1_len, &image1,
+			      &image1_len) == 0);
+	CU_ASSERT(compile_cil("parse.cil", parse, parse_len, &fc2, &fc2_len,
+			      &image2, &image2_len) == 0);
+	if (fc1 != NULL && fc2 != NULL && image1 != NULL && image2 != NULL) {
+		CU_ASSERT(fc1_len == fc2_len && memcmp(fc1, fc2, fc1_len) == 0);
+		CU_ASSERT(image1_len == image2_len &&
+			  memcmp(image1, image2, image1_len) == 0);
+	}
+
+	free(image2);
+	free(image1);
+	free(fc2);
+	free(fc1);
+	free(parse);
+}
+
+int cil_write_ast_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_parse_ast_quoting",
+				test_cil_write_parse_ast_quoting)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast.h b/libsepol/tests/test-cil-write-ast.h
new file mode 100644
index 000000000000..510ef8316bc1
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_H__
+#define TEST_CIL_WRITE_AST_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_test_init(void);
+int cil_write_ast_test_cleanup(void);
+int cil_write_ast_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

