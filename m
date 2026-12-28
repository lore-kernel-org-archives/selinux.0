Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492148;
	b=49385ULIhSu8rCeqroyUt+1QWuyF86PfvsCxhMG7HzwdIU9fOjb0gPH8ZGAe0Ab8DV5i
	 aQncQE3y0HmAiW5DcLpwJBCboHYYvp328ZnatcD29xsuK1V662Ss4g6jFFvsn2L310YYv
	 8Cgta04lHSFNsZgwQ6PQZXj48DoWCXRdgaQlzurX0VjJ6+liJR6LcdRXvpysVAjUh2RJk
	 /cqQrLLeA1RDhoebgzKdhvDhtndZDuGRIXOzPlkbrvueRRNIJ8n1+DOrAvTCH9rqL8P1/
	 5QrRxcgi91OeXYzX4etpZaZ6SMc+gK2ixwZcW0KmISAldkndWmadYfAU4R8do5DvBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=km/epoToLT++yzNfRT+RevL4mnG/sUFdpld/uqcMQk8=;
	b=1R/GNWB//2FpLxjyg7OBpEfRrwCj8mkwm6mDXPkBWrI0cf2tCJ66PxzAVP7rfIcF5mBN
	 tdvLCPChfOqTM24c9BCpkvT2ej3vQ5aBa8rSN53z7nrE8xOLAZiMfWGWKqmv1LsHT5R94
	 RCjqF4DaIxM04biY2H8B4LPajSZZcqt/TGyVJvRZZVEuMwQh+/K7MRQ/xSWuTwO1o8ukJ
	 AcU1idIH/QGtIlzGRDOII2wQnuxu9kf0tDyIAS1QJrSlabi6LqIBD/SZESlO/OJ5xGb5C
	 cJ4y+s7TusqOew3arKY3v8xIyGE8cK4QcgDgkeg59ghPxnmsDyaP9Nnb8MyFlVRou8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O67ZCznz;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1A1606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1A1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O67ZCznz
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94b098d8ce5so448428185a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492147; x=1799096947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=km/epoToLT++yzNfRT+RevL4mnG/sUFdpld/uqcMQk8=;
        b=O67ZCznzyaRhME0kA/439OM5z9c7eP0g8HAnCGCMQWs+91IZW8R9pAdxVV1EAPCR7g
         n/Js1Q67kMqW9ZHmSDvolfLsELa+HGRXzcFI0k9ituz6nE2RtyX2YRTH2DsWw+R0I0Ce
         78IcltsyESrA6GwkQnEo4BPlDP9Hc1rUzwZopLVtdzV5aAl6c/2jVgtjHD6dXvezKWNG
         1QzUsLq9LotB2uKORWDJivtyLNrzswDjt8ebRlGD605maKDFXq8aNWO0u3DiWBG80kCV
         vdAMcn2cpvrK3fjzy3Dv768EWygWmJV1wTahKlkNgfmhRVpqsLzplG+xpNx7qToQw6TN
         I7WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492147; x=1799096947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=km/epoToLT++yzNfRT+RevL4mnG/sUFdpld/uqcMQk8=;
        b=eLWg6N/2R+u+pjhxONp+0JJWlsox8+s64/rBYcATSJRASOvxunyHWUG7pmmMuMW1xg
         885n1cn/9o1UiJi2qrp9INV3sOLjeY1JZTI6Sbef9p0kSouSnLid7VUXw4shdVKFuzZi
         wVNXMEkSy/ef1WDRymFRXjo5QBPI8b8xl22wZeB3lh3L6jz6uoGetZIGsjnRW2PshR3e
         z4P7jEQWNK0LlBgn7yWGJUloiDAraIdYAZjO11ZvjS24oi2uJOihoN7h7TiY+D4K08Pc
         R0f5rLZbB1IpmSjRv2pu55EVHcOAQOdCghEnnJPpw+IL+YT2Y6SFQiDk0ttEUD02Cyjg
         i+9A==
X-Gm-Message-State: AB4q+uGOxYDXJPApiFaAerpjIlMzbRHjL6NATV7T+sLnY93p4Qun1Lbe
	lvrax1t6vXvgPav9kxgKdhef6dCgufBokJGTYo4Tm28pHXbiwi0nQ6JIQJCEF9Fo
X-Gm-Gg: AZFdTZcKCE8WEQKP5qaaFqhnJKkE9LNKxLTg9RBjFhbm6jFskZD7E7fcn9RIz6NJtIl
	tJZszQiKt/MpbCSfAsSPSRgidCZx5qvowVuLqdCz7IDb03commadMeEKchPSxs3t4wz2KYyIH3B
	APviXltVfQQH2oIOQU3QgWHazDcII6lOK9zZ52/MwtuO48Mlea+dvvys00aUPAWnS18NiU06Ah3
	wlOyKZven6JWVmeb7kFkZXhLzShh72iuP0FW+quWCPIyUsr+O2pif+RPUQlmjhM1XMYg8X1Y5R6
	G1ZCeSwsW8utm4XRnzdhu2OrpJ2TJCuwXZs8bMZ+VNrojpNFQKjW8+PW1r1Jvb/Ne4arI/H/dbQ
	/vmtT4CvDDiM5qevnIQpcTuYL2apaYzisbG6SGo+fukOXNd87lByovLgGnsglN1lrHbgN2gtfii
	cxIbxgF2Z2+x7qjVY+VCVwuV4HmBOzUVAv9z0Vcf2PIgAinCxeYY5yspUe3sOv8zYWKw1yfR8fq
	f497wvdJnTQ6G4SXZk9r7RW8hsVcf+L4BmbyhkFUMY/JCR1iVUqzhDnMVWgZSudi1YX0ZIIOd4S
	p+ElAafCQ82vz6C78Cp+8TaHX3x2AN28u+0lSKwwfHC+4D3KAQky/Idmes0P0E5OEOjNvFz1DpX
	9hgVogcOF7KrI7H2QjXzxcMcoqCOv7toLII8fl8bmfalHbZ6wT7obR2MdHwqO4XdcKvcwURCFbf
	xafPbVv4wpKfzLK773k2sBzETbpHZ/LesF9mkrEwSqiil4ruy/Y/jcId6bg7RasXEmUPw0tA==
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id af79cd13be357-9562d93af6bmr3803282785a.36.1798492146914;
        Mon, 28 Dec 2026 13:09:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 196/423] libsepol: keep the types of a role that are given with an excluded type
Date: Mon, 28 Dec 2026 16:02:27 -0500
Message-ID: <20261228210648.3758819-196-stephen.smalley.work@gmail.com>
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

A module or a policy that is converted to CIL lost the types of a role
whose "role ... types" statements exclude a type, as in

    role staff_r types { domain -kernel_t };

The CIL has the role and an attribute for the type set, but no roletype
statement, so the role has none of these types.  A role's statements in
one block share one type set, so the types of its statements without an
exclusion in that block were lost with them.  Nothing is reported.
Contexts with these types are invalid in the resulting policy, and
secilc fails if the policy itself has one, e.g. for an initial SID.
This is so for checkpolicy -C, checkmodule -C and pp, and with pp for
"semodule -i" of a module package.

role_to_cil() only writes a roletype statement for a type that is in
scope in the block, see f42d013eecb0 ("policycoreutils/hll/pp: Fix
role/roletype scoping").  For a type set with excluded types, or with *
or ~, process_typeset() does not return the names of types but the name
of one attribute that it generates for the set.  No scope knows of that
name, so the statement was always left out.

Write the statement for a generated attribute without that test, for a
role and for a role attribute.  The attribute is declared in the same
block, right after the statement, and the types that it is made of are
those of the statements of that block.

Each package is converted on its own.  Where two packages give types to
one role in their global blocks, the module linker puts the excluded
types of both together before it expands the set, so that an exclusion
in one package also takes away what the other one gives:

    base:   role staff_r types kernel_t;
    module: role staff_r types { domain -kernel_t };

leaves staff_r without kernel_t after semodule_link and semodule_expand.
The CIL of one package cannot name what another one excludes, and pp and
secilc have always given staff_r kernel_t here.  That does not change:
the exclusions of a package apply to its own statements, as those of a
statement in an optional block do with the linker as well.

The new test compares the types that roles have in the policy built from
the CIL with those that expanding the module gives them, for a role, a
role attribute, and statements in an optional block that is enabled and
in one that is not.

Reference: ANT-2026-K0TJLO71
Fixes: f42d013eecb0 ("policycoreutils/hll/pp: Fix role/roletype scoping")
Fixes: 54b3e9b946ab ("libsepol: with pp to CIL, only associate declared roleattributes with in-scope types")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  | 21 +++-
 .../test-module-to-cil/role-types-negset.conf | 60 ++++++++++++
 libsepol/tests/test-module-to-cil.c           | 95 +++++++++++++++++++
 3 files changed, 173 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/role-types-negset.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index b896a57408f6..216391293aa0 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -1138,6 +1138,15 @@ exit:
 	return rc;
 }
 
+/*
+ * Whether process_typeset() gives one generated attribute for the type set,
+ * in place of the names of its types.
+ */
+static int typeset_needs_attr(const struct type_set *ts)
+{
+	return !ebitmap_is_empty(&ts->negset) || ts->flags != 0;
+}
+
 static int process_typeset(struct policydb *pdb, struct type_set *ts,
 			   struct list *attr_list, char ***names,
 			   unsigned int *num_names)
@@ -1147,7 +1156,7 @@ static int process_typeset(struct policydb *pdb, struct type_set *ts,
 	*names = NULL;
 	*num_names = 0;
 
-	if (!ebitmap_is_empty(&ts->negset) || ts->flags != 0) {
+	if (typeset_needs_attr(ts)) {
 		rc = set_to_names(pdb, 1, ts, attr_list, names, num_names);
 		if (rc != 0) {
 			goto exit;
@@ -2575,8 +2584,11 @@ static int role_to_cil(int indent, struct policydb *pdb,
 			goto exit;
 		}
 
+		// A generated attribute is declared below, in this block, and
+		// no scope knows of it.
 		for (j = 0; j < num_types; j++) {
-			if (is_id_in_scope(pdb, decl_stack, types[j],
+			if (typeset_needs_attr(ts) ||
+			    is_id_in_scope(pdb, decl_stack, types[j],
 					   SYM_TYPES)) {
 				cil_println(indent, "(roletype %s %s)", key,
 					    types[j]);
@@ -2610,8 +2622,11 @@ static int role_to_cil(int indent, struct policydb *pdb,
 			goto exit;
 		}
 
+		// A generated attribute is declared below, in this block, and
+		// no scope knows of it.
 		for (j = 0; j < num_types; j++) {
-			if (is_id_in_scope(pdb, decl_stack, types[j],
+			if (typeset_needs_attr(ts) ||
+			    is_id_in_scope(pdb, decl_stack, types[j],
 					   SYM_TYPES)) {
 				cil_println(indent, "(roletype %s %s)", key,
 					    types[j]);
diff --git a/libsepol/tests/policies/test-module-to-cil/role-types-negset.conf b/libsepol/tests/policies/test-module-to-cil/role-types-negset.conf
new file mode 100644
index 000000000000..832ac9487aff
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/role-types-negset.conf
@@ -0,0 +1,60 @@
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
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+attribute domain;
+
+type kernel_t, domain;
+type init_t, domain;
+type app_t, domain;
+type file_t;
+
+allow init_t self : process transition;
+
+role system_r;
+role system_r types { kernel_t init_t app_t };
+
+## Test 1 (a role with an excluded type, and a statement without one)
+role staff_r;
+role staff_r types { domain -kernel_t };
+role staff_r types file_t;
+
+## Test 2 (a role attribute with an excluded type)
+attribute_role user_roles;
+role user_roles types { domain file_t -init_t };
+role user_r, user_roles;
+
+## Test 3 (an excluded type in an optional block)
+role opt_r;
+optional {
+	require {
+		type app_t;
+	}
+	role opt_r types { domain -app_t };
+}
+
+## Test 4 (the same in an optional block that is disabled)
+role off_r;
+role off_r types init_t;
+optional {
+	require {
+		type missing_t;
+	}
+	role off_r types { domain -app_t };
+}
+
+gen_user(sys_user,, system_r staff_r user_r opt_r off_r, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:system_r:kernel_t, s0)
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 5cd5b5b4341f..2aa0ebc483f6 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -481,6 +481,96 @@ static void test_module_to_cil_typeset_negset_comp(void)
 	free(buf);
 }
 
+/* Does the kernel policy give the role the type? -1 if it has not both. */
+static int role_has_type(const policydb_t *p, const char *role,
+			 const char *type)
+{
+	const role_datum_t *r = hashtab_search(p->p_roles.table, role);
+	const type_datum_t *t = hashtab_search(p->p_types.table, type);
+
+	if (!r || !t)
+		return -1;
+	return ebitmap_get_bit(&r->types.types, t->s.value - 1);
+}
+
+/*
+ * The types of a role that are given with an excluded type are written to
+ * CIL as one generated attribute. No scope knows of that attribute, and the
+ * statement that gives it to the role must not be left out for that: the
+ * policy built from the CIL has to give each role the types that expanding
+ * the module gives it.
+ */
+static void test_module_to_cil_role_types_negset(void)
+{
+	static const struct {
+		const char *role;
+		const char *type;
+		int expected;
+	} cases[] = {
+		{ "system_r", "kernel_t", 1 },
+		{ "system_r", "init_t", 1 },
+		{ "system_r", "app_t", 1 },
+		{ "system_r", "file_t", 0 },
+		/* { domain -kernel_t } and file_t */
+		{ "staff_r", "kernel_t", 0 },
+		{ "staff_r", "init_t", 1 },
+		{ "staff_r", "app_t", 1 },
+		{ "staff_r", "file_t", 1 },
+		/* the attribute of user_r: { domain file_t -init_t } */
+		{ "user_r", "kernel_t", 1 },
+		{ "user_r", "init_t", 0 },
+		{ "user_r", "app_t", 1 },
+		{ "user_r", "file_t", 1 },
+		/* { domain -app_t } in an optional block */
+		{ "opt_r", "kernel_t", 1 },
+		{ "opt_r", "init_t", 1 },
+		{ "opt_r", "app_t", 0 },
+		{ "opt_r", "file_t", 0 },
+		/* init_t, and the same in a disabled optional block */
+		{ "off_r", "kernel_t", 0 },
+		{ "off_r", "init_t", 1 },
+		{ "off_r", "app_t", 0 },
+		{ "off_r", "file_t", 0 },
+	};
+	policydb_t basemod, expanded;
+	sepol_policydb_t *pdb = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	unsigned int i;
+
+	source_policy_to_cil("role-types-negset.conf", &buf, &len);
+	CU_ASSERT_FATAL(cil_to_policy(buf, len, 0, &pdb) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+	if (load_policy_quiet(&basemod, "role-types-negset.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link the base module");
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize the policy");
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand the base module");
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		int direct =
+			role_has_type(&expanded, cases[i].role, cases[i].type);
+		int via_cil =
+			role_has_type(&pdb->p, cases[i].role, cases[i].type);
+
+		if (direct != cases[i].expected || via_cil != cases[i].expected)
+			printf("role %s, type %s: expected %d, expanded %d, through CIL %d\n",
+			       cases[i].role, cases[i].type, cases[i].expected,
+			       direct, via_cil);
+		CU_ASSERT(direct == cases[i].expected);
+		CU_ASSERT(via_cil == cases[i].expected);
+	}
+
+	policydb_destroy(&expanded);
+	policydb_destroy(&basemod);
+	sepol_policydb_free(pdb);
+	free(buf);
+}
+
 /* What stands for the module in the name of a generated type attribute */
 static char *typeattr_prefix(const char *cil)
 {
@@ -607,6 +697,11 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "module_to_cil_role_types_negset",
+				test_module_to_cil_role_types_negset)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "module_to_cil_module_names",
 				test_module_to_cil_module_names)) {
 		CU_cleanup_registry();
-- 
2.56.1

