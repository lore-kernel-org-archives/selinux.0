Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446525;
	b=4XHCXKnUVEfg64wNC4aBoQ0wJt9FsrY1R78CNaWUHSQdt1sTSnSAJEqjUBH5IFSJX7K/
	 auIjSsRqnWzbAr2uGSoSkf+SfHNlkB4MQVKbpZcRGwM0N4HS2i6vKd7GDrgTv8dyLgr51
	 YF7YZOxAW2gQicSTwl/dUQ7G93XhfdlEADrWrS3mM3TEsYG5wFW1MVxN0yqBwMxBYWi4D
	 ruLfwFkeKvftG7QilI020D77bRPVgSn0uZBGmlO/D7zoeuBe6IPlyyXSu05wvjR1Opcje
	 ffv1jdt2vvFmnH7UIoqeyBzdPN3/PYWSHvM3h3hMoWeOGDjUokb6TE6bBeLllsSDTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446525;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=G2hDUg65PEByniV8QxxIxWtwJE98kprXaI13SUg8GcQ=;
	b=QuOc93C62h66bcuNZH0W+BMZxS3f0UFl0gT25KPbSYJiK+HEF1EvpH3s/0HdtnG9Cgzb
	 z5U9tHbDfncmt+4Weo1Bleh6M5nOfPuXgvjcnRDNgEx+t3hSFDIheOT+Id2HKMkYINZV+
	 Va5kz9v4HsQqrMY6R5EldfaiRXrnkA88ZmOEnSugz85c6pg7wrTlL0gZsT59g2juC4O1P
	 5OntQQZFeFNP6DDJIbqrBNec7g9nJdrUE6j4Eu4jRxUwqJOdlkbgZ1ihJQiCVCTu95MXv
	 amGxUdZ3YrfbAcj54hmBII3kY1HvYfFGn+SxYeIF5x8BPDP/3MOn64wKF7f6Hz5xrmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIzxGCl3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE07606A680
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE07606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IIzxGCl3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797446523;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=G2hDUg65PEByniV8QxxIxWtwJE98kprXaI13SUg8GcQ=;
	b=IIzxGCl3ok0Ph2oLfKabKiTlYz+tPQjKyKdiJupT9nbv5uiiQGXwv751eW91tNCTGuxGzS
	CQXumYQ6Bj++RusPYNjjmPnksUXNEoznp0dc9FpoJ+24xSvdLNHk3imHsWhkbcDz/KFhAh
	puM357cic84RY5igrwGc0zBWdxipVik=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-sY9rMd3oOCO-gPLLEtAOcA-1; Wed,
 16 Dec 2026 18:42:00 +0000
X-MC-Unique: sY9rMd3oOCO-gPLLEtAOcA-1
X-Mimecast-MFC-AGG-ID: sY9rMd3oOCO-gPLLEtAOcA_1797446520
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 06C8D19560AB
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:42:00 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5819A3000F09
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:41:59 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v4 3/3] libsepol: return users without an MLS level instead of crashing
Date: Wed, 16 Dec 2026 19:41:53 +0100
Message-ID: <20261216184153.403089-4-jjanasek@redhat.com>
In-Reply-To: <20261216184153.403089-1-jjanasek@redhat.com>
References: <20261216184153.403089-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

From: jan janasek <jjanasek@redhat.com>

user_to_record(), which sepol_user_query() and sepol_user_iterate()
use, formats a user's expanded default level and range. Some users have
none: a user that a base policy only requires without declaring it has
no level at all, and a user declared in a module has its level and
range only in semantic form, which is not expanded. For both, the
expanded sensitivity is 0. mls_to_string() then indexed the
sensitivity name array with -1, so for example sepol_user_iterate()
crashed on an MLS base policy with
    optional { require { user wanted_u; ... } ... }
and also after writing that policy and reading it back.

Return such a user without MLS fields, as its level is not available
here. users.h now says that the MLS fields can be missing on a base or
module policy, and that such a record needs a level and range before it
can be passed back to sepol_user_modify(). In a kernel policy every user
has an expanded level, so the check applies only to other policy types.

Also make mls_to_string() check that a level names a sensitivity and
categories that the policy defines, and return an error rather than
index the name arrays out of bounds.

Add tests: a required-only user in an MLS base policy is returned
without MLS fields, both as parsed and after writing and reading back,
while a declared user keeps its level; and mls_to_string() refuses a
sensitivity or category that the policy does not define.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Suggested-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h                | 11 +++-
 libsepol/src/mls.c                            | 43 +++++++++++++-
 libsepol/src/users.c                          | 11 +++-
 .../policies/test-expander/user-required.conf | 34 +++++++++++
 libsepol/tests/test-expander-users.c          | 59 +++++++++++++++++++
 libsepol/tests/test-expander-users.h          |  1 +
 libsepol/tests/test-expander.c                |  5 ++
 libsepol/tests/test-mls-cats.c                | 50 ++++++++++++++++
 8 files changed, 210 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-required.conf

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index 8085a5bb..7d5922eb 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -36,7 +36,16 @@ extern int sepol_user_exists(sepol_handle_t *handle,
 			     const sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key, int *response);
=20
-/* Query a user - returns the user or NULL if not found */
+/*
+ * Query a user - returns the user or NULL if not found.
+ *
+ * On an MLS base or module policydb the MLS level and range of the
+ * returned record can be missing (NULL): a user that a base policy only
+ * requires has none, and for a user declared in a module they are only
+ * available in semantic form. The same applies to sepol_user_iterate().
+ * Such a record cannot be passed back to sepol_user_modify() unless the
+ * level and range are set first.
+ */
 extern int sepol_user_query(sepol_handle_t *handle, const sepol_policydb_t=
 *p,
 			    const sepol_user_key_t *key,
 			    sepol_user_t **response);
diff --git a/libsepol/src/mls.c b/libsepol/src/mls.c
index 3163c14d..da61d7af 100644
--- a/libsepol/src/mls.c
+++ b/libsepol/src/mls.c
@@ -39,13 +39,54 @@
 #include "private.h"
 #include "mls.h"
=20
+/*
+ * True if the level names a sensitivity and categories that the policydb
+ * defines and has a name index for. mls_compute_context_len() and
+ * mls_sid_to_context() index the name arrays with these values unchecked.
+ */
+static int mls_level_in_policy(const policydb_t *policydb,
+			       const mls_level_t *level)
+{
+	ebitmap_node_t *node;
+	unsigned int bit;
+
+	if (!policydb->p_sens_val_to_name || level->sens < 1 ||
+	    level->sens > policydb->p_levels.nprim)
+		return 0;
+
+	ebitmap_for_each_positive_bit(&level->cat, node, bit) {
+		if (!policydb->p_cat_val_to_name ||
+		    bit >=3D policydb->p_cats.nprim)
+			return 0;
+	}
+	return 1;
+}
+
+/*
+ * True if both levels of the context name a sensitivity and categories th=
at
+ * the policydb defines. mls_to_string() checks this before formatting.
+ */
+static int mls_context_in_policy(const policydb_t *policydb,
+				 const context_struct_t *context)
+{
+	return mls_level_in_policy(policydb, &context->range.level[0]) &&
+	       mls_level_in_policy(policydb, &context->range.level[1]);
+}
+
 int mls_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 		  const context_struct_t *mls, char **str)
 {
 	char *ptr =3D NULL, *ptr2 =3D NULL;
+	int len;
+
+	if (policydb->mls && !mls_context_in_policy(policydb, mls)) {
+		ERR(handle,
+		    "MLS level or categories are not defined in this policy");
+		return STATUS_ERR;
+	}
=20
 	/* Temporary buffer - length + NULL terminator */
-	int len =3D mls_compute_context_len(policydb, mls) + 1;
+	len =3D mls_compute_context_len(policydb, mls) + 1;
=20
 	ptr =3D (char *)malloc(len);
 	if (ptr =3D=3D NULL)
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 5f8e6848..6f91a0b5 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -43,8 +43,15 @@ static int user_to_record(sepol_handle_t *handle, const =
policydb_t *policydb,
 			goto err;
 	}
=20
-	/* Extract MLS info */
-	if (policydb->mls) {
+	/*
+	 * Extract MLS info. Only the expanded level and range are reported.
+	 * A user that a base policy only requires, without declaring it,
+	 * has none, and the level and range of a user declared in a module
+	 * are only available in semantic form. Such a user is returned
+	 * without MLS fields.
+	 */
+	if (policydb->mls && !(policydb->policy_type !=3D POLICY_KERN &&
+			       usrdatum->exp_dfltlevel.sens =3D=3D 0)) {
 		context_struct_t context;
 		char *str;
=20
diff --git a/libsepol/tests/policies/test-expander/user-required.conf b/lib=
sepol/tests/policies/test-expander/user-required.conf
new file mode 100644
index 00000000..fa4e4618
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/user-required.conf
@@ -0,0 +1,34 @@
+#
+# A base policy with a user that an optional block only requires and
+# nothing declares, so it has no MLS level or range.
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
+optional {
+	require { user wanted_u; type wanted_t; class CLASS1 PERM1; }
+	allow wanted_t self : CLASS1 PERM1;
+}
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+
+gen_user(USER1,, ROLE1, s0, s0 - s0:c0.c130)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-exp=
ander-users.c
index cb65bd6e..fbf58a1b 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -679,3 +679,62 @@ void test_user_modify_module(void)
 	}
 	policydb_destroy(&mod.p);
 }
+
+struct users_seen {
+	int total, required_ok, declared_ok;
+};
+
+static int count_user(const sepol_user_t *user, void *arg)
+{
+	struct users_seen *seen =3D arg;
+	const char *name =3D sepol_user_get_name(user);
+
+	seen->total++;
+	if (!strcmp(name, "wanted_u") && !sepol_user_get_mlslevel(user) &&
+	    !sepol_user_get_mlsrange(user))
+		seen->required_ok =3D 1;
+	if (!strcmp(name, "USER1") &&
+	    (!mls || (sepol_user_get_mlslevel(user) &&
+		      !strcmp(sepol_user_get_mlslevel(user), "s0"))))
+		seen->declared_ok =3D 1;
+	return 0;
+}
+
+static void check_required_user(sepol_policydb_t *p)
+{
+	struct users_seen seen =3D { 0, 0, 0 };
+	sepol_user_t *wanted =3D NULL;
+
+	CU_ASSERT_EQUAL(sepol_user_iterate(NULL, p, count_user, &seen), 0);
+	CU_ASSERT_EQUAL(seen.total, 2);
+	CU_ASSERT_TRUE(seen.required_ok);
+	CU_ASSERT_TRUE(seen.declared_ok);
+
+	wanted =3D query_user(p, "wanted_u");
+	CU_ASSERT_PTR_NOT_NULL(wanted);
+	if (wanted)
+		CU_ASSERT_PTR_NULL(sepol_user_get_mlslevel(wanted));
+	sepol_user_free(wanted);
+}
+
+/*
+ * A user that a base policy only requires has no MLS level or range. It
+ * is returned without them, both from the base as parsed and after the
+ * base has been written and read back.
+ */
+void test_user_required_only(void)
+{
+	sepol_policydb_t spdb, *back =3D NULL;
+
+	memset(&spdb, 0, sizeof(spdb));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-required.conf"),
+			      0);
+	check_required_user(&spdb);
+	CU_ASSERT_EQUAL(image_round_trip(&spdb, &back), 0);
+	if (back)
+		check_required_user(back);
+	sepol_policydb_free(back);
+	policydb_destroy(&spdb.p);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-exp=
ander-users.h
index b4add8bf..64bc89fc 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -33,5 +33,6 @@ void test_user_modify_add_is_all_or_nothing(void);
 void test_user_modify_category_gap(void);
 void test_user_modify_declares_user(void);
 void test_user_modify_module(void);
+void test_user_required_only(void);
=20
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 7cd3d900..11d475c8 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -393,6 +393,11 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL =3D=3D
+	    CU_add_test(suite, "user_required_only", test_user_required_only)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL =3D=3D CU_add_test(suite, "expander_alias", test_expander_alias)=
) {
 		CU_cleanup_registry();
 		return CU_get_error();
diff --git a/libsepol/tests/test-mls-cats.c b/libsepol/tests/test-mls-cats.c
index 43e21365..6cba32f8 100644
--- a/libsepol/tests/test-mls-cats.c
+++ b/libsepol/tests/test-mls-cats.c
@@ -283,6 +283,53 @@ next:
 	}
 }
=20
+/*
+ * mls_to_string() refuses a level the policy does not define, rather than
+ * indexing the name arrays out of bounds.
+ */
+static void test_mls_cats_undefined_level(void)
+{
+	context_struct_t ctx;
+	char *str =3D NULL;
+
+	if (!mls)
+		return;
+
+	/* A sensitivity past the last one. */
+	context_init(&ctx);
+	ctx.range.level[0].sens =3D cats_policy.p_levels.nprim + 1;
+	ctx.range.level[1].sens =3D 1;
+	CU_ASSERT_NOT_EQUAL(mls_to_string(NULL, &cats_policy, &ctx, &str), 0);
+	CU_ASSERT_PTR_NULL(str);
+	context_destroy(&ctx);
+
+	/* No sensitivity at all, as for a user without a level. */
+	context_init(&ctx);
+	CU_ASSERT_NOT_EQUAL(mls_to_string(NULL, &cats_policy, &ctx, &str), 0);
+	context_destroy(&ctx);
+
+	/* A category past the last one. */
+	context_init(&ctx);
+	ctx.range.level[0].sens =3D 1;
+	ctx.range.level[1].sens =3D 1;
+	CU_ASSERT_EQUAL(ebitmap_set_bit(&ctx.range.level[1].cat,
+					cats_policy.p_cats.nprim, 1),
+			0);
+	CU_ASSERT_NOT_EQUAL(mls_to_string(NULL, &cats_policy, &ctx, &str), 0);
+	context_destroy(&ctx);
+
+	/* A defined one still works. */
+	context_init(&ctx);
+	ctx.range.level[0].sens =3D 1;
+	ctx.range.level[1].sens =3D 1;
+	CU_ASSERT_EQUAL(ebitmap_set_bit(&ctx.range.level[1].cat, 130, 1), 0);
+	CU_ASSERT_EQUAL(mls_to_string(NULL, &cats_policy, &ctx, &str), 0);
+	if (str)
+		CU_ASSERT_STRING_EQUAL(str, "s0-s0:c130");
+	free(str);
+	context_destroy(&ctx);
+}
+
 int mls_cats_add_tests(CU_pSuite suite)
 {
 	if (CU_add_test(suite, "mls_cats_to_string", test_mls_cats_to_string) =3D=
=3D
@@ -294,5 +341,8 @@ int mls_cats_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "mls_cats_random_round_trip",
 			test_mls_cats_random_round_trip) =3D=3D NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "mls_cats_undefined_level",
+			test_mls_cats_undefined_level) =3D=3D NULL)
+		return CU_get_error();
 	return 0;
 }
--=20
2.56.1

