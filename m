Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492135;
	b=TV9oIEH2MAZaksr1s29vDTNrYF3rVnFcGEEQvYwLM0xmxG9EZc1nCR+iedZCL/9bCS5d
	 m2T4jchheFW08YlbXq6/nqyjbgm+orvTTB0DNXM84SL0sUo+f68YZTsK1myO0AN3uW8qq
	 b4Ny62J8EGyDGqgPCr/9lL8SFbfV8n8nxmtY/aRvxYWGmWW4h2l41UJlsHLEBw9DFQdTW
	 tRN+7qqowJfqpypllV42Qun7pcrc4H0qiILALCMFoikznXMH3BfdWdJAG+rkNgEw+0r+h
	 qLh3nyAd58Ow1hhxNYiaHXiMdpUbKKaXJ/BgEzg/DpcFD84AGhLFjKtDEMPfS441M/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXllix2yd7/Ka/3m/o18VWbR3f54n39cMp8krQ3nJXM=;
	b=d2h25m3Y/vV8feoPOFu0ZMauVrlHsemICYJ4xhwsqXWmUdH/boDtde5DlWyD6ac73trK
	 K5O44dRGD4LfWizNqnXYob/5h4wWmnGH7/EtncriGQiDrU1S8NWrpHPZSrDFi59uHlfT0
	 ZtDEYGiqZYAVBussi9an/Xu4XgrmALcoBSE6lJ2LMsBvfL5MqSXyJfB0/BKwjdhZqhROx
	 8by6K5E/5N3B1MdHRUadZNNCfKpfu0QJSsvTLnrFDemZSzv/ib9vDNwf/DlAFjlCJMRFN
	 yKrPYEHJ+zgS8JX0BxNBMrW1ZatBvYO8sUKwmc31azo/J7t9qdAtK9J89nQiLsmY9Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzqWZSas;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF95606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF95606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzqWZSas
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b098d8ce5so448419385a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492134; x=1799096934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXllix2yd7/Ka/3m/o18VWbR3f54n39cMp8krQ3nJXM=;
        b=lzqWZSasiLLU1g7yMINe2x2IX21K3bbGL5zwiIwdo49pUC6qXasDqVFU7GkQZjCV6D
         Tx+fDoVmgPawItm8qMHoacHFzfIOePtmuEQLsljGNvIRd9tiimqWz5cz0Ov9+AK+I4gq
         nMzy6vS5o0dYlqWYcHFoAL6t7ZOE0eDMQjKI6Z7Z6rQyq44Mvj6r/CaE4hYWooy62y8+
         pfaJdk/1W4b2i8K6AmGyr8iL4FeoCgw6C6ltxi5Czfv0dX04DrkLZUtzaVGN9HVNkU3e
         wSNSMXQLP8K+kL9zSDjW7npFD4dEsOY3Vj/74IRut3iVjVJu43Yi4td+CiIMVGoqj6yE
         kldA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492134; x=1799096934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXllix2yd7/Ka/3m/o18VWbR3f54n39cMp8krQ3nJXM=;
        b=cx8AzJDKRHUU49XEmicA0rDrxbQ3jMlAO6TW+Mnzp2k/PBzWT2B14oUXYUrVJnA1hP
         cYv37RvbJ/k3uVpDRIQkmZPs9QrQZsB92uepJKZG1GMZA3HAfMAjiekq78jRsallrGtJ
         5o8OgTp6ubbbJnXCdvyVNZV9Opb9Dt5SJIiEz6lL5P7g1vqLsoLs3Guq754B96EyOtp+
         5pUWKXgKSQmCv4gotjZ3hziy4Ts3alyhGTe8FPwgjBJl9MUfSwnYvZCrzufTzm5tlajK
         XgEtAOgWqsyG3oBVkd7kQmhPVo0/gyryGzq2z/YdZ/FSJLmsT7tKh/+Yz8BQlPAX+UYO
         PCXg==
X-Gm-Message-State: AB4q+uEZZnIaWLOPJX6akfX9nURoVzlcZGNzmCKJGPDiHQeYk4J47Vc/
	2GDnpig7MXN3NOEMEsrPDtVdTWmvDFJeuaD46xTr5q1py0lp04rgYwqj6evhYS6Y
X-Gm-Gg: AZFdTZcVmKytMPJ3RHtKWTa/8ulKAfiQSnUtL+rnMjP+pUC3mB9G4mUyPzNWWcQrKAE
	4Xbdb8AU/j3nrupGcjs87xQ2FQ6r33Ef3TWx4w/rHJUuK3a2/jtPmN4jKPlGhvADrDDclh9O3+B
	2qi8CBlC+A/16DucAruATqcaHxEIDghL2yZ0Q5wqiT9Fsy+6Kn7VxRSV+5QdbSTBG+j0hYKn7H7
	YruSCEVH0EzJqKSQNCmsLaaEeuXrXuIJCjppJ/P0KMt9q0uOWL9NcEQptgAkjdh5oA/up6hU6DT
	BYMlvywE/NUK6B5+uN4lkH9AwlHBZsfv9doSQPrEFqw/A6Kf1E+Ayb9EayPY+qYLTLVSYvB/d45
	+hpuYuREVWWcaO1RLAWhaW1xVLBd096DV9mdg9ykRoLPHCOn/XYKzJFVlX+A2Q7xUQlGyObENEO
	Ye3xdL/vwPGgiGF/DTimRBksaqQoGi+4B7fFGTk3zl9FXPeB60EDeglgI67qFRWP2iWOq/LVVE9
	1vHfQOb+vMVpUNkF22nys74QioeV8D6ROojjQIIxOUmw4h4GR7v5KovdRKlDb7SqWWqiuhvcrJN
	ieLwJ1o99T4TKOO52NRPsckjjaxYt1UJPv4c2D8syizDfZ4WZ08nCV3SUn3KMdy6hMDv9Ect2Ek
	0s3NqysQ6hOrEUNjfqUqbP/nw2aHMyc0ZRbLp4a8OfnoG4twCeQVtO1FI41a+cVtHJw8xjtfonZ
	J+E4GQq4GX3E9d6ug9Z+dapHuplAUUtaUkxwWQX0Ac8GNQi/nBUsRf1WKVDXXh1QAfQOG3
X-Received: by 2002:a05:620a:a19b:10b0:94c:945c:9a10 with SMTP id af79cd13be357-9562e0f6432mr2547123085a.50.1798492134183;
        Mon, 28 Dec 2026 13:08:54 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 175/423] libsepol/cil: write no ':' for a level without categories
Date: Mon, 28 Dec 2026 16:02:06 -0500
Message-ID: <20261228210648.3758819-175-stephen.smalley.work@gmail.com>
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

The category set of a level can evaluate to nothing, e.g.

    (categoryset empty (and (c0) (c1)))
    (filecon "/srv/empty_set" any (u object_r t ((s0 empty) (s0 empty))))

The level is then written with a ':' that no category follows, as in
"u:object_r:t:s0:", to the file contexts, to seusers and to
policy.conf, where a context is not valid like that and checkpolicy
reports a syntax error.  The binary policy has the level without
categories.

The writers take a category expression that is not NULL to have
categories, but an expression that evaluates to nothing is an empty
list.  Write the ':' only when a category follows.

Fixes: 1b3b36aeecf2 ("libsepol/cil: Use empty list for category expression evaluated as empty")
Reference: ANT-2026-YAMZM4OR
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil.c               |   4 +-
 libsepol/cil/src/cil_policy.c        |   6 +-
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-cil-empty-cats.c | 146 +++++++++++++++++++++++++++
 libsepol/tests/test-cil-empty-cats.h |  10 ++
 5 files changed, 163 insertions(+), 5 deletions(-)
 create mode 100644 libsepol/tests/test-cil-empty-cats.c
 create mode 100644 libsepol/tests/test-cil-empty-cats.h

diff --git a/libsepol/cil/src/cil.c b/libsepol/cil/src/cil.c
index a98b62ed1553..4de6313bfeb5 100644
--- a/libsepol/cil/src/cil.c
+++ b/libsepol/cil/src/cil.c
@@ -1662,7 +1662,7 @@ static int __cil_level_strlen(struct cil_level *lvl)
 
 	str_len += strlen(lvl->sens->datum.fqn);
 
-	if (cats && cats->datum_expr != NULL) {
+	if (cats && !cil_list_is_empty(cats->datum_expr)) {
 		str_len++; /* initial ":" */
 		cil_list_for_each(item, cats->datum_expr) {
 			struct cil_cat *cat = item->data;
@@ -1719,7 +1719,7 @@ static int __cil_level_to_string(struct cil_level *lvl, char *out)
 	buf_pos = sprintf(str_tmp, "%s", lvl->sens->datum.fqn);
 	str_tmp += buf_pos;
 
-	if (cats && cats->datum_expr != NULL) {
+	if (cats && !cil_list_is_empty(cats->datum_expr)) {
 		buf_pos = sprintf(str_tmp, ":");
 		str_tmp += buf_pos;
 
diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index e1c450c151fd..88fb0b96c306 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -196,7 +196,9 @@ static void cil_simple_rules_to_policy(FILE *out, struct cil_list *rules,
 
 static void cil_cats_to_policy(FILE *out, struct cil_cats *cats)
 {
-	const char *lead = "";
+	/* A category expression can evaluate to no category at all, so the
+	   ':' that follows the sensitivity is written with the first one. */
+	const char *lead = ":";
 	struct cil_cat *first = NULL, *last = NULL, *cat;
 	struct cil_list_item *i1;
 
@@ -244,7 +246,6 @@ static void cil_level_to_policy(FILE *out, struct cil_level *level)
 {
 	fprintf(out, "%s", DATUM(level->sens)->fqn);
 	if (level->cats != NULL) {
-		fprintf(out, ":");
 		cil_cats_to_policy(out, level->cats);
 	}
 }
@@ -1011,7 +1012,6 @@ static void cil_levels_to_policy(FILE *out, struct cil_list *sensorder,
 							CIL_DATUM, cat);
 				}
 			}
-			fprintf(out, ":");
 			cil_cats_to_policy(out, &all_cats);
 			cil_list_destroy(&all_cats.datum_expr, CIL_FALSE);
 		}
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index a59ddece682c..f48620d05e36 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -62,6 +62,7 @@
 #include "test-cil-in-macro.h"
 #include "test-cil-levels.h"
 #include "test-kernel-to-cil-cond.h"
+#include "test-cil-empty-cats.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -155,6 +156,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_levels);
 	DECLARE_SUITE(kernel_to_cil_cond);
+	DECLARE_SUITE(cil_empty_cats);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-empty-cats.c b/libsepol/tests/test-cil-empty-cats.c
new file mode 100644
index 000000000000..a2c9d83b0c19
--- /dev/null
+++ b/libsepol/tests/test-cil-empty-cats.c
@@ -0,0 +1,146 @@
+#include "test-cil-empty-cats.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+/*
+ * "none" is a category set whose expression matches no category. Wherever a
+ * level refers to it, the text form has to be the sensitivity alone: the ':'
+ * belongs to the categories and must not be written without any.
+ */
+static const char policy[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(category c0)\n"
+	"(category c1)\n"
+	"(categoryorder (c0 c1))\n"
+	"(categoryset none (and (c0) (c1)))\n"
+	"(sensitivity s0)\n"
+	"(sensitivity s1)\n"
+	"(sensitivityorder (s0 s1))\n"
+	"(sensitivitycategory s0 none)\n"
+	"(sensitivitycategory s1 (range c0 c1))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(userrole u r)\n"
+	"(roletype r t)\n"
+	"(userlevel u (s0 none))\n"
+	"(userrange u ((s0 none) (s1 (range c0 c1))))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(allow t self (file (read)))\n"
+	"(filecon \"/a\" any (u r t ((s0 none) (s0 none))))\n"
+	"(filecon \"/b\" any (u r t ((s0 none) (s1 (c0)))))\n"
+	"(filecon \"/c\" any (u r t ((s0) (s1 (not (all))))))\n"
+	"(portcon tcp 80 (u r t ((s0 none) (s1 none))))\n"
+	"(selinuxuser alice u ((s0 none) (s1 (c0))))\n";
+
+int cil_empty_cats_test_init(void)
+{
+	return 0;
+}
+
+int cil_empty_cats_test_cleanup(void)
+{
+	return 0;
+}
+
+static cil_db_t *compile_policy(void)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, 1);
+
+	rc = cil_add_file(db, "policy.cil", policy, strlen(policy));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	return db;
+}
+
+static void test_cil_empty_cats_filecons(void)
+{
+	cil_db_t *db = compile_policy();
+	char *buf = NULL;
+	size_t len = 0;
+
+	CU_ASSERT_FATAL(cil_filecons_to_string(db, &buf, &len) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_STRING_EQUAL(buf, "/a\tu:r:t:s0\n"
+				    "/b\tu:r:t:s0-s1:c0\n"
+				    "/c\tu:r:t:s0-s1\n");
+	CU_ASSERT_EQUAL(len, strlen(buf));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_empty_cats_selinuxusers(void)
+{
+	cil_db_t *db = compile_policy();
+	char *buf = NULL;
+	size_t len = 0;
+
+	CU_ASSERT_FATAL(cil_selinuxusers_to_string(db, &buf, &len) == SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_STRING_EQUAL(buf, "alice:u:s0-s1:c0\n");
+	CU_ASSERT_EQUAL(len, strlen(buf));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_empty_cats_policy_conf(void)
+{
+	cil_db_t *db = compile_policy();
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "level s0;\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "level s1:c0.c1;\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, " level s0 range s0 - s1:c0.c1;\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "portcon tcp 80 u:r:t:s0 - s1\n"));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
+int cil_empty_cats_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_empty_cats_filecons",
+				test_cil_empty_cats_filecons)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_empty_cats_selinuxusers",
+				test_cil_empty_cats_selinuxusers)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_empty_cats_policy_conf",
+				test_cil_empty_cats_policy_conf)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-empty-cats.h b/libsepol/tests/test-cil-empty-cats.h
new file mode 100644
index 000000000000..52c2dfd4710c
--- /dev/null
+++ b/libsepol/tests/test-cil-empty-cats.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_EMPTY_CATS_H__
+#define TEST_CIL_EMPTY_CATS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_empty_cats_test_init(void);
+int cil_empty_cats_test_cleanup(void);
+int cil_empty_cats_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

