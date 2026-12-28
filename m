Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492149;
	b=5eLGH7gcgLsT7y/aG7jt4bXmfMcYPSrNS2VwXWzVIWbS1Pw0OH+XzvaDzMJ65WCDvLrm
	 8Tajyh0WCLUg+qvZrz0zGHKvwkre+WQxFH8/wh1lXLnmsaX0sJcmfcfnXsSXVqzRLrRHH
	 7rmjZXpx3ACvn+ZJTEKh89CXEaahcMWTMICyvHsIGumd+kfai+MykYU9MWfAlLOL4uzjs
	 P4YCBXxeZh/u8NGkLEVK40UjgnWVCbX7W4rMDVK/ChUsfZLpWyNPcgo3rWi6wn8exZyDA
	 HHFgLKcbQGpPa2/HwizJtWYVvuTUmoF15qr1JLLd7IDyRYU3kTLsVMwmHukAlJ7pWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PaEpMkyQ2/bE16p5DQLSXUHqZ4YFUVPsS0uF9gNDY9k=;
	b=XFGM1E/RzFY3OLBTQxVvQ9WKad52QA5sDIBTfLz4pKOG00inOI/FNt6f/3JP45GDP7uE
	 xutW1BU8Eblwo0V8ycQKn3/GRJRwz71gGYaqg6L0VjtF7bMbLcGWbfdlbZgSTlzHydlV3
	 1imD4QE1sGAvLWeff2Q1JyXzs8RJ2rXbNdJyfApEVzt1L8WfYqaydpzPIB3uGGJdWJF9C
	 58oljYd+i2qx9+maSc+ClO2a28SEZ3Mzhw6AGMe1diYks8n3Ul+tiGfunp6blp6pTHs2B
	 DkcfbI1exaFw95eKpvgxD4F6HogUR0WNYPqmGOQfk90N5znHu0yORlw0og23IZibW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Be2LluQI;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C760606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C760606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Be2LluQI
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-95302c86c24so715286285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492148; x=1799096948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PaEpMkyQ2/bE16p5DQLSXUHqZ4YFUVPsS0uF9gNDY9k=;
        b=Be2LluQICNkPu14dG/DwEU1SATzTje0GaCPCV0NPtYCLkKN7kLihm44D2RhmES9Tjy
         lOkrygRt34t5EbheG5LGpc6jAQfDEW0oflqEOfQGIOTpUhePgkGV9cPZeEFPRpqTr7kz
         veeAeS8GSlbPU5fQnUSyXe42CQYh01JJmXFwwp+v/LNaisyCHXx1Zq7cfBTCNm5YCu+P
         yW5ixoXWcL1mKvsOQMkFqoE38oeDps/82Y63UV0XY9K/iBrKKZMQgrsIQ8/HPPmgPEba
         /hVdafe7Lk6GhZgPjxwIbipEjLh4Myqqs2oDMsesuIiRxxRpY9HKdHPqjVN2Id+GOrq0
         WZzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492148; x=1799096948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PaEpMkyQ2/bE16p5DQLSXUHqZ4YFUVPsS0uF9gNDY9k=;
        b=VygluB1WHOlPjHJx7Irfl5wlGGKcwRH923ZT7gduJsWBEAwPuf4FVJg/nT+yBV2vUs
         nHWjh1BIa0xqjjp60j2jKPr2zh8kFQWtFaqZWt6sywUMyv9Sf6Svp9ScbSQ6zyHONM8f
         WxU5os92We1jNM8wOSHie5qNv1s2t/3T9mloadH4AIVRSlWk9RIjgR2REakt4RA/5qzG
         UcORJXmWGgRpfhXlQaElB4B4cFjB6WW79BIuBD1Sscpi5/fysT8l8sA/CjXiG739TWex
         Zt+p9G2eC8L75kSuMIep2KL4t+43y3mykdMYI0EErgLP6xSQOP7NMTFTFGwJSC5dEyhl
         pFvw==
X-Gm-Message-State: AB4q+uFVtPEF39Xsoj667WT8J3d9UM+SN8pBRMc+nJpOeaNMJq4+7Hld
	ffIu+87JPk1Pn3yaMeIEmUhOn2FmB0ELYlZNmmlG6AwT/dmwgBkBdahgCsUJXLH0
X-Gm-Gg: AZFdTZeuCOuzHPprh0pDb0Fyl8n6mrlG9qP7GA0maYox6UYt5OkVIXnUfrTPQcuj8G7
	nLhVdi7EbEUhPWTGjZ8zEigG32JEpUu3GABPGYuEWLdSExLZFsZ5CFj9XM1vrxzK8ACIH8yYymr
	DIRFgXDbsfhb0BNRmKtpM7tp9sJZd+4yTDVgDl2r7darYGmVVJ0HvnDWforo2pZodoo8ODS8Yjb
	UJPVpIrWQkB/XS8K5E4K+AKFqDTxK06wzcUpYttPQ0kS7rXiNWtKIqtKg/cFUmeAwf0twxWuVTL
	/9iKIUSxkXI1W0L/NTuqU32dzsRdMmaixWI828WdqSwBO1eqnOAqDnyZFfj9LTTPRZ1Vqn7gN5c
	srWY4VBI6E+Ghspl10iNc11oiP1mCKcmhUOaQi1hyzjmhf/KkbQS4G6AkiSSLx1Bseka2piu5Qo
	VND4Bi5p5SoHlOQyHWst4JtyIbXBXmdjxkQp8u7/4b7uRE3pteeOt21pRfTkcgGVtRYYLpFWqwf
	kDWAt1Wola1iM1V2TP+gSbh5xecbWia5zeU1emoZQBOt/NxhYCWeUkF+nroaB7vKwwLZ65bGCjI
	9QuaP4CjWPlDzjUPAxHQTOKJoqHPVlcgJ+NPkZKTv552YCgHI8AhC8cCDIp3Ogsg+jMWKJnZpmT
	t7SgdUklTyKi/AVne607/ZRitR/gMPh38rtsfsei/v4tYFPsxfXC57p7qt7iMYbuFjbjJurPBb4
	lByDcGUqJTfllyfsmUGLw5fJ2ZTC9P1SfeXUtSMq3sOr/2PNACGYssqq5v5DlKR/IzF51O
X-Received: by 2002:a05:620a:c41:b0:952:c6c7:7309 with SMTP id af79cd13be357-9562cda2218mr3899198385a.61.1798492148045;
        Mon, 28 Dec 2026 13:09:08 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 198/423] libsepol: write the else branch of a disabled optional block to CIL
Date: Mon, 28 Dec 2026 16:02:29 -0500
Message-ID: <20261228210648.3758819-198-stephen.smalley.work@gmail.com>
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

checkpolicy -C wrote the rules of the wrong branch for an optional block
that is disabled and has an else branch:

    optional {
        require { type helper_t; }      # declared nowhere
        allow app_t self:file write;
    } else {
        allow app_t self:file read;
    }

The binary policy has "allow app_t self:file { read };", the CIL has
"(allow app_t self (file (write)))" and no rule of the else branch.
Nothing is reported.  That holds for every kind of rule in the block:
access vector rules, type, role and range transitions, role allow rules
and conditionals.  secilc builds a policy with the rules of the disabled
branch from this, or fails if one of them names what the block requires
and the policy does not have.

linked_block_to_cil() picks the branch that link_modules() enabled and
pushes it on the stack of declarations, but block_to_cil() started over
with the first branch of the block for the rules, while the functions it
calls for aliases and scopes take the top of the stack.  All three
callers push the declaration right before the call, and for the global
block and for a module that is not linked (checkmodule -C, pp) it is the
first branch, so take the top of the stack there as well.  That output
does not change: an else branch is still left out with a warning.

The new test compares the rules of the policy built from the CIL with
those that expanding the linked policy gives, for each kind of rule, for
a disabled and an enabled block with an else branch and for a disabled
one without.  The test for a block inside a disabled one now
compares the CIL for the blocks whose else branch applies as well.

An optional block in an else branch, whose own else branch the linker
may enable where the else branch around it does not apply, does not get
here: the compiler refuses it since the previous commit.

Reference: ANT-2026-QL1DHD2Q
Fixes: 451433255076 ("libsepol: add function to generate CIL from a module policydb")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  |   6 +-
 .../test-module-to-cil/optional-else.conf     |  80 ++++++++++++
 libsepol/tests/test-module-to-cil.c           | 114 +++++++++++++++---
 3 files changed, 182 insertions(+), 18 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/optional-else.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index f66841132059..837218383cfb 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -4267,7 +4267,11 @@ static int block_to_cil(struct policydb *pdb, struct avrule_block *block,
 	struct list *type_attr_list = NULL;
 	struct list *role_attr_list = NULL;
 
-	decl = block->branch_list;
+	/*
+	 * The declaration that the caller chose and pushed. For a linked
+	 * policy that is the else branch if the block is disabled.
+	 */
+	decl = stack_peek(stack);
 
 	rc = list_init(&type_attr_list);
 	if (rc != 0) {
diff --git a/libsepol/tests/policies/test-module-to-cil/optional-else.conf b/libsepol/tests/policies/test-module-to-cil/optional-else.conf
new file mode 100644
index 000000000000..d1b5ee54d124
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/optional-else.conf
@@ -0,0 +1,80 @@
+class process
+class file
+
+sid kernel
+
+class process { transition }
+class file { read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+sensitivity s1;
+dominance { s0 s1 }
+category c0;
+level s0:c0;
+level s1:c0;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+type kernel_t;
+type init_t;
+type app_t;
+type file_t;
+
+# on_t and on_r are for the rules that apply, off_t and off_r for the others
+type on_t;
+type off_t;
+role on_r;
+role off_r;
+
+bool app_bool false;
+
+role system_r;
+role system_r types { kernel_t init_t app_t on_t off_t };
+
+## Test 1 (the else branch of a block that is disabled)
+optional {
+	require {
+		type missing_t;
+	}
+	allow app_t off_t : file write;
+	allow app_t missing_t : file write;
+	type_transition app_t file_t : file off_t "off";
+	allow system_r off_r;
+	role_transition system_r off_t off_r;
+	ifdef(`enable_mls',`range_transition app_t off_t : process s1;')
+	if (app_bool) {
+		allow app_t off_t : file read;
+	}
+} else {
+	allow app_t on_t : file write;
+	type_transition app_t file_t : file on_t "on";
+	allow system_r on_r;
+	role_transition system_r on_t on_r;
+	ifdef(`enable_mls',`range_transition app_t on_t : process s1;')
+	if (app_bool) {
+		allow app_t on_t : file read;
+	}
+}
+
+## Test 2 (the else branch of a block that is enabled)
+optional {
+	require {
+		type app_t;
+	}
+	allow init_t on_t : file write;
+} else {
+	allow init_t off_t : file write;
+}
+
+## Test 3 (a block that is disabled and has no else branch)
+optional {
+	require {
+		type missing_t;
+	}
+	allow kernel_t off_t : file write;
+}
+
+gen_user(sys_user,, system_r, s0, s0 - s1:c0)
+sid kernel gen_context(sys_user:system_r:kernel_t, s0)
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index a22381092da9..f6729be5267a 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -594,28 +594,23 @@ static char *kernel_policy_to_conf(policydb_t *p)
  * enable its else branch, and the CIL of the linked policy has no rule of
  * either branch. An else branch applies where its block is not in a
  * disabled one.
- *
- * The CIL is only compared for the blocks without a branch that applies
- * here: for a block whose else branch applies, it has the rules of the
- * other one.
  */
 static void test_module_to_cil_linked_nested_else(void)
 {
 	static const struct {
 		const char *rule; /* the start of a line of the policy.conf */
 		int expected;
-		int in_cil;
 	} cases[] = {
-		{ "allow test1_t off_t", 0, 1 },
-		{ "allow test2_t off_t", 0, 1 },
-		{ "allow test3_t off_t", 0, 1 },
-		{ "allow test4_t on_t:file { read };", 1, 1 },
-		{ "allow test4_t on_t:process { transition };", 1, 0 },
-		{ "allow test4_t off_t", 0, 0 },
-		{ "allow test5_t on_t:file { read };", 1, 0 },
-		{ "allow test5_t off_t", 0, 0 },
-		{ "allow test6_t on_t:file { read };", 1, 0 },
-		{ "allow test6_t off_t", 0, 1 },
+		{ "allow test1_t off_t", 0 },
+		{ "allow test2_t off_t", 0 },
+		{ "allow test3_t off_t", 0 },
+		{ "allow test4_t on_t:file { read };", 1 },
+		{ "allow test4_t on_t:process { transition };", 1 },
+		{ "allow test4_t off_t", 0 },
+		{ "allow test5_t on_t:file { read };", 1 },
+		{ "allow test5_t off_t", 0 },
+		{ "allow test6_t on_t:file { read };", 1 },
+		{ "allow test6_t off_t", 0 },
 	};
 	policydb_t basemod, expanded;
 	sepol_policydb_t *pdb = NULL;
@@ -646,8 +641,87 @@ static void test_module_to_cil_linked_nested_else(void)
 		int in_direct = has_cil_line_with(direct, cases[i].rule, "");
 		int in_via_cil = has_cil_line_with(via_cil, cases[i].rule, "");
 
-		if (!cases[i].in_cil)
-			in_via_cil = expected;
+		if (in_direct != expected || in_via_cil != expected)
+			printf("\"%s\": expected %d, expanded %d, through CIL %d\n",
+			       cases[i].rule, expected, in_direct, in_via_cil);
+		CU_ASSERT(in_direct == expected);
+		CU_ASSERT(in_via_cil == expected);
+	}
+
+	free(via_cil);
+	free(direct);
+	policydb_destroy(&expanded);
+	policydb_destroy(&basemod);
+	sepol_policydb_free(pdb);
+	free(cil);
+}
+
+/*
+ * Linking enables the else branch of an optional block whose requirements
+ * are not met. The CIL of the linked policy must then have the rules of
+ * the else branch and none of the disabled one: the policy built from it
+ * has to have the rules that expanding the linked policy gives.
+ */
+static void test_module_to_cil_linked_optional_else(void)
+{
+	static const struct {
+		const char *rule; /* the start of a line of the policy.conf */
+		int expected;
+		int mls_only;
+	} cases[] = {
+		/* Test 1: the block is disabled */
+		{ "allow app_t on_t:file { write };", 1, 0 },
+		{ "allow app_t off_t:file", 0, 0 },
+		{ "type_transition app_t file_t:file on_t \"on\";", 1, 0 },
+		{ "type_transition app_t file_t:file off_t", 0, 0 },
+		{ "allow system_r on_r;", 1, 0 },
+		{ "allow system_r off_r", 0, 0 },
+		{ "role_transition system_r on_t:process on_r;", 1, 0 },
+		{ "role_transition system_r off_t", 0, 0 },
+		{ "range_transition app_t on_t:process s1", 1, 1 },
+		{ "range_transition app_t off_t", 0, 1 },
+		/* the rules of its conditional are indented */
+		{ "    allow app_t on_t:file { read };", 1, 0 },
+		{ "    allow app_t off_t:file", 0, 0 },
+		/* Test 2: the block is enabled */
+		{ "allow init_t on_t:file { write };", 1, 0 },
+		{ "allow init_t off_t:file", 0, 0 },
+		/* Test 3: the block is disabled and has no else branch */
+		{ "allow kernel_t off_t:file", 0, 0 },
+	};
+	policydb_t basemod, expanded;
+	sepol_policydb_t *pdb = NULL;
+	char *cil, *direct, *via_cil;
+	size_t len = 0;
+	unsigned int i;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-module-to-cil",
+			     "optional-else.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link the base module");
+
+	/*
+	 * The disabled branch also has a rule for the type it requires,
+	 * which the CIL compiler could not resolve.
+	 */
+	cil = module_to_cil_buf(&basemod, &len);
+	CU_ASSERT_FATAL(cil_to_policy(cil, len, 0, &pdb) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize the policy");
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand the base module");
+
+	direct = kernel_policy_to_conf(&expanded);
+	via_cil = kernel_policy_to_conf(&pdb->p);
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		int expected = cases[i].expected && (mls || !cases[i].mls_only);
+		int in_direct = has_cil_line_with(direct, cases[i].rule, "");
+		int in_via_cil = has_cil_line_with(via_cil, cases[i].rule, "");
+
 		if (in_direct != expected || in_via_cil != expected)
 			printf("\"%s\": expected %d, expanded %d, through CIL %d\n",
 			       cases[i].rule, expected, in_direct, in_via_cil);
@@ -800,6 +874,12 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "module_to_cil_linked_optional_else",
+				test_module_to_cil_linked_optional_else)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	if (NULL == CU_add_test(suite, "module_to_cil_module_names",
 				test_module_to_cil_module_names)) {
 		CU_cleanup_registry();
-- 
2.56.1

