Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365418;
	b=RrhVmvck3PQTNe+g5ANEKSupVanSmTWetuIYzTuGgdJ/BOrSsqxZqvqFmlqyUpruH+dz
	 OyJfRY45ojnyck/D3sCpYD7PSySC77bMmQb9SUOn5mEqfD/l47Xsim2MzS+NpzMF1nipF
	 CsID+/g8QK4fpRtiXE9sNz7lSkW5BPx313ny5BHzuIfyegYkQv58aua+EiayL0pKtUiDg
	 o+tzDn3bXfkKFCOM3C5fMh01X2kW5vXZnvRaeOe+97aVnQoPzcu/j48LmPq3O74R5//vk
	 /iEqagVmeF5ohNt87G8t4gzCu39JnZw6IR1NQFuJhSwS1uI5BchEA32HVkkXFwXonLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
	b=KQoTrtHsedwLML4kxWCw0iMS4XEBmnGh56D20ymPJvtzWHBYQn6C4MAhRQgsD0iLB+aV
	 othtMhkAqgdXYor+EIbz4F9bTxtMbSuqURMdpfC8F9Dwun9IuCaQtxqvSYcu4GxZOiXyT
	 QhsuLSySW5t5MJsquk01bUwk5UcGUXgQD1FGV5WCHDG4jmzw8YawTggL48V4hLMajHZNP
	 Y4LRkj6W/eVBKfrQY6Xz5Yk3Rk4qj+3pnHNK4WvJqyZWRHT5DZezcQzrn1GEqAEbbo1HG
	 pNTOObGg0s3lbnL6dbinOl1SofSUFB/EX+MgTtlqEIAh1yUUcZ/jopOVZVM6b3h/xKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvFdODnV;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1047F606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1047F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvFdODnV
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b067cc4bdso150629485a.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365417; x=1797970217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=uvFdODnVbJ5WpOnKSEeALoNaGjW8rrIv02rK+dJ+K+Nko6eHvcRz+mjcvTrx0fVs4O
         x9v1EABOsmzkPK0avQnnKExi5kFJNxB4dTtePMmEYz5ougHhyJ0EwrpEir98+uA9AIhB
         vjYMkD3dU1O+1TRKVjaaeenruEFVZHd/2pINd2I3Iva7PaqC2lOleNpuWB9UkcLC4J6d
         FgoeeDQb72mHukCumluR0gPfFMhOGXD4l2IfjtpOL/ADOzVXh1Si8bv66a55soteMNnt
         Av0eM5tb0ppAR8KxJSIiMW+H295OrC/3kRVUJNkXu3A4B33vv+soZ6gGtaloKFJGxo15
         TW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365417; x=1797970217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=Fu1BRF4jiacZieb6P52Uki4tfss46ka2Az5hRAcdk4Ui4WtHHWtoRaFLLxRA+6xBet
         Jf4KcpyqPbSFJFKasz/Gc0p4CHZ+/Gg3gJqHadnMUnd32adWqDeWVXzBEB1upiNW70Up
         Bkl2DeZGFqKsEK3gLgEucmddP0hdF6aN5OuD35AWggy2gVdtaCONm6gMUIbNxH+v0SFo
         PEaPv1sxg6B+kjwev7+4GAB/QZdOQYaZPV/8eFmqPZl9QmZUaRma0iCxYDW7hrDSzPck
         IPWlgd9ubygMsohwZmrVWVdiokCp3UIT9O1z8oWYarkT5w4zzegMHQQqLDhIFC0R4mUD
         mCng==
X-Gm-Message-State: AB4q+uFMGh5VwHcPxngljvBfglVUStXNBib3lhJnU339/z6o2GotPDoQ
	VlNi/G+W4CXpOr3ylY+i5oUxqaoBA27fApgKZlMNwsn8vl3RJXRL392cj5M5wNA/
X-Gm-Gg: AZFdTZerkwsimTIwETpVoTqcHQS6Ay/DbMaG78nCaNH6UkPlfgJ6qR24gogm1RVWgD/
	SUm//6J26F3yd8kCZnvIWGsgOLMYHe3lxTh86QGfur9h+g1SrMv5oj6dwlk93vCfij+U1g+p6XY
	AWEsB9XNMU28V3e3sfMwQyVU2xZ/Ui/H3oHvrDuQhqlIN4Xq5/j6kZZPlG2YkG6FW+0O27wRlHu
	Sbm4qTYtYUMYJll6h3g1NC9bHYSf0M2+PS0ogp6D/DSVGo+JcEgeHR/qu8kgMhL4J7vmB/KpAOw
	OoqmdgGTOAwoINZMHd36ynlBts+FREEj/wl7OzFr/PvLmAqvkOq1XFv7njQppdIoLhOE553u7Gk
	PFu1GM+knTKTZWGT1FUbylkMpipUx344EKkgu+rTGjfc5efsHxdq4UqxOgSwyThjmLE8E/2oihW
	eNfcw+2FW4hyhH1OKIizE93VhizFF07fW1Ogw0Y0YYmY2Kuuzm66K7hHqVs3gWdt5hYrVg0KprQ
	DIc05mCgr/y0J+GqOc798aQ0Z0YjLjFstaj4uraA08HWUfAOGLBN4AVFW0+R9dTxHpb13kYtKuR
	x9giKR0Wx4Fw+XFh7BYH8nF3W0W1nPt9nGn9RLEWGx45J9+PmrhaCxEdVu2Rnb+/yWh0UjA/fiJ
	Ooq6zsSct7Rj3P5PvWQXRL1AqBLmNKPyPEbBY32Ok0n3DP1/ItX2DIAMAGF7cvz/iMh2+4aR5+C
	lSuMjtjTgZ7p+SvFEK0Mt28HZ6Sp5ZGDMZngEZWkNLqZqOTCbdmjfq0sPMo0nYth6pdnvL
X-Received: by 2002:a05:620a:4110:b0:949:57b4:388b with SMTP id af79cd13be357-94d469a0966mr55440785a.41.1797365416929;
        Tue, 15 Dec 2026 12:10:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 36/42] libsepol: test what converted type sets without positive types allow
Date: Tue, 15 Dec 2026 15:09:31 -0500
Message-ID: <20261215200938.397364-36-stephen.smalley.work@gmail.com>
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

