Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492168;
	b=cA749t/OxQKPfgKTQgBZOloHSR6LgRuItHIem3B2cuJDPQtjlHPPoN6GiaRZ+URuCMcU
	 CYcWHIY61hWl5ETWZbFN9xIP4Vn0ImWFjw+5wigZVylm58euhyZFhJ9Hg7gjReeM6W4GA
	 fCaohSYyY2SOn6JfRZy9kjarPSM5CGoqfD0F1ybcq+yDAMVP7aryaaOQpiKiZxXM2U1JE
	 WJpQH43HO/pr6oQ4NeYyJRZDFmnWGaTOXdd1Ya7/8uDs2AgxbakiX4eIhpSvOs+hDGkVk
	 hsk73yQkJHb8Sdf/Eq1PjexvEgMrTTrrjb8lY78sda6+n5MZvOJE+ndFT6t2Ok5CrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3yg5SKaB6jjzvmlkX/W6xh4u1Y+BLHepMMfyF0bb8IY=;
	b=LcGvf9R+JJeZSXFquqLo5jaG9Qcbvo8uwR2dCrivGnXM5PDrvqK1fmZ3hDmsc3bkAuVA
	 nnu3nROV/CIIsyTk3V6VV8jpP6SypbWSCdOrNw7Wbxh3l6VzMS01ueNx+0y6cj5bSWeqm
	 oWsnE70YOPiTocpoVZ6QsIm/VJ61jjajuu+SfANg5lGSnMRdK5o13JHx/p3eg+b004vxc
	 Z2VtDFc/bnHrSPuiMDU1HNl5dVJ6fzBuanCkXLEjU2eSjwq7/QMIS9x1aJrZJJYeNGbxq
	 zGNuA0Mpo4+pQAnBYAVCkmwek9Zo1bS6GAPTixkcBaHqFK9o7yPoFuUu+w466T3BZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRuDhfeP;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC5B606A6A6
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC5B606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRuDhfeP
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94b098d8ce5so448443485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492167; x=1799096967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yg5SKaB6jjzvmlkX/W6xh4u1Y+BLHepMMfyF0bb8IY=;
        b=dRuDhfePrnLB6K7xlFDvK5MdDkW+nZHFkCGmisSg5SoNKorMOXuQ+gnEKz+fuDj8OJ
         Q1un7kRxbQNp7aRo90dA0AtZWp3tySO6vHFbMIgwyQkUbUGDHhIri8t/Wqod4UNYL6m6
         etKyQkARttSY1xaNkTHo5rTZBcpD6KGtqEzJroQQovC/5Faeh7eWl14PgYLWqIXHob5Z
         KyDhgHuDkpXvS+O0fHN7QZJJtriw24+tXA/A7xZtO6+kVzJIwuWsFALpA1NNOJmsGIaT
         Rq++ct+ARRyPwyfpi0BClKoIVpdz3eLUfzYx/BOhVnI7L9HsPfd7qwANZeZdMkDxU7Dy
         pe0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492167; x=1799096967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yg5SKaB6jjzvmlkX/W6xh4u1Y+BLHepMMfyF0bb8IY=;
        b=iTxItcU8Avj2KXqd6ew05yyrsRJjNDmY8mp1tgZWk+JzyDGVRjj980MlkyEJpa4IgK
         NXlss9W0pxh3bE1UBc5dHPruUSpOX3NsuHEcfnEMwucqe53DSs6sf15Xww8PJ8/y+dSJ
         tzjQ/FGWec7tH3V0lHIi4Fq37v/LfDOEY9HH56WI7/LegodYImA8HVbPdCobWw3CLyxu
         h6RQbUPI0rokd1htKocDEi+rVMnIDJRN1zG81o9eC42/bT1e+/zMmbIGKxcJd8xEIOfT
         s07FbxkIvFMHrFcAak/0W0d2KS2vOH12Ik+HKUupWuruvf54g1ms6mP9N77mw0LB3m7d
         xvvA==
X-Gm-Message-State: AB4q+uHDOmjmXrG/lO36ivha+vFhG/ktHxs8N2dUhuAK2iEAGPH+W/Qx
	Z08n5RDjUSk44T47UdLrFSWzk9uzAQadmtiT48FxoSW8WIqPmX+76krOIH7hT0zk
X-Gm-Gg: AZFdTZcfoLzKWnJHyGltYhcg5DYOkDca1KsOI94O6kAqvUgovJ0vSvSzGLmHZYj3xpi
	v/EK3oiPDh9uBUCbWH2Qw4kwowuXAOPX/iZhh3/p23jqu/6XLUaNJSZphY/hgOXkJH/XPV5bfiN
	/5e2rnOI6i+BTVdMRPdqIlOO6ZNBh1j7FmH1yLRNF4wM4RIXUYODWC7FLxUwRPfWROWObYz7znp
	YrMuePzJWqLzJuG/GBE/qH3YDo3QDoSNJpV4M9QiKMfsFJBtEA2KOYPdkFwyToKAN7pqr+cd2Mk
	XbvlUrKmg+yhT1DDbSKQBNCDcIygd0e0pT3wl9QCbx8TCtfAzwrfHi67y9Cp/P+YToihjz8ygVc
	jhXXjU5jl+I31GqL/uPd1T8WGSs3cF5jtkHdvrjrfagpi6zJHibBipQYhvbYcOspJkh0pByE/MG
	4De0IJN3+MS22m03P+m2jH3wICMSTIdceaf9QGGqbuIplmE/HoN2YvJ+a8/+2eek0/co6HXyTAP
	aAaK0MJNCkKMERqHjYS5C0xXpwjPADbXVGNDXrhei8cEa+tBBvs42Umnlh8UL/vfea8uQGwah7o
	JSMNgSlDhnddh4RKGSXCgMxK49vuEYH0bmQ9QfVzpBPCXlGX7DxDmz/HYY/mhVP/p/YYpqiHPRm
	Jzmcxrg/SJiK8yzXihnXyDWKdui+ao71dTpiOkLITpH2xJFpNSauCnyr2fLnHg2Ngc07qCqqBcz
	5nOKfwGfTJucOV4qm0o1FxhKfkmnFbtEpSs9cJRvjNGIS+MFrpdd2PgOLyPoHJMu0hA8QQ
X-Received: by 2002:a05:620a:a19b:10b0:94c:945c:9a10 with SMTP id af79cd13be357-9562e0f6432mr2547338085a.50.1798492167508;
        Mon, 28 Dec 2026 13:09:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 232/423] libsepol/cil: write a plain list of categories in category order
Date: Mon, 28 Dec 2026 16:03:03 -0500
Message-ID: <20261228210648.3758819-232-stephen.smalley.work@gmail.com>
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

A level whose categories are given as a plain list is written to the
file contexts and to seusers as the list stands in the source:

    (filecon "/reversed" any (u r t ((s0 (c1 c0)) (s0 (c1 c0)))))

    /reversed	u:r:t:s0:c1,c0

The policy has s0:c0,c1 for the same level, so restorecon -F and
setfiles -F, which compare the whole context, find the files in need
of a new label.  A category that is listed twice is written twice.

Category expressions are evaluated into a bitmap and rebuilt in the
order of the categories, but a plain list is left as it is.  Evaluate
it like the others.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-4UNL9O6L
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_post.c     |   4 --
 libsepol/tests/libsepol-tests.c |   2 +
 libsepol/tests/test-cil-cats.c  | 102 ++++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-cats.h  |  10 ++++
 4 files changed, 114 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/test-cil-cats.c
 create mode 100644 libsepol/tests/test-cil-cats.h

diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index 476a7c184d60..5a45dce125fe 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -1371,10 +1371,6 @@ static int __evaluate_cat_expression(struct cil_cats *cats, struct cil_db *db)
 		return SEPOL_OK;
 	}
 
-	if (cil_verify_is_list(cats->datum_expr, CIL_CAT)) {
-		return SEPOL_OK;
-	}
-
 	ebitmap_init(&bitmap);
 	rc = __cil_expr_to_bitmap(cats->datum_expr, &bitmap, db->num_cats, db);
 	if (rc != SEPOL_OK) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index e91b49b3edc9..b27e07ea717f 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -79,6 +79,7 @@
 #include "test-cil-neverallowx.h"
 #include "test-cil-sidcontext.h"
 #include "test-module-to-cil-xen.h"
+#include "test-cil-cats.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-bounds-cond.h"
@@ -191,6 +192,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_neverallowx);
 	DECLARE_SUITE(cil_sidcontext);
 	DECLARE_SUITE(module_to_cil_xen);
+	DECLARE_SUITE(cil_cats);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(bounds_cond);
diff --git a/libsepol/tests/test-cil-cats.c b/libsepol/tests/test-cil-cats.c
new file mode 100644
index 000000000000..f5f99942c6c0
--- /dev/null
+++ b/libsepol/tests/test-cil-cats.c
@@ -0,0 +1,102 @@
+#include "test-cil-cats.h"
+
+#include <sepol/cil/cil.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+/*
+ * Every filecon and selinuxuser below lists its categories as a plain list,
+ * i.e. without an operator, a range or a named category set.
+ */
+static const char cil_cats_policy[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(category c0)\n"
+	"(category c1)\n"
+	"(category c2)\n"
+	"(categoryorder (c0 c1 c2))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(sensitivitycategory s0 (range c0 c2))\n"
+	"(mls true)\n"
+	"(allow t self (file (read)))\n"
+	"(roletype r t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0 (range c0 c2))))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(filecon \"/ordered\" any (u r t ((s0 (c0 c1)) (s0 (c0 c1)))))\n"
+	"(filecon \"/reversed\" any (u r t ((s0 (c1 c0)) (s0 (c1 c0)))))\n"
+	"(filecon \"/repeat\" any (u r t ((s0 (c0 c0 c1)) (s0 (c1 c0 c1)))))\n"
+	"(filecon \"/range\" any (u r t ((s0 (c1 c0)) (s0 (c2 c0 c1 c2)))))\n"
+	"(selinuxuser ordered u ((s0) (s0 (c0 c1))))\n"
+	"(selinuxuser reversed u ((s0 (c1 c1)) (s0 (c1 c0))))\n";
+
+int cil_cats_test_init(void)
+{
+	return 0;
+}
+
+int cil_cats_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * A category list names a set: the policy and the kernel print s0:c0,c1 for
+ * (s0 (c1 c0)) and for (s0 (c0 c0 c1)). file_contexts and seusers must be
+ * written the same way, in categoryorder and without repetitions, because
+ * their consumers compare these labels with the kernel's as strings.
+ */
+static void test_cil_cats_plain_list_canonical(void)
+{
+	cil_db_t *db = NULL;
+	char *fc = NULL, *seusers = NULL;
+	size_t fc_len = 0, seusers_len = 0;
+
+	cil_db_init(&db);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(db);
+
+	if (cil_add_file(db, "test-cil-cats.cil", cil_cats_policy,
+			 strlen(cil_cats_policy)))
+		CU_FAIL_FATAL("Failed to parse policy");
+
+	if (cil_compile(db))
+		CU_FAIL_FATAL("Failed to compile policy");
+
+	if (cil_filecons_to_string(db, &fc, &fc_len))
+		CU_FAIL_FATAL("Failed to write file contexts");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(fc);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/ordered\tu:r:t:s0:c0,c1\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/reversed\tu:r:t:s0:c0,c1\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/repeat\tu:r:t:s0:c0,c1\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/range\tu:r:t:s0:c0,c1-s0:c0.c2\n"));
+
+	if (cil_selinuxusers_to_string(db, &seusers, &seusers_len))
+		CU_FAIL_FATAL("Failed to write seusers");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(seusers);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(seusers, "ordered:u:s0-s0:c0,c1\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(seusers, "reversed:u:s0:c1-s0:c0,c1\n"));
+
+	free(fc);
+	free(seusers);
+	cil_db_destroy(&db);
+}
+
+int cil_cats_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_cats_plain_list_canonical",
+				test_cil_cats_plain_list_canonical)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-cats.h b/libsepol/tests/test-cil-cats.h
new file mode 100644
index 000000000000..c983b3af5e15
--- /dev/null
+++ b/libsepol/tests/test-cil-cats.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CATS_H__
+#define TEST_CIL_CATS_H__
+
+#include <CUnit/Basic.h>
+
+int cil_cats_test_init(void);
+int cil_cats_test_cleanup(void);
+int cil_cats_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

