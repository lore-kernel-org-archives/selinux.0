Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492146;
	b=A13FH2BrK7S6qiGtPAFcyOzJDcJcNKNKcjkyTjRbV1qgvtLF3pUGbMTSoXEwTUDrKIvY
	 8QrkOY8rXHsXXOhgMMJOyEWYcyyDw/aqwXGriUQ9j+E2h1NaVkB7yk/GV3OAHOMVSHEux
	 myr+V7q+swO2Xiy6V5qmVXWyLQZzul+Ljl3ZhteGuGhcAExMbKBMN9cMpgf7Omdmc+oLv
	 kY9AD+S7KebF6C0vWDFpqo/xB1FPZLHrjDl4MqNgb/VOxCkgU89WwwrLs/ZiI8mma+w4T
	 owL0QIxHmC1M2EvJbVZWmytDcnDWMP+bHYPbWQTUG3IY0qlcsEL6RrZ61e70uLo3klg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wT02iHUBigR4SIZ3ySRbDUgycXUWs3wK6qHAze7L+gU=;
	b=z+hSKdHatWsFgs1BNpejPB1jSSReB0n8N5QpxcAIbZyAsaZ6MOBKJPGU96IDJeQlUSAn
	 cpbwQGiti604+jP0IiB6SiTvmOKCu5PnyILbobI//8SLR8kcpbfnZu1dhndL8TY42u6Q+
	 AR7GEtRYGkQ4hW2BOoRT7Tz5aFMG5Jrkxf1rm5q6EaABwCtmQij7tyCoAQsDjESNkNnMm
	 ZSDdAFgz+qWavVL/O1BIVI/QlLJKbbEqgpqd9U5uaQTTdRMMguwZmBWUlLTR6U8Xih8Ka
	 cUsSDk7vwNqHXKF5pwlaRKg9eBnBQcfINmqdtG1/4Eod7qP5KPYlj1SUBma4E0NUtiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVOxyl3N;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963F3606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963F3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MVOxyl3N
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-96409406075so169605685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492144; x=1799096944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT02iHUBigR4SIZ3ySRbDUgycXUWs3wK6qHAze7L+gU=;
        b=MVOxyl3NZ1eKEsYVagmNUj0cCixwYcZbhAJoLceTwI/AYg07M0Ut2Di5XGRFbTcTCA
         vrkm5zYQvhS/Al6pjBHSRqtyBQAqZlsPEuws4mwETUCsXlUgVAJAeTa6443527OGkeHp
         DpJI9S9kbiVdp4CLkEqfNyOy33dRHWywKbuycQCTVC1Rsz7NukSh0FYTebWW9wTENtBc
         QlsQSw5Vl1U8ti0PLJBCDBV7FTJCJiKXTokphiyCEUjHAQIqXk0TvKBbpgKvSDZKMIN5
         VCiy7h4tuo2DDImyXNXvoiQg2xfK+UlqVAxm/r09C/inYo80nDgGV4QqD/U9GY0euIU5
         La7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492144; x=1799096944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT02iHUBigR4SIZ3ySRbDUgycXUWs3wK6qHAze7L+gU=;
        b=TgUV0GORzCZFAobFqNylqtlVkArAjJRcW1GBUQay888nVLPamNkYWSBiy5/agqlwRf
         DBIzzCh+gZ13YqHpXGBCzFnlYTPc4+coI45wx/p60UeNb8v3mxPp5b6PxbJcRhD9HG05
         Ah69REMlCcq89lUpdMs49siKbFYxrb5uXPwSWtPrAxrYcypRk2M9nBoIy/XkrcHAVDTd
         TD3DaalXbrSK9YEys+BagTf4fQGJOviebF1/g05Wj5ckDMYsDUIIglICZmQJoEVXSypg
         XnyJQdzfPZv45a4nYNfCFtQlLHDF92SZxcBD6/n5swtnjrDNYQJ9AzD6aRsPWs/fqNW5
         o+Tg==
X-Gm-Message-State: AB4q+uEg04IDYsPAqDt95VLQueiuSVxgXkJ9Ql9sAw716aTO+46BVdzA
	s054WC2fZQCJtA7B2LkA+2kETOHZqCTXHm5h2q5Tq7SAD+58G8CPJJmmZC3/rgpO
X-Gm-Gg: AZFdTZc/qWK94uZ42+xwwuTM9D1mEDbFzYxdOsM1EZGsevD+MvN6a+5HesA9IUelVVI
	etPF/BJimR7XafaWQ5QHgZqSIw/etUI6DYPypUVJ/z/l5L2Da50JciIiNAoeU4WEn18Z97XykRo
	piHDaWQMdNeh9DDYTF+CbVAZl5wURlA+/Ui8k8MoC/4wmIsNGNBOfVEgC8jEkOOljtxglV6jruv
	0TezaAiLg0rvadjY/5kII1532deZzzMBlm4fqZ4AUa0aONOF6PP0G6+AgVEAOxjiC9H6QPo7WGo
	12YAJ1AAH/OI//ZLgmer8BEPWn4A13709w5vQfL4efdFMV3OiyVlGCJErctZxVgCxHFqnz5lFMl
	JpqjeoI/pAthuqsjBu2EE5+rwpV4LRK+nXhiTQOpYD1/EbkCVPvkg/tSA998466tcTJQDsUlkhz
	irl36VCOI+L0AXTn47Kys+gyAkyo+9TzO5fsKnP+v0FFli53KQyx7O+KI26WkgpcP7ujil6q1o/
	/EwRqRiksSAfPbb/fjh6dGyEHCVQpL3lL7yNikuvikdwvWPwJ4GMvJGrIRES8W3FpbNo+fX63+T
	rQdbxLml401zZ7S1psn+eYRpaBxxZJa6JaorNKi6Uv3iv6mDqKGmNd1LpFp+RFRVcvKQTCDaZ0M
	6ZBH3XLeO3bRl2tl4UqSsSwJvZ5OmHAfUPAFT3xgGhYABmTQriJZM+OpfGOOsTB9BMd3PqVw91W
	2pjk5b6IK7V8IWg/l7iOZLgC6jPKE1V5UNwqP/fgnBXsLwHlpKza9icrQ4Oq7K4FVo6R+/CrAGB
	Vs4zudYyfcg6ylONA==
X-Received: by 2002:a05:620a:17ab:b0:94a:4246:d608 with SMTP id af79cd13be357-9562a7bdd9bmr3950189085a.15.1798492144535;
        Mon, 28 Dec 2026 13:09:04 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:04 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 192/423] libsepol/cil: refuse an empty string where the policy needs a name
Date: Mon, 28 Dec 2026 16:02:23 -0500
Message-ID: <20261228210648.3758819-192-stephen.smalley.work@gmail.com>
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

secilc compiles statements that give "" as a name,

    (typetransition init_t var_log_t file "" app_log_t)
    (netifcon "" CTX CTX)
    (fsuse xattr "" CTX)
    (ibendportcon "" 1 CTX)
    (genfscon "" "/" CTX)
    (genfscon "proc" "" CTX)

and, for Xen, (devicetreecon "" CTX), without a message.  libsepol
does not read the policy that is written, as a string in a binary
policy must not be empty.

Refuse the empty string: in the check of the names of netifcon,
fsuse, genfscon and ibendportcon statements, which is now also made
for the path of a devicetreecon statement, for the object name of a
typetransition once it is resolved, so that a name given as a macro
argument is covered, and for a genfscon path when the policy is
built, where the path that stands for a wildcard is known.

Fixes: 8673854fb8b7 ("libsepol: fix overflow and 0 length allocations")
Reference: ANT-2026-TKWSX9RE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c       |   5 +
 libsepol/cil/src/cil_build_ast.c    |  10 ++
 libsepol/cil/src/cil_resolve_ast.c  |   7 ++
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-emptyname.c | 154 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-emptyname.h |  10 ++
 6 files changed, 188 insertions(+)
 create mode 100644 libsepol/tests/test-cil-emptyname.c
 create mode 100644 libsepol/tests/test-cil-emptyname.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 4a32d27c6b6e..c5e99cf30c99 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -4333,6 +4333,11 @@ int cil_genfscon_to_policydb(policydb_t *pdb, struct cil_sort *genfscons)
 			       name_len);
 			new_ocon->u.name[name_len] = '*';
 			new_ocon->u.name[name_len + 1] = '\0';
+		} else if (cil_genfscon->path_str[0] == '\0') {
+			cil_log(CIL_ERR, "Empty genfscon path for %s\n",
+				cil_genfscon->fs_str);
+			rc = SEPOL_ERR;
+			goto exit;
 		} else {
 			new_ocon->u.name = cil_strdup(cil_genfscon->path_str);
 		}
diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index c7c42c076068..3a6eaf44544c 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -61,6 +61,11 @@ static int cil_verify_ocon_name(const char *name, const char *what)
 {
 	const unsigned char *s;
 
+	if (name[0] == '\0') {
+		cil_log(CIL_ERR, "Empty %s name\n", what);
+		return SEPOL_ERR;
+	}
+
 	for (s = (const unsigned char *)name; *s; s++) {
 		if (iscntrl(*s)) {
 			cil_log(CIL_ERR,
@@ -5252,6 +5257,11 @@ int cil_gen_devicetreecon(struct cil_db *db,
 
 	devicetreecon->path = parse_current->next->data;
 
+	rc = cil_verify_ocon_name(devicetreecon->path, "devicetreecon path");
+	if (rc != SEPOL_OK) {
+		goto exit;
+	}
+
 	if (parse_current->next->next->cl_head == NULL) {
 		devicetreecon->context_str = parse_current->next->next->data;
 	} else {
diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 8959df7d73a2..4bae0ea6cfa6 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -777,6 +777,13 @@ int cil_resolve_nametypetransition(struct cil_tree_node *current,
 		nametypetrans->name = name_datum;
 	}
 
+	if (nametypetrans->name->name[0] == '\0') {
+		cil_tree_log(current, CIL_ERR,
+			     "Empty typetransition object name");
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	rc = cil_resolve_name(current, nametypetrans->result_str, CIL_SYM_TYPES,
 			      db, &result_datum);
 	if (rc != SEPOL_OK) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index e33d34fdef48..35c44982b3aa 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -66,6 +66,7 @@
 #include "test-cil-permx-classmap.h"
 #include "test-cil-ocon-range.h"
 #include "test-write.h"
+#include "test-cil-emptyname.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -164,6 +165,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_permx_classmap);
 	DECLARE_SUITE(cil_ocon_range);
 	DECLARE_SUITE(write);
+	DECLARE_SUITE(cil_emptyname);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-emptyname.c b/libsepol/tests/test-cil-emptyname.c
new file mode 100644
index 000000000000..5110ca809859
--- /dev/null
+++ b/libsepol/tests/test-cil-emptyname.c
@@ -0,0 +1,154 @@
+#include "test-cil-emptyname.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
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
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(context ctx (u r t ((s0) (s0))))\n"
+			   "(sidcontext kernel ctx)\n"
+			   "(allow t self (file (read)))\n"
+			   "(macro m ((name n))\n"
+			   "  (typetransition t t file n t))\n";
+
+int cil_emptyname_test_init(void)
+{
+	return 0;
+}
+
+int cil_emptyname_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Tell whether the compiler takes the statement on top of the base policy.
+ * What it takes must also be readable: writing the image reads it back.
+ */
+static int accepted(int target, const char *cil)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	void *data = NULL;
+	size_t len;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_target_platform(db, target);
+	if (target == SEPOL_TARGET_XEN)
+		cil_set_policy_version(db, POLICYDB_XEN_VERSION_MAX);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "test.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK)
+		rc = cil_build_policydb(db, &sepol_db);
+	if (rc == SEPOL_OK) {
+		CU_ASSERT_EQUAL(sepol_policydb_to_image(NULL, sepol_db, &data,
+							&len),
+				0);
+		free(data);
+		sepol_policydb_free(sepol_db);
+	}
+
+	cil_db_destroy(&db);
+
+	return rc == SEPOL_OK;
+}
+
+static void test_cil_emptyname_typetransition(void)
+{
+	const int target = SEPOL_TARGET_SELINUX;
+
+	CU_ASSERT(accepted(target, "(typetransition t t file \"a\" t)"));
+	CU_ASSERT(accepted(target, "(typetransition t t file \"*\" t)"));
+	CU_ASSERT(!accepted(target, "(typetransition t t file \"\" t)"));
+
+	CU_ASSERT(accepted(target, "(call m (\"a\"))"));
+	CU_ASSERT(accepted(target, "(call m (\"*\"))"));
+	CU_ASSERT(!accepted(target, "(call m (\"\"))"));
+}
+
+static void test_cil_emptyname_ocontext(void)
+{
+	const int target = SEPOL_TARGET_SELINUX;
+
+	CU_ASSERT(accepted(target, "(netifcon \"eth0\" ctx ctx)"));
+	CU_ASSERT(!accepted(target, "(netifcon \"\" ctx ctx)"));
+
+	CU_ASSERT(accepted(target, "(fsuse xattr \"ext4\" ctx)"));
+	CU_ASSERT(!accepted(target, "(fsuse xattr \"\" ctx)"));
+
+	CU_ASSERT(accepted(target, "(ibendportcon \"mlx5_0\" 1 ctx)"));
+	CU_ASSERT(!accepted(target, "(ibendportcon \"\" 1 ctx)"));
+}
+
+static void test_cil_emptyname_genfscon(void)
+{
+	const int target = SEPOL_TARGET_SELINUX;
+
+	CU_ASSERT(accepted(target, "(genfscon \"proc\" \"/\" ctx)"));
+	CU_ASSERT(!accepted(target, "(genfscon \"\" \"/\" ctx)"));
+	CU_ASSERT(!accepted(target, "(genfscon \"proc\" \"\" ctx)"));
+
+	/* Under the wildcard capability an empty path is written as "*". */
+	CU_ASSERT(accepted(target, "(policycap genfs_seclabel_wildcard)\n"
+				   "(genfscon \"proc\" \"\" ctx)"));
+}
+
+static void test_cil_emptyname_devicetreecon(void)
+{
+	const int target = SEPOL_TARGET_XEN;
+
+	CU_ASSERT(accepted(target, "(devicetreecon \"/soc\" ctx)"));
+	CU_ASSERT(!accepted(target, "(devicetreecon \"\" ctx)"));
+}
+
+int cil_emptyname_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_emptyname_typetransition",
+				test_cil_emptyname_typetransition)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_emptyname_ocontext",
+				test_cil_emptyname_ocontext)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_emptyname_genfscon",
+				test_cil_emptyname_genfscon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_emptyname_devicetreecon",
+				test_cil_emptyname_devicetreecon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-emptyname.h b/libsepol/tests/test-cil-emptyname.h
new file mode 100644
index 000000000000..9be8a62f5647
--- /dev/null
+++ b/libsepol/tests/test-cil-emptyname.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_EMPTYNAME_H__
+#define TEST_CIL_EMPTYNAME_H__
+
+#include <CUnit/Basic.h>
+
+int cil_emptyname_test_init(void);
+int cil_emptyname_test_cleanup(void);
+int cil_emptyname_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

