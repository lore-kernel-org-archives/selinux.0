Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920789;
	b=isFZl6qRnIb53S5P1vMOLuwnkcKYxI+7N2W6ZEtA2DDDdY3jwKWvM+Y4IG0U51Mva58q
	 RvqwV11Ev2ejYZvp8JG7KaTmXPdR5dzLzVPFTyLNdYaSJgYH7kuACD8ER+iYT/yhjZBVF
	 mZgoTJHFopWpfku9IF3bkE6yQcJrSzxWkvVJ44BlJbhFNZfUSw63pd6MX0klcLgG58oeH
	 BuVF8BIzj8wY8thKsJ0133KxKTeTinxSQjho9/ieXsFPNyrO9lQqbXEzL9wbLgMhTVh38
	 OOlP45R5sj9Z3gIrLbCeP3rvMatfurHcQBqDmeln4C1NlPXzWPve1v36qQuqJoGQCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOTE4IMxzJmzj1VTMd8OkJNIKQ/z5ry+FB7lBQw3NfM=;
	b=T629TGj+8CKpvJGjzAwyJzFqrkGUlcOVLfV+PQaTGS6SFOuFmVXPWOBkD1wesJDpcI54
	 YcXWHxcW07UxsXbPeI617/8xx1OZ8bu6tGGJJq9SGaO3L821crBW/VipTSB0D2Ufs2vMQ
	 QlWrVTTef4P83mOe+PZstGsFPX2q6rp83/j0CSRsf0E4r5BYyz68Ok6ct/nWJTiy+XJSF
	 j8nKtCri4sVg/Sao7Itb62hj6stTlurhPnm8RIRl9HOUirdF2HDVWyR5SBf0naNLjXIji
	 4pCtUhLfM1TvtT9eZf8eu+lkxldydl+2maQTl/7iRpUt94WMF1OeZe1I1BQXvwY9bTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfwSSQ2B;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96909606A33E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96909606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfwSSQ2B
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55bd96affd2so13745611cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920787; x=1797525587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOTE4IMxzJmzj1VTMd8OkJNIKQ/z5ry+FB7lBQw3NfM=;
        b=wfwSSQ2BQr2Dl1TnbYL4QEbUXl7sdlB8o5B2jL4fUaxksC6WbHKIlzyhfM+kts8akR
         FQh5FJo/9p6zqH5fIdIXqkOx7dPqEpXHVDyvJjzwZMvrz3FOT1AG7XF16jXoD4I2xZ/h
         3jcnuz/Knjrm7dW++56lj8kxYnvRBtWh7gx88ocwMZLAhIszCslZnC9zMsUjVO3Yubzu
         ojGpbsWCd7QzY7p6bEv3uyEhYW4VXLTVNO5NavYCPx+QbQq8uIA6i+cr9BgLDKb/Y5+6
         WtHJlJ2BlxbQ0veKYNXnxrlnCA5Pg2Rx/vz0kg2eVAt9Fg/PqL5uQloz9WZ8Z4XurU5x
         7uFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920787; x=1797525587;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOTE4IMxzJmzj1VTMd8OkJNIKQ/z5ry+FB7lBQw3NfM=;
        b=FczXtnAhDostFd4uRx2U9QkAkDeoY+wefYy6HNnH1lBgiM1GdBXM8NyobRtc0O7BKX
         qgFm4Q5pciDnZ/VYDeZUPXfKu4052a0CbssTJH78Lny0SQNdyvsTrpS6Xy/cO80aiCxe
         tI8PNJJUcFoPB1XZfd6KoiWzbOHgJ9HYw51r6CK/khu9ae+k5A6ZkECxtfWxGpYoIPZi
         V+ZT+fhJeonEq2sVdCXYNUpOuiw4LdJ5I2RxRAFDoGNrT6PPXuw7pSLtw2C20cQaC+ZE
         dWPaAMNMsnQFEV7tP4YGQ7aCGJeBbW6HiAiTr0xy2ocvg0VwRb3nHJ2eMcsWJUoTF+Wd
         /nHA==
X-Gm-Message-State: APuU4Z9Jc5QxVrscOjWLA671zX3Ex7CzCOPcBDhHbvEkN++Y2Mf8dplv
	r9PX7qfYGeaEjwmFEuAfrrrhitDV/nkwi99kehso1yr0f8W4PyN8Hr5o1+oA0pzD
X-Gm-Gg: AZFdTZfnR9A80ENtKIQeykmAtX9LWS0x1FkUZRm19zBXsC72PM2lAW3EdSGZb7V/zPx
	QxXcnqNyBN82RKvn+0q8sM+cRxCrz1VMSxl+OPuo0CVkTX3J8A3vxmNxW85OJIUAchT616YsmaD
	V6K+W3jdBbnRCvLvEZy7EJzp8GtyZbxdshVhBtk+SSAtDeUTUSJ3qD3v1itqKwGcc50YK93UJrm
	N0q1kRlJ81wX7prdBmKvATb1s3whPT97UFGWiabLg1eSyEn6YhAHpNLjoixNOe+LSuw0bODhAd3
	xTrvh8d2WXOKGKAxaVBhHleLWV576zKsYUJw6Egfr4U9wbSgxRw/N5OyPzqyioFn4tZuvp9NzSh
	q6nVgdSfjbRUFkSueiLKSAGbwN4A/meN9IEWosryjJFhVUmRdbYhU4yshfw0KVbi4ja1rmpXi61
	S5nBqaXXpBIv1uqelIdCKobvitN22NbJivOS/u4YxYLzUZuWc0asDtLo+QxpHAQ7zNfK1cT24Bi
	soQXgTbCPiozvyfbw+hcitGY6uG4bydOc/R6rW+Tr7ygqJICO3LSTQS0d6i+GzyfgMJccmUMPU/
	n226Lg59AwDp6EBjvrapV5boHVGqr8XV9zJL5yJq+uByBX0JWDz+96MyZZtgqx9eKh+5fCiWEYI
	uy66tznincQqc1KcbNLROxFkbLJdA9ZtIKp3rFEVEleqS9xjM7iV01hiGbKEqZ87DxFPlvWx55x
	VAh+CkCYvfjUo5QRDqSUMUWbdnn3ddY9ZHYj9Qdtit676q
X-Received: by 2002:ac8:5e54:0:b0:55e:5c09:34d2 with SMTP id d75a77b69052e-55e8aa86805mr51133101cf.34.1796920786822;
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:46 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 20/35] libsepol/cil: mark sub-blocks below CIL_SRC_INFO and CIL_BLOCKINHERIT nodes of an abstract block as abstract
Date: Thu, 10 Dec 2026 11:39:04 -0500
Message-ID: <20261210163920.26034-20-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Every block below an abstract block is skipped by the passes after CIL_PASS_BLKABS and must carry
is_abstract so that name resolution ignores its declarations, but cil_mark_subtree_abstract() only
followed direct CIL_BLOCK children and so missed sub-blocks placed below a CIL_SRC_INFO node by an
in-statement (since 42972f70) or a ';;* lmx' line mark. The function that sets the flag is the place to
restore this: it now also descends into CIL_SRC_INFO and CIL_BLOCKINHERIT nodes, the only other nodes that
can hold a block at that pass (blocks are rejected in macros and optionals, tunableif branches are copied
into the parent). The CIL_BLOCKINHERIT part only keeps the flag consistent for blocks copied into an
abstract block; no policy was found whose result depends on it, and sub-blocks added by an 'in after'
statement cannot be inherited, so they are left alone. A new suite libsepol/tests/test-cil-blockabstract.c
compiles the direct, in-statement and line-mark forms and checks the allow rules; the last two fail
without the fix, 'make -C libsepol test' and 'make -C secilc test' pass with it, and the secilc/test/*.cil
policies that compile give identical binaries. Behaviour change: a policy that only compiled because a
name resolved into such a sub-block is now refused, as the direct form already is; clang-format was not
available offline, so the formatting follows .clang-format by hand, and the Signed-off-by line is left to
the person who submits the patch.

Reference: ANT-2026-I1U0Q3GZ
---
 libsepol/cil/src/cil_resolve_ast.c      |  15 +-
 libsepol/tests/libsepol-tests.c         |   2 +
 libsepol/tests/test-cil-blockabstract.c | 194 ++++++++++++++++++++++++
 libsepol/tests/test-cil-blockabstract.h |  10 ++
 4 files changed, 218 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/test-cil-blockabstract.c
 create mode 100644 libsepol/tests/test-cil-blockabstract.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index a805ca176e57..beb06b0d70aa 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -2555,12 +2555,21 @@ exit:
 
 static void cil_mark_subtree_abstract(struct cil_tree_node *node)
 {
-	struct cil_block *block = node->data;
+	if (node->flavor == CIL_BLOCK) {
+		struct cil_block *block = node->data;
 
-	block->is_abstract = CIL_TRUE;
+		block->is_abstract = CIL_TRUE;
+	}
 
+	/*
+	 * A sub-block is not always a direct child of its parent block. The
+	 * contents of an in-statement and of a high-level language line mark
+	 * are below a CIL_SRC_INFO node and the contents of an inherited
+	 * block are below the CIL_BLOCKINHERIT node.
+	 */
 	for (node = node->cl_head; node; node = node->next) {
-		if (node->flavor == CIL_BLOCK) {
+		if (node->flavor == CIL_BLOCK || node->flavor == CIL_SRC_INFO ||
+		    node->flavor == CIL_BLOCKINHERIT) {
 			cil_mark_subtree_abstract(node);
 		}
 	}
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 1b70be014efe..cbf6b5b43eb5 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -27,6 +27,7 @@
 #include "test-neverallow.h"
 #include "test-kernel-to-cil.h"
 #include "test-ocontext.h"
+#include "test-cil-blockabstract.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -78,6 +79,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(neverallow);
 	DECLARE_SUITE(kernel_to_cil);
 	DECLARE_SUITE(ocontext);
+	DECLARE_SUITE(cil_blockabstract);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-blockabstract.c b/libsepol/tests/test-cil-blockabstract.c
new file mode 100644
index 000000000000..219bb8db842d
--- /dev/null
+++ b/libsepol/tests/test-cil-blockabstract.c
@@ -0,0 +1,194 @@
+#include "test-cil-blockabstract.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <string.h>
+
+extern int mls;
+
+/* kernel_t is the first type of the policy. */
+static const char base[] = "(class file (read write))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(type data_t)\n"
+			   "(roletype r data_t)\n"
+			   "(type reader_t)\n"
+			   "(roletype r reader_t)\n"
+			   "(typeattribute readers)\n"
+			   "(allow readers data_t (file (read)))\n";
+
+/* The sub-block is a direct child of the abstract block. */
+static const char child[] = "(block t\n"
+			    "  (blockabstract t)\n"
+			    "  (block sub\n"
+			    "    (type reader_t)\n"
+			    "    (block rules\n"
+			    "      (typeattributeset readers (reader_t)))))\n"
+			    "(block b\n"
+			    "  (blockinherit t.sub.rules))\n";
+
+/* The sub-block is added to the abstract block by an in-statement. */
+static const char in[] = "(block t\n"
+			 "  (blockabstract t))\n"
+			 "(in t\n"
+			 "  (block sub\n"
+			 "    (type reader_t)\n"
+			 "    (block rules\n"
+			 "      (typeattributeset readers (reader_t)))))\n"
+			 "(block b\n"
+			 "  (blockinherit t.sub.rules))\n";
+
+/* The sub-block is inside a high-level language line mark. */
+static const char linemark[] = "(block t\n"
+			       "  (blockabstract t)\n"
+			       ";;* lmx 1 sub.te\n"
+			       "  (block sub\n"
+			       "    (type reader_t)\n"
+			       "    (block rules\n"
+			       "      (typeattributeset readers (reader_t))))\n"
+			       ";;* lme\n"
+			       ")\n"
+			       "(block b\n"
+			       "  (blockinherit t.sub.rules))\n";
+
+int cil_blockabstract_test_init(void)
+{
+	return 0;
+}
+
+int cil_blockabstract_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Return the permissions of class file that source is allowed on data_t. */
+static uint32_t allowed_on_data(policydb_t *p, const char *source)
+{
+	const type_datum_t *stype, *ttype;
+	const class_datum_t *tclass;
+	const avtab_datum_t *avdatum;
+	const ebitmap_t *sattrs, *tattrs;
+	ebitmap_node_t *snode, *tnode;
+	avtab_key_t avkey;
+	unsigned int i, j;
+	uint32_t allowed = 0;
+
+	stype = hashtab_search(p->p_types.table, source);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	ttype = hashtab_search(p->p_types.table, "data_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	tclass = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	sattrs = &p->type_attr_map[stype->s.value - 1];
+	tattrs = &p->type_attr_map[ttype->s.value - 1];
+	avkey.target_class = tclass->s.value;
+	avkey.specified = AVTAB_ALLOWED;
+	ebitmap_for_each_positive_bit(sattrs, snode, i) {
+		ebitmap_for_each_positive_bit(tattrs, tnode, j) {
+			avkey.source_type = i + 1;
+			avkey.target_type = j + 1;
+			avdatum = avtab_search(&p->te_avtab, &avkey);
+			if (avdatum)
+				allowed |= avdatum->data;
+		}
+	}
+
+	return allowed;
+}
+
+/*
+ * Names are not resolved to declarations in an abstract block, so the
+ * inherited typeattributeset statement must refer to the global reader_t.
+ * If the sub-block of the abstract block is not treated as abstract as well,
+ * the statement refers to the reader_t declared in the sub-block, which is
+ * not part of the policy, and the first type of the policy ends up in the
+ * attribute instead.
+ */
+static void test_sub_block(const char *name, const char *cil)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	const class_datum_t *tclass;
+	const perm_datum_t *perm;
+	uint32_t read_perm;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, name, cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	tclass = hashtab_search(sepol_db->p.p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+	perm = hashtab_search(tclass->permissions.table, "read");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(perm);
+	read_perm = UINT32_C(1) << (perm->s.value - 1);
+
+	CU_ASSERT_EQUAL(allowed_on_data(&sepol_db->p, "reader_t"), read_perm);
+	CU_ASSERT_EQUAL(allowed_on_data(&sepol_db->p, "kernel_t"), 0);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_blockabstract_child(void)
+{
+	test_sub_block("child.cil", child);
+}
+
+static void test_cil_blockabstract_in(void)
+{
+	test_sub_block("in.cil", in);
+}
+
+static void test_cil_blockabstract_linemark(void)
+{
+	test_sub_block("linemark.cil", linemark);
+}
+
+int cil_blockabstract_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_blockabstract_child",
+				test_cil_blockabstract_child)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_blockabstract_in",
+				test_cil_blockabstract_in)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_blockabstract_linemark",
+				test_cil_blockabstract_linemark)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-blockabstract.h b/libsepol/tests/test-cil-blockabstract.h
new file mode 100644
index 000000000000..47b5216a79a9
--- /dev/null
+++ b/libsepol/tests/test-cil-blockabstract.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_BLOCKABSTRACT_H__
+#define TEST_CIL_BLOCKABSTRACT_H__
+
+#include <CUnit/Basic.h>
+
+int cil_blockabstract_test_init(void);
+int cil_blockabstract_test_cleanup(void);
+int cil_blockabstract_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

