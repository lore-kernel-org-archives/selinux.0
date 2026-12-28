Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492158;
	b=IPbvuV+zUtzvqnyimhBRaum0Q34W5o6A5kPszBMEUxAHn581YQ+OKEDSXiqjinr/izfX
	 koPK4G7CxL+M5LwbHSrZwgpjEMyCY0uxlmbZJFPETbaPYvFKu9k9lpNAzzK5rTXuiFtk0
	 wbP2LpYwvOfNtcIrjDgVbcUdHJZdXLw8cmjjEjeaBMrLFg6vWBa2i3VQSgptAitjglxNb
	 y5ekFmSl5UjWRPRzKAEasg+WzttsNmYblAnINVXJCO6Sp1WV4ga7ZmArD7BYl/Zp7iUOw
	 sVacY/yuMKEx3k78blVPj0knT0sW1ETfncfx9cOjTw+2uRzhj0jpiqY/dk4ab0qkQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MMXDHqPOVSNHu++4jBspxJ0S51pF3jbFXGKLorfIIDY=;
	b=q6lJl5o6AyMHqDrYsXlUSxgOhP0cIuIKoQ2SjEiBqpLZ/9SlieztX103dp9HKwT6bz2f
	 84lJZPkDh5HYNCyvJIbz3WdFJVUNGHc4SfON8YRlumjx5MlJ0xHSC7lnBc61aQ5Bvt61z
	 h1QpML+eDR8Bz8gYk1f9WS7Y2pYySaTMKqVJdmo01I90xUAfbtQkCUq8H8CrPyo99Fd+k
	 N0Ta8zY24cYNZX/GCOa/HOdJH/Ia7EgsfJ9Vg0mRlGDvNy4JfPEbXxXdG4V0YTZYZaH3X
	 mmx0+G4wDpdECEnxqSFJ75Th1cD5JvzzMhQCC2R8ZNXAzTMawSjyHUh7SauVHUp8BRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQJZwE7Q;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4398C606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4398C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yQJZwE7Q
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94bc68130cfso584935485a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492157; x=1799096957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MMXDHqPOVSNHu++4jBspxJ0S51pF3jbFXGKLorfIIDY=;
        b=yQJZwE7QyKyRIkFUMoRvh1rPjN6IslPGKM9H1WGNisXgjqCsLu0QywVeNHcd4kZtv4
         80sjjPKQpfnO+PbOc66FLcirkYuWPkxr7zQY59cvmUhlUVgwlqnmS2OSMVLK1Z39/lHL
         5DsCSdkMcoY1OoKl7ymlPwczIrqIHyHjxit8B7R/1Pq5aTIgh3VtaiPRSSMWZ+aIax1P
         kLk2X3tON85D2s0rgIOAEpPKuaDPWUVRc0NEwd1+p2menum7/B6qtdUL6mNXVUydvu5T
         uPbJYdON0kbv6G8rszfmfcS1lePPiNicOcwKU6JF73lww9EdyvmtiTrFM3IXIQsuXmwx
         zoHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492157; x=1799096957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MMXDHqPOVSNHu++4jBspxJ0S51pF3jbFXGKLorfIIDY=;
        b=kQZddQu444vEWI9K6a1vTMJIINpGfwGsyoPt/d2Q4GltQvCc/IaqEDW7gYQsIX3Csw
         kWOHNCkJeAKvcNW0CLUn0Ltm8ekKj20UiBsmntzanoO3s7RujQ3W6EXBkPt3nMqP9nPa
         M2ITytduQiTldR4L8eS4pIO3+nXtvBhCT7/L3eDqtaYRwdK830EWB9C43tbHBCoSipdk
         oT+Zi6LEqN+tJQH5Q8vlVzDtnKXxpwrTiC/cU5E/CDwSgeHfQmi10hMka/Y3X8PAxYH7
         UofsJZc9MfV1kr2WoWkhjnKQbKo2BepXLwSfyn1qHcuQARo7kRYPVzNnGLTE1UayQOIJ
         AAwg==
X-Gm-Message-State: AB4q+uETBYCCfw2LvaKCyI7r0zKxIPJ+Ij1KGCEv79b1Te3PSWm3pgXk
	sZuRSc7raUJKM2IKtPn0sy+TkdCsrmiAZdLrxenTjJZzrFc/5MW8IEd4QfoRsgZq
X-Gm-Gg: AZFdTZfgyDccagn/WXF01R0BdQP4hAJE1VWEeaoMttsZyGT+dnsu1JYzOZPkJ83V/Y0
	rBtCGCJSISauIFHlb3cq919kdWGZsDJTPjLQcBVQsgrVHfZNHcgBxzGyilCyJyqD4HqKSaEs2Rw
	chXg+JghCXm/CvHjR5G9xiwlu6siJdNi0xwJvdcOGoygLQNVuTCh3ATutZTdV+yKAaJq4R3Ziz6
	3GagQJ1EDXw0WVPTGat0Bqm5CNMwjuSiOI/DYxIpTa01oHPcYbnokKSmiM6BG30pXquUjNSly07
	mTBhlq9EedpjbEp2ppibSIB9w2IKdlIbdVig8HbNRU9k3DX45mDK1+RGR99gB96+Swl4i7KNrSH
	MviNwF/GQrqP1tIBG+6gPnokLx6+gwokccRRxNrWVix/yQH7DSxjfe4kIATyNNs+IPg6/3Z9fpZ
	k5ZOG/0Ho132+1PeTgJEnGrQ/BzYdw7jNAa0cyyhvrRmadBKOeavT64RZIEjsL+RU4KRNDDyzSO
	1vQx8d4UXr5BhBrKi+iqu2O9VwYikZEmX5z8P9Acj0NOISD+AQsHD8hTzMS19DabO5Ot4SF/qNt
	i7Me1M3NuKRbGoz4cLOoYc+BO3kZXnuBeEm92xeP2ABaKYkcyiK7dF6UOg5gJ7JQbgnzmg13kpP
	OFtC0NXV7RaRq0V2+tR5gZmvFUvcozk7TIt5SBiSCwwCcV49WWRnAyHyS9L4COikOEmuIXreaKa
	leech++fUQrPRGRAUO9AjLP3nGVD0juaAzRaLmnlG7V3C3UMaDT+08rSeOMoqVsN3Ps3xk
X-Received: by 2002:a05:620a:28d3:b0:951:df61:9d27 with SMTP id af79cd13be357-9562c6c9f83mr3818596485a.40.1798492157236;
        Mon, 28 Dec 2026 13:09:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 214/423] libsepol/cil: find a repeated type rule in its own branch of a booleanif
Date: Mon, 28 Dec 2026 16:02:45 -0500
Message-ID: <20261228210648.3758819-214-stephen.smalley.work@gmail.com>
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

secilc writes a policy that libsepol cannot read when a branch of a
booleanif has the same type rule twice and the other branch has a rule
for the same source, target and class:

    (booleanif b
        (true (typetransition a_t a_t dir x_t))
        (false (typetransition a_t a_t dir y_t)
               (typetransition a_t a_t dir y_t)))

secilc exits with 0, and reading the policy fails with

    cond_insertf: security: too many conflicting type rules

__cil_insert_type_rule() looks for a rule with the key in the same
branch, and for a conflict with the rule that is in the table, only
when the other branch has no rule with the key.  When it has one, the
repeated rule is added to its branch once more.  Two rules with
different results in one branch get through the same way.

Look in the branch of the rule first: a rule with the same result
there is a duplicate and is left out, one with another result is a
conflict.  With no such rule, the rule may differ from one in the
other branch of this booleanif, and from no other.

Reference: ANT-2026-SR91V0NH
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c    |  58 ++++++------
 libsepol/tests/libsepol-tests.c  |   2 +
 libsepol/tests/test-cil-binary.c | 158 +++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-binary.h |  10 ++
 4 files changed, 200 insertions(+), 28 deletions(-)
 create mode 100644 libsepol/tests/test-cil-binary.c
 create mode 100644 libsepol/tests/test-cil-binary.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 5d328da72dd0..d07a8480c73f 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -1179,35 +1179,37 @@ static int __cil_insert_type_rule(policydb_t *pdb, uint32_t kind, uint32_t src,
 				other_list = cond_node->true_list;
 			}
 
+			/* A rule using the same key in this branch is either a
+			 * duplicate or a conflict, whatever the other branch
+			 * holds. Without one, the rule may differ from a rule
+			 * in the other branch of this conditional, but not
+			 * from a rule in another conditional.
+			 */
 			search_datum =
-				cil_cond_av_list_search(&avtab_key, other_list);
-			if (search_datum == NULL) {
-				if (existing->datum.data != res) {
-					cil_log(CIL_ERR,
-						"Conflicting type rules (scontext=%s tcontext=%s tclass=%s result=%s), existing=%s\n",
-						pdb->p_type_val_to_name[src - 1],
-						pdb->p_type_val_to_name[tgt - 1],
-						pdb->p_class_val_to_name[obj -
-									 1],
-						pdb->p_type_val_to_name[res - 1],
-						pdb->p_type_val_to_name
-							[existing->datum.data -
-							 1]);
-					cil_log(CIL_ERR,
-						"Expanded from type rule (scontext=%s tcontext=%s tclass=%s result=%s)\n",
-						cil_rule->src_str,
-						cil_rule->tgt_str,
-						cil_rule->obj_str,
-						cil_rule->result_str);
-					rc = SEPOL_ERR;
-					goto exit;
-				}
-
-				search_datum = cil_cond_av_list_search(
-					&avtab_key, this_list);
-				if (search_datum) {
-					goto exit;
-				}
+				cil_cond_av_list_search(&avtab_key, this_list);
+			if (search_datum && search_datum->data == res) {
+				goto exit;
+			}
+			if (!search_datum &&
+			    !cil_cond_av_list_search(&avtab_key, other_list)) {
+				search_datum = &existing->datum;
+			}
+			if (search_datum && search_datum->data != res) {
+				cil_log(CIL_ERR,
+					"Conflicting type rules (scontext=%s tcontext=%s tclass=%s result=%s), existing=%s\n",
+					pdb->p_type_val_to_name[src - 1],
+					pdb->p_type_val_to_name[tgt - 1],
+					pdb->p_class_val_to_name[obj - 1],
+					pdb->p_type_val_to_name[res - 1],
+					pdb->p_type_val_to_name
+						[search_datum->data - 1]);
+				cil_log(CIL_ERR,
+					"Expanded from type rule (scontext=%s tcontext=%s tclass=%s result=%s)\n",
+					cil_rule->src_str, cil_rule->tgt_str,
+					cil_rule->obj_str,
+					cil_rule->result_str);
+				rc = SEPOL_ERR;
+				goto exit;
 			}
 		}
 		rc = __cil_cond_insert_rule(&pdb->te_cond_avtab, &avtab_key,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b662be9fefb1..87167d4837a9 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -54,6 +54,7 @@
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 #include "test-cil-genfscon.h"
+#include "test-cil-binary.h"
 #include "test-cil-write-ast.h"
 #include "test-cil-policy.h"
 #include "test-cil-policy-bounds.h"
@@ -158,6 +159,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(cil_genfscon);
+	DECLARE_SUITE(cil_binary);
 	DECLARE_SUITE(cil_write_ast);
 	DECLARE_SUITE(cil_policy);
 	DECLARE_SUITE(cil_policy_bounds);
diff --git a/libsepol/tests/test-cil-binary.c b/libsepol/tests/test-cil-binary.c
new file mode 100644
index 000000000000..6fbd0f49eadd
--- /dev/null
+++ b/libsepol/tests/test-cil-binary.c
@@ -0,0 +1,158 @@
+#include "test-cil-binary.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/conditional.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+extern int mls;
+
+static char messages[4096];
+
+static void log_handler(int lvl __attribute__((unused)), const char *msg)
+{
+	size_t used = strlen(messages);
+
+	snprintf(messages + used, sizeof(messages) - used, "%s", msg);
+}
+
+int cil_binary_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_binary_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Build a policy with a type rule of the given kind for (a_t, a_t, dir) in
+ * the true branch of a conditional and two in its false branch, the second
+ * one written with "self" and resulting in false_result.
+ * Returns NULL if the binary policy cannot be built.
+ */
+static sepol_policydb_t *build_cond_type_rules(const char *kind,
+					       const char *false_result)
+{
+	char text[1024];
+	cil_db_t *db;
+	sepol_policydb_t *pdb = NULL;
+	int n;
+
+	n = snprintf(text, sizeof(text),
+		     "(class dir (read)) (classorder (dir)) "
+		     "(sid kernel) (sidorder (kernel)) "
+		     "(sensitivity s0) (sensitivityorder (s0)) "
+		     "(user u) (role r) "
+		     "(type a_t) (type x_t) (type y_t) (type z_t) "
+		     "(userrole u r) (roletype r a_t) "
+		     "(userlevel u (s0)) (userrange u ((s0) (s0))) "
+		     "(sidcontext kernel (u r a_t ((s0) (s0)))) "
+		     "(allow a_t self (dir (read))) "
+		     "(boolean b false) "
+		     "(booleanif b "
+		     "(true (%s a_t a_t dir x_t)) "
+		     "(false (%s a_t a_t dir y_t) (%s a_t self dir %s)))",
+		     kind, kind, kind, false_result);
+	CU_ASSERT_FATAL(n > 0 && (size_t)n < sizeof(text));
+
+	messages[0] = '\0';
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "cond-type-rule.cil", text, n) == 0);
+	CU_ASSERT_FATAL(cil_compile(db) == 0);
+	if (cil_build_policydb(db, &pdb) != 0)
+		pdb = NULL;
+	cil_db_destroy(&db);
+
+	return pdb;
+}
+
+static const char *const type_rule_kinds[] = { "typetransition", "typechange",
+					       "typemember" };
+
+/*
+ * A type rule repeated in one branch of a conditional is added once, also
+ * when the other branch has a rule for the same source, target and class.
+ * Otherwise the policy is written but cannot be read back.
+ */
+static void test_cil_binary_cond_type_rule_duplicate(void)
+{
+	sepol_policydb_t *pdb;
+	const cond_node_t *cond;
+	const type_datum_t *y;
+	void *image;
+	size_t len, i;
+	int rc;
+
+	for (i = 0; i < ARRAY_SIZE(type_rule_kinds); i++) {
+		pdb = build_cond_type_rules(type_rule_kinds[i], "y_t");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+		cond = pdb->p.cond_list;
+		CU_ASSERT_PTR_NOT_NULL_FATAL(cond);
+		CU_ASSERT_PTR_NULL(cond->next);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(cond->true_list);
+		CU_ASSERT_PTR_NULL(cond->true_list->next);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(cond->false_list);
+		CU_ASSERT_PTR_NULL(cond->false_list->next);
+
+		y = hashtab_search(pdb->p.p_types.table, "y_t");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(y);
+		CU_ASSERT_EQUAL(cond->false_list->node->datum.data, y->s.value);
+
+		/* sepol_policydb_to_image() reads back the image it wrote */
+		image = NULL;
+		rc = sepol_policydb_to_image(NULL, pdb, &image, &len);
+		CU_ASSERT_EQUAL(rc, 0);
+		free(image);
+
+		sepol_policydb_free(pdb);
+	}
+}
+
+/*
+ * Two type rules with different results in one branch of a conditional
+ * conflict, also when the other branch has a rule for the same source,
+ * target and class.
+ */
+static void test_cil_binary_cond_type_rule_conflict(void)
+{
+	static const char expected[] =
+		"Conflicting type rules (scontext=a_t tcontext=a_t tclass=dir result=z_t), existing=y_t\n";
+	sepol_policydb_t *pdb;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(type_rule_kinds); i++) {
+		pdb = build_cond_type_rules(type_rule_kinds[i], "z_t");
+		CU_ASSERT_PTR_NULL(pdb);
+		CU_ASSERT_PTR_NOT_NULL(strstr(messages, expected));
+
+		sepol_policydb_free(pdb);
+	}
+}
+
+int cil_binary_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_binary_cond_type_rule_duplicate",
+				test_cil_binary_cond_type_rule_duplicate)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_binary_cond_type_rule_conflict",
+				test_cil_binary_cond_type_rule_conflict)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-binary.h b/libsepol/tests/test-cil-binary.h
new file mode 100644
index 000000000000..d89cb5256969
--- /dev/null
+++ b/libsepol/tests/test-cil-binary.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_BINARY_H__
+#define TEST_CIL_BINARY_H__
+
+#include <CUnit/Basic.h>
+
+int cil_binary_test_init(void);
+int cil_binary_test_cleanup(void);
+int cil_binary_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

