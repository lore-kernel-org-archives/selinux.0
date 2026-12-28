Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492114;
	b=giVeuddTjEa/xBMf8WlWgT3NHycTsYcSmugZ0N5rLIHWK4itUnGBqgafIGOc5Nh+Pt3v
	 1iYcvcOsdZpz7gxOa6dmZ4dQiNH1m/iwQez/Dk9Rs8zQoLFQdED+TxjbxoetXC0KsyFEv
	 uGN+/vLQiIyagRaCcYNUHID1Y27Eg2hwvgNlfjDivCoh2XJHuZaCHxC373pZMKCyGXM/E
	 8UzNuWkvTtptAlUO96Ii+OspTILIcxv1TdPhycrmEJbBKVTGDHk3Qe4S3fPgjPDY/MzvF
	 xx/deluBKbUc1ZA3KmrybFLhOddRqb51I0EtMdbXrLY0fIwopwpxzgoqapzikfwt3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U5wlsBwQLYgwsnAyoY2HrzqunGNDKz24lMuqcH5SgAA=;
	b=k8P6FmUp/Z0KR+5SJ2KWkZ2pIVoZdTcnu9Y9F0CSe7CXoFfB1ZBGCvBbOnU5/aGkjAcs
	 4BHMZdc0J+4HjVjB9Ii5/CIIGTnTy7tTNOsd+SZtLM0s7MoWnekWhnQBQDv0jBrCasek5
	 A25OWYLUhDU7rfeib7D1Px1UKEq5KGxXyfiXxWqhrVMrAo+D/lPe5EkIQ2hc61i7FlmOD
	 nrVaMBVdXGnEXecP6PYMiKmgZGRliuZ4ZEXIef1w4KZ93oKLQOjQK05TsZL7G36RPymYE
	 aWdeCS/JmWmugDurgkM33KiNpdW5YAPYB7N/bWxkpOFQMohxeQaFU/FVBn5K+ZsJveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=We9QPayS;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B75606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1B75606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=We9QPayS
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952643d2dffso734683485a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492113; x=1799096913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5wlsBwQLYgwsnAyoY2HrzqunGNDKz24lMuqcH5SgAA=;
        b=We9QPayS16RpHW5q3oSr2SnLoM/kwXPUsnwdCef4KrOJNrLuo+QTeukiVK+gOEQImV
         xjneyPjQN6oPdi7YYOLje1QH9NLVpIPjO2jejl/KxSEtDmXdnHBdwA/fgh40HXz7F7Fo
         H8rFQ04n6cQZEh2R1cMIRjP6m9jRCWMIf7wBG7tIw0U9qC5VYcPqL4D+r3QI6v4T7FYF
         yi3sVH38URBgKMicHildx2BPQenNj7wq+46Us8Nf2zWw4TxzI8XGNVS+ROhoCrZ4QeBB
         NcP/SUmPIGQs/W01Rd38l7Aanhw1xI1pLrkLGBRKy/mV2jVgYf/8gYxMC/E8Fl5O/FNI
         +ywA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492113; x=1799096913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5wlsBwQLYgwsnAyoY2HrzqunGNDKz24lMuqcH5SgAA=;
        b=Ik4ANov7DZnA0ho34sqWUnQT/4njdI1yOE/ZQmyQfsTCClwY/3y8eFqHklH22RXiAC
         etJ6ENkBgJA8wjneQMQN4Pca+kcuiCkCkDv4gpd0TlxlgSDs8qi/16FCi6lxZReWU05z
         Q+FfJqcC/xX+jaXGEhDugZJ6cJuj7Zj3iYA7eC+P4dsAWQauWZlKd09TUJ2bWvPyXL8M
         rLZH+M/eT146sv/Vb+aEgVyRHtfL45kagmhj34U39/TYBZ7wOPF3kksO0v88uIv6cEoz
         YExb3V+n/wxtOzTFmNFiMV5IbcGtbVpMdWa2cPpw2U19zrID8gtxblDPFTahhIxkquC0
         MpXQ==
X-Gm-Message-State: AB4q+uGleCjGeCbG1P1jetTqO337GSxQ0zVUUiyiyL9cp82aaQccoOgD
	liwUzeH0OZm9YbP29SonJZdttlqCr4zcny1KWsJKUdv3Pjvgstt1jXEMv1/Vr3Yv
X-Gm-Gg: AZFdTZf6/j+sG01uUscNpLh09tdpWyFLx9BMYvS9THsqkp3v0QBm8uOF0+gQLHeoHDg
	FBLOKzss+q9+/cxQpMMeBXsqA1BU+KVZJNrVxu8MOjeWl1LV/WCbCZASQt0U/deXEIRc17elOlC
	LUnuaGcLs2rqRs4gq6Z7KyXimPEE7efHcZwo5Q7galpx1FCR2z8+TKHwzmjGWYLZymrskLvoSUK
	KbyQQN865W5tbULHpLaGVu1ze955p4QVlxifdDf+PxuCUnNJXR0u+9R+0braanCrxT3AnMIUOgl
	rBE1Nj50955XhKvKp8MxEt/4olgAVg7sYwZO1FVIBkAVbfMFhBZgjNSq3NYeM1yUe3xXiRwhu0E
	sxxR0NdlsBFAOYnX07aKwMUyg9r4YYZpsxr1tloT3Aj6TfMMW3jShgmkMwEYrJJ4BKigmtISvG9
	aU0CCj3+PjpEaTLdIvyQGG3bAexhGabh0JYeAdHYaF7jY+y2at9NePWJsSLce+0FSRFhYMcuz1L
	dHLx31rz/uy3419llhlB9GBhNRdCl3oDPukhugf2T6M7cNRqd1wDdwVal80DYx88EVqeMTxG5ZY
	EpoOHn5PDEhtFGblRZk1rPnWtAthVTbBcVtLSP7hycFx2JE5i/iSm612Qrhq+PbNp1cizcXqpI/
	WpBqYGr1q35wUticUewIejPeOe7mbHPr76PH015yqpUb5y6lP3qYhhPRCjDxHDyZI8kYqSTWSSi
	Qt7PQHA09hgbp5UAIp/JvF1W05DkpunkHy9byc0weCangNkj4XM8pbLYcpHZz1D2heWSvpnkoUQ
	Am4dKXgDUxMc4SKrw==
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id af79cd13be357-9562c6cc5e3mr4129503885a.66.1798492112673;
        Mon, 28 Dec 2026 13:08:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 138/423] libsepol: find a conflicting name type transition in any rule order
Date: Mon, 28 Dec 2026 16:01:29 -0500
Message-ID: <20261228210648.3758819-138-stephen.smalley.work@gmail.com>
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

Two type transitions with the same source, target, class and name and
different new types conflict.  secilc accepts them in this order:

    (typetransition install_t etc_t file "shadow" conf_t)
    (typetransition useradd_t etc_t file "shadow" shadow_t)
    (typetransition useradd_t etc_t file "shadow" conf_t)

With "secilc -c 32" the policy has the conf_t rule for useradd_t and
not the shadow_t one; with the default version the policy is written
and checkpolicy -b fails to read it.  The last two rules alone, and
the other orders of the three, are refused with "Conflicting name type
transition rules".

For a target, class and name, policydb_filetrans_insert() keeps a list
with one entry for each new type, which has the set of the source
types.  It looks for the source type in the entries up to the one of
the new type of the rule, and stops there: an entry after it that has
the source type is not seen.

Go through the whole list before adding the source type to the entry
of its new type.

Reference: ANT-2026-ISF8Q5Z4
Fixes: 42ae834a7428 ("libsepol,checkpolicy: optimize storage of filename transitions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/policydb.c              |  10 ++-
 libsepol/tests/libsepol-tests.c      |   2 +
 libsepol/tests/test-filename-trans.c | 103 +++++++++++++++++++++++++++
 libsepol/tests/test-filename-trans.h |  10 +++
 4 files changed, 123 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/test-filename-trans.c
 create mode 100644 libsepol/tests/test-filename-trans.h

diff --git a/libsepol/src/policydb.c b/libsepol/src/policydb.c
index 1c15ad4671a4..36900bd43e38 100644
--- a/libsepol/src/policydb.c
+++ b/libsepol/src/policydb.c
@@ -2308,13 +2308,18 @@ int policydb_filetrans_insert(policydb_t *p, uint32_t stype, uint32_t ttype,
 			      uint32_t *present_otype)
 {
 	filename_trans_key_t *ft, key;
-	filename_trans_datum_t *datum, *last;
+	filename_trans_datum_t *datum, *last, *match;
 
 	key.ttype = ttype;
 	key.tclass = tclass;
 	key.name = (char *)name;
 
+	/*
+	 * Walk the whole list: stype may already be present in a datum
+	 * that comes after the one for otype.
+	 */
 	last = NULL;
+	match = NULL;
 	datum = hashtab_search(p->filename_trans, (hashtab_key_t)&key);
 	while (datum) {
 		if (ebitmap_get_bit(&datum->stypes, stype - 1)) {
@@ -2323,10 +2328,11 @@ int policydb_filetrans_insert(policydb_t *p, uint32_t stype, uint32_t ttype,
 			return SEPOL_EEXIST;
 		}
 		if (datum->otype == otype)
-			break;
+			match = datum;
 		last = datum;
 		datum = datum->next;
 	}
+	datum = match;
 	if (!datum) {
 		datum = malloc(sizeof(*datum));
 		if (!datum)
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index b0c617d57be2..7c2aea9afd3d 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -23,6 +23,7 @@
 #include "test-ebitmap.h"
 #include "test-linker.h"
 #include "test-linker-bounds.h"
+#include "test-filename-trans.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
 #include "test-cil-order.h"
@@ -104,6 +105,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(linker_bounds);
+	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(cil_order);
diff --git a/libsepol/tests/test-filename-trans.c b/libsepol/tests/test-filename-trans.c
new file mode 100644
index 000000000000..d82895bb8261
--- /dev/null
+++ b/libsepol/tests/test-filename-trans.c
@@ -0,0 +1,103 @@
+#include "test-filename-trans.h"
+
+#include <sepol/errcodes.h>
+#include <sepol/policydb/policydb.h>
+
+/* type and class values, only used as indices by policydb_filetrans_insert() */
+#define INSTALL_T 1
+#define USERADD_T 2
+#define PASSWD_T 3
+#define ETC_T 4
+#define CONF_T 5
+#define SHADOW_T 6
+#define FILE_CLASS 1
+
+int filename_trans_test_init(void)
+{
+	return 0;
+}
+
+int filename_trans_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * A name-based type transition is stored as one datum per result type, each
+ * holding the set of source types.  A source type that already has a result
+ * must be found whatever the position of its datum, also when the datum of
+ * the new result comes first:
+ *
+ *     type_transition install_t etc_t:file conf_t "shadow";
+ *     type_transition useradd_t etc_t:file shadow_t "shadow";
+ *     type_transition useradd_t etc_t:file conf_t "shadow";
+ */
+static void test_filename_trans_insert_conflict(void)
+{
+	policydb_t p;
+	filename_trans_key_t key;
+	const filename_trans_datum_t *datum;
+	uint32_t otype;
+	char name[] = "shadow";
+	int rc;
+
+	CU_ASSERT_FATAL(policydb_init(&p) == 0);
+
+	rc = policydb_filetrans_insert(&p, INSTALL_T, ETC_T, FILE_CLASS, name,
+				       NULL, CONF_T, NULL);
+	CU_ASSERT_EQUAL(rc, SEPOL_OK);
+	rc = policydb_filetrans_insert(&p, USERADD_T, ETC_T, FILE_CLASS, name,
+				       NULL, SHADOW_T, NULL);
+	CU_ASSERT_EQUAL(rc, SEPOL_OK);
+
+	/* conflict with the second datum, the first one has the new result */
+	otype = 0;
+	rc = policydb_filetrans_insert(&p, USERADD_T, ETC_T, FILE_CLASS, name,
+				       NULL, CONF_T, &otype);
+	CU_ASSERT_EQUAL(rc, SEPOL_EEXIST);
+	CU_ASSERT_EQUAL(otype, SHADOW_T);
+
+	/* duplicate of the rule in the second datum */
+	otype = 0;
+	rc = policydb_filetrans_insert(&p, USERADD_T, ETC_T, FILE_CLASS, name,
+				       NULL, SHADOW_T, &otype);
+	CU_ASSERT_EQUAL(rc, SEPOL_EEXIST);
+	CU_ASSERT_EQUAL(otype, SHADOW_T);
+
+	/* a new source type is still added to the datum of its result */
+	rc = policydb_filetrans_insert(&p, PASSWD_T, ETC_T, FILE_CLASS, name,
+				       NULL, SHADOW_T, NULL);
+	CU_ASSERT_EQUAL(rc, SEPOL_OK);
+
+	CU_ASSERT_EQUAL(p.filename_trans_count, 3);
+
+	key.ttype = ETC_T;
+	key.tclass = FILE_CLASS;
+	key.name = name;
+	datum = hashtab_search(p.filename_trans, (hashtab_key_t)&key);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	CU_ASSERT_EQUAL(datum->otype, CONF_T);
+	CU_ASSERT_EQUAL(ebitmap_cardinality(&datum->stypes), 1);
+	CU_ASSERT_TRUE(ebitmap_get_bit(&datum->stypes, INSTALL_T - 1));
+
+	datum = datum->next;
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	CU_ASSERT_EQUAL(datum->otype, SHADOW_T);
+	CU_ASSERT_EQUAL(ebitmap_cardinality(&datum->stypes), 2);
+	CU_ASSERT_TRUE(ebitmap_get_bit(&datum->stypes, USERADD_T - 1));
+	CU_ASSERT_TRUE(ebitmap_get_bit(&datum->stypes, PASSWD_T - 1));
+
+	CU_ASSERT_PTR_NULL(datum->next);
+
+	policydb_destroy(&p);
+}
+
+int filename_trans_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "filename_trans_insert_conflict",
+				test_filename_trans_insert_conflict)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-filename-trans.h b/libsepol/tests/test-filename-trans.h
new file mode 100644
index 000000000000..62271aab38d0
--- /dev/null
+++ b/libsepol/tests/test-filename-trans.h
@@ -0,0 +1,10 @@
+#ifndef TEST_FILENAME_TRANS_H__
+#define TEST_FILENAME_TRANS_H__
+
+#include <CUnit/Basic.h>
+
+int filename_trans_test_init(void);
+int filename_trans_test_cleanup(void);
+int filename_trans_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

