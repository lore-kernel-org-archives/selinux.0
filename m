Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492169;
	b=cwqVLhcsiZZeZ2Z1RBbhG5KGQMFQhg+2ZUanibMs6XupqTbj/2+GCUYodaqTFVdyFv4M
	 BFnG9eeVzKX7c46PXY5VvQaZWgA6zrV+kj3IkUI/AcB1B71ya1uydFjMhuBq/foTRXNvB
	 OtgOQ2Nhy1eXKiW80w4udfUVJKIbs+AWRLLo6L/IljrJtPgqcO4uKFiTm13oU+uC/f05L
	 Oq2D6Ep+FtQiX3zTaQ0UUc1lrB/n9AtgBvzM69EGA7KRTn5VIVmvoPcgUhV1GMGF9Sibr
	 XPPH6c2JKpE1jhtyTi7WAaPkNrvqn2kKNjPhIu0rlPS3J6xzxsfobfV+9pQWPkWYqKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AMD3e9cLruaECNhsxZwH0vMIAnRitfYb+zejlfe06Y=;
	b=N+SU8qCbWavxjSy6gE1/X3WS1flZAIZnFVGuhpSvdYufXbYEgWlcgQmlpQvlyHqVtmPr
	 WQYlkyNyPAmXtTHMWZtQYeDCfkneheEeoAjaCKrw2cakj35Wj6ho78niTeslDD6IdmmQd
	 2OByyu/gIJwWiOZyJZd5Q6xTO966hx9c2dul72536HIaKcrgk3dSO++LcppxRUNHFWIp9
	 B1MiLnC96uDavZ8l3omj6JRVp678ucaUJTV9hE5OSUexlaLhMkhVAuFivDVHmrZukUw4X
	 v792SYcvcWWedmuTnTDUOkbstOMbzLW/DskI7jG70OhI/FEar3mcHUy1wxFCLnzEZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BA87QGK;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A04606A69F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46A04606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0BA87QGK
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c3441515fso736723685a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492168; x=1799096968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AMD3e9cLruaECNhsxZwH0vMIAnRitfYb+zejlfe06Y=;
        b=0BA87QGKScsAYFHLatCUFJkCISSoZR/SlChjlUml7au55Oqvd0tAQiLNjjbJcHj3tc
         B2akYZKIc/GGEV20C8OCwRVplc4ZX9x8ukludnWqO033TOrQRaZSJuyia1QGiXekQ68k
         lzQayrQyprtCyoWag2or57hvDf3dpC3La1dzUnBaOubKTeTQjJ1xzqH+owvPaNMzLTU1
         63eBQegZPsYED6h39ALz5uXOYhBjTQuFQQ6RcgrjL8kgD/njdwGGuXzODpkIn3vePehA
         Z++F2B9eClIVDKWB72Fzh3RcrcbPNU+KoYlWWmVP3VYnJePQ7KYIwhuBvCQGWlRsYfwt
         /h8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492168; x=1799096968;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AMD3e9cLruaECNhsxZwH0vMIAnRitfYb+zejlfe06Y=;
        b=EMKcIFxSVg3BA3NfCWepOap/MWGh+Pj6xLl1ZX3udHxtPevbmXlE014LMgjfO18WNC
         Cc3BSjwU5chHKzG9hn3iZ5TId/tHR7IhxRdtlLy6nxNCs3+uXEWlcS5OjZ5oFcX0b5hr
         IsOWM7Y6k+e6T+G6W/oB/VGkGjyVOAEU7T5p5ThZVKXbw9xDR+GJtxJlhXzLnUnhiLlb
         gScbRIC7V6JHvtKhFFpDqn0c/fLxt26LPD/nGJ0kqNgwVxGTlIhhQL2ldbVdciqi+CeM
         jrZ6Eekj0panEOdLulV+f1ZRqL9mq6v5REQqK5wufQX4lEKVtlduHo33qzRnrq41beOo
         oPSA==
X-Gm-Message-State: AB4q+uFOtIqXkh1+OzQddKVEy8w8+RD1KDUvF7Dy458K7pPX/Mz9NHTE
	Ua9IGHbsd2wPfnWtoHMt9c6bB6PnBEp1fbN7mrg1i1RO4zTZ5x9VzpmJPmBc55BS
X-Gm-Gg: AZFdTZenp+GbAzh5sE8pVcgUIFoLYMC0xnIstKE4ziZHX8AGrXbALtuoSAKqEJF3ZIz
	VrcuNMrZL+cwl4hjcqpOK7jbPhNizAYmvIS9Gm41MC9zg/M/QspVHcseTDxFpsHOOxaMq3mLmqd
	UQV+GGL/OXeYU/jQuGV6E30oAfQ81eKvTFRxGonsMuBffy9PYJt6wb9rNy2kex2GndoH9xWy/05
	RFH62ftW7WpFQ/wv+7ghaCCEWKmqi4dMQzLeJRFISOCD2g3c7qIVGo3WOviqZloHRvKx3eCbWYH
	/hf1+NpzNzA37WlktK28ZyDSNL798t+WvOEiIz99sW3F+7WgH8ywh4tEHzzlPfGN10ZJKYYq2OP
	Y/9sME9GKo9fSe59djqETm2md8gu4CamRmOkEnMfW2Kcw5UwotKhzMV+nYxd0FpAE7bday2Kv+G
	UAe8zDUrOZXnG9wP4cUJ9N+SGYiwL79CzOpHLpRwLp0wyPLH1hbEbvKNPhMxyrTsxoafLI/kvld
	AibQq4koTdDynviKwOcmUwFsiRB+tHueTW5R9/lypfzf/Ee70+dnCKXkMEL18xw+AmQbWGq3k7O
	WJOOVNv8HCHmpS5irfOMLaXlzoPoi9omxHRNTwzdpzw+w0eOwCgqgFf3YUvSKJ86dOkjRSjGhVH
	e2zRcvwrYT+Gj73LUENY2JXi6jZqSJSKcDKsWh2Pbo9WSDQvv87CZrYVpaGXAAaWsG65osmRQx2
	oiboQk5wA7tRozAs8jJRVkdHX8X4mILkWhO6wNv1RbAga4Poz9LWdHnYNEdf8Kj2fj3lFB
X-Received: by 2002:a05:620a:4712:b0:946:1dc:a276 with SMTP id af79cd13be357-955a1c826edmr3930690685a.18.1798492168131;
        Mon, 28 Dec 2026 13:09:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 233/423] libsepol/cil: refuse dom, domby and incomp against a name in a constraint
Date: Mon, 28 Dec 2026 16:03:04 -0500
Message-ID: <20261228210648.3758819-233-stephen.smalley.work@gmail.com>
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

secilc compiles

    (constrain (process (ptrace)) (dom r1 sysadm_r))

without a message, and libsepol refuses to read the policy that is
written ("Invalid constraint expr").  A user, role or type can only
be compared with a name by eq and neq.

The check of a constraint expression looks at the operator when u2
or t2 is on the right side, but not when a name or a list of names
is.  Check it there as well.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-P2KN7T7E
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c              |   5 +
 libsepol/tests/libsepol-tests.c            |   2 +
 libsepol/tests/test-cil-constraint-names.c | 141 +++++++++++++++++++++
 libsepol/tests/test-cil-constraint-names.h |  10 ++
 4 files changed, 158 insertions(+)
 create mode 100644 libsepol/tests/test-cil-constraint-names.c
 create mode 100644 libsepol/tests/test-cil-constraint-names.h

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index 207325009b44..c658198c1459 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -296,6 +296,11 @@ int cil_verify_constraint_leaf_expr_syntax(enum cil_flavor l_flavor,
 				goto exit;
 			}
 		}
+		if (op != CIL_EQ && op != CIL_NEQ) {
+			cil_log(CIL_ERR,
+				"A string or list on the right side must be used with eq or neq as the operator\n");
+			goto exit;
+		}
 	} else {
 		if (r_flavor == CIL_CONS_U1 || r_flavor == CIL_CONS_R1 ||
 		    r_flavor == CIL_CONS_T1 || r_flavor == CIL_CONS_L1) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b27e07ea717f..27f5b05949d7 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -81,6 +81,7 @@
 #include "test-module-to-cil-xen.h"
 #include "test-cil-cats.h"
 #include "test-cil-validatetrans.h"
+#include "test-cil-constraint-names.h"
 #include "test-cil-filecon-any.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
@@ -194,6 +195,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(module_to_cil_xen);
 	DECLARE_SUITE(cil_cats);
 	DECLARE_SUITE(cil_validatetrans);
+	DECLARE_SUITE(cil_constraint_names);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-constraint-names.c b/libsepol/tests/test-cil-constraint-names.c
new file mode 100644
index 000000000000..bbb6791f134e
--- /dev/null
+++ b/libsepol/tests/test-cil-constraint-names.c
@@ -0,0 +1,141 @@
+#include "test-cil-constraint-names.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+
+extern int mls;
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+static const char *const base_policy =
+	"(class process (ptrace)) (classorder (process)) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(user system_u) (role sysadm_r) (type sysadm_t) "
+	"(userrole system_u sysadm_r) (roletype sysadm_r sysadm_t) "
+	"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+	"(sidcontext kernel (system_u sysadm_r sysadm_t ((s0) (s0)))) "
+	"(allow sysadm_t self (process (ptrace)))";
+
+/* The expected compile errors would otherwise clutter the test output. */
+static void discard_cil_log(int lvl, const char *msg)
+{
+	(void)lvl;
+	(void)msg;
+}
+
+int cil_constraint_names_test_init(void)
+{
+	cil_set_log_handler(discard_cil_log);
+	return 0;
+}
+
+int cil_constraint_names_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy together with one constraint statement and return
+ * the result of cil_compile(). What CIL accepts, libsepol must be able to
+ * read: sepol_policydb_to_image() reads back the image that it wrote.
+ */
+static int compile_constraint(const char *constraint)
+{
+	char text[1024];
+	cil_db_t *db;
+	sepol_policydb_t *compiled = NULL;
+	void *image = NULL;
+	size_t image_len = 0;
+	int n, rc;
+
+	n = snprintf(text, sizeof(text), "(mls %s) %s %s",
+		     mls ? "true" : "false", base_policy, constraint);
+	CU_ASSERT_FATAL(n > 0 && (size_t)n < sizeof(text));
+
+	cil_db_init(&db);
+	CU_ASSERT_EQUAL_FATAL(cil_add_file(db, "constraint.cil", text, n),
+			      SEPOL_OK);
+
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK) {
+		CU_ASSERT_EQUAL_FATAL(cil_build_policydb(db, &compiled),
+				      SEPOL_OK);
+		CU_ASSERT_EQUAL(sepol_policydb_to_image(NULL, compiled, &image,
+							&image_len),
+				0);
+		free(image);
+		sepol_policydb_free(compiled);
+	}
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/*
+ * Names are compared with eq and neq only. dom, domby and incomp are defined
+ * between r1 and r2 and between levels; a binary policy that uses one of
+ * them against a name is refused by validate_constraint_nodes().
+ */
+static void test_cil_constraint_names_operator(void)
+{
+	static const char *const accepted[] = {
+		"(constrain (process (ptrace)) (eq u1 system_u))",
+		"(constrain (process (ptrace)) (neq r1 sysadm_r))",
+		"(constrain (process (ptrace)) (eq t2 (sysadm_t)))",
+		"(constrain (process (ptrace)) (dom r1 r2))",
+		"(constrain (process (ptrace)) (domby r1 r2))",
+		"(constrain (process (ptrace)) (incomp r1 r2))",
+		"(validatetrans process (eq u3 system_u))",
+		"(validatetrans process (neq r3 sysadm_r))",
+		"(validatetrans process (eq t3 sysadm_t))",
+	};
+	static const char *const ops[] = { "dom", "domby", "incomp" };
+	static const char *const operands[][2] = {
+		{ "u1", "system_u" }, { "u2", "system_u" },
+		{ "r1", "sysadm_r" }, { "r2", "sysadm_r" },
+		{ "t1", "sysadm_t" }, { "t2", "sysadm_t" },
+	};
+	static const char *const xoperands[][2] = {
+		{ "u3", "system_u" },
+		{ "r3", "sysadm_r" },
+		{ "t3", "sysadm_t" },
+	};
+	char constraint[128];
+	size_t i, j;
+
+	for (i = 0; i < ARRAY_SIZE(accepted); i++)
+		CU_ASSERT_EQUAL(compile_constraint(accepted[i]), SEPOL_OK);
+
+	for (i = 0; i < ARRAY_SIZE(ops); i++) {
+		for (j = 0; j < ARRAY_SIZE(operands); j++) {
+			snprintf(constraint, sizeof(constraint),
+				 "(constrain (process (ptrace)) (%s %s %s))",
+				 ops[i], operands[j][0], operands[j][1]);
+			CU_ASSERT_NOT_EQUAL(compile_constraint(constraint),
+					    SEPOL_OK);
+		}
+		for (j = 0; j < ARRAY_SIZE(xoperands); j++) {
+			snprintf(constraint, sizeof(constraint),
+				 "(validatetrans process (%s %s %s))", ops[i],
+				 xoperands[j][0], xoperands[j][1]);
+			CU_ASSERT_NOT_EQUAL(compile_constraint(constraint),
+					    SEPOL_OK);
+		}
+	}
+}
+
+int cil_constraint_names_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_constraint_names_operator",
+				test_cil_constraint_names_operator)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-constraint-names.h b/libsepol/tests/test-cil-constraint-names.h
new file mode 100644
index 000000000000..f0e0d53495ca
--- /dev/null
+++ b/libsepol/tests/test-cil-constraint-names.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CONSTRAINT_NAMES_H__
+#define TEST_CIL_CONSTRAINT_NAMES_H__
+
+#include <CUnit/Basic.h>
+
+int cil_constraint_names_test_init(void);
+int cil_constraint_names_test_cleanup(void);
+int cil_constraint_names_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

