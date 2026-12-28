Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492165;
	b=iD+F9Wr/l7sjZtxLl6lo384pyahmNOSrUUBwbQmvTFnt+NtRlM1w4RO7xrDu10OiZEus
	 bP223YA7KerZr6/gWIfYeYPL736beHIgt0LABuEQZrSooDw6xfcYkIqB9ArFIkc0qZaD8
	 NxPwLp+DpWUn9Ko2xHuBh+7bmISOEaDI7Quo/CTWoymNSxvrRfp9zeNSNLjMJpshSApeG
	 zerqTKc5oFU/yhRk/L9/VKHESIwALDDXqbM7bARFcB+FtV1UIWEGW9HC+nTMFwAu83tlW
	 TorhSOPAdqUsg51eJbJ2mAPrj2nCxAU8jSZgroWPVUnOm8lmjMuy0iCIb78xaz8LDfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WjiuESYUKDPaB8INMB0V/HlnzXctBvBwUhUHTSUaYbU=;
	b=KvNCuTp3OP2SNFqZFxhmUsrCBlZTEDyGunyorFMirsitYnQqkeD/rlRfXqq3lDH+EtZ8
	 F1HXA82bj9t5iLAldXdTxFJs+09owwrnNSkx2ad8O3IvBjNm4jR3g0awonlsvihMSVQ4Q
	 7Wplrn/gbaBkUXgdBRMjZK0SeoHUamA2qy2G4PHAukwI5CeJV9+w33OCuuz8OCRuizqex
	 M7UhZO1Rbckz/tOeQEFFUeEgx1mTSi4DiL3nrIW32/uM58WKeZDWzzXOPL/xuBKrd3vxX
	 ubtg1WtQsiR6pN8dkjUXUSlu211/g+VTate7L6WKr9p/8gqe/0rjBj0akBqGzfQvbZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ish0AvC1;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10348606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10348606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ish0AvC1
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-95302c86c24so715303885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492164; x=1799096964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WjiuESYUKDPaB8INMB0V/HlnzXctBvBwUhUHTSUaYbU=;
        b=ish0AvC1BHEV++mYoRIwkwx4uAycV/w6ym3c2pHjUY3VzWiBWUJ1ygp6iGDN0jE+8R
         wA9X8zph+o05T99QnuhK/YUl/JeSsyyWmvaYrQvL8oj05guwrf0ECvsBRVbCbXOh676/
         iMyRWUhmKSVodvogwyk3LFdoDR6G9OFfxFUuIwESIRN+yOVtC6yPxecgLX4uTwOBeIr4
         HL+W/KO+R+5AwyGzS7/FSEgdUnuSJOWEhehVmvz01Br28w+QihCGkYIH95BJv5bbi21m
         saK5AP5FCeqeQlqtTmzcRK1rTtIBKElrxcYmFVMgnWGPcg/72cs1rpLPtT9EjCNffLZb
         hFPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492164; x=1799096964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WjiuESYUKDPaB8INMB0V/HlnzXctBvBwUhUHTSUaYbU=;
        b=upys6rfmzPjHSJZAPQBvTj30N7+cWskcmfIX3Ddk5LTP8kMHPVDsrQYDI72Se8opb8
         x+mAqe4oQz2wMC1ZG3o7MhW1FmIDH2S4UISvYdM8j7AjuPQ3CADNSNDP/3r/x760zMdF
         7xZV4uIjxJI1fLkuZPPkLNd1fm2gwvh4hwC9G9a2e5P4JYl1QgD9TdfCafWFBxP6OmyH
         nS2a14sblofdD7IeDlOTQSvk+Zvu/AdNcMbmH/Rhkbpf+uq3uS6k03h1IV2uK2cn8sWE
         4R6ydy6M7HK5tD+dhqeJrpajJPJVu3gdqIyuhwQaUojDA8X9jhCw1ko+xGVCVeHDZTrX
         2CMw==
X-Gm-Message-State: AB4q+uHZB/6bUzMqwB8rLp2OMTdhHYFjmKVBLcLAbDm9FK+mNLaoJdOL
	JcITr6rzuQRq67aAMNqmzz5un4LXu3D42IzowbBTaT2bDxUwwoH/knDoEDF4m2bg
X-Gm-Gg: AZFdTZcClThwFDO1ITZ3DVpaAQQuWh1Wk8syQLfemALmwx7XIKxltt/Sb8p5A1UhpGQ
	2t31x61ieTuqscoTMNtTVZdGh9n01m/9jldLXn5trkDgMHYQ3+6VgjFSyoAcbpvhOh7lYfbH8lU
	4Qd+zKmpUo5/EmPa6mEQziITFSF1di6fAXJGuHUYM7p1CJPPbBY9zvJTaHVzrRR/26gOXxBhKqp
	9wWCWTjCDpuARPEB7d9VDWijDnpq4wW5zNAcLycHiMy/jyxoXGWtWNyxGmxuN9TgKsETDtV/cAF
	GG/V8+nARWwBYZomeLHkw7e/4zJZLwpxTT8rabtq2SXguQ1KKYAJQchdhYi7qA2kohjcDijiw8s
	4USxoRsIrBYDibvqu2aTDspmimpeLXhg/JvzAQvJ7JdaaWg8yRCclCWsMyAVAt7Ui1spvjIKfzU
	9c92nXMFd/eUNL5evb+24ChrvqgTmjkrbrOwn6MjW7svECxiJrbB5YkqHeULLMmUy/GMcbAbWQk
	Swugu8chtm0MKZA4wc8b/dVISV7LRqjdmtPb+FtclzCF7sYLJ4SgbnDncKcfrVFIJTVWEAcVN9v
	uS0DPGBkkrM5mHI+nJoSL6xEPmI7HlUJ1v6U6ihu0Ig5kczCzctMIj868rzOVt8ktTbm1dEaZts
	RfQOCFKWi6ygtei8HRCMxVaeQVOigKDBCfvzu21xUJoVbTumvhFqS+EOeD0lZ/Renn4mlPlV2MD
	c9kwRAG/VSVwYN2SryBDhsEcCC59MvGHIt5n1wHTM7KPwHZ7OJ3/1qCWCnIoXuTjXGPFcr
X-Received: by 2002:a05:620a:2a0c:b0:94a:5471:55a2 with SMTP id af79cd13be357-9562d560da2mr3979224585a.79.1798492164111;
        Mon, 28 Dec 2026 13:09:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 226/423] libsepol: write the aliases of sensitivities and categories of a module to CIL
Date: Mon, 28 Dec 2026 16:02:57 -0500
Message-ID: <20261228210648.3758819-226-stephen.smalley.work@gmail.com>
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

The CIL of a base module of an MLS policy has no sensitivityalias and
no categoryalias statement.  A module that uses such an alias does not
resolve against it: an optional block with the alias is disabled when
the module is installed, with no message for a category and with
"Failed to find sensitivity" and an exit status of 0 for a
sensitivity, and outside an optional block the build fails.

The symbols that a declaration declares are found by the bits of its
map of declared values, and the name for a value is the one of the
sensitivity or category itself.  An alias has the value of what it is
an alias of and is never met.  The types have a pass of their own for
their aliases.

Go through the symbol tables of the sensitivities and categories as
well and write the aliases that the declaration declares.  The
categories of a sensitivity are written once, for the sensitivity and
not again for its aliases.

Reference: ANT-2026-HA4IMANI
Fixes: 893851c0a146 ("policycoreutils: add a HLL compiler to convert policy packages (.pp) to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  | 62 ++++++++++++++++++-
 .../test-module-to-cil/mls-alias.conf         | 24 +++++++
 libsepol/tests/test-module-to-cil.c           | 44 +++++++++++++
 3 files changed, 129 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/mls-alias.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 592d8d9967a6..18c590011471 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -2886,7 +2886,7 @@ static int sens_to_cil(int indent, struct policydb *pdb,
 			    pdb->name, decl->decl_id, key, key);
 	}
 
-	if (!ebitmap_is_empty(&level->level->cat)) {
+	if (!level->isalias && !ebitmap_is_empty(&level->level->cat)) {
 		cil_indent(indent);
 		cil_printf("(sensitivitycategory %s (", key);
 		ebitmap_to_cil(pdb, &level->level->cat, SYM_CATS);
@@ -4040,6 +4040,51 @@ exit:
 	return rc;
 }
 
+/*
+ * An alias of a sensitivity or of a category has the value of the one that
+ * it is an alias of, and so no bit of its own in the map of the declared
+ * symbols: it is only found in the symbol table.
+ */
+static int mls_alias_to_cil_map(char *key, void *data, void *arg)
+{
+	struct map_args *args = arg;
+	struct avrule_decl *decl = stack_peek(args->decl_stack);
+	struct scope_datum *scope;
+	uint32_t i;
+	int isalias;
+
+	if (args->sym_index == SYM_LEVELS) {
+		isalias = ((struct level_datum *)data)->isalias;
+	} else {
+		isalias = ((struct cat_datum *)data)->isalias;
+	}
+	if (!isalias) {
+		return 0;
+	}
+
+	scope = hashtab_search(args->pdb->scope[args->sym_index].table, key);
+	if (scope == NULL) {
+		return -1;
+	}
+	if (scope->scope != SCOPE_DECL) {
+		return 0;
+	}
+
+	for (i = 0; i < scope->decl_ids_len; i++) {
+		if (scope->decl_ids[i] == decl->decl_id) {
+			break;
+		}
+	}
+	if (i >= scope->decl_ids_len) {
+		// declared by another decl
+		return 0;
+	}
+
+	return func_to_cil[args->sym_index](args->indent, args->pdb,
+					    args->block, args->decl_stack, key,
+					    data, SCOPE_DECL);
+}
+
 static int declared_scopes_to_cil(int indent, struct policydb *pdb,
 				  struct avrule_block *block,
 				  struct stack *decl_stack)
@@ -4053,6 +4098,12 @@ static int declared_scopes_to_cil(int indent, struct policydb *pdb,
 	int sym;
 	void *datum;
 	struct avrule_decl *decl = stack_peek(decl_stack);
+	struct map_args args;
+
+	args.pdb = pdb;
+	args.block = block;
+	args.decl_stack = decl_stack;
+	args.indent = indent;
 
 	for (sym = 0; sym < SYM_NUM; sym++) {
 		if (func_to_cil[sym] == NULL) {
@@ -4088,6 +4139,15 @@ static int declared_scopes_to_cil(int indent, struct policydb *pdb,
 			}
 		}
 
+		if (sym == SYM_LEVELS || sym == SYM_CATS) {
+			args.sym_index = sym;
+			rc = hashtab_map(pdb->symtab[sym].table,
+					 mls_alias_to_cil_map, &args);
+			if (rc != 0) {
+				goto exit;
+			}
+		}
+
 		if (sym == SYM_CATS) {
 			rc = cat_order_to_cil(indent, pdb, map);
 			if (rc != 0) {
diff --git a/libsepol/tests/policies/test-module-to-cil/mls-alias.conf b/libsepol/tests/policies/test-module-to-cil/mls-alias.conf
new file mode 100644
index 000000000000..11631b5e1832
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/mls-alias.conf
@@ -0,0 +1,24 @@
+class process
+
+sid kernel
+
+class process { transition }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+sensitivity s1 alias sens_alias;
+dominance { s0 s1 }
+category c0;
+category c1 alias cat_alias;
+level s0:c0.c1;
+level s1:c0.c1;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s1:c0.c1)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index bd095378963b..2b72522e6292 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -884,6 +884,44 @@ static void test_module_to_cil_module_names(void)
 	free(base_cil);
 }
 
+/*
+ * An alias of a sensitivity or of a category has the value of the one that
+ * it is an alias of and is not in the tables of names by value. It has to
+ * be declared in the CIL all the same, or a module that requires the alias
+ * does not resolve against the base.
+ */
+static void test_module_to_cil_mls_aliases(void)
+{
+	size_t len = 0;
+	char *buf = policy_to_cil(POLICY_BASE, "mls-alias.conf", &len);
+
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(sensitivity s1)\n"));
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(buf, "(sensitivityalias sens_alias)\n"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(
+			buf, "(sensitivityaliasactual sens_alias s1)\n"));
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, "(category c1)\n"));
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(buf, "(categoryalias cat_alias)\n"));
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(buf, "(categoryaliasactual cat_alias c1)\n"));
+		/* the categories of a level are those of the sensitivity */
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(buf, "(sensitivitycategory s1 ("));
+		CU_ASSERT_PTR_NULL(
+			strstr(buf, "(sensitivitycategory sens_alias ("));
+		/* and the CIL is a policy in which the aliases can be used */
+		CU_ASSERT(compile_cil_buf(
+				  buf, len,
+				  "(rangetransition sys_isid sys_isid process"
+				  " ((s0) (sens_alias (cat_alias))))\n",
+				  0) == SEPOL_OK);
+	}
+
+	free(buf);
+}
+
 int module_to_cil_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "module_to_cil_linked_role_types",
@@ -956,5 +994,11 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "module_to_cil_mls_aliases",
+				test_module_to_cil_mls_aliases)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	return 0;
 }
-- 
2.56.1

