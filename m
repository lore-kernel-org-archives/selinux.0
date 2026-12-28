Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492171;
	b=gm8pJ3cYXxRRpC8ve1Gbc+n+d6blWyWsg7LY16m+oSBDJXVxCNJJ7DzT4NyXfDiHIQHa
	 alZZifLPmUG1MFSOLWeE9rwPrU0u41n5w9U2PDmemHIqS1Hb1WPSYgr94lMegwveKZI5k
	 JaWcZrVbUNeGyrrnvh2KETkN0rDPeXgOTIJkGVViCOu0O5CIlcF2pGTCF63DfFm/7xNir
	 O9Rh/Qb5kngjT5ySI9Zfr3gOxdgqicpYm0Un02WvHstd5cLSyRAIp6TSjOtVyHkLkmp2j
	 4YUPGYwcdNHrju4k4R70fMd4+3eIMAAG2U9cHRzdLBw8AiCGluRD0vB+GwTwrR9Gy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DKmDYSC47YrxqY3GMW2W2DOLlfBZdLArgcvFIn6HVwk=;
	b=LvwmXZuqPD7hLL7IMHKTX6lMDgpr3QNo+XZT08LJa5BY39PnhGDd1NmwB5a/IHtLSBQ9
	 6msE3Fo/6XuZsuXF8XT/k6kob4tS/cta7fPaUyA1fOJOa7wD0Ep8FVhvybXlKZAecfkPY
	 uonpG2xLjvdTyBht3vG4eNz9BcUxaMyTL7kddE1ZhdWmLYcrKIcPC+LBGX+DP2anNuyUr
	 sno8AewzVK3gskRKQlxpb51EqV/Q65HQHxExaaZ7lPtXdlnlhmccPuoDVwrl7T59wDrBX
	 Ao5/MBlzLNwvFOsLR7pE8lXv1aEMEOLG2mdwcJ+t4zpLYFr1ukFV5uudXWUgRQ5vSbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b2w2AM/q";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5698B606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5698B606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2w2AM/q
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952968a0784so615009685a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492170; x=1799096970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKmDYSC47YrxqY3GMW2W2DOLlfBZdLArgcvFIn6HVwk=;
        b=b2w2AM/qFGNahzG15+jAW6r8Fd+qW3Rn1Pj0O2rGr4JPNcagn04Q0Lun2XhoG+FMOx
         62+PIEOlYfuGA/VPKBz8gE3YYEQPaeFsGFiq7jJzpXM0YnD9KZ5DzL4i2VgzqJngTpg8
         ZLcHazFsjft4srfscpnOgujV0xpEvSgDxrr7iONokoP3K1cgQx4NxaywVWhtEj/7ol0d
         edeZsVnE4cmC7HZbjgbMlfFh3zULUYo5wrDVf4BJ2nYOxFNg9vIzyu/MVBDw1pSX/XiQ
         y3x7tMaK5CO27etSFG4QiA9CHoBfEYaZrv8mmLsQ43BZ6RG50LJVQDSxZcFO5br4BB3f
         tUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492170; x=1799096970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKmDYSC47YrxqY3GMW2W2DOLlfBZdLArgcvFIn6HVwk=;
        b=Ypk5ZZrSCqPSWtFxviCW0/SZZQMnMsPREvdP00vYgcVS5VP2hxKoNXedGDaynvCw7x
         frSVtQoEpTvuMtTWb1NYIS50fm/k4lJ15PhUgetg5K/SRP9LCgKndD+/IaQZQMNZrcxJ
         NxcSRtV3SB0ImskSs1d4D4wumAgEIWtW64WHKaBmEtek/GPntEB69JqSXtiC67jDHLJZ
         6qL8ELES1CG6zHzjz3sO/9MeEkUukq6930HgJzotMATZDCoJzwowdrrLEXTUdH7oNFFA
         Q+4d2hNMk3B4xcjtSRzW4jrFBC56JPfKYAa6O+VLh5pagpm5bD+tu+UhJ34aErFckc77
         DXPQ==
X-Gm-Message-State: AB4q+uGBAGh0vmEYVpL0X0ZmezBhTeXDC48ipF0dNU+gnnz0YPxI3b1T
	1AhoOIQ3JLkbhfu/9qT2vy9ky6+0e6/IgXzZ6S0HidlnFlIdz9hM/C6/DIkPJ2al
X-Gm-Gg: AZFdTZft5q0XtwBUcGRM2s9+b+3Hx10ze58RDWVkb8wCmufbwKLQbOCd0MNaw2ux7NX
	rr3GgfOLaFVxfi1SKTIS5sOflKnnbUrpLSafEn5or0R3Y3YfQ96s+VKFBMmUmdD3UiuEptqmahC
	zMYk59fvUeeMTTvJsnE16QkN4gpbgErlQaBAvNX7UyPT4S/YJUQ0T+XVBJcRGtEaFftKsfawsNU
	ySRlrRGdJZys8njo+yWDvetD+8/6dpjyK8tK3vT+37uwxOAgejB/hVqNSbDk62rbDZm+76dUayZ
	BqEylZWBQQeEANuy+V5UVvNon0h/NWwXV8HEriQJg5EENQhp975u11qdVKvvJzVEXmkEla6SIvC
	LfqALfWEnoDeAx7YxE2ZEaI59gsb63p/rgvRTDj1B2X+y8O1dkRKa8mMm8e3aoySO3fQwtjUt4V
	JZ81TdV31o84heUYK17AayI5rnRIMb27jcljvZ7xIONDe0HKmFuCFqheTsH4TG95eLMDH9uEZMg
	nfhX6H0ugXj3hMH+2gf86tgl61m73SZQ+06IGeOl8vcvTZpP8byKqB2oZkwOck0olmfGPyYiJGX
	wpKWFtlJJSxUjKmPAYPWmKiszAmwJvU4QPs3EoWocbnmBXLmdlICZuDGHPd8GmLpdwVeiLJxrZA
	5Bsz54GFQNQ+5aAl1wQ3nHQ//GkPbGjts8MYluDxiz46D+d+O464w9ghHKrKRvTYS6DlW+fHCjM
	BlA/1o6rcLqeG4w/jHOaE/Wg6Fx8CJZFyzkQnoA/G0fdAToYIPRNgdDXvSQ1dq1AKr1jMtaLThQ
	N79MG1lwskVQuVpgg==
X-Received: by 2002:a05:620a:4448:b0:953:1304:ad1f with SMTP id af79cd13be357-95628aaaf3fmr3768913885a.1.1798492170299;
        Mon, 28 Dec 2026 13:09:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 237/423] libsepol/cil: check the default level of a user against its range
Date: Mon, 28 Dec 2026 16:03:08 -0500
Message-ID: <20261228210648.3758819-237-stephen.smalley.work@gmail.com>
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

secilc compiles a user whose default level is not in its range:

    (userlevel u (s1))
    (userrange u ((s0) (s0)))

checkpolicy refuses the same user in a policy.conf, which is also
what secil2conf writes for it:

    default level not within user range

Only the range of a user is verified, and only when it has no name.
Verify for each user that the low level of the range, the default
level and the high level of the range are in that order, with the
check that is used for ranges.

Three policies of the tests had such a user and are changed.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-3H9M6793
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c             |  13 ++
 libsepol/tests/libsepol-tests.c           |   2 +
 libsepol/tests/test-cil-call-args.c       |   3 +-
 libsepol/tests/test-cil-userlevel-range.c | 154 ++++++++++++++++++++++
 libsepol/tests/test-cil-userlevel-range.h |  10 ++
 libsepol/tests/test-cil-userlevel.c       |   6 +-
 6 files changed, 185 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/test-cil-userlevel-range.c
 create mode 100644 libsepol/tests/test-cil-userlevel-range.h

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index c658198c1459..cf9ae848c546 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1004,6 +1004,10 @@ static int __cil_verify_user_post_eval(struct cil_db *db,
 {
 	int rc = SEPOL_ERR;
 	struct cil_user *user = node->data;
+	struct cil_levelrange low_to_dft = { .low = user->range->low,
+					     .high = user->dftlevel };
+	struct cil_levelrange dft_to_high = { .low = user->dftlevel,
+					      .high = user->range->high };
 
 	/* Verify user range only if anonymous */
 	if (user->range->datum.name == NULL) {
@@ -1013,6 +1017,15 @@ static int __cil_verify_user_post_eval(struct cil_db *db,
 		}
 	}
 
+	/* Named range or not, the default level must be valid and inside it */
+	if (__cil_verify_levelrange(db, &low_to_dft) != SEPOL_OK ||
+	    __cil_verify_levelrange(db, &dft_to_high) != SEPOL_OK) {
+		cil_log(CIL_ERR, "Default level is invalid for user %s\n",
+			user->datum.name);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	return SEPOL_OK;
 exit:
 	cil_tree_log(node, CIL_ERR, "Invalid user");
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 765551a68bbb..ee9b9359aece 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -84,6 +84,7 @@
 #include "test-cil-constraint-names.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-tunableif.h"
+#include "test-cil-userlevel-range.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -199,6 +200,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_constraint_names);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_tunableif);
+	DECLARE_SUITE(cil_userlevel_range);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-call-args.c b/libsepol/tests/test-cil-call-args.c
index cee60a15bb3e..b952f9fa9d0b 100644
--- a/libsepol/tests/test-cil-call-args.c
+++ b/libsepol/tests/test-cil-call-args.c
@@ -388,7 +388,8 @@ static void test_cil_call_args_disabled_declaration(void)
 		{ sens_alias, "(call label (dep_u (gone) ((s0) (s1))))" },
 		{ cat_alias, "(call clear (dep_u (gone)))" },
 		{ cat_set, "(call clear (dep_u (gone)))" },
-		{ cat_set, "(call label (dep_u (s0 (gone)) ((s0) (s1))))" },
+		{ cat_set,
+		  "(call label (dep_u (s0 (gone)) ((s0) (s1 (gone)))))" },
 		{ cat_set, "(call label (dep_u (s0) ((s0) (s1 (gone)))))" },
 	};
 	sepol_policydb_t *pdb;
diff --git a/libsepol/tests/test-cil-userlevel-range.c b/libsepol/tests/test-cil-userlevel-range.c
new file mode 100644
index 000000000000..88c92f7b5d3d
--- /dev/null
+++ b/libsepol/tests/test-cil-userlevel-range.c
@@ -0,0 +1,154 @@
+#include "test-cil-userlevel-range.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <string.h>
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+extern int mls;
+
+/* A whole policy, except for the userrange and the userlevel of user u. */
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivity s1)\n"
+			   "(sensitivity s2)\n"
+			   "(sensitivity s3)\n"
+			   "(sensitivityorder (s0 s1 s2 s3))\n"
+			   "(sensitivityalias middle)\n"
+			   "(sensitivityaliasactual middle s1)\n"
+			   "(category c0)\n"
+			   "(category c1)\n"
+			   "(category c2)\n"
+			   "(category c3)\n"
+			   "(categoryorder (c0 c1 c2 c3))\n"
+			   "(sensitivitycategory s0 (all))\n"
+			   "(sensitivitycategory s1 (c0 c1))\n"
+			   "(sensitivitycategory s2 (all))\n"
+			   "(sensitivitycategory s3 (all))\n"
+			   "(level inside (s2 (c0 c1)))\n"
+			   "(level above (s3 (c0)))\n"
+			   "(levelrange named ((s1 (c0)) (s2 (c0 c1 c2))))\n"
+			   "(macro setlevel ((level l)) (userlevel u l))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(allow t self (file (read)))\n"
+			   "(sidcontext kernel (u r t named))\n";
+
+static const char *const ranges[] = {
+	"(userrange u ((s1 (c0)) (s2 (c0 c1 c2))))\n",
+	"(userrange u named)\n",
+};
+
+static const char *const valid_levels[] = {
+	/* equal to the low or to the high end of the range */
+	"(userlevel u (s1 (c0)))\n",
+	"(userlevel u (s2 (c0 c1 c2)))\n",
+	/* between the two ends */
+	"(userlevel u (s1 (c0 c1)))\n",
+	"(userlevel u (s2 (c0)))\n",
+	"(userlevel u (middle (c0)))\n",
+	"(userlevel u (s2 (range c0 c2)))\n",
+	"(userlevel u (s2 (not (c3))))\n",
+	"(userlevel u inside)\n",
+	"(call setlevel (inside))\n",
+	"(call setlevel ((s2 (c0 c2))))\n",
+};
+
+static const char *const invalid_levels[] = {
+	/* sensitivity lower than the low end or higher than the high end */
+	"(userlevel u (s0 (c0)))\n",
+	"(userlevel u (s3 (c0)))\n",
+	"(userlevel u above)\n",
+	"(call setlevel (above))\n",
+	"(call setlevel ((s3 (c0))))\n",
+	/* lacks a category that the low end has */
+	"(userlevel u (s2))\n",
+	"(userlevel u (s2 (c1)))\n",
+	/* has a category that the high end lacks */
+	"(userlevel u (s2 (c0 c3)))\n",
+	"(userlevel u (s2 (all)))\n",
+	/* inside the range, but c2 is not associated with s1 */
+	"(userlevel u (s1 (c0 c2)))\n",
+};
+
+int cil_userlevel_range_test_init(void)
+{
+	return 0;
+}
+
+int cil_userlevel_range_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile(const char *range, const char *level)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "range.cil", range, strlen(range));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "level.cil", level, strlen(level));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+static void test_cil_userlevel_range_valid(void)
+{
+	size_t i, j;
+	int rc;
+
+	for (i = 0; i < ARRAY_SIZE(ranges); i++) {
+		for (j = 0; j < ARRAY_SIZE(valid_levels); j++) {
+			rc = compile(ranges[i], valid_levels[j]);
+			CU_ASSERT_EQUAL(rc, SEPOL_OK);
+		}
+	}
+}
+
+static void test_cil_userlevel_range_invalid(void)
+{
+	size_t i, j;
+	int rc;
+
+	for (i = 0; i < ARRAY_SIZE(ranges); i++) {
+		for (j = 0; j < ARRAY_SIZE(invalid_levels); j++) {
+			rc = compile(ranges[i], invalid_levels[j]);
+			CU_ASSERT_NOT_EQUAL(rc, SEPOL_OK);
+		}
+	}
+}
+
+int cil_userlevel_range_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_userlevel_range_valid",
+				test_cil_userlevel_range_valid)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_userlevel_range_invalid",
+				test_cil_userlevel_range_invalid)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-userlevel-range.h b/libsepol/tests/test-cil-userlevel-range.h
new file mode 100644
index 000000000000..9a6ddac426a4
--- /dev/null
+++ b/libsepol/tests/test-cil-userlevel-range.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_USERLEVEL_RANGE_H__
+#define TEST_CIL_USERLEVEL_RANGE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_userlevel_range_test_init(void);
+int cil_userlevel_range_test_cleanup(void);
+int cil_userlevel_range_add_tests(CU_pSuite suite);
+
+#endif
diff --git a/libsepol/tests/test-cil-userlevel.c b/libsepol/tests/test-cil-userlevel.c
index 7e1531b51ccb..d1518dfad082 100644
--- a/libsepol/tests/test-cil-userlevel.c
+++ b/libsepol/tests/test-cil-userlevel.c
@@ -118,11 +118,13 @@ static void test_cil_userrange_conflict(void)
 {
 	check_conflict(one_level, "(userrange staff_u ((s0) (s0)))",
 		       "(userrange staff_u ((s0) (s1 (c0))))");
-	check_conflict(one_level, "(userrange staff_u ((s0) (s1)))",
+	check_conflict("(userlevel staff_u (s1))\n",
+		       "(userrange staff_u ((s0) (s1)))",
 		       "(userrange staff_u ((s1) (s1)))");
 	check_conflict(one_level, "(userrange staff_u (low (s1 (c0))))",
 		       "(userrange staff_u (low (s1 (all))))");
-	check_conflict(one_level, "(userrange staff_u ((s0 (c0)) high))",
+	check_conflict("(userlevel staff_u high)\n",
+		       "(userrange staff_u ((s0 (c0)) high))",
 		       "(userrange staff_u ((s0 (c1)) high))");
 	check_conflict(one_level, "(userrange staff_u low_low)",
 		       "(userrange staff_u low_high)");
-- 
2.56.1

