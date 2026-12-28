Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492085;
	b=oPD0/OZJBYxLjeevN7fYiYuNGEtF7DxO2TJZK5YyS9KgR9xFstAUJiUduZ6B9OiDeJOB
	 Yx5S+cM9FArU/+OHV9eUhAdzSOUE9/SyllyWG8hnEf/rb2rObjZ8zT5uqiyAofxJOdhcD
	 f9SZXYREXyuU1CSjwcQAYX6+xrwcyRNGH1aGlskOSSxoduQIzK9wU9tA7D6cS+N/G8uCj
	 I2h10H6OGqfxG7h0GuUoy/40qmHTp/Lutq5TtBgpKiXp9qxGWTQW/ignjmatlb4+f0w3G
	 bm97tJ2kgptv7AkjZ4IAq+ypclTUtiu/VeQCEBLWYrDiceWOw5AB/pKwn2pp9hNWaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IBtm9UFTlxUVHccIa/9SRzAX+/gTsnBP4TUDqB0VwW0=;
	b=AA8wBQaygQy3QQSJBp6X+wobsVsAMIWygntJ7R0Kzm3Y+wrBnTDclM4NGQNAiAqlxh3G
	 GqbyOWiNNZdSB11K7KQl2p4nZwqGGi5+XZ6zNJIJNsNfElTNisSaStGa7RlvcPRHb99Pd
	 geFZAjAzfKsPmtwW2UDbUpUDGKSN0PCVLObxIKUWoMHg0Xhr77gPLDcCWSOHumKh1rlrb
	 jxAKd9oRZrbbnS1hmfmpM+rTo1DKq/8vQT4AsYXXDHuVhrokcRAG/jsxx88rekyLetjd1
	 b5WK5pxhA6+SCXtiPVjv/iTM9CguOuLH1//n/7Yp/zgXa16LjN0cC1wI/8Lkd1l2rSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGagfW7a;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75BC6606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75BC6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MGagfW7a
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952e66f8555so694886185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492084; x=1799096884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IBtm9UFTlxUVHccIa/9SRzAX+/gTsnBP4TUDqB0VwW0=;
        b=MGagfW7a7DBbTPVvU0xH3D8KogGAr5DsfY+/j3JZWPCAZr/+As9K+7AnwElCXlGpLo
         XjcoCf5ivJ1w6OGcqsisItijMXVC6VvSQEnDpvrbHhacA/329fcEU6i6pFrLtZJtagTp
         4hS5BkZTsrG6LQ5IJRAA06jeIaHAhWe+xmr+onNJCd55rccu7PsGWIvJMZ6VB7JXXnYq
         Vx4gMz4a5OJutmwpDZPFB8QVsIVcOW/C7boHBRuXTYTUOdaDTYyX8tN+JMZjumu6+W16
         GquSsm2qD4b9Lja1fmRldPZHYMdXqIi2ImZ9j8VzhN2whsgCMWoJJb3lIUUXd98G327b
         brmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492084; x=1799096884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IBtm9UFTlxUVHccIa/9SRzAX+/gTsnBP4TUDqB0VwW0=;
        b=yS3OVrr4RoS0goIkIJgH6OhaOkW9kQuhrym1CH+tdn6VXFjMUjz3Wu8xK/krMsLK6i
         VNknze/gSTDWtBm9+zYA523vL2RdItbHXhQOlaSemaYxHGNZR5A+QpGH5ZY4/DghpbUb
         aHeD45sJ/V99aTYbEoqJVMiQoVybvas2RmhqF/kzQZL+45TuhuJ+v21j0UHY6oTUtHA+
         JPOFA4+rlCVymU+7VGMhW1G4IaiTXiwtTZeRepe9YrMbquAOhyeCU5TbJsEkeFohFCGs
         AXbDYN1NkmOK6AynfeWXCs842e+Wd8OSXChdbgNgTqg4+6m5R7jIlRFTBZ7VbV3NYt5v
         p+9A==
X-Gm-Message-State: AB4q+uEUehjTFfj99DcWDRtI3JR4j4PWq1Q0A5wqfk4cKdOAqFUyzp8B
	xrTgRt5cdJ6+9MAlBt0Tq3xCRN8m+uwBRVfEh40FSztHmiRuXhNVDZ6wm0T34o/U
X-Gm-Gg: AZFdTZcXRzF+Gki3KssBlPepClQtWrMCB9UwLYT2klvmmgd9VACGpQ5OeKLW0vtcBLx
	GZvXpowwbxdELF6fNxrQE1QdSicR/ruX0NP6qPPJ8/d1ozNLGbu3Ei0o2DKNdPGOQj6D29KdqAT
	w/jgh3IXIjBoUPeGL2bkvhGEOIFOnCYD2XutecqVas6KcXWLAPZpnA6KqfEA8Q9sekAzW/x/g1h
	0Bq9/WfyFwfgbf2X1bVTqhk/9j/yxT4lkyFdImUjeXDy0Nmh5MMBT8p1HvlMQh5QhJmCokjaq9L
	w6mGFHB9OVuBFfYDymQWQfVqWe2WX+t/c/2CO8GNSJ0FAu12dQfF5zTnWuIyLtBaqogovX3DIVM
	8nfMcDRid+pVYNSVqOc6IPZI32ypi0X08tOoz+zke7xoz+KHj6WxdX6aYh0zqaIzDUHtISrGv7Q
	xQPFZpmsa2/IJbbqvKq/+ZQyCt3+j81cOjZi89QfyX8oWSSj0Vszc2bTCzRfPptYNdmC42FH9qI
	W4LwrxGPmKh2EwtJoxW8eD1a8FqtuJUAxyPenL/R6IIFxIM6iUIYhmfMD+V1mraidYhc890Ykwx
	XWXVEKM9XkmbjB0l457hNWe9FdnBRZJuM+IpqFWHAF5hI//A5c4cGgQEw9DKbQ7Gh7ekCWVv2md
	JrwGJoddVWYXxSb9IWCpCPqmr+iUFv4G2fgw+gNINdnnV6kuK2eNwhwXowLSnXBnb/cYWreozeG
	vRXYhXwkcAQX0fUccMH595zvqNV657r/xWcBZgNDnbqtApRy0te8fPFSlNw0d6tmBajrVe5qRAf
	YTQOsTtGhyNGwlGVg==
X-Received: by 2002:a05:620a:1a2a:b0:953:bac:6471 with SMTP id af79cd13be357-9562bf08591mr3366431085a.27.1798492084426;
        Mon, 28 Dec 2026 13:08:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 093/423] libsepol: let an allowxperm outside a conditional satisfy neverallowxperm
Date: Mon, 28 Dec 2026 16:00:44 -0500
Message-ID: <20261228210648.3758819-93-stephen.smalley.work@gmail.com>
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

A policy with

    allowxperm a_t b_t : file ioctl 0x1;
    if (b) {
        allow a_t b_t : file ioctl;
    }
    neverallowxperm a_t b_t : file ioctl 0x2;

is refused: the allow rule in the conditional is reported as a
violation of the neverallowxperm rule.  It is not one.  An extended
permission rule that is not in a conditional limits the permission
whatever the booleans are, so ioctl 0x2 is not allowed here, and the
same rules with the allow rule outside the conditional are accepted.

The check for an allow rule in a conditional only looks for extended
permission rules in the branches of that conditional.  Since the
rules outside conditionals are looked at too, their result is not
used for it.  Use it.

Test 15 of the tests for neverallow rules in conditional policies has
these rules and expected the failure; it now expects none.

Fixes: 99fc177b5af4 ("Add neverallow support for ioctl extended permissions")
Fixes: 438b16d17799 ("libsepol: add support for xperms in conditional policies")
Reference: ANT-2026-PGQKDKD3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/src/assertion.c                      |   8 +-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  10 +-
 .../policies/test-neverallow/policy_cond.conf |  18 ++-
 .../regression/test_neverallowxperm_cond.c    | 144 ++++++++++++++++++
 libsepol/tests/test-neverallow.c              |   3 +-
 7 files changed, 178 insertions(+), 7 deletions(-)
 create mode 100644 libsepol/tests/regression/test_neverallowxperm_cond.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index 228480bc47ca..884a68e9a93b 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -9,3 +9,4 @@ tests/regression/test_conditional_count
 tests/regression/test_cil_context_cats
 tests/regression/test_cil_empty_allowx
 tests/regression/test_netifcon_order
+tests/regression/test_neverallowxperm_cond
diff --git a/libsepol/src/assertion.c b/libsepol/src/assertion.c
index d3e04e5103e0..ec8f25da5a0c 100644
--- a/libsepol/src/assertion.c
+++ b/libsepol/src/assertion.c
@@ -359,7 +359,7 @@ static int report_assertion_extended_permissions(
 			found_cond_conflict = true;
 	}
 
-	if ((!found_xperm && !conditional) || found_cond_conflict) {
+	if (!found_xperm && (!conditional || found_cond_conflict)) {
 		/* failure on the regular permissions */
 		char *permstr = sepol_av_to_string(p, curperm->tclass, perms);
 
@@ -640,7 +640,11 @@ static bool check_assertion_extended_permissions_avtab(
 			found_cond_conflict = true;
 	}
 
-	return (!conditional && !found_xperm) || found_cond_conflict;
+	/*
+	 * Extended permission rules that apply in every boolean state also
+	 * restrict a base permission that is granted in a conditional branch.
+	 */
+	return !found_xperm && (!conditional || found_cond_conflict);
 }
 
 /*
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index 19a2323649b4..fb2ed2884744 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -4,3 +4,4 @@ libsepol-tests
 /regression/test_cil_context_cats
 /regression/test_cil_empty_allowx
 /regression/test_netifcon_order
+/regression/test_neverallowxperm_cond
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index f389a4aafd10..4a96e4b5d3a7 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -59,6 +59,7 @@ $(EXE): $(objs) $(parserobjs) $(LIBSEPOL)
 clean: 
 	rm -f $(objs) $(EXE) regression/test_conditional_count
 	rm -f regression/test_conditional_order
+	rm -f regression/test_neverallowxperm_cond
 	rm -f regression/test_cil_context_cats
 	rm -f regression/test_cil_empty_allowx
 	rm -f regression/test_netifcon_order
@@ -82,6 +83,13 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
 test-conditional-count: regression/test_conditional_count
 	./regression/test_conditional_count
 
+regression/test_neverallowxperm_cond: regression/test_neverallowxperm_cond.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test: test-neverallowxperm-cond
+test-neverallowxperm-cond: regression/test_neverallowxperm_cond
+	./regression/test_neverallowxperm_cond
+
 regression/test_conditional_order: regression/test_conditional_order.c $(LIBSEPOL)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
 
@@ -106,4 +114,4 @@ regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
 test-netifcon-order: regression/test_netifcon_order
 	./regression/test_netifcon_order
 
-.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
+.PHONY: all policies clean test test-conditional-count test-neverallowxperm-cond test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
diff --git a/libsepol/tests/policies/test-neverallow/policy_cond.conf b/libsepol/tests/policies/test-neverallow/policy_cond.conf
index c81fc01d6c2e..7ee5f2a2456b 100644
--- a/libsepol/tests/policies/test-neverallow/policy_cond.conf
+++ b/libsepol/tests/policies/test-neverallow/policy_cond.conf
@@ -214,7 +214,7 @@ if boolean1 {
 neverallowxperm test14_t self : file ioctl 0x2;
 
 
-## Test 15 (xperm - base uncond in one branch - fail)
+## Test 15 (xperm - uncond xperm restricts base in one branch - no failure)
 
 type test15_t;
 allow test15_t self : file ioctl;
@@ -224,7 +224,21 @@ if boolean1 {
 } else {
 	allow test15_t self : file write;
 }
-neverallowxperm test15_t self : file ioctl 0x2;
+neverallowxperm test15_t self : file ioctl 0x2;  # nofail
+
+
+## Test 16 (xperm - xperm in both branches of another boolean - no failure)
+
+type test16_t;
+if boolean1 {
+	allow test16_t self : file ioctl;
+}
+if boolean2 {
+	allowxperm test16_t self : file ioctl 0x1;
+} else {
+	allowxperm test16_t self : file ioctl 0x2;
+}
+neverallowxperm test16_t self : file ioctl 0x4;  # nofail
 
 
 ########################################
diff --git a/libsepol/tests/regression/test_neverallowxperm_cond.c b/libsepol/tests/regression/test_neverallowxperm_cond.c
new file mode 100644
index 000000000000..6588c0bb3c8e
--- /dev/null
+++ b/libsepol/tests/regression/test_neverallowxperm_cond.c
@@ -0,0 +1,144 @@
+#include <assert.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/debug.h>
+#include <sepol/handle.h>
+#include <sepol/policydb/policydb.h>
+
+/*
+ * Each entry is compiled to
+ *
+ *   allow <allow_src> dev_t:chr_file ioctl;
+ *   allowxperm <allowx_src> dev_t:chr_file ioctl <xperm>;
+ *
+ * with the allow rule inside "if (flag) { }" when conditional is set and
+ * without the allowxperm rule when allowx_src is NULL, and then checked against
+ *
+ *   neverallowxperm app_t dev_t:chr_file ioctl 0x5412;
+ */
+static const struct {
+	bool conditional;
+	const char *allow_src;
+	const char *allowx_src;
+	const char *xperm;
+	bool violated;
+} tests[] = {
+	/* control: the unconditional form has always been accepted */
+	{ false, "app_t", "app_t", "0x5401", false },
+	/* an unconditional allowxperm also restricts a conditional allow */
+	{ true, "app_t", "app_t", "0x5401", false },
+	/* the same with either rule given on an attribute of app_t */
+	{ true, "app_t", "app_a", "0x5401", false },
+	{ true, "app_a", "app_t", "0x5401", false },
+	/* nothing restricts the conditional allow */
+	{ true, "app_t", NULL, NULL, true },
+	/* the unconditional allowxperm grants the forbidden ioctl */
+	{ true, "app_t", "app_t", "0x5412", true },
+};
+
+static void check_rules(size_t idx)
+{
+	const char *base =
+		"(handleunknown deny) (mls false) "
+		"(sid kernel) (sidorder (kernel)) "
+		"(sensitivity s0) (sensitivityorder (s0)) "
+		"(user system_u) (role test_r) (type app_t) (type dev_t) "
+		"(typeattribute app_a) (typeattributeset app_a (app_t)) "
+		"(expandtypeattribute (app_a) false) "
+		"(userrole system_u test_r) "
+		"(roletype test_r app_t) (roletype test_r dev_t) "
+		"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+		"(sidcontext kernel (system_u test_r app_t ((s0) (s0)))) "
+		"(class chr_file (ioctl read)) (classorder (chr_file)) "
+		"(allow app_t dev_t (chr_file (read))) "
+		"(boolean flag false) ";
+	static char source[] = "neverallowxperm-cond.cil";
+	const bool conditional = tests[idx].conditional;
+	const bool violated = tests[idx].violated;
+	char text[2048];
+	cil_db_t *db;
+	sepol_policydb_t *compiled;
+	sepol_handle_t *handle;
+	policydb_t *p;
+	const type_datum_t *app, *dev;
+	const class_datum_t *chr_file;
+	const perm_datum_t *ioctl;
+	avrule_t rule;
+	class_perm_node_t perms;
+	av_extended_perms_t xperms;
+	size_t used;
+	int n, errors;
+
+	n = snprintf(text, sizeof(text),
+		     "%s%s(allow %s dev_t (chr_file (ioctl)))%s", base,
+		     conditional ? "(booleanif flag (true " : "",
+		     tests[idx].allow_src, conditional ? "))" : "");
+	assert(n > 0 && (size_t)n < sizeof(text));
+	used = n;
+	if (tests[idx].allowx_src) {
+		n = snprintf(text + used, sizeof(text) - used,
+			     "(allowx %s dev_t (ioctl chr_file (%s)))",
+			     tests[idx].allowx_src, tests[idx].xperm);
+		assert(n > 0 && (size_t)n < sizeof(text) - used);
+		used += n;
+	}
+	cil_db_init(&db);
+	assert(cil_add_file(db, source, text, used) == 0);
+	assert(cil_compile(db) == 0);
+	assert(cil_build_policydb(db, &compiled) == 0);
+	p = &compiled->p;
+
+	app = hashtab_search(p->p_types.table, "app_t");
+	dev = hashtab_search(p->p_types.table, "dev_t");
+	chr_file = hashtab_search(p->p_classes.table, "chr_file");
+	assert(app && dev && chr_file);
+	ioctl = hashtab_search(chr_file->permissions.table, "ioctl");
+	assert(ioctl);
+
+	class_perm_node_init(&perms);
+	perms.tclass = chr_file->s.value;
+	perms.data = UINT32_C(1) << (ioctl->s.value - 1);
+	memset(&xperms, 0, sizeof(xperms));
+	xperms.specified = AVRULE_XPERMS_IOCTLFUNCTION;
+	xperms.driver = 0x54;
+	xperm_set(0x12, xperms.perms);
+	avrule_init(&rule);
+	rule.specified = AVRULE_XPERMS_NEVERALLOW;
+	assert(ebitmap_set_bit(&rule.stypes.types, app->s.value - 1, 1) == 0);
+	assert(ebitmap_set_bit(&rule.ttypes.types, dev->s.value - 1, 1) == 0);
+	rule.perms = &perms;
+	rule.xperms = &xperms;
+	rule.source_filename = source;
+
+	/* The reported failures are only counted, not printed. */
+	handle = sepol_handle_create();
+	assert(handle);
+	sepol_msg_set_callback(handle, NULL, NULL);
+
+	errors = report_assertion_failures(handle, p, &rule);
+	if ((check_assertion(p, &rule) != 0) != violated ||
+	    (errors != 0) != violated) {
+		fprintf(stderr, "neverallowxperm cond: rule set %zu: %s\n", idx,
+			violated ? "violation not found" : "false violation");
+		assert(0);
+	}
+
+	sepol_handle_destroy(handle);
+	ebitmap_destroy(&rule.stypes.types);
+	ebitmap_destroy(&rule.ttypes.types);
+	sepol_policydb_free(compiled);
+	cil_db_destroy(&db);
+}
+
+int main(void)
+{
+	const size_t count = sizeof(tests) / sizeof(tests[0]);
+
+	for (size_t i = 0; i < count; i++)
+		check_rules(i);
+	printf("neverallowxperm cond: %zu rule sets passed\n", count);
+	return 0;
+}
diff --git a/libsepol/tests/test-neverallow.c b/libsepol/tests/test-neverallow.c
index 885cc13ed5c5..2fba5a74bbc9 100644
--- a/libsepol/tests/test-neverallow.c
+++ b/libsepol/tests/test-neverallow.c
@@ -360,7 +360,7 @@ static void test_neverallow_cond(void)
 	policydb_t basemod, base_expanded;
 	sepol_handle_t *handle;
 	static const char *const expected_messages[] = {
-		"16 neverallow failures occurred",
+		"15 neverallow failures occurred",
 		"neverallow on line 58 of policies/test-neverallow/policy_cond.conf.std (or line 58 of policies/test-neverallow/policy_cond.conf.std) violated by allow test1_t test1_t:file { read };",
 		"neverallow on line 70 of policies/test-neverallow/policy_cond.conf.std (or line 70 of policies/test-neverallow/policy_cond.conf.std) violated by allow test2_1_t test2_1_t:file { write };",
 		"neverallowxperm on line 81 of policies/test-neverallow/policy_cond.conf.std (or line 81 of policies/test-neverallow/policy_cond.conf.std) violated by\n  allow test3_t test3_t:file { ioctl };",
@@ -376,7 +376,6 @@ static void test_neverallow_cond(void)
 		"neverallowxperm on line 204 of policies/test-neverallow/policy_cond.conf.std (or line 204 of policies/test-neverallow/policy_cond.conf.std) violated by\n  allow test13_t test13_t:file { ioctl };",
 		"neverallowxperm on line 204 of policies/test-neverallow/policy_cond.conf.std (or line 204 of policies/test-neverallow/policy_cond.conf.std) violated by\n  allowxperm test13_t test13_t:file ioctl { 0x1 };",
 		"neverallowxperm on line 217 of policies/test-neverallow/policy_cond.conf.std (or line 217 of policies/test-neverallow/policy_cond.conf.std) violated by\n  allow test14_t test14_t:file { ioctl };",
-		"neverallowxperm on line 230 of policies/test-neverallow/policy_cond.conf.std (or line 230 of policies/test-neverallow/policy_cond.conf.std) violated by\n  allow test15_t test15_t:file { ioctl };",
 	};
 
 	if (policydb_init(&base_expanded))
-- 
2.56.1

