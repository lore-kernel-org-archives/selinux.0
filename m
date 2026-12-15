Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374993;
	b=vHtwEHfYkiZBhwANfU2j75csz9t2Pi+PqLuRAk1e0elzOizyloOpirmVdY46SXDSHkBh
	 EmaLFePqT+Re7st3WnekKSKglD3HKGdVzFEqE0fkR9MCYvfPoXgJlDQb7uBmyMjVlbJFD
	 GOby2rn6mXuCWpynZrzIQEHsGa5ROAlPkNdSTxJUuy1fvcCH84cYpq6GneGFgtxDPeH96
	 ylJQYlFOEhI5y/oqmfDTuVHu9B8eUcrqfxbPOrEd4KbrxcpXsveBXvIhlkbx1mrdLnhKk
	 OX0WBTEdXmGUotcYS109lrEkVWXejr/9dLIVZu4Lus00LVsgFg5SOwa8uLgkySqtIeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=u/zVfod6uBLA3eXTHha6O1p4HufMrAfoZU1MzykTVZ0=;
	b=lSJB/LSF6xwfY0FBYI7/0R1hQ0Cqb2UYg1ihbltBmPFsS8uveHkKazlJWn4MKtuKXSSf
	 VcYTHgHSfkd0/LPKP+LnRybb8WfwU7JQVpz3AuJMV0O3ebYU27pP64Tn+NmKTBz7Qp6NB
	 se7eidM9u3iCzLKuoBEU5ZkPvstb/KD0WR5/C154xPA/8lzn711ZdQ692GnOAOF4bU2DB
	 X3tuDIemPw9RvXwGsuSBLFuxs+eK7hjS0wmRQku5tikGhiUHcve4kZ0rNikpEIcuw7P5p
	 ovd4/yuVM3a+tlyTMKyzXTaHlo1ReZW1lb0aHUfvHWzdk5q+D2K+A0mzLF+WWHPedPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VFR23yYE;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A5A606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A5A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VFR23yYE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u/zVfod6uBLA3eXTHha6O1p4HufMrAfoZU1MzykTVZ0=;
	b=VFR23yYEVoTXByhY9376OX4b6QFxGin24qDLTvEO7FhXa06V782Lbouc+1fH/HkeUF1wKe
	AnkRnpDEuSBwqKBjWpw90FaqxJZzTuhONJo4+ttGEuyBvIYEV8NQy/TKQOiwlqxdZfg6z0
	6QzScu40lIDM6Gq2PKl8aCFGLxg3bhU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-178-m6L_18LJMHCE7gArmFbBrg-1; Tue,
 15 Dec 2026 22:49:49 +0000
X-MC-Unique: m6L_18LJMHCE7gArmFbBrg-1
X-Mimecast-MFC-AGG-ID: m6L_18LJMHCE7gArmFbBrg_1797374988
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7739D195608B
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:48 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B29271956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:47 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v3 5/5] libsepol: return users without an MLS level instead of crashing
Date: Tue, 15 Dec 2026 23:49:40 +0100
Message-ID: <20261215224940.306300-6-jjanasek@redhat.com>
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

user_to_record(), which sepol_user_query(), sepol_user_iterate() and
sepol_user_query_by_value() use, formats a user's expanded default
level and range. In a module every user, and in a base a user that the
policy only requires without declaring it, has no expanded level: its
sensitivity is 0. mls_to_string() then indexed the sensitivity name
array with -1, so for example sepol_user_iterate() crashed on an MLS
base policy with
    optional { require { user wanted_u; ... } ... }
and also after writing that policy and reading it back.

Return such a user without MLS fields, as there is nothing to report.
In a kernel policy every user has a level, so the check applies only to
other policy types.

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
 libsepol/src/mls.c                            | 39 +++++++++++-
 libsepol/src/mls.h                            |  9 +++
 libsepol/src/users.c                          | 10 +++-
 .../policies/test-expander/user-required.conf | 34 +++++++++++
 libsepol/tests/test-expander-users.c          | 59 +++++++++++++++++++
 libsepol/tests/test-expander-users.h          |  1 +
 libsepol/tests/test-expander.c                |  5 ++
 libsepol/tests/test-mls-cats.c                | 50 ++++++++++++++++
 8 files changed, 204 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-required.conf

diff --git a/libsepol/src/mls.c b/libsepol/src/mls.c
index 3163c14d..44900049 100644
--- a/libsepol/src/mls.c
+++ b/libsepol/src/mls.c
@@ -39,13 +39,50 @@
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
+int mls_context_in_policy(const policydb_t *policydb,
+			  const context_struct_t *context)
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
diff --git a/libsepol/src/mls.h b/libsepol/src/mls.h
index f529701b..d5c13f86 100644
--- a/libsepol/src/mls.h
+++ b/libsepol/src/mls.h
@@ -31,6 +31,15 @@
 extern int mls_from_string(sepol_handle_t *handle, const policydb_t *polic=
ydb,
 			   const char *str, context_struct_t *mls);
=20
+/*
+ * True if both levels of the context name a sensitivity and categories th=
at
+ * the policydb defines and has a name index for. Callers that format a
+ * context with mls_compute_context_len()/mls_sid_to_context() must check =
this
+ * first on an MLS policydb: those index the name arrays unchecked.
+ */
+extern int mls_context_in_policy(const policydb_t *policydb,
+				 const context_struct_t *context);
+
 extern int mls_to_string(sepol_handle_t *handle, const policydb_t *policyd=
b,
 			 const context_struct_t *mls, char **str);
=20
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 544353f0..9b055f51 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -43,8 +43,14 @@ static int user_to_record(sepol_handle_t *handle, const =
policydb_t *policydb,
 			goto err;
 	}
=20
-	/* Extract MLS info */
-	if (policydb->mls) {
+	/*
+	 * Extract MLS info. A base or module policy can hold a user without
+	 * an expanded level: in a module every user, and in a base a user
+	 * that the policy only requires, not declares. Such a user is
+	 * returned without MLS fields.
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
index fbcd778f..2d34d460 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -488,3 +488,62 @@ void test_user_modify_declares_user(void)
 	policydb_destroy(&expanded);
 	policydb_destroy(&spdb.p);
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
index cba71beb..088a369c 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -29,5 +29,6 @@ void test_user_modify_kernel_not_declared(void);
 void test_user_modify_add_is_all_or_nothing(void);
 void test_user_modify_category_gap(void);
 void test_user_modify_declares_user(void);
+void test_user_required_only(void);
=20
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index b072d0b2..5e07bbd8 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -372,6 +372,11 @@ int expander_add_tests(CU_pSuite suite)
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

