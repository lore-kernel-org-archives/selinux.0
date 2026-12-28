Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492156;
	b=pF/tXjvd51kxGNlwOoq2fF522kj6PuqIVmhHtuWaWQLtgi7M4TqwUocee8oyaWMRsnnG
	 3md92WwkjTnVSTDLJoOd3qn7tsZ8s6iKhFKbB30wCuyW5Bxpzub2wHDTnHQnn6Dlb28Zx
	 sHKqeXE0WbSuYtVCeBhPg9TIyqspDcfIYaec8x1/fOiUI8HJizkYcLHQPeM+O8livO8Zo
	 QUH6UyM4USUFJEqyjS/+wvRaIq5Ve2SdMAtymrTTsGY3zXlQF3avExJ7dFTVOR88v3j02
	 p9pJPVPXsBWB/bbOeEmjN4ilvLHOljvq0sYPjBpdm6FIxcBSN4ed5lvZgthHGEzkrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EhHskjmHGYJsKRwWisKcVK0t+sSbbfA/gYAgTJ5+Jcs=;
	b=RMihJ//EOY9G08O3AZV2jUdPdc2Qvq6UePonpVZXiDzaX7n24beMlg8irM94NV8IjYhg
	 3tviWY6e79a1lwn0pBMTFXYIBDLCfEMI+edoMkejh+34PUt9E/3NYPiFAnBJV2b7s20Tq
	 umxpu6BxiGECF6ejs1EPADCz0JROw2dQpSSPIU1FZRMyTa8ALN9m8bQZwvAR5ol+xEYD4
	 3YUhTfb1xZdv+KQgBE6w5WKvwAJ0z4uUOBt++SAVm6y4D4yE/m/xwT6RwxoxL9Gynn0A5
	 MCc27ucrysQvEd0SE8YjH4+Mvd9QmkmoQ38uFJ/FTJwwEq4l0wMwqNa7JUU9HyG2nJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gut0Fp3k;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DF3606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DF3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gut0Fp3k
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e8420bdbso584651685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492155; x=1799096955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EhHskjmHGYJsKRwWisKcVK0t+sSbbfA/gYAgTJ5+Jcs=;
        b=Gut0Fp3k+Q1xz6m+uqDHhUZFLujN+5aBl9ROON737lvbizyJOL4Lvh74mxDxZxu338
         JTeMKWqp3KF4iupnIaM6pZTf1Cg5+l+57KNET741U1Asx1mu0f1XoaDTkiDBfbXD7Squ
         YXtujRLhFRkUetN5aSAh34qenWMtESal/vjstTPaeLLCe2GfKXj/GrMye9GtcmD7uKyl
         hBabFLpobLeqOwtefWMYzyFE6xDQkiNDPxWyd/nU8bIMjFzyY3RPhyCyMF3q46+NQCei
         iMuqyyiK4k8ikfuAaIpRInuU4lKZel0e6/o8X7qSfCw0gqwJecO//DJmT2xEh51PdIGg
         n/hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492155; x=1799096955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EhHskjmHGYJsKRwWisKcVK0t+sSbbfA/gYAgTJ5+Jcs=;
        b=ywRfQdirOlCjepB4cyFp7UUsPhujZXHTMtauQk1u0jG94xjVeeiIOBFGcLu/Mzzt4n
         hzV/MEAmWaHJMOX9KqpRUxMg3Pr5l5J5fMjaMrqNlA3O/+EihMvWDEGPz+MB8mfWpCTO
         GxaSbN5PY9D9i5UIp2sr8TASVVnpZbrkUYWxAHneA1mSp8kDL0bZs8jbN0iDtYAab4Bu
         r20BIBjk3x5oRQkjqi/n+UpqjWMTZnhhmu5kP2OGX7ctzGPPDR6IXtHHeHyGyk215n+b
         g2EdNF8W+HYtY6aNGei+8uEV6cD7qt8KAbYabWCcF1njIgUYTfOAcrM4i0DM8oi97yzX
         adHg==
X-Gm-Message-State: AB4q+uGtcf5QmxwMMy4V17gNG4lHXatySLdLkmNH6qURzuSrvuV7pdOI
	4a/j7sO1qhhrnHFM2FTBTHW85oNY8AgIV8h21lCod3JB8YUUJJdBfCHQQdRhgAJ/
X-Gm-Gg: AZFdTZeOfsberZ1Abrjx2R1sv+WiBMY9068aMtMDU40rKSS6IbB45ZFIkxQyeaMBVD9
	Jt/7ihAgSecGJBZJKGP5BPW162xh0LJjx+ZO4JQ0eFVk2X08HFzHZsi+u3X3yK1WiBSEghsu5+b
	L3bkaMC99PeA0cWjaNpasrFRF2lMuvyZINU/Vbc/xLnFzTz1tpL0rki0DYUD9b+W8nk+CEz9n7x
	1P+aAW7IuQyuYhY5Yv0JUJZfbZyks6g/2Ug1pUlqMmvM4jajp8FccO4hcQe8MPcaS7SNjz8lDR8
	fVOj/Z9pnYtTd52WximvHUGvhYf1+xSHNu7fbl3qHmxemVfj8NHGkg8FcZGlOMCb3+c494eBORJ
	Vzq0Q+jkdpo1F4ZSoRdJ2T1eEmCcJ+y3qNLgOhWncoe9hTMmA8WNf270pSxC7Di4A3jkBcxyhE4
	fQ3u9xuo3J5ksZPVTv+dMZQJCti2DpWTyV5r/zj1GOzjoEc+HEoSAN9kN7zGFTVUmB+iP7ySZDP
	rFCL3Uiv419/AG+7BmqJQcxllZrW2hVqTLBSbiOBbFXWiWmOKnMjlP4sqJvvWE6xl1uqP68m0P7
	rJ5MvYogHWBka73iU/ugFq+T7QvNkmgtwJOx5xAFrXgkaWkqeBYl67avyhphLayk1KOsFhDZlgY
	WZc8iMwiSM4+7R8Iwt2Ql7p3kQXIVvDN2ecQrMfab3aPoATzgs9tAzPvO8C8iuz73xdS2ZH8f1f
	f986dFvHGHph1Vg2eWJXm35zFjFcJG0wF4WBVUl5sykZbdM6cjNkQgzk5iXrfTeng7WKXm
X-Received: by 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr3678895085a.4.1798492154909;
        Mon, 28 Dec 2026 13:09:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 210/423] libsepol: put a range of categories in parentheses in the CIL of a level
Date: Mon, 28 Dec 2026 16:02:41 -0500
Message-ID: <20261228210648.3758819-210-stephen.smalley.work@gmail.com>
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

The conversion of a module to CIL wrote a range of categories in the
level of a user or of a range transition without parentheses of its own:

    user staff_u roles staff_r level s0 range s0 - s0:c0.c1,c3;

became

    (userrange staff_u ((s0 ) (s0 (c3 range c0 c1))))

That is only valid CIL where the range is all there is in the list, as
in (s0 (range c0 c3)).  With a category or another range next to it,
secilc fails with "Operator (range) not in an expression" or "Invalid
syntax", whichever comes first in the list.  checkpolicy -C,
checkmodule -C and pp succeed and write this, so the error only shows
when the CIL is compiled, as when "semodule -i" installs a module package
with such a range transition.

Write (range c0 c1) for each range in semantic_level_to_cil(), as
level_string_to_cil() and the conversion of a kernel policy do.  A range
that is alone in its list is now written as (s0 ((range c0 c3))), which
means the same.

The new test compares the levels of users and of range transitions in
the policy built from the CIL with those of the expanded policy, for a
range before and after a category, two ranges, one range, and
categories without a range.

Reference: ANT-2026-3KL3HZ13
Fixes: 893851c0a146 ("policycoreutils: add a HLL compiler to convert policy packages (.pp) to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  |  2 +-
 .../test-module-to-cil/level-cat-range.conf   | 53 ++++++++++++++
 libsepol/tests/test-module-to-cil.c           | 70 +++++++++++++++++++
 3 files changed, 124 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/level-cat-range.conf

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 29de7186a6d0..592d8d9967a6 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -559,7 +559,7 @@ static int semantic_level_to_cil(struct policydb *pdb,
 		if (cat->low == cat->high) {
 			cil_printf("%s", pdb->p_cat_val_to_name[cat->low - 1]);
 		} else {
-			cil_printf("range %s %s",
+			cil_printf("(range %s %s)",
 				   pdb->p_cat_val_to_name[cat->low - 1],
 				   pdb->p_cat_val_to_name[cat->high - 1]);
 		}
diff --git a/libsepol/tests/policies/test-module-to-cil/level-cat-range.conf b/libsepol/tests/policies/test-module-to-cil/level-cat-range.conf
new file mode 100644
index 000000000000..2fa128891f36
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/level-cat-range.conf
@@ -0,0 +1,53 @@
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
+category c1;
+category c2;
+category c3;
+category c4;
+category c5;
+level s0:c0.c5;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+type kernel_t;
+type init_t;
+type exec_t;
+
+allow init_t self : process transition;
+
+ifdef(`enable_mls',`
+## Test 1 (a range of categories next to a category, in a range transition)
+range_transition init_t exec_t : process s0 - s0:c0.c2,c4;
+range_transition kernel_t exec_t : process s0:c1,c3.c5 - s0:c0.c5;
+')
+
+role system_r;
+role system_r types { kernel_t init_t };
+
+gen_user(sys_user,, system_r, s0, s0 - s0:c0.c5)
+
+ifdef(`enable_mls',`
+## Test 2 (the same in the level and in the range of a user)
+user first_u roles system_r level s0 range s0 - s0:c0.c2,c4;
+user last_u roles system_r level s0:c1,c3.c5 range s0:c1,c3.c5 - s0:c0.c5;
+
+## Test 3 (two ranges of categories)
+user twice_u roles system_r level s0 range s0 - s0:c0.c1,c3.c5;
+
+## Test 4 (one range, and categories without a range)
+user only_u roles system_r level s0:c1.c3 range s0:c1.c3 - s0:c1.c3;
+user single_u roles system_r level s0:c1 range s0:c1 - s0:c1,c3,c5;
+')
+
+sid kernel gen_context(sys_user:system_r:kernel_t, s0)
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index f6729be5267a..bd095378963b 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -737,6 +737,70 @@ static void test_module_to_cil_linked_optional_else(void)
 	free(cil);
 }
 
+/*
+ * A range of categories is one item of the category list of a level and
+ * needs parentheses of its own, also where it is the only item. Without
+ * them, the CIL of a level with a range next to anything else does not
+ * compile. The levels of users and of range transitions in the policy built
+ * from the CIL have to be those of the expanded policy.
+ */
+static void test_module_to_cil_level_cat_range(void)
+{
+	/* lines of the policy.conf of the kernel policy */
+	static const char *const rules[] = {
+		"range_transition init_t exec_t:process s0 - s0:c0.c2,c4;",
+		"range_transition kernel_t exec_t:process s0:c1,c3.c5 - s0:c0.c5;",
+		"user first_u roles system_r level s0 range s0 - s0:c0.c2,c4;",
+		"user last_u roles system_r level s0:c1,c3.c5 range s0:c1,c3.c5 - s0:c0.c5;",
+		"user twice_u roles system_r level s0 range s0 - s0:c0,c1,c3.c5;",
+		"user only_u roles system_r level s0:c1.c3 range s0:c1.c3 - s0:c1.c3;",
+		"user single_u roles system_r level s0:c1 range s0:c1 - s0:c1,c3,c5;",
+	};
+	policydb_t basemod, expanded;
+	sepol_policydb_t *pdb = NULL;
+	char *cil = NULL, *direct, *via_cil;
+	size_t len = 0;
+	unsigned int i;
+
+	/* There are no levels to write without MLS. */
+	if (!mls)
+		return;
+
+	source_policy_to_cil("level-cat-range.conf", &cil, &len);
+	CU_ASSERT_FATAL(cil_to_policy(cil, len, 0, &pdb) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+	if (load_policy_quiet(&basemod, "level-cat-range.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link the base module");
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize the policy");
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand the base module");
+
+	direct = kernel_policy_to_conf(&expanded);
+	via_cil = kernel_policy_to_conf(&pdb->p);
+
+	for (i = 0; i < sizeof(rules) / sizeof(rules[0]); i++) {
+		int in_direct = has_cil_line_with(direct, rules[i], "");
+		int in_via_cil = has_cil_line_with(via_cil, rules[i], "");
+
+		if (!in_direct || !in_via_cil)
+			printf("\"%s\": expanded %d, through CIL %d\n",
+			       rules[i], in_direct, in_via_cil);
+		CU_ASSERT(in_direct);
+		CU_ASSERT(in_via_cil);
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
 /* What stands for the module in the name of a generated type attribute */
 static char *typeattr_prefix(const char *cil)
 {
@@ -880,6 +944,12 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		return CU_get_error();
 	}
 
+	if (NULL == CU_add_test(suite, "module_to_cil_level_cat_range",
+				test_module_to_cil_level_cat_range)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
 	if (NULL == CU_add_test(suite, "module_to_cil_module_names",
 				test_module_to_cil_module_names)) {
 		CU_cleanup_registry();
-- 
2.56.1

