Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461715;
	b=K4Rc++zKMvfLmP/UBAkI9IO8YvrfWBqtIrIK8f/1yTeZxjCwynAoGNoIch8QCowMHRbL
	 TY2XlwmdxY+MXTgBdRmSvUj8W6e9V/lkQ4Im2Nyx74Ycx3JrvBgP0ovfYkkwkzk8+j16a
	 Vpc27EKNrnHLdQWJoSzfwPQIrEtICA5nUwlRtG+FMBTA2tTk54SZnIxWWlXOwXfI/HC6W
	 emqUXwcacyCK5lQkiZDreXPP4UDyStGV2nrs8sOnIN1NeORzKA9EUByE3n9m6GSirSB/o
	 s2ozRS/Et5Zbg82c2cGgT5TifkfZWUdUOl09l+mq2oJl4K75+w34+80uE5xmfFzmOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461715;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=2uwNxNTT9q928PhiHEUEVpY43NlsIjeoqUWcYy6xXIo=;
	b=ckGIi2wM3ADUzJ9/nU7QDtsD110LHZv15ODDgVBJeao47XujcIoz4Mw8foMYDqJmo86P
	 lC9f6H66eLqGaCi7n9woMXHf61gqazaSaBc+bHgJR60ofRnq4I+RyJsBXOwqfaFkZPJK9
	 tTDFR+Xr1KKyUGE1wjHLAOOsLdofYPcFuUQlZfKdgvLTMb/94PkBlD3oQwAh3A2aS7d4S
	 imr1wQ+L7+qoePudOQPImgbE7zrAt9hQczVx9zW2XbfjiiEY7tzXVh2aYrxhurPD8kvfd
	 3m301Z/6TohfYt8e4q81NDg0eXS290QbmZ/QE3FqP8/lxcS3OE0PxGQ5+hIdft64cdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3jyX7Xs;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BC9606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Z3jyX7Xs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461713;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2uwNxNTT9q928PhiHEUEVpY43NlsIjeoqUWcYy6xXIo=;
	b=Z3jyX7Xs7B2tcukTxUGqwm/67Ki0RAmYH2bkBnprKudRTDR9nEiRjdPKn8sI/UCVyuN3cP
	oOjzOY+k56Od6fh2p3B+OpS1CEkNRx6avDo00d18IiyO7T4p7TEL/3xduDlwxy+vLhqMbd
	6c4cT0ZehDXo4wd/xcfgMKwn1Ap8dtA=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-517-5MKKkgJKNxyNSD9f-YwykQ-1; Wed,
 16 Dec 2026 22:55:11 +0000
X-MC-Unique: 5MKKkgJKNxyNSD9f-YwykQ-1
X-Mimecast-MFC-AGG-ID: 5MKKkgJKNxyNSD9f-YwykQ_1797461710
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B79CE195609F
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:10 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 1465A1800447
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:09 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH userspace 1/5] libsepol: fail instead of crashing on a missing name in a context
Date: Wed, 16 Dec 2026 23:55:03 +0100
Message-ID: <20261216225507.837605-2-jjanasek@redhat.com>
In-Reply-To: <20261216225507.837605-1-jjanasek@redhat.com>
References: <20261216225507.837605-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

context_to_string() and context_to_record() turn a context into names by
indexing the policy's name arrays with the context's values. They did
not check that the arrays are built or that the names are there, and
mls_to_string() did not check the sensitivity and category names
either. A policy read from a file has a name for every value its
contexts use, since reading validates them, but a policydb whose arrays
were changed or are only partly built in memory need not, and then the
callers, which include sepol_port_iterate(), sepol_iface_iterate(),
sepol_node_iterate(), sepol_ibpkey_iterate() and
sepol_ibendport_iterate(), crashed.

Check that the name arrays are built and that the user, role, type,
sensitivity and category names are present, and fail otherwise.
context_to_string() also checks the context's levels with
mls_context_in_policy(), which is no longer static, and sets *result to
NULL first, because several callers in services.c print and free it
without checking the return value. policydb_sym_unindexed() in
private.h tests whether the arrays of a symbol kind are built.

Add a test on a kernel policy with a port, an interface and a node
label: clearing, one at a time, the user, role and type name of the
port's context and, with MLS, a sensitivity and a category name makes
sepol_port_iterate() fail instead of crashing, as clearing the user
name does for sepol_iface_iterate() and sepol_node_iterate().

Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/context.c                        |  45 ++++++
 libsepol/src/mls.c                            |  14 +-
 libsepol/src/mls.h                            |   9 ++
 libsepol/src/private.h                        |  37 +++++
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-names/names.conf |  40 +++++
 libsepol/tests/test-names.c                   | 146 ++++++++++++++++++
 libsepol/tests/test-names.h                   |  10 ++
 8 files changed, 295 insertions(+), 8 deletions(-)
 create mode 100644 libsepol/tests/policies/test-names/names.conf
 create mode 100644 libsepol/tests/test-names.c
 create mode 100644 libsepol/tests/test-names.h

diff --git a/libsepol/src/context.c b/libsepol/src/context.c
index 23be7139..45448683 100644
--- a/libsepol/src/context.c
+++ b/libsepol/src/context.c
@@ -88,6 +88,33 @@ int context_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 	size_t scontext_len = 0;
 	char *ptr;
 
+	/* Some callers in services.c print and free *result on failure. */
+	*result = NULL;
+
+	if (policydb_sym_unindexed(policydb, SYM_USERS) ||
+	    policydb_sym_unindexed(policydb, SYM_ROLES) ||
+	    policydb_sym_unindexed(policydb, SYM_TYPES)) {
+		ERR(handle, "policy symbol name indexes are not built");
+		return STATUS_ERR;
+	}
+
+	if (!context->user || context->user > policydb->p_users.nprim ||
+	    !context->role || context->role > policydb->p_roles.nprim ||
+	    !context->type || context->type > policydb->p_types.nprim ||
+	    !policydb->p_user_val_to_name[context->user - 1] ||
+	    !policydb->p_role_val_to_name[context->role - 1] ||
+	    !policydb->p_type_val_to_name[context->type - 1]) {
+		ERR(handle, "invalid context values u:%u r:%u t:%u",
+		    context->user, context->role, context->type);
+		return STATUS_ERR;
+	}
+
+	if (policydb->mls && !mls_context_in_policy(policydb, context)) {
+		ERR(handle,
+		    "MLS level or categories are not defined in this policy");
+		return STATUS_ERR;
+	}
+
 	/* Compute the size of the context. */
 	scontext_len +=
 		strlen(policydb->p_user_val_to_name[context->user - 1]) + 1;
@@ -234,6 +261,24 @@ int context_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	sepol_context_t *tmp_record = NULL;
 	char *mls = NULL;
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS) ||
+	    policydb_sym_unindexed(policydb, SYM_ROLES) ||
+	    policydb_sym_unindexed(policydb, SYM_TYPES)) {
+		ERR(handle, "policy symbol name indexes are not built");
+		goto err;
+	}
+
+	if (context->user < 1 || context->user > policydb->p_users.nprim ||
+	    context->role < 1 || context->role > policydb->p_roles.nprim ||
+	    context->type < 1 || context->type > policydb->p_types.nprim ||
+	    !policydb->p_user_val_to_name[context->user - 1] ||
+	    !policydb->p_role_val_to_name[context->role - 1] ||
+	    !policydb->p_type_val_to_name[context->type - 1]) {
+		ERR(handle, "invalid context values u:%u r:%u t:%u",
+		    context->user, context->role, context->type);
+		goto err;
+	}
+
 	if (sepol_context_create(handle, &tmp_record) < 0)
 		goto err;
 
diff --git a/libsepol/src/mls.c b/libsepol/src/mls.c
index da61d7af..6442cb99 100644
--- a/libsepol/src/mls.c
+++ b/libsepol/src/mls.c
@@ -51,23 +51,21 @@ static int mls_level_in_policy(const policydb_t *policydb,
 	unsigned int bit;
 
 	if (!policydb->p_sens_val_to_name || level->sens < 1 ||
-	    level->sens > policydb->p_levels.nprim)
+	    level->sens > policydb->p_levels.nprim ||
+	    !policydb->p_sens_val_to_name[level->sens - 1])
 		return 0;
 
 	ebitmap_for_each_positive_bit(&level->cat, node, bit) {
 		if (!policydb->p_cat_val_to_name ||
-		    bit >= policydb->p_cats.nprim)
+		    bit >= policydb->p_cats.nprim ||
+		    !policydb->p_cat_val_to_name[bit])
 			return 0;
 	}
 	return 1;
 }
 
-/*
- * True if both levels of the context name a sensitivity and categories that
- * the policydb defines. mls_to_string() checks this before formatting.
- */
-static int mls_context_in_policy(const policydb_t *policydb,
-				 const context_struct_t *context)
+int mls_context_in_policy(const policydb_t *policydb,
+			  const context_struct_t *context)
 {
 	return mls_level_in_policy(policydb, &context->range.level[0]) &&
 	       mls_level_in_policy(policydb, &context->range.level[1]);
diff --git a/libsepol/src/mls.h b/libsepol/src/mls.h
index f529701b..14449132 100644
--- a/libsepol/src/mls.h
+++ b/libsepol/src/mls.h
@@ -31,6 +31,15 @@
 extern int mls_from_string(sepol_handle_t *handle, const policydb_t *policydb,
 			   const char *str, context_struct_t *mls);
 
+/*
+ * True if both levels of the context name a sensitivity and categories that
+ * the policydb defines. mls_compute_context_len() and mls_sid_to_context()
+ * index the name arrays unchecked, so a caller that cannot trust the context
+ * checks this first; mls_to_string() and context_to_string() do.
+ */
+extern int mls_context_in_policy(const policydb_t *policydb,
+				 const context_struct_t *context);
+
 extern int mls_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 			 const context_struct_t *mls, char **str);
 
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index 111be23a..bd4c22a9 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -112,6 +112,43 @@ extern size_t put_entry(const void *ptr, size_t size, size_t n,
 			struct policy_file *fp);
 extern int str_read(char **strp, struct policy_file *fp, size_t len);
 
+/*
+ * Unindexed policydbs
+ * ===================
+ * The reverse-lookup arrays (sym_val_to_name[] and the *_val_to_struct
+ * arrays) are built by policydb_index_classes() and
+ * policydb_index_others(), from policydb_read() and expand_module(). A
+ * policydb from sepol_policydb_create() has none of them although
+ * policydb_init() already declared object_r, sepol_user_modify() builds
+ * only the user ones, and a failed read can leave some missing. Checking
+ * a value against nprim is not enough to make indexing them safe.
+ *
+ * policydb_sym_unindexed() tells whether the arrays of a symbol kind are
+ * missing; it checks every array of the kind. Code that needs another
+ * kind's names (a user's roles) checks that kind where it uses it.
+ */
+static inline int policydb_sym_unindexed(const policydb_t *p, unsigned int sym)
+{
+	if (!p->symtab[sym].nprim)
+		return 0;
+	if (!p->sym_val_to_name[sym])
+		return 1;
+	switch (sym) {
+	case SYM_CLASSES:
+		return !p->class_val_to_struct;
+	case SYM_ROLES:
+		return !p->role_val_to_struct;
+	case SYM_TYPES:
+		return !p->type_val_to_struct;
+	case SYM_USERS:
+		return !p->user_val_to_struct;
+	case SYM_BOOLS:
+		return !p->bool_val_to_struct;
+	default:
+		return 0;
+	}
+}
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index c996c472..c8c4b446 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -35,6 +35,7 @@
 #include "test-cil.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
+#include "test-names.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -94,6 +95,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
+	DECLARE_SUITE(names);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-names/names.conf b/libsepol/tests/policies/test-names/names.conf
new file mode 100644
index 00000000..fe47de59
--- /dev/null
+++ b/libsepol/tests/policies/test-names/names.conf
@@ -0,0 +1,40 @@
+#
+# A small policy with port, interface and node labels, two users and two
+# booleans, to check what the existing record functions do when a name or a
+# value is missing.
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
+category c0; category c1;
+level s0:c0.c1;
+
+mlsconstrain CLASS1 { PERM1 } ( h1 dom h2 );
+')
+
+type TYPE1;
+
+allow TYPE1 self : CLASS1 { PERM1 };
+
+bool BOOL1 true;
+bool BOOL2 false;
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+
+gen_user(USER1,, ROLE1, s0, s0 - s0:c0.c1)
+gen_user(USER2,, ROLE1, s0, s0 - s0:c0.c1)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
+
+portcon tcp 80 gen_context(USER1:ROLE1:TYPE1, `s0:c0,c1')
+
+netifcon eth0 gen_context(USER1:ROLE1:TYPE1, s0) gen_context(USER1:ROLE1:TYPE1, s0)
+
+nodecon 127.0.0.1 255.255.255.255 gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
new file mode 100644
index 00000000..c3dc5026
--- /dev/null
+++ b/libsepol/tests/test-names.c
@@ -0,0 +1,146 @@
+/*
+ * The existing record functions on a kernel policy with a name or a value
+ * missing from its index: they fail, or skip the value, instead of crashing.
+ * policydb_validate() accepts a value that no symbol uses, and a damaged or
+ * partly built index can lack a name.
+ */
+#include "test-names.h"
+#include "helpers.h"
+
+#include <CUnit/Basic.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/booleans.h>
+#include <sepol/debug.h>
+#include <sepol/handle.h>
+#include <sepol/interfaces.h>
+#include <sepol/nodes.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/util.h>
+#include <sepol/ports.h>
+#include <sepol/users.h>
+
+extern int mls;
+
+static sepol_policydb_t *kern;
+static sepol_handle_t *handle;
+
+int names_test_init(void)
+{
+	policydb_t base;
+
+	handle = sepol_handle_create();
+	if (!handle)
+		return -1;
+	sepol_msg_set_callback(handle, NULL, NULL);
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-names",
+			     "names.conf"))
+		return -1;
+	if (sepol_policydb_create(&kern) ||
+	    link_modules(NULL, &base, NULL, 0, 0) ||
+	    expand_module(NULL, &base, &kern->p, 0, 0)) {
+		policydb_destroy(&base);
+		return -1;
+	}
+	policydb_destroy(&base);
+	return 0;
+}
+
+int names_test_cleanup(void)
+{
+	sepol_policydb_free(kern);
+	kern = NULL;
+	sepol_handle_destroy(handle);
+	handle = NULL;
+	return 0;
+}
+
+static int count_cb(const void *rec __attribute__((unused)), void *arg)
+{
+	(*(unsigned int *)arg)++;
+	return 0;
+}
+
+static int port_cb(const sepol_port_t *port, void *arg)
+{
+	return count_cb(port, arg);
+}
+
+static int iface_cb(const sepol_iface_t *iface, void *arg)
+{
+	return count_cb(iface, arg);
+}
+
+static int node_cb(const sepol_node_t *node, void *arg)
+{
+	return count_cb(node, arg);
+}
+
+/* The port and interface records fail if a name in their context is gone. */
+static void test_names_context(void)
+{
+	policydb_t *p = &kern->p;
+	ocontext_t *port = p->ocontexts[OCON_PORT];
+	context_struct_t *c;
+	char **slots[5];
+	ebitmap_node_t *node;
+	unsigned int bit, n = 0, i, cnt;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(port);
+	c = &port->context[0];
+	slots[n++] = &p->p_user_val_to_name[c->user - 1];
+	slots[n++] = &p->p_role_val_to_name[c->role - 1];
+	slots[n++] = &p->p_type_val_to_name[c->type - 1];
+	if (mls) {
+		slots[n++] = &p->p_sens_val_to_name[c->range.level[0].sens - 1];
+		ebitmap_for_each_positive_bit(&c->range.level[1].cat, node,
+					      bit) {
+			slots[n++] = &p->p_cat_val_to_name[bit];
+			break;
+		}
+	}
+	CU_ASSERT_EQUAL(n, mls ? 5 : 3);
+
+	for (i = 0; i < n; i++) {
+		char *saved = *slots[i];
+
+		*slots[i] = NULL;
+		cnt = 0;
+		CU_ASSERT(sepol_port_iterate(handle, kern, port_cb, &cnt) < 0);
+		*slots[i] = saved;
+	}
+
+	/* The interface and node contexts use the same user name. */
+	{
+		char *saved = *slots[0];
+
+		*slots[0] = NULL;
+		cnt = 0;
+		CU_ASSERT(sepol_iface_iterate(handle, kern, iface_cb, &cnt) <
+			  0);
+		cnt = 0;
+		CU_ASSERT(sepol_node_iterate(handle, kern, node_cb, &cnt) < 0);
+		*slots[0] = saved;
+	}
+
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_port_iterate(handle, kern, port_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 1);
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_iface_iterate(handle, kern, iface_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 1);
+	cnt = 0;
+	CU_ASSERT_EQUAL(sepol_node_iterate(handle, kern, node_cb, &cnt), 0);
+	CU_ASSERT_EQUAL(cnt, 1);
+}
+
+int names_add_tests(CU_pSuite suite)
+{
+	if (CU_add_test(suite, "names_context", test_names_context) == NULL)
+		return CU_get_error();
+	return 0;
+}
diff --git a/libsepol/tests/test-names.h b/libsepol/tests/test-names.h
new file mode 100644
index 00000000..ab65025f
--- /dev/null
+++ b/libsepol/tests/test-names.h
@@ -0,0 +1,10 @@
+#ifndef __TEST_NAMES_H__
+#define __TEST_NAMES_H__
+
+#include <CUnit/Basic.h>
+
+int names_test_init(void);
+int names_test_cleanup(void);
+int names_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

