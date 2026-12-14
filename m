Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275871;
	b=XrNOaH8tZ2YvtHVaLBqmcqsDAngteFIt8A4H0lRNOVFgWCcKwqfHnzgjBdKC0Kh0QfYU
	 Mha48fDD+CWQp4SOwjI2f7jGvEwEb78nXIOlUmWN2UQ5m8336ojChMV4w/c4jVjuA5/DY
	 3cYJt+mRvMveSjo8kjH1uVM+Wj5zXoyb1lmWwbICPANeLE8VQi9+48HGYVP8WTHRaZ798
	 H+TOboFTrptL7koWerMgQJNDWcPFu82bciO335JOZSj1HhiHY6rrrZIyRSgYmwf+qBWwe
	 N6ljwBNB2sAvMkt6hkjW9eXTBpSpK3sIWlvcS4e1a37u7dcS9HnioQWdrsPVUT+ppGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
	b=URvV61j4PtvE7q5XrZlLO8K+aj389hpX/pdlwqvoicJ7E5WgWJajZLRt1rKvZhjIGCTj
	 2uEUZcWPOkNs0e4JvNOrCqsB2ia18afY8JYK4x/zGqFYtzfiV4hc3Gu4q3cz816TFNsxk
	 9gB5zBZ+t9i9WyxdnjPJ49+reviiNUNDvpUQYz36Ieb2Xlg+iYcx3HgAcHtwkdDb0awxy
	 llZ8lZzSQYvsQNcNEL1S5KsqFTYIvRujUJFVMjZo3IwYZmCu9XgBKFE5n3+hYsXBTLtQt
	 IiK6gyP3LxRSDOG1dTbwN8hA6qt4pzbcKS41azQTf58z4i+wS6nAHt5KWzVFAbF77+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZECG84M;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA81606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZECG84M
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55ece5e9717so4902281cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275870; x=1797880670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=iZECG84Msyp2x7wcfj+kQeoptlq9zT5KRo7UtUcAk9AIR5ZYESXAeDfRxNPUqaADfH
         bsZvrnrg136FN/GLbxZKRNTs6JNZayfFEa+yNl10KtxUMiYkdyZG9c2KU5Mpm1Nu8MKA
         /wnr6KsLFMUPJtaBPvquOXFBrm+3be4ObqBoQ/u3oTVKzCFxvwvKGzsfd7hVHuTU5yiY
         YlUPQoRoMkMBZlwroh0pPuEagc+qj+NvZtOnNSOMm+QBJqOqI0sVt8c5LNKc7E+wtVEk
         3kLREqhX4vGFMKop5QqR3JbYM/mUogLnGpMS0P7yNiTT8YoCY9CXjUzcBCAj7GCqa/AC
         q7pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275870; x=1797880670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=QeuZAdUN06TE21Sfz/ig2I59a/w67egNomdfc4Zmk2L09Qr4CHH/c0GJotenrIfo9e
         5ps979nDxgKGispclSUBUUKvQmE3cpqriS2lmA7F9BaicS0AZT1NS+un5R4FTH9eixtA
         KNWLO+iURzOavM4NW+gvrE8ZycPXEC9n00wrNWxVj/QvJHOcL8Yxa2VOnzKG7uybyHW3
         4BCLIhQfB5xnKwJK4jRRMYnYi/XLK1UvDvT1IXAjN57CwW685vSOm9MAU6wUJFY/HKgP
         cP+ViVXAbxuE9waSGCibv7i6tiA5QKUkDw4T/manzS87ME9ShQ7Pw5TbFLjAe+McAedU
         k6DA==
X-Gm-Message-State: APuU4Z+3BD9sGKPV3vMT+rnrLI539i7vNmlUhn/FNCTn66odd3SIdf9h
	ixp6qYooeVx7IHAqfYEY8QJNsUPqBV2PyEb5GI3jwSy4jrfx1dY5K1tsDYa7Vjdf
X-Gm-Gg: AZFdTZdzLwvsGLE2cqjgrVeZTV+wfB9IjPTteMTrrlFLLGYyL+2EnXuEdKqKM2/PnEz
	hjHeLCJiimzRRiHbKmMojSnvWWZVYStB8JaoRfcWEscM56sOast0U72W3gXHJTVQNBj1k2oKd15
	t1IXrImb4CTDyBM6fWijfAKGTLr0BwgsWMOq95+La1U/KMHmQqWSSNDx7tNI5mrXWifCt48LS3H
	MJuxqCEs2RpqkiKJQf/LmbQmXxdjhWtT1CssdV11Kh0EIVmT3R7wRfv409I9PK6ovN5nk9oDFR1
	EarGXiZqBvXPrYZZRqLmn30TM4vUTJMhwdNFouffXKsCwsKNhdnTG7JnQ1sG5hE2bFOU+YfXYnU
	WlvIGMVJVD1XuWWXsLcJARjtbWWLkSMBUYmVOn1ANv0JdR3RlKdivF9VR9YMMhliyE5PeAIhEA5
	2UI5rj6niAtoy1oAUk3UR/aO4P0/Ji2uon6buEno4v/4uMAy64uuSGrQ5sAXTUslfOXLit4PlxP
	I66Uo35A4whKQxo2UL27Dq2tcDcpAQIx5BQNKDSl9YSN6kJ+m5qq+RH79Ts9fLCXOO1dtWd3NNE
	GgpvpLFkZmW+g6ElyJxNAcqVS5ObDUumCfkBKl3F154NE/KcWVlVKxle0DZs3QlGgQ8Pe/An2oW
	GrJZ8dgn3JsxyjGZP9WDbbhdv1xRzsuCkAzaXLYkNfzFsCVjpFRSUohRtZsr+oY53Cn50j+iNpS
	JAQF/U0SSZXHv1EajuVlAGaP/6cDJejIW5yE0fZ3jmXtUbKNRi8QHVvOdkjUme2Cx6N0l1
X-Received: by 2002:a05:622a:58d:b0:536:5880:18d4 with SMTP id d75a77b69052e-5602fe199d7mr309681cf.11.1797275870086;
        Mon, 14 Dec 2026 11:17:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 21/33] libsepol/cil: reject more than 65535 types and attributes
Date: Mon, 14 Dec 2026 14:16:49 -0500
Message-ID: <20261214191702.217800-21-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

The CIL compiler takes the values of types and kept attributes from the
32-bit symbol table counter without an upper limit, but an avtab key
stores the source and target type in 16 bits. With more than 65535
types and attributes, __cil_insert_avrule() and the other writers of
avtab keys truncate the values, and allow, type and extended permission
rules, and the neverallow check, apply to other types than written.
checkpolicy and the expander already refuse such policies ("type space
overflow").

Check the value where it is assigned, in cil_type_to_policydb() and
cil_typeattribute_to_policydb(), and fail with "Too many types and
attributes". The symbol table already owns the key and the datum at that
point, so they are not freed on the new error path.

Add a CUnit suite that checks both sides of the limit for types and for
attributes.

Reference: ANT-2026-BAID8D2M
Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c   |  20 ++++
 libsepol/tests/libsepol-tests.c |   2 +
 libsepol/tests/test-cil.c       | 173 ++++++++++++++++++++++++++++++++
 libsepol/tests/test-cil.h       |  10 ++
 4 files changed, 205 insertions(+)
 create mode 100644 libsepol/tests/test-cil.c
 create mode 100644 libsepol/tests/test-cil.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index db25d409f2f9..9ca05071d48e 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -526,6 +526,16 @@ int cil_type_to_policydb(policydb_t *pdb, struct cil_type *cil_type,
 	if (rc != SEPOL_OK) {
 		goto exit;
 	}
+	/*
+	 * An avtab key stores a type value in 16 bits. The symtab owns key
+	 * and sepol_type by now, so do not free them.
+	 */
+	if (value > UINT16_MAX) {
+		cil_log(CIL_ERR,
+			"Too many types and attributes, the maximum is %u\n",
+			UINT16_MAX);
+		return SEPOL_ERR;
+	}
 	sepol_type->s.value = value;
 	sepol_type->primary = 1;
 
@@ -662,6 +672,16 @@ int cil_typeattribute_to_policydb(policydb_t *pdb,
 	if (rc != SEPOL_OK) {
 		goto exit;
 	}
+	/*
+	 * An avtab key stores a type value in 16 bits. The symtab owns key
+	 * and sepol_attr by now, so do not free them.
+	 */
+	if (value > UINT16_MAX) {
+		cil_log(CIL_ERR,
+			"Too many types and attributes, the maximum is %u\n",
+			UINT16_MAX);
+		return SEPOL_ERR;
+	}
 	sepol_attr->s.value = value;
 	sepol_attr->primary = 1;
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 376a79692b7a..6a794236b5c1 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -31,6 +31,7 @@
 #include "test-module-to-cil.h"
 #include "test-ocontext.h"
 #include "test-cil-blockabstract.h"
+#include "test-cil.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -86,6 +87,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(module_to_cil);
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(cil_blockabstract);
+	DECLARE_SUITE(cil);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil.c b/libsepol/tests/test-cil.c
new file mode 100644
index 000000000000..aa50c915fd41
--- /dev/null
+++ b/libsepol/tests/test-cil.c
@@ -0,0 +1,173 @@
+#include "test-cil.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/policydb.h>
+
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+
+extern int mls;
+
+static const char base_policy[] =
+	"(class CLASS (PERM))\n"
+	"(classorder (CLASS))\n"
+	"(sid SID)\n"
+	"(sidorder (SID))\n"
+	"(user USER)\n"
+	"(role ROLE)\n"
+	"(category CAT)\n"
+	"(categoryorder (CAT))\n"
+	"(sensitivity SENS)\n"
+	"(sensitivityorder (SENS))\n"
+	"(sensitivitycategory SENS (CAT))\n"
+	"(roletype ROLE t1)\n"
+	"(userrole USER ROLE)\n"
+	"(userlevel USER (SENS))\n"
+	"(userrange USER ((SENS)(SENS (CAT))))\n"
+	"(sidcontext SID (USER ROLE t1 ((SENS)(SENS))))\n";
+
+/* A type attribute that is kept in the binary policy. */
+static const char kept_attribute[] = "(typeattribute ATTR)\n"
+				     "(typeattributeset ATTR (t1 t2))\n"
+				     "(expandtypeattribute (ATTR) false)\n";
+
+/* Set while a test compiles a policy that is expected to be rejected. */
+static int expect_error;
+
+static void log_handler(int lvl __attribute__((unused)), const char *msg)
+{
+	if (!expect_error)
+		fprintf(stderr, "%s", msg);
+}
+
+int cil_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile a CIL policy that declares the types t1 to t<ntypes>, which get the
+ * type values 1 to ntypes, optionally followed by a kept type attribute, which
+ * gets the next value. Its only rule is (allow t<ntypes> t2 (CLASS (PERM))).
+ */
+static int compile_policy(unsigned int ntypes, int with_attribute,
+			  sepol_policydb_t **pdb)
+{
+	cil_db_t *db = NULL;
+	char *text = NULL;
+	size_t len = 0;
+	unsigned int i;
+	FILE *f;
+	int rc;
+
+	f = open_memstream(&text, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(f);
+	fputs(base_policy, f);
+	for (i = 1; i <= ntypes; i++)
+		fprintf(f, "(type t%u)\n", i);
+	if (with_attribute)
+		fputs(kept_attribute, f);
+	fprintf(f, "(allow t%u t2 (CLASS (PERM)))\n", ntypes);
+	CU_ASSERT_FATAL(fclose(f) == 0);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "test-cil", text, len) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
+
+	*pdb = NULL;
+	rc = cil_build_policydb(db, pdb);
+
+	cil_db_destroy(&db);
+	free(text);
+	return rc;
+}
+
+static void check_accepted(unsigned int ntypes, int with_attribute)
+{
+	sepol_policydb_t *pdb;
+	const type_datum_t *type;
+	avtab_key_t key;
+	char name[16];
+
+	CU_ASSERT_FATAL(compile_policy(ntypes, with_attribute, &pdb) ==
+			SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+
+	/* The one rule must be stored for the type the source names. */
+	snprintf(name, sizeof(name), "t%u", ntypes);
+	type = hashtab_search(pdb->p.p_types.table, name);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	CU_ASSERT_EQUAL(type->s.value, ntypes);
+
+	key.source_type = ntypes;
+	key.target_type = 2;
+	key.target_class = 1;
+	key.specified = AVTAB_ALLOWED;
+	CU_ASSERT_EQUAL(pdb->p.te_avtab.nel, 1);
+	CU_ASSERT_PTR_NOT_NULL(avtab_search(&pdb->p.te_avtab, &key));
+
+	if (with_attribute) {
+		type = hashtab_search(pdb->p.p_types.table, "ATTR");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+		CU_ASSERT_EQUAL(type->flavor, TYPE_ATTRIB);
+		CU_ASSERT_EQUAL(type->s.value, ntypes + 1);
+	}
+
+	sepol_policydb_free(pdb);
+}
+
+static void check_rejected(unsigned int ntypes, int with_attribute)
+{
+	sepol_policydb_t *pdb;
+	int rc;
+
+	expect_error = 1;
+	rc = compile_policy(ntypes, with_attribute, &pdb);
+	expect_error = 0;
+
+	CU_ASSERT_NOT_EQUAL(rc, SEPOL_OK);
+	if (rc == SEPOL_OK)
+		sepol_policydb_free(pdb);
+}
+
+/*
+ * The source and target type of an avtab key are 16 bits wide. A policy with
+ * more types and kept attributes than that must be rejected: their values
+ * would be truncated and the rules stored for other types.
+ */
+static void test_cil_type_limit(void)
+{
+	check_accepted(UINT16_MAX, 0);
+	check_rejected(UINT16_MAX + 1, 0);
+	check_rejected(UINT16_MAX + 2, 0);
+}
+
+static void test_cil_typeattribute_limit(void)
+{
+	check_accepted(UINT16_MAX - 1, 1);
+	check_rejected(UINT16_MAX, 1);
+}
+
+int cil_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_type_limit", test_cil_type_limit)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_typeattribute_limit",
+				test_cil_typeattribute_limit)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil.h b/libsepol/tests/test-cil.h
new file mode 100644
index 000000000000..481d9d3925dc
--- /dev/null
+++ b/libsepol/tests/test-cil.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_H__
+#define TEST_CIL_H__
+
+#include <CUnit/Basic.h>
+
+int cil_test_init(void);
+int cil_test_cleanup(void);
+int cil_add_tests(CU_pSuite suite);
+
+#endif /* TEST_CIL_H__ */
-- 
2.56.1

