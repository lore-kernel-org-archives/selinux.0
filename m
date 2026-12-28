Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492155;
	b=B8HctmxNRrUH3yqvz+famUkYFYWHDmazc5pNaI/Lgd3GYjL2HRMTYdsVH6rBSG97XWQ0
	 ZFX0zEEoXtPHUhjoxqdHp0ibQiKPYBrPMGOlOpMQ9tKyoqjcTg8jIh1tHwcw1aD4w0Lpe
	 LRUmFLw++Vvl3WkSgPHz3bnoFWsdIJLy3hhZ9Xxp9qGMPZTI4kisuNkvvt5jryhoPhaMC
	 DJ9cVuq1IDhkW3tSq4XbWPy2fZ2mqwYvIHcK1CiMgDkEzkM1wrt/O3ZsqiDt8oIYGpB1b
	 ShF3QsrPMVpRhpaYY+Ux+GRiesIuzOR6sGAZ4+Jt3rsYWLX36GL/a/YQF9CYfkumJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OFu0RwLeDH5OUUIEyt8ofAv+Z99U+QODXjwTRTL4QD4=;
	b=OqhiPAQrMxg+A51M63/kLwTk1OlMR5jUfVaUuRekeL9dxUxGyFuxIh/L8IJyiKqR2EIU
	 x5KIXnyUwblVMs9ZZtxSarmo2M6naHQUdF1GZG8rO+h5NEomEtlmnJflvFQqkO7EgeE6g
	 5j5/itiHTOpLl91ZkDwrkdlgs11vWyJ6Tn+CoQ2bi5HPzwJvXcwkLXu29ZjJAwBbmILZW
	 LDt3a6of9qJQd2M0qfDknCLia/R89xEw+y06ZA3SJhFMKyXZzCSobGOyIlkcHl0MAWBvu
	 p1OXb6sgKZmyp9/ADAkEKw7WnmtAfgk26oWLBT7LUSkZARdOSuKt2rZNQeBM3khtQVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfPQ+Xtc;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AD9606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2AD9606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IfPQ+Xtc
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952c36154ceso565390985a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492154; x=1799096954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OFu0RwLeDH5OUUIEyt8ofAv+Z99U+QODXjwTRTL4QD4=;
        b=IfPQ+Xtc8JhTf4ZsYW8bb956/MhXtvAE+MzJYOlzU/E9JPM4jk4ftio3lZjx8pGNzV
         190ef/DzotL30c9QyLhUFe6AQ7yKa3g//jWjzo08M/zu0qWu1Y8BRxOon+bYJohSSdfS
         jwoQ2MsYrWkjzq00h++40WD55qTh5C1gzGhhtequ2ic6eHA0yXGYw1KF7MsMoOTlI2PI
         aVUPBSbN9e+gCcxIAYr/bQODUavLBX8/hFx1kdJvSkn8Ao7hViS5PufTewN80d1IIZFl
         mAjyVl3yDzVyiG0gDV6Yt10ylS1Jy1R8UHWmReVMlUd6yUqjGjFCCAwscHMhDYmuvSer
         /BcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492154; x=1799096954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OFu0RwLeDH5OUUIEyt8ofAv+Z99U+QODXjwTRTL4QD4=;
        b=nSIN4DUGs1NbCQuyRUmNmbIVmchmIgaLhHIqBqhgFS5KYtuhEfIlOMukYyggKiYany
         Tu1s4gBvuxAPeTUlt4WsXi35/tZElaJeR+8C/rplJXEB00qPlmef6EY7opf2m3+plaWa
         30ynPjYSJPUpfj95Tj0UItxnEeWZ4J3bIup0rCtNyZo7W++pAJNVpWghBT0PqnJSK5Ir
         hKlj/PoTCzBswQYWCS5CXlDkOJrOlJ0hMWIpeJpYCxn1tp+RTLBzbpQE7IQpjMjOxvtb
         vSRWHXogc0uqDslKwNARR3xrFdUf5O8hPbp5kE2lV6K81bI+F5pBqhg3XyvbQuojb+3U
         8QMw==
X-Gm-Message-State: AB4q+uFuUzgvzmAsNyhcAhOXrPap0iIJbkoDtqjTOXvGslKwD7hRT91w
	48bC6y/rs1k1eMjQrPTK+y9/tEEZv4q40vgLi7ORJhAxjbw57bSmBij84/3TvAAX
X-Gm-Gg: AZFdTZeoigj6AnX8gAAtZBg5YBuY+1fcng3+Gn8Mz4c+EZpM6pz/WmvCBLBBb2sZc/c
	L2g8KJKgBN3r9w+CnJ9nSUFvolYIce/8/ocLQIu9IpfiqCCiVj4KGYmxpOfrjvbhWFxz+sH5epS
	VJo/lMlm3T9xRT53vFGe7vE+PQz4NbzQAAGA7Rf1boPoi/rVSxlmKrvYuV+wsrULm+WIKWF1WOj
	0hBwSN3k8IBnsay0aB1J9IkP/AH31gcp6yjCJ/WmRtx5Zvzwt0gS1gqa4IEQ19W0igRIqjHrPsy
	XeGQL+LpiBmJIVBv9NcqeOkSW48Ou9oW5oxcdLUpXBrJt1AlnqCIyljWV3IgE5isuUWzDc9+1CM
	eokrn0tTGBKMEiCeUhTStPDGAvaQnHFkdwY3VZ9B4GO0s+czv2O+8h5Q0Jyxn+b4Z9cWVxy2+EG
	Zpz18s6qs04siGdvYOcAJ+b9ndt0TTFi6zOB3QY0j8UsKOC20OphJqiUFWFlpJXq2A/irasOigb
	6hEzo4pxNh7t5AFc+TR3a+n0Hk3V4nSfW/Uoc2wVpkjHhv1QHTNSehwbsRa7JwdseJOI3WbcVJv
	rt6YJ00F3ryKuaq9yiXt88TTv/iiBFbahT7upJPPoyM/89DC7463nC0j6L3UyCsiugldr80zmso
	z3fa3sgwUjHyXRrUlS9gNtZC9s1ux6Dj0V/wVMQoq+6OdlxyJHhjK6q2tU4q9VoVwzBCS0wNiLa
	4wK4FW20PlNWgjA7uAxMZlb4qUO+QKTVgO+mU14t4taZ41mlROk8Y8XnRv4KctWoNIIc3vPreY5
	Ucgn0UnIbjWfFCscN0=
X-Received: by 2002:a05:620a:448f:b0:93e:746e:235c with SMTP id af79cd13be357-9562b3666dcmr3621704285a.15.1798492153715;
        Mon, 28 Dec 2026 13:09:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 208/423] libsepol: count only the allow rules of a parent type under a conditional
Date: Mon, 28 Dec 2026 16:02:39 -0500
Message-ID: <20261228210648.3758819-208-stephen.smalley.work@gmail.com>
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

A policy in which a bounded type is allowed, under a boolean, what
its parent is not allowed is accepted when the parent has another
rule for the same access under that boolean, as

    if (b) {
        dontaudit parent_t file_t:file write;
        allow child_t file_t:file { open read };
    }

The check collects what the parent is allowed under the conditional,
and took every rule there, dontaudit, auditallow and type rules too,
for an allow rule.  The loops beside it look at the kind of the rule.

Take only the allow rules.  Such a policy is now refused when it is
built.

Fixes: 798faf12274d ("libsepol: Refactored bounds (hierarchy) checking code")
Reference: ANT-2026-40BJOU08
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/hierarchy.c                      |   2 +
 libsepol/tests/libsepol-tests.c               |   2 +
 .../policies/test-bounds/policy_cond.conf     | 122 ++++++++++++++++++
 libsepol/tests/test-bounds-cond.c             | 109 ++++++++++++++++
 libsepol/tests/test-bounds-cond.h             |  10 ++
 5 files changed, 245 insertions(+)
 create mode 100644 libsepol/tests/policies/test-bounds/policy_cond.conf
 create mode 100644 libsepol/tests/test-bounds-cond.c
 create mode 100644 libsepol/tests/test-bounds-cond.h

diff --git a/libsepol/src/hierarchy.c b/libsepol/src/hierarchy.c
index e130ba07196c..aea44d410193 100644
--- a/libsepol/src/hierarchy.c
+++ b/libsepol/src/hierarchy.c
@@ -138,6 +138,8 @@ static int bounds_expand_cond_rules(sepol_handle_t *handle, policydb_t *p,
 
 	for (; cur; cur = cur->next) {
 		avtab_ptr_t n = cur->node;
+		if (!(n->key.specified & AVTAB_ALLOWED))
+			continue;
 		rc = bounds_expand_rule(handle, p, avtab, global, other, parent,
 					n->key.source_type, n->key.target_type,
 					n->key.target_class, n->datum.data);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index cebabd123e34..b662be9fefb1 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -73,6 +73,7 @@
 #include "test-module-to-cil-xen.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
+#include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
@@ -176,6 +177,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(module_to_cil_xen);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
+	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
diff --git a/libsepol/tests/policies/test-bounds/policy_cond.conf b/libsepol/tests/policies/test-bounds/policy_cond.conf
new file mode 100644
index 000000000000..3e714df20a43
--- /dev/null
+++ b/libsepol/tests/policies/test-bounds/policy_cond.conf
@@ -0,0 +1,122 @@
+class process
+class file
+
+sid kernel
+
+class process { transition }
+class file { getattr ioctl open read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0; category c1;
+
+level s0:c0.c1;
+
+mlsconstrain file { write } ( h1 dom h2 );
+')
+
+bool boolean1 false;
+
+
+########################################
+#
+# Test start
+#
+########################################
+
+
+## Test 1 (parent has only a conditional dontaudit - fail)
+
+type test1_parent_t;
+type test1_child_t;
+type test1_obj_t;
+typebounds test1_parent_t test1_child_t;
+if boolean1 {
+	dontaudit test1_parent_t test1_obj_t : file write;
+	allow test1_child_t test1_obj_t : file { open read };
+}
+
+
+## Test 2 (parent has only a conditional auditallow - fail)
+
+type test2_parent_t;
+type test2_child_t;
+type test2_obj_t;
+typebounds test2_parent_t test2_child_t;
+if boolean1 {
+	auditallow test2_parent_t test2_obj_t : file read;
+	allow test2_child_t test2_obj_t : file read;
+}
+
+
+## Test 3 (parent has only a conditional type_transition - fail)
+## The datum of the type rule is the value of test3_new_t, not permissions.
+
+type test3_parent_t;
+type test3_child_t;
+type test3_obj_t;
+type test3_new_t;
+typebounds test3_parent_t test3_child_t;
+if boolean1 {
+	type_transition test3_parent_t test3_obj_t : file test3_new_t;
+	allow test3_child_t test3_obj_t : file { getattr ioctl open read write };
+}
+
+
+## Test 4 (parent dontaudit in both branches, unconditional child - fail)
+
+type test4_parent_t;
+type test4_child_t;
+type test4_obj_t;
+typebounds test4_parent_t test4_child_t;
+allow test4_child_t test4_obj_t : file { open read };
+if boolean1 {
+	dontaudit test4_parent_t test4_obj_t : file write;
+} else {
+	dontaudit test4_parent_t test4_obj_t : file write;
+}
+
+
+## Test 5 (parent conditional allow next to a dontaudit - no failure)
+
+type test5_parent_t;
+type test5_child_t;
+type test5_obj_t;
+typebounds test5_parent_t test5_child_t;
+if boolean1 {
+	allow test5_parent_t test5_obj_t : file { open read };
+	dontaudit test5_parent_t test5_obj_t : file write;
+	allow test5_child_t test5_obj_t : file { open read };
+}
+
+
+## Test 6 (parent allow in both branches, unconditional child - no failure)
+
+type test6_parent_t;
+type test6_child_t;
+type test6_obj_t;
+typebounds test6_parent_t test6_child_t;
+allow test6_child_t test6_obj_t : file read;
+if boolean1 {
+	allow test6_parent_t test6_obj_t : file { open read };
+	dontaudit test6_parent_t test6_obj_t : file write;
+} else {
+	allow test6_parent_t test6_obj_t : file { read write };
+	dontaudit test6_parent_t test6_obj_t : file open;
+}
+
+
+########################################
+#
+# Test End
+#
+########################################
+
+
+type sys_isid;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0.c1)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-bounds-cond.c b/libsepol/tests/test-bounds-cond.c
new file mode 100644
index 000000000000..1ec4340e612f
--- /dev/null
+++ b/libsepol/tests/test-bounds-cond.c
@@ -0,0 +1,109 @@
+#include "test-bounds-cond.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/hierarchy.h>
+#include <sepol/policydb/link.h>
+#include <sepol/policydb/util.h>
+
+#include <stdlib.h>
+
+extern int mls;
+
+int bounds_cond_test_init(void)
+{
+	return 0;
+}
+
+int bounds_cond_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Check the rules of the bounded type child against those of its parent.
+ * expected is the list of permissions on target that exceed the bounds, in
+ * the format of sepol_av_to_string(), or NULL if the child stays within them.
+ */
+static void check_type_bounds(policydb_t *p, const char *child,
+			      const char *target, const char *expected)
+{
+	type_datum_t *c = hashtab_search(p->p_types.table, child);
+	type_datum_t *t = hashtab_search(p->p_types.table, target);
+	avtab_ptr_t bad = NULL;
+	int numbad = 0;
+	char *perms;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(t);
+	CU_ASSERT_FATAL(c->bounds != 0);
+
+	CU_ASSERT_FATAL(bounds_check_type(NULL, p, c->s.value, c->bounds, &bad,
+					  &numbad) == 0);
+
+	if (!expected) {
+		CU_ASSERT_EQUAL(numbad, 0);
+		CU_ASSERT_PTR_NULL(bad);
+	} else {
+		CU_ASSERT_EQUAL(numbad, 1);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(bad);
+		CU_ASSERT_PTR_NULL(bad->next);
+		CU_ASSERT_EQUAL(bad->key.source_type, c->s.value);
+		CU_ASSERT_EQUAL(bad->key.target_type, t->s.value);
+		perms = sepol_av_to_string(p, bad->key.target_class,
+					   bad->datum.data);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(perms);
+		CU_ASSERT_STRING_EQUAL(perms, expected);
+		free(perms);
+	}
+
+	bounds_destroy_bad(bad);
+}
+
+/*
+ * Only the allow rules of the parent bound its child: conditional dontaudit,
+ * auditallow and type rules of the parent must not be counted as permissions
+ * granted to it.
+ */
+static void test_bounds_cond(void)
+{
+	policydb_t basemod, base_expanded;
+
+	if (policydb_init(&base_expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-bounds",
+			     "policy_cond.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (expand_module(NULL, &basemod, &base_expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	check_type_bounds(&base_expanded, "test1_child_t", "test1_obj_t",
+			  " open read");
+	check_type_bounds(&base_expanded, "test2_child_t", "test2_obj_t",
+			  " read");
+	check_type_bounds(&base_expanded, "test3_child_t", "test3_obj_t",
+			  " getattr ioctl open read write");
+	check_type_bounds(&base_expanded, "test4_child_t", "test4_obj_t",
+			  " open read");
+	check_type_bounds(&base_expanded, "test5_child_t", "test5_obj_t", NULL);
+	check_type_bounds(&base_expanded, "test6_child_t", "test6_obj_t", NULL);
+
+	policydb_destroy(&basemod);
+	policydb_destroy(&base_expanded);
+}
+
+int bounds_cond_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "bounds_cond", test_bounds_cond)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+
+	return 0;
+}
diff --git a/libsepol/tests/test-bounds-cond.h b/libsepol/tests/test-bounds-cond.h
new file mode 100644
index 000000000000..c471a3fa7d8d
--- /dev/null
+++ b/libsepol/tests/test-bounds-cond.h
@@ -0,0 +1,10 @@
+#ifndef TEST_BOUNDS_COND_H__
+#define TEST_BOUNDS_COND_H__
+
+#include <CUnit/Basic.h>
+
+int bounds_cond_test_init(void);
+int bounds_cond_test_cleanup(void);
+int bounds_cond_add_tests(CU_pSuite suite);
+
+#endif /* TEST_BOUNDS_COND_H__ */
-- 
2.56.1

