Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365419;
	b=VAN/267rSc65Tu8rFBXdHmlVY1aKD8TpDFoHyuAueSCw/YOFBdkQ1+pL9SvY7ZrGBy68
	 hFWqhj3tbb0SYfNMaVG/MUuaMqQ43pgX1SdULyb5wE37rQyKHhLaglUtyU2G0/4poFJxk
	 84hcUxnVPnxIBJMIdW0jAgMmzHavf+zcfkH4GWgZOZ0lc8lEKfuSJ4UsSChAw/PzXrbB6
	 PS1ew1DdUfIgnhd4ktBiekhDuZIq64fvvEwiTK8Lmx0Kr/loAwvARb5xYsZEuBQjevTVc
	 CEXEodtqCl07tXYMsjviuscEA6Y6km4FXwyK8EVxytr9gyn6V5vql9qQMBvOFe+pIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
	b=JdzpKTgffT7C+92j5zeVjf2BGrVHB6WhAYue74eE5JbkEGED1LL2s/HLytXWGb6yxSxO
	 UoWF/ymdtvk6YcknZ9MF1bIPhSqfnxteptcsKB/qDjonDX3wm3ThwrYL9vMKl+CG4R9mI
	 ddphWNtalK0YK3GmKyqWnRc3A8HIwV+YgUh3EKXkIFSk0YdIcBvnJQqwb0bQ9z8SWk/gE
	 ciGOVLcxmdGYjN+DNusiDIfUNci3kjwofKUaSUi6p8uW+OUsfEV24RZX2c6aPDyuafpQx
	 lkv//tcGY/mV1las/owu8KAbjndG8Yba3RmIvpKWwsb7USHn5/kpUePOKOXTnEHwE1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUUBDuSP;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95E4606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A95E4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUUBDuSP
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfee7so97706485a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365418; x=1797970218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=sUUBDuSPLzyKVQsQ8x5Ml0wAKMB8ykW7a6/zvIBhWyznFeS0S3pogEG7xPnmRrnRsb
         z3WKjJZl/45+bM8s6Pc/NQSmpWzF8FrRfELqFigwnzmVSbcNbTkZlf4UKmD/mS2PSYFI
         FjKOk+ztx9tMT9C69QEaysC84V3Eltner9L70cLEwfxyJILtvWGyNah9F6t5YZrC+glL
         wvYDKShMv4AIwrQJ4HPOncMboESoYl/e59kZ86iL0B7dBxAR/gSVVXNhQ/n5U7F7fUvg
         odygHENSiw8cJc1Th1arkitdy1FmJaCaZfFmolXmlTWRvjN4s6Dic0W1Z8/+Bc6D9PJv
         9hIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365418; x=1797970218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s5gqs4LyOAKwSyLjcd2EzY48CQTWJT8wYhnQ4eohyp8=;
        b=EgG9F0KIbfFChYeZvqcguG6pvhg+/+0jF2r4RXcYQMWIsT1qwXWb+p0vlyxkRbl0e3
         V8sw3zk4xTf/YtT65Eb3H6dT8oDjvgK3XjmV3EV2RtIntHOzoHdZsxQ6Rqmn4w5y0Ic1
         HNrprh4TdhwSUt98TJaU6YJ76iuzF4hq0kShpaETZsPhioyYeO7Z1ICCzDG9oubjQ7Pp
         2SPYMnVBTRrsCAgCHOsXGBEEsqhDoMp9eyJ8BU5yaIcj97ZxcM1yejd6cuZo51MoBcJA
         iJUOoULgjE6miCbQZe6iwjdTAr1WLCUhtDuynBbFVer2UjAwpUTysxPD16ZtEXmd1Dof
         qDnQ==
X-Gm-Message-State: AB4q+uGzbODjUU9rtJ+/7YYzMOC7oYyEVXACFJ2b024LJm0V9s10wUl4
	ZFNK5bxtviEikkjzRr1GMwbGWNMSn+Ch0gv6+844XdInVByKIUyQLYgi08MEfKkF
X-Gm-Gg: AZFdTZcSSvzDuc7Od9jDACk3/AZGx6+6Ky1ooJ3LkuURegJff6UdhUE/LOWkNDvxnFi
	2V+nw/xyrcie/8VZr9yqCrbXYtE5I4AtjpqfoHcTeBDxwkNrnrCGx5J3z1uAQ1osme2MqfORIkB
	8q5//F2dttBlfllE+GLFdvOlX3nyctusolD5kO7rooZ44gL5LEaUk6Ethh93dMNfont4ecfSGWb
	OLIHwWx6MCdBCdRPPeMGzw4RKRRCdyq6iFjDe/xPiZYCPoE07V+qlA7CCHL0JEqf2wiLkVpIkPT
	XoP/ydbHmZz6g8Vu3zzqlODvoFx9UB4uEJ1jXuS99PmUoDxdrClA0BEeYWs5vfwo1UAtSodsc82
	HSz3BiP8smEhIoFY7DhRpGymQ7Vw6wDCulBzxmxjxnbLV3pjytPu/x3JlMUw6SemO5yxyVEMt7O
	oHsi8qQ6dnkTPfuLfsxh4km0ER5WL+BTVwOhoYGYqkyYyNqDzLQNP7Blf2UuAyga1sauHO1mdsi
	sIxgXIFYoofvUYjxGe+9Zab8L9xCZLz7LLmuT8wmRqwmaeimIhO5Jn55C5M5x8r3+zG/H810cjz
	MdBROEx0tfWtBMlX5KopmRbisNMznYaNI9GH2WkMyBVT0FOX67219LaWwV3im+f8TGTls2Shcqi
	hczozF9OwAGrDW2OUu1jDGXWd/GU0DtJ4fxn+x6T+EomEYYnnVXIKMbtNSdjptLGno4kTE2pTbw
	4YjtYQAkS7/KgzHgC03VaaQhnm9nxaTO3DU9Gl0Z1h94urZmBTMxO1u7O1ExVSEkA+fcd/
X-Received: by 2002:a05:620a:2a0f:b0:94c:96be:5ae7 with SMTP id af79cd13be357-94d45d0b3b5mr48994285a.15.1797365417492;
        Tue, 15 Dec 2026 12:10:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 37/42] libsepol/cil: reject an allowx rule with no extended permissions
Date: Tue, 15 Dec 2026 15:09:32 -0500
Message-ID: <20261215200938.397364-37-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

