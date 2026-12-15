Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374990;
	b=n39da0+nyHOKzyoloWiXA1r/FeZZFSk4pEMhGleSbVcAcvjYJFt+2PSkSj8kN24Pr4xq
	 1cHUwqRFsmxxwz3POSgu1Tr3hMVe6yrr05lIEz97ytM+Rp41AsiZtFfRdkutR8aMjbPYq
	 a7Cw41IOS+OMWGDB1zN82OMj/reGK+IUsxWuKLGzLc4L2/ovIWARDCEZRkHXegtP71Ago
	 Rf9SE9Tg/GiqySxNQrclF7+fLcl+DAb3bNbqUuZD/cAd3h5abmYXNTbih0wH0pGZfyAQB
	 UK2F8qsHBaa2TMaH3OC8MAmj6KaiQ/7al8ldDdZWuZlLEDyoRxpNQRhoEcg8K/1qZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374990;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=KKGsCSj4AlFeRH5N7jWiGO/PcQXv8Ddtpii9Z5kLdLM=;
	b=k3DWk8mlXfUHCoHi8oDuQ131faRGXM4WY0LASybFhXot5+pxF4YiK7Fb3HIPTfGrVy5a
	 3CbgRAwaRl4AjoSXHRM+SnOO++OXP06li8Ve/3+MALJOY1CbEBl/yaB2SA+wS526yn3Uw
	 z33BlNt2d0AKqvDJjP42lnqUKytd/tlcHXpipD6a+OYPm3UUkBa8+YcH+qLcoGq/NQccn
	 jM5K1Hp0n26Vxfn6KqscxmfdBEiafgb2iEYFW/YJH3Ji/wI+W4MGLEfhzYb/Rel9pprHl
	 bFzYv7i6eDY5FBZUEYLD+DrKUjwNmhg2e1wWyrgoJtyqH+nsZtmddViRIhF2X7mv7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="i0N4F+/N";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F52606A329
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i0N4F+/N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374989;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KKGsCSj4AlFeRH5N7jWiGO/PcQXv8Ddtpii9Z5kLdLM=;
	b=i0N4F+/N/01CgMA7xsazAdLPsEQyEAJJe2R16Br55YX+Yftiy1UraddOKNoA8hLMY9gDLl
	jOR/4fuxnzD8jf5GsNIPo0FYpjLMkheBPIyVVZ0EiVD+n8UmebUwCAxPgFkAZS91iYpkwY
	WZjKNHUpiMyOcFy3j1OC2oP3xARAOTU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-137-FORqveXTN1-H7MSNblDF3g-1; Tue,
 15 Dec 2026 22:49:46 +0000
X-MC-Unique: FORqveXTN1-H7MSNblDF3g-1
X-Mimecast-MFC-AGG-ID: FORqveXTN1-H7MSNblDF3g_1797374986
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 0D1B4195609E
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:46 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5DBFF1956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:45 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v3 3/5] libsepol: validate a user before changing it in sepol_user_modify()
Date: Tue, 15 Dec 2026 23:49:38 +0100
Message-ID: <20261215224940.306300-4-jjanasek@redhat.com>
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
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

From: jan janasek <jjanasek@redhat.com>

sepol_user_modify() destroyed an existing user's data before looking at
the new data. A modification that then failed, for example on an
undefined role or a malformed MLS level, returned an error but left the
user with no roles and an empty role cache, so contexts using the user
were no longer valid.

It also built the user's expanded role cache, which context_is_valid()
uses, only when adding a user. Modifying an existing user left the
cache empty, so after a successful modification no context using that
user was valid until something else rebuilt the cache.

Resolve and validate the roles and the MLS level and range, and build
the role cache, before touching the user; then replace the user's data
in one step. Also reject a NULL policydb, key or record, and the
addition of a user when the user count is already at its maximum.

Add tests on a kernel policy: a failed modification leaves the user's
roles and contexts as they were, and after changing a user's roles the
contexts with the new role are valid and those with the old one are not.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/users.c                 | 138 ++++++++++++++++++++-------
 libsepol/tests/test-expander-users.c | 136 ++++++++++++++++++++++++++
 libsepol/tests/test-expander-users.h |   2 +
 libsepol/tests/test-expander.c       |  10 ++
 4 files changed, 252 insertions(+), 34 deletions(-)

diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index bd257dcd..cfad5b09 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -102,7 +102,7 @@ err:
 int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		      const sepol_user_key_t *key, const sepol_user_t *user)
 {
-	policydb_t *policydb = &p->p;
+	policydb_t *policydb;
 
 	/* For user data */
 	const char *cname, *cmls_level, *cmls_range;
@@ -119,11 +119,39 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	context_struct_t context;
 	unsigned bit;
 	int new = 0;
+	int have_mls = 0;
 
 	ebitmap_node_t *rnode;
 
+	/*
+	 * Resolved/validated new state, built up before touching any
+	 * existing user_datum. This way a validation failure (e.g. an
+	 * undefined role name, or a malformed MLS level/range -- both
+	 * trivially caused by a bad caller argument, not just OOM) never
+	 * leaves a previously-valid user blanked out or partially updated
+	 * in the live policydb.
+	 */
+	ebitmap_t new_roles;
+	ebitmap_t new_cache;
+	mls_level_t new_dfltlevel;
+	mls_range_t new_range;
+
+	ebitmap_init(&new_roles);
+	ebitmap_init(&new_cache);
+	mls_level_init(&new_dfltlevel);
+	mls_range_init(&new_range);
+
+	if (!p || !key || !user)
+		return STATUS_ERR;
+
+	policydb = &p->p;
+
 	/* First, extract all the data */
 	sepol_user_key_unpack(key, &cname);
+	if (!cname) {
+		ERR(handle, "user key name is NULL");
+		return STATUS_ERR;
+	}
 
 	cmls_level = sepol_user_get_mlslevel(user);
 	cmls_range = sepol_user_get_mlsrange(user);
@@ -132,25 +160,6 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	if (sepol_user_get_roles(handle, user, &roles, &num_roles) < 0)
 		goto err;
 
-	/* Now, see if a user exists */
-	usrdatum = hashtab_search(policydb->p_users.table, cname);
-
-	/* If it does, we will modify it */
-	if (usrdatum) {
-		int value_cp = usrdatum->s.value;
-		user_datum_destroy(usrdatum);
-		user_datum_init(usrdatum);
-		usrdatum->s.value = value_cp;
-
-		/* Otherwise, create a new one */
-	} else {
-		usrdatum = (user_datum_t *)malloc(sizeof(user_datum_t));
-		if (!usrdatum)
-			goto omem;
-		user_datum_init(usrdatum);
-		new = 1;
-	}
-
 	/* For every role */
 	for (i = 0; i < num_roles; i++) {
 		/* Search for the role */
@@ -164,7 +173,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* Set the role and every role it dominates */
 		ebitmap_for_each_positive_bit(&roldatum->dominates, rnode,
 					      bit) {
-			if (ebitmap_set_bit(&(usrdatum->roles.roles), bit, 1))
+			if (ebitmap_set_bit(&new_roles, bit, 1))
 				goto omem;
 		}
 	}
@@ -186,8 +195,8 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			context_destroy(&context);
 			goto err;
 		}
-		if (mls_level_cpy(&usrdatum->exp_dfltlevel,
-				  &context.range.level[0]) < 0) {
+		if (mls_level_cpy(&new_dfltlevel, &context.range.level[0]) <
+		    0) {
 			ERR(handle, "could not copy MLS level %s", cmls_level);
 			context_destroy(&context);
 			goto err;
@@ -197,7 +206,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* MLS range */
 		if (cmls_range == NULL) {
 			ERR(handle,
-			    "MLS is enabled, but no MLS"
+			    "MLS is enabled, but no MLS "
 			    "range was defined for user %s",
 			    cname);
 			goto err;
@@ -209,12 +218,14 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			context_destroy(&context);
 			goto err;
 		}
-		if (mls_range_cpy(&usrdatum->exp_range, &context.range) < 0) {
+		if (mls_range_cpy(&new_range, &context.range) < 0) {
 			ERR(handle, "could not copy MLS range %s", cmls_range);
 			context_destroy(&context);
 			goto err;
 		}
 		context_destroy(&context);
+
+		have_mls = 1;
 	} else if (cmls_level != NULL || cmls_range != NULL) {
 		ERR(handle,
 		    "MLS is disabled, but MLS level/range "
@@ -223,10 +234,68 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		goto err;
 	}
 
+	/*
+	 * Pre-compute the expanded role cache from the validated,
+	 * already-fully-expanded new_roles bitmap (flags=0, so this is
+	 * just an OOM-checked deep copy -- see role_set_expand()). Doing
+	 * this before touching the live user_datum means a failure here
+	 * (the only way role_set_expand can fail with flags=0 and no
+	 * rolemap) never leaves an existing, previously-valid user with
+	 * its roles/MLS replaced but its cache blanked.
+	 */
+	{
+		role_set_t tmp_role_set = { .roles = new_roles, .flags = 0 };
+		if (role_set_expand(&tmp_role_set, &new_cache, policydb, NULL,
+				    NULL)) {
+			ERR(handle, "unable to expand role set for user %s",
+			    cname);
+			goto omem;
+		}
+	}
+
+	/*
+	 * All names and MLS strings are validated; only now do we look up
+	 * (and possibly destroy/reinitialize) the target user_datum.
+	 */
+	usrdatum = hashtab_search(policydb->p_users.table, cname);
+
+	/* If it does, we will modify it */
+	if (usrdatum) {
+		uint32_t value_cp = usrdatum->s.value;
+		user_datum_destroy(usrdatum);
+		user_datum_init(usrdatum);
+		usrdatum->s.value = value_cp;
+
+		/* Otherwise, create a new one */
+	} else {
+		usrdatum = (user_datum_t *)malloc(sizeof(user_datum_t));
+		if (!usrdatum)
+			goto omem;
+		user_datum_init(usrdatum);
+		new = 1;
+	}
+
+	/* Transfer ownership of the validated roles/MLS/cache data to usrdatum */
+	usrdatum->roles.roles = new_roles;
+	ebitmap_init(&new_roles);
+	usrdatum->cache = new_cache;
+	ebitmap_init(&new_cache);
+	if (have_mls) {
+		usrdatum->exp_dfltlevel = new_dfltlevel;
+		usrdatum->exp_range = new_range;
+		mls_level_init(&new_dfltlevel);
+		mls_range_init(&new_range);
+	}
+
 	/* If there are no errors, and this is a new user, add the user to policy */
 	if (new) {
 		void *tmp_ptr;
 
+		if (policydb->p_users.nprim == UINT32_MAX) {
+			ERR(handle, "too many users");
+			goto err;
+		}
+
 		/* Ensure reverse lookup array has enough space */
 		tmp_ptr = reallocarray(policydb->user_val_to_struct,
 				       policydb->p_users.nprim + 1,
@@ -250,22 +319,19 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			goto omem;
 
 		/* Store user */
-		usrdatum->s.value = ++policydb->p_users.nprim;
+		usrdatum->s.value = policydb->p_users.nprim + 1;
 		if (hashtab_insert(policydb->p_users.table, name,
 				   (hashtab_datum_t)usrdatum) < 0)
 			goto omem;
+		policydb->p_users.nprim++;
 
 		/* Set up reverse entry */
 		policydb->p_user_val_to_name[usrdatum->s.value - 1] = name;
 		policydb->user_val_to_struct[usrdatum->s.value - 1] = usrdatum;
 		name = NULL;
 
-		/* Expand roles */
-		if (role_set_expand(&usrdatum->roles, &usrdatum->cache,
-				    policydb, NULL, NULL)) {
-			ERR(handle, "unable to expand role set");
-			goto err;
-		}
+		/* policydb now owns usrdatum; prevent error path from freeing */
+		new = 0;
 	}
 
 	free(roles);
@@ -275,12 +341,16 @@ omem:
 	ERR(handle, "out of memory");
 
 err:
-	ERR(handle, "could not load %s into policy", name);
+	ERR(handle, "could not load %s into policy", cname);
 
 	free(name);
 	free(roles);
+	ebitmap_destroy(&new_roles);
+	ebitmap_destroy(&new_cache);
+	mls_level_destroy(&new_dfltlevel);
+	mls_range_destroy(&new_range);
 	if (new && usrdatum) {
-		role_set_destroy(&usrdatum->roles);
+		user_datum_destroy(usrdatum);
 		free(usrdatum);
 	}
 	return STATUS_ERR;
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-expander-users.c
index f273db47..64eedcfe 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -23,11 +23,20 @@
 #include "test-expander-users.h"
 #include "helpers.h"
 
+#include <sepol/context.h>
+#include <sepol/context_record.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
 #include <sepol/policydb/policydb.h>
+#include <sepol/user_record.h>
+#include <sepol/users.h>
 #include <CUnit/Basic.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 
 extern policydb_t user_expanded;
+extern int mls;
 
 static void check_user_roles(policydb_t *p, const char *user_name,
 			     const char **role_names, int num_roles)
@@ -75,3 +84,130 @@ void test_expander_user_mapping(void)
 
 	check_user_roles(&user_expanded, "user_check_1", roles1, 2);
 }
+
+/*
+ * Expand user-base.conf into a kernel-format policydb, the kind of policy
+ * that libsemanage passes to sepol_user_modify().
+ */
+static sepol_policydb_t *load_kernel_user_policy(void)
+{
+	sepol_policydb_t *kern = NULL;
+	policydb_t base;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-expander",
+			     "user-base.conf"))
+		return NULL;
+	if (sepol_policydb_create(&kern) ||
+	    link_modules(NULL, &base, NULL, 0, 0) ||
+	    expand_module(NULL, &base, &kern->p, 0, 0)) {
+		sepol_policydb_free(kern);
+		kern = NULL;
+	}
+	policydb_destroy(&base);
+	return kern;
+}
+
+/* 1 if the context is valid in the policy, 0 if not, -1 on error. */
+static int context_valid(sepol_policydb_t *p, const char *ctx)
+{
+	sepol_context_t *con = NULL;
+	char str[128];
+	int rc;
+
+	snprintf(str, sizeof(str), "%s%s", ctx, mls ? ":s0" : "");
+	if (sepol_context_from_string(NULL, str, &con))
+		return -1;
+	rc = sepol_context_check(NULL, p, con) == 0;
+	sepol_context_free(con);
+	return rc;
+}
+
+static sepol_user_t *query_user(sepol_policydb_t *p, const char *name)
+{
+	sepol_user_key_t *key = NULL;
+	sepol_user_t *user = NULL;
+
+	if (sepol_user_key_create(NULL, name, &key))
+		return NULL;
+	if (sepol_user_query(NULL, p, key, &user))
+		user = NULL;
+	sepol_user_key_free(key);
+	return user;
+}
+
+static int modify_user(sepol_policydb_t *p, const sepol_user_t *user)
+{
+	sepol_user_key_t *key = NULL;
+	int rc;
+
+	if (sepol_user_key_create(NULL, sepol_user_get_name(user), &key))
+		return -1;
+	rc = sepol_user_modify(NULL, p, key, user);
+	sepol_user_key_free(key);
+	return rc;
+}
+
+/*
+ * A modification that fails validation (here an undefined role) must
+ * leave the existing user as it was.
+ */
+void test_user_modify_failure_keeps_user(void)
+{
+	sepol_policydb_t *kern = load_kernel_user_policy();
+	sepol_user_t *joe = NULL, *after = NULL;
+	const char **roles = NULL;
+	unsigned int nroles = 0;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(kern);
+	joe = query_user(kern, "joe");
+	CU_ASSERT_PTR_NOT_NULL(joe);
+	if (!joe)
+		goto out;
+	CU_ASSERT_EQUAL(context_valid(kern, "joe:user_r:user_t"), 1);
+
+	CU_ASSERT_EQUAL(sepol_user_add_role(NULL, joe, "no_such_r"), 0);
+	CU_ASSERT_NOT_EQUAL(modify_user(kern, joe), 0);
+
+	after = query_user(kern, "joe");
+	CU_ASSERT_PTR_NOT_NULL(after);
+	if (after) {
+		CU_ASSERT_EQUAL(
+			sepol_user_get_roles(NULL, after, &roles, &nroles), 0);
+		CU_ASSERT_EQUAL(nroles, 1);
+		if (nroles == 1)
+			CU_ASSERT_STRING_EQUAL(roles[0], "user_r");
+		free(roles);
+	}
+	CU_ASSERT_EQUAL(context_valid(kern, "joe:user_r:user_t"), 1);
+out:
+	sepol_user_free(after);
+	sepol_user_free(joe);
+	sepol_policydb_free(kern);
+}
+
+/*
+ * After an existing user's roles change, contexts are validated against
+ * the new roles, not the old ones or none.
+ */
+void test_user_modify_updates_role_cache(void)
+{
+	sepol_policydb_t *kern = load_kernel_user_policy();
+	sepol_user_t *joe = NULL;
+	const char *sysadm[] = { "sysadm_r" };
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(kern);
+	joe = query_user(kern, "joe");
+	CU_ASSERT_PTR_NOT_NULL(joe);
+	if (!joe)
+		goto out;
+	CU_ASSERT_EQUAL(context_valid(kern, "joe:sysadm_r:system_t"), 0);
+
+	CU_ASSERT_EQUAL(sepol_user_set_roles(NULL, joe, sysadm, 1), 0);
+	CU_ASSERT_EQUAL(modify_user(kern, joe), 0);
+
+	CU_ASSERT_EQUAL(context_valid(kern, "joe:sysadm_r:system_t"), 1);
+	CU_ASSERT_EQUAL(context_valid(kern, "joe:user_r:user_t"), 0);
+out:
+	sepol_user_free(joe);
+	sepol_policydb_free(kern);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-expander-users.h
index cb12143c..b8ca31b8 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -23,5 +23,7 @@
 #define __TEST_EXPANDER_USER_H__
 
 void test_expander_user_mapping(void);
+void test_user_modify_failure_keeps_user(void);
+void test_user_modify_updates_role_cache(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 21463acb..da12a3a4 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -342,6 +342,16 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "user_modify_failure_keeps_user",
+				test_user_modify_failure_keeps_user)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_updates_role_cache",
+				test_user_modify_updates_role_cache)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "expander_alias", test_expander_alias)) {
 		CU_cleanup_registry();
 		return CU_get_error();
-- 
2.56.1

