Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997084;
	b=sMJg/z5Ren/Pd+xF6Fd9lXkKQVxMJxbz5OxxVT6SHC1oKswNLABbCUl13Mqra2tH4rGi
	 N2/Kx5OrzlSE0/9im4Yx+LLjCJCI8Oy+um8C63NtALElx9WyOf1R5YX3eDO8kY35uKatt
	 y6B9ymvtMoQ9O4beB72avEOXd5jWL6ddU6svRMZPY5zpP82gHc9udu1OD5yfTTi+SOVLS
	 15REtYGcol5N1B+cD9rFmhkGzlj+9pwam+efjmVsAKUN/xrEzbQkUuORIvMH7YzVRJOZF
	 EOx1Hi4xoqv7tlcvIoMZ6L+b+ntiaT/eH1dcsokYmDFJvd5bq3bEh7yOOIVQmLyqJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997084;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=NpX6x3g9wNWKoJNGEfNFY5O/CrjfBZ9PJBruaq9YeKE=;
	b=fl995M1Cs+Tza2zH5cdrG3NB6UE0WEdNNvSRR4nK17ge66d/uBzdcTlhVk76F3/p52qM
	 T70a5xmKEjcC5E/n5KL8vLKo9aKdv7s/mQFVlNIBqKHtn6FG7DItSufgJ2ZwdpKOhdQ9M
	 hsdU3UgDVPEYTNIntv93u1WW2NvwGFIFp/+f1gpOHtFK5RnWQmdcqYDNAda6o0LboCicF
	 7lP3aMsdH7SeVTCoMqa6QWozuljNcNGRwP9nZ1JSf9B7fhffvJfEebRIDbN2ippsy4WcT
	 P+Qdh3oaOioUhRhNMbc0E0ogpeAMDRp1ueTIxRXwACbw+dmiwfAcqIDFtmGZIODyc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BP1mP8Qj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BB2606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BP1mP8Qj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997083;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NpX6x3g9wNWKoJNGEfNFY5O/CrjfBZ9PJBruaq9YeKE=;
	b=BP1mP8Qj6imaaOPiF+E6AygHVgxdHealhNs69C4eWcYQipJpUByr1omt3vcEu5Km4GlmkA
	ontfGhjmDwvnVw+YNj8LFc0dZg5lYpUNk3xWVGFGMeKUXrrlsKD57OBToRYeTjsE1rOwOy
	AF6xo7Av7n1yWuw86mSNmCKvA/lNqQ8=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-344-z6l17wfKMvSsxIqbUv86Ag-1; Fri,
 11 Dec 2026 13:51:20 +0000
X-MC-Unique: z6l17wfKMvSsxIqbUv86Ag-1
X-Mimecast-MFC-AGG-ID: z6l17wfKMvSsxIqbUv86Ag_1796997079
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CE0611800356
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:19 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EA59D180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:18 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 05/17] libsepol: add public user iterator and accessors
Date: Fri, 11 Dec 2026 14:50:53 +0100
Message-ID: <20261211135105.905254-6-jjanasek@redhat.com>
In-Reply-To: <20261211135105.905254-1-jjanasek@redhat.com>
References: <20261211135105.905254-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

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

Restructure sepol_user_modify() rather than only hardening it. It used
to destroy the live user_datum and then repopulate it in place, so a
failure partway through left an existing user half-rebuilt - roles
cleared with the MLS fields not yet replaced. It now resolves every
role name, builds the expanded role bitmap and the MLS level/range
into locals, and only transfers ownership to the user_datum once
everything that can fail has succeeded. Also guard the user count
against UINT32_MAX before growing the array.

user_to_record() checks the role name index at the point of use
rather than up front. sepol_user_modify() builds the user indexes as
a side effect, but nothing builds the role ones - there is no
sepol_role_modify() - so refusing up front would make
sepol_user_count() and sepol_user_exists() report a user that
sepol_user_query() then could not return, for any user whose role set
is empty. A user with roles on a policydb with no role name index is
still refused, which is the case the check is actually for.

This also changes the function's success-path behaviour, which is
worth stating plainly for an entry point exported since LIBSEPOL_1.0.
role_set_expand() used to sit inside the "is this a new user" branch,
so the expanded role cache that context_is_valid() consults was only
built when adding a user; modifying an existing one left the cache
zeroed by user_datum_init() and never recomputed, which silently
rejected contexts using that user's roles until something else
rebuilt it. The expansion now happens before the branch and applies
to both paths. That is a fix, not a deliberate behaviour change, but
it is a behaviour change.

Note that sepol_user_modify() does not register a new user in
scope[SYM_USERS], unlike sepol_type_modify() earlier in this series,
which does the equivalent for types. Adding a user to a source-format
policydb and then linking it is therefore not yet supported; that gap
is left to a standalone fix rather than widened here.

Harden the user_record accessors against NULL arguments.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/users.h   |  97 ++++++-
 libsepol/src/mls.c               |  39 ++-
 libsepol/src/mls.h               |   9 +
 libsepol/src/user_record.c       | 100 ++++++-
 libsepol/src/users.c             | 447 ++++++++++++++++++++++++++++---
 libsepol/tests/test-iter-users.c | 207 ++++++++++++++
 libsepol/tests/test-iter-users.h |   8 +
 libsepol/tests/test-iter.c       |  10 +
 8 files changed, 862 insertions(+), 55 deletions(-)
 create mode 100644 libsepol/tests/test-iter-users.c
 create mode 100644 libsepol/tests/test-iter-users.h

diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/users.h
index d1c7c5ff..957a5957 100644
--- a/libsepol/include/sepol/users.h
+++ b/libsepol/include/sepol/users.h
@@ -1,16 +1,31 @@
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
 
-/* Modify the user, or add it, if the key is not found */
+struct sepol_user_iter;
+typedef struct sepol_user_iter sepol_user_iter_t;
+
+/* Modify the user, or add it, if the key is not found.
+ * Role names and the MLS default level and range are resolved and
+ * validated into local state before the policydb is modified, and no
+ * fallible step remains once the user has been inserted, so a failure
+ * while adding a new user does not leave a partially populated user
+ * behind in the policydb.
+ *
+ * Intended for kernel-format policy. On a POLICY_BASE or POLICY_MOD policydb
+ * this only inserts the user: it registers no scope declaration, so the
+ * policydb then fails validation (and sepol_policydb_to_image()) with
+ * "Invalid scope". */
 extern int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key,
 			     const sepol_user_t *data);
@@ -24,11 +39,28 @@ extern int sepol_user_exists(sepol_handle_t *handle,
 			     const sepol_policydb_t *policydb,
 			     const sepol_user_key_t *key, int *response);
 
-/* Query a user - returns the user or NULL if not found */
+/* Query a user - returns the user or NULL if not found.
+ *
+ * On an MLS policydb the record carries the user's MLS level and range. A
+ * POLICY_MOD policydb does not expand them, so for those the record is
+ * returned with the MLS level and range unset (NULL). The same applies to
+ * sepol_user_query_by_value() and sepol_user_iter_next(). In any other
+ * policydb a level or category the policy does not define is an error. */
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
@@ -39,6 +71,67 @@ extern int sepol_user_iterate(sepol_handle_t *handle,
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
diff --git a/libsepol/src/mls.c b/libsepol/src/mls.c
index ab382e96..db5c9b26 100644
--- a/libsepol/src/mls.c
+++ b/libsepol/src/mls.c
@@ -39,13 +39,50 @@
 #include "private.h"
 #include "mls.h"
 
+/*
+ * True if the level names a sensitivity and categories this policydb defines
+ * and has a name index for. mls_compute_context_len() and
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
+		    bit >= policydb->p_cats.nprim)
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
 	char *ptr = NULL, *ptr2 = NULL;
+	int len;
+
+	if (policydb->mls && !mls_context_in_policy(policydb, mls)) {
+		ERR(handle,
+		    "MLS level or categories are not defined in this policy");
+		return STATUS_ERR;
+	}
 
 	/* Temporary buffer - length + NULL terminator */
-	int len = mls_compute_context_len(policydb, mls) + 1;
+	len = mls_compute_context_len(policydb, mls) + 1;
 
 	ptr = (char *)malloc(len);
 	if (ptr == NULL)
diff --git a/libsepol/src/mls.h b/libsepol/src/mls.h
index f529701b..d5c13f86 100644
--- a/libsepol/src/mls.h
+++ b/libsepol/src/mls.h
@@ -31,6 +31,15 @@
 extern int mls_from_string(sepol_handle_t *handle, const policydb_t *policydb,
 			   const char *str, context_struct_t *mls);
 
+/*
+ * True if both levels of the context name a sensitivity and categories that
+ * the policydb defines and has a name index for. Callers that format a
+ * context with mls_compute_context_len()/mls_sid_to_context() must check this
+ * first on an MLS policydb: those index the name arrays unchecked.
+ */
+extern int mls_context_in_policy(const policydb_t *policydb,
+				 const context_struct_t *context);
+
 extern int mls_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 			 const context_struct_t *mls, char **str);
 
diff --git a/libsepol/src/user_record.c b/libsepol/src/user_record.c
index 4e14cbd4..87b2c629 100644
--- a/libsepol/src/user_record.c
+++ b/libsepol/src/user_record.c
@@ -1,4 +1,5 @@
 #include <errno.h>
+#include <limits.h>
 #include <stdlib.h>
 #include <string.h>
 
@@ -31,12 +32,21 @@ struct sepol_user_key {
 int sepol_user_key_create(sepol_handle_t *handle, const char *name,
 			  sepol_user_key_t **key_ptr)
 {
+	if (!key_ptr)
+		return STATUS_ERR;
+	if (!name) {
+		ERR(handle, "name is NULL");
+		*key_ptr = NULL;
+		return STATUS_ERR;
+	}
+
 	sepol_user_key_t *tmp_key =
 		(sepol_user_key_t *)malloc(sizeof(sepol_user_key_t));
 
 	if (!tmp_key) {
 		ERR(handle, "out of memory, "
 			    "could not create selinux user key");
+		*key_ptr = NULL;
 		return STATUS_ERR;
 	}
 
@@ -44,6 +54,7 @@ int sepol_user_key_create(sepol_handle_t *handle, const char *name,
 	if (!tmp_key->name) {
 		ERR(handle, "out of memory, could not create selinux user key");
 		free(tmp_key);
+		*key_ptr = NULL;
 		return STATUS_ERR;
 	}
 
@@ -53,12 +64,17 @@ int sepol_user_key_create(sepol_handle_t *handle, const char *name,
 
 void sepol_user_key_unpack(const sepol_user_key_t *key, const char **name)
 {
-	*name = key->name;
+	*name = key ? key->name : NULL;
 }
 
 int sepol_user_key_extract(sepol_handle_t *handle, const sepol_user_t *user,
 			   sepol_user_key_t **key_ptr)
 {
+	if (!user || !user->name) {
+		ERR(handle, "user name is NULL");
+		return STATUS_ERR;
+	}
+
 	if (sepol_user_key_create(handle, user->name, key_ptr) < 0) {
 		ERR(handle, "could not extract key from user %s", user->name);
 		return STATUS_ERR;
@@ -77,23 +93,31 @@ void sepol_user_key_free(sepol_user_key_t *key)
 
 int sepol_user_compare(const sepol_user_t *user, const sepol_user_key_t *key)
 {
+	if (!user || !key || !user->name || !key->name)
+		return -1;
 	return strcmp(user->name, key->name);
 }
 
 int sepol_user_compare2(const sepol_user_t *user, const sepol_user_t *user2)
 {
+	if (!user || !user2 || !user->name || !user2->name)
+		return -1;
 	return strcmp(user->name, user2->name);
 }
 
 /* Name */
 const char *sepol_user_get_name(const sepol_user_t *user)
 {
-	return user->name;
+	return user ? user->name : NULL;
 }
 
 int sepol_user_set_name(sepol_handle_t *handle, sepol_user_t *user,
 			const char *name)
 {
+	if (!user || !name) {
+		ERR(handle, "user or name is NULL");
+		return STATUS_ERR;
+	}
 	char *tmp_name = strdup(name);
 	if (!tmp_name) {
 		ERR(handle, "out of memory, could not set name");
@@ -107,12 +131,16 @@ int sepol_user_set_name(sepol_handle_t *handle, sepol_user_t *user,
 /* MLS */
 const char *sepol_user_get_mlslevel(const sepol_user_t *user)
 {
-	return user->mls_level;
+	return user ? user->mls_level : NULL;
 }
 
 int sepol_user_set_mlslevel(sepol_handle_t *handle, sepol_user_t *user,
 			    const char *mls_level)
 {
+	if (!user || !mls_level) {
+		ERR(handle, "user or mls_level is NULL");
+		return STATUS_ERR;
+	}
 	char *tmp_mls_level = strdup(mls_level);
 	if (!tmp_mls_level) {
 		ERR(handle, "out of memory, "
@@ -126,12 +154,16 @@ int sepol_user_set_mlslevel(sepol_handle_t *handle, sepol_user_t *user,
 
 const char *sepol_user_get_mlsrange(const sepol_user_t *user)
 {
-	return user->mls_range;
+	return user ? user->mls_range : NULL;
 }
 
 int sepol_user_set_mlsrange(sepol_handle_t *handle, sepol_user_t *user,
 			    const char *mls_range)
 {
+	if (!user || !mls_range) {
+		ERR(handle, "user or mls_range is NULL");
+		return STATUS_ERR;
+	}
 	char *tmp_mls_range = strdup(mls_range);
 	if (!tmp_mls_range) {
 		ERR(handle, "out of memory, "
@@ -146,18 +178,26 @@ int sepol_user_set_mlsrange(sepol_handle_t *handle, sepol_user_t *user,
 /* Roles */
 int sepol_user_get_num_roles(const sepol_user_t *user)
 {
-	return user->num_roles;
+	return user ? (int)user->num_roles : 0;
 }
 
 int sepol_user_add_role(sepol_handle_t *handle, sepol_user_t *user,
 			const char *role)
 {
-	char *role_cp;
+	char *role_cp = NULL;
 	char **roles_realloc = NULL;
 
+	if (!user || !role) {
+		ERR(handle, "user or role is NULL");
+		return STATUS_ERR;
+	}
+
 	if (sepol_user_has_role(user, role))
 		return STATUS_SUCCESS;
 
+	if (user->num_roles == UINT_MAX)
+		goto omem;
+
 	role_cp = strdup(role);
 	if (!role_cp)
 		goto omem;
@@ -184,6 +224,9 @@ int sepol_user_has_role(const sepol_user_t *user, const char *role)
 {
 	unsigned int i;
 
+	if (!user || !role)
+		return 0;
+
 	for (i = 0; i < user->num_roles; i++)
 		if (!strcmp(user->roles[i], role))
 			return 1;
@@ -196,9 +239,14 @@ int sepol_user_set_roles(sepol_handle_t *handle, sepol_user_t *user,
 	unsigned int i;
 	char **tmp_roles = NULL;
 
+	if (!user || (num_roles > 0 && !roles_arr)) {
+		ERR(handle, "user or roles_arr is NULL");
+		return STATUS_ERR;
+	}
+
 	if (num_roles > 0) {
 		/* First, make a copy */
-		tmp_roles = (char **)calloc(1, sizeof(char *) * num_roles);
+		tmp_roles = (char **)calloc(num_roles, sizeof(char *));
 		if (!tmp_roles)
 			goto omem;
 
@@ -238,8 +286,23 @@ int sepol_user_get_roles(sepol_handle_t *handle, const sepol_user_t *user,
 			 const char ***roles_arr, unsigned int *num_roles)
 {
 	unsigned int i;
-	const char **tmp_roles =
-		(const char **)calloc(user->num_roles, sizeof(char *));
+	const char **tmp_roles;
+
+	if (!roles_arr || !num_roles)
+		return STATUS_ERR;
+	if (!user) {
+		*roles_arr = NULL;
+		*num_roles = 0;
+		return STATUS_ERR;
+	}
+
+	if (user->num_roles == 0) {
+		*roles_arr = NULL;
+		*num_roles = 0;
+		return STATUS_SUCCESS;
+	}
+
+	tmp_roles = (const char **)calloc(user->num_roles, sizeof(char *));
 	if (!tmp_roles)
 		goto omem;
 
@@ -262,6 +325,10 @@ omem:
 void sepol_user_del_role(sepol_user_t *user, const char *role)
 {
 	unsigned int i;
+
+	if (!user || !role)
+		return;
+
 	for (i = 0; i < user->num_roles; i++) {
 		if (!strcmp(user->roles[i], role)) {
 			free(user->roles[i]);
@@ -275,11 +342,16 @@ void sepol_user_del_role(sepol_user_t *user, const char *role)
 /* Create */
 int sepol_user_create(sepol_handle_t *handle, sepol_user_t **user_ptr)
 {
-	sepol_user_t *user = (sepol_user_t *)malloc(sizeof(sepol_user_t));
+	sepol_user_t *user;
+
+	if (!user_ptr)
+		return STATUS_ERR;
 
+	user = (sepol_user_t *)malloc(sizeof(sepol_user_t));
 	if (!user) {
 		ERR(handle, "out of memory, "
 			    "could not create selinux user record");
+		*user_ptr = NULL;
 		return STATUS_ERR;
 	}
 
@@ -300,6 +372,13 @@ int sepol_user_clone(sepol_handle_t *handle, const sepol_user_t *user,
 	sepol_user_t *new_user = NULL;
 	unsigned int i;
 
+	if (!user_ptr)
+		return STATUS_ERR;
+	if (!user) {
+		*user_ptr = NULL;
+		return STATUS_ERR;
+	}
+
 	if (sepol_user_create(handle, &new_user) < 0)
 		goto err;
 
@@ -325,6 +404,7 @@ int sepol_user_clone(sepol_handle_t *handle, const sepol_user_t *user,
 err:
 	ERR(handle, "could not clone selinux user record");
 	sepol_user_free(new_user);
+	*user_ptr = NULL;
 	return STATUS_ERR;
 }
 
diff --git a/libsepol/src/users.c b/libsepol/src/users.c
index bd257dcd..99a0871a 100644
--- a/libsepol/src/users.c
+++ b/libsepol/src/users.c
@@ -1,3 +1,6 @@
+#include <sepol/users.h>
+
+#include <stdint.h>
 #include <stdlib.h>
 #include <stddef.h>
 #include <string.h>
@@ -10,19 +13,58 @@
 #include <sepol/policydb/hashtab.h>
 #include <sepol/policydb/expand.h>
 #include "user_internal.h"
+#include "cat_set_internal.h"
 #include "mls.h"
 
+struct sepol_user_iter {
+	const policydb_t *policydb;
+	uint32_t idx;
+	/*
+	 * Upper bound on idx, snapshotted at _create(). Zero when the
+	 * policydb's user index has not been built, which makes the
+	 * iterator safely empty instead of walking a NULL
+	 * user_val_to_struct. See "Unindexed policydbs" in private.h.
+	 */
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
 
+	if (user_idx >= policydb->p_users.nprim)
+		goto err;
+
+	/*
+	 * A user record carries its own name from a reverse-lookup index.
+	 * Refuse rather than dereference it on an unindexed policydb. See
+	 * "Unindexed policydbs" in private.h.
+	 *
+	 * The role name index is deliberately not checked here: it is only
+	 * needed if this user actually has roles, and sepol_user_modify()
+	 * builds the user indexes for a policydb whose p_roles is still
+	 * unindexed. Refusing up front would let sepol_user_count() and
+	 * sepol_user_exists() report a user that sepol_user_query() then
+	 * cannot return, which is exactly what that contract forbids. It
+	 * is checked at the point of use below instead.
+	 */
+	if (POLICYDB_SYM_UNINDEXED(policydb, p_users, p_user_val_to_name) ||
+	    POLICYDB_SYM_UNINDEXED(policydb, p_users, user_val_to_struct)) {
+		ERR(handle, "policy symbol indexes are not built");
+		goto err;
+	}
+
+	name = policydb->p_user_val_to_name[user_idx];
+	usrdatum = policydb->user_val_to_struct[user_idx];
+
 	if (!usrdatum)
 		goto err;
 
@@ -36,13 +78,27 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 
 	/* Extract roles */
 	ebitmap_for_each_positive_bit(roles, rnode, bit) {
+		if (bit >= policydb->p_roles.nprim ||
+		    !policydb->p_role_val_to_name) {
+			ERR(handle, "policy role name index is not built");
+			goto err;
+		}
 		char *role = policydb->p_role_val_to_name[bit];
 		if (sepol_user_add_role(handle, tmp_record, role) < 0)
 			goto err;
 	}
 
-	/* Extract MLS info */
-	if (policydb->mls) {
+	/*
+	 * Extract MLS info. policydb_user_cache() expands a user's default
+	 * level and range for every policy type except POLICY_KERN and
+	 * POLICY_MOD. In a module policydb they stay in the semantic
+	 * (unexpanded) form and exp_dfltlevel/exp_range are zero, so there is
+	 * nothing to report: the record is returned without them. In any other
+	 * policydb a level or category the policy does not define is reported
+	 * as an error by mls_to_string().
+	 */
+	if (policydb->mls && !(policydb->policy_type == POLICY_MOD &&
+			       usrdatum->exp_dfltlevel.sens == 0)) {
 		context_struct_t context;
 		char *str;
 
@@ -94,7 +150,7 @@ static int user_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	return STATUS_SUCCESS;
 
 err:
-	/* FIXME: handle error */
+	*record = NULL;
 	sepol_user_free(tmp_record);
 	return STATUS_ERR;
 }
@@ -102,7 +158,7 @@ err:
 int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		      const sepol_user_key_t *key, const sepol_user_t *user)
 {
-	policydb_t *policydb = &p->p;
+	policydb_t *policydb;
 
 	/* For user data */
 	const char *cname, *cmls_level, *cmls_range;
@@ -119,11 +175,39 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -132,25 +216,6 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -164,7 +229,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* Set the role and every role it dominates */
 		ebitmap_for_each_positive_bit(&roldatum->dominates, rnode,
 					      bit) {
-			if (ebitmap_set_bit(&(usrdatum->roles.roles), bit, 1))
+			if (ebitmap_set_bit(&new_roles, bit, 1))
 				goto omem;
 		}
 	}
@@ -186,8 +251,8 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -197,7 +262,7 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 		/* MLS range */
 		if (cmls_range == NULL) {
 			ERR(handle,
-			    "MLS is enabled, but no MLS"
+			    "MLS is enabled, but no MLS "
 			    "range was defined for user %s",
 			    cname);
 			goto err;
@@ -209,12 +274,14 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -223,10 +290,68 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -250,22 +375,19 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_policydb_t *p,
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
@@ -275,27 +397,69 @@ omem:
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
 }
 
+DEFINE_VALUE_TO_NAME(sepol_user_value_to_name, "user", p_users,
+		     p_user_val_to_name)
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
+	/* See "Unindexed policydbs" in private.h. */
+	if (!POLICYDB_SYM_INDEXED(&p->p, p_users, user_val_to_struct) ||
+	    value < 1 || value > p->p.p_users.nprim) {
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
 {
+	if (!p || !response)
+		return STATUS_ERR;
+
 	const policydb_t *policydb = &p->p;
 
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
-	*response = (hashtab_search(policydb->p_users.table, cname) != NULL);
+	/* See "Unindexed policydbs" in private.h. */
+	if (POLICYDB_SYM_UNINDEXED(policydb, p_users, user_val_to_struct)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = cname &&
+		    (hashtab_search(policydb->p_users.table, cname) != NULL);
 
 	return STATUS_SUCCESS;
 }
@@ -303,8 +467,20 @@ int sepol_user_exists(sepol_handle_t *handle __attribute__((unused)),
 int sepol_user_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
+	if (!p || !response)
+		return STATUS_ERR;
+
 	const policydb_t *policydb = &p->p;
-	*response = policydb->p_users.nprim;
+
+	/* Must agree with sepol_user_iter_*(); see "Unindexed policydbs". */
+	if (!POLICYDB_SYM_INDEXED(policydb, p_users, user_val_to_struct) ||
+	    !POLICYDB_SYM_INDEXED(policydb, p_users, p_user_val_to_name) ||
+	    !policydb->p_users.table) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = policydb->p_users.table->nel;
 
 	return STATUS_SUCCESS;
 }
@@ -312,12 +488,30 @@ int sepol_user_count(sepol_handle_t *handle __attribute__((unused)),
 int sepol_user_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 		     const sepol_user_key_t *key, sepol_user_t **response)
 {
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
 	const policydb_t *policydb = &p->p;
 	user_datum_t *usrdatum = NULL;
 
 	const char *cname;
 	sepol_user_key_unpack(key, &cname);
 
+	if (!cname) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	/* See "Unindexed policydbs" in private.h. */
+	if (POLICYDB_SYM_UNINDEXED(policydb, p_users, user_val_to_struct)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
 	usrdatum = hashtab_search(policydb->p_users.table, cname);
 
 	if (!usrdatum) {
@@ -340,6 +534,11 @@ int sepol_user_iterate(sepol_handle_t *handle, const sepol_policydb_t *p,
 		       int (*fn)(const sepol_user_t *user, void *fn_arg),
 		       void *arg)
 {
+	if (!p || !fn) {
+		ERR(handle, "policydb or callback is NULL");
+		return STATUS_ERR;
+	}
+
 	const policydb_t *policydb = &p->p;
 	unsigned int nusers = policydb->p_users.nprim;
 	sepol_user_t *user = NULL;
@@ -372,3 +571,167 @@ err:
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
+	new_iter->nprim =
+		POLICYDB_SYM_INDEXED(&p->p, p_users, user_val_to_struct) ?
+			p->p.p_users.nprim :
+			0;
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
+	/* See "Unindexed policydbs" in private.h. */
+	if (!p || !POLICYDB_SYM_INDEXED(&p->p, p_users, user_val_to_struct) ||
+	    value < 1 || value > p->p.p_users.nprim)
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
index 00000000..baf93858
--- /dev/null
+++ b/libsepol/tests/test-iter-users.c
@@ -0,0 +1,207 @@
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
+ * A module policydb does not expand the users' default level and
+ * range, so exp_dfltlevel is zero. Formatting it indexed
+ * p_sens_val_to_name[-1] and crashed sepol_user_query_by_value() and
+ * sepol_user_iter_next(). Such a user is returned without MLS fields; a level
+ * the policy does not define is an error.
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
+	 * Only a module leaves the level unexpanded; policydb_user_cache()
+	 * expands it for a base policydb, so the same value there is corrupt.
+	 */
+	p->policy_type = POLICY_BASE;
+	CU_ASSERT_NOT_EQUAL(
+		sepol_user_query_by_value(handle, iter_policy, 1, &rec), 0);
+	CU_ASSERT_PTR_NULL(rec);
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

