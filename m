Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446522;
	b=B+scg1pa7oY0rMokjJTB2RxMSf5NT8jFgLhEp5iUG4iSnNOK5kQduIdgjR17fRNSpYiu
	 ZEBgHPzL+wnWIM5wq2pJ5gvRwh3pgXTCbo6FtKOla96JDm6Ijk3qxS3aaeCjHu2oTC9MH
	 QhyZ3XpwEt4U8zoad9DSnigXThLg1BjTQOiwoiOdubrQH7nnPkE7bb9v8Qa3F1pOaVNS5
	 heSD0yxBk17/Rigqb0McjTyuu5344iKTLls5BykZAEWUUl2KZ5juFvHBLro9Pg8YcTMtl
	 qO2Ab0IKnmwO7JdEy/e4khlB20EsKrIpeylMWVY33GlqN6o6+kgPefwj4cuerVF0Siw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=GEca7vjTQzSGMDH/oBOCTKV9nx/xV1kbQTfKlhM/hWE=;
	b=djDL3wpL4jtDtOP2ZMukk0SXl+k7OoCjOb023iHDnkFQgM+O5+1rAYVJjRODbrIqWcIg
	 i8SUdktFmsemSXTRLW8cx7JN/us6jFheXUOxfxQTJSh1+6ECs+x3+QWD6JvTOOWCfN5CK
	 HUeq1RZwyTw9Dd8bCIJF/Qr+Fxsu4w8iOpef7bnpcas+pDD/VQeXzW+AcAtFlamNKM74+
	 oJ29eeCMuh21TEE64VooLIKo5uUQkIrEqM7+xdeCom7SAZowpp1uGK2xdV9T2MGzctYy7
	 LfxpZQhi4GPZlx+54gPwZWVXD6FmD3dh4N3T4CXfJcghsWidj++JVIFiWXGG3L8QEPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk13+td6;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1271606A332
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1271606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uk13+td6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797446520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GEca7vjTQzSGMDH/oBOCTKV9nx/xV1kbQTfKlhM/hWE=;
	b=Uk13+td63N0oMeqpuCX+ko7+OXUx80luq532iT6chAUvZH33ojDlHdUvEnM9gQOObatEmh
	Zojgff41GD1OOWhOMAugCbVzQXZVbAymPDpbqIDWk4m/4EDMNAp1WsAm06IKLBdS+zIZUZ
	h9ehbUKZPQb5OiOYO6VYx/aT7uYxaMg=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-117-afZ2HVQQOtGHd8Qx0pDyeQ-1; Wed,
 16 Dec 2026 18:41:58 +0000
X-MC-Unique: afZ2HVQQOtGHd8Qx0pDyeQ-1
X-Mimecast-MFC-AGG-ID: afZ2HVQQOtGHd8Qx0pDyeQ_1797446517
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9AC1D1800488
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:41:57 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id BB6AD30000E7
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:41:56 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v4 1/3] libsepol: validate a user before changing it in sepol_user_modify()
Date: Wed, 16 Dec 2026 19:41:51 +0100
Message-ID: <20261216184153.403089-2-jjanasek@redhat.com>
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
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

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

On a base or module policy, also refuse a default level outside the
user's range, and a level or range with a category that its sensitivity
does not allow: expand_module() rejects the whole policy for such a
user. A kernel policy has always accepted both and still does.

Keep the user's bounds when modifying it. user_datum_init() cleared
them and only the value was restored, so modifying the child of a
userbounds statement dropped the bound. That predates this change.
Since the bound now stays, refuse on a kernel policy a role that the
bounding user does not have: the kernel would not load the policy. A
base or module policy checks bounds when it is expanded.

Add tests on a kernel policy: a failed modification leaves the user's
roles and contexts as they were, and after changing a user's roles the
contexts with the new role are valid and those with the old one are not;
that a base policy refuses a default level outside the range while a
kernel policy accepts it; that a base policy refuses a category that the
sensitivity does not allow, in the level or the range; and that a
modified user keeps its bounds and cannot get a role that its bounding
user does not have.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/users.c                          | 214 +++++++++++--
 .../policies/test-expander/user-sens.conf     |  31 ++
 libsepol/tests/test-expander-users.c          | 295 ++++++++++++++++++
 libsepol/tests/test-expander-users.h          |   5 +
 libsepol/tests/test-expander.c                |  25 ++
 5 files changed, 536 insertions(+), 34 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-sens.conf

diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index bd257dcd..0fa0c6e8 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -99,10 +99,32 @@ err:
 	return STATUS_ERR;
 }
 
+/*
+ * expand_module() rejects a base or module policy with a user whose level
+ * or range has a category that its sensitivity does not allow, so refuse
+ * it here. A kernel policy has always accepted it.
+ */
+static int user_mls_valid(sepol_handle_t *handle, const policydb_t *policydb,
+			  context_struct_t *context, const char *str,
+			  const char *name)
+{
+	if (policydb->policy_type == POLICY_KERN)
+		return 1;
+
+	/* object_r skips the check that the user may have the range. */
+	context->role = OBJECT_R_VAL;
+	if (!mls_context_isvalid(policydb, context)) {
+		ERR(handle, "MLS level or range %s is not valid for user %s",
+		    str, name);
+		return 0;
+	}
+	return 1;
+}
+
 int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		      const sepol_user_key_t *key, const sepol_user_t *user)
 {
-	policydb_t *policydb = &p->p;
+	policydb_t *policydb;
 
 	/* For user data */
 	const char *cname, *cmls_level, *cmls_range;
@@ -119,11 +141,39 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -132,25 +182,6 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -164,7 +195,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* Set the role and every role it dominates */
 		ebitmap_for_each_positive_bit(&roldatum->dominates, rnode,
 					      bit) {
-			if (ebitmap_set_bit(&(usrdatum->roles.roles), bit, 1))
+			if (ebitmap_set_bit(&new_roles, bit, 1))
 				goto omem;
 		}
 	}
@@ -186,8 +217,13 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			context_destroy(&context);
 			goto err;
 		}
-		if (mls_level_cpy(&usrdatum->exp_dfltlevel,
-				  &context.range.level[0]) < 0) {
+		if (!user_mls_valid(handle, policydb, &context, cmls_level,
+				    cname)) {
+			context_destroy(&context);
+			goto err;
+		}
+		if (mls_level_cpy(&new_dfltlevel, &context.range.level[0]) <
+		    0) {
 			ERR(handle, "could not copy MLS level %s", cmls_level);
 			context_destroy(&context);
 			goto err;
@@ -197,7 +233,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* MLS range */
 		if (cmls_range == NULL) {
 			ERR(handle,
-			    "MLS is enabled, but no MLS"
+			    "MLS is enabled, but no MLS "
 			    "range was defined for user %s",
 			    cname);
 			goto err;
@@ -209,12 +245,34 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			context_destroy(&context);
 			goto err;
 		}
-		if (mls_range_cpy(&usrdatum->exp_range, &context.range) < 0) {
+		if (!user_mls_valid(handle, policydb, &context, cmls_range,
+				    cname)) {
+			context_destroy(&context);
+			goto err;
+		}
+		if (mls_range_cpy(&new_range, &context.range) < 0) {
 			ERR(handle, "could not copy MLS range %s", cmls_range);
 			context_destroy(&context);
 			goto err;
 		}
 		context_destroy(&context);
+
+		/*
+		 * expand_module() rejects a base or module policy with a
+		 * user whose default level is outside its range, so refuse
+		 * it here. A kernel policy has always accepted it.
+		 */
+		if (policydb->policy_type != POLICY_KERN &&
+		    !mls_level_between(&new_dfltlevel, &new_range.level[0],
+				       &new_range.level[1])) {
+			ERR(handle,
+			    "MLS default level %s is not within the range %s "
+			    "for user %s",
+			    cmls_level, cmls_range, cname);
+			goto err;
+		}
+
+		have_mls = 1;
 	} else if (cmls_level != NULL || cmls_range != NULL) {
 		ERR(handle,
 		    "MLS is disabled, but MLS level/range "
@@ -223,10 +281,97 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		goto err;
 	}
 
+	/*
+	 * A modified user keeps its bounds, so on a kernel policy refuse roles
+	 * that the bounding user does not have: the kernel rejects a policy
+	 * whose user bounds are violated. A base or module policy checks
+	 * bounds when it is expanded.
+	 */
+	if (policydb->policy_type == POLICY_KERN) {
+		const user_datum_t *cur =
+			hashtab_search(policydb->p_users.table, cname);
+
+		if (cur && cur->bounds) {
+			const user_datum_t *upper =
+				policydb->user_val_to_struct[cur->bounds - 1];
+
+			if (upper && !ebitmap_contains(&upper->roles.roles,
+						       &new_roles)) {
+				ERR(handle,
+				    "roles of user %s exceed those of its "
+				    "bounding user %s",
+				    cname,
+				    policydb->p_user_val_to_name[cur->bounds -
+								 1]);
+				goto err;
+			}
+		}
+	}
+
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
+		uint32_t bounds_cp = usrdatum->bounds;
+		user_datum_destroy(usrdatum);
+		user_datum_init(usrdatum);
+		usrdatum->s.value = value_cp;
+		usrdatum->bounds = bounds_cp;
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
@@ -250,22 +395,19 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -275,12 +417,16 @@ omem:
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
diff --git a/libsepol/tests/policies/test-expander/user-sens.conf b/libsepol/tests/policies/test-expander/user-sens.conf
new file mode 100644
index 00000000..6f3378db
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/user-sens.conf
@@ -0,0 +1,31 @@
+#
+# A base policy with two sensitivities that allow different categories:
+# s0 only c0 and c1, s1 all of c0 to c5.
+#
+class CLASS1
+
+sid kernel
+
+class CLASS1 { PERM1 }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+sensitivity s1;
+dominance { s0 s1 }
+category c0; category c1; category c2; category c3; category c4; category c5;
+level s0:c0.c1;
+level s1:c0.c5;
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
+gen_user(USER1,, ROLE1, s0, s0 - s1:c0.c5)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-expander-users.c
index f273db47..d4923123 100644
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
@@ -75,3 +84,289 @@ void test_expander_user_mapping(void)
 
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
+
+/*
+ * Add a user with the given MLS level and range (ignored without MLS).
+ * Returns what sepol_user_modify() returns.
+ */
+static int add_user_mls(sepol_policydb_t *p, const char *name, const char *role,
+			const char *level, const char *range)
+{
+	sepol_user_t *user = NULL;
+	const char *roles[] = { role };
+	int rc = -1;
+
+	if (sepol_user_create(NULL, &user))
+		return -1;
+	if (sepol_user_set_name(NULL, user, name) ||
+	    sepol_user_set_roles(NULL, user, roles, 1))
+		goto out;
+	if (mls && (sepol_user_set_mlslevel(NULL, user, level) ||
+		    sepol_user_set_mlsrange(NULL, user, range)))
+		goto out;
+	rc = modify_user(p, user);
+out:
+	sepol_user_free(user);
+	return rc;
+}
+
+/*
+ * On a base policy a level or range with a category that its sensitivity
+ * does not allow is refused, since expand_module() would reject the whole
+ * policy for it.
+ */
+void test_user_modify_category_not_in_level(void)
+{
+	user_datum_t *usr;
+	sepol_policydb_t base;
+
+	if (!mls)
+		return;
+
+	memset(&base, 0, sizeof(base));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&base.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-sens.conf"),
+			      0);
+	/* s0 allows only c0 and c1. */
+	CU_ASSERT_NOT_EQUAL(
+		add_user_mls(&base, "range_u", "ROLE1", "s0", "s0-s0:c3"), 0);
+	CU_ASSERT_NOT_EQUAL(add_user_mls(&base, "level_u", "ROLE1", "s0:c3",
+					 "s0-s1:c0.c5"),
+			    0);
+	CU_ASSERT_PTR_NULL(hashtab_search(base.p.p_users.table, "range_u"));
+	CU_ASSERT_PTR_NULL(hashtab_search(base.p.p_users.table, "level_u"));
+	/* An existing user is left as it was. */
+	CU_ASSERT_NOT_EQUAL(
+		add_user_mls(&base, "USER1", "ROLE1", "s0", "s0-s0:c3"), 0);
+	usr = hashtab_search(base.p.p_users.table, "USER1");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(usr);
+	CU_ASSERT_EQUAL(usr->exp_range.level[1].sens, 2);
+	CU_ASSERT_EQUAL(ebitmap_cardinality(&usr->exp_range.level[1].cat), 6);
+	/* s1 allows c3. */
+	CU_ASSERT_EQUAL(add_user_mls(&base, "ok_u", "ROLE1", "s1:c3",
+				     "s0-s1:c0.c5"),
+			0);
+	CU_ASSERT_PTR_NOT_NULL(hashtab_search(base.p.p_users.table, "ok_u"));
+	policydb_destroy(&base.p);
+}
+
+/*
+ * On a base policy a default level outside the user's range is refused,
+ * since expand_module() would reject the whole policy for it. A kernel
+ * policy has always accepted such a user and still does.
+ */
+void test_user_modify_level_outside_range(void)
+{
+	sepol_policydb_t base, *kern;
+
+	if (!mls)
+		return;
+
+	memset(&base, 0, sizeof(base));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&base.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-base.conf"),
+			      0);
+	CU_ASSERT_NOT_EQUAL(add_user_mls(&base, "outside_u", "user_r", "s0:c5",
+					 "s0-s0:c1"),
+			    0);
+	CU_ASSERT_PTR_NULL(hashtab_search(base.p.p_users.table, "outside_u"));
+	/* A level inside the range is still fine. */
+	CU_ASSERT_EQUAL(add_user_mls(&base, "inside_u", "user_r", "s0:c1",
+				     "s0-s0:c1"),
+			0);
+	policydb_destroy(&base.p);
+
+	kern = load_kernel_user_policy();
+	CU_ASSERT_PTR_NOT_NULL_FATAL(kern);
+	CU_ASSERT_EQUAL(add_user_mls(kern, "outside_u", "user_r", "s0:c5",
+				     "s0-s0:c1"),
+			0);
+	sepol_policydb_free(kern);
+}
+
+/*
+ * Modifying a user keeps its bounds. Only CIL can write userbounds, so
+ * set the bound directly on a loaded policy.
+ */
+void test_user_modify_keeps_bounds(void)
+{
+	sepol_policydb_t *kern = load_kernel_user_policy();
+	user_datum_t *joe, *root;
+	sepol_user_t *rec = NULL;
+	const char *sysadm[] = { "sysadm_r" };
+	const char *system[] = { "system_r" };
+	role_datum_t *sysadm_r, *system_r;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(kern);
+	joe = hashtab_search(kern->p.p_users.table, "joe");
+	root = hashtab_search(kern->p.p_users.table, "root");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(joe);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(root);
+	joe->bounds = root->s.value;
+
+	rec = query_user(kern, "joe");
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_EQUAL(sepol_user_set_roles(NULL, rec, sysadm, 1), 0);
+		CU_ASSERT_EQUAL(modify_user(kern, rec), 0);
+		sepol_user_free(rec);
+	}
+	joe = hashtab_search(kern->p.p_users.table, "joe");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(joe);
+	CU_ASSERT_EQUAL(joe->bounds, root->s.value);
+
+	/*
+	 * A role that the bounding user does not have is refused: the kernel
+	 * would not load the policy. root has user_r and sysadm_r only.
+	 */
+	sysadm_r = hashtab_search(kern->p.p_roles.table, "sysadm_r");
+	system_r = hashtab_search(kern->p.p_roles.table, "system_r");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(sysadm_r);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(system_r);
+	CU_ASSERT_FALSE(
+		ebitmap_get_bit(&root->roles.roles, system_r->s.value - 1));
+	rec = query_user(kern, "joe");
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_EQUAL(sepol_user_set_roles(NULL, rec, system, 1), 0);
+		CU_ASSERT_NOT_EQUAL(modify_user(kern, rec), 0);
+		sepol_user_free(rec);
+	}
+	joe = hashtab_search(kern->p.p_users.table, "joe");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(joe);
+	CU_ASSERT_EQUAL(joe->bounds, root->s.value);
+	CU_ASSERT_TRUE(
+		ebitmap_get_bit(&joe->roles.roles, sysadm_r->s.value - 1));
+	CU_ASSERT_FALSE(
+		ebitmap_get_bit(&joe->roles.roles, system_r->s.value - 1));
+	sepol_policydb_free(kern);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-expander-users.h
index cb12143c..4b9adcc5 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -23,5 +23,10 @@
 #define __TEST_EXPANDER_USER_H__
 
 void test_expander_user_mapping(void);
+void test_user_modify_failure_keeps_user(void);
+void test_user_modify_updates_role_cache(void);
+void test_user_modify_category_not_in_level(void);
+void test_user_modify_level_outside_range(void);
+void test_user_modify_keeps_bounds(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index e82e18ba..d4d3063c 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -343,6 +343,31 @@ int expander_add_tests(CU_pSuite suite)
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
+	if (NULL == CU_add_test(suite, "user_modify_category_not_in_level",
+				test_user_modify_category_not_in_level)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_level_outside_range",
+				test_user_modify_level_outside_range)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_keeps_bounds",
+				test_user_modify_keeps_bounds)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "expander_alias", test_expander_alias)) {
 		CU_cleanup_registry();
 		return CU_get_error();
-- 
2.56.1

