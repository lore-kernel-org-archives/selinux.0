Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492059;
	b=hz2lAlB17jAIyjNys5TU6NZsbWdcXhDtS+a9mz9ly5eyN3eWEiR2uZLRkPe9f8yGEzVl
	 577KXH1COHn+Q1QRRprC0j4KoMG1zZwijdfZfB422idib8weaWMTBIPSc91G/P/lDpShT
	 uCSd82xC+2Z+cr9tYepdNyFvZ2CKT11E7TditiqToGuLrO7kbRGqVFPZc4wFC2ovplm5S
	 zePfL+ZP56rKYxzinbmzm5PCTK6kVNy58U3Tgc9hz+nUv270ERjdALLfr7xJQv5Pg6eni
	 Th4/e8bIp2HJaDcytjFlyUHh/haAPL4kemSU/y7FCc4DUEmweNsEW2J+Bokmrxl1jwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NvnukkkYH3N1uXchwafDC2f0PxFF+ZVLDuzkmL7M8NE=;
	b=bamB2PzwwzDWdhlpAcpsNBaldtydzqP0gJGVv4hAaFOcGN4ceqEgrb4ubd6wV83Xe4JB
	 a16GG1PaQcdFSzYJcME+idG6z85923eva7U/+81wRKxcVz/4eP1c7T2iJq/bQtKS2f6U/
	 NfrfxJ4QmUchTHwSnfNpcs/iCQypEN+H5gQD2LH87KTW/YUqBz58PzlkWcsSfdo5cGFon
	 /o3/Wy3/CVqnOPJJREBmbWUPWL/JXfQkYxyyutYIS1N0fETQ19m0rq7wO+JbTzZdrdcNh
	 5fELFKf0UwrlAxPXiSptPRQfQr/Ym2dG74sSsIcMe4dTgbzsyJMn7UqZG6yy/cuYEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU+ulc28;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AFA9606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AFA9606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU+ulc28
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c9138f7edso725093885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492058; x=1799096858; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NvnukkkYH3N1uXchwafDC2f0PxFF+ZVLDuzkmL7M8NE=;
        b=aU+ulc28/5YeKG6A4G4sI1NZtSNikUJjJP59N0pizf1FxEz19CwyqqnmiGJQT3bYNv
         FpfVH5Jxo2nrwBPulZkMKlekiWOCMeyYTyKNO/Fb5WfL3ebusZvnp9ygea3j3p3BTBj6
         KqOuNIRy9YSjW9N/+qxllGXAC3rVcpOJldHh9JBbNp8Tt2dBFtCzg5P9obEJzqXFbbMR
         tYfyfkRTNKA39dYGQxcnabVEr1XFBcHO0EgUTI6XwfURZGm5XYv1CfzDzN5gier8pOUp
         C0sdK81tRvpwZy2MzFtMm+X9+Rrb21YuUIQJvgmgXYE4m7Xmv2J5K2Y21ej0lUEjAiNc
         Xqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492058; x=1799096858;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NvnukkkYH3N1uXchwafDC2f0PxFF+ZVLDuzkmL7M8NE=;
        b=xhX/7Gg/YBHa2SXssVWUQvAD0n9CtudTcTgtN2lDFAy2sFfZDGJ8Kc0pGhzq9lGHFQ
         M1uQgJR47Ntkplfm+ZG2zVHMrVMfGC9wBtlcxn3oxSik24helqkPqZBrGApSM6x/ihtA
         xYbortdbCvYJLwPtY4LA1fz20OzA8TkKZ1JDjq9l7Pwdvl+4nEOexce/oFDp41/08CIN
         ABKibqwig7/mBc71a0OITqp6PkDnNvmRuwiyCy5own1YE1NlxbbrxevECOwlo/fulqAh
         ZSh62AI8YZBp9BykYFG3fNrbwbyKvW6E/5x+n77lk/ZPbDlO/IzCdbBDfKLlXWgm21Ab
         PwYA==
X-Gm-Message-State: AB4q+uH05k1PSPHVqFxvlEBamVk+AdmjpUdChuYmzfjeJVt48KRXU/e/
	kylu/M/Fi+BOZGOfOGPjA2fmeMbpks32dKn4zVroTuZ7zkOIHpyUSOjSE0VZtEB+
X-Gm-Gg: AZFdTZfLnSWmZMYR8lpngW8wnVVGQkARXameBV/SbUBDsvhCo/T1bU08VaWpR8aZ9qn
	aMWvz2u9BsuAEoD87zpro2Uswj3ZyMeRxEYh92Hxl6+RDxyOYQhBqCiIxHVoOjDJA2MsZYjM6ax
	G/0PB8yGbUyAsoXQAq2TKPRNMroxBPPWYVWtnbPkVcr6GBHpmsNMkJTlKrecoF0wi5sDiUVsK4v
	ynkltqJdLQ/0EEB8PUBtODVLpT/3bA9s9XUlwfc3DswROEUQaDvkAl3/hH4ScCayZpXdlY9JyXT
	E/Yj6kdOlmdMUOcSvC7fXOCDX2M2f+okyipT6tNyrJf6xMA/kRCGkyjt1h23V0kL4LgqUyASL0/
	5BMJT+d2IPTd0R3IDLu6rKuc8zfeWyuYJG0H9Vl7YejMNd4ci0zII2HgHYq3bjwftM8USjMJQBn
	Ms5r6aYyp1yFi3th8UA8UISPzCNZfcVMOxIRBr/DaA2u+j7OCbCqIvKE1DWffCN2ulL+cybHRnr
	50yo3/pDnoPjBk2Gujn2AB+ACoRJ1qfs93Bz7qfWP43lB+2X+9IjjDOW0LlDm95ejHwlrg4C6wD
	BZRp6s53P36aGecvoYosyawKQgkRXkx0qGbHUDf0G9jJ70PUVjFOlkPsP3wkPpnoSKcj1fAqqsB
	W4UI/RfV0a4cFodYxXGFurH4kcdHINDtykzxnS3Ax7HhAvv8at1LSmH6u8uHLmwc7b95fyYj0UX
	BsGov8Z9Lr/FdTnmV71z3R99E7UTK9MdZ2C6k+kcTCmSjQoBsCRKNSmrQpKsQsL7BcR7Q3Dw==
X-Received: by 2002:a05:620a:f04:b0:94a:934:6e97 with SMTP id af79cd13be357-9562be121f0mr3732383385a.50.1798492058507;
        Mon, 28 Dec 2026 13:07:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 049/423] libsepol/cil: refuse a constraint on levels in a policy without MLS
Date: Mon, 28 Dec 2026 16:00:00 -0500
Message-ID: <20261228210648.3758819-49-stephen.smalley.work@gmail.com>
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

For a policy without MLS, secilc takes a constrain or validatetrans
statement that compares levels,

    (constrain (file (read)) (dom l1 l2))

prints nothing, exits with status 0 and writes a kernel policy that
libsepol does not read again:

    libsepol.validate_constraint_nodes: Invalid constraint expr

checkpolicy -b, setfiles -c and semodule fail on it in this way,
without the name of a file or a line.  checkpolicy refuses the same
constraint of a policy.conf without MLS when it compiles it.

mlsconstrain and mlsvalidatetrans are left out of a policy without
MLS.  The plain statements are converted whatever their operands are.

Refuse l1, l2, h1 and h2 in them when the policy has no MLS.  The
message comes with the position of the statement:

    MLS constraint expression in non-MLS policy
    Failed to insert constraint into policydb
    Binary policy creation failed at mymodule.cil:1

Reference: ANT-2026-5KEF028L
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c        |   6 ++
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-cil-constraint.c | 145 +++++++++++++++++++++++++++
 libsepol/tests/test-cil-constraint.h |  10 ++
 4 files changed, 163 insertions(+)
 create mode 100644 libsepol/tests/test-cil-constraint.c
 create mode 100644 libsepol/tests/test-cil-constraint.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 9ca05071d48e..081f33d0531e 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -3337,6 +3337,12 @@ static int __cil_constrain_expr_leaf_to_sepol_expr(
 		break;
 	}
 
+	if (pdb->mls != CIL_TRUE && expr->attr >= CEXPR_L1L2) {
+		cil_log(CIL_ERR,
+			"MLS constraint expression in non-MLS policy\n");
+		goto exit;
+	}
+
 	if (r_item->flavor == CIL_CONS_OPERAND) {
 		expr->expr_type = CEXPR_ATTR;
 	} else {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 1a7753976497..2423830cd8da 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -34,6 +34,7 @@
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
 #include "test-cil-ast-size.h"
+#include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 
@@ -94,6 +95,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(cil_ast_size);
+	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 
diff --git a/libsepol/tests/test-cil-constraint.c b/libsepol/tests/test-cil-constraint.c
new file mode 100644
index 000000000000..b07be44355aa
--- /dev/null
+++ b/libsepol/tests/test-cil-constraint.c
@@ -0,0 +1,145 @@
+#include "test-cil-constraint.h"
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
+			   "(allow t self (file (read)))\n";
+
+static const char *const level_exprs[] = {
+	"(dom l1 l2)",
+	"(domby l1 h2)",
+	"(incomp h1 l2)",
+	"(eq h1 h2)",
+	"(neq l1 h1)",
+	"(dom l2 h2)",
+	"(not (dom l1 l2))",
+	"(or (eq t1 t2) (dom l1 l2))",
+	"(and (dom l1 l2) (eq u1 u))",
+	NULL,
+};
+
+static const char *const plain_exprs[] = {
+	"(eq u1 u2)",
+	"(dom r1 r2)",
+	"(or (eq t1 t2) (neq t2 t))",
+	NULL,
+};
+
+int cil_constraint_test_init(void)
+{
+	return 0;
+}
+
+int cil_constraint_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Build the base policy plus "(<rule> <expr>)", once per expression. Either
+ * the build fails, or its result survives being written and parsed again.
+ */
+static void test_exprs(const char *rule, const char *const *exprs, int valid)
+{
+	cil_db_t *db;
+	sepol_policydb_t *sepol_db;
+	char cil[128];
+	void *image;
+	size_t len;
+	int rc;
+
+	for (; *exprs; exprs++) {
+		db = NULL;
+		sepol_db = NULL;
+		image = NULL;
+
+		snprintf(cil, sizeof(cil), "(%s %s)\n", rule, *exprs);
+
+		cil_db_init(&db);
+		cil_set_mls(db, mls);
+
+		rc = cil_add_file(db, "base.cil", base, strlen(base));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_add_file(db, "rule.cil", cil, strlen(cil));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_compile(db);
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+		rc = cil_build_policydb(db, &sepol_db);
+		CU_ASSERT_EQUAL(rc == SEPOL_OK, valid);
+		if (rc == SEPOL_OK) {
+			/* The image is validated by parsing it again. */
+			rc = sepol_policydb_to_image(NULL, sepol_db, &image,
+						     &len);
+			CU_ASSERT_EQUAL(rc, 0);
+		}
+
+		free(image);
+		sepol_policydb_free(sepol_db);
+		cil_db_destroy(&db);
+	}
+}
+
+/* Comparing levels is only meaningful when the policy is MLS. */
+static void test_cil_constraint_levels(void)
+{
+	test_exprs("constrain (file (read))", level_exprs, mls);
+	test_exprs("validatetrans file", level_exprs, mls);
+}
+
+/* Without MLS the mls* statements are dropped, so they always build. */
+static void test_cil_constraint_mls_levels(void)
+{
+	test_exprs("mlsconstrain (file (read))", level_exprs, 1);
+	test_exprs("mlsvalidatetrans file", level_exprs, 1);
+}
+
+static void test_cil_constraint_no_levels(void)
+{
+	test_exprs("constrain (file (read))", plain_exprs, 1);
+	test_exprs("validatetrans file", plain_exprs, 1);
+}
+
+int cil_constraint_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_constraint_levels",
+				test_cil_constraint_levels)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_constraint_mls_levels",
+				test_cil_constraint_mls_levels)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_constraint_no_levels",
+				test_cil_constraint_no_levels)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-constraint.h b/libsepol/tests/test-cil-constraint.h
new file mode 100644
index 000000000000..df53e9a9734f
--- /dev/null
+++ b/libsepol/tests/test-cil-constraint.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CONSTRAINT_H__
+#define TEST_CIL_CONSTRAINT_H__
+
+#include <CUnit/Basic.h>
+
+int cil_constraint_test_init(void);
+int cil_constraint_test_cleanup(void);
+int cil_constraint_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

