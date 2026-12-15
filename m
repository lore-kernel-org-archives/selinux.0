Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374989;
	b=d/AYcs1pKdqP8JR00kTuySxY0J53fKCqWd2bW6HB2smLRw4o6goA8biLHIxSYk6Mamim
	 N0q0cdpCVAFExn6LhrdYajSzPcMb9BoegXWhYdz7eWxO7fTVO+kVlB3o5Kq8hKo78Opm1
	 z+6KB4bDk7d0uzDDJDnTf3/VfCk5QUQa0HNq2WEWb1El335hU9sxbKjTBabnuGVqQjguB
	 OWZeYBp24FJl56TapVtrFen9VuuaEqQTcYj1iYKFgdcD0fcC3rR7ytqowLN1Fyk9APAK0
	 riYOz/aM5g4HEm9xRIcGmucIE86IQXOxoZSCWU/HTxIcfVJER51vCfjpidTgIM4HYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374989;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=v0yxJDC56TkosvMMquCCYDmha+d/K+737LP/0LUglCw=;
	b=pxS/KP8dul7bGoiDQqKCfbcwu8AkGS0AMQv5St7W8uBpsgRHaPgARbnJ5c+KXx4PSOe7
	 8rU5j5vpmZJijcv1aaCMgggAVcj/uAFNXWIuuJ3F2PxSxav6V0x9lxydAXoBsu0URIN8M
	 L1p5S4Q/z7t+3b9mC7LNyxIoXhQ4KSlr1JFSJM3zzRShLEgLciIhSqZI9lrrKgGT96Z0b
	 zYr6ciYv16q+LMDqOcLqhBlsaNITK2c9vkEJSJBSywf1H7Ls8bRDLS3WR5e/PqnH/nmYN
	 uRFclBRAS1fmGAxuTEzNTOWSSRb3jXGv771vtAlNkDtinkp1kX4y9BUe+n3zkNW2iPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PsbrlG9q;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84593606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84593606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PsbrlG9q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374987;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=v0yxJDC56TkosvMMquCCYDmha+d/K+737LP/0LUglCw=;
	b=PsbrlG9qJWeSHz/6LHUK/BOv8NsmAM6GsltTTCyZlOVfCPuAWEbzEZJ5Onv90Td2a8Wgw2
	Aad2udgOM+P3IZDCgyzry1SuKPIyCqcO48bZGlGJFQlAP20qcULRpOrnZgHo3abuxkuuvs
	ZgVm+71aAOI25xn7zDcUwHDgG1jrU7M=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-645-OBiH9dIuM4K7m6EkWxN5Sg-1; Tue,
 15 Dec 2026 22:49:45 +0000
X-MC-Unique: OBiH9dIuM4K7m6EkWxN5Sg-1
X-Mimecast-MFC-AGG-ID: OBiH9dIuM4K7m6EkWxN5Sg_1797374984
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DD2831956088
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:43 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3C9BA1956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:43 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v3 1/5] libsepol: do not merge separate category ranges in mls_level_to_semantic()
Date: Tue, 15 Dec 2026 23:49:36 +0100
Message-ID: <20261215224940.306300-2-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-1-jjanasek@redhat.com>
References: <20261215224940.306300-1-jjanasek@redhat.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

From: jan janasek <jjanasek@redhat.com>

mls_level_to_semantic() turns a category bitmap into semantic category
ranges. It walked every bit of the bitmap's nodes and closed a range
only when it saw a clear bit. ebitmap nodes cover 64 categories each
and a node with no category set does not exist, so when a set skips a
whole node there is no clear bit between its parts: c63 and c128,
with nothing in c64..c127, became the single range c63..c128.

Walk only the set bits and extend the open range only when a category
directly follows it.

The function has no caller that runs today (both are on paths that
skip kernel-format policies), so make it, and mls_range_to_semantic(),
internal non-static functions declared in policydb_internal.h; this
lets a test check it directly and lets a following change use it. Add
a test with categories up to c130 that converts several category sets
to semantic form and back and checks that the bitmap is unchanged.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Suggested-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/policydb.c                       |  43 +++---
 libsepol/src/policydb_internal.h              |   5 +
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/policies/test-mls-cats/cats.conf    |  29 +++++
 libsepol/tests/test-mls-cats.c                | 123 ++++++++++++++++++
 libsepol/tests/test-mls-cats.h                |  10 ++
 6 files changed, 190 insertions(+), 22 deletions(-)
 create mode 100644 libsepol/tests/policies/test-mls-cats/cats.conf
 create mode 100644 libsepol/tests/test-mls-cats.c
 create mode 100644 libsepol/tests/test-mls-cats.h

diff --git a/libsepol/src/policydb.c b/libsepol/src/policydb.c
index 5d6f3283..ed7b27ea 100644
--- a/libsepol/src/policydb.c
+++ b/libsepol/src/policydb.c
@@ -55,6 +55,7 @@
 #include "debug.h"
 #include "mls.h"
 #include "policydb_validate.h"
+#include "policydb_internal.h"
=20
 #define POLICYDB_TARGET_SZ ARRAY_SIZE(policydb_target_strings)
 const char *const policydb_target_strings[] =3D { POLICYDB_STRING,
@@ -1748,7 +1749,7 @@ static int mls_read_semantic_range_helper(mls_semanti=
c_range_t *r,
 	return rc;
 }
=20
-static int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl)
+int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl)
 {
 	unsigned int i;
 	ebitmap_node_t *cnode;
@@ -1756,33 +1757,31 @@ static int mls_level_to_semantic(mls_level_t *l, ml=
s_semantic_level_t *sl)
=20
 	mls_semantic_level_init(sl);
 	sl->sens =3D l->sens;
-	ebitmap_for_each_bit(&l->cat, cnode, i) {
-		if (ebitmap_node_get_bit(cnode, i)) {
-			if (open_cat)
-				continue;
-			open_cat =3D (mls_semantic_cat_t *)malloc(
-				sizeof(mls_semantic_cat_t));
-			if (!open_cat)
-				return -1;
-
-			mls_semantic_cat_init(open_cat);
-			open_cat->low =3D i + 1;
-			open_cat->next =3D sl->cat;
-			sl->cat =3D open_cat;
-		} else {
-			if (!open_cat)
-				continue;
-			open_cat->high =3D i;
-			open_cat =3D NULL;
+	ebitmap_for_each_positive_bit(&l->cat, cnode, i) {
+		/*
+		 * Extend the open range only if this category is adjacent;
+		 * a gap of a whole ebitmap node has no clear bit to visit.
+		 */
+		if (open_cat && open_cat->high =3D=3D i) {
+			open_cat->high =3D i + 1;
+			continue;
 		}
+		open_cat =3D (mls_semantic_cat_t *)malloc(
+			sizeof(mls_semantic_cat_t));
+		if (!open_cat)
+			return -1;
+
+		mls_semantic_cat_init(open_cat);
+		open_cat->low =3D i + 1;
+		open_cat->high =3D i + 1;
+		open_cat->next =3D sl->cat;
+		sl->cat =3D open_cat;
 	}
-	if (open_cat)
-		open_cat->high =3D i;
=20
 	return 0;
 }
=20
-static int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr)
+int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr)
 {
 	if (mls_level_to_semantic(&r->level[0], &sr->level[0]))
 		return -1;
diff --git a/libsepol/src/policydb_internal.h b/libsepol/src/policydb_inter=
nal.h
index f572477a..f664f801 100644
--- a/libsepol/src/policydb_internal.h
+++ b/libsepol/src/policydb_internal.h
@@ -2,6 +2,11 @@
 #define _SEPOL_POLICYDB_INTERNAL_H_
=20
 #include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
=20
 extern const char *const policydb_target_strings[];
+
+/* Convert an expanded MLS level or range to its semantic form. */
+extern int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl);
+extern int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr);
 #endif
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-test=
s.c
index 1b70be01..a7a1b99d 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -27,6 +27,7 @@
 #include "test-neverallow.h"
 #include "test-kernel-to-cil.h"
 #include "test-ocontext.h"
+#include "test-mls-cats.h"
=20
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -78,6 +79,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(neverallow);
 	DECLARE_SUITE(kernel_to_cil);
 	DECLARE_SUITE(ocontext);
+	DECLARE_SUITE(mls_cats);
=20
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-mls-cats/cats.conf b/libsepol/tes=
ts/policies/test-mls-cats/cats.conf
new file mode 100644
index 00000000..638d8b0a
--- /dev/null
+++ b/libsepol/tests/policies/test-mls-cats/cats.conf
@@ -0,0 +1,29 @@
+#
+# An MLS policy with categories c0 to c130, so that a category set can
+# span bitmap nodes (64 categories each) and skip one entirely.
+#
+class CLASS1
+
+sid kernel
+
+class CLASS1 { PERM1 }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0; category c1; category c2; category c3; category c4; category =
c5; category c6; category c7; category c8; category c9; category c10; categ=
ory c11; category c12; category c13; category c14; category c15; category c=
16; category c17; category c18; category c19; category c20; category c21; c=
ategory c22; category c23; category c24; category c25; category c26; catego=
ry c27; category c28; category c29; category c30; category c31; category c3=
2; category c33; category c34; category c35; category c36; category c37; ca=
tegory c38; category c39; category c40; category c41; category c42; categor=
y c43; category c44; category c45; category c46; category c47; category c48=
; category c49; category c50; category c51; category c52; category c53; cat=
egory c54; category c55; category c56; category c57; category c58; category=
 c59; category c60; category c61; category c62; category c63; category c64;=
 category c65; category c66; category c67; category c68; category c69; cate=
gory c70; category c71; category c72; category c73; category c74; category =
c75; category c76; category c77; category c78; category c79; category c80; =
category c81; category c82; category c83; category c84; category c85; categ=
ory c86; category c87; category c88; category c89; category c90; category c=
91; category c92; category c93; category c94; category c95; category c96; c=
ategory c97; category c98; category c99; category c100; category c101; cate=
gory c102; category c103; category c104; category c105; category c106; cate=
gory c107; category c108; category c109; category c110; category c111; cate=
gory c112; category c113; category c114; category c115; category c116; cate=
gory c117; category c118; category c119; category c120; category c121; cate=
gory c122; category c123; category c124; category c125; category c126; cate=
gory c127; category c128; category c129; category c130;
+level s0:c0.c130;
+
+mlsconstrain CLASS1 { PERM1 } ( h1 dom h2 );
+')
+
+type TYPE1;
+
+allow TYPE1 self : CLASS1 { PERM1 };
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+
+gen_user(USER1,, ROLE1, s0, s0 - s0:c0.c130)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-mls-cats.c b/libsepol/tests/test-mls-cats.c
new file mode 100644
index 00000000..519a5d0c
--- /dev/null
+++ b/libsepol/tests/test-mls-cats.c
@@ -0,0 +1,123 @@
+/*
+ * Category sets that span ebitmap nodes (64 categories each), including
+ * sets that skip a node entirely: c63 and c128 are in nodes 0 and 2, and
+ * there is no node 1 when nothing in c64..c127 is set. Code that walks
+ * every bit of the existing nodes never sees a clear bit between c63 and
+ * c128, so it must not treat them as one run.
+ */
+
+#include "test-mls-cats.h"
+#include "helpers.h"
+
+#include <CUnit/Basic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/mls_types.h>
+#include <sepol/policydb/policydb.h>
+
+#include "../src/policydb_internal.h"
+
+extern int mls;
+
+static policydb_t cats_policy;
+static int cats_policy_loaded;
+
+struct cat_case {
+	const unsigned int cats[8];
+	unsigned int ncats;
+	const char *str; /* how the category set must be written */
+};
+
+static const struct cat_case cases[] =3D {
+	{ { 62, 63, 128 }, 3, "c62,c63,c128" },
+	{ { 62, 128 }, 2, "c62,c128" },
+	{ { 63, 128 }, 2, "c63,c128" },
+	{ { 63, 64, 65, 128, 129, 130 }, 6, "c63.c65,c128.c130" },
+	{ { 63, 64 }, 2, "c63,c64" },
+	{ { 0, 1, 2, 64 }, 4, "c0.c2,c64" },
+	{ { 62, 63, 64 }, 3, "c62.c64" },
+	{ { 130 }, 1, "c130" },
+};
+
+static int set_cats(mls_level_t *l, const struct cat_case *c)
+{
+	unsigned int i;
+
+	mls_level_init(l);
+	l->sens =3D 1;
+	for (i =3D 0; i < c->ncats; i++) {
+		if (ebitmap_set_bit(&l->cat, c->cats[i], 1))
+			return -1;
+	}
+	return 0;
+}
+
+int mls_cats_test_init(void)
+{
+	if (!mls)
+		return 0;
+	if (test_load_policy(&cats_policy, POLICY_BASE, mls, "test-mls-cats",
+			     "cats.conf"))
+		return -1;
+	cats_policy_loaded =3D 1;
+	return 0;
+}
+
+int mls_cats_test_cleanup(void)
+{
+	if (cats_policy_loaded)
+		policydb_destroy(&cats_policy);
+	cats_policy_loaded =3D 0;
+	return 0;
+}
+
+/*
+ * Converting a level to its semantic form and expanding it again gives
+ * back exactly the same categories: no category between two separate
+ * runs is added.
+ */
+static void test_mls_cats_semantic_round_trip(void)
+{
+	unsigned int i;
+
+	if (!mls)
+		return;
+
+	for (i =3D 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		mls_level_t level, back;
+		mls_semantic_level_t sl;
+
+		mls_level_init(&back);
+		mls_semantic_level_init(&sl);
+		if (set_cats(&level, &cases[i])) {
+			CU_FAIL("out of memory");
+			mls_level_destroy(&level);
+			continue;
+		}
+
+		CU_ASSERT_EQUAL(mls_level_to_semantic(&level, &sl), 0);
+		CU_ASSERT_EQUAL(mls_semantic_level_expand(&sl, &back,
+							  &cats_policy, NULL),
+				0);
+		CU_ASSERT_EQUAL(back.sens, level.sens);
+		CU_ASSERT(ebitmap_cmp(&back.cat, &level.cat));
+		if (!ebitmap_cmp(&back.cat, &level.cat))
+			printf("\n  semantic round trip changed %s\n",
+			       cases[i].str);
+
+		mls_semantic_level_destroy(&sl);
+		mls_level_destroy(&back);
+		mls_level_destroy(&level);
+	}
+}
+
+int mls_cats_add_tests(CU_pSuite suite)
+{
+	if (CU_add_test(suite, "mls_cats_semantic_round_trip",
+			test_mls_cats_semantic_round_trip) =3D=3D NULL)
+		return CU_get_error();
+	return 0;
+}
diff --git a/libsepol/tests/test-mls-cats.h b/libsepol/tests/test-mls-cats.h
new file mode 100644
index 00000000..f31485ae
--- /dev/null
+++ b/libsepol/tests/test-mls-cats.h
@@ -0,0 +1,10 @@
+#ifndef __TEST_MLS_CATS_H__
+#define __TEST_MLS_CATS_H__
+
+#include <CUnit/Basic.h>
+
+int mls_cats_test_init(void);
+int mls_cats_test_cleanup(void);
+int mls_cats_add_tests(CU_pSuite suite);
+
+#endif
--=20
2.56.1

