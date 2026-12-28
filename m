Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492129;
	b=lomwPay2yZg5jnxRkUCfHcUGtyKa1kMoNLmu6YnSnJNo5++J4rUsGd+3L0vJ5GdIJCgc
	 hx7MPH2TNCukXpckeZ7pTjEheVvK055rWmM0SdqUs/cAybyk4rd2gHDb3W6Yu5hGnMgut
	 T0wyYQFLjm/rsBz6Wye7FSAaLdZZmXnLdtEbh2NkO6l1F0eYgZIYjSRbsd41ys0qimJK9
	 wOUiLUT8Jl0kV8BEUD0HuFtB66X/VpQngo/ZtcmY2jWf9eEPCmLD39amwFHplXjPkGWCR
	 FJ2yiCFUkmFd16Los63hXF0KF/8Pa96heOjScTouOQyItmOytWBHHiLAyyHMkdRaiNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hbZKTIWAdHytiUS4q/cae2VI1CNGn74K6MdbvOTVuTM=;
	b=Tji5VPIwN9W3OCmExuJZeNDUZ49YL6YNfBglJt69cmBOsjHhE3vlijwGVBZFJH/pTWys
	 Cs4mw75H+wQXSnf0oRa7MAffoRFYp7HfV4vKKneAP+xbMWBeWgNVm7egjRgtpvi1Aiomo
	 5kmmM8VAKlFC7SvX+GuumRyKqv1dFLgNDT0DDP7q2NLMRAr8ynP+z2g4tqQSTre0lWLxz
	 DQ448Q+y7mY4esETc6eN1Nl2bnWpXPqEW8I+LhWz3IlO/OT3YSDXN/z3wI+PpVUpS5j7r
	 uEaY4HP73l3rbLaetXq42kHBEmtz4U5dDCjY7fLVLiai7GHGk8DGRw9OmPYA9Nj1eJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrvBBmWE;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F3F606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F3F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrvBBmWE
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9543c361cb3so691850085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492128; x=1799096928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbZKTIWAdHytiUS4q/cae2VI1CNGn74K6MdbvOTVuTM=;
        b=YrvBBmWEls3j2J2Wh0rp89vhHbmzmwrJ2AR7s7HDCW9MqndxEQj9qaZdVYnhaLGZzs
         3dK7ed9shZGFIhkGE+VC+g1sFgicGNQ5eVFGmo8EM+U9zv4Df8GXv0q12nAQ7S6D+kuk
         pq9SRO6oWfY3IR6tUAcRtu8TnOr9YLzM3f3O/binKWZG1bNucOC5c4SYyDJRSkB7tT7T
         OTVv7PuCR1ppuQU7TU1RputBI8/wShsabE9aW48PVJyXxhItRKte0WF6kz9DQbdrN34x
         KL1bufpFquT1suqVirfsUe/p3KIBEAq7xDuB8fYA62Dlo75DowPSnuH489j8wcXZMwh3
         ZCDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492128; x=1799096928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hbZKTIWAdHytiUS4q/cae2VI1CNGn74K6MdbvOTVuTM=;
        b=dQ+RDJ26sHSz0pKdJP8l46FN5Wcm14zl9oqyl6mzGA54pyFXjWe2QQNgTZiCU6LTKw
         pCvNcg0mxjZ3OkCHt+Xe6ke/iKUFNLu2+GZpKAWg6/a+zz/yZFbdOHs4gBrp7UeC/Jmq
         BaeUyhsxi9Lk9bMyw4aT3Zkejj6ty/sSou2vKgpj7qp83D78G4EbZBzLChorxZwLKnK6
         AuN0cm//bT59Xe/X5aMtoU6sxyvgFL/7zR+dw9SBn6bo3h7h/p8Ei+QngwY46vz+5HDE
         QTDZPUId8UgQDWF5bCNys64nO9/V+eJ0F9hEILKWsDyHPOPcsrDvl7SUmuhPuRyiO8/b
         Y3Sg==
X-Gm-Message-State: AB4q+uG1Czu6jvSfX7OajxCzHwUv3E3WMoTN31fHy08vP2y/hMWYJrma
	RQE7OFKgJ30lbGI5sZ7u3HM8RRBmdQF+OsAy9+lb3Igt3KOiSDUwMMg5UcV7uUAh
X-Gm-Gg: AZFdTZdea9KRHcjfOzaWrKdJBIaYkWPUkYWrh0ENqkPJIkS5C05ZKeDfHKKMHthrC37
	G7Iri7g+9Kbu/bTB+zALUrKE59HUpIw2g3Ni8HQkSOw7jyCuk3XyeEf9g4oALLUxQgwWmUTpyJu
	m35bc4T4QG89iUVcCW8EKS+N4LYSfnL6rHhCYHgOOJSPW3OY2MDRrxgOjG2Cut+NceuTtQ47LJV
	0XY9QNaAgSr9VDW4ZYLPYDk9i9Zhom5FyC3Sk8rsqgT3L3H5Xxra9Rnl3CIGKy9BXJvdh7Hz9ft
	llwc5NVsZIcE3/VFRGBeVOT3VdCczphzwdho7lPwRYG5csRqiOtNXjgwM4SyAXfB6VG53YXLVxf
	Lz5aWT0bqrO4Ab55kDdXYxXx0NC0/II1J71tw0mkxdX4vFuIHpxrizilUoprhSNMRjim/3iQCFy
	5b4a8BndqlkRfZMEU2DYp9JMKk2BnSEBxuqekH8Kgtp68DMXpg4isMOZFNw1OB8Hv1FDRxfp3IT
	HnQsWo51e/ZJ4Ij8HLf5MBK54iZtc1Ml/uuScFIwZtkvigN3/b3x2g3VyBDnLz09/ndUrO3zDzL
	HRAzqyVr6e0M4Jw5yTHsBikiaCypD4yv581766UIWsuMwlHJ472ZgsrKWp2c1/Tg0/QSwbIFnGL
	36PCVY5NcI6vhqDcU0rhgFge+v9R6EG2BAMkP/8M3HE7fpNiirhG6un2sOdWW6bewwRTiyloteE
	f4VbOu9Tw0GSTCnLuqWLhVxZ7DxUUl0tN3bmYEicVn7drwiPRpKARGuXBGDoOeWCYEcvuW
X-Received: by 2002:a05:620a:4623:b0:94a:4944:dbfd with SMTP id af79cd13be357-9562c5d205emr4228767985a.43.1798492128316;
        Mon, 28 Dec 2026 13:08:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 165/423] libsepol: write a name that reads as a constraint operand in a list
Date: Mon, 28 Dec 2026 16:01:56 -0500
Message-ID: <20261228210648.3758819-165-stephen.smalley.work@gmail.com>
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

CIL can declare a type, a role or a user with the name of an operand
of a constraint, such as t2.  In a constraint, the name is told from
the operand by its parentheses:

    (constrain (file (write)) (eq t1 (t2)))

compares the type of the source with the type that is named t2.  The
writers of CIL only put the names into a list when there are several,
so that "checkpolicy -b -C" writes

    (constrain (file (write)) (eq t1 t2))

for the binary policy, which compares the types of the source and of
the target.  Depending on the name and on the left operand, the CIL
that was written is compiled to another constraint without a message,
or is refused.

Write a single name in a list when it is one of the operands.  The
same is done for a module that is converted to CIL, although a module
with such a name can not be built with checkmodule.

Reference: ANT-2026-GSAAN0MX
Fixes: 70a480bfcd46 ("libsepol: Add ability to convert binary policy to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_cil.c                  |   3 +-
 libsepol/src/kernel_to_common.c               |  16 ++
 libsepol/src/kernel_to_common.h               |   2 +
 libsepol/src/module_to_cil.c                  |   7 +-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-constraint-to-cil/single-name.conf   |  34 +++
 libsepol/tests/test-constraint-to-cil.c       | 229 ++++++++++++++++++
 libsepol/tests/test-constraint-to-cil.h       |  10 +
 8 files changed, 300 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/policies/test-constraint-to-cil/single-name.conf
 create mode 100644 libsepol/tests/test-constraint-to-cil.c
 create mode 100644 libsepol/tests/test-constraint-to-cil.h

diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index 0e4db64c6b8e..32de7b07788e 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -274,7 +274,8 @@ static char *constraint_expr_to_str(struct policydb *pdb,
 						goto exit;
 					}
 				}
-				if (strchr(names, ' ')) {
+				if (strchr(names, ' ') ||
+				    is_cil_constraint_operand(names)) {
 					new_val = create_str("(%s %s (%s))", op,
 							     attr1, names);
 				} else {
diff --git a/libsepol/src/kernel_to_common.c b/libsepol/src/kernel_to_common.c
index 0121dd17b446..0f93169dbeaf 100644
--- a/libsepol/src/kernel_to_common.c
+++ b/libsepol/src/kernel_to_common.c
@@ -842,3 +842,19 @@ int check_for_supported_policy(struct policydb *pdb)
 
 	return 0;
 }
+
+/* Bare, CIL takes these words as operands; only in a list are they names */
+int is_cil_constraint_operand(const char *name)
+{
+	static const char *const operands[] = { "u1", "u2", "u3", "r1", "r2",
+						"r3", "t1", "t2", "t3", "l1",
+						"l2", "h1", "h2" };
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(operands); i++) {
+		if (strcmp(name, operands[i]) == 0)
+			return 1;
+	}
+
+	return 0;
+}
diff --git a/libsepol/src/kernel_to_common.h b/libsepol/src/kernel_to_common.h
index 30c13eff0bb8..2811fbb7c759 100644
--- a/libsepol/src/kernel_to_common.h
+++ b/libsepol/src/kernel_to_common.h
@@ -94,3 +94,5 @@ int sort_ocontexts(struct policydb *pdb, int keep_range_order);
 int netif_data_cmp(const void *a, const void *b);
 
 int check_for_supported_policy(struct policydb *pdb);
+
+int is_cil_constraint_operand(const char *name);
diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index cfcd52430a8b..63c538714383 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -1922,6 +1922,7 @@ static int constraint_expr_to_string(struct policydb *pdb,
 	char *names = NULL;
 	char **name_list = NULL;
 	unsigned int num_names = 0;
+	int use_list;
 	struct type_set *ts;
 
 	*use_mls = 0;
@@ -2093,7 +2094,9 @@ static int constraint_expr_to_string(struct policydb *pdb,
 				// length of values/oper + 2 spaces + 2 parens + null terminator
 				len = strlen(op) + strlen(attr1) +
 				      strlen(names) + 2 + 2 + 1;
-				if (num_names > 1) {
+				use_list = num_names > 1 ||
+					   is_cil_constraint_operand(names);
+				if (use_list) {
 					len += 2; // 2 more parens
 				}
 				new_val = malloc(len);
@@ -2102,7 +2105,7 @@ static int constraint_expr_to_string(struct policydb *pdb,
 					rc = -1;
 					goto exit;
 				}
-				if (num_names > 1) {
+				if (use_list) {
 					rlen = snprintf(new_val, len,
 							"(%s %s (%s))", op,
 							attr1, names);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index f1342a620c5a..9c3416696898 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -19,6 +19,7 @@
  */
 
 #include "test-cond.h"
+#include "test-constraint-to-cil.h"
 #include "test-cond-normalize.h"
 #include "test-ebitmap.h"
 #include "test-linker.h"
@@ -106,6 +107,7 @@ static bool do_tests(int interactive, int verbose)
 
 	DECLARE_SUITE(ebitmap);
 	DECLARE_SUITE(cond);
+	DECLARE_SUITE(constraint_to_cil);
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(linker_bounds);
diff --git a/libsepol/tests/policies/test-constraint-to-cil/single-name.conf b/libsepol/tests/policies/test-constraint-to-cil/single-name.conf
new file mode 100644
index 000000000000..ba25ef3eac60
--- /dev/null
+++ b/libsepol/tests/policies/test-constraint-to-cil/single-name.conf
@@ -0,0 +1,34 @@
+class process
+
+sid kernel
+
+class process { transition }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain process { transition } ( h1 dom h2 or t1 == named_type );
+mlsvalidatetrans process ( h1 dom h2 or t3 == named_type );
+')
+
+type sys_isid;
+type named_type;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types sys_isid;
+role named_role;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+gen_user(named_user,, sys_role, s0, s0 - s0:c0)
+
+constrain process { transition } ( u1 == named_user or u2 != named_user );
+constrain process { transition } ( r1 == named_role or r2 != named_role );
+constrain process { transition } ( t1 == named_type or t2 != named_type );
+
+validatetrans process ( u1 == named_user or u3 != named_user );
+validatetrans process ( r1 == named_role or r3 != named_role );
+validatetrans process ( t1 == named_type or t3 != named_type );
+
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-constraint-to-cil.c b/libsepol/tests/test-constraint-to-cil.c
new file mode 100644
index 000000000000..4b7d21cb3028
--- /dev/null
+++ b/libsepol/tests/test-constraint-to-cil.c
@@ -0,0 +1,229 @@
+#include "test-constraint-to-cil.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/kernel_to_cil.h>
+#include <sepol/module_to_cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static const char *const operands[] = { "u1", "u2", "u3", "r1", "r2",
+					"r3", "t1", "t2", "t3", "l1",
+					"l2", "h1", "h2" };
+
+int constraint_to_cil_test_init(void)
+{
+	return 0;
+}
+
+int constraint_to_cil_test_cleanup(void)
+{
+	return 0;
+}
+
+static void save_key(hashtab_key_t key,
+		     hashtab_datum_t datum __attribute__((unused)), void *args)
+{
+	*(hashtab_key_t *)args = key;
+}
+
+/*
+ * The key string is overwritten where it is, since the value-to-name tables
+ * of the policy hold the same pointer.
+ */
+static void rename_key(hashtab_t table, const char *from, const char *to)
+{
+	hashtab_datum_t datum;
+	hashtab_key_t key = NULL;
+
+	CU_ASSERT_FATAL(strlen(to) <= strlen(from));
+
+	datum = hashtab_search(table, from);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	CU_ASSERT_FATAL(hashtab_remove(table, (hashtab_key_t)from, save_key,
+				       &key) == SEPOL_OK);
+	strcpy(key, to);
+	CU_ASSERT_FATAL(hashtab_insert(table, key, datum) == SEPOL_OK);
+}
+
+/*
+ * Load the base module and give the user, the role and the type that its
+ * constraints compare with the given name. Only CIL can declare an
+ * identifier spelled like a constraint operand; the policy language used
+ * for the test policy rejects it, hence the renaming after the load.
+ */
+static void load_base(policydb_t *p, const char *name)
+{
+	if (test_load_policy(p, POLICY_BASE, mls, "test-constraint-to-cil",
+			     "single-name.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	/* A base module has no name when it is read from a binary file. */
+	free(p->name);
+	p->name = NULL;
+
+	rename_key(p->p_users.table, "named_user", name);
+	rename_key(p->p_users_scope.table, "named_user", name);
+	rename_key(p->p_roles.table, "named_role", name);
+	rename_key(p->p_roles_scope.table, "named_role", name);
+	rename_key(p->p_types.table, "named_type", name);
+	rename_key(p->p_types_scope.table, "named_type", name);
+}
+
+/* Count the comparisons whose set of names is exactly { name }. */
+static int count_name(policydb_t *p, const constraint_node_t *cons,
+		      const char *name)
+{
+	const constraint_expr_t *expr;
+	const symtab_datum_t *datum;
+	int count = 0, sym;
+
+	for (; cons; cons = cons->next) {
+		for (expr = cons->expr; expr; expr = expr->next) {
+			if (expr->expr_type != CEXPR_NAMES)
+				continue;
+
+			if (expr->attr & CEXPR_USER)
+				sym = SYM_USERS;
+			else if (expr->attr & CEXPR_ROLE)
+				sym = SYM_ROLES;
+			else
+				sym = SYM_TYPES;
+			datum = hashtab_search(p->symtab[sym].table, name);
+			CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+
+			if (ebitmap_cardinality(&expr->names) == 1 &&
+			    ebitmap_get_bit(&expr->names, datum->value - 1))
+				count++;
+		}
+	}
+
+	return count;
+}
+
+/*
+ * Compile the written CIL again. A name such as t2 that is not in a list is
+ * taken for the operand, and then the policy is either refused or no longer
+ * has the comparison with the name.
+ */
+static void check_cil(const char *cil, size_t len, const char *name)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	const class_datum_t *tclass;
+	int rc;
+
+	cil_db_init(&db);
+
+	rc = cil_add_file(db, "policy.cil", cil, len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	tclass = hashtab_search(sepol_db->p.p_classes.table, "process");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+	CU_ASSERT_EQUAL(count_name(&sepol_db->p, tclass->constraints, name),
+			mls ? 7 : 6);
+	CU_ASSERT_EQUAL(count_name(&sepol_db->p, tclass->validatetrans, name),
+			mls ? 7 : 6);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_kernel(const char *name)
+{
+	policydb_t basemod, expanded;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	load_base(&basemod, name);
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_cil(out, &expanded) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	check_cil(buf, len, name);
+
+	free(buf);
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+}
+
+static void test_module(const char *name)
+{
+	policydb_t basemod;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	load_base(&basemod, name);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, &basemod, 0) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	check_cil(buf, len, name);
+
+	free(buf);
+	policydb_destroy(&basemod);
+}
+
+static void test_constraint_to_cil_kernel(void)
+{
+	size_t i;
+
+	test_kernel("other_name");
+	for (i = 0; i < sizeof(operands) / sizeof(*operands); i++)
+		test_kernel(operands[i]);
+}
+
+static void test_constraint_to_cil_module(void)
+{
+	size_t i;
+
+	test_module("other_name");
+	for (i = 0; i < sizeof(operands) / sizeof(*operands); i++)
+		test_module(operands[i]);
+}
+
+int constraint_to_cil_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "constraint_to_cil_kernel",
+				test_constraint_to_cil_kernel)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "constraint_to_cil_module",
+				test_constraint_to_cil_module)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-constraint-to-cil.h b/libsepol/tests/test-constraint-to-cil.h
new file mode 100644
index 000000000000..b8b0f40e1d7b
--- /dev/null
+++ b/libsepol/tests/test-constraint-to-cil.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CONSTRAINT_TO_CIL_H__
+#define TEST_CONSTRAINT_TO_CIL_H__
+
+#include <CUnit/Basic.h>
+
+int constraint_to_cil_test_init(void);
+int constraint_to_cil_test_cleanup(void);
+int constraint_to_cil_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

