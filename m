Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115734;
	b=k4ra3GJeNuSA8ecYo5o/ZgudPIdKcnMY/45MOahmk0GzjSBUZPvv3TC8fwxbBW+gwcWG
	 csnkjcVi5IVWoW2Qjw/yyGCndthHXI8IjPn8LVlzuM+M/7iHe9LC6Oeg2+2ngXTtV9GNn
	 q29vWaDp9cUBrPS/G80kLKbGTdxhUY1kWAPhFPBwvGy9ZsHnqVOsN/QHj5TK6Cnf1zck3
	 x0V3oYzlpmJS9ZHOOYSO0YKhbqSTGr+X7k2nr6KZfqazpiZPdMxV+/RrnYRu/xaT5g2Mf
	 5tu/KEAKW4Lqn14m8s3vwaZBNOp3yGrSnpNj+IEHJYZTA9i1iVGYn6MACOVN8YBJmyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115734;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=2gxMw+Pvqo4lmTgYBfLo69HOP6XGtQwK8uuuBWAgXJk=;
	b=emGh1xyHAwtmwKDuxcCC72w0qakPW8Aq9gN65yhGPKgUCY5lnTnL/S/5kNRf6EggC5gU
	 Wv4cMSKDrEdaesdrYzRXL3swahXD7u3mBYNo3QfJVB3Mo8K/p3h2RTq5/sdnLRQprisht
	 5vLqytXpcScE6pUo+xReaq1WXZpAhNDl2uY71/cTIKxYI0bEyUoH8CDBqZJFvd+fx0CzM
	 6pRDLyePXQp5/kjp476ZaQ7B61CcLsJlc1w3mhCFdwa/izMjbUzXWd4+/JX2MPg12ekfm
	 WpA33r6GkPNCKjsvCGTcj2Q0oXCteYXt5IsjK5VOJokYYVvoxycGy0Uxqujhn9R4p9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hobwyEJy;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE57606A31A
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABE57606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hobwyEJy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796115733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2gxMw+Pvqo4lmTgYBfLo69HOP6XGtQwK8uuuBWAgXJk=;
	b=hobwyEJyHqlaSXee/zY0AYfCcmdRZ1n4gKA8gRuXBdCivZzTkH9N6wFG7kAh5vVosT48+v
	Gu+PM7JYrusczHUZDM1mASKAkIve/lItVVUWSVgbGplZAm5xKYm2SqG0byw1okGH7GhFec
	tFv6z4PqYVCO/U/Uy4mMM5Dnm72qxG0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-557-sufSJBJqPgacbutYgS6SyQ-1; Tue,
 1 Dec 2026 09:02:10 +0000
X-MC-Unique: sufSJBJqPgacbutYgS6SyQ-1
X-Mimecast-MFC-AGG-ID: sufSJBJqPgacbutYgS6SyQ_1796115729
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 54B91195FE32
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:02:09 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9ECC9428
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:02:08 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace] libsepol: register users created via public API in module scope
Date: Tue,  1 Dec 2026 10:02:07 +0100
Message-ID: <20261201090207.86304-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

sepol_user_modify() inserted new users into p_users but never created a
matching scope_datum in scope[SYM_USERS]. Without that entry,
is_id_enabled() treats the user as undeclared, so a later
expand_module()/link_modules() pass silently drops it.

Mirror the bookkeeping already done by symtab_insert() in policydb.c:
prepare a SCOPE_DECL scope_datum with the global avrule declaration id
before committing the user, then insert it immediately after commit
and before role_set_expand().

Also use cname (not the consumed name pointer) in the error path log,
and document the partial-state failure modes on sepol_user_modify()
(missing scope after commit OOM, or missing expanded role cache if
role_set_expand() fails).

Add a regression test that adds a user via sepol_user_modify(), checks
the scope entry (SCOPE_DECL, decl_ids[0]), then link+expand and asserts
the user survives.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h       | 11 +++-
 libsepol/src/users.c                 | 50 ++++++++++++++++++-
 libsepol/tests/test-expander-users.c | 75 ++++++++++++++++++++++++----
 libsepol/tests/test-expander-users.h |  1 +
 libsepol/tests/test-expander.c       |  5 ++
 5 files changed, 131 insertions(+), 11 deletions(-)

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index d1c7c5ff..4a863380 100644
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
+ * present in p_users without a matching scope[SYM_USERS] entry if
+ * scope registration OOMs after commit, or present with scope but
+ * without an expanded role cache if role_set_expand() fails. The
+ * policydb remains memory-safe to use and destroy, but should not be
+ * relied upon to be fully consistent for that user.
+ */
 extern int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key,
 			     const sepol_user_t *data);
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index bd257dcd..00bf079d 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -9,6 +9,7 @@
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/hashtab.h>
 #include <sepol/policydb/expand.h>
+#include <sepol/policydb/util.h>
 #include "user_internal.h"
 #include "mls.h"
 
@@ -120,6 +121,9 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	unsigned bit;
 	int new = 0;
 
+	hashtab_key_t scope_key = NULL;
+	scope_datum_t *scope_datum = NULL;
+
 	ebitmap_node_t *rnode;
 
 	/* First, extract all the data */
@@ -226,6 +230,32 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	/* If there are no errors, and this is a new user, add the user to policy */
 	if (new) {
 		void *tmp_ptr;
+		uint32_t decl_id = 1;
+
+		/*
+		 * Prepare scope_datum before committing the user, mirroring
+		 * symtab_insert() in policydb.c. Without a SCOPE_DECL entry,
+		 * is_id_enabled() treats the user as undeclared and
+		 * expand_module()/link_modules() silently drop it.
+		 * Use the global avrule declaration id (policydb_init creates
+		 * decl 1 as global->branch_list).
+		 */
+		if (policydb->global && policydb->global->branch_list)
+			decl_id = policydb->global->branch_list->decl_id;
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
+
 
 		/* Ensure reverse lookup array has enough space */
 		tmp_ptr = reallocarray(policydb->user_val_to_struct,
@@ -259,6 +289,19 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		policydb->p_user_val_to_name[usrdatum->s.value - 1] = name;
 		policydb->user_val_to_struct[usrdatum->s.value - 1] = usrdatum;
 		name = NULL;
+		/* policydb now owns usrdatum; prevent error path from freeing */
+		new = 0;
+
+		/*
+		 * User is committed; register scope. OOM here leaves the user
+		 * in p_users without a scope_datum (memory-safe but
+		 * inconsistent); see users.h.
+		 */
+		if (hashtab_insert(policydb->scope[SYM_USERS].table, scope_key,
+				   scope_datum) < 0)
+			goto omem;
+		scope_key = NULL;
+		scope_datum = NULL;
 
 		/* Expand roles */
 		if (role_set_expand(&usrdatum->roles, &usrdatum->cache,
@@ -275,10 +318,15 @@ omem:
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
 		role_set_destroy(&usrdatum->roles);
 		free(usrdatum);
diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-expander-users.c
index f273db47..8dab5e70 100644
--- a/libsepol/tests/test-expander-users.c
+++ b/libsepol/tests/test-expander-users.c
@@ -23,23 +23,28 @@
 #include "test-expander-users.h"
 #include "helpers.h"
 
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
 #include <sepol/policydb/policydb.h>
+#include <sepol/user_record.h>
+#include <sepol/users.h>
 #include <CUnit/Basic.h>
 #include <stdlib.h>
+#include <string.h>
 
 extern policydb_t user_expanded;
+extern int mls;
 
-static void check_user_roles(policydb_t *p, const char *user_name,
-			     const char **role_names, int num_roles)
+static void check_user_roles(policydb_t *p, const char *user_name, const char **role_names, int num_roles)
 {
 	user_datum_t *user;
 	ebitmap_node_t *tnode;
 	unsigned int i;
 	int j;
-	unsigned char *found; /* array of booleans of roles found */
-	int extra = 0; /* number of extra roles found */
+	unsigned char *found;	/* array of booleans of roles found */
+	int extra = 0;		/* number of extra roles found */
 
-	user = (user_datum_t *)hashtab_search(p->p_users.table, user_name);
+	user = (user_datum_t *) hashtab_search(p->p_users.table, user_name);
 	if (!user) {
 		printf("%s not found\n", user_name);
 		CU_FAIL("user not found");
@@ -50,8 +55,7 @@ static void check_user_roles(policydb_t *p, const char *user_name,
 	ebitmap_for_each_positive_bit(&user->roles.roles, tnode, i) {
 		extra++;
 		for (j = 0; j < num_roles; j++) {
-			if (strcmp(role_names[j], p->p_role_val_to_name[i]) ==
-			    0) {
+			if (strcmp(role_names[j], p->p_role_val_to_name[i]) == 0) {
 				extra--;
 				found[j] += 1;
 				break;
@@ -60,8 +64,7 @@ static void check_user_roles(policydb_t *p, const char *user_name,
 	}
 	for (j = 0; j < num_roles; j++) {
 		if (found[j] != 1) {
-			printf("role %s associated with user %s %d times\n",
-			       role_names[j], user_name, found[j]);
+			printf("role %s associated with user %s %d times\n", role_names[j], user_name, found[j]);
 			CU_FAIL("user mapping failure\n");
 		}
 	}
@@ -75,3 +78,57 @@ void test_expander_user_mapping(void)
 
 	check_user_roles(&user_expanded, "user_check_1", roles1, 2);
 }
+
+void test_user_modify_registers_scope(void)
+{
+	sepol_policydb_t spdb;
+	policydb_t expanded;
+	sepol_user_t *user = NULL;
+	sepol_user_key_t *key = NULL;
+	scope_datum_t *scope;
+	const char *roles[] = { "user_r" };
+	const char *uname = "api_added_u";
+	uint32_t expect_decl = 1;
+
+	memset(&spdb, 0, sizeof(spdb));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
+					       "test-expander",
+					       "user-base.conf"),
+			      0);
+
+	if (spdb.p.global && spdb.p.global->branch_list)
+		expect_decl = spdb.p.global->branch_list->decl_id;
+
+	CU_ASSERT_EQUAL_FATAL(sepol_user_create(NULL, &user), 0);
+	CU_ASSERT_EQUAL_FATAL(sepol_user_set_name(NULL, user, uname), 0);
+	CU_ASSERT_EQUAL_FATAL(sepol_user_set_roles(NULL, user, roles, 1), 0);
+	if (mls) {
+		CU_ASSERT_EQUAL_FATAL(
+			sepol_user_set_mlslevel(NULL, user, "s0"), 0);
+		CU_ASSERT_EQUAL_FATAL(
+			sepol_user_set_mlsrange(NULL, user, "s0"), 0);
+	}
+	CU_ASSERT_EQUAL_FATAL(sepol_user_key_create(NULL, uname, &key), 0);
+	CU_ASSERT_EQUAL_FATAL(sepol_user_modify(NULL, &spdb, key, user), 0);
+
+	scope = hashtab_search(spdb.p.scope[SYM_USERS].table, uname);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(scope);
+	CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
+	CU_ASSERT_EQUAL(scope->decl_ids_len, 1);
+	CU_ASSERT_EQUAL(scope->decl_ids[0], expect_decl);
+
+	CU_ASSERT_PTR_NOT_NULL(
+		hashtab_search(spdb.p.p_users.table, uname));
+
+	CU_ASSERT_EQUAL_FATAL(policydb_init(&expanded), 0);
+	CU_ASSERT_EQUAL_FATAL(link_modules(NULL, &spdb.p, NULL, 0, 0), 0);
+	CU_ASSERT_EQUAL_FATAL(expand_module(NULL, &spdb.p, &expanded, 0, 0),
+			      0);
+	CU_ASSERT_PTR_NOT_NULL(
+		hashtab_search(expanded.p_users.table, uname));
+
+	policydb_destroy(&expanded);
+	policydb_destroy(&spdb.p);
+	sepol_user_key_free(key);
+	sepol_user_free(user);
+}
diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-expander-users.h
index cb12143c..1aac22c4 100644
--- a/libsepol/tests/test-expander-users.h
+++ b/libsepol/tests/test-expander-users.h
@@ -23,5 +23,6 @@
 #define __TEST_EXPANDER_USER_H__
 
 void test_expander_user_mapping(void);
+void test_user_modify_registers_scope(void);
 
 #endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 7fd4f421..a751e491 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -341,6 +341,11 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "user_modify_registers_scope",
+				test_user_modify_registers_scope)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "expander_alias", test_expander_alias)) {
 		CU_cleanup_registry();
 		return CU_get_error();
-- 
2.56.1

