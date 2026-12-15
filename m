Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325552;
	b=cFbNaFxUhW9zKaxi3oZyGQ/gSlALyO3Yd36dq9mplcxqrDx984pOI8XBpTYlh42s6K0Q
	 IQHpje9uuVbqAMIFGzo/SmZ6r+8XQ1viRlODfe4M8TKpsn2xggy5R1TL+DXX3kBFdNEC8
	 szyHXwdQGd04x687Z1KkY7wOHCKrapcj9e0+CHHyeMOx9/NVaYey5Tk9df7LpzO61WS5P
	 0ekb83IIPgdyFrz5SpQAXeZ9G42iBpkUZAXZquDAeWj9Z4nEcGR2amzbeCb1u9SQ8dMPq
	 qpqSdysGtwKRAtSnraomviiYJUuL0JXHReiggzVBoMicqo2NfxnwfZ4Yc4uF9qif3UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325552;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=7czNhiNvpCj6eo30XNBZJWlmwlD1ujwUDTTNjaFF9U4=;
	b=pOrx94skWikEHe4iK2pykaUCHYldgz40TPIDQziE5GwgVanFsMG7EWS79lHqN2I/JXB7
	 T+CyfYcd+9w2Ybw3vixEGAruTmF4NrpuX/HEUM+RRCUtjJfHH3YzhenbwLgb/ycnwdlr9
	 3oVMbsIBZe9+n/giVTXDbMXXPDmtKisysLtnj9ozvU445WTig0t3jg6atbnFbGd2QEJiz
	 cDGrIkvtGj+yXMFJDCOnUZ7mwLM3lVp+n2Spia3XpOGwe7Np9b1MMfP0g4SMTcs+CfnS6
	 DJesy+DsgFtvbBXW3F1R9v2neCXS4UGXkgHQueps3uVAkKUrjblkYSm/sx2lDpSME2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PabRrgP1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2544606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2544606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PabRrgP1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7czNhiNvpCj6eo30XNBZJWlmwlD1ujwUDTTNjaFF9U4=;
	b=PabRrgP1n1KcGsDsIQOTeT91WFcEHJg/4YpTT+TnRProUk6dMozFSTwo9Aviij1vMDGqwD
	xyt8fkv8kmEx0Ij4QDOl/rpwwjEUvEQSDbUS6aTQ0n+7j5lPAccWEOsxqT3NRTFj3cOfXY
	gif4M5XR0UTFbRMZEAX34C8t4x7MoOg=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-216-fzKVQTUWO_CbLI01z7Xk-A-1; Tue,
 15 Dec 2026 09:05:49 +0000
X-MC-Unique: fzKVQTUWO_CbLI01z7Xk-A-1
X-Mimecast-MFC-AGG-ID: fzKVQTUWO_CbLI01z7Xk-A_1797325548
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5544119560AA
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:48 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9FDC51956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:47 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v4 01/17] libsepol: add internal hashtab iterator and string list helpers
Date: Tue, 15 Dec 2026 10:05:28 +0100
Message-ID: <20261215090544.173864-2-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-1-jjanasek@redhat.com>
References: <20261215090544.173864-1-jjanasek@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

The public introspection API added in the commits that follow needs a
few pieces of shared plumbing. Add them up front, in one place, so the
later commits contain API surface and little else:

  - hashtab_iter_init() / hashtab_iter_next(), a generic cursor over any
    policydb symbol table. This is the backend for the hashtab-backed
    public iterators (classes, types, commons, categories, sensitivities,
    filename and range transitions).

  - string_list_contains() / _add() / _add_unique() / _del() / _scopy(),
    used to accumulate and hand back the name lists that several of the
    record getters produce. _scopy() is a shallow copy whose borrowed
    lifetime is documented on the declaration, since public getters are
    built on it later in the series.

  - ebitmap_find_next_set_bit(), shared by the ebitmap-backed iterators.

  These three are declared in a new, uninstalled src/iter_helpers.h;
  none of them is public API and no installed header changes.

  - policydb_sym_unindexed() and DEFINE_VALUE_TO_NAME() in private.h.
    The first is the one test for "this symbol kind has no
    reverse-lookup index yet", so that count, exists, query and iterate
    for a kind always agree on such a policydb.

One existing function is also changed, rather than only added to:
sepol_av_to_string() dereferenced policydbp->class_val_to_struct[tclass
- 1] before validating anything. It now rejects a NULL policydb, an
out-of-range class and a policydb whose class index has not been built,
and tolerates a NULL class_datum. Every in-tree
caller already passes an in-range class from an indexed policydb, so
this is not a fix for an observed bug; it is a precondition for the
public sepol_policydb_av_to_string() wrapper added later in the series,
which lets a caller supply the class value directly.

Nothing else here has a caller until the commits that follow.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/hashtab.c      |  49 +++++++++++++++
 libsepol/src/iter_helpers.h |  81 +++++++++++++++++++++++++
 libsepol/src/private.h      |  64 +++++++++++++++++++
 libsepol/src/util.c         | 118 +++++++++++++++++++++++++++++++++++-
 4 files changed, 310 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/src/iter_helpers.h

diff --git a/libsepol/src/hashtab.c b/libsepol/src/hashtab.c
index 663706fd..3dc7afd9 100644
--- a/libsepol/src/hashtab.c
+++ b/libsepol/src/hashtab.c
@@ -32,6 +32,7 @@
 #include <sepol/policydb/hashtab.h>
 
 #include "private.h"
+#include "iter_helpers.h"
 
 hashtab_t hashtab_create(unsigned int (*hash_value)(hashtab_t h,
 						    const_hashtab_key_t key),
@@ -257,6 +258,9 @@ void hashtab_hash_eval(hashtab_t h, const char *tag)
 	size_t chain_len, slots_used, max_chain_len, chain2_len_sum;
 	hashtab_ptr_t cur;
 
+	if (!h)
+		return;
+
 	slots_used = 0;
 	max_chain_len = 0;
 	chain2_len_sum = 0;
@@ -280,3 +284,48 @@ void hashtab_hash_eval(hashtab_t h, const char *tag)
 	       tag, h->nel, slots_used, h->size, max_chain_len, chain2_len_sum,
 	       chain2_len_sum ? (float)chain2_len_sum / slots_used : 0);
 }
+
+static void hashtab_iter_advance(hashtab_iter_t *iter)
+{
+	if (!iter->table || iter->bucket >= iter->table->size)
+		return;
+	if (iter->curr && iter->curr->next) {
+		iter->curr = iter->curr->next;
+		return;
+	}
+	iter->curr = NULL;
+	do {
+		iter->bucket++;
+	} while (iter->bucket < iter->table->size &&
+		 (iter->curr = iter->table->htable[iter->bucket]) == NULL);
+}
+
+void hashtab_iter_init(hashtab_t table, hashtab_iter_t *iter)
+{
+	if (!iter)
+		return;
+	memset(iter, 0, sizeof(hashtab_iter_t));
+	if (!table)
+		return;
+	iter->table = table;
+	iter->curr = table->size > 0 ? table->htable[0] : NULL;
+	if (!iter->curr)
+		hashtab_iter_advance(iter);
+}
+
+void hashtab_iter_next(hashtab_iter_t *iter, hashtab_key_t *key,
+		       hashtab_datum_t *datum)
+{
+	if (!iter || !key || !datum)
+		return;
+
+	hashtab_node_t *node = iter->curr;
+	hashtab_iter_advance(iter);
+	if (node) {
+		*key = node->key;
+		*datum = node->datum;
+	} else {
+		*key = NULL;
+		*datum = NULL;
+	}
+}
diff --git a/libsepol/src/iter_helpers.h b/libsepol/src/iter_helpers.h
new file mode 100644
index 00000000..76078511
--- /dev/null
+++ b/libsepol/src/iter_helpers.h
@@ -0,0 +1,81 @@
+#ifndef _SEPOL_ITER_HELPERS_H_
+#define _SEPOL_ITER_HELPERS_H_
+
+/*
+ * Internal helpers shared by the public iterator and record code. Not
+ * installed: none of these are part of the libsepol API.
+ */
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/hashtab.h>
+
+struct hashtab_iter {
+	hashtab_t table;
+	hashtab_node_t *curr;
+	unsigned int bucket;
+};
+typedef struct hashtab_iter hashtab_iter_t;
+
+/*
+ * The iterator caches a bucket index and a node pointer, so the table
+ * must not be mutated while it is live: hashtab_remove() frees the node
+ * it may be pointing at, and a resize inside hashtab_insert() relinks
+ * every chain under it. Passing a NULL table is allowed and yields an
+ * iterator that is immediately exhausted.
+ */
+extern void hashtab_iter_init(hashtab_t table, hashtab_iter_t *iter);
+/*
+   Advances to the next item in hashtab, sets both pointers to NULL if no items
+   are left
+ */
+extern void hashtab_iter_next(hashtab_iter_t *iter, hashtab_key_t *key,
+			      hashtab_datum_t *datum);
+
+extern int string_list_contains(char **const list, uint32_t num,
+				const char *string);
+extern int string_list_add(sepol_handle_t *handle, char ***list, uint32_t *num,
+			   const char *string);
+/*
+ * Like string_list_add(), but a no-op success (STATUS_SUCCESS without
+ * modifying the list) if string already appears in the list.
+ */
+extern int string_list_add_unique(sepol_handle_t *handle, char ***list,
+				  uint32_t *num, const char *string);
+extern int string_list_del(char **list, uint32_t *num, const char *string);
+/*
+ * Shallow copy: allocates a new array of `num` pointers, but the
+ * pointers themselves alias the source list's strings rather than being
+ * duplicated. The caller frees the returned array with free(); it must
+ * not free the individual elements.
+ *
+ * The copy is therefore only valid for as long as the source list owns
+ * those strings. Anything that frees an element of the source -
+ * string_list_del(), or destroying the record that holds it -
+ * invalidates the corresponding entry here. Callers handing this array
+ * to a public getter must document the same borrowed lifetime.
+ */
+extern int string_list_scopy(sepol_handle_t *handle, char **list, uint32_t num,
+			     const char ***copy, uint32_t *num_copy);
+
+/*
+ * Resumable version of ebitmap_for_each_positive_bit(): advances the node
+ * and bit position to the next set bit at or after the current bit
+ * (exclusive of highbit), returning 1 if one was found or 0 if the walk
+ * is exhausted. Used by stateful iterators that need to pause/resume the
+ * walk across calls rather than consuming the whole bitmap in one loop.
+ */
+static inline int ebitmap_find_next_set_bit(ebitmap_node_t **n, uint32_t *bit,
+					    uint32_t highbit)
+{
+	while (*bit < highbit) {
+		if (ebitmap_node_get_bit(*n, *bit))
+			return 1;
+		*bit = ebitmap_next(n, *bit);
+	}
+	return 0;
+}
+
+#endif
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index 111be23a..8596c2dc 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -112,6 +112,70 @@ extern size_t put_entry(const void *ptr, size_t size, size_t n,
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
+ * The public API reports a symbol kind whose arrays are missing as
+ * empty: *_count() 0, *_exists() "not present", *_iter_create() an empty
+ * iterator, *_query() and *_query_by_value() NULL with success, and
+ * *_value_to_name() an error. policydb_sym_unindexed() is the one test
+ * for this; it checks every array of the kind, so all functions for one
+ * kind agree. Code that needs another kind's names (a user's roles, a
+ * role's types) checks that kind where it uses it.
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
+/* Generate a sepol_*_value_to_name() for symbol kind `sym`. */
+#define DEFINE_VALUE_TO_NAME(fn, desc, sym)                              \
+	int fn(sepol_handle_t *handle, const sepol_policydb_t *p,        \
+	       uint32_t value, const char **name)                        \
+	{                                                                \
+		if (!name)                                               \
+			return STATUS_ERR;                               \
+		*name = NULL;                                            \
+		if (!p)                                                  \
+			return STATUS_ERR;                               \
+		if (value < 1 || value > p->p.symtab[sym].nprim) {       \
+			ERR(handle, "invalid " desc " value %u", value); \
+			return STATUS_ERR;                               \
+		}                                                        \
+		if (policydb_sym_unindexed(&p->p, sym)) {                \
+			ERR(handle,                                      \
+			    "policy " desc " name index is not built");  \
+			return STATUS_ERR;                               \
+		}                                                        \
+		*name = p->p.sym_val_to_name[sym][value - 1];            \
+		return STATUS_SUCCESS;                                   \
+	}
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/src/util.c b/libsepol/src/util.c
index 52faeaa6..a80f96ad 100644
--- a/libsepol/src/util.c
+++ b/libsepol/src/util.c
@@ -27,7 +27,10 @@
 #include <sepol/policydb/flask_types.h>
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/util.h>
+#include <string.h>
 
+#include "debug.h"
+#include "iter_helpers.h"
 #include "private.h"
 
 struct val_to_name {
@@ -87,14 +90,28 @@ char *sepol_av_to_string(const policydb_t *policydbp,
 			 sepol_access_vector_t av)
 {
 	struct val_to_name v;
-	const class_datum_t *cladatum =
-		policydbp->class_val_to_struct[tclass - 1];
+	const class_datum_t *cladatum;
 	uint32_t i;
 	int rc;
 	char *buffer = NULL, *p;
 	int len;
 	size_t remaining, size = 64;
 
+	if (!policydbp || tclass < 1 || tclass > policydbp->p_classes.nprim)
+		return NULL;
+	/*
+	 * nprim is set as soon as the classes block has been read, but
+	 * class_val_to_struct is not built until policydb_index_classes()
+	 * runs much later in policydb_read() - and a read that fails in
+	 * between returns without clearing nprim. Passing the bounds check
+	 * above therefore does not imply the reverse-lookup array exists.
+	 */
+	if (policydb_sym_unindexed(policydbp, SYM_CLASSES))
+		return NULL;
+	cladatum = policydbp->class_val_to_struct[tclass - 1];
+	if (!cladatum)
+		return NULL;
+
 retry:
 	if (__builtin_mul_overflow(size, 2, &size))
 		goto err;
@@ -332,3 +349,100 @@ exit:
 	va_end(ap);
 	return items;
 }
+
+int string_list_contains(char **const list, uint32_t num, const char *string)
+{
+	if (!list || !string)
+		return 0;
+	for (uint32_t i = 0; i < num; i++) {
+		if (!strcmp(list[i], string))
+			return 1;
+	}
+	return 0;
+}
+
+int string_list_add(sepol_handle_t *handle, char ***list, uint32_t *num,
+		    const char *string)
+{
+	if (!list || !num || !string)
+		return STATUS_ERR;
+	if (*num == UINT32_MAX)
+		goto omem;
+	char **tmp = reallocarray(*list, *num + 1, sizeof(char *));
+	if (!tmp)
+		goto omem;
+	*list = tmp;
+
+	(*list)[*num] = strdup(string);
+	if (!(*list)[*num])
+		goto omem;
+	(*num)++;
+
+	return STATUS_SUCCESS;
+
+omem:
+	ERR(handle, "out of memory");
+	/* tmp is assigned to list, no separate free needed */
+	return STATUS_ERR;
+}
+
+int string_list_add_unique(sepol_handle_t *handle, char ***list, uint32_t *num,
+			   const char *string)
+{
+	if (!list || !num || !string)
+		return STATUS_ERR;
+	if (string_list_contains(*list, *num, string))
+		return STATUS_SUCCESS;
+	return string_list_add(handle, list, num, string);
+}
+
+int string_list_del(char **list, uint32_t *num, const char *string)
+{
+	if (!num || !string)
+		return STATUS_ERR;
+	if (!list)
+		return (*num == 0) ? STATUS_SUCCESS : STATUS_ERR;
+
+	for (uint32_t i = 0; i < *num;) {
+		if (!strcmp(list[i], string)) {
+			free(list[i]);
+			(*num)--;
+			if (i < *num)
+				list[i] = list[*num];
+		} else {
+			i++;
+		}
+	}
+	return STATUS_SUCCESS;
+}
+
+/* shallow copy, does not copy strings in the list */
+int string_list_scopy(sepol_handle_t *handle, char **list, uint32_t num,
+		      const char ***copy, uint32_t *num_copy)
+{
+	if (!copy || !num_copy)
+		return STATUS_ERR;
+
+	*copy = NULL;
+	*num_copy = 0;
+
+	if (num == 0)
+		return STATUS_SUCCESS;
+
+	if (!list)
+		return STATUS_ERR;
+
+	const char **tmp = calloc(num, sizeof(char *));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+
+	for (uint32_t i = 0; i < num; i++)
+		tmp[i] = list[i];
+
+	*copy = tmp;
+	*num_copy = num;
+
+	return STATUS_SUCCESS;
+}
-- 
2.56.1

