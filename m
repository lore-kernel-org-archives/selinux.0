Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325549;
	b=MSitp5XPBoiuixMzm9mazpD32nf5NuZ8NCnPkwvwvcQrppV2O/CT7SWwhnXh7McwEFpf
	 TFTn9G4eBhdd2aQ3iw9p58n/+9tFYsbHMcfDdXxlDOYbS8/l1SPx61bJhT1K1INEdrwSw
	 mv7mM4PvVFi+/LbEetOV7pd0gV1UKTKT/NZpZ2dRcBBBkRBLZM3eD6RcMUNmkBvBmawkP
	 9PLJGh0GOGb2nhcrHIt0AtGMxSMHCOVraQ7sh4vnmvCx8H+5SAMR7AdovWybEnEzbSMER
	 fUFeDbGpNcvt1Ib6cLPEOA9+Tmnbwb2liJWcJlZug9IDdHP/GiipxY+xz+JtaE1l9oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325549;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=U33lkJdiv4Uuece5vq/L1BCaLrKx1jalHGoSqurEzcA=;
	b=BGakNWZ4GBO6A/hNmpLUmMeddD2RyuNa6LrS+cCsvj05/SZEJqcrtSjMr7JjewuOCsf+
	 yigEzigSookmekR8icRTeGS8nJkDo/xwPF1LhWyIVY2gzQeUFUpvx9lQJZJjvVlNAinwI
	 Hx7T4qzIhElOu5ThWjGI0u/HkjANdoFg+W954fK5QgqxkNzDLfG61agPyvclbCzhUuQ9/
	 yrg2QG07R0VfIwid7/qxDjjzkrTT2DQ79Ix0Wxv1nLC4mfEIDS3fP9KqJO34c3x9xF5TP
	 9zAAXazY/w109F2OwU1LDKbwCN0z2u2t5Z+c6FCmW/FOora4HVqXN5MC+MPsLkWNVeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPJvEjAh;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F97606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KPJvEjAh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325547;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=U33lkJdiv4Uuece5vq/L1BCaLrKx1jalHGoSqurEzcA=;
	b=KPJvEjAhb7zwNU+rJ1fZF7SADwPeoOUgBhWZAtMSKcdzXZNs9gcIUVrWweFHZHZOCmyolg
	yd07lOIklTczY+2YnjVaw6FSmlkEvTI+1eCwvdXzaSDwdLvKT0jm36o/lfN0JkVuDQ49jZ
	WuWss0eXWrQvwMHpGzO/vfDmNFVxedg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-133-BDoDeOEuPb6dGuUtS0R7dg-1; Tue,
 15 Dec 2026 09:05:45 +0000
X-MC-Unique: BDoDeOEuPb6dGuUtS0R7dg-1
X-Mimecast-MFC-AGG-ID: BDoDeOEuPb6dGuUtS0R7dg_1797325544
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 257B419560AA;
	Tue, 15 Dec 2026 09:05:44 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 023ED1956086;
	Tue, 15 Dec 2026 09:05:42 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>,
	"Christopher J . PeBenito" <pebenito@ieee.org>
Subject: [PATCH userspace v2] libsepol: declare users added by sepol_user_modify() in module scope
Date: Tue, 15 Dec 2026 10:05:41 +0100
Message-ID: <20261215090541.173854-1-jjanasek@redhat.com>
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

On a base or module policydb, sepol_user_modify() inserted a new user
into p_users but did not declare it. A user from a user statement has
a SCOPE_DECL entry in scope[SYM_USERS] for its declaring block, and its
bit set in that block's declared.scope[SYM_USERS]. Without the scope
entry, is_id_enabled() treats the user as undeclared, so
link_modules()/expand_module() silently drop it. Without the declared
bit, sepol_module_policydb_to_cil() leaves it out of the module's CIL.

Declare a new user in the global block, which policydb_init() creates
as global->branch_list: prepare the scope entry before committing the
user, insert it and set the declared bit right after. An existing user
is not touched, so updating a user never changes where it is declared.

On an MLS policy, a declared user also needs its level and range in
semantic form, which is what a base or module policy stores and what
validation, expand and the CIL writer read. sepol_user_modify() only
filled the expanded form, so for a base or module policy it now also
fills the semantic form, for new and updated users alike. Without
that, a written MLS module with the user failed validation, and expand
and the CIL output lost its level and range. mls_level_to_semantic()
and mls_range_to_semantic() in policydb.c, which do the same conversion
when reading a kernel-format user, are made internal non-static
functions for this.

Also free a new user with user_datum_destroy() on the error path, so
its MLS data is not leaked; log cname rather than the already-consumed
name pointer; and document on sepol_user_modify() that a failure while
adding a user can leave it partly added.

Add a regression test that adds a user to a base policy, updates it,
checks the scope entry and declared bit, writes and re-reads the
policy, converts it to CIL, links and expands it, and checks that the
user and, on MLS, its level and range are present each time.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
Changes since v1:
 - Also set the new user's bit in the global block's
   declared.scope[SYM_USERS], as checkpolicy does for a user statement.
   With only the scope entry, link and expand kept the user but
   sepol_module_policydb_to_cil() still left it out of the module's CIL.
 - On an MLS base or module policy, also fill the user's semantic level
   and range. v1 made the user a declared one, which validation requires
   to have them, so a written MLS module with the user could no longer
   be read; expand and the CIL output also lost its level and range.
 - Free a new user with user_datum_destroy() on the error path.
 - Rebased onto current main. v1 was written before
   test-expander-users.c was reformatted upstream and undid that
   formatting in check_user_roles(); v2 only adds to the file.
 - The test now also updates the user, checks the declared bit, writes
   and re-reads the policy, checks the CIL output and, on MLS, the level
   and range after expand. It is renamed to
   test_user_modify_declares_user and runs clean under ASan/UBSan with
   LeakSanitizer.
 - Subject and commit message reworded. v1 was "libsepol: register
   users created via public API in module scope".

 libsepol/include/sepol/users.h       |  11 ++-
 libsepol/src/policydb.c              |   5 +-
 libsepol/src/policydb_internal.h     |   5 ++
 libsepol/src/users.c                 |  70 +++++++++++++++-
 libsepol/tests/test-expander-users.c | 118 +++++++++++++++++++++++++++
 libsepol/tests/test-expander-users.h |   1 +
 libsepol/tests/test-expander.c       |   5 ++
 7 files changed, 210 insertions(+), 5 deletions(-)

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index d1c7c5ff..3e491917 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -10,7 +10,16 @@
 extern "C" {
 #endif
 
-/* Modify the user, or add it, if the key is not found */
+/*
+ * Modify the user, or add it, if the key is not found.
+ * On failure when adding a new user, the user may still have been
+ * inserted into the policydb in a partially-populated state. Examples:
+ * present in p_users without a matching scope[SYM_USERS] entry or
+ * declared bit if declaring it OOMs after commit, or present with scope but
+ * without an expanded role cache if role_set_expand() fails. The
+ * policydb remains memory-safe to use and destroy, but should not be
+ * relied upon to be fully consistent for that user.
+ */
 extern int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key,
 			     const sepol_user_t *data);
diff --git a/libsepol/src/policydb.c b/libsepol/src/policydb.c
index 5d6f3283..6197fecc 100644
--- a/libsepol/src/policydb.c
+++ b/libsepol/src/policydb.c
@@ -55,6 +55,7 @@
 #include "debug.h"
 #include "mls.h"
 #include "policydb_validate.h"
+#include "policydb_internal.h"
 
 #define POLICYDB_TARGET_SZ ARRAY_SIZE(policydb_target_strings)
 const char *const policydb_target_strings[] = { POLICYDB_STRING,
@@ -1748,7 +1749,7 @@ static int mls_read_semantic_range_helper(mls_semantic_range_t *r,
 	return rc;
 }
 
-static int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl)
+int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl)
 {
 	unsigned int i;
 	ebitmap_node_t *cnode;
@@ -1782,7 +1783,7 @@ static int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl)
 	return 0;
 }
 
-static int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr)
+int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr)
 {
 	if (mls_level_to_semantic(&r->level[0], &sr->level[0]))
 		return -1;
diff --git a/libsepol/src/policydb_internal.h b/libsepol/src/policydb_internal.h
index f572477a..f664f801 100644
--- a/libsepol/src/policydb_internal.h
+++ b/libsepol/src/policydb_internal.h
@@ -2,6 +2,11 @@
 #define _SEPOL_POLICYDB_INTERNAL_H_
 
 #include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
 
 extern const char *const policydb_target_strings[];
+
+/* Convert an expanded MLS level or range to its semantic form. */
+extern int mls_level_to_semantic(mls_level_t *l, mls_semantic_level_t *sl);
+extern int mls_range_to_semantic(mls_range_t *r, mls_semantic_range_t *sr);
 #endif
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index bd257dcd..e4d646be 100644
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
 
@@ -120,6 +122,9 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	unsigned bit;
 	int new = 0;
 
+	hashtab_key_t scope_key = NULL;
+	scope_datum_t *scope_datum = NULL;
+
 	ebitmap_node_t *rnode;
 
 	/* First, extract all the data */
@@ -215,6 +220,18 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 			goto err;
 		}
 		context_destroy(&context);
+
+		/*
+		 * A base or module policy keeps the user's level and range in
+		 * semantic form; expand, the CIL writer and validation of a
+		 * declared user read that, not the expanded form.
+		 */
+		if (policydb->policy_type != POLICY_KERN &&
+		    (mls_level_to_semantic(&usrdatum->exp_dfltlevel,
+					   &usrdatum->dfltlevel) ||
+		     mls_range_to_semantic(&usrdatum->exp_range,
+					   &usrdatum->range)))
+			goto omem;
 	} else if (cmls_level != NULL || cmls_range != NULL) {
 		ERR(handle,
 		    "MLS is disabled, but MLS level/range "
@@ -226,6 +243,34 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	/* If there are no errors, and this is a new user, add the user to policy */
 	if (new) {
 		void *tmp_ptr;
+		avrule_decl_t *decl = NULL;
+		uint32_t decl_id = 1;
+
+		/*
+		 * Declare the user in the global block, as checkpolicy does
+		 * for a user statement: a SCOPE_DECL scope entry, without
+		 * which is_id_enabled() treats the user as undeclared and
+		 * link_modules()/expand_module() drop it, and the block's
+		 * declared bit, which module_to_cil.c reads. policydb_init()
+		 * creates the global block's decl as global->branch_list.
+		 */
+		if (policydb->global && policydb->global->branch_list) {
+			decl = policydb->global->branch_list;
+			decl_id = decl->decl_id;
+		}
+
+		scope_key = strdup(cname);
+		if (!scope_key)
+			goto omem;
+		scope_datum = malloc(sizeof(*scope_datum));
+		if (!scope_datum)
+			goto omem;
+		scope_datum->scope = SCOPE_DECL;
+		scope_datum->decl_ids = NULL;
+		scope_datum->decl_ids_len = 0;
+		if (add_i_to_a(decl_id, &scope_datum->decl_ids_len,
+			       &scope_datum->decl_ids) == -1)
+			goto omem;
 
 		/* Ensure reverse lookup array has enough space */
 		tmp_ptr = reallocarray(policydb->user_val_to_struct,
@@ -259,6 +304,22 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		policydb->p_user_val_to_name[usrdatum->s.value - 1] = name;
 		policydb->user_val_to_struct[usrdatum->s.value - 1] = usrdatum;
 		name = NULL;
+		/* policydb now owns usrdatum; prevent error path from freeing */
+		new = 0;
+
+		/*
+		 * The user is committed; declare it. OOM here leaves the user
+		 * in p_users without its scope entry or declared bit
+		 * (memory-safe but inconsistent); see users.h.
+		 */
+		if (hashtab_insert(policydb->scope[SYM_USERS].table, scope_key,
+				   scope_datum) < 0)
+			goto omem;
+		scope_key = NULL;
+		scope_datum = NULL;
+		if (decl && ebitmap_set_bit(&decl->declared.scope[SYM_USERS],
+					    usrdatum->s.value - 1, 1))
+			goto omem;
 
 		/* Expand roles */
 		if (role_set_expand(&usrdatum->roles, &usrdatum->cache,
@@ -275,12 +336,17 @@ omem:
 	ERR(handle, "out of memory");
 
 err:
-	ERR(handle, "could not load %s into policy", name);
+	ERR(handle, "could not load %s into policy", cname);
 
 	free(name);
 	free(roles);
+	free(scope_key);
+	if (scope_datum) {
+		free(scope_datum->decl_ids);
+		free(scope_datum);
+	}
 	if (new && usrdatum) {
-		role_set_destroy(&usrdatum->roles);
+		user_datum_destroy(usrdatum);
 		free(usrdatum);
 	}
 	return STATUS_ERR;
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-expander-users.c
index f273db47..87ef6e6a 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -23,11 +23,19 @@
 #include "test-expander-users.h"
 #include "helpers.h"
 
+#include <sepol/module_to_cil.h>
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
@@ -75,3 +83,113 @@ void test_expander_user_mapping(void)
 
 	check_user_roles(&user_expanded, "user_check_1", roles1, 2);
 }
+
+/*
+ * A user added to a base policy with sepol_user_modify() must be declared
+ * like one from a user statement: a SCOPE_DECL scope entry in the global
+ * block, so that link_modules()/expand_module() keep it, and the global
+ * block's declared bit, so that the module's CIL output includes it. On
+ * an MLS policy its semantic level and range must be set too, or the
+ * written module fails validation and expand and CIL lose them.
+ */
+void test_user_modify_declares_user(void)
+{
+	sepol_policydb_t spdb;
+	policydb_t expanded;
+	sepol_user_t *user = NULL;
+	sepol_user_key_t *key = NULL;
+	user_datum_t *datum, *expanded_user;
+	sepol_policydb_t *reread = NULL;
+	void *image = NULL;
+	size_t image_len = 0;
+	scope_datum_t *scope;
+	avrule_decl_t *decl;
+	const char *roles[] = { "user_r" };
+	const char *uname = "api_added_u";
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
+	CU_ASSERT_EQUAL_FATAL(sepol_user_create(NULL, &user), 0);
+	CU_ASSERT_EQUAL(sepol_user_set_name(NULL, user, uname), 0);
+	CU_ASSERT_EQUAL(sepol_user_set_roles(NULL, user, roles, 1), 0);
+	if (mls) {
+		CU_ASSERT_EQUAL(sepol_user_set_mlslevel(NULL, user, "s0"), 0);
+		CU_ASSERT_EQUAL(
+			sepol_user_set_mlsrange(NULL, user, "s0-s0:c0.c23"), 0);
+	}
+	CU_ASSERT_EQUAL(sepol_user_key_create(NULL, uname, &key), 0);
+	CU_ASSERT_EQUAL(sepol_user_modify(NULL, &spdb, key, user), 0);
+	/* Updating an existing user must leave it declared the same way. */
+	CU_ASSERT_EQUAL(sepol_user_modify(NULL, &spdb, key, user), 0);
+	sepol_user_key_free(key);
+	sepol_user_free(user);
+
+	datum = hashtab_search(spdb.p.p_users.table, uname);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	scope = hashtab_search(spdb.p.scope[SYM_USERS].table, uname);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(scope);
+	CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
+	CU_ASSERT_EQUAL(scope->decl_ids_len, 1);
+	CU_ASSERT_EQUAL(scope->decl_ids[0], decl->decl_id);
+	CU_ASSERT(ebitmap_get_bit(&decl->declared.scope[SYM_USERS],
+				  datum->s.value - 1));
+
+	/*
+	 * A base module read from a .pp file has no name, and
+	 * sepol_module_policydb_to_cil() names it "base" without freeing a
+	 * previous name; drop the source file name the parser set.
+	 */
+	free(spdb.p.name);
+	spdb.p.name = NULL;
+	/* The written module must read back and validate. */
+	CU_ASSERT_EQUAL(
+		sepol_policydb_to_image(NULL, &spdb, &image, &image_len), 0);
+	CU_ASSERT_EQUAL_FATAL(sepol_policydb_create(&reread), 0);
+	if (sepol_policydb_from_image(NULL, image, image_len, reread)) {
+		/* A failed read has already destroyed the policydb. */
+		CU_FAIL("written module does not read back");
+		free(reread);
+	} else {
+		sepol_policydb_free(reread);
+	}
+	free(image);
+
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
+	expanded_user = hashtab_search(expanded.p_users.table, uname);
+	CU_ASSERT_PTR_NOT_NULL(expanded_user);
+	if (mls && expanded_user) {
+		CU_ASSERT_NOT_EQUAL(expanded_user->exp_dfltlevel.sens, 0);
+		CU_ASSERT_NOT_EQUAL(expanded_user->exp_range.level[1].sens, 0);
+		CU_ASSERT(ebitmap_get_bit(
+			&expanded_user->exp_range.level[1].cat, 23));
+	}
+
+	policydb_destroy(&expanded);
+	policydb_destroy(&spdb.p);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-expander-users.h
index cb12143c..fdfa1c7d 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -23,5 +23,6 @@
 #define __TEST_EXPANDER_USER_H__
 
 void test_expander_user_mapping(void);
+void test_user_modify_declares_user(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 21463acb..546dd148 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -342,6 +342,11 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "user_modify_declares_user",
+				test_user_modify_declares_user)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "expander_alias", test_expander_alias)) {
 		CU_cleanup_registry();
 		return CU_get_error();
-- 
2.56.1

