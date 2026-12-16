Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461730;
	b=pyoQCHPMdp/B365VT85GjPtV+p1acxHJZ88EdfRLKqhsIXn4Jca2ByBsCmi68Y3x4Aeg
	 G9fOVMZLD9pvtf3zC6tEhiOKiPM/62aSPSoGxBG12012PngaTq2CTUwDG6UAd6XM7qpb5
	 g817uB/RR8zzlS6Hs2RWVm0zQTmXiTZgJlgSiTIfl2m7KiMQ74CF0HsgYF6whIbZm+u0b
	 +wJPDNZndz4BBKKHUbyH2AeCONoINLfYp9XcF62PS+803DBGllDm4WGaNyB3zoWf8WwID
	 4fRLzdTCp9ihxgU6bnKJ2ijBeR35xGwrw8FemrNl7/jmYNTtHcOxJv8CLiNYZFar5Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=brKCXBo0YGLawyQiuI5HSy1bZhiNl3DoEzKycdIEikI=;
	b=XZVydrmAzi9/HjYwuI4u/YlD8fjJyccsEqHqJT45CG+ll/REWXlJ34Db6IMW75h0fHcB
	 25ISFKmOKZnQryWA7jm6Iz+f803tv6X/sOu5kRl4sHQQFlVmtm/WMrde39ErBkjV6xxEr
	 oANohLr78tDYPm9+hrvz+WudwQdDUkPYAZH4tRBKSF+SsQdkbV0ntmc0aUQLtigXLB5hh
	 jAswpsSsFAK4p8gUhbsRUPHNkymTcbvrNhffvK72klgd6Nb+UkRRyoznxlrKs3N/lHlxn
	 8OHZr2pc50Zas40ej9D9IR4v1aeWWMOEY4GaGZtZ9zr7XGIbwd271g+p8lGWi8oSZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejHfiJnX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7796F606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7796F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ejHfiJnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461728;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=brKCXBo0YGLawyQiuI5HSy1bZhiNl3DoEzKycdIEikI=;
	b=ejHfiJnXXEO9Z3T+QjCxhLahRoboR3K/82LAx6968d8ffJBdJKVW9+BEMtbfHiJr+1rHtB
	0Ueh4/1YHmVZ9wirAnFhs7+YmVlccwC8ZreWBF/4g4RXJ+TbdQifdqiRF2Zn/+7yfichMi
	LzRkiD7YsmO3SSTu2gkCF25H9zb1Yik=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-297-Xt0y07AxPlemwEt5bqFhyQ-1; Wed,
 16 Dec 2026 22:55:24 +0000
X-MC-Unique: Xt0y07AxPlemwEt5bqFhyQ-1
X-Mimecast-MFC-AGG-ID: Xt0y07AxPlemwEt5bqFhyQ_1797461724
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 03FD21800473
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:24 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 580401956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:23 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 05/17] libsepol: add public user iterator and accessors
Date: Wed, 16 Dec 2026 23:55:03 +0100
Message-ID: <20261216225515.837661-6-jjanasek@redhat.com>
In-Reply-To: <20261216225515.837661-1-jjanasek@redhat.com>
References: <20261216225515.837661-1-jjanasek@redhat.com>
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

The new by-value and iterator functions build records with
user_to_record(), which checks the value, the indexes and the names
since "libsepol: fail instead of crashing on a missing user, role or
boolean name".

This changes three existing functions, exported since LIBSEPOL_1.0, so
that they agree with the new iterator on a policydb that has users but
whose user index is not built, as a failed read can leave:
sepol_user_count() returns 0 there, sepol_user_exists() reports 0, and
sepol_user_query() returns NULL with success instead of crashing. On a
policy that was read or expanded, nothing changes.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h   | 103 ++++++++++++++-
 libsepol/src/users.c             | 215 +++++++++++++++++++++++++++++++
 libsepol/tests/test-iter-users.c | 213 ++++++++++++++++++++++++++++++
 libsepol/tests/test-iter-users.h |   8 ++
 libsepol/tests/test-iter.c       |  10 ++
 5 files changed, 542 insertions(+), 7 deletions(-)
 create mode 100644 libsepol/tests/test-iter-users.c
 create mode 100644 libsepol/tests/test-iter-users.h

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index 7d5922eb..cbd5ea93 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -1,24 +1,28 @@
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
  *
  * On a base or module policydb, a user that is added is declared in the
- * global block, so that link_modules() and expand_module() keep it. A
- * user that the policy only requires, without declaring it, is updated
- * but not declared, so link_modules() and expand_module() still leave it
- * out.
+ * global block, so that sepol_link_modules() and sepol_expand_module()
+ * keep it. A user that the policy only requires, without declaring it, is
+ * updated but not declared, so linking and expanding still leave it out.
  *
  * An MLS module policydb is refused: a module numbers only the categories
  * it requires, so a user's categories cannot be stored there correctly.
@@ -42,14 +46,27 @@ extern int sepol_user_exists(sepol_handle_t *handle,
  * On an MLS base or module policydb the MLS level and range of the
  * returned record can be missing (NULL): a user that a base policy only
  * requires has none, and for a user declared in a module they are only
- * available in semantic form. The same applies to sepol_user_iterate().
- * Such a record cannot be passed back to sepol_user_modify() unless the
- * level and range are set first.
+ * available in semantic form. The same applies to sepol_user_iterate(),
+ * sepol_user_query_by_value() and sepol_user_iter_next(). Such a record
+ * cannot be passed back to sepol_user_modify() unless the level and range
+ * are set first. A level or category that the policy does not define is
+ * an error.
  */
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
@@ -60,6 +77,78 @@ extern int sepol_user_iterate(sepol_handle_t *handle,
 			      int (*fn)(const sepol_user_t *user, void *fn_arg),
 			      void *arg);
 
+/*
+ * Users iterator. Iteration order follows ascending user value. Values
+ * need not follow declaration order: when checkpolicy builds a kernel
+ * policy it assigns them in hash order.
+ *
+ * Ownership: each successful sepol_user_iter_next() that produces an item
+ * heap-allocates a fresh caller-owned sepol_user_t (free with
+ * sepol_user_free()). Exhaustion: on success *_next() returns 0 and sets
+ * *has_next to 1 when an item was produced, or 0 when the iterator is
+ * exhausted. *item is additionally set to NULL on exhaustion, so either signal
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
+/*
+ * A user's default level and range, by user value, from their expanded
+ * form. The sensitivity getters, sepol_user_get_dflt_level_sens() and
+ * sepol_user_get_range_{low,high}_sens(), return 0 when there is nothing
+ * to report: for a NULL, unindexed or non-MLS policydb, for a user_value
+ * that is 0, out of range or used by no user, and for a user without an
+ * expanded level. On a base
+ * policydb that is a user that the policy only requires; on a module
+ * policydb it is every user, even one declared with a level and range,
+ * since those are only available in semantic form. The return value alone
+ * does not tell these cases apart. For such a user the category getters
+ * below return an empty set.
+ */
+extern uint32_t sepol_user_get_dflt_level_sens(const sepol_policydb_t *p,
+					       uint32_t user_value);
+
+/*
+ * NOTE on sepol_cat_set_iter_t **cat_iter parameters below: see the
+ * ownership contract documented in cat_set.h. On success the callee
+ * allocates a new, caller-owned iterator that must be freed with
+ * sepol_cat_set_iter_destroy().
+ *
+ * The one exception to "always allocates" is an input these functions cannot
+ * resolve at all: if the policydb is NULL or unindexed, or user_value is 0, out
+ * of range or used by no user, they return SEPOL_OK with *cat_iter set to NULL
+ * rather than an empty iterator. That differs from the empty-category-set case,
+ * which does yield a real iterator whose first sepol_cat_set_iter_next()
+ * reports exhaustion. Check *cat_iter for NULL before using it.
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
index 026a849a..13722c02 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -1,3 +1,6 @@
+#include <sepol/users.h>
+
+#include <stdint.h>
 #include <stdlib.h>
 #include <stddef.h>
 #include <string.h>
@@ -12,8 +15,17 @@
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
 			  uint32_t user_idx, sepol_user_t **record)
 {
@@ -572,6 +584,32 @@ err:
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
@@ -581,6 +619,11 @@ int sepol_user_exists(sepol_handle_t *handle __attribute__((unused)),
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
 	*response = (hashtab_search(policydb->p_users.table, cname) != NULL);
 
 	return STATUS_SUCCESS;
@@ -590,6 +633,11 @@ int sepol_user_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
 	const policydb_t *policydb = &p->p;
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
 	/* The users in the table: nprim also counts values no user uses. */
 	*response = policydb->p_users.table->nel;
 
@@ -605,6 +653,11 @@ int sepol_user_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
 	usrdatum = hashtab_search(policydb->p_users.table, cname);
 
 	if (!usrdatum) {
@@ -668,3 +721,165 @@ err:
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
index 5f26a722..0815c1eb 100644
--- a/libsepol/tests/test-iter.c
+++ b/libsepol/tests/test-iter.c
@@ -11,6 +11,7 @@
 
 #include "parse_util.h"
 #include "test-iter-types.h"
+#include "test-iter-users.h"
 
 extern int mls;
 
@@ -113,5 +114,14 @@ int iter_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "iter_types_alias_bounds",
 			test_iter_types_alias_bounds) == NULL)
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

