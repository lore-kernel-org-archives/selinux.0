Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492092;
	b=vbbT5NXqV9BGnwEDt3Sw4qOiejkpGBrBftQylEKzJSUYrvRddK8rTf9ItYAeHU8DgBOu
	 2vy0ArDCXiqJUTf6PWG5qV2ET4JMzz7G9Fw8WCN3aZDh7x0Cb5B1ZQXv4Bs5zjAhkloqi
	 lSpopYcFAyyJ6WOn+Vsl9H1YLGRrxfkyuiTgTDI6r2XO3ZOYxk9BE01gmYkvbKrgg3pDI
	 S2owGMUE2EssZJjsZ5kbz/E/StSPb7oEUaNa+HvO6uGo2lYLbnkwNj5/9rhZZeTxd1Mx6
	 A1kuWtaeGJBKIbqvtt7RlwILuvQXyOWWwvaqvpNnhfyUK2CgWsP2S5Ipz5cqbouGKmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3opW5Qd9fmN5ODuIvduzfUD7736BoEV6zdpkhXxeRI4=;
	b=nBd2X9Hg/jbYRv+31xcfhODPqO4upotYqotahYcYisBH2+7QxL86KMWMjRhk/AgrUexu
	 f+Q5iIipzsUKu7FBoatX7jxak7cfGlqecb0OoYeqV/MOlG1pIaYa8EWHTtV3IISSDBL6g
	 mjtTL/2loVOa1wh9FlUIl9TFxSjrIBDOuiLkIptXNfmOL+AAsn7sQuD2Om5O4/Hd3kWPL
	 5MLCatJRVLJH7PNxVZ+EB/b1ja1apF/pxPEcCMdP34Q/7SQNJzt9RBWp61MiPs/dlGjYD
	 mHldF7d8ODLHJTugSI7KrSLzKy+VBaZX1zZOSckjyuE2UoEJaLyV8amjd5f62Fdbyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuJZgHJW;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D1E606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29D1E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuJZgHJW
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-930c0f9c1b1so779978885a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492091; x=1799096891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3opW5Qd9fmN5ODuIvduzfUD7736BoEV6zdpkhXxeRI4=;
        b=KuJZgHJWX5HoofIhtmHWc0syXzKFu2tje2peNJKDNYLXlu0nPUI+XXWhW3cQzXSLrW
         780vlVN4ptkksBOlvVhuJvEtTMVZZACfenpNkvapP4dpP62cJr7FVKhP2rJGBhUwR6gK
         wP0lnlESiwWqQ8It2DeJuVecrPaicW9FyN/9+6CNv/ThRAdQ2Artv+HduR/kxlpynGF+
         5dGZtDY+OJBk66LAs16NdsoBFvj9trwNl9G94oTrukDLzAdaUJ2grN/lTodt2DQesalE
         UdyrgyLkm78VUoNGNvd+fVd55+1PsjM8NDdwzDnISbFTHGsPYZlsN6+DciqGckW0M07S
         yltA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492091; x=1799096891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3opW5Qd9fmN5ODuIvduzfUD7736BoEV6zdpkhXxeRI4=;
        b=cLGEfbRvPuCIIhN63CHYlBmRZvaCF0dAvylyoV4lPcICScqf7G1XXEULh3fn0JzdVg
         jsTI4oPsIyVTYawlHgFTeK7Dl7be0NaLOym5ll+Dl/zC8HVfN3yuwVPikUXgJHwimZHk
         R2n+2DMDGg1LS+RtFIMsOZwlxLGjJXQRJiYupNDEpy51V7TGhoTlfp5OzP7lv3sw3mDA
         5y3J0FDyD0TI3GL9dlurK1VdVvxejd9gRRptxsn26VA+HuP9EqLavzth9uLZiHCen5Y0
         D3Ck21nuwX2ANo6GQ052SoQZzMyih/N5yyctK+1f/FlusV93x9tE+oTocbZWwPzvsD/o
         9tDA==
X-Gm-Message-State: AB4q+uFHg6gVHrxU0tYTs/loCovcyrEhyMuG8OYsjt1gaYXzAPn0Z6tX
	1Aimqz5DiPM5u2kNo4GMWL/cYPFWemhnAJx9clq7NUN8W5nkHCR8qQ53www509tl
X-Gm-Gg: AZFdTZc9sPamBneCkQkz2KIu+QTSIFrq7T7SKlyDRBxY9cdEDyZlB/MZiAaYSAMSSab
	O01m5f3+Cr7xuvqyo6DACMXx79EjjDwesCOkQP6A2r7tlKJRiUddACVU2hVxcaY1/HMUDlbJZH8
	gxoQllmQgvfW1ggMQ3tBdIshutr7vy1A0ERvr4sD0Lr2vHAqkn1pS0zG5WyLcXPvW5rqsYGmBv0
	f91vQJZR2l+hI0Bejvhv2qhdzjWurhqPLQyUZ6dp5UFKA60QU994DjvvUGSjG8ZF1WB6qTCmLyR
	h/gQwrpmaXqojI3PsLw/6IoCjMnrjPEvgPfugqtQaCaE47KJsBQMrHlu1UivoECjabbRBOe0o3r
	ZznF/J108p1/Sm8HBGprNJXBrlUxvpBG47e19v27X/t7HfUjsYIi2HAhSdUeBb+eXWgeKkJ/8F6
	oAMfKwFbM2u9ylTqTe1uFDEMGTU/06edlvhOh4Uh5FPdgKq1mbgmQUSOQ4cq9oDidpQkibyRLHY
	u/zxD0lLGCst96+112T4UjbHDRnTLhEfVp5JPyFvLjZE17/HbPQ9pZjGj5Qga7LheXNo9R7AMkz
	/UxeiR5NVzlN4HL0Ppz8b08AmeFmt5T0sVyZ4hAbtvYBYupo5hnQCgpSaWchoJNLMV2ajh9cNT8
	1683JUXtZJc+uOGE1OR338S8bqCoDPq0qgKDKA3q1GDyrzuHWqjhIyvs5F1hIHw9BjssVJgh1l6
	SEMjB20wDWEph1L1StbwqI2pHGSZi0jqq/rcTYwLuIq77KJz7EsUvAKgSTuXyrnjQOYsmR
X-Received: by 2002:a05:620a:46aa:b0:93f:1e3c:4a31 with SMTP id af79cd13be357-9562b5555c2mr4031313485a.61.1798492091193;
        Mon, 28 Dec 2026 13:08:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 103/423] libsepol/cil: write the true block of a booleanif that comes second
Date: Mon, 28 Dec 2026 16:00:54 -0500
Message-ID: <20261228210648.3758819-103-stephen.smalley.work@gmail.com>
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

The blocks of a booleanif can be written in either order.  secil2conf
expects the true block first: for

    (booleanif b2
        (false (allow t false_t (file (write))))
        (true (allow t true_t (file (write)))))

it writes

    if (b2) {
    } else {
    allow t false_t : file { write };
    }

and the rule of the true block is in no policy that is built from the
policy.conf, without a message.

Look for the two blocks by their kind.

Reference: ANT-2026-0G6IG2GJ
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    |  31 +++++---
 libsepol/tests/libsepol-tests.c  |   2 +
 libsepol/tests/test-cil-policy.c | 121 +++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-policy.h |  10 +++
 4 files changed, 155 insertions(+), 9 deletions(-)
 create mode 100644 libsepol/tests/test-cil-policy.c
 create mode 100644 libsepol/tests/test-cil-policy.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 85c010507bba..f04761b9a757 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1532,22 +1532,35 @@ static int __cil_te_rules_to_policy_helper(struct cil_tree_node *node,
 	case CIL_BOOLEANIF: {
 		struct cil_booleanif *boolean = node->data;
 		struct cil_tree_node *n;
+		struct cil_tree_node *true_node = NULL;
+		struct cil_tree_node *false_node = NULL;
 		struct cil_condblock *cb;
 
+		/* The true and the false block can be in either order */
+		for (n = node->cl_head; n != NULL; n = n->next) {
+			if (n->flavor != CIL_CONDBLOCK) {
+				continue;
+			}
+			cb = n->data;
+			if (cb->flavor == CIL_CONDTRUE) {
+				true_node = n;
+			} else if (cb->flavor == CIL_CONDFALSE) {
+				false_node = n;
+			}
+		}
+
 		fprintf(args->out, "if ");
 		cil_cond_expr_to_policy(args->out, boolean->datum_expr,
 					CIL_TRUE);
 		fprintf(args->out, " {\n");
-		n = node->cl_head;
-		cb = n != NULL ? n->data : NULL;
-		if (cb && cb->flavor == CIL_CONDTRUE) {
-			cil_block_te_rules_to_policy(args->out, n, args->mls);
-			n = n->next;
-			cb = n != NULL ? n->data : NULL;
-		}
-		if (cb && cb->flavor == CIL_CONDFALSE) {
+		if (true_node != NULL) {
+			cil_block_te_rules_to_policy(args->out, true_node,
+						     args->mls);
+		}
+		if (false_node != NULL) {
 			fprintf(args->out, "} else {\n");
-			cil_block_te_rules_to_policy(args->out, n, args->mls);
+			cil_block_te_rules_to_policy(args->out, false_node,
+						     args->mls);
 		}
 		fprintf(args->out, "}\n");
 		*finished = CIL_TREE_SKIP_HEAD;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 8eb4b498cdf5..9774a47428a0 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -42,6 +42,7 @@
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 #include "test-cil-genfscon.h"
+#include "test-cil-policy.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -108,6 +109,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(cil_genfscon);
+	DECLARE_SUITE(cil_policy);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
new file mode 100644
index 000000000000..604e519560ec
--- /dev/null
+++ b/libsepol/tests/test-cil-policy.c
@@ -0,0 +1,121 @@
+#include "test-cil-policy.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+int cil_policy_test_init(void)
+{
+	return 0;
+}
+
+int cil_policy_test_cleanup(void)
+{
+	return 0;
+}
+
+static const char booleanif_order_cil[] =
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(type true_t)\n"
+	"(type false_t)\n"
+	"(roletype r t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(boolean b1 true)\n"
+	"(boolean b2 true)\n"
+	"(boolean b3 true)\n"
+	"(boolean b4 true)\n"
+	"(booleanif b1\n"
+	"    (true (allow t true_t (file (read))))\n"
+	"    (false (allow t false_t (file (read)))))\n"
+	"(booleanif b2\n"
+	"    (false (allow t false_t (file (write))))\n"
+	"    (true (allow t true_t (file (write)))))\n"
+	"(booleanif b3\n"
+	"    (false (allow t false_t (file (read write)))))\n"
+	"(booleanif b4\n"
+	"    (true (allow t true_t (file (read write)))))\n";
+
+/*
+ * The true and the false block of a booleanif can be written in either
+ * order: each goes to its side of the if statement.
+ */
+static void test_cil_policy_booleanif_block_order(void)
+{
+	static const char *const expected[] = {
+		"\nif (b1) {\n"
+		"allow t true_t : file { read };\n"
+		"} else {\n"
+		"allow t false_t : file { read };\n"
+		"}\n",
+		"\nif (b2) {\n"
+		"allow t true_t : file { write };\n"
+		"} else {\n"
+		"allow t false_t : file { write };\n"
+		"}\n",
+		"\nif (b3) {\n"
+		"} else {\n"
+		"allow t false_t : file { read write };\n"
+		"}\n",
+		"\nif (b4) {\n"
+		"allow t true_t : file { read write };\n"
+		"}\n",
+	};
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	size_t i;
+	FILE *out;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "booleanif_order.cil", booleanif_order_cil,
+			 strlen(booleanif_order_cil)) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to parse policy");
+
+	if (cil_compile(db) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to compile policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	for (i = 0; i < sizeof(expected) / sizeof(expected[0]); i++) {
+		if (strstr(buf, expected[i]) == NULL) {
+			CU_FAIL("statement missing from policy.conf");
+			fprintf(stderr, "\n<expected: '''%s'''>\n",
+				expected[i]);
+		}
+	}
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+int cil_policy_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_policy_booleanif_block_order",
+				test_cil_policy_booleanif_block_order)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-policy.h b/libsepol/tests/test-cil-policy.h
new file mode 100644
index 000000000000..5ad68dc01791
--- /dev/null
+++ b/libsepol/tests/test-cil-policy.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_POLICY_H__
+#define TEST_CIL_POLICY_H__
+
+#include <CUnit/Basic.h>
+
+int cil_policy_test_init(void);
+int cil_policy_test_cleanup(void);
+int cil_policy_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

