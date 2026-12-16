Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437743;
	b=h5t+McFMefy2QS5VvrxlVJ7/3a9khVDR4jKsSTbfQyQAs3aKsgiW/8BsTS2ex2jfVUix
	 u0lqHNPzfybrVjz44Sw+6WPz1l3oGYN2iXD2uo+3lk5s1EZqFUP91/Eq+bvJWI5eb28U2
	 LiPZR9QfQEoFxkgPDWSKrlnSJURA+mfm4cUzMzbIC33VXMgszBNvdxaIxO4/XQ4KsEVEF
	 f1ok0mKOQ+KQ/R5KX2xM1mcbzpIrErTfWKJ7uplOOFKXzWO8gWo7XpkLsjE6EA1IOn/QX
	 Yt61LhaKfpYy+KnrDZ7LXNRD8sbDyHEkXiJme/D9xrnVLySzWoTJWMuSryHV2cr38hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
	b=d733AeZR7BPGUSFQ7duulcwjh7JGdxVLDTrN/i8cfsEmLnBEWZrSdNCNmu/svDHyFEv0
	 x9l/2zeZQmx+tmUtEqgFoC+JLOrpoqtQNt2ExC2tIzmFy3A8brEzQKpuUedKVEo4qCY7H
	 s8dj0+gb9qtrMrcpe/1Vp3FwAmDzsg9Map0gmac7jtMSjzFWW0pdcjaWdfee6N0QvKry+
	 pkd9dhHcy3n0izpR1OrNvl9nHnFVRNEoA0jqh6Qir1qRPFS+gXqY1dBZfdMIhkGd052hR
	 QtW4deryYXbQUQIntwkPyTqqlSf+HR5a2lSn5/KVrOOFvH/1tkesrXWLa6zFXGO2QIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neygMdWE;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C1F606A32C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=neygMdWE
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-923f3cc84f5so15590916d6.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437742; x=1798042542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=neygMdWELY9BA/7kUP1QP0pZdTS23GrwVo9TzEOrYYzuoBxn1P8y1ON4RZUs8MjzEs
         SVrTiOgE5rXFi95VOEnlsTiZLsOwkVM8cElu+Yw0y5OebxMk2Y2703O4+Ia7Pfj+szE/
         sEIv3CzMRJjociHr/4qx0tKRjrPj+dDNy9WelmlGmRYnX2HMjGxGs8pRnqB39PD9Ah2y
         ky52lRg7vTCxaHWpORe8pDTS9JAvcNidHlcrOtk2q5KufbbgLtaQD00u7ssZVwPIQ+TJ
         6bX7yKxtJggvYgrAQ0aVg0Un1DhUWVghgDb/+7mFELOkY0LhmJdd7xDeay1W/5JIxcl4
         tT/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437742; x=1798042542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yn4P8MLvugKXedqn9XW6rivtwlwVoFKHx7Uzhdq9MVM=;
        b=RRxO14gcN3wLPlMatTDHaus3LVSJkSZUPx0OgQ/8mZ7qlt7M4F0edOk0tmeNFxQSaK
         ATqZxRiWOa7w9BMZRx+sMqliU35NuEiGAu39avhsTKWoc7gSYX8vBihlG196sk7m1Q8V
         g0bjf0c9tIOUAsfEAFSVI7v2HOpMrmVCNrXP7ABJXNgVvZFdaWEGcaMzoUP6Y19yKoSe
         JaRStjqejnxh/Pndxhs0RsDLcAw18kEkUzNvpwO1Ss6qWP7Hp8+1x0wEaVFjoDg2II62
         PpziwpPtuMlP8Q3NyK/rAnwUfC6UdZ6JFpaSGdrSm4HEq2870cP36MUbOqWEy3l4jGyF
         pG0g==
X-Gm-Message-State: AB4q+uEWtzctVGznfxeSfpT8Hy8rJmbqY4s0ZJYQsGsunRQnRAlLlPN6
	/vmHi+LXAB//6uhggWCf1Z76y9RLJ2U9PahcGmIuafzjMwIBxiqRF0J1OCrYSec3
X-Gm-Gg: AZFdTZfTBxcn2syc2HbJTiMAfmNrXWCYmPNKHYl939okE9dhJz7BjPdgzgz2uGOvh6v
	8wfR1ZQ+W2zpFt/kbUhPZXPmmpxC6F+OtLNTsFyGg6yShFZcX26lt9HAfk932+KQnoA4YB9d5Ei
	lb1sKwnZbakg+wVN3TZAz65I8xtQ8m9sVZ30SlnTMXOjflWeHB9z0+W/iObVFBbl7dOtrzkUnnx
	53m8gvgjVyvalbOIvphFn33TtlNP6LuHMdJBgjkArv6JpsaQXiVzYlEnMuskHTPtqBt1jMrVswf
	mvUpLXxeyEj8GrKl8AoU3SkOLnYnYhmnLwoAlV0FC2qFPrfrqLgqmUXo3Xdq+6Ygp7VAsZ4DY2d
	RmXnVPxrnlgGAEcuRVrvualQuV3CBsjD6nXOXMd+BgpVFC0V+GJ7RLtaKMvtCtXStRUMTgf/3VR
	B67KXax0H/25/KIVlJGAt88IJrQ/NAVaR+U3XWZHMTySaib/cFyxzkBmiixrlwTbY4K5xtTWkvr
	sWklbdBw6RADb9u7SN33iS309e90QVJXe/aym6JXYuAX0glwaEvTOOCvd7FNnNrSswtmaCYQsi7
	/QL6hYVbrLG3SXAP22VuQdQM4hAYCwNcURo8VjjjmVQDDL8dwb6kP2b9YJpQKueF4ZqBKxdsPDd
	v3PJ+bunXubTUc9DnGbrErSawP2bJNArGFoKDuili7MCQGD3IqLQb7XxBBHUtg6XJzSDVlKlclL
	cZnNa16RW1CCnni8vgDHq7iEDpVhui2NikNeKWTjqM1erBt6R4GF0Gn4t9scY03c97hOUU
X-Received: by 2002:a05:6214:1310:b0:921:e0f6:f780 with SMTP id 6a1803df08f44-924367dee5emr47392586d6.33.1797437742262;
        Wed, 16 Dec 2026 08:15:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 23/34] libsepol/cil: reject more than 65535 types and attributes
Date: Wed, 16 Dec 2026 11:14:58 -0500
Message-ID: <20261216161510.920406-23-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

