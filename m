Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492161;
	b=YmrwAKiUogZffq7vxiuNnwvgMkI6Y8CP4i0awQwGLSgB4L9ylDjxCp1PPW7U9JyOg98E
	 pu6R4i353GjXxTWMNJ9BK1UMaXdvGpXhl7fTvvaZNIPhSdKFSQxZtCQEfuReOEgtPigaH
	 sw0MflJZFA5x0AHutN84VZUESIasSTq5rO57fc5YGwrk4V25Mkqw69cMLc1OTtcyxsMkg
	 O3RClndusF1nXdCFKP0V32RgDdxRD81mvJkgZvCh28xqfRMvsBnF4OvvbnSQ1JCwfV0gD
	 AjQ4jmfSP8iqL+3+d341SvX9ifWjuEj/oD89H7b+9AC1XZpF943B+RTbKjRIziHixqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GYhSD8uipxf+TR5T/p8kezHGIt2irOU8V58QeNI2l5s=;
	b=IM1mqsWIy86wGKiQ27Zr1FskqK9K7d3dhlsNdd5/Z6w0dgLL4e/+feHL9wK8wyN0N0S5
	 7MyfLNboRKV8iLiKo0BXuTzyUPRrjrUDajeoeHKrw/adu0L1jDFK6E9ifnWUz4FbANN21
	 K05fVUAj0oLJtNLn5Cs6OQLGgCx5q3Q5+SUV5TB22zwetOA81Sj7sd5crOaAW+/Sch8TK
	 WJStkWYvnJCQB7LzJdrOZvvlgM5IvKKM6im6AHfBsLkwYogSdH0u96T+MWE1HhQnQcbRy
	 DmbzcXbW1AxXhVJ3TTdwsDLYaTt6wW0+M/POCmgW8EPgsjhvXS5da7AQ71JBh/QBblg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eyP48/Q7";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FE8606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FE8606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eyP48/Q7
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9528b562a48so671850185a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492160; x=1799096960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYhSD8uipxf+TR5T/p8kezHGIt2irOU8V58QeNI2l5s=;
        b=eyP48/Q7EbLhoy3ZjcypB/2ZUEYtRLKp/+VACBkR5ftED0IB2CxE9dlVIQGoGiuOZ4
         DRNAmODxGQTd39HIVvpanZOvUmioetxZBB1pXHlpncE4UyrZ6Zu9VpnEUQdBE61L3gOx
         dzUstBLd3HSgrV5mc/ioRvzeZXOeyB98JKbogTs6x7263sjU/Z7UnNCiPyTMAfkFnbzT
         N1wPlWeT3p+kayNkpVg0yIo9ATnTNzrZi7xJpief5PICknFiwAU9+vqfzBuPCUSsizG6
         w0t25bCBtmTlaGAmeEnHdq9dQcnxLoNb5oBiffruxIwLCpVSEZG4dgK5xZN53nZtKgw1
         RVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492160; x=1799096960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYhSD8uipxf+TR5T/p8kezHGIt2irOU8V58QeNI2l5s=;
        b=c89hOfFYivQ2XLdV+aVy1PxuSFRXbEI1Wr5x/OiALf6cCCIcqUyRj8B1kbS1SjXSp3
         ZMNupMoGcWwqRHd2pZfNMr4ampgKIIR5wa3hfjhHNNxqLxs5/hWH6y6wTw+fxv79Gtlm
         sV8P+pTv5zWavbHCCH2HUAZbeIv+EF5LuGLGBycopoZS9ba2xVuHRgRkRGnPh6FIglJ2
         nfJyhSOYpSDMGjsPZ89we0CsNOjE6iq1cCrEuToKjEe6lAGSM+eUpv7KKQxLsgwpGR+P
         orEcar4zo/2I8jjb8XVuN0RBR92qTC8z0mJqXq34dIHPqg18hVznJfe3cKkGDIEj+LH1
         QK1A==
X-Gm-Message-State: AB4q+uF4VAghTVD5m4P7V6XasDEQ0G7nKNGGsIRxqxd2Fy5eMIM08lyN
	tk0iiN0bmbtL8q4DmdtjHHLdKWguKeVyeVfDvRuk6ymMOvCtgBe4SyqXq2BQiOYS
X-Gm-Gg: AZFdTZcbVpnj/Sz3Q5skrT1WntxMLkKaMwDQvDvg0Ylq8xP5GcTQBSw832UqX+j2k1T
	ql4HWSsEUrYoQEUhet03rMfBk7duDkf4mBqATVVhkV2z5RWul6EI76NpFZTrNLFqYV9BBQ9LfzW
	y5cpB5HplnYhU/ept0kwL/X9NjobuOaeZa0MtOXEXERx7ttYHqsefP4sbJzLMJKbVZB7CiWhu3x
	eunEtV4xKu/E40EPJ2A059W3c2A2l6G/uNxUObfItAuzFk5mLPxdXcsH/DxQM5AUA8K5f931jS7
	G1IqRaEL85IurNgUq7O4h948hnsA5unfJVJM6BEwndFTP9zL5D/VjSwvZjVUAPq2qoa/6mtwXeB
	i67kiL2Zy5yo5DpVb90uorihd7JM1m2FxFK5/sEQAfbESQBl8xm3YgVuQsufyQGOF6p6A8Xb2VC
	3QXbRj8QvwJKxyaeOYR4Q1GD4Rd+6JxiKzjGYq2c0jXrxIkwBkanSID5odo/8pbmk1m0DXSTlgm
	wWugYqcllrdfU13/XofNyPAyltaY0hCbgVjGrAnApkya9Oi9GBKJZjpbzdItYj4eWW2ZdmDKVLZ
	PTy+Hvygv4akmYhDDBxbYTu+VgkqcCdoAzypkkxCZ3fPsFA23HhHF/ot5rp3Fw/remIR9vRRFUy
	jM2C4j94xcDAJMyyQVn2DXDukxywB1t2MOMa1tj09SuRnXzJSOEblGoWsid7YyxmDE1NNvJ1z21
	UQ+ClTvQvjET/4u7lBc8HZkx36eTy1hZr8CrYJlXt4fkM2PriFitXet6Ni6gXntNtXDEBE
X-Received: by 2002:a05:620a:468e:b0:945:f28f:ce92 with SMTP id af79cd13be357-9562b93e382mr3875376985a.40.1798492158318;
        Mon, 28 Dec 2026 13:09:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:18 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 216/423] libsepol/cil: keep the numbers of the permissions of a copied class
Date: Mon, 28 Dec 2026 16:02:47 -0500
Message-ID: <20261228210648.3758819-216-stephen.smalley.work@gmail.com>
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

A class, common or class map that is declared in a block that is
inherited, in a macro, in a tunableif or by an in-statement gives
wrong permissions for an expression with operators:

    (block template
        (blockabstract template)
        (classmap ops (view edit run))
        (classmapping ops view (file (read)))
        (classmapping ops edit (file (write)))
        (classmapping ops run (file (execute)))
        (allow t data_t (ops (or (view) (edit)))))
    (block app
        (blockinherit template))

gives

    allow t data_t:file { read write execute };

without a message.  A plain list of permissions is not affected.

cil_copy_perm() and cil_copy_class() do not copy the number of a
permission and the count of the permissions of a class, and the
expression is evaluated with these.  Copy both.

Reference: ANT-2026-GIHB0T3W
Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c |  14 ++-
 libsepol/tests/libsepol-tests.c |   2 +
 libsepol/tests/test-cil-copy.c  | 210 ++++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-copy.h  |  10 ++
 4 files changed, 230 insertions(+), 6 deletions(-)
 create mode 100644 libsepol/tests/test-cil-copy.c
 create mode 100644 libsepol/tests/test-cil-copy.h

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index 8151f5a36627..56ffe1023939 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -194,13 +194,14 @@ static int cil_copy_policycap(__attribute__((unused)) struct cil_db *db,
 	return SEPOL_OK;
 }
 
-int cil_copy_perm(__attribute__((unused)) struct cil_db *db,
-		  __attribute__((unused)) void *data, void **copy,
-		  __attribute__((unused)) symtab_t *symtab)
+int cil_copy_perm(__attribute__((unused)) struct cil_db *db, void *data,
+		  void **copy, __attribute__((unused)) symtab_t *symtab)
 {
+	struct cil_perm *orig = data;
 	struct cil_perm *new;
 
 	cil_perm_init(&new);
+	new->value = orig->value;
 	*copy = new;
 
 	return SEPOL_OK;
@@ -263,13 +264,14 @@ int cil_copy_classmapping(__attribute__((unused)) struct cil_db *db, void *data,
 	return SEPOL_OK;
 }
 
-int cil_copy_class(__attribute__((unused)) struct cil_db *db,
-		   __attribute__((unused)) void *data, void **copy,
-		   __attribute__((unused)) symtab_t *symtab)
+int cil_copy_class(__attribute__((unused)) struct cil_db *db, void *data,
+		   void **copy, __attribute__((unused)) symtab_t *symtab)
 {
+	struct cil_class *orig = data;
 	struct cil_class *new;
 
 	cil_class_init(&new);
+	new->num_perms = orig->num_perms;
 	*copy = new;
 
 	return SEPOL_OK;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 87167d4837a9..6ebd64625b08 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -50,6 +50,7 @@
 #include "test-cil-resolve-name.h"
 #include "test-cil-macro.h"
 #include "test-cil-optional.h"
+#include "test-cil-copy.h"
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
@@ -155,6 +156,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_resolve_name);
 	DECLARE_SUITE(cil_macro);
 	DECLARE_SUITE(cil_optional);
+	DECLARE_SUITE(cil_copy);
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
diff --git a/libsepol/tests/test-cil-copy.c b/libsepol/tests/test-cil-copy.c
new file mode 100644
index 000000000000..a7ab7e18a6f9
--- /dev/null
+++ b/libsepol/tests/test-cil-copy.c
@@ -0,0 +1,210 @@
+#include "test-cil-copy.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <stdint.h>
+#include <string.h>
+
+extern int mls;
+
+/* The smallest base policy the CIL compiler accepts, without any class. */
+static const char base_cil[] =
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sensitivitycategory s0 (c0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type kernel_t)\n"
+	"(roletype r kernel_t)\n"
+	"(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+	"(type data_t)\n";
+
+/* A class map and rules using it that are copied by a blockinherit. */
+static const char classmap_cil[] =
+	"(class file (read write execute))\n"
+	"(classorder (file))\n"
+	"(block template\n"
+	"    (blockabstract template)\n"
+	"    (classmap ops (view edit run))\n"
+	"    (classmapping ops view (file (read)))\n"
+	"    (classmapping ops edit (file (write)))\n"
+	"    (classmapping ops run (file (execute)))\n"
+	"    (type or_t)\n"
+	"    (type and_t)\n"
+	"    (type not_t)\n"
+	"    (type all_t)\n"
+	"    (allow or_t data_t (ops (or (view) (edit))))\n"
+	"    (allow and_t data_t (ops (and (view) (view))))\n"
+	"    (allow not_t data_t (ops (not (view))))\n"
+	"    (allow all_t data_t (ops (all))))\n"
+	"(block inherited\n"
+	"    (blockinherit template))\n";
+
+/* A class and its common that are copied out of a tunableif. */
+static const char class_cil[] =
+	"(tunable copy true)\n"
+	"(tunableif copy\n"
+	"    (true\n"
+	"        (common comm (ioctl getattr))\n"
+	"        (class file (read write execute))\n"
+	"        (classcommon file comm)))\n"
+	"(classorder (file))\n"
+	"(type or_t)\n"
+	"(type not_t)\n"
+	"(type all_t)\n"
+	"(allow or_t data_t (file (or (read) (ioctl))))\n"
+	"(allow not_t data_t (file (not (read ioctl))))\n"
+	"(allow all_t data_t (file (all)))\n";
+
+int cil_copy_test_init(void)
+{
+	return 0;
+}
+
+int cil_copy_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Compile the base policy together with the given policy. */
+static sepol_policydb_t *compile_cil(const char *policy)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "base.cil", base_cil, strlen(base_cil)) ||
+	    cil_add_file(db, "policy.cil", policy, strlen(policy)) ||
+	    cil_compile(db) || cil_build_policydb(db, &pdb)) {
+		sepol_policydb_free(pdb);
+		pdb = NULL;
+	}
+
+	cil_db_destroy(&db);
+
+	return pdb;
+}
+
+/* Return the access vector bit of a permission of class file. */
+static uint32_t file_perm(policydb_t *p, const char *name)
+{
+	class_datum_t *cls;
+	perm_datum_t *perm;
+
+	cls = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cls);
+
+	perm = hashtab_search(cls->permissions.table, name);
+	if (perm == NULL && cls->comdatum != NULL)
+		perm = hashtab_search(cls->comdatum->permissions.table, name);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(perm);
+
+	return UINT32_C(1) << (perm->s.value - 1);
+}
+
+/* Return the permissions the source type is allowed on data_t:file. */
+static uint32_t file_allowed(policydb_t *p, const char *source)
+{
+	class_datum_t *cls;
+	type_datum_t *stype, *ttype;
+	avtab_datum_t *avd;
+	avtab_key_t key;
+
+	cls = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cls);
+	stype = hashtab_search(p->p_types.table, source);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(p->p_types.table, "data_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+
+	key.source_type = stype->s.value;
+	key.target_type = ttype->s.value;
+	key.target_class = cls->s.value;
+	key.specified = AVTAB_ALLOWED;
+
+	avd = avtab_search(&p->te_avtab, &key);
+
+	return avd ? avd->data : 0;
+}
+
+/*
+ * The copy of a class map must keep the numbers of its permissions, otherwise
+ * a permission expression is evaluated with every permission on the same bit
+ * and e.g. "or" selects all permissions of the class map.
+ */
+static void test_cil_copy_classmap(void)
+{
+	sepol_policydb_t *pdb;
+	policydb_t *p;
+	uint32_t rd, wr, ex;
+
+	pdb = compile_cil(classmap_cil);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	rd = file_perm(p, "read");
+	wr = file_perm(p, "write");
+	ex = file_perm(p, "execute");
+
+	CU_ASSERT_EQUAL(file_allowed(p, "inherited.or_t"), rd | wr);
+	CU_ASSERT_EQUAL(file_allowed(p, "inherited.and_t"), rd);
+	CU_ASSERT_EQUAL(file_allowed(p, "inherited.not_t"), wr | ex);
+	CU_ASSERT_EQUAL(file_allowed(p, "inherited.all_t"), rd | wr | ex);
+
+	sepol_policydb_free(pdb);
+}
+
+/*
+ * The copy of a class must keep the numbers and the count of its permissions,
+ * which are both adjusted when the class is associated with a common.
+ */
+static void test_cil_copy_class(void)
+{
+	sepol_policydb_t *pdb;
+	policydb_t *p;
+	uint32_t io, ga, rd, wr, ex;
+
+	pdb = compile_cil(class_cil);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	io = file_perm(p, "ioctl");
+	ga = file_perm(p, "getattr");
+	rd = file_perm(p, "read");
+	wr = file_perm(p, "write");
+	ex = file_perm(p, "execute");
+
+	CU_ASSERT_EQUAL(file_allowed(p, "or_t"), io | rd);
+	CU_ASSERT_EQUAL(file_allowed(p, "not_t"), ga | wr | ex);
+	CU_ASSERT_EQUAL(file_allowed(p, "all_t"), io | ga | rd | wr | ex);
+
+	sepol_policydb_free(pdb);
+}
+
+int cil_copy_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "cil_copy_classmap", test_cil_copy_classmap)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_copy_class", test_cil_copy_class)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-copy.h b/libsepol/tests/test-cil-copy.h
new file mode 100644
index 000000000000..710dc86c4842
--- /dev/null
+++ b/libsepol/tests/test-cil-copy.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_COPY_H__
+#define TEST_CIL_COPY_H__
+
+#include <CUnit/Basic.h>
+
+int cil_copy_test_init(void);
+int cil_copy_test_cleanup(void);
+int cil_copy_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

