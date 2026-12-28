Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492108;
	b=Scy400sEiBvpxjZD/RHFwNydQtfPaUpvf3Mr3zD/vV52n+7rykFDANCjcP5A+ivkSLcW
	 EkLFtMiWwAAeIaN3qf/l6FiP0Br54dMwn3f6lgul6RdKXGgR6f3w+Qzr1HD5FqApd+NvW
	 X09tJ5A60aTrggk+JF3qjmNjDXRlglMyWlcVZqNagDbROO5EUqqncentbTlYRJjHUk8A3
	 CfhsGD7xyadr0sgokg2u8geKVJvJs+gjuqMvkwlClNGFf19B2zIrfQyiiSXfBTwaKNbyn
	 vm7pAyUecfL5ADliEmCQa2vvvMXmispeaDSz22L7Lny1nqDqDg8az1yA2xnoVAuUNIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AsmvZ0TTGP7qAxujKQGGyadnhn8SjUR72ZNR83mj1Hc=;
	b=E3FLEfxuCk/syaLi+UYUZilDCjh6oxQV++WvY4sB4mgiPyReI1/m7R9e9Lddtvm9ruBc
	 wojEIR1S5e6fegSRM7ByUzSANeK/WSzu1stU2JhgjbVHlVBYAnw3Eo4HnHV22q4bQOYGh
	 TW+b+4cDdlOVb++TBWbysIRr+8Rpu2UsO91P60V1zkeNNuI+UEIT0aCSTo8Q6VMJHvrvo
	 ctk0mRib/Jc9r1kJkAsG4w5mdLY4OPBLtLayfl06Pk42EDXR2bKf+8Dha5dXiwuaq7my/
	 PE9RTMbnvxNo4fuoMSDt/+xTUm+9zmRE0opcPNempgg4zFqt/Rdqf1x/iOcdo6sBanQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpJKqzLM;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6376B606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6376B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpJKqzLM
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-952863b7614so887718685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492107; x=1799096907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsmvZ0TTGP7qAxujKQGGyadnhn8SjUR72ZNR83mj1Hc=;
        b=tpJKqzLM+oIYPgxWOojkaqcYUCfzib1UM39zJuwBjCX+WJyLJUrywZy5RaRh9sKNVr
         J80nCq73gTQWfXP6HFdSENmWMjfC/KrFuAQpLejNBJGWqtg7e/1Zw4wh7zArALWfN9ap
         To4aMp/H9+v1MLOooTw2EzKoFhVV32ZFG8IZmOY3kkUOGcpNVg89ZYson5U+zVF/en8H
         BYcQK9UyLZ9wy15ri8Dn1jOv0PJ7qqQnrOiYNtPfitIi4dTDBf6hT12EfHw29YPp/FF6
         NHjdduH6yqwBX+1/mQA2orqZEtscZTvIa9pw9O1KQnr+Zspf6xiXdAgVK4u8pP/mIRrS
         CocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492107; x=1799096907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsmvZ0TTGP7qAxujKQGGyadnhn8SjUR72ZNR83mj1Hc=;
        b=YsDUs9Gqn8WlQpoWTUnWM5fTd2SMrzLm5BUENrd3fJkd1TmhrgA+00znzeEzWzrHNb
         jV+AKcGyL/UZaodDiPyS+/uI49YNXl367s6j4Ei3KbNAO/R5GE+GGfmWZPF7SKSCZemC
         pFl4y5Rcge8F3ieqH/0PRZARgf2VfcoXFseEKfFXbLe644SwkNEwgeWX+BaiyH47M0Lt
         fsB/oM7sPtLK25bP8NMBoV8SEfbpRh5iwXTHvKcK4CyOBFb58+7QhQQQHisq97DiXN2D
         jAIPS3kiBTCl2JV7yt3XBQ+1GV2VeW4+aGVLdRYvu/mWxOuHfSes4nbce3szzgHAnHY2
         jiKg==
X-Gm-Message-State: AB4q+uElKUGP+g9nIRsaw9mT3/Nsr65kh0trB0+1ijlTCaOOW5vEN4UK
	Eg8U94iukW+1oppWhG1VAa9PBQo+hA7IgeHlw3Yg+O7sbJwmt2uBHQzZL1Hu0rnk
X-Gm-Gg: AZFdTZeAf4jLMoGkV4zAQD2Zw6hgIRFS7POW1IJwYoSiZUdzfCIfHKIYBPd3/U/JkWM
	DZOxmmMF15J4RhTb10o7TOwvap8Wh8glinaU6Ym4p7Mulrvif4x4Y3Y/7kzFJgYrf6MI9GAGS9q
	u5iiBEg5zXlTB79gm+FLgjmy9OtaWPPZsE0yy5/hlRvWox6xV3oXUJH5QftUSEFm5O/8KP1IS1P
	qgS2v51uRUBt3nGnd9iKoinebW7qFapFX4A7dY0/4HRVsXnv6tC/IXYua6JQ2rGMsCKuQqGL2h+
	FRg8Wwjn5E9wz26KQ0Fkp0ipB0fv5TSooe7CMsvMzNTQ0FqzPDBYt6O0O2tUMNrjlF0Wx901NIm
	dFIJeCI2/6iYyQRsQIWAr/hgF9USEgNsVElRqJ+TkRcNBDFXernK0nGpX8eQwnDAZZfumDItI9c
	HAhZ9HIQuVALp8nKneHJZmWY0JR6fDg5qb2ink26xH89QX2p2EwTbNUQZf2YyI1ZUiWDgZn8yhf
	VUTioZ1rd/CSsRtx2Gb4baGVb3wZXsj4CBUIXDvxdQFQO2fGlfFPzvI7JHVfWHipoTE124YnJ1B
	Vs1RmtwagX+D94PW9CHedJwmn2fNfjfsr9wAfb0PekSqmljiyp9zvDAS2EJZzr7z486fsIWFhkI
	NRST+T5jowBpK0l2tDWsqUzAzorMbVzxnny16NS5A770QX+Kyuqd16o2gKz7bTh7Lj7h+jb4bnb
	VdYbwaTapNHZoGJ3KVvUfsW1YggKqBW3uuyRD1aV2EURimhJ3YAmQZ9wEA2TDcGRO1xuPJFAAPr
	r0yNXSrtwjm2HSusQ==
X-Received: by 2002:a05:620a:31a3:b0:954:f292:c4a4 with SMTP id af79cd13be357-9562c6cf904mr3875421485a.72.1798492107466;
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
Subject: [PATCH 129/423] libsepol/cil: do not write a resolved tunableif or in-statement
Date: Mon, 28 Dec 2026 16:01:20 -0500
Message-ID: <20261228210648.3758819-129-stephen.smalley.work@gmail.com>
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

secil2tree writes the resolved AST of

    (tunable tn true)
    (tunableif tn
        (true (allow t self (file (read))))
        (false (dontaudit t self (file (read)))))

with a line

    (tunableif (tn))

in front of the rule that was selected, and every in-statement as

    (in o)

secilc refuses that output with "Bad tunableif declaration".

Resolving such a statement copies its contents to where they belong
and leaves the node behind without children, and the writer closes
it like a whole statement.  Leave these nodes out of the AST of the
resolve and post phases, together with a booleanif or a true or
false block that holds nothing else.  The AST of the build phase is
written as before.

Fixes: 0b31424ac714 ("libsepol/cil: Create functions to write the CIL AST")
Reference: ANT-2026-8PM0UOJN
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c            |  31 +++
 libsepol/tests/libsepol-tests.c             |   2 +
 libsepol/tests/test-cil-write-ast-emptied.c | 220 ++++++++++++++++++++
 libsepol/tests/test-cil-write-ast-emptied.h |  10 +
 4 files changed, 263 insertions(+)
 create mode 100644 libsepol/tests/test-cil-write-ast-emptied.c
 create mode 100644 libsepol/tests/test-cil-write-ast-emptied.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index edafe18ba1c2..fba9dec03085 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -1692,6 +1692,7 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 struct cil_write_ast_args {
 	FILE *out;
 	int depth;
+	int resolved; /* the AST has been resolved */
 };
 
 /*
@@ -1768,6 +1769,30 @@ static int __write_parse_ast_last_child_helper(struct cil_tree_node *node,
  * Helper functions for writing the CIL AST for the build and resolve phases
  */
 
+/*
+ * A resolved tunableif or in-statement has had its contents copied elsewhere
+ * and is left childless. Neither it, nor a booleanif, nor a true or false
+ * block, is valid CIL when it holds nothing but such leftovers. Before the
+ * AST is resolved, an in-statement without contents is what the policy has.
+ */
+static int __cil_node_is_emptied(const struct cil_tree_node *node)
+{
+	const struct cil_tree_node *child;
+
+	if (node->flavor != CIL_TUNABLEIF && node->flavor != CIL_IN &&
+	    node->flavor != CIL_BOOLEANIF && node->flavor != CIL_CONDBLOCK) {
+		return CIL_FALSE;
+	}
+
+	for (child = node->cl_head; child; child = child->next) {
+		if (!__cil_node_is_emptied(child)) {
+			return CIL_FALSE;
+		}
+	}
+
+	return CIL_TRUE;
+}
+
 static int __write_cil_ast_node_helper(struct cil_tree_node *node,
 				       uint32_t *finished, void *extra_args)
 {
@@ -1782,6 +1807,11 @@ static int __write_cil_ast_node_helper(struct cil_tree_node *node,
 		return SEPOL_OK;
 	}
 
+	if (args->resolved && __cil_node_is_emptied(node)) {
+		*finished = CIL_TREE_SKIP_HEAD;
+		return SEPOL_OK;
+	}
+
 	fprintf(args->out, "%*s", args->depth * 4, "");
 
 	cil_write_ast_node(args->out, node);
@@ -1835,6 +1865,7 @@ int cil_write_ast(FILE *out, enum cil_write_ast_phase phase,
 
 	extra_args.out = out;
 	extra_args.depth = 0;
+	extra_args.resolved = phase >= CIL_WRITE_AST_PHASE_RESOLVE;
 
 	if (phase == CIL_WRITE_AST_PHASE_PARSE) {
 		rc = cil_tree_walk(node, __write_parse_ast_node_helper,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 6617433dc753..492c0edf64b3 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -51,6 +51,7 @@
 #include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
 #include "test-cil-write-ast-in.h"
+#include "test-cil-write-ast-emptied.h"
 #include "test-cil-write-ast-classorder.h"
 
 #include <CUnit/Basic.h>
@@ -127,6 +128,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
 	DECLARE_SUITE(cil_write_ast_in);
+	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_write_ast_classorder);
 
 	if (verbose)
diff --git a/libsepol/tests/test-cil-write-ast-emptied.c b/libsepol/tests/test-cil-write-ast-emptied.c
new file mode 100644
index 000000000000..01fa6afcecfd
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-emptied.c
@@ -0,0 +1,220 @@
+#include "test-cil-write-ast-emptied.h"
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
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(allow t self (file (read)))\n"
+			   "(tunable on true)\n"
+			   "(tunable off false)\n"
+			   "(boolean b true)\n";
+
+static const char tunif[] = "(tunableif on\n"
+			    "  (true (allow t self (file (write))))\n"
+			    "  (false (dontaudit t self (file (write)))))\n"
+			    "(tunableif off\n"
+			    "  (true (auditallow t self (file (write)))))\n";
+
+static const char tunif_nested[] =
+	"(tunableif on\n"
+	"  (true\n"
+	"    (optional o\n"
+	"      (tunableif off\n"
+	"        (false (allow t self (file (write))))))))\n";
+
+/* The true block ends up with no rules, so only the false block remains. */
+static const char boolif_branch[] =
+	"(booleanif b\n"
+	"  (true\n"
+	"    (tunableif off (true (allow t self (file (write))))))\n"
+	"  (false\n"
+	"    (tunableif on (true (dontaudit t self (file (write)))))))\n";
+
+/* The whole booleanif ends up with no rules. */
+static const char boolif_empty[] =
+	"(booleanif b\n"
+	"  (true\n"
+	"    (tunableif off (true (allow t self (file (write)))))))\n";
+
+/* A true or false block may hold nothing but a line mark. */
+static const char boolif_linemark[] =
+	"(booleanif b\n"
+	"  (true\n"
+	";;* lmx 1 b.te\n"
+	"    (tunableif off (true (allow t self (file (write)))))\n"
+	";;* lme\n"
+	"))\n";
+
+static const char in[] =
+	"(optional o)\n"
+	"(in o\n"
+	"  (tunableif on (true (allow t self (file (write))))))\n";
+
+int cil_write_ast_emptied_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_emptied_test_cleanup(void)
+{
+	return 0;
+}
+
+static cil_db_t *new_db(const char *cil1, const char *cil2)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "first.cil", cil1, strlen(cil1));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "second.cil", cil2, strlen(cil2));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	return db;
+}
+
+static void compile(const char *cil1, const char *cil2, void **image,
+		    size_t *len)
+{
+	cil_db_t *db = new_db(cil1, cil2);
+	sepol_policydb_t *sepol_db = NULL;
+	int rc;
+
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = sepol_policydb_to_image(NULL, sepol_db, image, len);
+	CU_ASSERT_FATAL(rc == 0);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+/* Compiling the written AST must give the policy of the expected rules. */
+static void test_phase(int (*write_ast)(FILE *out, cil_db_t *db),
+		       const char *cil, const char *expected)
+{
+	cil_db_t *db = new_db(base, cil);
+	void *image = NULL, *expected_image = NULL;
+	size_t ast_len, len, expected_len;
+	char *ast = NULL;
+	FILE *out;
+	int rc;
+
+	out = open_memstream(&ast, &ast_len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	rc = write_ast(out, db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = fclose(out);
+	CU_ASSERT_FATAL(rc == 0);
+	cil_db_destroy(&db);
+
+	compile(ast, "", &image, &len);
+	compile(base, expected, &expected_image, &expected_len);
+
+	CU_ASSERT_FATAL(len == expected_len);
+	CU_ASSERT(memcmp(image, expected_image, len) == 0);
+
+	free(expected_image);
+	free(image);
+	free(ast);
+}
+
+static void test_phases(const char *cil, const char *resolved)
+{
+	test_phase(cil_write_build_ast, cil, cil);
+	test_phase(cil_write_resolve_ast, cil, resolved);
+	test_phase(cil_write_post_ast, cil, resolved);
+}
+
+static void test_cil_write_ast_tunif(void)
+{
+	test_phases(tunif, tunif);
+}
+
+static void test_cil_write_ast_tunif_nested(void)
+{
+	test_phases(tunif_nested, tunif_nested);
+}
+
+static void test_cil_write_ast_boolif_branch(void)
+{
+	test_phases(boolif_branch, boolif_branch);
+}
+
+static void test_cil_write_ast_boolif_empty(void)
+{
+	test_phases(boolif_empty, "");
+}
+
+static void test_cil_write_ast_boolif_linemark(void)
+{
+	test_phases(boolif_linemark, boolif_linemark);
+}
+
+static void test_cil_write_ast_in(void)
+{
+	test_phases(in, in);
+}
+
+int cil_write_ast_emptied_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_ast_tunif",
+				test_cil_write_ast_tunif)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_tunif_nested",
+				test_cil_write_ast_tunif_nested)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_boolif_branch",
+				test_cil_write_ast_boolif_branch)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_boolif_empty",
+				test_cil_write_ast_boolif_empty)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_write_ast_boolif_linemark",
+				test_cil_write_ast_boolif_linemark)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_write_ast_in", test_cil_write_ast_in)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-emptied.h b/libsepol/tests/test-cil-write-ast-emptied.h
new file mode 100644
index 000000000000..dedc185eacac
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-emptied.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_EMPTIED_H__
+#define TEST_CIL_WRITE_AST_EMPTIED_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_emptied_test_init(void);
+int cil_write_ast_emptied_test_cleanup(void);
+int cil_write_ast_emptied_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

