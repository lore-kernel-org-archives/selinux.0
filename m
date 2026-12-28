Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492103;
	b=YF+TKLV9fVdXHwBKyyd6I5uI82v/2h8TQSIh50MiFt6fMtdVCKWuWFPI5T2Afz9+DdIa
	 TW//Z9Q5f/OkR6buQdEkECGg3vFqFNHO+zXSF+PrH2NU93049lXGezon1PdTWlfJgVirC
	 WCcloPg++Y/en+HGadfvA7KwcIVbz+k/Zc9bEnaADTaIK7mfOlXtYYYmR3GmPd6NeAPhg
	 z4tQHm+w5BfxBW/0OR/mN6C6jrLi6myzwEtJcS+JVsU4HG3EunfxjXBNhBJGgPpi3BovD
	 bC42EluUF5vvqZpjp97T7VG1dOiiK2f5PIXonNiky5RxLe9JLAdI3EAxxURbvDoNbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tDcruG3Osv9GMbMa/XyzFyzhqm9/ZDqAyRNz0kItOW0=;
	b=N1zITCnNeJH7J1HHso6csk4MMt/Ce6VS8gVbm2LmlWp0yXIgJ7mXjgyD3+KXLfkbA0vL
	 6242DplJtRYi8c5/vLMkQ4g/ORlc28K0X15t/avoRVlB6VkttuwpjxnumheaMng/2eKNC
	 YNEj1GhwlKqktC0FLdajvwCuWC+RKLOeWV/29nrsGszF61B1c490f+cBl5Sn5QlR9ka44
	 eVIrnEMtOmGN3g/z2WziQJIdfq4JcWMiMZ4ISXICVqOBM89UOXzATKF5Eb2CKlxQ7FBx8
	 cLQCrE+E+fph7HbZme/GZnwTRIzDtXviPENGPctA1PB3sRCZXMWOAYJBrZe/2JKMWpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5W0AJoJ;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C23606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69C23606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5W0AJoJ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94b0361b7cfso551626485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492102; x=1799096902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tDcruG3Osv9GMbMa/XyzFyzhqm9/ZDqAyRNz0kItOW0=;
        b=S5W0AJoJdoB/KtBtMrG0/DjJu7ewSKruNy8xQ021mB1frs2XZZSNQiv40BAaHq66O9
         cW2pMHgpGruDbkW7glcASHUgDDaTZWDRRvbFlNL4Qcu6mmyD9U+BcgDly78n+IbROPXE
         l+xVr8wAhBrCtdkGB+ZzWeBGS8/ocuJDqnnespFvi71tE5GCVDnspsvWrjPlucG5cMUP
         AWA3/0o264RUIdFdpbYSZOJCT/X3EOYJHP1x1wU8sckNAVSZKsEYQICxdZtiOUoZOeDL
         FGPqn3z2MshLNp7jLcn2DDOFlKI02gINQH26Od5eu6IO9db5PPkvaoXxRs7RPbM67Nrc
         md7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492102; x=1799096902;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tDcruG3Osv9GMbMa/XyzFyzhqm9/ZDqAyRNz0kItOW0=;
        b=F0dDHLEv5LCeM9ON4C8vCBamXEvloXBSWoTx0G6vigOTGScu4SMvdRFnZ+G7abUc2S
         ZwTwSEZVHkhlEDydCa3bc4zB0bNbPGIh5xOGfqzuSR9OIWk0KGh8Bu39ZPNwJbrNPUI6
         303zJTvWWZ9aS/mg5LreaOnw9oBFcj3MW/0VUoemSp/omc49hLBFt2xbGilAg8pzb76H
         NiEhsihcxXMCdpkP+eRinWqQhAGefcpQnlhdwQBuSKjnMKPoZj+593St57xCY9iR8uRe
         Pp7Eq0zqENNqDnHqgM/cwdS5xMLi4mr+N1ewd6vFTyvPZh/Pa/LmuIuxK4IStdgPuqV5
         fEaw==
X-Gm-Message-State: AB4q+uGSGXANFuc4/pFBiEomIpoY+wXOTWHHxOfsx1coOmu1mAXUSlCp
	IYe1kqaWDBrbyKgAKTpdxBOpLzfXfY7Skw1R7klrVu1F356ZsDj6f4uOibXRBJGY
X-Gm-Gg: AZFdTZdBT4Odebb0sPEUjOC4WHf9Pn3oEDIM6i4QFS1ZmOn4olLVtxYv97OzNb1h40n
	uzw8j5mz/HVaPmpkr91/pM6JgfDC+2+RyPt4ljtLohD/75I6noA3TVLJaBJTvouygHkmykoHUYC
	h60b3q9uHtXU3YZxTWh/FH8YVUmLPKLhO6ih6MxHf1dImSIzz+v13GSricwi0jy/fwvxoAKpfm+
	v4pM32Ign0CsxYm/at8yBQLRAGrTyhqtGT9h6enL8Gie0WFvk0Z8j66B66vBC8fr+FGSebvftBI
	ikB60OwgjFCicaPuM4YmzKCc4WkhjiaFPVZBFi/gJGBSsTPSPEuPKtEgEQ8HE4/rcFrCM5YhBF9
	1m/ch8u92cHzv4LCTcF9aFfMpGuRNW0hnhByJBTi9BD0iH5L2a5Wpv9RTQqbkM8x0VIrFh80+pA
	dcuov7bc/hvWgOsvSqnzmxHpfjngcib16fqC+dBcTk4cjyFkHmdW/4rsY+DERrZy8Vchyjq67lV
	mksFPA2kMeGw3QJwi194Zks6fdQ6IrCOwWbfQZL/pzGUWbUpCsFERveRtD8sA2rsa5Gu6xxdV9A
	OLC3laMw65jiOT1IhQDT5JBIywNazkmqOD1QTiBcoqkY9V9bAY4r+gbmngOwX1+laKXXigeLhad
	u3ejkwCzL4/IVU0hyDpIAgOklHrpFMlc3jR6A11CfFAmqCWmdBCXPvH4Wl+qlJmkPOQnrp0iFze
	sUFfxNKfceax9EQYYmG+u8Xem7RrBU24a+3i2+dYv1DHGE56tCvB2AnXgjEkWnQTdtN0wp
X-Received: by 2002:a05:620a:c41:b0:955:58a1:57e4 with SMTP id af79cd13be357-9562a6c5ffemr3513385385a.15.1798492102509;
        Mon, 28 Dec 2026 13:08:22 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:22 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 121/423] libsepol/cil: find a name declared by a nested macro at the outer call
Date: Mon, 28 Dec 2026 16:01:12 -0500
Message-ID: <20261228210648.3758819-121-stephen.smalley.work@gmail.com>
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

A macro that declares a type and is called from another macro can have
its rules written for another type of the same name:

    (macro m1 ((type t))
        (type a)
        (allow t a (CLASS (PERM))))
    (block A
        (type a)
        (macro m2 ((type t))
            (call m1 (t))))
    (block B
        (type b)
        (call A.m2 (b)))

gives (allow B.b A.a (CLASS (PERM))) and not the rule for B.a.  If m2
has a parameter named a, the rule is for the argument that m2 was
called with.  Nothing is said in either case.

A name that a macro declares is declared where the macro is called,
and for a nested call that is the place of the outermost call.  When
__cil_resolve_name_with_parents() finds the name in the macro, it
goes on with the parent of the call, which is the call of the outer
macro, and looks at its arguments and at the block that the outer
macro is defined in before it gets there.

Once the name was found in a macro, pass the calls further out without
looking at them.

Reference: ANT-2026-Q2J5INUX
Fixes: bccec36a7694 ("libsepo/cil: Refactor macro call resolution")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c |   8 ++
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-macro.c    | 151 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-macro.h    |  10 ++
 4 files changed, 171 insertions(+)
 create mode 100644 libsepol/tests/test-cil-macro.c
 create mode 100644 libsepol/tests/test-cil-macro.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 7e7d47796a20..d0a1b76921bf 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -4790,6 +4790,7 @@ static int __cil_resolve_name_with_parents(struct cil_tree_node *node,
 {
 	int rc = SEPOL_ERR;
 	symtab_t *symtab = NULL;
+	int declared_in_macro = CIL_FALSE;
 
 	while (node != NULL && rc != SEPOL_OK) {
 		switch (node->flavor) {
@@ -4823,11 +4824,18 @@ static int __cil_resolve_name_with_parents(struct cil_tree_node *node,
 		case CIL_CALL: {
 			struct cil_call *call = node->data;
 			struct cil_macro *macro = call->macro;
+			if (declared_in_macro) {
+				/* Declared in a nested macro, so look on
+				 * the call side of the outermost call
+				 */
+				break;
+			}
 			symtab = &macro->symtab[sym_index];
 			rc = cil_symtab_get_datum(symtab, name, datum);
 			if (rc == SEPOL_OK) {
 				/* If the name was declared in the macro, just look on the call side */
 				rc = SEPOL_ERR;
+				declared_in_macro = CIL_TRUE;
 			} else {
 				rc = cil_resolve_name_call_args(
 					call, name, sym_index, datum);
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 95a79e204276..983cb3119891 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -40,6 +40,7 @@
 #include "test-cil.h"
 #include "test-cil-ast-size.h"
 #include "test-cil-resolve-name.h"
+#include "test-cil-macro.h"
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
@@ -110,6 +111,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(cil_ast_size);
 	DECLARE_SUITE(cil_resolve_name);
+	DECLARE_SUITE(cil_macro);
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
diff --git a/libsepol/tests/test-cil-macro.c b/libsepol/tests/test-cil-macro.c
new file mode 100644
index 000000000000..ef982b576f8c
--- /dev/null
+++ b/libsepol/tests/test-cil-macro.c
@@ -0,0 +1,151 @@
+#include "test-cil-macro.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+#include <sepol/policydb/policydb.h>
+
+#include <string.h>
+
+extern int mls;
+
+/* The statements that every policy needs */
+static const char base_policy[] =
+	"(class file (read write))"
+	"(classorder (file))"
+	"(sid kernel)"
+	"(sidorder (kernel))"
+	"(sidcontext kernel (u r kernel_t ((s0) (s0))))"
+	"(sensitivity s0)"
+	"(sensitivityorder (s0))"
+	"(category c0)"
+	"(categoryorder (c0))"
+	"(sensitivitycategory s0 (c0))"
+	"(user u)"
+	"(userrole u r)"
+	"(userlevel u (s0))"
+	"(userrange u ((s0) (s0)))"
+	"(role r)"
+	"(type kernel_t)"
+	"(roletype r kernel_t)";
+
+int cil_macro_test_init(void)
+{
+	return 0;
+}
+
+int cil_macro_test_cleanup(void)
+{
+	return 0;
+}
+
+/* Compile the base policy and the given CIL statements into a policydb */
+static sepol_policydb_t *test_compile_cil(const char *policy)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base_policy, strlen(base_policy));
+	if (rc == SEPOL_OK) {
+		rc = cil_add_file(db, "test.cil", policy, strlen(policy));
+	}
+	if (rc == SEPOL_OK) {
+		rc = cil_compile(db);
+	}
+	if (rc == SEPOL_OK) {
+		rc = cil_build_policydb(db, &pdb);
+	}
+	cil_db_destroy(&db);
+
+	return rc == SEPOL_OK ? pdb : NULL;
+}
+
+/* Is there an allow rule for the class file with these two types? */
+static int test_file_allowed(policydb_t *p, const char *source,
+			     const char *target)
+{
+	type_datum_t *stype = hashtab_search(p->p_types.table, source);
+	type_datum_t *ttype = hashtab_search(p->p_types.table, target);
+	class_datum_t *tclass = hashtab_search(p->p_classes.table, "file");
+	avtab_key_t key;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	key.source_type = stype->s.value;
+	key.target_type = ttype->s.value;
+	key.target_class = tclass->s.value;
+	key.specified = AVTAB_ALLOWED;
+
+	return avtab_search(&p->te_avtab, &key) != NULL;
+}
+
+/*
+ * A name that a macro declares is declared in the namespace of the outermost
+ * call when the macro is called from another macro. The rules of the macro
+ * must use that declaration, and neither an argument of the calling macro nor
+ * a declaration in the namespace where the calling macro is defined.
+ *
+ * The macro private_keys is called from a macro in a block that declares the
+ * name (web), from a macro that has a parameter of that name (mail) and
+ * through more than one macro, with an optional in between (db).
+ */
+static void test_cil_macro_nested_decl(void)
+{
+	const char *policy = "(macro private_keys ((type domain))"
+			     "  (type keys)"
+			     "  (allow domain keys (file (read write))))"
+			     "(block authority"
+			     "  (type keys)"
+			     "  (macro client ((type domain))"
+			     "    (call private_keys (domain))))"
+			     "(block web"
+			     "  (type process)"
+			     "  (call authority.client (process)))"
+			     "(macro keys_for ((type domain) (type keys))"
+			     "  (call private_keys (domain)))"
+			     "(block mail"
+			     "  (type process)"
+			     "  (type spool)"
+			     "  (call keys_for (process spool)))"
+			     "(block registry"
+			     "  (type keys)"
+			     "  (macro client ((type domain))"
+			     "    (optional nested"
+			     "      (call authority.client (domain)))))"
+			     "(block db"
+			     "  (type process)"
+			     "  (call registry.client (process)))";
+	sepol_policydb_t *pdb;
+	policydb_t *p;
+
+	pdb = test_compile_cil(policy);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+	p = &pdb->p;
+
+	CU_ASSERT_TRUE(test_file_allowed(p, "web.process", "web.keys"));
+	CU_ASSERT_FALSE(test_file_allowed(p, "web.process", "authority.keys"));
+
+	CU_ASSERT_TRUE(test_file_allowed(p, "mail.process", "mail.keys"));
+	CU_ASSERT_FALSE(test_file_allowed(p, "mail.process", "mail.spool"));
+
+	CU_ASSERT_TRUE(test_file_allowed(p, "db.process", "db.keys"));
+	CU_ASSERT_FALSE(test_file_allowed(p, "db.process", "authority.keys"));
+	CU_ASSERT_FALSE(test_file_allowed(p, "db.process", "registry.keys"));
+
+	sepol_policydb_free(pdb);
+}
+
+int cil_macro_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_macro_nested_decl",
+				test_cil_macro_nested_decl)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-macro.h b/libsepol/tests/test-cil-macro.h
new file mode 100644
index 000000000000..b81498590270
--- /dev/null
+++ b/libsepol/tests/test-cil-macro.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_MACRO_H__
+#define TEST_CIL_MACRO_H__
+
+#include <CUnit/Basic.h>
+
+int cil_macro_test_init(void);
+int cil_macro_test_cleanup(void);
+int cil_macro_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

