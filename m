Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492153;
	b=zGun8N6NjF3IZZAoPYWN/uc7BxXlDozZ+vTpE914+SvpUHLV8PPeN1hkPbD1VMNBGVm2
	 svCdE8hg1sZwqRt4BDz3uXBstu4nC6EmwRs4JahwQJEAWZ/LSdnTRDcfaHJ8BuwDEJgWB
	 4HTAdclEBYRmHPxYW1w350gfGjXMtj58ysIfrVP6kT9k2ln2OWtmH5Ofd+3Oiqe2zTuzV
	 TmvPONAVFF0SfDyLhIQFU5Y2ROD3nRXRnx0sRvfxm0L5JRrZjQccN2kmzOZW4GgWJWY+K
	 sg4SzOWDqR1kt31c0nx3h42LyHW7xbR4/ywJS7QJloGgU/o7TQmFuhRz7nPUTbeQiFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=St8+vMeDIQXAHWXHROjFYQkqzHO4PjWOh66e4YmLIik=;
	b=y+a75LyHLWXBLma7gcFjZhmWdGiwBy9PX8XR5zDyAibttH4b8XThUPb+A75D7009kZtR
	 sBlwmlbM00dLBYGLsEsqceyFetu8KE+cRCu40CSgAi4M/QulZ4ZV8qDsYrswOvQJokBts
	 hC8nIV/GKfy4IBfp/nGOCdEZ6jC8YGy5NIHy5qpgTsbLv9xEGDzlBqs5G6+75eqdusq3k
	 4RTQKtxhkCzDyKI3nz4F540mKknuztBpzI7kFnTOM/EyRvBz4snq8/TJhsv22HVPZXnmX
	 J6UVI73ALS75Fth84kuUr7p6wwEzl/QeDUC0Y4J76CUXaEKkYpSxhIpVZG5sJthHskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+slx0av;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A55606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A55606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+slx0av
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c649bfee7so428147885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492152; x=1799096952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=St8+vMeDIQXAHWXHROjFYQkqzHO4PjWOh66e4YmLIik=;
        b=V+slx0av9K4Pv4rlB6yvD8HrBBezU/LFD36fAJwS49n0pICrKFCXbtBAezAamwiGqo
         c2Qqh5xLfPncp4SMcxR3fFOvAWg/HYTlHkcakdrtiEyuE8vFWhHbKQz3P5ZYu2NGBNPr
         1DwI9RjHWFv0lcWZZQBA6BfPvLjmjzKrpGyFZ3dHtcsEYXu/NvP4p0Q0LA37cVa07cib
         EahREAEhnb52+DF+Xkxtg5v4uO+41P+xFvbx2gxq9BvxwH1+dcNGQXoCUTFaJRH2QGp8
         DcVHLoFZq0mjOzi/HLDVRaYt9s+dqudjCEbloUIHun/sphP6fCY6Nx616QfXprvrWoT+
         wftg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492152; x=1799096952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=St8+vMeDIQXAHWXHROjFYQkqzHO4PjWOh66e4YmLIik=;
        b=HHOh2nAYtwQng3GZmhLQ3KDC4D3NYsUDJT08niunjVJOkFD5J5DDpGUzchF6zz9Qnh
         lARDywf7iumNeFjZP/4Tx6dsKqxvtrgk8MepB8Y0V3zV/fPDXRajVXFbgh7/F3a2Mjus
         ilEIN1XTUF3IPR+uvQ44iFk8vK/mwYLz1UcduNeWU4yYntGxW/xZR7K2Ukr7GdZOuN3N
         6AqqNO81lRHM+n0o/tUgH2cIGHMtE8gmVJnWx5KmOWlvME9r/cRMmVGjOOdmEELnALml
         6/S4HV1uzqEx4EzJY2+y+iKD5zyFNrKYHVNeEn7HcgHnhmSBPAHgRrA+zsdDhPBlJgN3
         EDVw==
X-Gm-Message-State: AB4q+uGgCQ+v2hsoY9RRdpVBU/kdpCCgydHNOdt/97jFgS/1+Qg6cvk1
	6b1IDeNekH4vkt6Odab+BdfkhVtL+UxB1uIJQx53hPlR3laDOOymXirhl1g0MqJ4
X-Gm-Gg: AZFdTZeh0qKuL4mHFvTBP91TyuOVZNrpavj9bo+ugLS8zhZUyvJ/tY2wH5j+pID28PH
	dz5DjSBwUikbJ/yZctS2AcU8DfWMTN5c22kCTASoykXqJF8Y7zjJVoVYd/FFaUoxFxSJ+wu8wD9
	S6KNKI5AfWfDt/rfzjHUvJxykQnfoTpMkzp+ZYCn1yKBf6UPEJP1GynR1jwyoJu9O8BaTAXatcr
	e5WKbwYt+LLaHzbG/Oko2SgXtOyy9edXg4TCjxp//PiDkbCRwakWEgfoHTB+kfPp0Vy/9Nsgrq6
	1w8SEm2NhF2qq2mEPt3oD6PXSXAexnIfiTCGud332Dj67mgbRd2PTG6vraRJAaTGcT/m13+R1G6
	8tFjMpwF5rvJA10jV3ET+ra0x74kTHqajV8ZGwRLG4ZduiWKZBT607/Nq7KNXoGEyqDgJQ++Cnv
	8jZLiTlIEFQJZsZXu2QS1OmPQBhO8fK2pzXFaZ+HieHR5J5Hov1YkauhAYAyTMSaw22q7cDxWNL
	Dp3y3viSU3Tbsnd1oGL27fCIHKsO7A9KZ4VgRuzl5pmDRLxAVC/6lviwjSR11inUEO2WGj8urR5
	5iUqVOrpt8jqguOWEcWzOa7pob3A0fkoCyrAaUqZ8F3qsukhI9wRKOlWmD1pTzaEami+uYmoOE3
	dK8ydCUmhiAfxowQOx99WpRk+jPRNRI9Oy6hEZdKPmwP5d533/T7kI0YjeQzfRTodPoF4HiUKmd
	M6LoSigIPWli85kC8bkigAGdflxVdOkwOMa2tPpBWFrUBGW5t50TxLpBgKtVmupw0qB8VH
X-Received: by 2002:a05:620a:29c2:b0:94c:b58f:1cb6 with SMTP id af79cd13be357-95629a30f56mr3814002085a.4.1798492151873;
        Mon, 28 Dec 2026 13:09:11 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:11 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 205/423] libsepol/cil: list a class once when a classmap is expanded
Date: Mon, 28 Dec 2026 16:02:36 -0500
Message-ID: <20261228210648.3758819-205-stephen.smalley.work@gmail.com>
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

When several permissions of a classmap are mapped to the same class,

    (classmap files (rd wr))
    (classmapping files rd (file (read)))
    (classmapping files wr (file (write)))

the list of classes that the classmap stands for has that class once
per mapping.  secil2conf then writes a named type transition or a
role transition for the classmap once per entry, and checkpolicy
refuses the second line as a duplicate.  In the binary policy a
validatetrans or mlsvalidatetrans constraint for the classmap is
stored once per entry as well.

Add a class to the list only when it is not in it yet.

Fixes: f5602f5ff980 ("libsepol/cil: Add support for neverallowx")
Reference: ANT-2026-DU5CDY28
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_find.c        |   6 +-
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-classmap.c | 201 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-classmap.h |  10 ++
 4 files changed, 217 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/test-cil-classmap.c
 create mode 100644 libsepol/tests/test-cil-classmap.h

diff --git a/libsepol/cil/src/cil_find.c b/libsepol/cil/src/cil_find.c
index 67e67b8711f0..04faf72758c0 100644
--- a/libsepol/cil/src/cil_find.c
+++ b/libsepol/cil/src/cil_find.c
@@ -384,8 +384,10 @@ static void __add_classes_from_classperms_list(struct cil_list *classperms,
 		if (curr->flavor == CIL_CLASSPERMS) {
 			struct cil_classperms *cp = curr->data;
 			if (FLAVOR(cp->class) == CIL_CLASS) {
-				cil_list_append(class_list, CIL_CLASS,
-						cp->class);
+				if (!cil_list_contains(class_list, cp->class)) {
+					cil_list_append(class_list, CIL_CLASS,
+							cp->class);
+				}
 			} else { /* MAP */
 				struct cil_list_item *i = NULL;
 				cil_list_for_each(i, cp->perms) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 29008298cdcf..5c94ccd53103 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -63,6 +63,7 @@
 #include "test-cil-in-macro.h"
 #include "test-cil-levels.h"
 #include "test-kernel-to-cil-cond.h"
+#include "test-cil-classmap.h"
 #include "test-cil-empty-cats.h"
 #include "test-cil-permx-classmap.h"
 #include "test-cil-ocon-range.h"
@@ -163,6 +164,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_in_macro);
 	DECLARE_SUITE(cil_levels);
 	DECLARE_SUITE(kernel_to_cil_cond);
+	DECLARE_SUITE(cil_classmap);
 	DECLARE_SUITE(cil_empty_cats);
 	DECLARE_SUITE(cil_permx_classmap);
 	DECLARE_SUITE(cil_ocon_range);
diff --git a/libsepol/tests/test-cil-classmap.c b/libsepol/tests/test-cil-classmap.c
new file mode 100644
index 000000000000..03ee97ea19f5
--- /dev/null
+++ b/libsepol/tests/test-cil-classmap.c
@@ -0,0 +1,201 @@
+#include "test-cil-classmap.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/constraint.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+/* The rules are written on the classmap files; each test maps it itself. */
+static const char base[] =
+	"(class file (read write))\n"
+	"(class dir (read write))\n"
+	"(classorder (file dir))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(role r2)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type kernel_t)\n"
+	"(roletype r kernel_t)\n"
+	"(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+	"(type tmp_t)\n"
+	"(type log_t)\n"
+	"(allow kernel_t tmp_t (file (read)))\n"
+	"(classmap files (rd wr))\n"
+	"(typetransition kernel_t tmp_t files \"log\" log_t)\n"
+	"(roletransition r tmp_t files r2)\n"
+	"(validatetrans files (eq u1 u2))\n"
+	"(boolean b true)\n"
+	"(booleanif b\n"
+	"  (true (typetransition kernel_t log_t files tmp_t))\n"
+	"  (false (typetransition kernel_t log_t files log_t)))\n";
+
+/* Three ways to map files so that file and dir are each reached twice. */
+
+static const char direct[] = "(classmapping files rd (file (read)))\n"
+			     "(classmapping files rd (dir (read)))\n"
+			     "(classmapping files wr (file (write)))\n"
+			     "(classmapping files wr (dir (write)))\n";
+
+static const char named[] = "(classpermission rd_set)\n"
+			    "(classpermissionset rd_set (file (read)))\n"
+			    "(classpermissionset rd_set (dir (read)))\n"
+			    "(classpermission wr_set)\n"
+			    "(classpermissionset wr_set (file (write)))\n"
+			    "(classpermissionset wr_set (dir (write)))\n"
+			    "(classmapping files rd rd_set)\n"
+			    "(classmapping files wr wr_set)\n";
+
+static const char nested[] = "(classmap inner (rw))\n"
+			     "(classmapping inner rw (file (read write)))\n"
+			     "(classmapping inner rw (dir (read write)))\n"
+			     "(classmapping files rd (inner (rw)))\n"
+			     "(classmapping files wr (inner (rw)))\n";
+
+int cil_classmap_test_init(void)
+{
+	return 0;
+}
+
+int cil_classmap_test_cleanup(void)
+{
+	return 0;
+}
+
+static unsigned int count_str(const char *buf, const char *str)
+{
+	unsigned int count = 0;
+
+	while ((buf = strstr(buf, str)) != NULL) {
+		buf += strlen(str);
+		count++;
+	}
+
+	return count;
+}
+
+static unsigned int count_validatetrans(policydb_t *p, const char *class)
+{
+	const class_datum_t *tclass;
+	const constraint_node_t *node;
+	unsigned int count = 0;
+
+	tclass = hashtab_search(p->p_classes.table, class);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+
+	for (node = tclass->validatetrans; node; node = node->next)
+		count++;
+
+	return count;
+}
+
+/*
+ * However many classmappings lead to a class, a rule written on the classmap
+ * has to be applied to that class exactly once.
+ */
+static void test_rules_once_per_class(const char *name, const char *cil)
+{
+	static const char *const rules[] = {
+		"type_transition kernel_t tmp_t : file log_t \"log\";\n",
+		"type_transition kernel_t tmp_t : dir log_t \"log\";\n",
+		"role_transition r tmp_t : file r2;\n",
+		"role_transition r tmp_t : dir r2;\n",
+		"validatetrans file ",
+		"validatetrans dir ",
+		"type_transition kernel_t log_t : file tmp_t;\n",
+		"type_transition kernel_t log_t : dir tmp_t;\n",
+		"type_transition kernel_t log_t : file log_t;\n",
+		"type_transition kernel_t log_t : dir log_t;\n",
+	};
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	char *buf = NULL;
+	void *image = NULL;
+	size_t i, len = 0;
+	FILE *out;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, name, cil, strlen(cil));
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
+	for (i = 0; i < sizeof(rules) / sizeof(rules[0]); i++)
+		CU_ASSERT_EQUAL(count_str(buf, rules[i]), 1);
+
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	CU_ASSERT_EQUAL(count_validatetrans(&sepol_db->p, "file"), 1);
+	CU_ASSERT_EQUAL(count_validatetrans(&sepol_db->p, "dir"), 1);
+
+	/* Writing the image reads it back, which doubled rules would break. */
+	rc = sepol_policydb_to_image(NULL, sepol_db, &image, &len);
+	CU_ASSERT_EQUAL(rc, 0);
+
+	free(image);
+	free(buf);
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+}
+
+static void test_cil_classmap_direct(void)
+{
+	test_rules_once_per_class("direct.cil", direct);
+}
+
+static void test_cil_classmap_named(void)
+{
+	test_rules_once_per_class("named.cil", named);
+}
+
+static void test_cil_classmap_nested(void)
+{
+	test_rules_once_per_class("nested.cil", nested);
+}
+
+int cil_classmap_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_classmap_direct",
+				test_cil_classmap_direct)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_classmap_named", test_cil_classmap_named)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_classmap_nested",
+				test_cil_classmap_nested)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-classmap.h b/libsepol/tests/test-cil-classmap.h
new file mode 100644
index 000000000000..5d3956d503eb
--- /dev/null
+++ b/libsepol/tests/test-cil-classmap.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CLASSMAP_H__
+#define TEST_CIL_CLASSMAP_H__
+
+#include <CUnit/Basic.h>
+
+int cil_classmap_test_init(void);
+int cil_classmap_test_cleanup(void);
+int cil_classmap_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

