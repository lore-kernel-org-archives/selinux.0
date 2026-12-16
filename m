Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446524;
	b=qFfEvRmF3/e4MRCpbC2vcLXoNvNjtiFxPFfL7pCxY90ik88rZ5RbYN5dTKeAH/U6D1d5
	 GcM9MKrXzySmPmPTJCIPXvhbvOTH+FkhcoUPQb0Hc3LArBmf75BB5IbcIOhIVeAPmmeWb
	 I8SSwxHhvO1Cm4o+lEGaLBCTKI6vhK2/l1aDio4drZInFhpH8CH5NIrVb0kMGYvQ5wcbk
	 WdBqcPPmg3c/kx2pbhDgF7lISVVMWpJGeOYJvFLiUTN0I29mkaacxASmTENo5+7OYo5W6
	 x2LlUg6QVARcn2eQXRzj+a4OQY14zFt8Xpl7kWaMfAnf2VjVxVxSr8TFkEXRFxdYwaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446524;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=mhBndT4opq9YbI6LWxWN1Ly8YVgIvIn9uM6Go1Sbv3k=;
	b=xsRdHOOyWknwEktO1HqGT1w9iCoY/gxoTmXQuwrQLy21O11LZ7/lclew81X0BbMOe/jC
	 U/pdMKocodCoiH23TaAC9/g2PAKhZwBlxgZ4yBEF3gVDv78iP/nqdkemZZB5q4WVCg6oC
	 0wXXkvCA1KdZ0Bq+S9fyCNYqOOrpMj51DuOsd6431Pa7Ll0RV6FWWzFIu05zX7oKq4HD3
	 kQmnb+KDvqJIqWGlhOAd5fIGzej8o/xpJGryJ4jdnGxMn/EyBBsI39k/x9Fk9x9aTzzd5
	 wAUIiR8zU9YwWkGPUfOch3v3xUNyxxLUAuWbh/DhDuZpfDj1nioAQkZKh2OdDRHowgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BIMXd7iJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A1A606A33A
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A1A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BIMXd7iJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797446522;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mhBndT4opq9YbI6LWxWN1Ly8YVgIvIn9uM6Go1Sbv3k=;
	b=BIMXd7iJOVpJQZRo5cmCfRbJTDV3DC+qOVmSvLilU4YZQaLJP2IaSoM18SrAGL6jphAJis
	OxRTKaDTxrOppB0cDP9ekJ3P6t0B/2z/QV4WKMGyNHiz4V8QeAlwuVaBaNXrE/H1XBIKGQ
	bLnM/nOKTH2I4bv7FY3IjhWEOPbidOg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-471-jcE3uX0aO4GJZOyIfAu_YA-1; Wed,
 16 Dec 2026 18:41:59 +0000
X-MC-Unique: jcE3uX0aO4GJZOyIfAu_YA-1
X-Mimecast-MFC-AGG-ID: jcE3uX0aO4GJZOyIfAu_YA_1797446519
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E3DB61956089
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:41:58 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0E5133000707
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:41:57 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace v4 2/3] libsepol: declare users added by sepol_user_modify() in module scope
Date: Wed, 16 Dec 2026 19:41:52 +0100
Message-ID: <20261216184153.403089-3-jjanasek@redhat.com>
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

On a base or module policydb, sepol_user_modify() inserted a new user
into p_users but did not declare it. A user from a user statement has
a SCOPE_DECL entry in scope[SYM_USERS] for its declaring block, and its
bit set in that block's declared.scope[SYM_USERS]. Without the scope
entry, is_id_enabled() treats the user as undeclared, so
link_modules()/expand_module() silently drop it. Without the declared
bit, sepol_module_policydb_to_cil() leaves it out of the module's CIL.

Declare a new user in the global block, which policydb_init() creates
as global->branch_list. Set the declared bit and insert the scope entry
before storing the user, and undo both if a later step fails, so that a
failed call leaves no trace of the user. A kernel policydb, which is
what libsemanage passes in, has no use for either and is not changed.

On an MLS base policydb, a declared user also needs its level and range
in semantic form, which validation, expand and the CIL writer read.
Fill it in, for new and updated users, alongside the expanded form that
was already set.

On an MLS module policydb, refuse to add or modify a user instead; this
used to be accepted. A module numbers only the categories it requires:
if it requires just c63 and c128, they get the values 1 and 2, look
adjacent in the bitmap and would become the single range c63.c128 after
linking. The semantic form cannot be built from the bitmap there.

An existing user is not redeclared. A user that the policy only
requires, without declaring it, is therefore updated but stays
undeclared, so link and expand still leave it out; users.h says so.

Add tests: a user added to a base policy is declared, survives writing
and reading the policy, appears in its CIL and survives link and
expand, with its MLS level and range; a user added to a kernel policy
gets no scope entry and the policy still validates; a failure to
declare leaves the user out entirely, and a retry then works; a range
of c63 and c128 keeps exactly those two categories; and an MLS module
that requires only c63 and c128 is refused, while a module without MLS
gets the user declared.

A user declared inside an optional block is still updated only in the
global datum; if its range changes, expand_module() fails. This is an
existing limitation and is not addressed here.

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h                |  14 +-
 libsepol/src/users.c                          | 114 ++++++-
 .../test-expander/user-module-cats.conf       |  15 +
 libsepol/tests/test-expander-users.c          | 309 ++++++++++++++++++
 libsepol/tests/test-expander-users.h          |   5 +
 libsepol/tests/test-expander.c                |  25 ++
 6 files changed, 480 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/user-module-cats.conf

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index d1c7c5ff..8085a5bb 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -10,7 +10,19 @@
 extern "C" {
 #endif
 
-/* Modify the user, or add it, if the key is not found */
+/*
+ * Modify the user, or add it, if the key is not found. On failure the
+ * policydb is left as it was.
+ *
+ * On a base or module policydb, a user that is added is declared in the
+ * global block, so that link_modules() and expand_module() keep it. A
+ * user that the policy only requires, without declaring it, is updated
+ * but not declared, so link_modules() and expand_module() still leave it
+ * out.
+ *
+ * An MLS module policydb is refused: a module numbers only the categories
+ * it requires, so a user's categories cannot be stored there correctly.
+ */
 extern int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key,
 			     const sepol_user_t *data);
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 0fa0c6e8..5f8e6848 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -9,6 +9,8 @@
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/hashtab.h>
 #include <sepol/policydb/expand.h>
+#include <sepol/policydb/util.h>
+#include "policydb_internal.h"
 #include "user_internal.h"
 #include "mls.h"
 
@@ -121,6 +123,18 @@ static int user_mls_valid(sepol_handle_t *handle, const policydb_t *policydb,
 	return 1;
 }
 
+static void user_scope_destroy(hashtab_key_t key, hashtab_datum_t datum,
+			       void *arg __attribute__((unused)))
+{
+	scope_datum_t *scope = datum;
+
+	free(key);
+	if (scope) {
+		free(scope->decl_ids);
+		free(scope);
+	}
+}
+
 int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		      const sepol_user_key_t *key, const sepol_user_t *user)
 {
@@ -157,11 +171,25 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	ebitmap_t new_cache;
 	mls_level_t new_dfltlevel;
 	mls_range_t new_range;
+	/* Semantic form of the level and range, for a base or module policy */
+	mls_semantic_level_t new_sem_dfltlevel;
+	mls_semantic_range_t new_sem_range;
+	/*
+	 * A new user in a base or module policy is declared in the global
+	 * block, as checkpolicy does for a user statement.
+	 */
+	avrule_decl_t *decl = NULL;
+	hashtab_key_t scope_key = NULL;
+	scope_datum_t *scope_datum = NULL;
+	int declared_bit = 0, scope_inserted = 0;
+	uint32_t value = 0;
 
 	ebitmap_init(&new_roles);
 	ebitmap_init(&new_cache);
 	mls_level_init(&new_dfltlevel);
 	mls_range_init(&new_range);
+	mls_semantic_level_init(&new_sem_dfltlevel);
+	mls_semantic_range_init(&new_sem_range);
 
 	if (!p || !key || !user)
 		return STATUS_ERR;
@@ -175,6 +203,20 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		return STATUS_ERR;
 	}
 
+	/*
+	 * A module numbers only the categories it requires, so the semantic
+	 * form of a user's level and range, which is all a module keeps,
+	 * cannot be built from a category bitmap: requiring only c63 and
+	 * c128 makes them look adjacent. Refuse rather than store wrong
+	 * categories.
+	 */
+	if (policydb->policy_type == POLICY_MOD && policydb->mls) {
+		ERR(handle,
+		    "cannot add or modify user %s in an MLS module policy",
+		    cname);
+		return STATUS_ERR;
+	}
+
 	cmls_level = sepol_user_get_mlslevel(user);
 	cmls_range = sepol_user_get_mlsrange(user);
 
@@ -327,6 +369,15 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		}
 	}
 
+	/*
+	 * A base or module policy keeps a user's level and range in semantic
+	 * form, which is what validation, expand and the CIL writer read.
+	 */
+	if (have_mls && policydb->policy_type != POLICY_KERN &&
+	    (mls_level_to_semantic(&new_dfltlevel, &new_sem_dfltlevel) ||
+	     mls_range_to_semantic(&new_range, &new_sem_range)))
+		goto omem;
+
 	/*
 	 * All names and MLS strings are validated; only now do we look up
 	 * (and possibly destroy/reinitialize) the target user_datum.
@@ -361,6 +412,10 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		usrdatum->exp_range = new_range;
 		mls_level_init(&new_dfltlevel);
 		mls_range_init(&new_range);
+		usrdatum->dfltlevel = new_sem_dfltlevel;
+		usrdatum->range = new_sem_range;
+		mls_semantic_level_init(&new_sem_dfltlevel);
+		mls_semantic_range_init(&new_sem_range);
 	}
 
 	/* If there are no errors, and this is a new user, add the user to policy */
@@ -371,6 +426,28 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			ERR(handle, "too many users");
 			goto err;
 		}
+		value = policydb->p_users.nprim + 1;
+
+		if (policydb->policy_type != POLICY_KERN) {
+			if (!policydb->global ||
+			    !policydb->global->branch_list) {
+				ERR(handle, "policy has no global block");
+				goto err;
+			}
+			decl = policydb->global->branch_list;
+
+			scope_key = strdup(cname);
+			if (!scope_key)
+				goto omem;
+			scope_datum = calloc(1, sizeof(*scope_datum));
+			if (!scope_datum)
+				goto omem;
+			scope_datum->scope = SCOPE_DECL;
+			if (add_i_to_a(decl->decl_id,
+				       &scope_datum->decl_ids_len,
+				       &scope_datum->decl_ids) == -1)
+				goto omem;
+		}
 
 		/* Ensure reverse lookup array has enough space */
 		tmp_ptr = reallocarray(policydb->user_val_to_struct,
@@ -394,12 +471,35 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		if (!name)
 			goto omem;
 
+		/*
+		 * Declare the user, then store it. If a step fails, the
+		 * steps before it are undone below, so that a failed call
+		 * leaves no trace of the user.
+		 */
+		if (decl) {
+			if (ebitmap_set_bit(&decl->declared.scope[SYM_USERS],
+					    value - 1, 1))
+				goto omem;
+			declared_bit = 1;
+			if (hashtab_insert(policydb->scope[SYM_USERS].table,
+					   scope_key, scope_datum) < 0) {
+				ERR(handle, "could not declare user %s", cname);
+				goto err;
+			}
+			scope_inserted = 1;
+		}
+
 		/* Store user */
-		usrdatum->s.value = policydb->p_users.nprim + 1;
+		usrdatum->s.value = value;
 		if (hashtab_insert(policydb->p_users.table, name,
 				   (hashtab_datum_t)usrdatum) < 0)
 			goto omem;
 		policydb->p_users.nprim++;
+		/* The user is in the policy; nothing below undoes that. */
+		scope_key = NULL;
+		scope_datum = NULL;
+		scope_inserted = 0;
+		declared_bit = 0;
 
 		/* Set up reverse entry */
 		policydb->p_user_val_to_name[usrdatum->s.value - 1] = name;
@@ -419,12 +519,24 @@ omem:
 err:
 	ERR(handle, "could not load %s into policy", cname);
 
+	if (scope_inserted) {
+		/* Also frees scope_key and scope_datum. */
+		hashtab_remove(policydb->scope[SYM_USERS].table, scope_key,
+			       user_scope_destroy, NULL);
+		scope_key = NULL;
+		scope_datum = NULL;
+	}
+	if (declared_bit)
+		ebitmap_set_bit(&decl->declared.scope[SYM_USERS], value - 1, 0);
+	user_scope_destroy(scope_key, scope_datum, NULL);
 	free(name);
 	free(roles);
 	ebitmap_destroy(&new_roles);
 	ebitmap_destroy(&new_cache);
 	mls_level_destroy(&new_dfltlevel);
 	mls_range_destroy(&new_range);
+	mls_semantic_level_destroy(&new_sem_dfltlevel);
+	mls_semantic_range_destroy(&new_sem_range);
 	if (new && usrdatum) {
 		user_datum_destroy(usrdatum);
 		free(usrdatum);
diff --git a/libsepol/tests/policies/test-expander/user-module-cats.conf b/libsepol/tests/policies/test-expander/user-module-cats.conf
new file mode 100644
index 00000000..e8d60885
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/user-module-cats.conf
@@ -0,0 +1,15 @@
+#
+# A module that requires only the categories c63 and c128. A module
+# numbers only the categories it requires, so here they get the values
+# 1 and 2 and look adjacent in a category bitmap.
+#
+module catmod 1.0;
+
+require {
+	role user_r;
+ifdef(`enable_mls',`
+	sensitivity s0;
+	category c63;
+	category c128;
+')
+}
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-expander-users.c
index d4923123..cb65bd6e 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -24,6 +24,7 @@
 #include "helpers.h"
 
 #include <sepol/context.h>
+#include <sepol/module_to_cil.h>
 #include <sepol/context_record.h>
 #include <sepol/policydb/expand.h>
 #include <sepol/policydb/link.h>
@@ -212,6 +213,282 @@ out:
 	sepol_policydb_free(kern);
 }
 
+/*
+ * Write the policy and read it back; *out is the reread policy. A failed
+ * read already destroys the policydb it was reading into.
+ */
+static int image_round_trip(sepol_policydb_t *p, sepol_policydb_t **out)
+{
+	void *image = NULL;
+	size_t len = 0;
+	sepol_policydb_t *back = NULL;
+	int rc = -1;
+
+	*out = NULL;
+	if (sepol_policydb_to_image(NULL, p, &image, &len))
+		return -1;
+	if (sepol_policydb_create(&back))
+		goto out;
+	if (sepol_policydb_from_image(NULL, image, len, back)) {
+		free(back);
+		goto out;
+	}
+	*out = back;
+	rc = 0;
+out:
+	free(image);
+	return rc;
+}
+
+static int add_user(sepol_policydb_t *p, const char *name, const char *role,
+		    const char *range)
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
+	if (mls && (sepol_user_set_mlslevel(NULL, user, "s0") ||
+		    sepol_user_set_mlsrange(NULL, user, range)))
+		goto out;
+	rc = modify_user(p, user);
+out:
+	sepol_user_free(user);
+	return rc;
+}
+
+static int user_exists(sepol_policydb_t *p, const char *name)
+{
+	sepol_user_key_t *key = NULL;
+	int exists = -1;
+
+	if (sepol_user_key_create(NULL, name, &key))
+		return -1;
+	if (sepol_user_exists(NULL, p, key, &exists))
+		exists = -1;
+	sepol_user_key_free(key);
+	return exists;
+}
+
+static void user_scope_free(hashtab_key_t key, hashtab_datum_t datum,
+			    void *arg __attribute__((unused)))
+{
+	scope_datum_t *scope = datum;
+
+	free(key);
+	if (scope) {
+		free(scope->decl_ids);
+		free(scope);
+	}
+}
+
+/*
+ * On a kernel policy, which is what libsemanage passes in, an added user
+ * gets no scope entry, and the policy still validates.
+ */
+void test_user_modify_kernel_not_declared(void)
+{
+	sepol_policydb_t *kern = load_kernel_user_policy();
+	sepol_policydb_t *back = NULL;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(kern);
+	CU_ASSERT_EQUAL(
+		add_user(kern, "kern_added_u", "user_r", "s0-s0:c0.c23"), 0);
+	CU_ASSERT_EQUAL(user_exists(kern, "kern_added_u"), 1);
+	CU_ASSERT_PTR_NULL(
+		hashtab_search(kern->p.scope[SYM_USERS].table, "kern_added_u"));
+	CU_ASSERT_EQUAL(image_round_trip(kern, &back), 0);
+	if (back)
+		CU_ASSERT_EQUAL(user_exists(back, "kern_added_u"), 1);
+	sepol_policydb_free(back);
+	sepol_policydb_free(kern);
+}
+
+/*
+ * If declaring a new user fails (here because the scope table already
+ * holds an entry for the name), the call fails and leaves no trace of
+ * the user; adding it again then works and the policy validates.
+ */
+void test_user_modify_add_is_all_or_nothing(void)
+{
+	sepol_policydb_t spdb, *back = NULL;
+	scope_datum_t *stray;
+	char *stray_key;
+	uint32_t nprim;
+	avrule_decl_t *decl;
+
+	memset(&spdb, 0, sizeof(spdb));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-base.conf"),
+			      0);
+	decl = spdb.p.global->branch_list;
+	nprim = spdb.p.p_users.nprim;
+
+	stray_key = strdup("blocked_u");
+	stray = calloc(1, sizeof(*stray));
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stray_key);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stray);
+	stray->scope = SCOPE_REQ;
+	CU_ASSERT_EQUAL_FATAL(hashtab_insert(spdb.p.scope[SYM_USERS].table,
+					     stray_key, stray),
+			      0);
+
+	CU_ASSERT_NOT_EQUAL(
+		add_user(&spdb, "blocked_u", "user_r", "s0-s0:c0.c23"), 0);
+	CU_ASSERT_EQUAL(user_exists(&spdb, "blocked_u"), 0);
+	CU_ASSERT_EQUAL(spdb.p.p_users.nprim, nprim);
+	CU_ASSERT_FALSE(
+		ebitmap_get_bit(&decl->declared.scope[SYM_USERS], nprim));
+	CU_ASSERT_PTR_EQUAL(hashtab_search(spdb.p.scope[SYM_USERS].table,
+					   "blocked_u"),
+			    stray);
+
+	/* Remove the stray entry; now adding the user works. */
+	{
+		char blocked[] = "blocked_u";
+
+		CU_ASSERT_EQUAL(hashtab_remove(spdb.p.scope[SYM_USERS].table,
+					       blocked, user_scope_free, NULL),
+				0);
+	}
+	CU_ASSERT_EQUAL(add_user(&spdb, "blocked_u", "user_r", "s0-s0:c0.c23"),
+			0);
+	CU_ASSERT_EQUAL(user_exists(&spdb, "blocked_u"), 1);
+	CU_ASSERT_EQUAL(image_round_trip(&spdb, &back), 0);
+	if (back)
+		CU_ASSERT_EQUAL(user_exists(back, "blocked_u"), 1);
+	sepol_policydb_free(back);
+	policydb_destroy(&spdb.p);
+}
+
+/*
+ * The categories of an added user survive writing, reading back, linking
+ * and expanding exactly, including a range that skips a whole ebitmap
+ * node (c63 and c128 with nothing in between).
+ */
+void test_user_modify_category_gap(void)
+{
+	sepol_policydb_t spdb, *back = NULL;
+	policydb_t expanded;
+	user_datum_t *user;
+	unsigned int bit, count = 0;
+	ebitmap_node_t *node;
+
+	if (!mls)
+		return;
+
+	memset(&spdb, 0, sizeof(spdb));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
+					       "test-mls-cats", "cats.conf"),
+			      0);
+	CU_ASSERT_EQUAL(add_user(&spdb, "gap_u", "ROLE1", "s0-s0:c63,c128"), 0);
+	CU_ASSERT_EQUAL(image_round_trip(&spdb, &back), 0);
+	policydb_destroy(&spdb.p);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(back);
+
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&expanded), 0);
+	CU_ASSERT_EQUAL(link_modules(NULL, &back->p, NULL, 0, 0), 0);
+	CU_ASSERT_EQUAL(expand_module(NULL, &back->p, &expanded, 0, 0), 0);
+	user = hashtab_search(expanded.p_users.table, "gap_u");
+	CU_ASSERT_PTR_NOT_NULL(user);
+	if (user) {
+		ebitmap_for_each_positive_bit(&user->exp_range.level[1].cat,
+					      node, bit) {
+			CU_ASSERT(bit == 63 || bit == 128);
+			count++;
+		}
+		CU_ASSERT_EQUAL(count, 2);
+	}
+	policydb_destroy(&expanded);
+	sepol_policydb_free(back);
+}
+
+/*
+ * A user added to a base policy is declared like one from a user
+ * statement: a SCOPE_DECL entry for the global block, so that link and
+ * expand keep it, and the global block's declared bit, so that the
+ * module's CIL includes it. On MLS its semantic level and range are set,
+ * so the written policy validates and expand and CIL keep them.
+ */
+void test_user_modify_declares_user(void)
+{
+	sepol_policydb_t spdb, *back = NULL;
+	policydb_t expanded;
+	user_datum_t *datum, *expanded_user;
+	scope_datum_t *scope;
+	avrule_decl_t *decl;
+	char *cil = NULL;
+	size_t cil_len = 0;
+	FILE *fp;
+
+	memset(&spdb, 0, sizeof(spdb));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-base.conf"),
+			      0);
+	decl = spdb.p.global->branch_list;
+
+	CU_ASSERT_EQUAL(
+		add_user(&spdb, "api_added_u", "user_r", "s0-s0:c0.c23"), 0);
+	/* Updating it must leave it declared the same way. */
+	CU_ASSERT_EQUAL(
+		add_user(&spdb, "api_added_u", "user_r", "s0-s0:c0.c23"), 0);
+
+	datum = hashtab_search(spdb.p.p_users.table, "api_added_u");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	scope = hashtab_search(spdb.p.scope[SYM_USERS].table, "api_added_u");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(scope);
+	CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
+	CU_ASSERT_EQUAL(scope->decl_ids_len, 1);
+	CU_ASSERT_EQUAL(scope->decl_ids[0], decl->decl_id);
+	CU_ASSERT(ebitmap_get_bit(&decl->declared.scope[SYM_USERS],
+				  datum->s.value - 1));
+
+	CU_ASSERT_EQUAL(image_round_trip(&spdb, &back), 0);
+	sepol_policydb_free(back);
+
+	/*
+	 * A base module read from a .pp file has no name, and
+	 * sepol_module_policydb_to_cil() names it "base" without freeing a
+	 * previous name; drop the source file name the parser set.
+	 */
+	free(spdb.p.name);
+	spdb.p.name = NULL;
+	fp = open_memstream(&cil, &cil_len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(fp);
+	CU_ASSERT_EQUAL(sepol_module_policydb_to_cil(fp, &spdb.p, 0), 0);
+	fclose(fp);
+	CU_ASSERT_PTR_NOT_NULL(cil ? strstr(cil, "(user api_added_u)") : NULL);
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(
+			cil ? strstr(cil, "(userlevel api_added_u (s0 ))") :
+			      NULL);
+		CU_ASSERT_PTR_NOT_NULL(
+			cil ? strstr(cil,
+				     "(userrange api_added_u ((s0 ) (s0 (range c0 c23))))") :
+			      NULL);
+	}
+	free(cil);
+
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&expanded), 0);
+	CU_ASSERT_EQUAL(link_modules(NULL, &spdb.p, NULL, 0, 0), 0);
+	CU_ASSERT_EQUAL(expand_module(NULL, &spdb.p, &expanded, 0, 0), 0);
+	expanded_user = hashtab_search(expanded.p_users.table, "api_added_u");
+	CU_ASSERT_PTR_NOT_NULL(expanded_user);
+	if (mls && expanded_user) {
+		CU_ASSERT_NOT_EQUAL(expanded_user->exp_dfltlevel.sens, 0);
+		CU_ASSERT(ebitmap_get_bit(
+			&expanded_user->exp_range.level[1].cat, 23));
+	}
+	policydb_destroy(&expanded);
+	policydb_destroy(&spdb.p);
+}
+
 /*
  * Add a user with the given MLS level and range (ignored without MLS).
  * Returns what sepol_user_modify() returns.
@@ -370,3 +647,35 @@ void test_user_modify_keeps_bounds(void)
 		ebitmap_get_bit(&joe->roles.roles, system_r->s.value - 1));
 	sepol_policydb_free(kern);
 }
+
+/*
+ * A module numbers only the categories it requires, so a category set
+ * cannot be turned into the module's semantic form from the bitmap
+ * alone. sepol_user_modify() therefore refuses an MLS module. Without
+ * MLS a user added to a module is declared as in a base policy.
+ */
+void test_user_modify_module(void)
+{
+	sepol_policydb_t mod;
+	scope_datum_t *scope;
+
+	memset(&mod, 0, sizeof(mod));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&mod.p, POLICY_MOD, mls,
+					       "test-expander",
+					       "user-module-cats.conf"),
+			      0);
+	if (mls) {
+		/* c63 and c128 are the module's categories 1 and 2. */
+		CU_ASSERT_EQUAL(mod.p.p_cats.nprim, 2);
+		CU_ASSERT_NOT_EQUAL(
+			add_user(&mod, "apiu", "user_r", "s0-s0:c63,c128"), 0);
+		CU_ASSERT_EQUAL(user_exists(&mod, "apiu"), 0);
+	} else {
+		CU_ASSERT_EQUAL(add_user(&mod, "apiu", "user_r", NULL), 0);
+		scope = hashtab_search(mod.p.scope[SYM_USERS].table, "apiu");
+		CU_ASSERT_PTR_NOT_NULL(scope);
+		if (scope)
+			CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
+	}
+	policydb_destroy(&mod.p);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-expander-users.h
index 4b9adcc5..b4add8bf 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -28,5 +28,10 @@ void test_user_modify_updates_role_cache(void);
 void test_user_modify_category_not_in_level(void);
 void test_user_modify_level_outside_range(void);
 void test_user_modify_keeps_bounds(void);
+void test_user_modify_kernel_not_declared(void);
+void test_user_modify_add_is_all_or_nothing(void);
+void test_user_modify_category_gap(void);
+void test_user_modify_declares_user(void);
+void test_user_modify_module(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index d4d3063c..7cd3d900 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -368,6 +368,31 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "user_modify_kernel_not_declared",
+				test_user_modify_kernel_not_declared)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_add_is_all_or_nothing",
+				test_user_modify_add_is_all_or_nothing)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_category_gap",
+				test_user_modify_category_gap)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "user_modify_declares_user",
+				test_user_modify_declares_user)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "user_modify_module", test_user_modify_module)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "expander_alias", test_expander_alias)) {
 		CU_cleanup_registry();
 		return CU_get_error();
-- 
2.56.1

