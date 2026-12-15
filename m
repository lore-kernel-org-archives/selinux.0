Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365414;
	b=bPE1rAgHyNPHRzsddodOyaxibsLRXHiRopU9wiath5r8xhlSAyymcD7QULuoiziZoirx
	 hqbY6WmTW3VS84QjCpm1S1+AOvwnsF2UkL5lIveW/Yd6QlkeyqKx25XQGTlF1QLS1cPbk
	 6ah1FAQtBZAEJzyewhKOkzG/nghZEHMAI9hRROqjXUPI8tU7h2hamKRIz7xuszX/1OCFq
	 WvYJc6anCm0iPtMnKIddH+A+bX283fffhgLi9R9sIvfVq9D+Yl4KKFFIr9sN7/qq4jztH
	 LYvwjwubNLivce0ainguuavJY2GivCDgg38jtOdOwoe559FAT6Iu3C7sHapgknnkQhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
	b=NngjcTEIS0XUU7lekVy5BSm6rbXuOL8SrcrL486nF9PStjvIbGJqgms9NpSzXpgEiP3T
	 9Ng7OTKRYVwBI6udnhWemCfeV5UIawl28hWorcDV9OKIueY4zJ3j2vKttAhJCUxMcBdOt
	 8POPOk4KsG0ssg4DhHTgv8aiaPph38qFBNsXmKcOrHp8xn3tMZ7322lOS5Uue4SJPqJnq
	 oJZhpybCPkLq04Phe5dnj4d6b4tb63Y/qBoWsLCDM3JkPV+xZbdPwpvPah4K1Q5hMW1AW
	 SSEGDHDU5UbQHjPkm3HpDs+jx9fezfXgPFaAXpxAr0ksga/EttXzwIKgxY+2TmBBNOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8+0XKQ2;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA55E606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA55E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W8+0XKQ2
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94a7abed56aso117080285a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365413; x=1797970213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=W8+0XKQ2/eWFNA4TCelxKUPuEvCuQ6xs4RQ+QtnitcO09iIIMEhGku+ABYF+HwnYLK
         w0ShuO4DMnb3LaaZb8/LpDaL+wnebkOWpFuPMqVYdEahqQh/Y5NgeqYYQuN8D02HVj48
         gr32qBn5hveQQ1Dmv3GH0xAWQgipiHgFd6dWozFMY7djLb4ZRFnZV29PLPNlT9FZ7KHK
         p4hzuGNkbvfLAGbsMB2+wHU0K1Nu6VU+5Re9Mv0BVb2O2X8rTLoM2cC2sEK/9m2QO6d0
         BazLMr/q5b2IEehHbIuzFp9tY6u+Sa0q8jrwYPQk13HAwjvkcKgPRzXHHDR7GNGQdw5w
         hBTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365413; x=1797970213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=MxBRWNlVNqV10tH3sdGTn+jpd/Pckf/Vg0KtOhqdMKiitcZt06lDY04flHLGRq75LD
         1ntLiLjvJfy78ELUUTdnQZlGz2Fk+aaF0ugN89rlAyOOzoRRoQmszhBVYKwc/4Fvn/X4
         02nOxgJa2K78JBc86Z1dtBR7OrjrJVY4/d0BVgWHw4qG34/z32N3m7/3qgPmgHg68dNS
         +ECDt+6w8icGRYfhE3pCLohZCU2BXOOatnF+HfJAtEe2WBCzDxddH1mQIHNktmR6HjFg
         al8O2tJ32gyA7P7aK/SNB5A8RxO3Ke3wv99IfqVmTcvuDmq4zNtwC4ykzCQcd0Zmj9T0
         g4yQ==
X-Gm-Message-State: AB4q+uFCxoRxH5SNdfSf6mq65H2ycr58TAiBWt6K+gAwHIn1GPp2knwc
	HF4lh08gmr67NzNnPvs35Utn1e4Wiq1Y+RK+vb8tDF0hATe5hWdRZB/qBrS+oGKx
X-Gm-Gg: AZFdTZeDyNNKuZPkXeBlDQJfD5eavDri7XyPb8HNsWD3oNPO3Ypt4EHRf/+Ou9jmuCi
	5lG2sRv4KkRWoBehqRvz+f2mF2+yMm/z35P6+rdD8tQyT+cOp1UOhpPb+PCO1Dec1OpSEXbcBUj
	fWBnUbeLBjD4J03KekUvnX/5PfHi7jyNfhJimVKrSzQGSFi1iBKcDsNVU9g3uES5PAMQKDJur2z
	sFV0PS71gjPRMRnH4cZvV9uLQG1WhEQy57v9iBirORxA6aJ/ZSMYHZ9KVCN3+etPo1EmRo9oJPI
	1LfqOoqpJRwLTNE1Mhp0DJR26rSsiceGqp2y65px56xXm16jWqnVy6Y8t08Mw9T1Nboy4i1fC4y
	FfTtnstBYV3O0zdx58Za+RljWOn/hDLyZ1llhqIM7SN6R5nnT4njhCTXEELtLdjh7/u54hYb8mj
	hehh06Z8qljsZSdXlNwtX2MLcsoS1AcwVI691tRvbEE5p/hSrO6Am5UW0vq8tcduIrs7hVpIkaL
	ve6zZ9aParXhPEQkZCKxHJgkWugjoD2lfWFztAvz/bGSGiGTLRFnpYJ4TwWRoE4aDd+u9N+zbVs
	lC+DUHNqc1b2Pr/vlfFibqiJqCDhG0R4MQJ3vt0gdES12LS7DQRAgieLVVfwbcwS2AtWiSBBBol
	yaQIQLdzu/eVljScFY7gFPTJZ/iL2I2Q7GsUERdJ8NaAIgFwoHZ/QGUPVJiprodJydrffwKKP1+
	CI8sXurN4I9OZc80zDF1lvgIZYwbdVG42m7RN9Hk0KuABK54jLlhFI7Dl5NfYTU9WUplzB
X-Received: by 2002:a05:620a:2682:b0:94a:8bf:19b2 with SMTP id af79cd13be357-94d4744380bmr54699085a.31.1797365412864;
        Tue, 15 Dec 2026 12:10:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 30/42] libsepol/cil: reject more than 65535 types and attributes
Date: Tue, 15 Dec 2026 15:09:25 -0500
Message-ID: <20261215200938.397364-30-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

