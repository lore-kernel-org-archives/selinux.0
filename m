Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275874;
	b=T7H3tgeyVdrpQBezmTEMdciqmVch2yAfxjFWRhQ62oOlDFEmIaahljLg4TPHAQi8+QUZ
	 DVicWa0yScqyf204xw1bWMkzvzCe9tiCAIBp3Xc0uosHWPFonuXkWDbF1HygJkq9Zwf9L
	 N20+wvxnQajplMSz0r4nXvxIqIuEzqe2AylsX8/huQMPCLyPLdzOQg+h2YGHQlAr9VikV
	 OZ2EJmYkE2br+YsPoJaR6AFDe7RWsLTYHaWdoCDOB8iJA5+R1MnajMv7eSjdJLKOKjfQg
	 t5Ug40x5KhJ+1StFNEYJwOLT9OLsXA5cb51XUiZaVFaJSJErEnFBym4GrqYVgAYJxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
	b=AzMW3ky5TRAyN9jW49exeAWI/rXPzwE+B++uqKlAwrdpk1g/swUP0tvs8Yw6n1SPZ6dG
	 xivo4ru2E23Z0W2gpDu8bRT+YR/uZgigQZqft78vxNCXV3lmxQ8vGb6HnAMvKrtzRQXlU
	 7Lt0dR1Xcz7JgEppp52y3anXYGUhvOgtPJbyixhSs1RrAIXS8wmnanMrPnN/l4QWqVDKa
	 PizlrYUITPN7aZKkiE7iZEwfwNtVQOEc70Zyet4MTPwhonsVzAPRLKfjg9RPjD0JsoVOq
	 LxJqETMft11EDvvw5ZsaseqruWNX47SHWMnrfr73+35tR8dJIFLvhdetJViARbO1uxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k2wnA/Jc";
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADC7606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADC7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2wnA/Jc
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55eb0cae896so20115111cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275873; x=1797880673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=k2wnA/JcU0/hHX4HDLChP+iJpm5AS7P7ROaPaeWEqcETJUB5Zu1i8qrV+urKi6gocM
         +UFF24I9vIfNI3A95yOYqYgtG1Aa1wR2xy1Aqb4a2LILen3nW/SRzvAARpYeZ1kRYNfw
         SKLSj5auee6rx241cP8KShaXfhe4uH0kSRhfxW50OQfV3/V5i8OUDrvYF5Kvfcrh5iDE
         U6umGcfKQFrfHld1FdQNcnt5BM/pRHcENsp+stepedreJg27OJPDByIyLVprJP+z2K1G
         Ma4hrqsOIQ+KU5/+9Zu5FT9tzsDwP7ZPQgVUGjfYK0LXpxzVg+PmrOG7RVQNHIWhlxS8
         0FEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275873; x=1797880673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=RI0ILZ0bH4tqoJbjkI18t4ayoOQM8jXYJaGLO7FmJQKzxSp5bKHrFB4/c5a9/ZmYDj
         FFETIlspNUbEaQDZhKi/0qr7RoGCn16fQzZa99FmzOnwKSLuV4VkWw8/akfFGF8OjZG6
         ttK0lpv1ZkGDgJbzTbsp1JaK2WZlIpJ1j7zSy4CgI5mio0KSLYIa8DIObSu1mil0d4W7
         qlojRe3T3/kR8tCTSi+nClW27anL8k4QX6d5HFx6lTnv1EunynERq+/d13YBnAxz5lEs
         a7m9BIsmvFP5QOgwCufcqLrexkza9Sv7hLTp2lvixijJHywHIhogYfhyBmaIAEt8gZ5m
         Vt5w==
X-Gm-Message-State: APuU4Z90KGz9R/ObthBQrPD7bZoI1H3oU67UcGZ+JBkFNKG8SGzwQJsK
	2KOEP1breoZ2f+RHX4JSsaXAq6QpJ+bCwSNTsJHYHjsP+K7qKJCclpWMTOh7VPgs
X-Gm-Gg: AZFdTZfnPC7PrLy2wOwr3RlFyvPa7b65v1bu9YOXrOgZ3VkrJa+M1E2k6fDz2HQYJGo
	szZX9LHl+NBL1LzhfRGHasrPsGmeS7269G3YAL7gNW9RTPAqP9NzxL1BCPG+XHnnHHM7cPiq/bd
	MrTUye7bvycpoDUXLUGjX0o8+FBTeBtLrRz1Y+Oex3piCUkP0czlC3AUhh10L/Th0PpZpn6VmGB
	0ED6ydTGPjZKv2wtA7b1opAS3jrqvbDyde4Pvu92fxIhHF62Er5cfgsmF7sBB+9b1+ranxcpZo1
	N7PcpmEy8cS7pSIqG/NGBgDEQ2IBum1gufcShz/viPXHxbrBWkEglKe9o64w34C83EckzCENPO4
	wyCetlOvJQqp809J4KUbo/YKgT4t+WRshLN0fgwhxlBDOLdJHjSL/dt88hyy2FsCfLyEehWovvw
	P1XubMLcZOiHigQkvTOz7CWFO3+JgTMvVdW5JPHmBodAw3becyK4j93RSSwQgpUfxZZpIx/ZonW
	7MajNd0KTv8y3pIcOSlDtzoq3vEdqljKNVrIo7sRfrbohp6B/FSK7UdSvCEZO52UzKMHDK3mT0o
	rbo4DIYe5GzGydE2uIOfPX1Ys+VAGw1LzzGgeyky0E+qxM5LPT9ZWSklYgz5NL4o5soPjuEujCM
	zMpaBXtJOsBiRX6FrqzoCKr44w3Sj9BllCJSCqVEL8Eh8q83vj8I2jfofI8z/0MQ4UwroMFpbIK
	lpPFg87hwIdIVGoZ7Ba3VeiMnu1tVH9vDuL/J4f/vOXO4UdEdHNL6UtS57aunc7wBCrWJI
X-Received: by 2002:ac8:5fc9:0:b0:535:855e:6d15 with SMTP id d75a77b69052e-55eab5a4294mr138804361cf.30.1797275873140;
        Mon, 14 Dec 2026 11:17:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 27/33] libsepol: test what converted type sets without positive types allow
Date: Mon, 14 Dec 2026 14:16:55 -0500
Message-ID: <20261214191702.217800-27-stephen.smalley.work@gmail.com>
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

Commit a475eacfe1e6 ("libsepol: align module_to_cil type/role set
handling with expand.c") stopped cil_print_attr_strs() from writing a
type set with only excluded types as (not (N)), which CIL evaluates as
every type except N. Its tests check the CIL text that is written.

Add tests that compile the converted policy and check what it allows:
{ -x } grants nothing, { self -x } grants self only, and
{ attr -x } grants the difference. A further test checks that a
neverallow on the complemented set ~{ -x }, which is every type, still
catches a violation after the conversion; it used to become
(not (not (x))), x only.

Reference: ANT-2026-3ZF2SDOC
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../typeset-negset-comp.conf                  |  34 ++++
 .../test-module-to-cil/typeset-negset.conf    |  50 ++++++
 libsepol/tests/test-module-to-cil.c           | 152 ++++++++++++++++++
 3 files changed, 236 insertions(+)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset-negset-comp.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset-negset.conf

diff --git a/libsepol/tests/policies/test-module-to-cil/typeset-negset-comp.conf b/libsepol/tests/policies/test-module-to-cil/typeset-negset-comp.conf
new file mode 100644
index 000000000000..0d47de17b11b
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/typeset-negset-comp.conf
@@ -0,0 +1,34 @@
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
+type sys_isid;
+type other_t;
+
+type test1_src_t;
+type test1_neg_t;
+
+allow sys_isid self : process transition;
+
+## Test 1 (complement of only excluded types: the complement of the empty
+## set is every type, so the rule below violates the neverallow)
+neverallow test1_src_t ~{ -test1_neg_t } : file write;
+allow test1_src_t other_t : file write;
+
+role sys_role;
+role sys_role types { sys_isid other_t test1_src_t test1_neg_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/policies/test-module-to-cil/typeset-negset.conf b/libsepol/tests/policies/test-module-to-cil/typeset-negset.conf
new file mode 100644
index 000000000000..d2f3951d658e
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/typeset-negset.conf
@@ -0,0 +1,50 @@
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
+attribute test3_a;
+
+type sys_isid;
+type other_t;
+
+type test1_src_t;
+type test1_neg_t;
+
+type test2_src_t;
+type test2_neg_t;
+
+type test3_src_t;
+type test3_pos_t, test3_a;
+type test3_neg_t, test3_a;
+
+allow sys_isid self : process transition;
+
+## Test 1 (only excluded types: nothing to exclude from, the set is empty)
+allow test1_src_t { -test1_neg_t } : file write;
+
+## Test 2 (self and only excluded types: self only)
+allow test2_src_t { self -test2_neg_t } : file write;
+
+## Test 3 (types and excluded types: the difference)
+allow test3_src_t { test3_a -test3_neg_t } : file write;
+
+role sys_role;
+role sys_role types { sys_isid other_t };
+role sys_role types { test1_src_t test1_neg_t };
+role sys_role types { test2_src_t test2_neg_t };
+role sys_role types { test3_src_t test3_pos_t test3_neg_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-module-to-cil.c b/libsepol/tests/test-module-to-cil.c
index 6dcca373f8dd..709cd1918f7f 100644
--- a/libsepol/tests/test-module-to-cil.c
+++ b/libsepol/tests/test-module-to-cil.c
@@ -3,6 +3,7 @@
 #include "helpers.h"
 
 #include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
 #include <sepol/module_to_cil.h>
 #include <sepol/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -348,6 +349,147 @@ static void test_module_to_cil_used_requires(void)
 	free(mod_cil);
 }
 
+/* Convert a source policy to CIL the way hll/pp converts a policy module. */
+static void source_policy_to_cil(const char *policy_name, char **buf,
+				 size_t *len)
+{
+	policydb_t basemod;
+	FILE *out;
+
+	if (load_policy_quiet(&basemod, policy_name))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	/* a base module has no name, the converter gives it one */
+	free(basemod.name);
+	basemod.name = NULL;
+
+	out = open_memstream(buf, len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, &basemod, 0) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(*buf);
+
+	policydb_destroy(&basemod);
+}
+
+/* Compile CIL to a kernel policy; *pdb is only set on success. */
+static int cil_to_policy(const char *buf, size_t len, int disable_neverallow,
+			 sepol_policydb_t **pdb)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_disable_neverallow(db, disable_neverallow);
+
+	rc = cil_add_file(db, "policy.cil", buf, len);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, pdb);
+
+	cil_db_destroy(&db);
+	return rc;
+}
+
+/* Is src allowed, directly or through attributes, to write tgt files? */
+static int file_write_allowed(policydb_t *p, const char *src, const char *tgt)
+{
+	type_datum_t *stype, *ttype;
+	class_datum_t *cls;
+	perm_datum_t *perm;
+	avtab_datum_t *avd;
+	ebitmap_t *sattrs, *tattrs;
+	ebitmap_node_t *snode, *tnode;
+	avtab_key_t key;
+	unsigned int i, j;
+
+	stype = hashtab_search(p->p_types.table, src);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(p->p_types.table, tgt);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	cls = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cls);
+	perm = hashtab_search(cls->permissions.table, "write");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(perm);
+
+	sattrs = &p->type_attr_map[stype->s.value - 1];
+	tattrs = &p->type_attr_map[ttype->s.value - 1];
+	key.target_class = cls->s.value;
+	key.specified = AVTAB_ALLOWED;
+
+	ebitmap_for_each_positive_bit(sattrs, snode, i) {
+		ebitmap_for_each_positive_bit(tattrs, tnode, j) {
+			key.source_type = i + 1;
+			key.target_type = j + 1;
+			avd = avtab_search(&p->te_avtab, &key);
+			if (avd && (avd->data & (1U << (perm->s.value - 1))))
+				return 1;
+		}
+	}
+
+	return 0;
+}
+
+/*
+ * A type set with excluded types but nothing to exclude them from is empty.
+ * The CIL writer must not turn it into "every type but the excluded ones".
+ */
+static void test_module_to_cil_typeset_negset(void)
+{
+	sepol_policydb_t *pdb = NULL;
+	policydb_t *p;
+	char *buf = NULL;
+	size_t len = 0;
+
+	source_policy_to_cil("typeset-negset.conf", &buf, &len);
+
+	CU_ASSERT_FATAL(cil_to_policy(buf, len, 0, &pdb) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	/* { -test1_neg_t } */
+	CU_ASSERT(!file_write_allowed(p, "test1_src_t", "test1_neg_t"));
+	CU_ASSERT(!file_write_allowed(p, "test1_src_t", "test1_src_t"));
+	CU_ASSERT(!file_write_allowed(p, "test1_src_t", "other_t"));
+
+	/* { self -test2_neg_t } */
+	CU_ASSERT(file_write_allowed(p, "test2_src_t", "test2_src_t"));
+	CU_ASSERT(!file_write_allowed(p, "test2_src_t", "test2_neg_t"));
+	CU_ASSERT(!file_write_allowed(p, "test2_src_t", "other_t"));
+
+	/* { test3_a -test3_neg_t } */
+	CU_ASSERT(file_write_allowed(p, "test3_src_t", "test3_pos_t"));
+	CU_ASSERT(!file_write_allowed(p, "test3_src_t", "test3_neg_t"));
+	CU_ASSERT(!file_write_allowed(p, "test3_src_t", "other_t"));
+
+	sepol_policydb_free(pdb);
+	free(buf);
+}
+
+/*
+ * The complement of such an empty type set is every type, so a neverallow
+ * rule using it must still catch a violation after the conversion to CIL.
+ */
+static void test_module_to_cil_typeset_negset_comp(void)
+{
+	sepol_policydb_t *pdb = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+
+	source_policy_to_cil("typeset-negset-comp.conf", &buf, &len);
+
+	/* the policy is valid apart from the neverallow violation */
+	CU_ASSERT(cil_to_policy(buf, len, 1, &pdb) == SEPOL_OK);
+	sepol_policydb_free(pdb);
+	pdb = NULL;
+
+	CU_ASSERT(cil_to_policy(buf, len, 0, &pdb) != SEPOL_OK);
+	sepol_policydb_free(pdb);
+
+	free(buf);
+}
+
 int module_to_cil_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "module_to_cil_negset_without_positive",
@@ -376,5 +518,15 @@ int module_to_cil_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "module_to_cil_typeset_negset",
+				test_module_to_cil_typeset_negset)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "module_to_cil_typeset_negset_comp",
+				test_module_to_cil_typeset_negset_comp)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

