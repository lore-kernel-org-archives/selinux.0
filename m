Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933666;
	b=BEO2wUks22z64z4y3q+5E9Sm0hqrojQGi0aB4Ei/Z87/NTwFNQU+7lRxwP56eDBLQelX
	 msziielTzJJ6XeMDmHPyk2klmYCSQ/h+H5X6lKwo5i8hw/91ykp8XhIJjHCOQvpICNz1x
	 O9iviUVoBhj10yisH/NzeSCzxYY38y4luILPg4qQ87ouGZoitWhwDc3DusK8J/g3VoXS7
	 EZdP9niy3I1uyfzs/Y5SBWo/dkdcIyI0Uxacl4RsBvGhAuIrYNf1Zv0aTvBs3nAbDr7oJ
	 E8kQ7hhvBNXySsK51s97jQGdmjfw+Rbzhi1aq044wsraNSiwqAPaiNQET4o2l9NkF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MHYpLDyWQLI0rJD2tO9BVe13qMY3rS7Hi80J/+XYUhY=;
	b=A+PyiW4FNf7GZPT9iBdA46JMouNWp/tNPEBolc1oq6Z6nTbT9SE0KsM34K3qqNxy7Y5o
	 uUHMEWTL9h81zbee1+WMgrAAoOD1nX6B5H92aIX4u+9CGCBeLAs2vRvv2To3XAewz9Npa
	 J4ei97d5PcD2i/waZKntdrbuamMbSqCGtF1xHpPJUiIGuILyd8mr0yVhUClz6lnoFBms3
	 KhJoChPUTFmTcTlFHA3dZIHwafurMihgkoWcczN+vsSAMZEr+/IueS0px5xw4HHFvvcyI
	 VQBgnhm2rRXdTcWr0YpidBRgtM2s55cE7ZDhS5sym6xrOQYoNmPWQQg3xw8JqMw59WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffy5Trpl;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108F8606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108F8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ffy5Trpl
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e717f7c9fso1096361cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933665; x=1797538465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHYpLDyWQLI0rJD2tO9BVe13qMY3rS7Hi80J/+XYUhY=;
        b=ffy5TrplSv9F8Msdj8vRJPe+n5RC6rU+fpaWFbBOQviFl2IydXXG4reHBZXzPZo0kc
         AdnfD4Khj92ttteCx+Qk3dNvtLyjBX76sD/p4vav6bAtwvE/+by5pMx8CB1fGlkBmjuB
         MO+Si6BAS0bX2XTCfljItYSumkxEUlkZxqOx2VQYzZj5Dvh7l7n1IQgqHHQgzQYLXklm
         EkObsuJJc/q97e+iD5MBD1IVx2fCMooPBzRD0or8jfUtZZOTqqbfbYcoYNr1aGPN0Bad
         6yEqmsnsY7YFn3Aq+rGquMr43AsYiSdH5GSXgmFxC1BTbwxsqCwESssoVI6FA+FGVVK8
         CE8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933665; x=1797538465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHYpLDyWQLI0rJD2tO9BVe13qMY3rS7Hi80J/+XYUhY=;
        b=ShwkqKHp6tqBzOVJ44DhxilQooxvA83tyQDgc2GlgBRJ2K3LQ6dpJGRJ6VCOFj3lHP
         bDFDslRhJ0RFu/3DSy4jhbMPGmjh3LMLewJYPMe8InqqvyH1Lu+BzRlRvwwbdWy/ZFJ7
         WvSrFYEEDmZStsnp7ZnkhAnj7csSTx9sAB8OCERQmXm4u62fJ+mbUaVZb1+U6RRkZyVZ
         cJmkVyj+LgQdadzjzWx7nNBhoEk0IVffcSsZjyIpgYLHfRMylifbv/RhMD2yO2p6VPQ0
         Vk/BUKxurTIiMVr04laqaHynwFyQRlXwJx/mwNEJ+F7IF3hCAMsuECYBC+5oNEKSJK6C
         7wpw==
X-Gm-Message-State: APuU4Z9B1f8PwC8wCaFljCY2ahf+STPdTflg+JbC7899kt96hhAv4P1d
	UIqMNSUTz4KfRIGfQJ1yWVgUTQbwltc8WqkMhAnbn+KVnwx+jCnKVkzYlCT0ttPu
X-Gm-Gg: AZFdTZchL7i4ce0Gzf3koLBuwFhoBZ8KcaFZxLInbRCG30JtcE+8Ote0pfi/W5F47O1
	MDmNL+KFQhQ/iu7Rj8PAu1h8pie5myEyqUUknBliMN1Xf/fv5Mwv+xzIpz2QEX0nokUtOEqwg0G
	V6GEoRJo37YcVMNNvVRjtkzWk965Ci+w2+5AWDZk4PQzA0XpVvvt/Vas50xOJEpKHeTLRTrOMXZ
	2HSvzWYfY97PxiT49hfSc38qadZzHX3sGlMOWHqsAMtNmemhOst8gVJ5gnDN1hyqSDEtmfu7Hov
	/f5pLfaXKBdavXIjoVScK45BdixKF3knw8oxCGEJn+gwZFKiUsTyDvGXPZYF7RlAAw91qaRYuZ/
	lfP0Bj4yscopyd7DTb1mR4zJJyyM5iMMnYkNTJxsKR/U+r37q5Ke3r6imEiQ8v7MA8bMRUP1fmL
	zF+GBxxxZKUuH4eFJM4+Gyg90NcH13r8040BQiVnVdW18ygpNgVwiWzH8JrKLfwJRKYN8rbYY66
	j9g0S2Tkpko8Rgb0y74TTkzyOo6Mc990thtbqC7x6+tEneoyYwfhThquYcZjblXGwTpG8n76RS7
	jl4nT9gimLl9sPCAzgHY1jL2vGXkCh/wO+9LrjOlxf/YJ2+K94WKsUIPnvrBkCbWKOQgGri5AyW
	hNk92N4NrqfcOaGDU4UNcSA6QG4hkQkFRrzrQeXtDuI2EMhCqtSXI6YgVCMqyPwgy4UsreuLoYu
	eHOlAaLqDbH/OYKmNU5Vi4DtQTooLj8quZPM3psDGmQRyo/Q==
X-Received: by 2002:ac8:5715:0:b0:55c:7f3d:260f with SMTP id d75a77b69052e-55e99218b46mr12955451cf.63.1796933664762;
        Thu, 10 Dec 2026 12:14:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm3120206d6.32.2026.12.10.12.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:14:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/4] libsepol/cil: mark sub-blocks below an abstract block as abstract
Date: Thu, 10 Dec 2026 15:14:08 -0500
Message-ID: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Mark sub-blocks below CIL_SRC_INFO and CIL_BLOCKINHERIT nodes of an
abstract block as abstract.

Every block below an abstract block is skipped by the passes after
CIL_PASS_BLKABS and must carry is_abstract so that name resolution
ignores its declarations, but cil_mark_subtree_abstract() only
followed direct CIL_BLOCK children and so missed sub-blocks placed
below a CIL_SRC_INFO node by an in-statement (since 42972f70) or a
';;* lmx' line mark. The function that sets the flag is the place to
restore this: it now also descends into CIL_SRC_INFO and
CIL_BLOCKINHERIT nodes, the only other nodes that can hold a block at
that pass (blocks are rejected in macros and optionals, tunableif
branches are copied into the parent). The CIL_BLOCKINHERIT part only
keeps the flag consistent for blocks copied into an abstract block; no
policy was found whose result depends on it, and sub-blocks added by
an 'in after' statement cannot be inherited, so they are left alone. A
new suite libsepol/tests/test-cil-blockabstract.c compiles the direct,
in-statement and line-mark forms and checks the allow rules; the last
two fail without the fix, 'make -C libsepol test' and 'make -C secilc
test' pass with it, and the secilc/test/*.cil policies that compile
give identical binaries. Behaviour change: a policy that only compiled
because a name resolved into such a sub-block is now refused, as the
direct form already is; clang-format was not available offline, so the
formatting follows .clang-format by hand, and the Signed-off-by line
is left to the person who submits the patch.

Reference: ANT-2026-I1U0Q3GZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

