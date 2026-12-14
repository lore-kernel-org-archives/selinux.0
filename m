Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276843;
	b=CG1LxAbFFr/fHnqaSnU80rjPsEARebKmv1iKeHxgxm+rz2ZpCWbz0l8Qgbw4Cd8mGpdl
	 f/33usXJm3o9KVppk9s+fsQOIfjQR533u2cXquZCC7XGqF7O6teuQRPiwkLGpfK9vgiFF
	 jlTxj5DUSbLD7vQbzrH/RxnTSAQO2TSJi9LKv9/Wikp56ZyLWzRQJirrw+sgGcIOk0jPR
	 2kE1IpWrZel3ycnAF1XSNIy1pv+WHHgiqH6/fJZgrubEY9qyaVSVEA9W802Ro4EO3c6O4
	 ETlXdaV2F0UQSx81cBsMxtqYQ+J4HRX8gpLAonw0o6TWrnPVQTeBdcaCrhPIxkZyPPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
	b=TuhSiKcyb4nLYOsG53R9QSvA2fH7sQGV5jPasp+7C0+j6njvtnfLT35iogXEVE2tY3Sc
	 D4AMUdvfp8J+YkRGKLc/Mar5CbKknvhIqm+kI1MzfYQ/OCUo4ooi7EKOgdvKzgtS90VDW
	 TRw6yXCWJ+cWEV999GYkx2WkrsN1MTwa5vyLFwqbFUeEw9AWtxgsIz5vWOmSB+TCFeiNA
	 qIt2R3NUD03G1J394DpjNwtMbJYnrCH8xAluBpUkr8qed5YT6e7UpwoOqfj1DtHCldvbb
	 KRTSfzeX6EVSL10Y0gCCV3INYNeyzobY0BXmnVOEG/TiHctvszhv9mBQ84JU5JQeqdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFX7DfLt;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04E9606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFX7DfLt
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56030093250so174181cf.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276842; x=1797881642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=nFX7DfLtx2rQbiu0bb1Zn5OM3188cZm3F2fLWirBgK3Fd2qqG3soN93aGC/bU1WlaP
         TkEk4AwtLP+uotHLqTOYBsZFQJf0O3bHuufJOB8FMMks5iinUbHcqVfFQ5XOZepGEhj2
         /dijmllAib5vWDo6KlQJIu3G0GaDFJubEV3LHY8PnZSGmme4Iwm45+KF7j/LMxt7I/2b
         +pYj6mdOq/XCpBb1HFcF0JccsbkI40XJavfZwfJZBmrBzAFe9Rg/epFAOx/X44g5Vw8T
         bDdQX7K64qVGmyxiLS89NdVExt0zLaDN/APyIsNUg4x3oKWfCDpe2gzY/VkBEllsuMPT
         Slhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276842; x=1797881642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=ccP0di/2TZ+FjxA8KyMU0L4Kk1IzGH/wHC3HauMHUHsBiBwQY6nDSAbhY0eMig7PKc
         bJcZdDfHBS9prwPXZgJxKV/tR78IZZa5R8nF7I/c8i6CBHTz1VG8FprHZD+qza5aXAwF
         6Vg9PYc393ZMDnzuE0ieA/ZS4OcVkVJ72pnk7rtd46jJzxsDifHToRllRW37IIj+TyE/
         gw2GB3nb+wM3YQvRPsVsNIUzMMQnfAuaF7EgNjTsvtFGQegjxVnIcOMCRcRPR5mVSKKj
         HByIItlEojdHj421iu0hY5P/vWgrU7f4PDQNVUs9YbAmXbcIHzdzVXZhxoh2/pQXIC3a
         pE9Q==
X-Gm-Message-State: APuU4Z+sFH4iFQGm7dCeqpuEbFbBPco6LhHhLWuQ2M8PBjqRtUHmfkSW
	F1myF1ii8FkBQ63gizZo5FKqU85U+rrMgX5XaPDhKN/ranD87rfYZIztpXRN5yP7
X-Gm-Gg: AZFdTZfUVuWoIPk0ihxwofoou75yLwzIFll4wFjm53w53sXAY+Lk8KJ9BstsZCZr7yw
	E1mhSFQnOtqZxf47ZKb7p/Hx3bsPswWl4oT29ILVzsgcBejTW3yQVn10VVna+I+B6QZMNoT2+Ub
	fesX3a63z+3h1n4Wn14QBi6a4BTSCzVEe9G3d9TzP2YbuMR5LA6sOSsvOE96kYTp4wJWTzRZLl2
	24LPBtFLKLgbnV7ZqZURSO7wTfhfrWMc2rUeuETNf3AM4LfVDDVEWsGskGQUhPi1AubArLdeaJB
	pobN2T+qqihaXzl2PwrD38mbuHj7FMD8hDgGmjTpKoZCIf7IAz/O1xpkXLUQPjlm5YdRjptTt6L
	wsQwAj95QlWeylErM2J9/rRaiYVyBW6I8Bjo9Kctq5Tm3dR99FdTTxG/XA4iUd5jxiBbXXmxORz
	DdopnAE8oKtQiVHdf4n0INY65Nc79/ddTABlC7FkP9gS+bPUmuBck0DP009Yvm0BZ8K6og7nLUW
	jXdApU1o1qRE28r6EPAw4ABxY8IA9ex4uTMw+IRV9PZu5Y0k5PTi0Hc6/w1JfWqCgLUAv92oInZ
	NuB76LPSCBnJY7FarPqCi3Q2iwEGWVl/c3ZbN6oi7r3iPuHf6V8XSdBGiLYUPcgYwblZQNvf1/q
	XmEFrN/+fO3ks4hjNyKRctn9w4g44kP4GtGsb6Ib5JqPHbg4kuzc/GEw2nD1138Jc4s0AKU+9U+
	mMNCw8pGwfYnUvuKx1BtM5Y4cm5AOGVxY9EVsZ2DWPxITsJoARC7IDHQp2CradE0o182gI
X-Received: by 2002:a05:622a:17c9:b0:537:deab:6b1a with SMTP id d75a77b69052e-5602fe02c6emr1094261cf.51.1797276841594;
        Mon, 14 Dec 2026 11:34:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.34.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:34:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 21/33] libsepol/cil: reject more than 65535 types and attributes
Date: Mon, 14 Dec 2026 14:32:40 -0500
Message-ID: <20261214193253.234257-21-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

