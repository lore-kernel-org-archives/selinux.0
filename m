Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492136;
	b=LN0a9AFq0RksXcTQdcQnd1fFDLLkkFYh+onkhG1q8pNZSfvKlkhBvowQ70+HxCiojiuz
	 bJjMVnZ4QR0zuZd4lxhAkWGl6EnQnox58UaiHzSCoVTyyLcSpge9+WqPTBAkjr8vzMYVG
	 9aqauAPFsOcosnIfrQW92nqa3Kv7jHne7tePsTayAryrEP91DQbFAGRetlD7F6uZCG568
	 B32EypUuMydrfwmpiUrsEKLS5SfL3Y806wn2dABt/Qc/3nIx5WxtqxFjVdk6+OxcJAfn2
	 UpP0Rd1E5Fsn5VyxjADEjr34opM3XFZz4mJL5YOjA2vIZPuCF+Jb8+m0c1XYqlr/o4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X1WS1zyQLKrW5v7aifLUV0fEBLF5MFdZV2ZPjFX1kRU=;
	b=gaoZ+QQjPXhtGwS46DvqGWZXCU3VRLCsFNHa1ZR59gzZ/+6opXn92BU4dBrCKrXAQq2g
	 7+FS76cpYwHX/xrfO1Gip/eNS5hNvHDqPZacLHgj8sXkY0byqOpgJyGsZot1k+eAInG68
	 vIuZKawUfzdobzh8MLXQVJMNAHbUByQYJmXdnrXkvyY8GUE7ReMmyFWeC/YF1bKhOrgmP
	 m645/dgWFg92AFgpGT9Krtj/TrmBRofBjPRFUbxzbvEXMR9YLe5sodELcS4bYplPsr4CC
	 i3zm17RBO4F2xP6b+M9vP/zNLZh+gw8HvZMLSDNnUYC/yFwcb6iTQ9Z34HuIYD8wAvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MsxCpU9;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE8B606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE8B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0MsxCpU9
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so448420085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492135; x=1799096935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1WS1zyQLKrW5v7aifLUV0fEBLF5MFdZV2ZPjFX1kRU=;
        b=0MsxCpU9GdmOGoPuTV8TNroZNtGZbNYEtFiEG/80L/+/NFLvFDVrnFB8TErTVHD3D0
         XkyQGZ3aqu81BR6bsBbshiZing21eyFIH4x8Q9WKO90Zi7sf1J3pElefzHhqZJ+JZwxP
         b/3MHYtw65kXsPpq3Xt1WiBnodxAlKdDQ0D/JjFackRV8NEe9n0Nja5G69JTeeqxD+je
         1dzAvv2FZ8NjS1FMOF7ZYPzEfdo6AxqfFvc7qrEMNnMUnnkJdh9bm/iAYr7NmElE6+uT
         DlTjxofLs1ypPdEC2uQH+zyQD7shrvVrzFS9sEV2c6iF1Gqc5Tsr8eppG2LdXLKU2BYy
         L1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492135; x=1799096935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1WS1zyQLKrW5v7aifLUV0fEBLF5MFdZV2ZPjFX1kRU=;
        b=EJlW6SjiSl2oKLryqC62KFRKoGo5AT0ircuhjfa4nYHxpzOfo6KU5mCR8Kl4lqUysK
         RufcUBft85HfnfuxIvEA096cJ2VwzEpqs253QEhvZTqWYrpi0R6PFXB+4q9I5awwE7ey
         JCnIxZbMsT3wqM2fF8YEGd/srmo38nkN7XygXkxDs8LiyjNOo/e5A4CK8s4XVyWQBGuK
         WZahxxR1Ti5Y3ro22hT88sal5Fovly08R17iJ6xPVt5WAYnnAS1KPXemwtp/Z3NqC54U
         AdzdpubfNVu5tswJF5G3FfRs5WNqhLQB2PGx+5z3uE9YDUXP40AFb5BkAJiFS1A/zVe4
         RvdQ==
X-Gm-Message-State: AB4q+uG1xvi6Jm3cAYCI5/HcpvJXuoo09dPjCbMXFwKGTBtujJThu9F/
	wtyo+Wmd9rEYkGGGLtOWSjWkLU3d+Ww9EG64rtA+unmvCOY8tHVlgGauIHq9CzIQ
X-Gm-Gg: AZFdTZe3ymE7sBw31BWBdM/Yv2jK7W56JMeVCxLAcYiBg7lHcnWh2pT82gWsyMEsRq/
	9l+dohsBygYuxsfO9WvyU+a0ZEGzccvlldjZDFyFWzd/MrfRtMo+/ileyv0AaSBjKOUCjv7n4Wk
	yucbYrIvpQDjk+0syvpCboNUFYnDkyG7c4PfW4YyDBcRw0U3SSKMbcaaoVSowmMFWqoPKDD0Mlx
	p0UCtk1Rro9poNAlzshbTHoCEJORC+DR0g8A8PL4tiAlpJELzg7oMJuDAvULHJ1+NzP6pSX5yek
	yfEdlbcwSrmUQZk2T8JNaRgZMaMdZOdrp5SA5Wi4xRsY4tz8E+jntmL79HD6GpvOPcQ+dD1Dj8/
	tvObnEo6F3SoOXOsAmabMUSeh1yZJ3xSZDIXnIR2uDUQG6boO3y2MzTz5x/5oJ/fBbkt1f+Db9D
	mHlQeC5FxnasQoP/jfGIGMD5QSKMLhLbfrBwqkRaC8USXP3E3T0ZgB10g50fSPaF/P+aaK6H7xv
	isR7AzScnARsMJ9aXtfMbCIACYvyXFpZSvb1YhReoqNV6kYXbGFOBPV3qZlSt0/N1Y/26uTQv64
	DJOtRQYWiccEHRdlBYMYtT+HLBKL3Mm5Sgc43tQF56jg9oL6tlTuAe+KjcQYmKsNq55f7ItUWS6
	kXK4iMgD2Wf+k9zZIiCGydDLFZ9f3vJnx17VEHrsvSwSQwnAID7n9tKigvED+XPctQeyjYyOZ/p
	P7qdxfQa1cfEC3ziRtyuz+eBYgyvimhQwd6x2OAXSQEDrCAveTheHqR1scKoZtg1T171yW
X-Received: by 2002:a05:620a:c41:b0:949:3066:5551 with SMTP id af79cd13be357-9562ec8de23mr3561631585a.79.1798492134763;
        Mon, 28 Dec 2026 13:08:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:54 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 176/423] libsepol/cil: write an extended permission rule once per mapped class
Date: Mon, 28 Dec 2026 16:02:07 -0500
Message-ID: <20261228210648.3758819-176-stephen.smalley.work@gmail.com>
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

For an extended permission rule on a classmap,

    (classmap dev_files (io))
    (classmapping dev_files io (chr_file (ioctl)))
    (classmapping dev_files io (blk_file (ioctl)))
    (allowx app_t dev_t (ioctl dev_files (0x5401)))

secil2conf writes the name of the classmap as the class,

    allowxperm app_t dev_t : dev_files ioctl { 0x5401 };

which checkpolicy does not know.  secilc compiles the rule for each
class that the classmap stands for.

Write the rule once for each of these classes, as is done for the
type rules.

Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Reference: ANT-2026-BEB4M3BO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c            |  32 ++++---
 libsepol/tests/libsepol-tests.c          |   2 +
 libsepol/tests/test-cil-permx-classmap.c | 116 +++++++++++++++++++++++
 libsepol/tests/test-cil-permx-classmap.h |  10 ++
 4 files changed, 149 insertions(+), 11 deletions(-)
 create mode 100644 libsepol/tests/test-cil-permx-classmap.c
 create mode 100644 libsepol/tests/test-cil-permx-classmap.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 88fb0b96c306..4ef2364c036d 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -1185,7 +1185,7 @@ static void cil_xperms_to_policy(FILE *out, struct cil_permissionx *permx)
 		kind = "???";
 	}
 
-	fprintf(out, "%s %s {", DATUM(permx->obj)->fqn, kind);
+	fprintf(out, "%s {", kind);
 
 	ebitmap_for_each_positive_bit(permx->perms, node, i) {
 		if (need_first == CIL_TRUE) {
@@ -1279,6 +1279,9 @@ static void cil_av_rulex_to_policy(FILE *out, struct cil_db *db,
 {
 	const char *kind;
 	struct cil_symtab_datum *src, *tgt;
+	struct cil_list *class_list;
+	struct cil_list_item *i1;
+	const char *class;
 	unsigned int s;
 
 	src = rule->src;
@@ -1302,20 +1305,27 @@ static void cil_av_rulex_to_policy(FILE *out, struct cil_db *db,
 		break;
 	}
 
-	if (tgt->fqn != CIL_KEY_NOTSELF && tgt->fqn != CIL_KEY_OTHER) {
-		fprintf(out, "%s %s %s : ", kind, src->fqn, tgt->fqn);
-		cil_xperms_to_policy(out, rule->perms.x.permx);
-		fprintf(out, ";\n");
-		return;
-	}
-
-	for (s = 0; s < (unsigned int)db->num_types; s++) {
-		if (cil_notself_other_to_policy(out, db, kind, rule, s)) {
-			fprintf(out, " : ");
+	class_list = cil_expand_class(rule->perms.x.permx->obj);
+	cil_list_for_each(i1, class_list) {
+		class = DATUM(i1->data)->fqn;
+		if (tgt->fqn != CIL_KEY_NOTSELF && tgt->fqn != CIL_KEY_OTHER) {
+			fprintf(out, "%s %s %s : %s ", kind, src->fqn, tgt->fqn,
+				class);
 			cil_xperms_to_policy(out, rule->perms.x.permx);
 			fprintf(out, ";\n");
+			continue;
+		}
+
+		for (s = 0; s < (unsigned int)db->num_types; s++) {
+			if (cil_notself_other_to_policy(out, db, kind, rule,
+							s)) {
+				fprintf(out, " : %s ", class);
+				cil_xperms_to_policy(out, rule->perms.x.permx);
+				fprintf(out, ";\n");
+			}
 		}
 	}
+	cil_list_destroy(&class_list, CIL_FALSE);
 }
 
 static void cil_av_rule_to_policy(FILE *out, struct cil_db *db,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index f48620d05e36..70b23aa29fed 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -63,6 +63,7 @@
 #include "test-cil-levels.h"
 #include "test-kernel-to-cil-cond.h"
 #include "test-cil-empty-cats.h"
+#include "test-cil-permx-classmap.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -157,6 +158,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_levels);
 	DECLARE_SUITE(kernel_to_cil_cond);
 	DECLARE_SUITE(cil_empty_cats);
+	DECLARE_SUITE(cil_permx_classmap);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-permx-classmap.c b/libsepol/tests/test-cil-permx-classmap.c
new file mode 100644
index 000000000000..d5845748fa0f
--- /dev/null
+++ b/libsepol/tests/test-cil-permx-classmap.c
@@ -0,0 +1,116 @@
+#include "test-cil-permx-classmap.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static const char policy[] =
+	"(class chr_file (ioctl))\n"
+	"(class blk_file (ioctl))\n"
+	"(classorder (chr_file blk_file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type app_t)\n"
+	"(roletype r app_t)\n"
+	"(sidcontext kernel (u r app_t ((s0) (s0))))\n"
+	"(type dev_t)\n"
+	"(boolean b true)\n"
+	"(classmap dev_files (use))\n"
+	"(classmapping dev_files use (chr_file (ioctl)))\n"
+	"(classmapping dev_files use (blk_file (ioctl)))\n"
+	"(permissionx named (ioctl dev_files (0x5)))\n"
+	"(allow app_t dev_t (dev_files (use)))\n"
+	"(allowx app_t dev_t (ioctl dev_files (0x1)))\n"
+	"(auditallowx app_t dev_t (ioctl dev_files (0x2)))\n"
+	"(dontauditx app_t dev_t (ioctl dev_files (0x3)))\n"
+	"(neverallowx app_t dev_t (ioctl dev_files (0x4)))\n"
+	"(allowx app_t dev_t named)\n"
+	"(booleanif b (true (allowx app_t dev_t (ioctl dev_files (0x6)))))\n"
+	"(allowx app_t dev_t (ioctl chr_file (0x7)))\n";
+
+static const char *const expected[] = {
+	"\nallowxperm app_t dev_t : chr_file ioctl { 0x1 };\n",
+	"\nallowxperm app_t dev_t : blk_file ioctl { 0x1 };\n",
+	"\nauditallowxperm app_t dev_t : chr_file ioctl { 0x2 };\n",
+	"\nauditallowxperm app_t dev_t : blk_file ioctl { 0x2 };\n",
+	"\ndontauditxperm app_t dev_t : chr_file ioctl { 0x3 };\n",
+	"\ndontauditxperm app_t dev_t : blk_file ioctl { 0x3 };\n",
+	"\nneverallowxperm app_t dev_t : chr_file ioctl { 0x4 };\n",
+	"\nneverallowxperm app_t dev_t : blk_file ioctl { 0x4 };\n",
+	"\nallowxperm app_t dev_t : chr_file ioctl { 0x5 };\n",
+	"\nallowxperm app_t dev_t : blk_file ioctl { 0x5 };\n",
+	"\nallowxperm app_t dev_t : chr_file ioctl { 0x6 };\n",
+	"\nallowxperm app_t dev_t : blk_file ioctl { 0x6 };\n",
+	"\nallowxperm app_t dev_t : chr_file ioctl { 0x7 };\n",
+};
+
+int cil_permx_classmap_test_init(void)
+{
+	return 0;
+}
+
+int cil_permx_classmap_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * policy.conf has no notion of a classmap: an extended permission rule whose
+ * permissionx names one has to come out as one rule per class it maps to.
+ */
+static void test_cil_permx_classmap_policy_conf(void)
+{
+	cil_db_t *db = NULL;
+	char *buf = NULL;
+	size_t len = 0, i;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "policy.cil", policy, strlen(policy));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "dev_files"));
+	for (i = 0; i < sizeof(expected) / sizeof(*expected); i++) {
+		CU_ASSERT_PTR_NOT_NULL(strstr(buf, expected[i]));
+	}
+	CU_ASSERT_PTR_NULL(strstr(buf, "blk_file ioctl { 0x7 }"));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+int cil_permx_classmap_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_permx_classmap_policy_conf",
+				test_cil_permx_classmap_policy_conf)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-permx-classmap.h b/libsepol/tests/test-cil-permx-classmap.h
new file mode 100644
index 000000000000..5c798807c3f6
--- /dev/null
+++ b/libsepol/tests/test-cil-permx-classmap.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_PERMX_CLASSMAP_H__
+#define TEST_CIL_PERMX_CLASSMAP_H__
+
+#include <CUnit/Basic.h>
+
+int cil_permx_classmap_test_init(void);
+int cil_permx_classmap_test_cleanup(void);
+int cil_permx_classmap_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

