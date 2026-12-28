Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492174;
	b=lNrMsOTAxVDa5H1Hp7NbS2i0jo57ufOjY6NUeALcBkjiIkgpRp/Mf9Ci1GHzgU524RTA
	 LMH/klt5EUU2o0Lj7p4mhOFIq/fr/FEBuEWJOeIrWBe2n1XgOJHKGxnZVMv/RiGIX+4Bo
	 oqkeRvFbhjVHvXPgiNcN6pfpiA28fyd0+BGJYbnazgIEimPcjnOv5rbJkQL5/mmldNYqq
	 Oe63Vbz2DkF7usMUY7h2krGIDp5/ia7vsiJ7NWM1N5tvqQBtzP6IQsbh57Ztt/4I/7c/h
	 1lwHafWLL9G34N8jO+Kkq0G8GZkO+huDzcUEVomOuNaC3jQDo+nGk7B2rWhl+pSrx/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uTanoz8xO8S2d/YSAKFtmSSu3HoTGNOLWtCN6osFXWM=;
	b=N6Kh55G5fSqHrUdIwEatsznPh7TyMY19StseMqjv411757pVpF+Om/Q+SHqla2gz/HQh
	 7K34/3hYb5yojNk0mWDSS0SBU8uyHCuDFvG/WdotUlnOuBZj1c/iyFhzmfH5JxjReLJ4+
	 pcR2cVcqfku8Os+HMpUQIN63h2J1FFJezLPnVuNhccFXWt20rP9A+gW4zy8cKZCsz/F52
	 IZWwdwkF07OhP5nO8zSnoIwOIUgZ5H2yPIoROwRXC6LPnJu+lHyVyBcbUKwbkZITOf5rS
	 qEl+/Ly9Dg2jWkJnzApmP0oVWctwaHKfXE1p2cRPM+7blYqMaIaaDNLyhAFog4qxhEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNMNeb+a;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487F8606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487F8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNMNeb+a
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-96409406075so169645285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492173; x=1799096973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTanoz8xO8S2d/YSAKFtmSSu3HoTGNOLWtCN6osFXWM=;
        b=YNMNeb+aF1I5NhiTxNSeAXXVfQO/5epP9cfVN0Nvicjd7ewbPATsCjB8ayKRH2S79x
         WHoGQB44VJ1PQ/OuwdmEmUeSVqiiJIvnelabcz145OfG+QdLqZHqKXm2tnPJ4v5cqKhQ
         2jYFMBZgqH+q9qzXRgKANT5JMoQksLs75WFFjuXPo/eOE3c6NdJny8bWSdC0fCBS8nw5
         +2ycdiAY/u+4Kldg4uoDht8ENb8s+Q6qA3vDUVcUo0+zHHxFffZtoJyFR6Psat3bUQGz
         hlg23aV0I0eKkw1jyJNlkkSy8mjE6kUBkknIToQQUSo6v5ELOwRsON2mvQ1t9rwCGJVV
         cprA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492173; x=1799096973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uTanoz8xO8S2d/YSAKFtmSSu3HoTGNOLWtCN6osFXWM=;
        b=sQvr9VbYURGKov6HZdOg1m4I5F3yxu/0Vnft/Fg/6EhRuniMezPPkH6ajnRohHRNgz
         tMLE9ZUGuEPmJSmGPoWBdKWMcsjzbrHMSGlrmo5KTVSuRz6Fg29Uxss9v4OZxr7/7N/G
         x/OHBQWK/m4Tv0cpCUEwwrqRHJm2C5pEOiJKojW01lDJVt6RxOSv5/Pk/+N/yPuIzQz3
         WdilUypEX8Hhk16uCwx4au2PhK+V4JN1yxDdo18dl1fgzX+XCNqf1wzSUZZEgy+am+DN
         Zl30s72EgwfQBM0oInHPkKe+kYCPWnlT35b2xf4B7A4fIfu7OKjvXcb/x1NKGdTKR5d8
         souw==
X-Gm-Message-State: AB4q+uEj5QkcP0TTsFXOPOmOL/Jh6QvyEUEj/8LKkzBO2s2WAQASCjBl
	Et+1zXgROObeAV7ZtELxAjhWR/ecrmxbN7oAQBtJNlp/xhOAi/zkUYxWVFmYbWsR
X-Gm-Gg: AZFdTZcndfnJtldZUZeNOzZX18+13dUjj/odUpA8uBswGLTBl6uKexITj3WyyAMci8m
	2UuVqzRdiPo+hPEJgVXBLJjueUcCVlUKiEXANjZixsqd8/O4IJ9lt00tyjURLH/IrPwGridK+lB
	/Z6Mvk9kigQjL1Q60H2p2i02EfkFTDeQlQIsrb05a7DtLwkCeQb0LungEiXFFC5wiudsgopEs9B
	pi8pa6Q90zobpVaISmE+t1T8jHvP1sv7YP9hXsLfYWptFL6rjGWU1qNTi7Rzo8JSExu0jsbm7Fw
	cTRHXObeLwfG6lUaXRMCLRU01BWWSVO2zqJ30FKsKulYy7dNzR16gAFUdt5vz6tiOKOEXnhXgml
	NxNPAfUs/TNHKDuuHiHBqArxbdhsJti2amljPELhr8wd6bmLBiMpxYeJ02dSjhFD9Bm8qe4s2ES
	a+pr7yj0SEkLq/MRBFv6zzQnFCBeArXhHMnY3qVwocj+DM4TwdaLZuUs+E3jlIal0swVgMohvep
	U9Yh+dvX1uzBkf0+gk6JHn07zbgNMtCTvB6fKgq4FzzC8ti+caPBgNsV1D58pJPzIoSRaHu2/tb
	k13xAVtmKvfH5sq1SbCRNeIBDtzzlTVMYinXK/Y6tIJYLzTBk/wjveZsoePVBhjvDEsM3b3ENs+
	0TTQpReiFMj601TVJxPMP+2Yl/6mteqbkeZwcHotOQWBDGgJkiAkWIbc3rJChb3lhZ6hfGX0Cci
	4xFRNacl1V/O20VCXMR8xjPngukdXLhMQL+9GAn3/RV/yiupuxOtSsb80rPqtkuzeqOdw3
X-Received: by 2002:a05:620a:17ab:b0:94a:4246:d608 with SMTP id af79cd13be357-9562a7bdd9bmr3950450985a.15.1798492173291;
        Mon, 28 Dec 2026 13:09:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 242/423] libsepol/cil: copy in, selinuxuser and selinuxuserdefault statements
Date: Mon, 28 Dec 2026 16:03:13 -0500
Message-ID: <20261228210648.3758819-242-stephen.smalley.work@gmail.com>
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

A selinuxuser statement in a block that is inherited makes the
compile fail:

    (block tmpl
        (blockabstract tmpl)
        (selinuxuser name user_u ((s0) (s0))))
    (block a
        (blockinherit tmpl))

    Failed to copy block to blockinherit at test.cil:5
    Failed to copy block contents into blockinherit

The same happens in a macro that is called, in a tunableif and in an
in-statement, and for selinuxuserdefault and in-statements, which
may be written in all or some of these.  The statements of these
containers are copied to where they take effect, and there is no
copy function for the three.

Add the functions.  An in-statement that was applied before the
blocks are inherited is left out of the copy of its block, as it has
nothing in it by then.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-DS2DZUVE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c      |  53 +++++++
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-cil-copy-stmts.c | 229 +++++++++++++++++++++++++++
 libsepol/tests/test-cil-copy-stmts.h |  10 ++
 4 files changed, 294 insertions(+)
 create mode 100644 libsepol/tests/test-cil-copy-stmts.c
 create mode 100644 libsepol/tests/test-cil-copy-stmts.h

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index e5ac42ecc93a..c7eae9ac278f 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -182,6 +182,22 @@ int cil_copy_blockinherit(__attribute__((unused)) struct cil_db *db, void *data,
 	return SEPOL_OK;
 }
 
+static int cil_copy_in(__attribute__((unused)) struct cil_db *db, void *data,
+		       void **copy, __attribute__((unused)) symtab_t *symtab)
+{
+	struct cil_in *orig = data;
+	struct cil_in *new = NULL;
+
+	cil_in_init(&new);
+
+	new->is_after = orig->is_after;
+	new->block_str = orig->block_str;
+
+	*copy = new;
+
+	return SEPOL_OK;
+}
+
 static int cil_copy_policycap(__attribute__((unused)) struct cil_db *db,
 			      __attribute__((unused)) void *data, void **copy,
 			      __attribute__((unused)) symtab_t *symtab)
@@ -489,6 +505,29 @@ int cil_copy_userprefix(__attribute__((unused)) struct cil_db *db, void *data,
 	return SEPOL_OK;
 }
 
+static int cil_copy_selinuxuser(struct cil_db *db, void *data, void **copy,
+				__attribute__((unused)) symtab_t *symtab)
+{
+	struct cil_selinuxuser *orig = data;
+	struct cil_selinuxuser *new = NULL;
+
+	cil_selinuxuser_init(&new);
+
+	new->name_str = orig->name_str;
+	new->user_str = orig->user_str;
+
+	if (orig->range_str != NULL) {
+		new->range_str = orig->range_str;
+	} else {
+		cil_levelrange_init(&new->range);
+		cil_copy_fill_levelrange(db, orig->range, new->range);
+	}
+
+	*copy = new;
+
+	return SEPOL_OK;
+}
+
 int cil_copy_role(__attribute__((unused)) struct cil_db *db,
 		  __attribute__((unused)) void *data, void **copy,
 		  __attribute__((unused)) symtab_t *symtab)
@@ -1785,6 +1824,16 @@ static int __cil_copy_node_helper(struct cil_tree_node *orig,
 	case CIL_BLOCKINHERIT:
 		copy_func = &cil_copy_blockinherit;
 		break;
+	case CIL_IN:
+		if (args->orig_dest->flavor == CIL_BLOCKINHERIT &&
+		    ((struct cil_in *)orig->data)->is_after == CIL_FALSE) {
+			/* When inheriting a block, leave out in-statements that
+			 * run before block inheritance. They were applied to
+			 * their target already and have no contents left. */
+			return SEPOL_OK;
+		}
+		copy_func = &cil_copy_in;
+		break;
 	case CIL_POLICYCAP:
 		copy_func = &cil_copy_policycap;
 		break;
@@ -1845,6 +1894,10 @@ static int __cil_copy_node_helper(struct cil_tree_node *orig,
 	case CIL_USERPREFIX:
 		copy_func = &cil_copy_userprefix;
 		break;
+	case CIL_SELINUXUSER:
+	case CIL_SELINUXUSERDEFAULT:
+		copy_func = &cil_copy_selinuxuser;
+		break;
 	case CIL_ROLE:
 		copy_func = &cil_copy_role;
 		break;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 7b381d5f093f..25d529413374 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -88,6 +88,7 @@
 #include "test-cil-template.h"
 #include "test-cil-context.h"
 #include "test-cil-cond-typerule.h"
+#include "test-cil-copy-stmts.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -207,6 +208,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_template);
 	DECLARE_SUITE(cil_context);
 	DECLARE_SUITE(cil_cond_typerule);
+	DECLARE_SUITE(cil_copy_stmts);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-copy-stmts.c b/libsepol/tests/test-cil-copy-stmts.c
new file mode 100644
index 000000000000..d8c1feefc8a5
--- /dev/null
+++ b/libsepol/tests/test-cil-copy-stmts.c
@@ -0,0 +1,229 @@
+#include "test-cil-copy-stmts.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read write))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(sensitivitycategory s0 (c0))\n"
+			   "(levelrange low_high ((s0) (s0 (c0))))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u low_high)\n"
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(allow kernel_t self (file (read)))\n"
+			   "(tunable on true)\n"
+			   "(block shared)\n";
+
+/* Three login mappings: two with an anonymous range, one with a named one. */
+#define SEUSERS                                \
+	"(selinuxuserdefault u ((s0) (s0)))\n" \
+	"(selinuxuser alice u ((s0) (s0)))\n"  \
+	"(selinuxuser bob u low_high)\n"
+
+static const char seusers_std[] = "bob:u\n"
+				  "alice:u\n"
+				  "__default__:u\n";
+
+static const char seusers_mls[] = "bob:u:s0-s0:c0\n"
+				  "alice:u:s0-s0\n"
+				  "__default__:u:s0-s0\n";
+
+int cil_copy_stmts_test_init(void)
+{
+	return 0;
+}
+
+int cil_copy_stmts_test_cleanup(void)
+{
+	return 0;
+}
+
+static cil_db_t *compile(const char *cil)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "test.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	return db;
+}
+
+/* Besides kernel_t, the policy declares the listed types and no others. */
+static void test_types(const char *cil, const char *const types[])
+{
+	cil_db_t *db = compile(cil);
+	sepol_policydb_t *sepol_db = NULL;
+	uint32_t i;
+	int rc;
+
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	for (i = 0; types[i]; i++) {
+		CU_ASSERT_PTR_NOT_NULL(
+			hashtab_search(sepol_db->p.p_types.table, types[i]));
+	}
+	CU_ASSERT_EQUAL(sepol_db->p.p_types.nprim, i + 1);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+/* The login mappings of the policy are those of SEUSERS and no others. */
+static void test_seusers(const char *cil)
+{
+	cil_db_t *db = compile(cil);
+	char *seusers = NULL;
+	size_t size;
+	int rc;
+
+	rc = cil_selinuxusers_to_string(db, &seusers, &size);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(seusers);
+	CU_ASSERT_STRING_EQUAL(seusers, mls ? seusers_mls : seusers_std);
+
+	free(seusers);
+	cil_db_destroy(&db);
+}
+
+/*
+ * An in-statement that runs before block inheritance takes effect once, at
+ * the place it was written. Whatever it put into the template is inherited
+ * along with the rest of the block.
+ */
+static void test_cil_copy_in_before_blockinherit(void)
+{
+	static const char *const types[] = { "shared.t", "a.sub.t", "b.sub.t",
+					     NULL };
+
+	test_types("(block tmpl\n"
+		   "  (blockabstract tmpl)\n"
+		   "  (block sub)\n"
+		   "  (in sub (type t))\n"
+		   "  (in shared (type t)))\n"
+		   "(block a (blockinherit tmpl))\n"
+		   "(block b (blockinherit tmpl))\n",
+		   types);
+}
+
+/* No leftover of the applied in-statement is copied into the optional. */
+static void test_cil_copy_in_before_blockinherit_optional(void)
+{
+	static const char *const types[] = { "shared.t", "a.t", NULL };
+
+	test_types("(block tmpl\n"
+		   "  (blockabstract tmpl)\n"
+		   "  (type t)\n"
+		   "  (in shared (type t)))\n"
+		   "(block a (optional o (blockinherit tmpl)))\n",
+		   types);
+}
+
+/*
+ * An in-statement that runs after block inheritance takes effect in each
+ * block inheriting the template, with the target looked up from there.
+ */
+static void test_cil_copy_in_after_blockinherit(void)
+{
+	static const char *const types[] = { "a.sub.t", "b.sub.t", NULL };
+
+	test_types("(block tmpl\n"
+		   "  (blockabstract tmpl)\n"
+		   "  (in after sub (type t)))\n"
+		   "(block a (block sub) (blockinherit tmpl))\n"
+		   "(block b (block sub) (blockinherit tmpl))\n",
+		   types);
+}
+
+/* In-statements of the branch that was not chosen have no effect. */
+static void test_cil_copy_in_tunableif(void)
+{
+	static const char *const types[] = { "shared.t1", "a.sub.t1",
+					     "a.sub.t2", NULL };
+
+	test_types("(block tmpl\n"
+		   "  (blockabstract tmpl)\n"
+		   "  (block sub))\n"
+		   "(block a (blockinherit tmpl))\n"
+		   "(tunableif on\n"
+		   "  (true\n"
+		   "    (in shared (type t1))\n"
+		   "    (in before tmpl.sub (type t1))\n"
+		   "    (in after a.sub (type t2)))\n"
+		   "  (false\n"
+		   "    (in shared (type t3))))\n",
+		   types);
+}
+
+static void test_cil_copy_selinuxuser_blockinherit(void)
+{
+	test_seusers("(block tmpl (blockabstract tmpl)\n" SEUSERS ")\n"
+		     "(block a (blockinherit tmpl))\n");
+}
+
+static void test_cil_copy_selinuxuser_macro(void)
+{
+	test_seusers("(macro m ((user usr) (levelrange r1) (levelrange r2))\n"
+		     "  (selinuxuserdefault usr r1)\n"
+		     "  (selinuxuser alice usr ((s0) (s0)))\n"
+		     "  (selinuxuser bob usr r2))\n"
+		     "(call m (u ((s0) (s0)) low_high))\n");
+}
+
+static void test_cil_copy_selinuxuser_in(void)
+{
+	test_seusers("(in shared\n" SEUSERS ")\n");
+}
+
+static void test_cil_copy_selinuxuser_tunableif(void)
+{
+	test_seusers("(tunableif on (true\n" SEUSERS "))\n");
+}
+
+#define ADD_TEST(name)                                                \
+	do {                                                          \
+		if (NULL == CU_add_test(suite, #name, test_##name)) { \
+			CU_cleanup_registry();                        \
+			return CU_get_error();                        \
+		}                                                     \
+	} while (0)
+
+int cil_copy_stmts_add_tests(CU_pSuite suite)
+{
+	ADD_TEST(cil_copy_in_before_blockinherit);
+	ADD_TEST(cil_copy_in_before_blockinherit_optional);
+	ADD_TEST(cil_copy_in_after_blockinherit);
+	ADD_TEST(cil_copy_in_tunableif);
+	ADD_TEST(cil_copy_selinuxuser_blockinherit);
+	ADD_TEST(cil_copy_selinuxuser_macro);
+	ADD_TEST(cil_copy_selinuxuser_in);
+	ADD_TEST(cil_copy_selinuxuser_tunableif);
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-copy-stmts.h b/libsepol/tests/test-cil-copy-stmts.h
new file mode 100644
index 000000000000..a4ddcef2e7d4
--- /dev/null
+++ b/libsepol/tests/test-cil-copy-stmts.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_COPY_STMTS_H__
+#define TEST_CIL_COPY_STMTS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_copy_stmts_test_init(void);
+int cil_copy_stmts_test_cleanup(void);
+int cil_copy_stmts_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

