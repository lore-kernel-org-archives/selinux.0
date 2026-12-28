Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492130;
	b=ShycFM+iw0MzKWbo/vrSkE/rxMvSYVukW6Ru40YdNPuKvtgBnill1BrpHMXGzJ8dT4wx
	 JjId4RhAIoTEhtAPnFnIxd4cnCjeK4pJahiZgLsZW7dUuAlauTLffh1dSuE/QDmZGIBlN
	 zbcdphzErAgQAonD7r1qxVevAVrGdQxz14f3OPtwXJxdSFlww5rvPwCa5vNdEiBDrvrVy
	 mIFo7rY4jMvz3Zg8BdDvzfe9nmqVcH4tSAJ3XsW91OO2mMvisNsYrgtA6ptsMoDM7Ftdu
	 TLBaXgM7P9UETWHpFd5BTOHhpjd/IXf9Rz+I+xMWzIAJmLG1iG5rcWhCdXYuAe6opsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z/8Wm3u0azJruxt/revYKKShISWZRVj3O0yWsZqqhbI=;
	b=M5iBlp+1/0BQFDdnUDBRTkqbgY+B267xR7dnfMHt76wDrviOlqUr821KvGdrOXeLNsuC
	 xelbpfmxo7VJ4Onrrbjf1p7jsNrZQIKwzhQMH9/2l3hTab62VmuNkLGeitmOFjcmwGN7S
	 19M425GqvInP1ZbMbfwV6SoVcFg7sQ3tO5cXKI3UIZQV2KgownvBoWNyFG1LjToQrK3AS
	 CmxX8z/5U9eQT/VXUMM4xbRxniNuMBzVs1QpKW8/aNmsVwB9uylxLrWsv02pNkXe+Cjx/
	 GsAxRMESl4JJUvjo1G/lu0B2rm5GXeEa5+GkTF38Y+XpkH2emb/0xiuKBxd9j2USWHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDUlVvXm;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06AA606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D06AA606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDUlVvXm
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c3441515fso736683085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492129; x=1799096929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/8Wm3u0azJruxt/revYKKShISWZRVj3O0yWsZqqhbI=;
        b=mDUlVvXmjCRk7UU5GKTkbFxqiokqXKeNGcWOetIam7flAot0Hp6HrFglroIlDTtvUQ
         V32jo4db4J6kzkV3+0TkopzcsayZLI5Oj+5vZya2waaZKQp13o2UKir/EwbKV7qqQYoG
         6ZVUqn00bkC5hcHDqNrSfRsFXPQ9LAzCCrnxjp400SMa65VcphIEgzxrr51G+AI1FXs+
         LsqjfRrk3UY7FubTQqjtbxG0i5+gz74rHjLiIDmORMFry4LvqweJ3BPlAv/FG8p+sIDm
         rAdPc63OXsY/4fuOPQ6afdXZ1iJ5obZg1GzDTLsf5qojfOd0aNlxnbt4Y/rQRUcHYP+Z
         dVSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492129; x=1799096929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/8Wm3u0azJruxt/revYKKShISWZRVj3O0yWsZqqhbI=;
        b=2tH2PAB3ePPOPEouN4Lvjky6BrrG+ZJG2iwcTVuEverbrOupWUYetTZ118NVMxH8fu
         sCShwpHfMFS9y3BGkXjZAAJseHOp/2PJfGEw2rVFvBkW9wYCXGBUVShUvLyaOjSWSOo0
         XVKr9zDl5IOJz44G+7U3Naw2YMirWwuZvMNP7HTkNWdMmpOETATfIUXKxdzSKAEbiTKr
         D2vbDo6yb7Djqo9Ot1HSHz38RKJz9Lh1VIu8DJci/AoiEDC9SfGENHm47GOT21dBgNg8
         l1GfplHeFZkmxO8yiHl3V8cqtjf5TsJtb7F1WMm56PQ29h1hfemXcxKr/fMwmMH/G6Or
         D6HQ==
X-Gm-Message-State: AB4q+uFBh52MEsSkjoZ3KeSAXXu/ohm01mUqkuu6siwQiVeFgNdhnDNg
	dt9w6wQkOD6FTIWWXZ98sHaNixhGwY1H81tfIvD9jxWsn/SdicC0LKbWsmdfw9/N
X-Gm-Gg: AZFdTZdZIefPUPl1sUT4Q1Z2uafvqD6woFZC9BS7n6mwmTxKwcxpui6X69MMKqSmb19
	ueoXrH0N8MuWJnkhRNfi3rKP4mzJDlQpr8AkeTEvn9SzdkLSP93OZhKQ5ObvoA5eZDePVExnAuJ
	0wxczk2lGEkx4ao9ekzoU7maY9Y3IjZA0BjCWXftOvCxq0+kudjIlMrQj5UJIDb3ZNFt7IeorCI
	hb6+LHniMuKr5oRnG38rxyhjTvb6NkhgFr4LSVXD0OZqdFiWzwlekhRXVItjaFekM8eyFWLsjkG
	znLupdV8qX3KUxqF5b+hqP99Ec0X51NudBvB0EFuk9DNzT5ydk2usDubtDUW4XaUlcQWbxmqyTv
	GLCs9Juovao/REukWwqN+Vhv4kiixLQN7d/VF0c0qfw8vK3i7xCaVEk7bi7jhRccraJqzKX2OAT
	phhTUPingcGUUnsRaGnkKF5DlRJ2o2EW+epFMEBDRzy5Tz91hwY5+mQjwWBDvsxXJvU7sCaghxD
	Ha2zFyPW0qLs7Qooy8pvPUGuzdxFW5T63+VbngCybAZ38n2BnFrcYKvXkAV94QI6O5Ub1T/6sjv
	CmUCDlR3GeH7Bq3/yWjalNktFvVtRcgsgFTuaVQt4IUSEkx12CfkAyvfu8r37lygj5mQNMBlT+Z
	zRMlUqfLPM2Z+fj9W/XgoxI/DqDrC5XASH3y6RR6kHluI9wkK88ulzBtgheiBroPfhEvv20gvJ6
	2JEdmzL3a6MrvVd8z0jxNsRFwlVWHqoG7fgIY6Ktlo/YxyOGSgGpZM9MtOIWl/zfxs8YAb
X-Received: by 2002:a05:620a:170a:b0:94e:5e7b:3308 with SMTP id af79cd13be357-955a2ef3416mr3945807585a.43.1798492128841;
        Mon, 28 Dec 2026 13:08:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 166/423] libsepol: write no category order for a policy without categories
Date: Mon, 28 Dec 2026 16:01:57 -0500
Message-ID: <20261228210648.3758819-166-stephen.smalley.work@gmail.com>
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

A policy with MLS need not have a category.  For such a policy
"checkpolicy -b -C" writes

    (categoryorder ())

which secilc refuses:

    Invalid syntax
    Bad ordered declaration at policy.cil:10
    Failed to build AST

Write the statement only when there is a category, as is done for a
module that is converted to CIL.

Fixes: 70a480bfcd46 ("libsepol: Add ability to convert binary policy to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/kernel_to_cil.c                  |  8 +--
 .../test-kernel-to-cil/no-categories.conf     | 22 ++++++++
 libsepol/tests/test-kernel-to-cil.c           | 54 +++++++++++++++++++
 3 files changed, 80 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/policies/test-kernel-to-cil/no-categories.conf

diff --git a/libsepol/src/kernel_to_cil.c b/libsepol/src/kernel_to_cil.c
index 32de7b07788e..e67a28508e8c 100644
--- a/libsepol/src/kernel_to_cil.c
+++ b/libsepol/src/kernel_to_cil.c
@@ -1075,8 +1075,7 @@ static int write_category_rules_to_cil(FILE *out, struct policydb *pdb)
 		sepol_printf(out, "(category %s)\n", name);
 	}
 
-	/* categoryorder */
-	sepol_printf(out, "(categoryorder (");
+	/* categoryorder: CIL does not take an order of no categories */
 	prev = NULL;
 	for (i = 0; i < pdb->p_cats.nprim; i++) {
 		name = pdb->p_cat_val_to_name[i];
@@ -1084,13 +1083,14 @@ static int write_category_rules_to_cil(FILE *out, struct policydb *pdb)
 			continue;
 		if (prev) {
 			sepol_printf(out, "%s ", prev);
+		} else {
+			sepol_printf(out, "(categoryorder (");
 		}
 		prev = name;
 	}
 	if (prev) {
-		sepol_printf(out, "%s", prev);
+		sepol_printf(out, "%s))\n", prev);
 	}
-	sepol_printf(out, "))\n");
 
 	rc = hashtab_map(pdb->p_cats.table, map_count_category_aliases, &num);
 	if (rc != 0) {
diff --git a/libsepol/tests/policies/test-kernel-to-cil/no-categories.conf b/libsepol/tests/policies/test-kernel-to-cil/no-categories.conf
new file mode 100644
index 000000000000..47aa7d969de5
--- /dev/null
+++ b/libsepol/tests/policies/test-kernel-to-cil/no-categories.conf
@@ -0,0 +1,22 @@
+class process
+
+sid kernel
+
+class process { transition }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+sensitivity s1;
+dominance { s0 s1 }
+level s0;
+level s1;
+
+mlsconstrain process { transition } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : process transition;
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s1)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-kernel-to-cil.c b/libsepol/tests/test-kernel-to-cil.c
index 6bddc61ff71c..44c27a99eaee 100644
--- a/libsepol/tests/test-kernel-to-cil.c
+++ b/libsepol/tests/test-kernel-to-cil.c
@@ -2,6 +2,7 @@
 
 #include "helpers.h"
 
+#include <sepol/cil/cil.h>
 #include <sepol/kernel_to_cil.h>
 #include <sepol/policydb/expand.h>
 #include <sepol/policydb/link.h>
@@ -70,8 +71,61 @@ static void test_kernel_to_cil_mls_aliases(void)
 	policydb_destroy(&expanded);
 }
 
+/*
+ * A policy with MLS need not have a category. CIL does not take an order
+ * of no categories, so none is written, and the CIL can be compiled.
+ */
+static void test_kernel_to_cil_no_categories(void)
+{
+	policydb_t basemod, expanded;
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	if (test_load_policy(&basemod, POLICY_BASE, mls, "test-kernel-to-cil",
+			     "no-categories.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_cil(out, &expanded) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "(categoryorder"));
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(
+			strstr(buf, "(sensitivityorder (s0 s1))\n"));
+	}
+
+	cil_db_init(&db);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(db);
+	CU_ASSERT_EQUAL(cil_add_file(db, "policy.cil", buf, len), SEPOL_OK);
+	CU_ASSERT_EQUAL(cil_compile(db), SEPOL_OK);
+	cil_db_destroy(&db);
+
+	free(buf);
+	policydb_destroy(&basemod);
+	policydb_destroy(&expanded);
+}
+
 int kernel_to_cil_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "kernel_to_cil_no_categories",
+				test_kernel_to_cil_no_categories)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "kernel_to_cil_mls_aliases",
 				test_kernel_to_cil_mls_aliases)) {
 		CU_cleanup_registry();
-- 
2.56.1

