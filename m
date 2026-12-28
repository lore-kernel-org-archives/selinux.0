Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492174;
	b=M3pUoXvHNuZ+loh+uXDumLZ4DvfNhgmZ0rdiqWT85xHtQcWFvR9OC7kmMSWB0jHgiq8/
	 fypvE2kijj12ryD4yToffNt27AkTTnpFkxb4Dq9QwcMxQC42u1u+nJ8ktGRxHux/bImb+
	 vHjXueoN/AIzn46LRcKwOn7Jf1pqh0F81PUJFlnXLd7IBBWfQz0We41nL3hk4TVMyyRQl
	 0ICj0Hb/RxhqO5uDzVYJnHHuKgC6UtMatq/Y/bcMCfLDLcXWBaP6+vKFKyXgn4EPqaihy
	 +NZI4kUEmEGE47BFyb/dTNaUrpsqAJUKCtqmSOAZ/0mhcxN9vAUFh4aoJNi9wgHuIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcShv4rikkqYAL/Xoz5ILX3MQFCs+rP7H+FijfuROxg=;
	b=425x8d1pVCSA9aiIV1xjiZewSgRxhZyooyvcyObvldM+dEYfPRZD5LLpT72/R9QnLf/v
	 2HMTe9wB9sOEWnVobrDQv9UlutsykqrnpBbfkeweDdY8JXsBfVY2X6Knr2XMSC94tDRfm
	 XuoDJjgD4yzo+drTBfuDdYsKVHAHDOmef1NfMltuo60/4u86fTKKP0P9RSkx2AzyoXJWa
	 jG6X7W3Yrhf/LY+wi2zBcbJqMZvdE/iCHqLv1XfSmAtZSd1nqT9UOmuoiQAQFH0Tlezij
	 6J7leBvK2SbQjhph7ZuHaCKkf91qYiVHq3CwI15D+/OZlr6prxZ2nBV00QIuu07dVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xUJv7/xV";
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EE7606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6EE7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUJv7/xV
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95302c86c24so715312685a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492173; x=1799096973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcShv4rikkqYAL/Xoz5ILX3MQFCs+rP7H+FijfuROxg=;
        b=xUJv7/xVfdunpK4VneCn9ktDrdb8QlmD6KahF73M2nF5vJZtWu0pGfLUNitlaScRPA
         DeEO3FG3KVPd1hcf0sFZhWxc0UMNQUOkP28xKUhVZ2FOXCxuLZy8aXdjUnPIB5cPEUqH
         69zEAP/1Itz+0qnYJrDTGWHRK07ux67XhT2+hNNEXiehcY0epA8jkMp9y4UhJWGSErc9
         NnSNVzyiiNpfDOxv9iQAWJTzvC/WLl2Res6Qkn2JbzPhPU5omSPziDU6VozHtOjBWt1X
         gu3wIEJpbjxeB/iJGJZ+yYlegUDhhKtYfNyY5Nte0qZXRiVEticev8HGr1+qp/FrMIgY
         Hh8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492173; x=1799096973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcShv4rikkqYAL/Xoz5ILX3MQFCs+rP7H+FijfuROxg=;
        b=xZ7XEublvzHfevtJuV6jq+PsGFe4mEHIsPwsClXoAvP38415/IOf2GDWrQdpD9Y06b
         hd05CKFvqr9wNEceT6K6tL0OoiALIHKYJvJbIDtWKoK+uUslFd33lSO28zTzcaul2Avn
         cBpnIrT6PjqOYHiazGIcnIsXpwM49syrSRYUFTUxeu/vHlr1qcxA4JZ/VK4JI3MpHdgO
         F/AH8MpcCwH/veS9NL43wk5+LeTF66aLoB7Wg6TEFDXVNwiup2HNUhd2mtE3g8rzsvGh
         QDzIFR/9vc8kfhKeEtaymcmJLQEd8exifDK+3SrJszdAPjW6cMu+u/qZNyY6KWDcQk9x
         4ICg==
X-Gm-Message-State: AB4q+uHxOQbRtaIcweNvrCBJPuQgUvuM3QtMmsPKrXgd1QjGUyGD1Rat
	6ktIQcUo67QONOmYDmwXJmrv/BqaGk++YeOnjH+YxaujfIveuBiLnLPZFwxqs4S3
X-Gm-Gg: AZFdTZcGxpSqsLjnlCb1/AgD204DKhGNRlwsULj9PwW1Zi8mC5Q4XDV9ledkt/udGnt
	35R4wUnbuc16pwcn40mrdb1Uuutxlo2GCzA/0FWaFpeXLfHySqxgwdxyHQzIfzfPxja9HzdMfkc
	mwA+MNjALegCmDRwb9CQaGvtn3+JzoqkjQuKROJ211dncuwfAYjv/yaut7FxA7jTLKFrN3ldbFm
	zq8aUDpujtEi0jGwg+djZuLOgiGs2gSECVDFxghG66brXYIgF7u6C/O9FC3d+B8TIx3FIdON9Rd
	yIDGSmNa6CtNVGQJtzVs6zVapTE5vs9fwlU2QUOMNMSmNqE6wfeB9NMGBmgaAtYxUIajcHS3fFo
	G9UUo1tznYg8Ga+CdKDciVoQStudQVTGF57A0gNp4P0knzZQ/1ytHoj8hrQJzcHF5FQcpttncMf
	+61q5mtFkqfTq47szrgerKjsNHdHu2X/PdAIvoVjIclm94oBX2/HTK5u+D0iWuA3toyJEQ+tnYA
	P44gaSzUrgwSedSrRXT/GloswnzE6v90Dtm2iMsxtdD72/seUstD+qcERhHrR8366mrSzqjS4jp
	1aK9uZpQX/jh2uMGsYc00upG2qhosCOkGEd+gMr2VKZvVAil9jh9bRrZCkdR8Gjh/Zm+uBzv0gI
	QVaE0BeCCCRAEr5W2cKsTgEQwkWL0Lz7VBXssVcIOzfuzxIlW+I3Lc176SedPozikvHstPvy7uI
	YPQ5CMKYz0+pXMxubY5iIUJLhRJ8WhZCkwzVfPxjyxV6GWfu7q4TOVuBFxrmauG4QC4Ula
X-Received: by 2002:a05:620a:c41:b0:952:c6c7:7309 with SMTP id af79cd13be357-9562cda2218mr3899412885a.61.1798492172665;
        Mon, 28 Dec 2026 13:09:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 241/423] libsepol/cil: refuse the same type rule under two conditionals
Date: Mon, 28 Dec 2026 16:03:12 -0500
Message-ID: <20261228210648.3758819-241-stephen.smalley.work@gmail.com>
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

secilc compiles

    (booleanif b1
        (true (typetransition a_t b_t file c_t)))
    (booleanif b2
        (true (typetransition a_t b_t file c_t)))

and libsepol refuses to read the policy that is written:

    libsepol.cond_insertf: security: conflicting type rules when adding type rule for true.

A policy can hold the type rules for one source, target and class
in one conditional only, once for each of its branches.  A rule
that is already in another conditional is refused when it gives
another type, and added a second time when it gives the same.  Make
that an error too:

    Duplicate type rule in different conditionals (scontext=a_t tcontext=b_t tclass=file result=c_t)

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-21MTK0AS
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c           |  36 +++--
 libsepol/tests/libsepol-tests.c         |   2 +
 libsepol/tests/test-cil-cond-typerule.c | 172 ++++++++++++++++++++++++
 libsepol/tests/test-cil-cond-typerule.h |  10 ++
 4 files changed, 209 insertions(+), 11 deletions(-)
 create mode 100644 libsepol/tests/test-cil-cond-typerule.c
 create mode 100644 libsepol/tests/test-cil-cond-typerule.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index d07a8480c73f..5c3cceaf9ecf 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -1182,8 +1182,9 @@ static int __cil_insert_type_rule(policydb_t *pdb, uint32_t kind, uint32_t src,
 			/* A rule using the same key in this branch is either a
 			 * duplicate or a conflict, whatever the other branch
 			 * holds. Without one, the rule may differ from a rule
-			 * in the other branch of this conditional, but not
-			 * from a rule in another conditional.
+			 * in the other branch of this conditional. A key that
+			 * is in neither branch is used by another conditional,
+			 * and a key can only be used by one.
 			 */
 			search_datum =
 				cil_cond_av_list_search(&avtab_key, this_list);
@@ -1194,15 +1195,28 @@ static int __cil_insert_type_rule(policydb_t *pdb, uint32_t kind, uint32_t src,
 			    !cil_cond_av_list_search(&avtab_key, other_list)) {
 				search_datum = &existing->datum;
 			}
-			if (search_datum && search_datum->data != res) {
-				cil_log(CIL_ERR,
-					"Conflicting type rules (scontext=%s tcontext=%s tclass=%s result=%s), existing=%s\n",
-					pdb->p_type_val_to_name[src - 1],
-					pdb->p_type_val_to_name[tgt - 1],
-					pdb->p_class_val_to_name[obj - 1],
-					pdb->p_type_val_to_name[res - 1],
-					pdb->p_type_val_to_name
-						[search_datum->data - 1]);
+			if (search_datum) {
+				if (search_datum->data != res) {
+					cil_log(CIL_ERR,
+						"Conflicting type rules (scontext=%s tcontext=%s tclass=%s result=%s), existing=%s\n",
+						pdb->p_type_val_to_name[src - 1],
+						pdb->p_type_val_to_name[tgt - 1],
+						pdb->p_class_val_to_name[obj -
+									 1],
+						pdb->p_type_val_to_name[res - 1],
+						pdb->p_type_val_to_name
+							[search_datum->data -
+							 1]);
+				} else {
+					cil_log(CIL_ERR,
+						"Duplicate type rule in different conditionals (scontext=%s tcontext=%s tclass=%s result=%s)\n",
+						pdb->p_type_val_to_name[src - 1],
+						pdb->p_type_val_to_name[tgt - 1],
+						pdb->p_class_val_to_name[obj -
+									 1],
+						pdb->p_type_val_to_name[res -
+									1]);
+				}
 				cil_log(CIL_ERR,
 					"Expanded from type rule (scontext=%s tcontext=%s tclass=%s result=%s)\n",
 					cil_rule->src_str, cil_rule->tgt_str,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 2393b5caaf0d..7b381d5f093f 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -87,6 +87,7 @@
 #include "test-cil-userlevel-range.h"
 #include "test-cil-template.h"
 #include "test-cil-context.h"
+#include "test-cil-cond-typerule.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -205,6 +206,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_userlevel_range);
 	DECLARE_SUITE(cil_template);
 	DECLARE_SUITE(cil_context);
+	DECLARE_SUITE(cil_cond_typerule);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-cond-typerule.c b/libsepol/tests/test-cil-cond-typerule.c
new file mode 100644
index 000000000000..20ec5806924d
--- /dev/null
+++ b/libsepol/tests/test-cil-cond-typerule.c
@@ -0,0 +1,172 @@
+#include "test-cil-cond-typerule.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+#define REJECTED (-1)
+
+static const char base[] = "(class file (read))\n"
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
+			   "(type a_t)\n"
+			   "(roletype r a_t)\n"
+			   "(sidcontext kernel (u r a_t ((s0) (s0))))\n"
+			   "(allow a_t self (file (read)))\n"
+			   "(type x_t)\n"
+			   "(type y_t)\n"
+			   "(type z_t)\n"
+			   "(boolean b1 false)\n"
+			   "(boolean b2 false)\n";
+
+static const char *const kinds[] = { "typetransition", "typechange",
+				     "typemember" };
+
+int cil_cond_typerule_test_init(void)
+{
+	return 0;
+}
+
+int cil_cond_typerule_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Build the policy in cil once per kind of type rule. The macros x, y and z
+ * expand to type rules that share a key and differ only in their result.
+ * The build either has to fail, or it has to leave nrules conditional rules
+ * in a policy that libsepol accepts when reading it again.
+ */
+static void test_rules(const char *cil, int nrules)
+{
+	size_t i;
+
+	for (i = 0; i < sizeof(kinds) / sizeof(kinds[0]); i++) {
+		cil_db_t *db = NULL;
+		sepol_policydb_t *sepol_db = NULL;
+		char macros[256];
+		void *image = NULL;
+		size_t len = 0;
+		int rc;
+
+		snprintf(macros, sizeof(macros),
+			 "(macro x () (%s a_t a_t file x_t))\n"
+			 "(macro y () (%s a_t a_t file y_t))\n"
+			 "(macro z () (%s a_t a_t file z_t))\n",
+			 kinds[i], kinds[i], kinds[i]);
+
+		cil_db_init(&db);
+		cil_set_mls(db, mls);
+
+		rc = cil_add_file(db, "base.cil", base, strlen(base));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_add_file(db, "macros.cil", macros, strlen(macros));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_add_file(db, "rules.cil", cil, strlen(cil));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_compile(db);
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_build_policydb(db, &sepol_db);
+
+		if (nrules == REJECTED) {
+			CU_ASSERT_EQUAL(rc, SEPOL_ERR);
+		} else {
+			CU_ASSERT_FATAL(rc == SEPOL_OK);
+			CU_ASSERT_EQUAL(sepol_db->p.te_cond_avtab.nel,
+					(uint32_t)nrules);
+			/* Writing the image also reads it back. */
+			rc = sepol_policydb_to_image(NULL, sepol_db, &image,
+						     &len);
+			CU_ASSERT_EQUAL(rc, 0);
+			free(image);
+		}
+
+		sepol_policydb_free(sepol_db);
+		cil_db_destroy(&db);
+	}
+}
+
+/* Two conditionals cannot share a key, with equal or different results. */
+static void test_cil_cond_typerule_other_cond(void)
+{
+	test_rules("(booleanif b1 (true (call x)))\n"
+		   "(booleanif b2 (true (call x)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (false (call x)))\n"
+		   "(booleanif b2 (false (call x)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (true (call x)))\n"
+		   "(booleanif b2 (false (call x)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (false (call x)))\n"
+		   "(booleanif b2 (true (call x)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (true (call x)) (false (call y)))\n"
+		   "(booleanif b2 (true (call x)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (true (call x)) (false (call y)))\n"
+		   "(booleanif b2 (true (call y)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (true (call x)))\n"
+		   "(booleanif b2 (true (call y)))\n",
+		   REJECTED);
+}
+
+/* Within one conditional, each branch takes a single rule for a key. */
+static void test_cil_cond_typerule_same_cond(void)
+{
+	test_rules("(booleanif b1 (true (call x)) (false (call x)))\n", 2);
+	test_rules("(booleanif b1 (true (call x)) (false (call y)))\n", 2);
+	test_rules("(booleanif b1 (true (call x) (call x)))\n", 1);
+	test_rules("(booleanif b1 (true (call x)))\n"
+		   "(booleanif b1 (true (call x)))\n",
+		   1);
+	test_rules("(booleanif b1 (false (call x)))\n"
+		   "(booleanif (not b1) (false (call y)))\n",
+		   2);
+	test_rules("(booleanif b1 (true (call x)) (false (call y) (call y)))\n",
+		   2);
+	test_rules("(booleanif b1 (true (call x)) (false (call y)))\n"
+		   "(booleanif b1 (true (call x)) (false (call y)))\n",
+		   2);
+	test_rules("(booleanif b1 (true (call x) (call y)))\n", REJECTED);
+	test_rules("(booleanif b1 (true (call x)) (false (call y) (call z)))\n",
+		   REJECTED);
+	test_rules("(booleanif b1 (true (call x)) (false (call y)))\n"
+		   "(booleanif b1 (true (call y)))\n",
+		   REJECTED);
+}
+
+int cil_cond_typerule_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_cond_typerule_other_cond",
+				test_cil_cond_typerule_other_cond)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_cond_typerule_same_cond",
+				test_cil_cond_typerule_same_cond)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-cond-typerule.h b/libsepol/tests/test-cil-cond-typerule.h
new file mode 100644
index 000000000000..4ab000fa97e7
--- /dev/null
+++ b/libsepol/tests/test-cil-cond-typerule.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_COND_TYPERULE_H__
+#define TEST_CIL_COND_TYPERULE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_cond_typerule_test_init(void);
+int cil_cond_typerule_test_cleanup(void);
+int cil_cond_typerule_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

