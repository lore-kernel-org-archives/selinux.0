Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375001;
	b=lraz6kuviMKS4/jVD4cDLR0Ye1hHoz1IjGNeoFV9MNzCpOTqO2VkS2FURLuIh3rKWYO0
	 yIA4ArfwQk6f0JV1kbL6yMhOe2RLT3HnyoRplbrLcKrCv0X44kd46o23CsE2JF/qqpXRD
	 cO67whKwt14iTQKlsevvlO4TYs+aJdsJ7pPEgHiRWGQHagNyBHvuVbVrG8XhCbUXdYF+n
	 9TvwPNtz3iipRFO/A306jBbiGsr67iwvX/NG3nZyqgoUlJVO2oFqPAONzN0h9Rr7cFr+Q
	 PlWXXJcpwPF6BM9/R2UXJ+o9NSi83SQJF9JJk836XOi0z7IPDDKGPeh+zexcmp00vBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375001;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=9MhMI8fdMKYA1aiR9Kqg2xZoK7gCvuTPW+9YE0RfH/I=;
	b=2xJ49zMxCN/R0VVWpMsR5ITQT0tI7lRTYAo3L9YnXGP3GxJC4zoLm5w3fqsA8mp7Fr4r
	 DQai24LG+uW28kbhXtN0jhwGHjuhLlVpOXUUk+eoHUcRxPPzAHR3DLUq+SpXAU/4Bh1WP
	 6kYyD9MqyKbyjBqA6M+TdxlLL+m7C0o2COJg1NyPLjxHlXBPOCJX30gCr6I11nsn/ofSc
	 U2UcYKMC8kjsH5ppkOmDryHxm2anOzVfdxYYZHm/UV19zl6MEAbqN+O3+vStJoewgRz5B
	 /bKQ3itrRfkDzwKki5ol2lPd7xLMHsbHZMmmtyMN4d2YPq5Vb/0JzE+sJXDVs7nXGGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WrXZgz/O";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06F2606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WrXZgz/O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797375000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9MhMI8fdMKYA1aiR9Kqg2xZoK7gCvuTPW+9YE0RfH/I=;
	b=WrXZgz/Ot45dfuJsBjAItV9Uua1/MXQfglwOpmliUIhn9Oiu8ZYlWsins4cBZtGfkRNl27
	EkjFXSc0XT7KR7DloKmJ9ArK3360iWiQj5w/F1w1dwjxqzJqKpWqosP8GR5N7rErU5Axjz
	kiHgU1lR9OraymlhyX3zR4/ml4TM1Ns=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-393-8MIJY5tMPbuvfFR0ufoIOQ-1; Tue,
 15 Dec 2026 22:49:57 +0000
X-MC-Unique: 8MIJY5tMPbuvfFR0ufoIOQ-1
X-Mimecast-MFC-AGG-ID: 8MIJY5tMPbuvfFR0ufoIOQ_1797374996
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D3DC91956095
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:56 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 33B041956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:56 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v5 05/17] libsepol: add public user iterator and accessors
Date: Tue, 15 Dec 2026 23:49:36 +0100
Message-ID: <20261215224949.306324-6-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-1-jjanasek@redhat.com>
References: <20261215224949.306324-1-jjanasek@redhat.com>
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

Add sepol_user_iter for iterating users, sepol_user_count(), and
sepol_user_value_to_name()/sepol_user_query_by_value() for resolving a
1-based user value.

Add six accessors for a user's MLS level and range, keyed by user
value because the sensitivity and category data lives on the policydb
rather than on the user record:

  sepol_user_get_dflt_level_sens()   sepol_user_get_dflt_level_cat()
  sepol_user_get_range_low_sens()    sepol_user_get_range_low_cat()
  sepol_user_get_range_high_sens()   sepol_user_get_range_high_cat()

The _cat() ones hand back a sepol_cat_set_iter. A sensitivity getter
returns 0 both for an invalid user value and for a real user in a
non-MLS policydb; the two are not distinguishable from the return
value alone, which the header now says.

user_to_record(), which the new by-value and iterator functions call
with a value from the caller, now checks the value and that the user
name index is built. It checks the role name index at the point of use
rather than up front: sepol_user_modify() builds the user indexes but
nothing builds the role ones, so refusing up front would make
sepol_user_count() and sepol_user_exists() report a user that
sepol_user_query() could not return.

This changes three existing functions, exported since LIBSEPOL_1.0, so
that they agree with the new iterator on a policydb whose user index is
not built (for example right after sepol_policydb_create()):
sepol_user_count() returns 0 there, and otherwise the number of users
in the table (p_users.table->nel instead of nprim, the same on any
policy that was read or expanded); sepol_user_exists() reports 0; and
sepol_user_query() returns NULL with success instead of crashing. On a
policy that was read or expanded, nothing changes.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h   |  86 ++++++++++-
 libsepol/src/users.c             | 249 ++++++++++++++++++++++++++++++-
 libsepol/tests/test-iter-users.c | 213 ++++++++++++++++++++++++++
 libsepol/tests/test-iter-users.h |   8 +
 libsepol/tests/test-iter.c       |  10 ++
 5 files changed, 558 insertions(+), 8 deletions(-)
 create mode 100644 libsepol/tests/test-iter-users.c
 create mode 100644 libsepol/tests/test-iter-users.h

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index 1582f104..a51b086a 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -1,15 +1,20 @@
 #ifndef _SEPOL_USERS_H_
 #define _SEPOL_USERS_H_
 
+#include <sepol/cat_set.h>
 #include <sepol/policydb.h>
 #include <sepol/user_record.h>
 #include <sepol/handle.h>
 #include <stddef.h>
+#include <stdint.h>
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
+struct sepol_user_iter;
+typedef struct sepol_user_iter sepol_user_iter_t;
+
 /*
  * Modify the user, or add it, if the key is not found. On failure the
  * policydb is left as it was.
@@ -33,11 +38,29 @@ extern int sepol_user_exists(sepol_handle_t *handle,
 			     const sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key, int *response);
 
-/* Query a user - returns the user or NULL if not found */
+/* Query a user - returns the user or NULL if not found.
+ *
+ * On an MLS policydb the record carries the user's MLS level and range. In
+ * a module every user, and in a base a user that the policy only requires,
+ * has none; such a user is returned with the MLS level and range unset
+ * (NULL). The same applies to sepol_user_query_by_value() and
+ * sepol_user_iter_next(). A level or category the policy does not define
+ * is an error. */
 extern int sepol_user_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 			    const sepol_user_key_t *key,
 			    sepol_user_t **response);
 
+/* Resolve a user value to its name.  Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_user_value_to_name(sepol_handle_t *handle,
+				    const sepol_policydb_t *p, uint32_t value,
+				    const char **name);
+
+/* Query a user by value - returns the user or NULL if not found */
+extern int sepol_user_query_by_value(sepol_handle_t *handle,
+				     const sepol_policydb_t *p, uint32_t value,
+				     sepol_user_t **response);
+
 /* Iterate the users
  * The handler may return:
  * -1 to signal an error condition,
@@ -48,6 +71,67 @@ extern int sepol_user_iterate(sepol_handle_t *handle,
 			      int (*fn)(const sepol_user_t *user, void *fn_arg),
 			      void *arg);
 
+/*
+ * Users iterator. Iteration order follows ascending internal value
+ * assignment, which typically -- but is not guaranteed to -- match
+ * declaration order; callers should not treat it as a stable guarantee
+ * across policydb versions.
+ *
+ * Ownership: each successful sepol_user_iter_next() that produces an
+ * item heap-allocates a fresh caller-owned sepol_user_t (free with
+ * sepol_user_free()). Exhaustion: on success *_next() returns 0 and sets *has_next to
+ * 1 when an item was produced, or 0 when the iterator is exhausted.
+ * *item is additionally set to NULL on exhaustion, so either signal
+ * may be tested. Returns non-zero on error.
+ */
+extern int sepol_user_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_user_iter_t **iter);
+extern void sepol_user_iter_destroy(sepol_user_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_user_iter_get_count(const sepol_user_iter_t *iter);
+extern int sepol_user_iter_next(sepol_handle_t *handle, sepol_user_iter_t *iter,
+				sepol_user_t **item, int *has_next);
+
+extern uint32_t sepol_user_get_dflt_level_sens(const sepol_policydb_t *p,
+					       uint32_t user_value);
+
+/*
+ * NOTE on sepol_cat_set_iter_t **cat_iter parameters below: see the
+ * ownership contract documented in cat_set.h. On success the callee
+ * allocates a new, caller-owned iterator that must be freed with
+ * sepol_cat_set_iter_destroy().
+ *
+ * The one exception to "always allocates" is an input these functions
+ * cannot resolve at all: if user_value is 0 or out of range, or the
+ * policydb is unindexed, they return SEPOL_OK with *cat_iter set to
+ * NULL rather than an empty iterator. That differs from the
+ * empty-category-set case, which does yield a real iterator whose first
+ * sepol_cat_set_iter_next() reports exhaustion. Check *cat_iter for NULL
+ * before using it.
+ */
+extern int sepol_user_get_dflt_level_cat(sepol_handle_t *handle,
+					 const sepol_policydb_t *p,
+					 uint32_t user_value,
+					 sepol_cat_set_iter_t **cat_iter);
+
+extern uint32_t sepol_user_get_range_low_sens(const sepol_policydb_t *p,
+					      uint32_t user_value);
+
+extern uint32_t sepol_user_get_range_high_sens(const sepol_policydb_t *p,
+					       uint32_t user_value);
+
+extern int sepol_user_get_range_low_cat(sepol_handle_t *handle,
+					const sepol_policydb_t *p,
+					uint32_t user_value,
+					sepol_cat_set_iter_t **cat_iter);
+
+extern int sepol_user_get_range_high_cat(sepol_handle_t *handle,
+					 const sepol_policydb_t *p,
+					 uint32_t user_value,
+					 sepol_cat_set_iter_t **cat_iter);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index 9b055f51..134eb5f6 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -1,3 +1,6 @@
+#include <sepol/users.h>
+
+#include <stdint.h>
 #include <stdlib.h>
 #include <stddef.h>
 #include <string.h>
@@ -12,20 +15,45 @@
 #include <sepol/policydb/util.h>
 #include "policydb_internal.h"
 #include "user_internal.h"
+#include "cat_set_internal.h"
 #include "mls.h"
 
+struct sepol_user_iter {
+	const policydb_t *policydb;
+	uint32_t idx;
+	/* Upper bound on idx; 0 when the index is not built. */
+	uint32_t nprim;
+	size_t count;
+};
+
 static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
-			  int user_idx, sepol_user_t **record)
+			  uint32_t user_idx, sepol_user_t **record)
 {
-	const char *name = policydb->p_user_val_to_name[user_idx];
-	user_datum_t *usrdatum = policydb->user_val_to_struct[user_idx];
+	const char *name;
+	user_datum_t *usrdatum;
 	ebitmap_t *roles;
 	ebitmap_node_t *rnode;
 	unsigned bit;
 
 	sepol_user_t *tmp_record = NULL;
 
-	if (!usrdatum)
+	if (user_idx >= policydb->p_users.nprim)
+		goto err;
+
+	/*
+	 * The role names are checked where they are used below: a user
+	 * without roles, added by sepol_user_modify() to a fresh policydb,
+	 * must stay retrievable.
+	 */
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		ERR(handle, "policy symbol indexes are not built");
+		goto err;
+	}
+
+	name = policydb->p_user_val_to_name[user_idx];
+	usrdatum = policydb->user_val_to_struct[user_idx];
+
+	if (!name || !usrdatum)
 		goto err;
 
 	roles = &(usrdatum->roles.roles);
@@ -38,8 +66,13 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 
 	/* Extract roles */
 	ebitmap_for_each_positive_bit(roles, rnode, bit) {
+		if (bit >= policydb->p_roles.nprim ||
+		    !policydb->p_role_val_to_name) {
+			ERR(handle, "policy role name index is not built");
+			goto err;
+		}
 		char *role = policydb->p_role_val_to_name[bit];
-		if (sepol_user_add_role(handle, tmp_record, role) < 0)
+		if (!role || sepol_user_add_role(handle, tmp_record, role) < 0)
 			goto err;
 	}
 
@@ -102,7 +135,7 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	return STATUS_SUCCESS;
 
 err:
-	/* FIXME: handle error */
+	*record = NULL;
 	sepol_user_free(tmp_record);
 	return STATUS_ERR;
 }
@@ -460,6 +493,32 @@ err:
 	return STATUS_ERR;
 }
 
+DEFINE_VALUE_TO_NAME(sepol_user_value_to_name, "user", SYM_USERS)
+
+int sepol_user_query_by_value(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      uint32_t value, sepol_user_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_USERS) || value < 1 ||
+	    value > p->p.p_users.nprim) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	if (!p->p.user_val_to_struct[value - 1]) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return user_to_record(handle, &p->p, value - 1, response);
+}
+
 int sepol_user_exists(sepol_handle_t *handle __attribute__((unused)),
 		      const sepol_policydb_t *p, const sepol_user_key_t *key,
 		      int *response)
@@ -469,6 +528,11 @@ int sepol_user_exists(sepol_handle_t *handle __attribute__((unused)),
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
 	*response = (hashtab_search(policydb->p_users.table, cname) != NULL);
 
 	return STATUS_SUCCESS;
@@ -478,7 +542,11 @@ int sepol_user_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
 	const policydb_t *policydb = &p->p;
-	*response = policydb->p_users.nprim;
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+	*response = policydb->p_users.table->nel;
 
 	return STATUS_SUCCESS;
 }
@@ -492,6 +560,11 @@ int sepol_user_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
 	usrdatum = hashtab_search(policydb->p_users.table, cname);
 
 	if (!usrdatum) {
@@ -546,3 +619,165 @@ err:
 	sepol_user_free(user);
 	return STATUS_ERR;
 }
+
+/* Users iterator */
+int sepol_user_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_user_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_user_iter_t *new_iter = malloc(sizeof(sepol_user_iter_t));
+	if (!new_iter) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	new_iter->policydb = &p->p;
+	new_iter->idx = 0;
+	new_iter->count = 0;
+	new_iter->nprim = !policydb_sym_unindexed(&p->p, SYM_USERS) ?
+				  p->p.p_users.nprim :
+				  0;
+	for (uint32_t i = 0; i < new_iter->nprim; i++) {
+		if (new_iter->policydb->user_val_to_struct[i])
+			new_iter->count++;
+	}
+
+	*iter = new_iter;
+	return STATUS_SUCCESS;
+}
+
+void sepol_user_iter_destroy(sepol_user_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_user_iter_get_count(const sepol_user_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_user_iter_next(sepol_handle_t *handle, sepol_user_iter_t *iter,
+			 sepol_user_t **item, int *has_next)
+{
+	if (!item || !has_next)
+		return STATUS_ERR;
+	*has_next = 0;
+	if (!iter) {
+		*item = NULL;
+		return STATUS_ERR;
+	}
+
+	while (iter->idx < iter->nprim) {
+		unsigned int idx = iter->idx;
+		iter->idx++;
+		if (iter->policydb->user_val_to_struct[idx]) {
+			sepol_user_t *user;
+			int status = user_to_record(handle, iter->policydb, idx,
+						    &user);
+			*item = user;
+			if (status)
+				return status;
+			*has_next = 1;
+			return STATUS_SUCCESS;
+		}
+	}
+
+	*item = NULL;
+	return STATUS_SUCCESS;
+}
+
+static const user_datum_t *user_datum_by_value(const sepol_policydb_t *p,
+					       uint32_t value)
+{
+	if (!p || policydb_sym_unindexed(&p->p, SYM_USERS) || value < 1 ||
+	    value > p->p.p_users.nprim)
+		return NULL;
+	return p->p.user_val_to_struct[value - 1];
+}
+
+uint32_t sepol_user_get_dflt_level_sens(const sepol_policydb_t *p,
+					uint32_t user_value)
+{
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u)
+		return 0;
+	return u->exp_dfltlevel.sens;
+}
+
+int sepol_user_get_dflt_level_cat(sepol_handle_t *handle
+				  __attribute__((unused)),
+				  const sepol_policydb_t *p,
+				  uint32_t user_value,
+				  sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&u->exp_dfltlevel.cat,
+						cat_iter);
+}
+
+uint32_t sepol_user_get_range_low_sens(const sepol_policydb_t *p,
+				       uint32_t user_value)
+{
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u)
+		return 0;
+	return u->exp_range.level[0].sens;
+}
+
+uint32_t sepol_user_get_range_high_sens(const sepol_policydb_t *p,
+					uint32_t user_value)
+{
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u)
+		return 0;
+	return u->exp_range.level[1].sens;
+}
+
+int sepol_user_get_range_low_cat(sepol_handle_t *handle __attribute__((unused)),
+				 const sepol_policydb_t *p, uint32_t user_value,
+				 sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&u->exp_range.level[0].cat,
+						cat_iter);
+}
+
+int sepol_user_get_range_high_cat(sepol_handle_t *handle
+				  __attribute__((unused)),
+				  const sepol_policydb_t *p,
+				  uint32_t user_value,
+				  sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+
+	const user_datum_t *u = user_datum_by_value(p, user_value);
+	if (!u) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&u->exp_range.level[1].cat,
+						cat_iter);
+}
diff --git a/libsepol/tests/test-iter-users.c b/libsepol/tests/test-iter-users.c
new file mode 100644
index 00000000..2fcba422
--- /dev/null
+++ b/libsepol/tests/test-iter-users.c
@@ -0,0 +1,213 @@
+#include "test-iter-users.h"
+#include "helpers.h"
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <sepol/types.h>
+#include <sepol/user_record.h>
+#include <sepol/users.h>
+#include <CUnit/CUnit.h>
+#include <stdint.h>
+#include <stdlib.h>
+
+extern sepol_handle_t *handle;
+extern sepol_policydb_t *empty_policy;
+extern sepol_policydb_t *iter_policy;
+
+struct expected_user {
+	int seen;
+
+	const char *name;
+	const char *mls_level;
+	const char *mls_range;
+	size_t nroles;
+	const char *roles[32];
+};
+
+struct expected_user expected_users[] = {
+	{ 0, "USER1", "s0", "s0-s0:c0.c3", 1, { "ROLE1" } },
+	{ 0, NULL, NULL, NULL, 0, {} },
+};
+
+static void unseen(void)
+{
+	for (struct expected_user *e = expected_users; e->name; e++) {
+		e->seen = 0;
+	}
+}
+
+static void seen(sepol_user_t *item)
+{
+	const char *actual_name = sepol_user_get_name(item);
+	const char *actual_mls_level = sepol_user_get_mlslevel(item);
+	const char *actual_mls_range = sepol_user_get_mlsrange(item);
+	uint32_t nactual_roles;
+	const char **actual_roles;
+	/*
+	 * Deliberately non-fatal, for the same reason as seen() in
+	 * test-iter-types.c: this runs inside the walk loop of
+	 * test_iter_users_non_empty(), which still owns the live iterator
+	 * and the current item, so a CU_ASSERT_*_FATAL here would longjmp
+	 * past sepol_user_free(item) and sepol_user_iter_destroy().
+	 */
+	int rc = sepol_user_get_roles(handle, item, &actual_roles,
+				      &nactual_roles);
+	CU_ASSERT_EQUAL(rc, 0);
+	if (rc)
+		return;
+
+	struct expected_user *e;
+	for (e = expected_users; e->name; e++) {
+		if (!strcmp(actual_name, e->name))
+			break;
+	}
+	CU_ASSERT_PTR_NOT_NULL(e->name);
+	if (!e->name) {
+		free(actual_roles);
+		return;
+	}
+	e->seen = 1;
+
+	if (iter_policy->p.mls) {
+		CU_ASSERT_STRING_EQUAL(actual_mls_level, e->mls_level);
+		CU_ASSERT_STRING_EQUAL(actual_mls_range, e->mls_range);
+	}
+
+	CU_ASSERT_EQUAL(nactual_roles, e->nroles);
+	/* qsort()'s base is declared nonnull; skip the call entirely for
+	 * an empty (possibly NULL) array rather than relying on nmemb==0
+	 * making the NULL harmless. */
+	if (nactual_roles > 0)
+		qsort(actual_roles, nactual_roles, sizeof(char *), qstrcmp);
+	for (size_t i = 0; i < nactual_roles && i < e->nroles; i++) {
+		CU_ASSERT_STRING_EQUAL(actual_roles[i], e->roles[i]);
+	}
+
+	free(actual_roles);
+}
+
+void test_iter_users_empty(void)
+{
+	int has_next;
+	unseen();
+	sepol_user_iter_t *iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_user_iter_create(handle, empty_policy, &iter), 0);
+
+	sepol_user_t *item;
+	CU_ASSERT_EQUAL(sepol_user_iter_next(handle, iter, &item, &has_next),
+			0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+	/* all values after end should return NULL as item */
+	CU_ASSERT_EQUAL(sepol_user_iter_next(handle, iter, &item, &has_next),
+			0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+
+	sepol_user_iter_destroy(iter);
+}
+
+void test_iter_users_non_empty(void)
+{
+	int has_next;
+	unseen();
+	sepol_user_iter_t *iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_user_iter_create(handle, iter_policy, &iter), 0);
+	CU_ASSERT_EQUAL(sepol_user_iter_get_count(NULL), 0);
+	size_t expected = sepol_user_iter_get_count(iter);
+	CU_ASSERT(expected > 0);
+
+	sepol_user_t *item;
+	size_t walked = 0;
+	while (1) {
+		CU_ASSERT_EQUAL(sepol_user_iter_next(handle, iter, &item,
+						     &has_next),
+				0);
+		if (!has_next)
+			break;
+		CU_ASSERT_PTR_NOT_NULL(item);
+		walked++;
+		seen(item);
+		sepol_user_free(item);
+	}
+	CU_ASSERT_EQUAL(walked, expected);
+	CU_ASSERT_EQUAL(sepol_user_iter_next(handle, iter, &item, &has_next),
+			0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+
+	for (struct expected_user *e = expected_users; e->name; e++) {
+		CU_ASSERT_TRUE(e->seen);
+	}
+
+	sepol_user_iter_destroy(iter);
+}
+
+/*
+ * In a module every user, and in a base a user that the policy only
+ * requires, has no expanded default level: exp_dfltlevel is zero. Such a
+ * user is returned without MLS fields by sepol_user_query_by_value() and
+ * sepol_user_iter_next(). In a kernel policydb, and for a level the policy
+ * does not define, it is an error.
+ */
+void test_iter_users_unexpanded_mls(void)
+{
+	policydb_t *p = &iter_policy->p;
+	user_datum_t *datum;
+	sepol_user_t *rec = NULL;
+	uint32_t saved_sens;
+	uint32_t saved_type;
+
+	if (!p->mls)
+		return;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(p->user_val_to_struct);
+	datum = p->user_val_to_struct[0];
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	saved_sens = datum->exp_dfltlevel.sens;
+	saved_type = p->policy_type;
+
+	/* Unexpanded module user: returned, with no MLS level or range. */
+	datum->exp_dfltlevel.sens = 0;
+	p->policy_type = POLICY_MOD;
+	CU_ASSERT_EQUAL(sepol_user_query_by_value(handle, iter_policy, 1, &rec),
+			0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_PTR_NULL(sepol_user_get_mlslevel(rec));
+		CU_ASSERT_PTR_NULL(sepol_user_get_mlsrange(rec));
+		sepol_user_free(rec);
+		rec = NULL;
+	}
+
+	/*
+	 * In a base policydb a user that the policy only requires has no
+	 * level either; it is returned the same way.
+	 */
+	p->policy_type = POLICY_BASE;
+	CU_ASSERT_EQUAL(sepol_user_query_by_value(handle, iter_policy, 1, &rec),
+			0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_PTR_NULL(sepol_user_get_mlslevel(rec));
+		CU_ASSERT_PTR_NULL(sepol_user_get_mlsrange(rec));
+		sepol_user_free(rec);
+		rec = NULL;
+	}
+
+	/* The same value in a kernel policydb is corrupt, not unexpanded. */
+	p->policy_type = POLICY_KERN;
+	CU_ASSERT_NOT_EQUAL(
+		sepol_user_query_by_value(handle, iter_policy, 1, &rec), 0);
+	CU_ASSERT_PTR_NULL(rec);
+
+	/* A sensitivity past the end of the policy's table. */
+	datum->exp_dfltlevel.sens = 1000000;
+	CU_ASSERT_NOT_EQUAL(
+		sepol_user_query_by_value(handle, iter_policy, 1, &rec), 0);
+	CU_ASSERT_PTR_NULL(rec);
+
+	datum->exp_dfltlevel.sens = saved_sens;
+	p->policy_type = saved_type;
+}
diff --git a/libsepol/tests/test-iter-users.h b/libsepol/tests/test-iter-users.h
new file mode 100644
index 00000000..8e2089cb
--- /dev/null
+++ b/libsepol/tests/test-iter-users.h
@@ -0,0 +1,8 @@
+#ifndef TEST_ITER_USERS_H
+#define TEST_ITER_USERS_H
+
+void test_iter_users_empty(void);
+void test_iter_users_non_empty(void);
+void test_iter_users_unexpanded_mls(void);
+
+#endif
diff --git a/libsepol/tests/test-iter.c b/libsepol/tests/test-iter.c
index ce9e31ed..3c21cfd1 100644
--- a/libsepol/tests/test-iter.c
+++ b/libsepol/tests/test-iter.c
@@ -11,6 +11,7 @@
 
 #include "parse_util.h"
 #include "test-iter-types.h"
+#include "test-iter-users.h"
 
 extern int mls;
 
@@ -101,5 +102,14 @@ int iter_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "iter_types_non_empty",
 			test_iter_types_non_empty) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "iter_users_empty", test_iter_users_empty) ==
+	    NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_users_non_empty",
+			test_iter_users_non_empty) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_users_unexpanded_mls",
+			test_iter_users_unexpanded_mls) == NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

