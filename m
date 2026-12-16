Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461724;
	b=uIZ5sqyZoOU7ccF01qdX8OutZ9Dh7VJao7gEqr1uTskxK0pxD5Pi10Q9FJIwjK5whIEq
	 zRo9l5uESCefqTmtM0KDsbM/EvEQ1lRbrWKq+YvuipGZTTSRWq0uUE5ECauD2rP1XvrLR
	 RVIpFLkqmCQicrqRx71leIt3yCtjS4utoiqnA5c9DoiVJphObNHRU4jsawK21yBX7kGGk
	 MGEHmizPREewL4pwpzqSqqbAB9FaFHrJJjb+1mqMYRyGi07cpFoQsCU6t2mWX641ItcR4
	 aVHubqF8yZGEClaeISCuOkY0GwOP/xvk+qiSUJwwfDin7W1tc8lW11DKGDl/8AbiG1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461724;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=8cSiIMV8wzSLxTJ2IsY6ZtYhSF+Kv4SncD9eHL2ruLI=;
	b=qX3P3hePfgxRNUo5qoWqJppd7MyMriZXn0tMjmpUqq25bSrTeTGPgSll3ykDbynTTcKR
	 UU2hGYf8b+1N6KYOE46StL3HLFZB6hPIAi1fxUaDAKPoaAS+xTokoUTQzOIog3qN3NE/X
	 Qy9jFwRZgWzQ0/kEzEtVgGGkeZFNblQGCYS1O6UXFnxllym3P7aBrYgqAlX0UpsdOTmhT
	 w8SFfc0ydubg1/MLnwXZZY02eee1GxlvLDaygORnENY4gbOWBPaIjHR2XXo2fI2JOtwKT
	 P5A6QnKtl6k8CEn1o326rTiXN6BUGRwNQxt5+mW6p4DqfD/a/ZMmlVobhR9QA06vl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fYblcfOs;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12A5606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fYblcfOs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461722;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8cSiIMV8wzSLxTJ2IsY6ZtYhSF+Kv4SncD9eHL2ruLI=;
	b=fYblcfOsDbHke33ysP71H2RRvK1cN9KE0x9QOIFkleADZG880UbT1fo6yXChZZr2wtMhso
	W7KMPAn2ZUM7x+OCIimKXDDCHmm0hmNzeA7RP9AWdlK/p4XS64EV8nDxmTkQ9NLYxXtgva
	Ra8B2TK/xP7I4nwrDhQbRVpHBSs3HGU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-282-5t8HDvVjNVqWFebZ7_N1Yg-1; Wed,
 16 Dec 2026 22:55:20 +0000
X-MC-Unique: 5t8HDvVjNVqWFebZ7_N1Yg-1
X-Mimecast-MFC-AGG-ID: 5t8HDvVjNVqWFebZ7_N1Yg_1797461719
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8AF05195609E
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:19 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id DFB7F1956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:18 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 01/17] libsepol: add internal hashtab iterator and string list helpers
Date: Wed, 16 Dec 2026 23:54:59 +0100
Message-ID: <20261216225515.837661-2-jjanasek@redhat.com>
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

  - DEFINE_VALUE_TO_NAME() in private.h, which generates the
    sepol_*_value_to_name() functions. The comment on
    policydb_sym_unindexed() now also says how the public API reports a
    symbol kind whose index is not built, so that count, exists, query
    and iterate for a kind always agree on such a policydb. A value in range that no
    symbol uses is an error, not success with a NULL name:
    policydb_validate() accepts such gaps, and checkpolicy leaves one
    in every kernel policy for each role attribute.

Nothing else here has a caller until the commits that follow.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/src/hashtab.c      |  46 +++++++++++++++++
 libsepol/src/iter_helpers.h |  83 ++++++++++++++++++++++++++++++
 libsepol/src/private.h      |  37 +++++++++++--
 libsepol/src/util.c         | 100 ++++++++++++++++++++++++++++++++++++
 4 files changed, 263 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/src/iter_helpers.h

diff --git a/libsepol/src/hashtab.c b/libsepol/src/hashtab.c
index 663706fd..ad8b63fe 100644
--- a/libsepol/src/hashtab.c
+++ b/libsepol/src/hashtab.c
@@ -32,6 +32,7 @@
 #include <sepol/policydb/hashtab.h>
 
 #include "private.h"
+#include "iter_helpers.h"
 
 hashtab_t hashtab_create(unsigned int (*hash_value)(hashtab_t h,
 						    const_hashtab_key_t key),
@@ -280,3 +281,48 @@ void hashtab_hash_eval(hashtab_t h, const char *tag)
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
index 00000000..1bc798ca
--- /dev/null
+++ b/libsepol/src/iter_helpers.h
@@ -0,0 +1,83 @@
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
+/* Remove every entry equal to `string`, moving the last entry into each
+ * freed slot, so the order of the list changes. */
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
index bd4c22a9..627b04ae 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -123,9 +123,13 @@ extern int str_read(char **strp, struct policy_file *fp, size_t len);
  * only the user ones, and a failed read can leave some missing. Checking
  * a value against nprim is not enough to make indexing them safe.
  *
- * policydb_sym_unindexed() tells whether the arrays of a symbol kind are
- * missing; it checks every array of the kind. Code that needs another
- * kind's names (a user's roles) checks that kind where it uses it.
+ * The public API reports a symbol kind whose arrays are missing as
+ * empty: *_count() 0, *_exists() "not present", *_iter_create() an empty
+ * iterator, *_query() and *_query_by_value() NULL with success, and
+ * *_value_to_name() an error. policydb_sym_unindexed() is the one test
+ * for this; it checks every array of the kind, so all functions for one
+ * kind agree. Code that needs another kind's names (a user's roles, a
+ * role's types) checks that kind where it uses it.
  */
 static inline int policydb_sym_unindexed(const policydb_t *p, unsigned int sym)
 {
@@ -149,6 +153,33 @@ static inline int policydb_sym_unindexed(const policydb_t *p, unsigned int sym)
 	}
 }
 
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
+		if (!*name) {                                            \
+			ERR(handle, "no " desc " has value %u", value);  \
+			return STATUS_ERR;                               \
+		}                                                        \
+		return STATUS_SUCCESS;                                   \
+	}
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/src/util.c b/libsepol/src/util.c
index e4acf1d8..a80f96ad 100644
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
@@ -346,3 +349,100 @@ exit:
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

