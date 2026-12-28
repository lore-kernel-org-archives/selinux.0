Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492134;
	b=E8laI2Gim3J+LpJ16S3w88wU1KpsnGRAAOYnmb/r7QTZUjMAm8N1yvOOZ6bWCK68NhRg
	 K7mu+bdSWJQq1nRXTCwvzOAThcw/Pvnli4bh/5E+sJR5KJaUDGODy4MaZfzHHlH1BYj4U
	 FCi9H6OEiBGSoXEGWCYEMtIV20fKG92DK5P2p8hz1dQm9Q2Ldp9W6E268aEp6i9oM1cHz
	 urSxn4DWKK/f8MRL02v8Lx6/IGT70Q4aBNGaVwEopHyLRVWTzRZNSNF9tJ9YXauw/ZcLS
	 aJ3nCrDKmKeT1we0HTQ/bOjp7By8K5Et2YiIPgPBGhDo2iGM8tbzcEz2UdHb/a0lAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHIlo8dtNoBE6BjkKcGAkhmP3+h6cK6OTqaTrH6hsok=;
	b=vNuD3D047dMkE/i3zzUo2N8ZJDyZr8WeeLG9GZPhq+hqoxyQjz7cXucjxf0VfzfDbHC3
	 v7hxaXSzCrLkTyofHlhv+xL0/ewzNN+ytZ0njTyeBElvVC158dvZTS77M7V4KcdVHA0ys
	 SFFZ2CSRcO/8js48t5upUu6H5LYTphdNX5lKS3y/BcaqtkHM8yU9sAuvMefkX3F8NEIPu
	 OlNFqHAHDTnaxWUdLG0THpea1wD8gPeCyVBefHps2NpRRP0Oov5oBWNZ/zojmqpwXwBZD
	 +8LjBbXQWBut1a/aip6+Mx6tYBU9A/tHUmIvZGJXXYbhOWC3J7YbpDrvwk2oLeOMOsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcW8ypW+;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C0F606A68E
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C0F606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcW8ypW+
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953020da262so852587785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492133; x=1799096933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHIlo8dtNoBE6BjkKcGAkhmP3+h6cK6OTqaTrH6hsok=;
        b=dcW8ypW+8l+28uO9iU+KSEfQHriwWshYBzMdyY8lX5MiYWWzJGSgCC2pG4ujGD0G2J
         lAfa94dhijZFzhv5ZBdlPCoKSDaUCDsbvHDsWn4VuDdpICOKzPRiIPAPZbE2pMaKs7Yp
         PxavM+r/QwH2Y3GcP3ANpC9K8TeuiO7KvG3QmiT4vevLvjDWYvRgv+mf8H+TxnCPDqqa
         xcCZE7CD5vKI5fFabPZz6Gw8QAvPVytJT0maBjvm9UVUNGcaKLHsPJgP8lavhdntLTuN
         JHxjEGItpsC/8yX3O5fHgrTc57m8IlwkDRRVerbEZ8eqC8ooBwRLrpJiFjHyef1ZqZD8
         CRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492133; x=1799096933;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHIlo8dtNoBE6BjkKcGAkhmP3+h6cK6OTqaTrH6hsok=;
        b=VCGaMiO/ncwn7ANkSUhp1v+JmS8NVAjULnTBDBVqi5Bu4kMQIjoaxGkHnGxUTa3/Gs
         dkSQ2/Sowx9lbkN9+c5TQ5VcRVfOFKAg45v7N8IzXpRFHR/0cmRMOl8CDdFa8PtN9gP5
         CnJ0it/cAPj8xPvIt9KlPT+68CMUoMr8Eep8Yt3Kdu57ny+u0iBiXFWD7PuQdhOG2s3D
         tFYQGVCU+cpqqW0PP6BOgiskfxudaReh4PgWt6gz7bXj9bV+PYPzAiBZhz5Rp8xHz0iO
         2xLF7753BivOpeR3Z8PdP4OzdeTLbhERBMj7cLrLArQYcxyShaUpt5ujdCK6om/64E/Q
         vKdw==
X-Gm-Message-State: AB4q+uG7ASLx1KlslqepZxoRBUh5MbqGPjtQ2c3hxLfBIs8ahPoI0fVV
	rC7PnRDZ8REsg/az8kCzWJi5KDNWfWjToAUz/b51c+jmc+MkEatRmhp98nrWCDze
X-Gm-Gg: AZFdTZdYrLW3vIT1O5SA8t26XF+93dkiiHMGEnljD/qVI7J9pJnWaSs49Pcwv9Yq6y3
	wkJY+AeH2WMLexvyGZ6op5Xh3g5NnAYE3tmPRzyTkMP/dpQ4nJdDpgvEyVbrGrWb6sEKURZZli/
	IDiczMIPDZKdr8L7Zq9kXLfeXoHRM0X8XytgEsKxsNOEiXAFZiACzEhEaiyW9OBJgwrkNoWO3q8
	8UkevwJU76gPIqKPePQxS+I/+1ZsevK1NxpUZLTBsOHn/w5GpM2NCE/mRHhq1cnvHb+h+FFVk1P
	WKtxvs7cYZSyRUfSkip3jvbdrz4xfDh5IfigI5PtJxO66pDslTflXN+lLJUkIxb4N8/uA8KhrLv
	XHB25XYFEP6G40u3c8ubZrUOvQBBSxHLDiB36zmrA8LbPhrgKLMamaV4hr7DGO4pOWrv7p7o5QS
	KJB55pjtnMoflLb/xP7J6zIDXPStaHWp2MxOz+Qx70Fj7pAOQVxil/NigCde0Zbuw0Fl7l0Gmq+
	lgt0sAvgJYggsCBmYsvvm/gSPQOIGCb2DoFP245mwZO9RSLFIsShXRAebxdhvcm3EcheAAXgUpM
	6iMBiBEG3wbJH5i7M4rMCi2lmJ2JvEZ0scHPuGmc0C783n2V76cs3pBIf3A4fnzAtKlvAjsbxbM
	j2eXn9wYa1/dzA3wQvTU5F2M0TmefboM9axvjDjZz9yzsafMeXYArdRoIYbqsrHdFFZppcJBiT1
	JzY6qw4dqMeWPTm1MfIeB6V22s4tLhtwkE1YXLgWxV5O9KFeiSMbOC753xL3bQmxyEpJ7G
X-Received: by 2002:a05:620a:45a3:b0:949:5e26:e92c with SMTP id af79cd13be357-9562ba389c9mr3871259385a.72.1798492133168;
        Mon, 28 Dec 2026 13:08:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 173/423] libsepol/cil: write one level statement per sensitivity to policy.conf
Date: Mon, 28 Dec 2026 16:02:04 -0500
Message-ID: <20261228210648.3758819-173-stephen.smalley.work@gmail.com>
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

The categories of a sensitivity can be given in several statements:

    (sensitivitycategory s0 (c0))
    (sensitivitycategory s0 (c1))

secil2conf writes a level statement for each of them,

    level s0:c0;
    level s0:c1;

and checkpolicy refuses the second one.  secilc compiles the policy,
as the binary writer merges the category sets into one level.

Collect the categories of all the statements for a sensitivity and
write them, in category order, in a single level statement.

Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Reference: ANT-2026-EAG0PO78
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    |  44 +++++++--
 libsepol/tests/libsepol-tests.c  |   2 +
 libsepol/tests/test-cil-levels.c | 162 +++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-levels.h |  10 ++
 4 files changed, 210 insertions(+), 8 deletions(-)
 create mode 100644 libsepol/tests/test-cil-levels.c
 create mode 100644 libsepol/tests/test-cil-levels.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 25f73d265b00..e1c450c151fd 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -46,6 +46,7 @@
 #include "cil_policy.h"
 #include "cil_tree.h"
 #include "cil_list.h"
+#include "cil_log.h"
 #include "cil_symtab.h"
 
 enum cil_statement_list {
@@ -973,22 +974,49 @@ static void cil_categories_to_policy(FILE *out, struct cil_list *catorder,
 	}
 }
 
-static void cil_levels_to_policy(FILE *out, struct cil_list *sensorder)
+static void cil_levels_to_policy(FILE *out, struct cil_list *sensorder,
+				 struct cil_list *catorder)
 {
-	struct cil_list_item *i1, *i2;
+	struct cil_list_item *i1, *i2, *i3;
 	struct cil_sens *sens;
+	struct cil_cats *cats, all_cats;
+	struct cil_cat *cat;
+	ebitmap_t bitmap;
 
 	cil_list_for_each(i1, sensorder) {
 		sens = i1->data;
+		/* A sensitivity may only have a single level statement */
+		ebitmap_init(&bitmap);
 		if (sens->cats_list) {
 			cil_list_for_each(i2, sens->cats_list) {
-				fprintf(out, "level %s:", sens->datum.fqn);
-				cil_cats_to_policy(out, i2->data);
-				fprintf(out, ";\n");
+				cats = i2->data;
+				cil_list_for_each(i3, cats->datum_expr) {
+					cat = i3->data;
+					if (ebitmap_set_bit(&bitmap, cat->value,
+							    1)) {
+						cil_log(CIL_ERR,
+							"Failed to set cat bit\n");
+						exit(1);
+					}
+				}
 			}
-		} else {
-			fprintf(out, "level %s;\n", sens->datum.fqn);
 		}
+		fprintf(out, "level %s", sens->datum.fqn);
+		if (!ebitmap_is_empty(&bitmap)) {
+			cil_list_init(&all_cats.datum_expr, CIL_CAT);
+			cil_list_for_each(i2, catorder) {
+				cat = i2->data;
+				if (ebitmap_get_bit(&bitmap, cat->value)) {
+					cil_list_append(all_cats.datum_expr,
+							CIL_DATUM, cat);
+				}
+			}
+			fprintf(out, ":");
+			cil_cats_to_policy(out, &all_cats);
+			cil_list_destroy(&all_cats.datum_expr, CIL_FALSE);
+		}
+		fprintf(out, ";\n");
+		ebitmap_destroy(&bitmap);
 	}
 }
 
@@ -2410,7 +2438,7 @@ int cil_gen_policy(FILE *out, struct cil_db *db)
 		cil_dominance_to_policy(out, db->sensitivityorder);
 		cil_categories_to_policy(out, db->catorder,
 					 lists[CIL_LIST_CATALIAS]);
-		cil_levels_to_policy(out, db->sensitivityorder);
+		cil_levels_to_policy(out, db->sensitivityorder, db->catorder);
 		cil_mlsconstrains_to_policy(out, db,
 					    lists[CIL_LIST_MLSCONSTRAIN]);
 		cil_validatetrans_to_policy(out, db,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 53764e948726..b69b670dda3d 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -60,6 +60,7 @@
 #include "test-cil-write-ast-in.h"
 #include "test-cil-write-ast-emptied.h"
 #include "test-cil-in-macro.h"
+#include "test-cil-levels.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -151,6 +152,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_in);
 	DECLARE_SUITE(cil_write_ast_emptied);
 	DECLARE_SUITE(cil_in_macro);
+	DECLARE_SUITE(cil_levels);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-levels.c b/libsepol/tests/test-cil-levels.c
new file mode 100644
index 000000000000..c5c64a0e4dca
--- /dev/null
+++ b/libsepol/tests/test-cil-levels.c
@@ -0,0 +1,162 @@
+#include "test-cil-levels.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+/* The categories are declared in the reverse of their categoryorder. */
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c4)\n"
+			   "(category c3)\n"
+			   "(category c2)\n"
+			   "(category c1)\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0 c1 c2 c3 c4))\n"
+			   "(categoryalias a3)\n"
+			   "(categoryaliasactual a3 c3)\n"
+			   "(categoryset middle (range c1 c3))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivity s1)\n"
+			   "(sensitivityorder (s0 s1))\n"
+			   "(sensitivityalias high)\n"
+			   "(sensitivityaliasactual high s1)\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(allow t self (file (read)))\n"
+			   "(mlsconstrain (file (read)) (dom h1 l2))\n";
+
+int cil_levels_test_init(void)
+{
+	return 0;
+}
+
+int cil_levels_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * A policy.conf may hold a single level statement for each sensitivity,
+ * however many sensitivitycategory statements give it categories. Compare
+ * everything written between the category declarations and the MLS
+ * constraints with the expected level statements, so that a surplus one is
+ * noticed as well.
+ */
+static void test_levels(const char *cil, const char *levels)
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL, *start, *end;
+	size_t len = 0;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, 1);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "levels.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	start = strstr(buf, "\nlevel ");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(start);
+	end = strstr(start, "\nmlsconstrain ");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(end);
+	*end = '\0';
+	CU_ASSERT_STRING_EQUAL(start + 1, levels);
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_levels_single(void)
+{
+	test_levels("(sensitivitycategory s0 (c0 c1 c2 c4))\n",
+		    "level s0:c0.c2,c4;\n"
+		    "level s1;");
+}
+
+/* Neighbouring categories from different statements are joined in a range. */
+static void test_cil_levels_multiple(void)
+{
+	test_levels("(sensitivitycategory s0 (c2))\n"
+		    "(sensitivitycategory s1 (c4 c2 c0))\n"
+		    "(sensitivitycategory s0 (c0))\n"
+		    "(sensitivitycategory high (c1 a3))\n"
+		    "(sensitivitycategory s0 (c4))\n"
+		    "(sensitivitycategory s0 (c1))\n",
+		    "level s0:c0.c2,c4;\n"
+		    "level s1:c0.c4;");
+}
+
+/* A category associated several times is still written only once. */
+static void test_cil_levels_overlap(void)
+{
+	test_levels("(macro assoc ((sensitivity s))\n"
+		    "  (sensitivitycategory s (middle)))\n"
+		    "(call assoc (s0))\n"
+		    "(call assoc (s0))\n"
+		    "(sensitivitycategory s0 (c3 c1 c3))\n"
+		    "(call assoc (s1))\n"
+		    "(sensitivitycategory s1 (range c2 c4))\n",
+		    "level s0:c1.c3;\n"
+		    "level s1:c1.c4;");
+}
+
+/* An expression that selects no category adds no colon and no comma. */
+static void test_cil_levels_empty(void)
+{
+	test_levels("(sensitivitycategory s0 (not (all)))\n"
+		    "(sensitivitycategory s0 (c0))\n"
+		    "(sensitivitycategory s0 (not (all)))\n"
+		    "(sensitivitycategory s0 (c2))\n"
+		    "(sensitivitycategory s1 (not (all)))\n",
+		    "level s0:c0,c2;\n"
+		    "level s1;");
+}
+
+int cil_levels_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "cil_levels_single", test_cil_levels_single)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_levels_multiple",
+				test_cil_levels_multiple)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_levels_overlap", test_cil_levels_overlap)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_levels_empty", test_cil_levels_empty)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-levels.h b/libsepol/tests/test-cil-levels.h
new file mode 100644
index 000000000000..48173216d758
--- /dev/null
+++ b/libsepol/tests/test-cil-levels.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_LEVELS_H__
+#define TEST_CIL_LEVELS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_levels_test_init(void);
+int cil_levels_test_cleanup(void);
+int cil_levels_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

