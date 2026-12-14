Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275875;
	b=t8PsLaMRrlHYpyc2c/VEBBjtkFm8DYJmHqTBpAC1A3CYNARjjXhwT+ppcbCPcIl4efMO
	 kwMtdRMdFCC10kwPHwfzm/9rJ3VKxMJJhivhs0r8yvi6USKhLynvBlI5f3+mCRUI4K8n+
	 e6Q3k8FNa4g72eJVgHveMwhWIpfW1kn40ENQz0PIG1F54ABK+kG21YqIJQawcqq2CcRmR
	 XsEte637dPVM79vcsQXtXg5waQIOPO2WlKG+YNoXfgnZEBWWhX4KaA05+ABU7oZHAodWM
	 hNQ2o9TGCr2ukiEyp5NEkQ4I4XUilrsrCoQjCEHmsojQVmm4YjT9IFqIeYc4i7iU/6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
	b=35KFebqDZ/hjMU+bjYWkeXazjm8diY6FkCDTANbaoy1Xos2uJ1CCw/QJVJltF2UyRU36
	 IKHGtaCyIxJ2PBjpxjIiNC98dAtQit052Ucge5iykz+y73pBLxOyKNbAt+b9pDqBLKMLq
	 ZT+xPGXd2qNr8/wnEnGj4U2ZwgbpAW/BNfoDCY17DJKDSdK750/3NsDOA/uWlTmIec2CS
	 yjqB6NqcU/JcSuKf9nUPXIxCrRVkqsoOZuK+pujWLuYynjcCqmNLG5XGYCLNu2Ya1l/3y
	 pEEz4YXYTkhyyIlScKLEHg5tpwG8CIZF5SekDV26RzK2tyHtqmYCJjq8NbYPhgNcqJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ8tPQZK;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D18C1606A322
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D18C1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lQ8tPQZK
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5364042eecfso49012841cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275874; x=1797880674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=lQ8tPQZK0VnjF0SeN94Wr+JUqSeKauiHJnxu0XSkogO/6+prRcUv3PHS/u4FrUL1ZH
         RzQW54R75UZ0nqS+2rmYDcyuXqqcvTuBKz2PAVZWprFFTy4XhwwUBG4SqPSfl409Bzd+
         kBOhGWbps76pEEnViuEiMYRYIR2mzZOA8RSYGsZs/4c/y3RV/2l+5PEOsIaDLghkWpDn
         WlZxeG6heFM5lwQGat8u70zTOLYHPqSsUJsoaVpOws1S1LDYH8giNxHPxsR6CSSgLzMa
         yPs2vPC92ZifTN8gZmNw2SYdBV0F1fzW8rVR9Np2lVi0wKLz5xCj9iHIldLRBg5+YajR
         0DhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275874; x=1797880674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=fszuonptCVyuUXB+SADw6h1am9/+4NM2ZO0u/E0xuI0gaFrOLZ5A4GAQDlnAReuK3Y
         mG8n5E/dNryaU0/vIoZk3SgEsB6/8vEVw+8r7UJCBV/o/YZYQd05rZoNtTF+gNPiJk8X
         uCFaiRK0QVlqD33hrUjYHhnhBm9G5ssrNklUdBEbzKi23RZGzhYNehaUS8oPN4BBjHhy
         o8MGVy/ap5oBQ1o45hjkaMnOwJjoQ7FhTOHAmfoU9z0oim2yF7shs/tIuGfolxU8YEOi
         oT0qKt/ZWE1o/NrZnoN3Swm8w4Hd3L2l62k1wGoR+1Bd8VZaShGkrQUESym4cbnUMnT0
         FSlg==
X-Gm-Message-State: APuU4Z/a8s3wPP8EURiEKisv7H4/0jj7dkzxmj5PH99WT9zEOjU6aUmA
	riCmGlxnq9m9Wimfi8sjjxa23sgPklkdWbc91F+JznhU0BU8BiOkZW67PlMy1ikf
X-Gm-Gg: AZFdTZekWamE2H0+IkLHuC4/PFJ/AyYoIa8l+xH9WaANlABVRxhND46Y97g/gZZFfnZ
	nkfO0WyAkUNuXck4ejWGTtIvn/Z6QbTFHauQxOiR4HzluTirwDGMm+FvEPB/xrz8s+iSirLlNPk
	nVCc35r6LUHW33FyX4EJ3oLL7sUkFgybxIs3VeAfU5q3ylFbJqzCdxsVhlIZT2F0f+3yFX2axo9
	7LrO2IPopdODBkkBoawj/misxM2NkPSkkelqv27NXz+tcKS1NW2xlAyZpnvD5sMVVrk6ya12Hqp
	kA+9Vh7/F7kLWglPW3hOTSImKyrGxYFhQZiQm89nAfqpi90RgK4SA56yPP/qMsiG39vE0SxQhTK
	qny2MA7Woh3p3M8AaX4+QPwmnjUqip5PclzPrdcl2ioYzmVEVv09tEKIvO21ENF8e/kGrp+C3QX
	kR3Vn6vkvMa8MivZocJHGei6X4L46bpfDHCU7FXg2OrqJR9xDjHSKVyx16AoxYIP/s3HAj/d9xU
	KTZSqzoLwMRgU8K8S1Aka7Rf1ECG5hP4B6Gx4+rEEogFFuYUuc8NY4VCW+PfiJAayStp15L7zZk
	Or4P/PRSxEAaDKWmuy3pJipzrZIvYpTpuYWFEYAAcT8PHLQ9f7CARRKrAb9WJSvDldt5Gg54n9H
	CF8eamXOwqRHXlVaxuXQaGDpVkHuEg31KSGYptl1avnw8ExV363WM8D512CCuYAXrviR0Y0E68j
	do6OJqrPRe5v1nEUfXcPnYYFDuLwTTFdEgQG5x8nFMi/ngFvRKY4ocmTRI7txT9lDOMgKZRQ==
X-Received: by 2002:a05:622a:5817:b0:536:9464:6a0a with SMTP id d75a77b69052e-5602fe01c74mr386961cf.52.1797275873613;
        Mon, 14 Dec 2026 11:17:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 28/33] libsepol/cil: reject an allowx rule with no extended permissions
Date: Mon, 14 Dec 2026 14:16:56 -0500
Message-ID: <20261214191702.217800-28-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

Extended permissions are only filtered for a source, target and class
that have an allowx rule; without one, the base permission alone
decides. __cil_verify_avrulex() accepts an allowx rule whose set of
extended permissions evaluates to nothing, e.g.

    (allowx app_t dev_t (ioctl chr_file (not (range 0x0 0xffff))))

and such a rule is then left out of the policy like any other empty
rule. The result is a policy without the rule, in which every ioctl is
allowed, which is the opposite of what an empty allowlist means.

Reject an allowx rule whose evaluated set is empty. This covers ioctl
and nlmsg rules, conditional rules and rules in macros. Empty
auditallowx, dontauditx and neverallowx rules stay valid, and an empty
allowx rule is rejected even when another rule allows some extended
permissions for the same types and class.

Add test_cil_empty_allowx to "make -C libsepol test".

Reference: ANT-2026-Q1ORRWHW
Fixes: ef93dfe0393c ("libsepol/cil: add ioctl whitelist support")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/cil/src/cil_verify.c                 |  16 ++-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../tests/regression/test_cil_empty_allowx.c  | 115 ++++++++++++++++++
 5 files changed, 141 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/regression/test_cil_empty_allowx.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index e35fad8a7de7..b962c73ba4d3 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -7,3 +7,4 @@ utils/sepol_validate_transition
 libsepol.map
 tests/regression/test_conditional_count
 tests/regression/test_cil_context_cats
+tests/regression/test_cil_empty_allowx
diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index 0578428ac209..c14d6e2ae21a 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1755,7 +1755,21 @@ exit:
 static int __cil_verify_avrulex(struct cil_tree_node *node)
 {
 	struct cil_avrule *avrulex = node->data;
-	return __cil_verify_permissionx(avrulex->perms.x.permx, node);
+	struct cil_permissionx *permx = avrulex->perms.x.permx;
+
+	/*
+	 * Extended permissions are only filtered where an allowx rule exists.
+	 * An empty rule cannot be left out of the policy like other empty
+	 * rules, because that would allow all of them instead of none.
+	 */
+	if (avrulex->rule_kind == CIL_AVRULE_ALLOWED &&
+	    ebitmap_is_empty(permx->perms)) {
+		cil_tree_log(node, CIL_ERR,
+			     "No extended permissions in allowx rule");
+		return SEPOL_ERR;
+	}
+
+	return __cil_verify_permissionx(permx, node);
 }
 
 static int __cil_verify_class(struct cil_tree_node *node)
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index 5f3276c2cf14..c2db32eaeda0 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -2,3 +2,4 @@ libsepol-tests
 /regression/test_conditional_count
 /regression/test_conditional_order
 /regression/test_cil_context_cats
+/regression/test_cil_empty_allowx
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index a876bc45b63a..f74838b994e4 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -60,6 +60,7 @@ clean:
 	rm -f $(objs) $(EXE) regression/test_conditional_count
 	rm -f regression/test_conditional_order
 	rm -f regression/test_cil_context_cats
+	rm -f regression/test_cil_empty_allowx
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -69,7 +70,7 @@ clean:
 #   you should either link runtime to your application or manually preload it with LD_PRELOAD
 #
 # when the source code is built with ASan
-test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats
+test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
@@ -92,4 +93,10 @@ regression/test_cil_context_cats: regression/test_cil_context_cats.c $(LIBSEPOL)
 test-cil-context-cats: regression/test_cil_context_cats
 	./regression/test_cil_context_cats
 
-.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats
+regression/test_cil_empty_allowx: regression/test_cil_empty_allowx.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-cil-empty-allowx: regression/test_cil_empty_allowx
+	./regression/test_cil_empty_allowx
+
+.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx
diff --git a/libsepol/tests/regression/test_cil_empty_allowx.c b/libsepol/tests/regression/test_cil_empty_allowx.c
new file mode 100644
index 000000000000..97c109451cb1
--- /dev/null
+++ b/libsepol/tests/regression/test_cil_empty_allowx.c
@@ -0,0 +1,115 @@
+#include <assert.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/policydb.h>
+
+#define REJECTED (-1)
+
+static int empty_allowx_reported;
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (strstr(msg, "No extended permissions in allowx rule"))
+		empty_allowx_reported = 1;
+}
+
+static int count_allowx(const avtab_t *avtab)
+{
+	avtab_ptr_t node;
+	uint32_t i;
+	int count = 0;
+
+	for (i = 0; i < avtab->nslot; i++) {
+		for (node = avtab->htable[i]; node; node = node->next) {
+			if (node->key.specified & AVTAB_XPERMS_ALLOWED)
+				count++;
+		}
+	}
+	return count;
+}
+
+/*
+ * Compile a policy that allows app_t every ioctl on dev_t and every nlmsg on
+ * itself, plus the given rules. Check the number of allowx rules in the
+ * binary policy, or that an allowx rule was rejected for being empty.
+ *
+ * The permissionx "one" is 0x6400-0x6420 without 0x6400-0x641f, which leaves
+ * 0x6420. "none" is narrowed by one more ioctl, which leaves nothing.
+ */
+static void check(const char *rules, int expected)
+{
+	const char *base =
+		"(handleunknown deny) (mls false) "
+		"(sid kernel) (sidorder (kernel)) "
+		"(sensitivity s0) (sensitivityorder (s0)) "
+		"(user system_u) (role test_r) (type app_t) (type dev_t) "
+		"(userrole system_u test_r) "
+		"(roletype test_r app_t) (roletype test_r dev_t) "
+		"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+		"(sidcontext kernel (system_u test_r app_t ((s0) (s0)))) "
+		"(class chr_file (read ioctl)) (class netlink_socket (nlmsg)) "
+		"(classorder (chr_file netlink_socket)) "
+		"(allow app_t dev_t (chr_file (read ioctl))) "
+		"(allow app_t self (netlink_socket (nlmsg))) "
+		"(boolean b true) "
+		"(permissionx one (ioctl chr_file "
+		"(and (range 0x6400 0x6420) (not (range 0x6400 0x641f))))) "
+		"(permissionx none (ioctl chr_file "
+		"(and (range 0x6400 0x6420) (not (range 0x6400 0x6420))))) "
+		"(permissionx nl_none (nlmsg netlink_socket (not (all)))) ";
+	char text[2048];
+	cil_db_t *db;
+	sepol_policydb_t *policy;
+	int n, count = REJECTED;
+
+	n = snprintf(text, sizeof(text), "%s%s", base, rules);
+	assert(n > 0 && (size_t)n < sizeof(text));
+	empty_allowx_reported = 0;
+	cil_db_init(&db);
+	assert(cil_add_file(db, "empty-allowx.cil", text, (size_t)n) == 0);
+	if (cil_compile(db) == 0) {
+		assert(!empty_allowx_reported);
+		assert(cil_build_policydb(db, &policy) == 0);
+		count = count_allowx(&policy->p.te_avtab) +
+			count_allowx(&policy->p.te_cond_avtab);
+		sepol_policydb_free(policy);
+	} else {
+		assert(empty_allowx_reported);
+	}
+	cil_db_destroy(&db);
+	if (count != expected)
+		fprintf(stderr, "%s: expected %d, got %d\n", rules, expected,
+			count);
+	assert(count == expected);
+}
+
+int main(void)
+{
+	cil_set_log_handler(log_handler);
+
+	/* Without an allowx rule in the policy, every ioctl is allowed. */
+	check("", 0);
+	check("(allowx app_t dev_t one)", 1);
+	check("(allowx app_t dev_t (ioctl chr_file (0x6420)))", 1);
+	check("(booleanif b (true (allowx app_t dev_t one)))", 1);
+
+	/* An empty allowx rule must not be left out like the one above. */
+	check("(allowx app_t dev_t none)", REJECTED);
+	check("(allowx app_t dev_t (ioctl chr_file (not (all))))", REJECTED);
+	check("(allowx app_t dev_t (ioctl chr_file (and (1) (2))))", REJECTED);
+	check("(allowx app_t self nl_none)", REJECTED);
+	check("(booleanif b (true (allowx app_t dev_t none)))", REJECTED);
+	check("(macro m () (allowx app_t dev_t none)) (call m)", REJECTED);
+
+	/* Leaving these out of the policy does not allow anything. */
+	check("(auditallowx app_t dev_t none)", 0);
+	check("(dontauditx app_t dev_t none)", 0);
+	check("(neverallowx app_t dev_t none)", 0);
+	check("(macro m () (allowx app_t dev_t none))", 0);
+
+	puts("cil empty allowx: 6 rejections and 8 controls passed");
+	return 0;
+}
-- 
2.56.1

