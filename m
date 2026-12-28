Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492111;
	b=JWeyI/Ql8TVOxDmNAtZaSo1Wa66rmbT4bEvFhkTri7KWtylZLHIHUIvAMGBX80jeY3+c
	 5al8wFe3T8jO71/dVfy3FV6hFuKXPSc+fa38JnASpo18acK8wrbtOezfKcUcxRu5yDzAd
	 EDNQE3XuM3jjYArjx5DKto/U3QKwwS0PqhlGuTHXpED+rmsgnH+QX41AbKlASL9kzMC34
	 lSMDV5vd3qYGF6u/c03TNOlm3ZjdVIIO1CtNpHvdZIIRDZcZ7WqwImeYbBudq7Shj/ff/
	 ypFvkdLVUFdLjcReBhw6jUleW07ZfRsM4b92lUQeJnZ/y/R/1jh2JUw6hR0MF464VFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dEm827f3pMPVAn9DRXb4N1FULipVljs0EmCQRgeOd8I=;
	b=xj2ihPojDcpU+vdqJVDn4YZG0jnKpaX05IIRTwZMSAXyRdq1Moie8e2LME+iAxLFE1aM
	 PV92w/gO4+pwA+T8hjAv1eIXrGe3fDSuEfv9YApzMdtsRQI/5M/m90pj4dpNCnX075yWj
	 xh9G5Fr17b4eQTKpFG4wJ3hWI3VnzYJxPqUE+AOpKSz+XzF6dBeNfsP8RyMafleDjDADY
	 b1KuwTcF0FEJ+Tnu/ru4jDD6UFKDB3mTAdn5vVm75lbn6uWOjrC+xCcuBvcBCu04XkVYv
	 tL3S7ww8msDXAbpp5v3FKyT/WGRcXZXpeCwV7qCnD7DS69yCwakUk2c3lQh1m2EOxHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPVYu7RD;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3279606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3279606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kPVYu7RD
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9525216ba0bso715799685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492110; x=1799096910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEm827f3pMPVAn9DRXb4N1FULipVljs0EmCQRgeOd8I=;
        b=kPVYu7RDk+DbSAYGRK3Wh24CaVDrSVGbFGYJPYGGoNNoGBq8DPPlsTNXe62q75MnrB
         jUWzb/bQl9o3Sz3YE9gSsozxfIxRaT8purpbUhRK2dlJpcFIoxHNG+fT9IQipAGm1Icp
         0RVC7Bd0/+gfW01lrj7A0AUpoPXww2iUjn99/B2+S1Qa1qC4v5LAtMe05ufAZnfSbPWB
         PsYAHGP6iphUf2oduwzm6rBUdHsUfEUulMoZl6tF4WFwlVNG+kNlbe6IXqj+T5K1gpRm
         tmaOMxjXMkUSwOJbSV/Wn3LEYW5Hxq/aAu0/dGAtIR1Lri6blrEPkqWTLg86r5FdW294
         OHDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492110; x=1799096910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEm827f3pMPVAn9DRXb4N1FULipVljs0EmCQRgeOd8I=;
        b=jCvxrrwLCNKka/C3RrOOuE6/pOMzJ6t6qmdQ/ib+clhwOeTzHF/VacirNXUJ0tWkGp
         o1fer9GOcdxzutrQ8SHSK/J2b1CVwx9s1bjN2dTsqYFY0PyX6ArbcyltLYJV9GIESfXD
         73XWIVhTDgKBa2M4wPseHb2HYXUCcO0oQk3uJB4Tjm3lY94o6vOTb8iSretl8xf2TZ5b
         qJ9JQTJy8NQkzQxCSA/6+dcGu6uPUN4TneUbBZ6KKEocHx+FHeS6loAhaUnLgYEmpZR0
         sZHFbaw4Jkf+f4fG9EJ+neYcatyLT4z//QLZRUzXjYy5BrIxSvPFrqPZUOjSlPWIK3vp
         460Q==
X-Gm-Message-State: AB4q+uFAWzIqJ3J8SJAc6gdx8b5e9X9gVszVS719Zc1yB2fJOq/oCVg1
	8sL3PL5jh/0+G4yVgiMPWlhOp8Oikrbuh5CfnPx5rpsxfhq14hjO90RYWp7u+EJu
X-Gm-Gg: AZFdTZfVHhKwg7GFTaRHqTPDIXFSjO40TEnmhJH9L0suW3SRo+EMTAyiTfzbCMEhSTy
	jECEWkFDKKF4fjA/VVG27LnJ+F4gsOhx2sDtbnUlngiCcL/NC56593u6q6YUOVrPR4ef5jYiC1I
	DdkmAGNul9BnPWllr0we+GGj4/F42shRzwrZCabCuXcvWY6DGbX3QZnNeTQCgpLr+nraoYiQDg2
	ZvuRo6ugj50TOKM44CTVImE2ZOOX+Wfhga4RgY9NLsM8zVv9WwbMttdtYNmtH9dpr520Wz4GmVJ
	KLzqlsNGY2TdWUGKm1XOKYVAStTKLsDQ/YYEbJUK6oYcTxQlkdycHT6wruN89Nsg6ozInbO3Zol
	xJSEHaF4DeUpnyn1mDpZOvPKGLy9CTfJY143g5iXNgscznSs6XVTdLPx/B9q9+6zDy7Nss0d/iu
	f+4DH1zJ6AiBpW35Y7tgfuoL0D/vqhJYSBXnpPMnebPNWLXSlVrKG1bg/ppZan3iWyNXjAz53RS
	TFOrx0VMTY/LbdW7OFv7iwJLgsV72vcrt5sX1rNR5cKOF2HXCK8zwPLzUx9nHYjSY1aTvVm4Y3p
	BabqQGn8N7S88JbMOQ7jh1SejlUbvBi/Z13FopElYx0a16h3r2NgVgSYzCJu/vkxxmmw+HT6OSh
	kYXQeOWgHQh9ih4GzLLu9Mw9vIATOIEghApEWSmx/k1k516LeSEycGcsbAqSzStDrw/vfkxvSP/
	1wNLs+GlDB+2lGrx0ljDLshxIZLpV52nZ/dREsbrRsFtvlXrGCZXIvgr4v/ijsJrlxxYgB
X-Received: by 2002:a05:620a:28d4:b0:953:d461:f2bd with SMTP id af79cd13be357-955a15b8954mr3800150185a.9.1798492109742;
        Mon, 28 Dec 2026 13:08:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 133/423] libsepol/cil: write glblub for a defaultrange in the AST
Date: Mon, 28 Dec 2026 16:01:24 -0500
Message-ID: <20261228210648.3758819-133-stephen.smalley.work@gmail.com>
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

secil2tree writes

    (defaultrange db_table glblub)

as

    (defaultrange db_table <?DEFAULT>)

which cannot be read as CIL.  The writer knows the six source and
target values of a default range, but not glblub.

Write glblub.

Fixes: 0b31424ac714 ("libsepol/cil: Create functions to write the CIL AST")
Reference: ANT-2026-V357BRDT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_write_ast.c              |   2 +
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/test-cil-write-ast-defaultrange.c   | 122 ++++++++++++++++++
 .../tests/test-cil-write-ast-defaultrange.h   |  10 ++
 4 files changed, 136 insertions(+)
 create mode 100644 libsepol/tests/test-cil-write-ast-defaultrange.c
 create mode 100644 libsepol/tests/test-cil-write-ast-defaultrange.h

diff --git a/libsepol/cil/src/cil_write_ast.c b/libsepol/cil/src/cil_write_ast.c
index f7afe0f511bf..7496bdf3560f 100644
--- a/libsepol/cil/src/cil_write_ast.c
+++ b/libsepol/cil/src/cil_write_ast.c
@@ -796,6 +796,8 @@ void cil_write_ast_node(FILE *out, struct cil_tree_node *node)
 			fprintf(out, " target high");
 		else if (def->object_range == CIL_DEFAULT_TARGET_LOW_HIGH)
 			fprintf(out, " target low-high");
+		else if (def->object_range == CIL_DEFAULT_GLBLUB)
+			fprintf(out, " glblub");
 		else
 			fprintf(out, " <?DEFAULT>");
 		fprintf(out, ")\n");
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index e2c474cebcf8..8f5b42cfa14b 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -55,6 +55,7 @@
 #include "test-cil-in-macro.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
+#include "test-cil-write-ast-defaultrange.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -134,6 +135,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
+	DECLARE_SUITE(cil_write_ast_defaultrange);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-write-ast-defaultrange.c b/libsepol/tests/test-cil-write-ast-defaultrange.c
new file mode 100644
index 000000000000..18b173b888fe
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-defaultrange.c
@@ -0,0 +1,122 @@
+#include "test-cil-write-ast-defaultrange.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+int cil_write_ast_defaultrange_test_init(void)
+{
+	return 0;
+}
+
+int cil_write_ast_defaultrange_test_cleanup(void)
+{
+	return 0;
+}
+
+/* A minimal MLS policy with one defaultrange statement per accepted value. */
+static const char defaultrange_policy[] =
+	"(class c1 (p))\n"
+	"(class c2 (p))\n"
+	"(class c3 (p))\n"
+	"(class c4 (p))\n"
+	"(class c5 (p))\n"
+	"(class c6 (p))\n"
+	"(class c7 (p))\n"
+	"(classorder (c1 c2 c3 c4 c5 c6 c7))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sensitivitycategory s0 (c0))\n"
+	"(mls true)\n"
+	"(allow t self (c1 (p)))\n"
+	"(roletype r t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0 (c0))))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(defaultrange c1 source low)\n"
+	"(defaultrange c2 source high)\n"
+	"(defaultrange c3 source low-high)\n"
+	"(defaultrange c4 target low)\n"
+	"(defaultrange c5 target high)\n"
+	"(defaultrange c6 target low-high)\n"
+	"(defaultrange c7 glblub)\n";
+
+static const char *const defaultrange_written[] = {
+	"(defaultrange (c1) source low)\n",
+	"(defaultrange (c2) source high)\n",
+	"(defaultrange (c3) source low-high)\n",
+	"(defaultrange (c4) target low)\n",
+	"(defaultrange (c5) target high)\n",
+	"(defaultrange (c6) target low-high)\n",
+	"(defaultrange (c7) glblub)\n",
+	NULL,
+};
+
+/*
+ * Every value cil_gen_defaultrange() accepts, including glblub, which has no
+ * low/high part, must be written back as valid CIL, so that the written AST
+ * can be compiled again.
+ */
+static void check_defaultrange(int (*write_ast)(FILE *out, cil_db_t *db))
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	size_t i;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	rc = cil_add_file(db, "policy.cil", defaultrange_policy,
+			  sizeof(defaultrange_policy) - 1);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(write_ast(out, db) == SEPOL_OK);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+	cil_db_destroy(&db);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "<?DEFAULT>"));
+	for (i = 0; defaultrange_written[i]; i++)
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, defaultrange_written[i]));
+
+	cil_db_init(&db);
+	rc = cil_add_file(db, "written.cil", buf, len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	CU_ASSERT(cil_compile(db) == SEPOL_OK);
+	cil_db_destroy(&db);
+
+	free(buf);
+}
+
+static void test_cil_write_ast_defaultrange(void)
+{
+	check_defaultrange(cil_write_build_ast);
+	check_defaultrange(cil_write_resolve_ast);
+	check_defaultrange(cil_write_post_ast);
+}
+
+int cil_write_ast_defaultrange_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_write_ast_defaultrange",
+				test_cil_write_ast_defaultrange)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-write-ast-defaultrange.h b/libsepol/tests/test-cil-write-ast-defaultrange.h
new file mode 100644
index 000000000000..66d315ad74d1
--- /dev/null
+++ b/libsepol/tests/test-cil-write-ast-defaultrange.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_WRITE_AST_DEFAULTRANGE_H__
+#define TEST_CIL_WRITE_AST_DEFAULTRANGE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_write_ast_defaultrange_test_init(void);
+int cil_write_ast_defaultrange_test_cleanup(void);
+int cil_write_ast_defaultrange_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

