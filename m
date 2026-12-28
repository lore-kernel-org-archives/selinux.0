Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492153;
	b=ofO5+vaZJUiW0M+vWzb+f982OIU4AjnPNv86gzYkfNtZpi4J8WNDP/jS+1+UcRLOEn4W
	 OtkDNMDI20UfEvmvI3WVUPqaJDYSYdXrlkpnGRGNB6NGVnvFtVOvIVuFbd9hc6C7af49H
	 GHB9sFG1FILtg9S38OqgbkKNOEuRZ8Pi1xdQazLWvsV8b3aKuN8j6uvzM3XEyJm+ML7oR
	 piQIIDhpaevZR+EIZa+kzlFgVA7VQbZqsU6h1pO/+ij04pNECePZpm0aSIpH0beeTbxL7
	 fn3SHr9odEee6nzHkMkCCcNC5qsnldpYxFPeHjJMWkg8KKVB8Ux4PbrNx9+qWAoQMmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UxXk8smCMc7SctFJHladXNKNvl3bV0pywH8QG+TCa2c=;
	b=oO4jT7H2LadzPzOnw4JQl9m+/UroLNvuoIhC2rmAK97jsC29vb2ntqA5h6lVTiyYR79y
	 OS7W2LcpzxBpXedHN4GIla/MMJuwUEV2JCCkVJ5uoT3z+UmvcNJ9oA2KBenZd/zonkwRQ
	 9LFmAeCS+AA3uy9OVJe4WDS0+HhnuRUmwsc24BCcz+cwv1t6f33Ga+LBLiM4L7Er75Ixy
	 CXcpHgJgXUvf8ybl9awUioWQg9wqjHczMc8GhOxcGKecqKa2mTbdw/zq6qbDJLEjRrZKE
	 12MssDHSrYE/wdFWY8z9/Nf1rrw4JXmtlhIwC3cxq7G5MyqF3Ksk2S9PxkKgM/z89sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC8JbRax;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808BF606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808BF606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FC8JbRax
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94c649bfee7so428148085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492152; x=1799096952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UxXk8smCMc7SctFJHladXNKNvl3bV0pywH8QG+TCa2c=;
        b=FC8JbRaxSIFCbp6XY/QhdbyaDH/NrrmvmNMFn/Jk+Bka1ImPLgejLv7z7/9kaK2HaO
         IcFfzdkbLIOHdpfo1hlNa5cByz+59ckf3Wt2NCHkJR6GKsn0EADAEb7UxUI0LbGtqTZ+
         Q81TbsFD+dzmbTP1TNf23neadl3zrTvo1pjjoI9trai9JJ6tO7SRVBqdZ7QnlUhmYige
         skWsXDmUZ50iFbtdq19cXfSuQhPXCOyLjKZ9u/qeCPW9CA8rtETpEzsFq0zh8C59CWoZ
         sOeQGWwXw+l5N9clhzyz0TK31oYbl1XPXVODSKgFRcFGwG4vGKrXL4cPskDn0EKMVaI7
         ENzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492152; x=1799096952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UxXk8smCMc7SctFJHladXNKNvl3bV0pywH8QG+TCa2c=;
        b=adCDvHW1LgMHcu6RWAGXYOrRgQnR7GPSJjwRxL9hC/oqcdOLDWD6aoiOYYB2U5BCNC
         UCCMiuk/ncmqtqETiZaZi3vzEaugGy+SPPnTXieigbz0VXW/4752hkMrRh9QqnU0ZwQf
         0lAELUarPsQmaJ9Rdy3GUd3LwjDlBJT93yspoxyQfDLvwLw3hxfEXlNUXWZCwbyNnw03
         /05tZtWbT41bYN0Aeov0nUN3k0eZ5CLwBgSpF2a0fPbT5gSTO6fRZ60tMXmG/sKJ756Q
         yfE0V2todSwKmdlFo2+5TYENfovOraBHz/C2GafsZUbtFT9UgtakDHXjhBSFaXaiJcP1
         gaAg==
X-Gm-Message-State: AB4q+uG7JfGbfJ+nVmdvFCDpYeQYHM8SZQLAij4iX4RFmxHZl/1poy4t
	/QzbpoDhd79fz4ejp5mbOJHszTiJxmCWdxD6LyuHoPjpmgX7eT0BvEeGWVgTDzlX
X-Gm-Gg: AZFdTZcSxgJgIk14fKWdiTknlaYkI4EsuACX+eQGmRokR2q6LcFtl4oYcYTEO5D9bf6
	9013KQWDIO1jFOqvtRBlL6ZPpfG6onZgwNjx9O1b+uKoM/NlJiDxRZ/33C3+Le4XFflDLEpb8Gw
	J4BLkduiXJlh4rjGcl+Fxi7+2oQYwPMFd2lhFNnkBH7/qni8ahr9GJS36RjlKvzSas0MEUzjs0Q
	hrvqZStnkfJSpYBuGaQS5rFP2nqP6sNf95kKDLxZN4Kp3lFYV/nUWeZlWhWFH85U19igd7VAhPe
	uGnnLPpwFi/pBd+3UfJfCo7AUGNjXtFxBnNC41tNLQDqT6f4N6Cab9LHxqNVvRvSN8b+iALaY/i
	gqUXhBw9GDHLDA7JnNcyvLeY7bWFiqWmCDx7MS1bDyO+NoM1DrqJihq7NzMokwK2+qoW2Vibmw1
	z10VFWIl6/FY4gt/ovHXJ9XN74CBOWBWU7TJXolCREH9qeG6YaNk/NzmPztNxnuMAye+ptH4YhZ
	PtrYwI2sXxt9zNhANI/J0lirVNEDgp6h10iFadZhDBhssiWUVzUeD0QcpHFBKViR5LKUBsoclAf
	jcmku7Bsnp8Blga0UCY77b3ebERJvPqiTxpYP1ZvZ5xhsuFToWYaWxI2nofMlVx5uu/VvF6VdjN
	9DwLBGNrV/gzoOl3tJRQNMte23e4gPyRBI1r8bhx+KCStAcwiCUPT7U0V4NMRlYNju8NFdmSQ1a
	X7q9Z5zEBo20wwl+mez2fH4NjV2HNvR86uPKAK+LjqMr4mna5BAhq+TbcDn2hBIehkk4nZNtmWp
	/lGY3VwfAV5u7DErg==
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3911262085a.83.1798492152495;
        Mon, 28 Dec 2026 13:09:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 206/423] libsepol/cil: check neverallowx on a classmap with each class's own bit
Date: Mon, 28 Dec 2026 16:02:37 -0500
Message-ID: <20261228210648.3758819-206-stephen.smalley.work@gmail.com>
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

A neverallowx rule on a classmap can be reported as violated by an
allow rule that has nothing to do with it.  With

    (class c1 (ioctl nlmsg read write))
    (class c2 (read write ioctl nlmsg))
    (classmap cm (p))
    (classmapping cm p (c1 (ioctl nlmsg)))
    (classmapping cm p (c2 (ioctl nlmsg)))
    (neverallowx t self (ioctl cm (0x1)))

an allow rule for read on c2 counts as one for ioctl, as read has the
value in c2 that ioctl has in c1.

One class and permission entry is made for each class of the
classmap, but the permission mask is cleared once before the loop
instead of once per class, so each entry also has the bits of the
ioctl or nlmsg permission of the classes before it.

Clear the mask for each class.

Fixes: f5602f5ff980 ("libsepol/cil: Add support for neverallowx")
Reference: ANT-2026-FWEBTEDV
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c         |   3 +-
 libsepol/tests/libsepol-tests.c       |   2 +
 libsepol/tests/test-cil-neverallowx.c | 139 ++++++++++++++++++++++++++
 libsepol/tests/test-cil-neverallowx.h |  10 ++
 4 files changed, 153 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/test-cil-neverallowx.c
 create mode 100644 libsepol/tests/test-cil-neverallowx.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 72114d6d84ec..5d328da72dd0 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -5425,12 +5425,13 @@ __cil_permx_to_sepol_class_perms(policydb_t *pdb, struct cil_permissionx *permx,
 	struct cil_list_item *c;
 	class_datum_t *sepol_obj = NULL;
 	class_perm_node_t *cpn;
-	uint32_t data = 0;
 	char *perm_str = NULL;
 
 	class_list = cil_expand_class(permx->obj);
 
 	cil_list_for_each(c, class_list) {
+		uint32_t data = 0;
+
 		rc = __cil_get_sepol_class_datum(pdb, DATUM(c->data),
 						 &sepol_obj);
 		if (rc != SEPOL_OK) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 5c94ccd53103..39812cd7c036 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -69,6 +69,7 @@
 #include "test-cil-ocon-range.h"
 #include "test-write.h"
 #include "test-cil-emptyname.h"
+#include "test-cil-neverallowx.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -170,6 +171,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_ocon_range);
 	DECLARE_SUITE(write);
 	DECLARE_SUITE(cil_emptyname);
+	DECLARE_SUITE(cil_neverallowx);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/test-cil-neverallowx.c b/libsepol/tests/test-cil-neverallowx.c
new file mode 100644
index 000000000000..c4de4f704c3c
--- /dev/null
+++ b/libsepol/tests/test-cil-neverallowx.c
@@ -0,0 +1,139 @@
+#include "test-cil-neverallowx.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <string.h>
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+extern int mls;
+
+/*
+ * The permissions of the two classes are ordered so that ioctl of one class
+ * has the value of read of the other one, and nlmsg of one class has the
+ * value of write of the other one.
+ */
+static const char base[] = "(class c1 (ioctl nlmsg read write))\n"
+			   "(class c2 (read write ioctl nlmsg))\n"
+			   "(classorder (c1 c2))\n"
+			   "(classmap cm (p))\n"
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
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(allow t self (c1 (read write)))\n"
+			   "(allow t self (c2 (read write)))\n";
+
+static const char c1_first[] = "(classmapping cm p (c1 (ioctl nlmsg)))\n"
+			       "(classmapping cm p (c2 (ioctl nlmsg)))\n";
+
+static const char c2_first[] = "(classmapping cm p (c2 (ioctl nlmsg)))\n"
+			       "(classmapping cm p (c1 (ioctl nlmsg)))\n";
+
+#define NEVERALLOWX_IOCTL "(neverallowx t self (ioctl cm (0x1)))\n"
+#define NEVERALLOWX_NLMSG "(neverallowx t self (nlmsg cm (0x1)))\n"
+
+int cil_neverallowx_test_init(void)
+{
+	return 0;
+}
+
+int cil_neverallowx_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Build the policy with the classmap in the given order and tell whether the
+ * neverallowx statement in rules is violated.
+ */
+static int violated(const char *mapping, const char *rules)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	int violation;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_disable_neverallow(db, 1);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "mapping.cil", mapping, strlen(mapping));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "rules.cil", rules, strlen(rules));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_check_neverallows_against_pdb(db, &sepol_db->p, &violation);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	sepol_policydb_free(sepol_db);
+	cil_db_destroy(&db);
+
+	return violation;
+}
+
+/*
+ * A neverallowx on a classmap looks, in every class, at the ioctl or nlmsg
+ * permission of that class. Allowing the permission that shares its value
+ * with ioctl or nlmsg of another class of the classmap is no violation.
+ */
+static void test_cil_neverallowx_classmap_other_perm(void)
+{
+	CU_ASSERT_FALSE(violated(c1_first, NEVERALLOWX_IOCTL));
+	CU_ASSERT_FALSE(violated(c2_first, NEVERALLOWX_IOCTL));
+	CU_ASSERT_FALSE(violated(c1_first, NEVERALLOWX_NLMSG));
+	CU_ASSERT_FALSE(violated(c2_first, NEVERALLOWX_NLMSG));
+}
+
+/*
+ * Allowing ioctl or nlmsg itself is a violation, wherever its class comes in
+ * the classmap.
+ */
+static void test_cil_neverallowx_classmap_violation(void)
+{
+	static const char *const rules[] = {
+		NEVERALLOWX_IOCTL "(allow t self (c1 (ioctl)))\n",
+		NEVERALLOWX_IOCTL "(allow t self (c2 (ioctl)))\n",
+		NEVERALLOWX_NLMSG "(allow t self (c1 (nlmsg)))\n",
+		NEVERALLOWX_NLMSG "(allow t self (c2 (nlmsg)))\n",
+	};
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(rules); i++) {
+		CU_ASSERT_TRUE(violated(c1_first, rules[i]));
+		CU_ASSERT_TRUE(violated(c2_first, rules[i]));
+	}
+}
+
+int cil_neverallowx_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_neverallowx_classmap_other_perm",
+				test_cil_neverallowx_classmap_other_perm)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_neverallowx_classmap_violation",
+				test_cil_neverallowx_classmap_violation)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-neverallowx.h b/libsepol/tests/test-cil-neverallowx.h
new file mode 100644
index 000000000000..b680c9f14fb0
--- /dev/null
+++ b/libsepol/tests/test-cil-neverallowx.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_NEVERALLOWX_H__
+#define TEST_CIL_NEVERALLOWX_H__
+
+#include <CUnit/Basic.h>
+
+int cil_neverallowx_test_init(void);
+int cil_neverallowx_test_cleanup(void);
+int cil_neverallowx_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

