Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276846;
	b=2bd2BREWWZ/ewWqKFZqPVQoDPF6GPGt+j+pQp1ZAgruCSwsDjvWPi1Gn5owAZwAD713j
	 4Vp1HB0rLU54THC4OIYSpYvwWSpcMjh8RHXlb0Q7ja5qf7LVbU//0YnDHS/aEH8icUAD5
	 ZGU/BGj9JTNux2H/VDvgM3I+NnDhXA32rh0dKcFG4i/sHizZt9GDtdZ98DVqboptdT5ME
	 4K5HnV09kiHTzCGITD8OjYE3vT6+RwaE0vfpO1zz2yCzeED+LP6Fkr5oQ9+V/p6HMwKZ+
	 gKnn4O8B19qiPysu+QkiI0M4a1FrcXF+v52Oray1m96AuPr912AHctMsPWkU5kaw/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
	b=dXd4IwAuBafPsNaTnI1bLpuCJDjzMg7pAqdCpIzeT8iHkDbOwaStiq1QGRFxJbW5IZPp
	 6gZv7smefx/4sAkiVFVo85UUttNFq0Mg66cpIAz8B5ZW/RF6aMlmTXBg/qjmhmJ0tOKig
	 j7WIHeU8Vs8RJoU1pq/Zad1ZTe5/+3SFDpx2dLArMcw+Oc68fSmKkZBQEHEMnRsOe0Bbl
	 70xY+xsi2FUMrHOCl6J3cEfCuAz9bHIZywzHNGngm4v4/+1sIuGLqdKb1S5Jo7z/+WeDS
	 +c+J1DmBVTcj+16Huf+Lte0OF9+C0VlzC/O/Lv2OglOoe5MmPrm0LvIlehppnsSpsaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU6FZnbR;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1DBF606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1DBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uU6FZnbR
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e31e33b00so33810631cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276845; x=1797881645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=uU6FZnbRbuoZaWwizz1/Rywn3dZyXIcB3U24qWxLXKMFWzuZVIm4ea4tsllhbniwag
         l1iNAPbl7+Ycu4pJyQnRMh/ZMvcw9GLnDrNjJLMZiom4XgBKVkXa1xRu9R1glTU/BVPw
         UFBr+pei4lg87HFxA6bLnH2Nw46oFUHC/gai8pxeFIQUI1fTs0jRIATE/UYqP1uZSlN6
         h2GFOLFlaFVcyPLBkX4CaXUlEcka1M5s3NWICtCaOYHXaDrxJLrgifs7tdwzchjSQr1y
         zx3JU/p3/059G6HT7Pv7WDpcud8SEUGSKbmC5sMnAtK9AKmPF8SqRZb7uhUdKzblgvx0
         IQ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276845; x=1797881645;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=eEZNtiuMy0Whnad6bVmGX/vxqGX3kv4LG625kP9vooYH1D1oGcYRnSlGADzWLPAD4P
         S16Rx+6ILhk3N2bumJCHhOR7yv0K3wuWoSzkcJQHBzIMUyCa3QbkbwFnkVBlNd/wU7Iy
         notIgQTpO3Ds/WY7BKJMiv5KWyhVkLAzQkz0KKSG5oiC8dwdCpZzgsjr5kz261vvsYl9
         jlM9Y3OWhBhdeydbEqP5dpYFn4xwsYmah/gMdQupB0OZXFzCka8cBmcUM5I7wYZKO05m
         vaFa5i12PPDxdhi5iNPZX7PZkMFNnzgvO/QE6fryG7ZbHQTenEyN/FvMWDp4VixZ20Yc
         f/7A==
X-Gm-Message-State: APuU4Z+zpcFrJ5GZtlP3HE/UNEHOQmnPF1d+wWq6Z180wJnoH0hoOEkw
	guFu8KDQcNL41kVjSrUWF5cZEbnzXYmKQE8iS7AGmCcGUbxMhVQaeFbY3pKAxLHY
X-Gm-Gg: AZFdTZfLhLuYgP60S8VDG3OcNZNkYsh203HnVkEzi3u5E7+4pZSx6E594/zI5aP0Vke
	etbofOKgga5rHt10rQReENnuPg6LurpZmWU3PVueLHlT7nMC8uTCMR8m2jRVN/TtYyU/xyNAVHy
	4b53Z98o6HK96kIP/0dJWm0bhp1ESLjLNK2jmVR/k+Ku0vap5P+tr79aChTuWjrcfyEkkayn2Kw
	PQK8dGKjm6uxx+pwmksSZ1FTwAVMqFqWoOEIoHahFlToSj6b2o3mf+X3pGIzUEquZmj/UQmWfnB
	L2fbUqChDCr4A1vs1aFNeBdr90tVLkGLLmiNlF8GASQYTR8CRK2GqkHKR4d9EBgN0NuKrmooBQy
	nPJEAm8x6evv7YuwbcK9LlhJ3rjt2mbPaj/TLdBxu0nIKAkZiX+EwV/GfqJe+wDs6s+cJVOxWHg
	MNeL7YnvAUegMHM1tR3b7VfeZF50H011KlI3P5qOS5KTNVNkbhQYRcdHTgeGb5DYo72zrq7U06V
	7MTDtARPX5HVuD5yvY+S45IZ33bJWGDi4BPHSp6QkgGt202JifcDwoawr7hD8gvGECGG7UlYH/W
	Gt1tASasuBpCSxl8HFZdsYIZtxNOSKdO3x+N3Zk7KljiETWjTMIGgtRpXWe8HwsP/oP5UlsqROS
	fLP7nQjrhZvKfN0PGmYXY9YVnJDNe7XiXguRmPgIt3hnIg4+gCUSb5CIdoYpNM2AXakK2RL0JTw
	XOt+sLgCKEEqPon/W8LBmZESUI4fozglR9+qsXPopEuwe6+3jYeoXNEvs5y5xApN5kzVoP
X-Received: by 2002:a05:622a:5c0b:b0:54d:8cea:50bb with SMTP id d75a77b69052e-5602ff5e247mr837391cf.66.1797276844771;
        Mon, 14 Dec 2026 11:34:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 27/33] libsepol: test what converted type sets without positive types allow
Date: Mon, 14 Dec 2026 14:32:46 -0500
Message-ID: <20261214193253.234257-27-stephen.smalley.work@gmail.com>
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

