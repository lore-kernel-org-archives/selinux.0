Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437747;
	b=iugrHNkf0YvdxUEOaiwPEnRBollKmUlpqxfcsykk97JZ98Cc1XM0yHsja5eCTweH0KDJ
	 D/1RQkqz3IAfMDyCx/oW50MDA0DCyo2d4LP+WtyjIucbptcdW7lddeFrgBjv8+HRl5uop
	 d+ziDDJPzXItYhMZR7DdLRiq8IfFCWzsfIdiuLzN2/XXPyO+cyQ4NdpsKOE1Ez0lI3gsI
	 evrbhUYN4R8CuDrrStVU981h+bT8NDGFMgQhET08DBYejYlBmh7DDu8rmTEiccQpIZhgC
	 Plk2UVV/9S84l+Zml+4/rZjk/+LJuAdEAE63odQocAu5Vn9iVrIqqnR7HRPFH2EWkbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
	b=WDyMrXpV+ku3UCcDDoyUn9wVUzUpjHiXFhBIBbMPgTUUEuc5LLcB0HI9Hiwi5SZH/c7G
	 ru0yNak5KfdOpfsAo1NgvLr6tmC0nSUE5mxaLZCvkmTKulPfmOz2bVt73yAKxASGdVCxj
	 1uwseENB4VM8tySJ68+GUNSjacLEV+D9WKh52AjNaYT+hCTdM6GVpBBl+ftsedvIRjvi7
	 23B/h/pKuP9QsQh1JcF1TNfnzixKAO4I+3wcqFW/MNW5qjej2+1lPa6i3QEc6hLRH52/j
	 /1H/vqscTXcxKm1f1tg6Re15XzWD4WBD/2QrHpftmjYOYuE7IeTZsizFW92HsQJs8Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UULVAUci;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9111606A331
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9111606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UULVAUci
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-560479d5bbfso3508281cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437746; x=1798042546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=UULVAUciGrhrO/UcsoOoFUpVeQpPR3B4dUJDPm+STUDDyJ8DHFw2N7JR5jVaXtSM2b
         j6NsDc+lUEDJ4crUaljXQ7tbbc+AKMEYUxjv1LJYAggTqjVUyGbCAkoWZIcU808R4fVy
         9eAZtPvavzrfyLO4LjWSGcb1F/LZfM9eeOiUULAZeTW5UoLHXHOhcHVBwOKeiB3cPFyv
         Se9ATGuE5MBXYxrq7BzYujQXLD3QIUSL2DFYShoN5FbwedvtFBFLz2bTpHF8aOoIrNXx
         CugrztkD384pIWLMN+yS/eKMQCbPq8MUDzWtlnDZMwdLzd0kPS11sUDWX7DfewpV9NMP
         929w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437746; x=1798042546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jkRDvHmIcpago4OtHeC4RdPSnE9wDN4sLBN/2DDA+Lg=;
        b=xCRxaXdOaFWC3ctcD5RZvvIL6qt8moCGtRqRxonopgxNKILOWHrtWrGMk/BJw4MKgK
         LIrmli9ORqUDUrxpwPqGAKLhVXr2xwbV/9bmjjpNNCmo4KerX/XIseQywT6Z4tkTqBFS
         XGOJxqQEdUHrmpEwYZ/KslMDYl1ibLtNlkCPv/jint5IxbwXe+nbCgdeULHJxt4AxhmH
         iNCREhOXOIN507/4T9PqY8Ke69W2GZHdjxVkyBzi89ua9u+ApQiZpSjvqsdjR5qzEhRA
         JTTa+7SgS5UZXgF8IsrLrmyL40Hbk9AB6nwgPkNGr+Af+DqawztAotEcpFyp36Tw3ruy
         oZnA==
X-Gm-Message-State: AB4q+uHuXu8NaKYSwztHPw8XD/Nb2UI93Ucqr6/ZAOgTdqCUPzvKR3al
	2VcrZD75JthLt7qANUFVH6Xyyc670GbuNRapJiKgwOU1nL3jp+miFW0iRVCZUJDX
X-Gm-Gg: AZFdTZf0bzCc6ZZsMAGyxnz0h9OgdB4VjgWySgYxfnpNr6WCCv/cvYzHtsbLpD8fZsI
	/dzBpRxGVeqIt3eyYi/0kZn1VoPyj+ft3hESDCmx9aAEnDQRRW+DO174sxVdBBZahKWv9VcHS/l
	EBWqMBKA61hIsyHN1f3CHSE0IpoXbP6A0i4Bx3EZdRydsUAttVXbwXY9nbjMSSnMvH+WkelqHyN
	EPOq/AMxvcC6E0GNu25vW7c/8om2f84DMn1arNpChyckJkGs2gk8na5wH8ytYar+n7tEiiWkGDe
	EQf61uCkjaPqaMDeHr6+osBFtwQyIJDNv4cZjIXhCL7NBJU4SY39sZIXICvsi8dmLqdsNoy84kt
	mkcRsKHHCoyf0a2m/rrRJkjD8OHbeFU6d1JURBfLXh+U+6ghG3vFw+mobd/jZe5cvWn6YYYM6M8
	6/tpu223QjCGQeBe10kpBFQaUFZPfWIZ6jrDWYp5fw7hYF2KGdmxhIGbsDhG1nQCXZD4gldTSZT
	SpJJLKsh2lWA0Ina6g6O4VGgylqeSnUB9KGIKJircCiTfHn1gnbwski4U+5s6Js+zVrtmQb59Qg
	PXoP5YMHLOeqsyO+6qN1VlJuZcx3wpvX+SZxVaqr2YyRW0+vV4tfvMjHFe/EWy9naUv4jrBq9wk
	7i9VsQn4uw1RHVnAZnR7gT+68zpkUnlrI+YJQi3V+W1hhLwF7GHpmglQciaV/+sraf1bjgy2Mi4
	sMQ2Jo1389LV7g8KTjXKRhujvm8K6GgPPlQzXJ3iOralmuOeoVX/8PjPnWGR7yEfebt0WK
X-Received: by 2002:ac8:5f4b:0:b0:55e:af3a:ff59 with SMTP id d75a77b69052e-5603fdf0da4mr44516231cf.39.1797437745681;
        Wed, 16 Dec 2026 08:15:45 -0800 (PST)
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
Subject: [PATCH v4 29/34] libsepol: test what converted type sets without positive types allow
Date: Wed, 16 Dec 2026 11:15:04 -0500
Message-ID: <20261216161510.920406-29-stephen.smalley.work@gmail.com>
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

