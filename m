Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437747;
	b=ST9386GSN0YSjmOgobtNk6e5lutVpt2ApeqdWzf4sgdkt6CKArIY+yg4hvDge9hrIk2G
	 BngBj5hefxmCCfbKzD8c6dhzeQ52FXxs8WssaL7+XhmqxTpKAf7VNtqzLydA1X9wbEtXi
	 +0XqtjUp8U6N0HVjDTQxFU1zbWJYDwcR/HY8YvuNqGi50N6NCjeHEncptkg4/rkxGqzH6
	 3u4RffBCf1BTi0MCGLwvgAlxAtdrf8HmnZra6IHMBIFPijqMe9CdzHxuDJIz8yVsx59Tp
	 RJBqogE5UFJ90MgA7bBMYswBsijpl5ybC0wyMh9xBgjDREyAxM/P9T9mU/BXqt8dL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
	b=BH3tpQv7seD6jNOxGmg+Fh6F6d9hkUv/fU+v1PO8ZkqaPkwht8StEwd4xyBgKz2Sm9oY
	 O2prPftPVnP+DTJboubDf38YW5Gc+QtOkZbQzNxbd2FTvFRgkhp09mRe6U88a0LBhxJlH
	 hawZtFCyCV/nZoOxEP+vaMfqnn+yfe/Xoaf9/+g+tIEe1MYYSVUSZUH/Xl95YQfzOSSJe
	 zacW/C5X3GfrjnyRmEimcnOTImR4DmqcCuPeCYXy2oIqSXyMsvyLqOhA4dz+xKmiElrhs
	 isembSZpoIeC/YENlsEehmZJbityBq+9pAqOWAoa+JDDNdGVtNVqzks/twSSVKZ17wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGOCkbEC;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F82606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86F82606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGOCkbEC
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-923e8083cc7so17391676d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437746; x=1798042546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=iGOCkbECWmy5Hkws8z+QP++NB6qSJ8bbLkepM7o6V4P1MjbS6iRCaOnz3DSaw6Qaz2
         GCYcVn+7m4l1D8rzun0qFSCoF6cfbVyNzCgRuJOpuwRMXe6RUJdoca3LH7ppTKTkKAO3
         6685HJtEvJ1TMKX4qzTSnam/9qWQDZtS80V0h8zzbvwtVsL3sWUXqT5oISh1TxY57V/c
         nDyLuZGYqr8VYBbTK2I4+STHvfqyRDOUHZ17PDKtLU0tADGcBEuNFOMgEAEJhNCh+w90
         t7T1fPb2Od2azFxIAxVQEi/FgVgm8pFJVDjyV++hOhqYf/q7CZygMz8A2R/by0IuABUt
         4S/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437746; x=1798042546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=vLrHSTaw2wTr1ZO7X7U0Mi3rl2TxOs0u+YBqVoAQxO5K3GFGL0Xc38WYAGrcudfnqW
         TfKdgc6Rq+Eo9pVOqbsxTaPL6iQb51jR803TfUwsMm/PQTQRBsQQvn79nTaERuCu4dDj
         uCfhoyFe9SRipmYm5tNFc5PKedQqmu3FUmlYhRFQEMpW1Z26f/NgP5oZ0S/PiGj34wCO
         IJlDYyi5Ns8keiw1fLks3gIli3Yu4puz9djEmp1zXW7vZzU1vnGT67XnOs9siAKKN70k
         6nG+rYLaS91IRlj/JiWjvW/sNf4AmaBD7QQ37ZDf0GfdzfcMgsE3JxfIxRnhVBlVNoz4
         JTlw==
X-Gm-Message-State: AB4q+uGxnOPvaV2K9jazqDF7dufaOepMQjUSNJR2teRdU+NTeI/WDBb4
	fnh8WfAQYztxhDwv8ygieiaTwxqA7+VWT5K/Rbhh9cgRYW2oRkVS8mWJltFSDHx6
X-Gm-Gg: AZFdTZekBkHIntY9pvqeO2nA6bI6KfBeP+fZM+eDfLMsXTkBq7CIa31edypfCEs6w4l
	ZL9bGqsCetkQkwfgfjQnnikqx2GY5BCbPOy7ZdvhpGZzfQ/Sla9YUAXRtDcVCmLqXeuWUk0ebUQ
	5dblUBJR2SnD4f+S4t9IEiZ3sQvLI5gFqF5MIiKh3jV7YySKHBSg7DbqI8KMtXhyGs0E+KMEi1J
	4wAVD8cvz2nmNGc/STeXMCFbsqiH4aK9TbOvXihm2oXUuYMzFHwSKKCSLXwK5Tkg80IFwltIxxr
	qRHMfzE7Ir8QqWUTjE/GtKasTg1Kx4MdzeEfR/f2+9d86gPFSTKekFx2OR1t7ih2CcEZ/WvkZWY
	NbCq02drRN6PiLviBSp7xTi2cWNN9bsPONQOr8hM+i+oUOhEgyTh3N8B8Y43eJrFv2lcYdW8JrW
	Liqve4t9GblcHBP3aNf/CS2AXnFGvYtqMb/xIRtYwF5QpY5q4weOaC4ZTPo+gtnjcpIHwzL1Jtf
	gZLmXYLbMiQHMa8bm7OgOcyXE30P1NyTCfJIaKY/8YHcKFBnJLA10wJsYUj4MtKOO0n//Gm/9VK
	yrn7DYln+ETgkolTGeuTTAjT2pvtnJYakYGkLaQ365wSM3s0pp8Pr9bIXMue/h2NMU6KC2uv+il
	Di0mT4CBNmGKElFlJ22GEigSpgubyQg0Ig0UFkFiqp5jBqLQBaRzyNrW+nfd+mB69YdfsfOFLHN
	6FcSZ4FsWVjrNF++y4p3NG6mfnRmSf6TpA9sIF3ZMUmTnMpN62OVurxOhHDCxc4LecGsvN
X-Received: by 2002:a05:6214:dc8:b0:923:b669:bbae with SMTP id 6a1803df08f44-9243587fb92mr59490726d6.23.1797437746179;
        Wed, 16 Dec 2026 08:15:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:45 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 30/34] libsepol/cil: reject an allowx rule with no extended permissions
Date: Wed, 16 Dec 2026 11:15:05 -0500
Message-ID: <20261216161510.920406-30-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

