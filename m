Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276847;
	b=usAqMkVtelNWA1XNmMTN/VTH2x9yhiYehyPY8QxWy7OhX8KQpBSq4QKFAtX/ZbYW3yIS
	 ZFablTQX+T1vT9lTqQkFIqlOe6Q9DpgRq4qpN6V8n12SDw7fCZ45j8wP7qUYgQJyKbSuW
	 BJfW6fYs7ecMGGM7/xbL3MPOOHdsk2P5yoI5c8QB6q8Jk086BTLesig0ug0LLXuG+wMdy
	 ASaz2fbKgmqpak3OfMCzm0rmZ43EKOlmOnVjMIWgoFuHuyh6NoZTlAsZWya7K3xe8eru6
	 vcHEw+tiCDQ+GELU2ht4Gsfg9tep6IvUIzaln5LRheaBRVJVXHtopdpTmzEQao/SqGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
	b=awJr8QaEdQzHKgAYGwv9fZnKf1pThaSMsn501UXn54LHil8o57pFnpohUaEHKdiU+0ar
	 mEnQw6ZKxzT53zIdJja//7kURagI0Esfl4w4jRq/h6zkT+JO7u9rRGp0T1s1VMepn8IxY
	 uHbHdonguP3AWOdrX3bppyiwnx1IBq2ecbKUja4Wx/gegHFEwq/EuH4m5MaXsnelUFA6X
	 GfZusnECX9rpNvUjp24jk/rZJWvnLC50RyKNVMNedR4/DaYfIPiHWNlcGPSksueflLRm+
	 hfCIYW6BbsrxrXl9nG20leng/ZHWBBISl8kbiaKQHg9EL2t4FRV16TNMJj7p8LjrjLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb9v87vf;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146A1606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 146A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xb9v87vf
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ece5e9717so5094521cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276846; x=1797881646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=xb9v87vfRwImO/u3T9QI/wrPYWETro48UxCUVVaF2g0zZh1+YT7xN+D5HoTloUJsVR
         p1dcymUUCA6J8I4o+iOFIEUYG2eGGc1Ftqk+V+0GDG2PLGKm8EkBUcte+ax7QGIOiNKL
         Ao0LsR1/Vs8xoUeD7xFdk8WU5ClsaiSN3BvyLNkqdtcQ9UoOtz/E9z4weAztFYOUTkyK
         kO9pUH7ndI1uTvHfwfZVL6zNC5xIWjQryxa/dptoNmTwTOKHlNm7STbc9FTbh14+6iV9
         kI03T7r5es89GmZ4zsxH3ZY2MeTg2dHSPgeCX0oOPzlhX8lwnnVUXzzqaONM3A99L02m
         G28Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276846; x=1797881646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=0pI3ucH/xx/aEQB6xoP7tqhV4G3z2sgrxDBxzf93W/bzufq1PkrHtkEtq/11fR7Et5
         RGk3AeoCWJNFsgSsubooLCNlp+oYUAqmiYoYOhUDgNL/iX8Z8OJDfcxVJG7EhEn2XJiH
         UtqO8Gz6FsA3Z6tQzOCPIoc/gR1ubVMndA9JaL++S3ja5vzjeV7VKGU/eL93hohMo3HP
         HA+hG11SUPt+pzbj4fxPadhAhikmnxIyzQ1ZIil+fbE1LulTnun6uGwICh0hWuppnkRp
         i7vldQCvYiezhPZHnB4bmViGMX92FqQNAP0Pvqbov8ZyRUnWD1/rgVv6ehrJdwUODol9
         RR4Q==
X-Gm-Message-State: APuU4Z9vHDJPWbeKkuUvU1SOEyfghG6uz4IHmcBm1hFD4y8+J/LHwBZf
	0BTSVeHWr6Ul25jjPu4u13rJLyfHGE9CbHSpGoeZzDzHPzVL5gG0ShZ+FhCallYT
X-Gm-Gg: AZFdTZf0xFHUZDf7t/du/dAfz0KtU7TZHxRJdMV29Yjf0124JvgtRwa1wKIU7JU8nk6
	pvA/sSTWxMgLFzDdP6wwcVFrj8u4SaLNwstOOpPibE65B5RNYkXfzxBwuX1mcAKnKyc3CRiKZ6c
	59eHXwg9lH+gwcW+U1w/PsT6FcHZsF7Fjvxo9e9nQH4z3JzkycIujYaZ3KbXrC5daodDCwaKQdl
	fV+YbK4Poc7ihslsdV0F+/ZrnTOrVVTENDkHBvIvS6jpPcqy3glr/LMQHz6lgQEKsZDlfdPIOXc
	O2aJiVoKZSBjYk8B1oAr8BAqX8APr+Um+H/U0bkIbo33L+pgpqd4KMylvMBcXPuVonxkeSsfgBq
	D4YqR98in+S7nDgZJEqb43mo+8bRzlsA3ua3tnhsUywEyC+HOBh+X8rWW+T+0+36fI6rGeDQiMY
	6MhD1RX13K8pQBRrff+QqZueY4hV00wegr8eeVN/WBtzA0zYu/uNEw2/pR/tsMuNm0rpEMvPdtL
	pLLrTeLTisW1mtoqriHLy2LsZQMhw12wDoo4KsBmJIBqL5VT95Co0zJN9L24E0sgq4GpTCHTzLb
	QCRZd30eenHZWM1Bigz2Q31Jc0ZRdQjZ2wN4QNz4tcUtaX4wYUSBQq5g+848fis+rRZx4T5Kb7k
	7dyroPuNnKAkf8a8uQlXR7SSwA2NQlYd5NJp4XbdvFBM3KNoVHu/LOsjFc7sw40hxIW85x55kcw
	izEiYT/AdF+RUGJxk/Hjvx4rRffRMwzBqocJrj9vhIcLMJIriW6IXMnULdvgwR/B9gPJjpqIcne
	yoaZa1PG/jg3iqJZg==
X-Received: by 2002:a05:622a:a882:b0:55c:840:1305 with SMTP id d75a77b69052e-5602ff8231bmr812021cf.31.1797276845730;
        Mon, 14 Dec 2026 11:34:05 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:05 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 28/33] libsepol/cil: reject an allowx rule with no extended permissions
Date: Mon, 14 Dec 2026 14:32:47 -0500
Message-ID: <20261214193253.234257-28-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

