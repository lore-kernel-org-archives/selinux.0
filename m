Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997076;
	b=pJ4qPJJYcMcnsnLWJGvw69e+PL2UiaiR0IHbgDINH0OxRu3D/9MgSXDL2/fUp/2ms9Xf
	 C3RwKOaKkpHMnsksHET5OI/jq1Re+B6Tn5jW6WQGyleTW5bx42VpzLDvdAHhypQP2IQWS
	 ZEnOLzo9sj7MZMJUs9KPMBILu7qbuVoipBBEsHt1a2971JvWDqY8DXKjl0LxwQQVtQsCy
	 RnAtm8+AYDq1oE0vPDgPEL3mZfrYTNoevc4tdkrzYIdQoyxcwyP+Jn+U6qDEaEkZwKEfc
	 phYcMAIWGUYnyt7KPtiIPuoyCNF29yp6VuJc0/5wJ88HRI0UN0jfqvJIjSZfpB3ueyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997076;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=MpzcUt/PuCyMkHGhicVEDaz916jubAjxM8vJHNUOHk4=;
	b=rNLqH+QOZeAhqhCp5lAP6WS216v9NByVkyQq65bBZwbUyTDweIeqR5/CN/BoF1uWseQp
	 P0d3bvpB1S/4f/STuB47S+hYetX4p0pYuUdBvz7rAOe9mvodHAr4/uBGZx1nFbr+uI0f7
	 vRLQeKXOLC7iSgmB0QjsEwHFTQhZxlRDh96mNOCvjPy8aF8KXq4OPhkD+jyRtj+QZT5zD
	 /AiPkddexe/aLKDB20kvNuzi3uLRG3a6yKPvbtOiXv9dolvN4ynGW3SrKO+kp4XQRKS8r
	 vdXm5alPGP0BPtCADDyuzqNyaL1cnGFoCTpafsvxjKcnHNCGVuQG7Ujl+s0rhtTOqSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eDDahmil;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826D8606A327
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826D8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eDDahmil
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997075;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MpzcUt/PuCyMkHGhicVEDaz916jubAjxM8vJHNUOHk4=;
	b=eDDahmilQHkQ1HL/vRS40e64mqJWL+zB/Lo2RnNWWGppQnLrCRJwzIDRg6uCe0X0z7s0hC
	+K7QHeVBdzurjwq0z64pX56emQyxMoxpidv79vUKoEUtY558laAAbKg+UEh7PEMlQkmOok
	qIK8BxbTN7LX+7lKlN9he5MqGBL2fL8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-92-BzmNwGxeNXWG962Z73pd7Q-1; Fri,
 11 Dec 2026 13:51:12 +0000
X-MC-Unique: BzmNwGxeNXWG962Z73pd7Q-1
X-Mimecast-MFC-AGG-ID: BzmNwGxeNXWG962Z73pd7Q_1796997071
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9CEE9195608A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:11 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EE08B180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:10 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 01/17] libsepol: add internal hashtab iterator and string list helpers
Date: Fri, 11 Dec 2026 14:50:49 +0100
Message-ID: <20261211135105.905254-2-jjanasek@redhat.com>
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

  - POLICYDB_SYM_INDEXED() / POLICYDB_SYM_UNINDEXED() and
    DEFINE_VALUE_TO_NAME() in private.h, so that every public reader
    applies the same test for "this policydb has no reverse-lookup index
    yet" and reports it the same way, rather than each one open-coding
    its own check.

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
 libsepol/include/sepol/policydb/ebitmap.h |  18 ++++
 libsepol/include/sepol/policydb/hashtab.h |  22 ++++
 libsepol/include/sepol/policydb/util.h    |  29 +++++-
 libsepol/src/hashtab.c                    |  48 +++++++++
 libsepol/src/private.h                    |  83 +++++++++++++++
 libsepol/src/util.c                       | 117 +++++++++++++++++++++-
 6 files changed, 314 insertions(+), 3 deletions(-)

diff --git a/libsepol/include/sepol/policydb/ebitmap.h b/libsepol/include/sepol/policydb/ebitmap.h
index fd1093b0..0da4e706 100644
--- a/libsepol/include/sepol/policydb/ebitmap.h
+++ b/libsepol/include/sepol/policydb/ebitmap.h
@@ -81,6 +81,24 @@ static inline int ebitmap_node_get_bit(const ebitmap_node_t *n,
 	ebitmap_for_each_bit(e, n, bit)          \
 		if (ebitmap_node_get_bit(n, bit))
 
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
 extern int ebitmap_cmp(const ebitmap_t *e1, const ebitmap_t *e2);
 extern int ebitmap_or(ebitmap_t *dst, const ebitmap_t *e1, const ebitmap_t *e2);
 extern int ebitmap_union(ebitmap_t *dst, const ebitmap_t *e1);
diff --git a/libsepol/include/sepol/policydb/hashtab.h b/libsepol/include/sepol/policydb/hashtab.h
index 124f673e..3330f550 100644
--- a/libsepol/include/sepol/policydb/hashtab.h
+++ b/libsepol/include/sepol/policydb/hashtab.h
@@ -110,6 +110,28 @@ extern int hashtab_map(hashtab_t h,
 
 extern void hashtab_hash_eval(hashtab_t h, const char *tag);
 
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
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/include/sepol/policydb/util.h b/libsepol/include/sepol/policydb/util.h
index 03b99a92..0f3a8224 100644
--- a/libsepol/include/sepol/policydb/util.h
+++ b/libsepol/include/sepol/policydb/util.h
@@ -35,7 +35,8 @@ extern char *sepol_av_to_string(const policydb_t *policydbp,
 				sepol_security_class_t tclass,
 				sepol_access_vector_t av);
 
-char *sepol_extended_perms_to_string(const avtab_extended_perms_t *xperms);
+extern char *
+sepol_extended_perms_to_string(const avtab_extended_perms_t *xperms);
 
 /*
  * The tokenize function may be used to
@@ -43,6 +44,32 @@ char *sepol_extended_perms_to_string(const avtab_extended_perms_t *xperms);
  */
 extern int tokenize(const char *line_buf, char delim, int num_args, ...);
 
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
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/src/hashtab.c b/libsepol/src/hashtab.c
index 663706fd..c11a27fe 100644
--- a/libsepol/src/hashtab.c
+++ b/libsepol/src/hashtab.c
@@ -257,6 +257,9 @@ void hashtab_hash_eval(hashtab_t h, const char *tag)
 	size_t chain_len, slots_used, max_chain_len, chain2_len_sum;
 	hashtab_ptr_t cur;
 
+	if (!h)
+		return;
+
 	slots_used = 0;
 	max_chain_len = 0;
 	chain2_len_sum = 0;
@@ -280,3 +283,48 @@ void hashtab_hash_eval(hashtab_t h, const char *tag)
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
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index 111be23a..e10281ce 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -112,6 +112,89 @@ extern size_t put_entry(const void *ptr, size_t size, size_t n,
 			struct policy_file *fp);
 extern int str_read(char **strp, struct policy_file *fp, size_t len);
 
+/*
+ * Unindexed policydbs
+ * ===================
+ * A policydb's reverse-lookup indexes - p->TYPE_val_to_struct and the
+ * p->sym_val_to_name[] arrays - are built by policydb_index_classes() and
+ * policydb_index_others(), which run as part of policydb_read() and of
+ * expand_module(). Between sepol_policydb_create() and that point every one
+ * of those arrays is NULL, while the symtab nprim counters may already be
+ * non-zero: policydb_init() declares object_r, so p_roles.nprim == 1 on a
+ * freshly created policydb.
+ *
+ * Bounds-checking a value against nprim is therefore NOT sufficient to make
+ * indexing a reverse-lookup array safe; the array pointer itself has to be
+ * checked. Introspection APIs report an unindexed policydb as an empty
+ * symbol space, consistently across all of them:
+ *
+ *   *_count()           -> 0, STATUS_SUCCESS
+ *   *_exists()          -> *response = 0, STATUS_SUCCESS ("not present")
+ *   *_iter_create()     -> an empty iterator (get_count() 0, next() NULL)
+ *   *_query_by_value()  -> *response = NULL, STATUS_SUCCESS ("not found")
+ *   *_query()           -> *response = NULL, STATUS_SUCCESS ("not found")
+ *   *_value_to_name()   -> *name = NULL, STATUS_ERR (as for an invalid value)
+ *
+ * so a caller can never be told a symbol exists, or obtain a non-zero count
+ * for it, and then be unable to retrieve it. Note *_exists() answers "not
+ * present" even though the symbol may be in the hashtab - object_r is, on a
+ * freshly created policydb - precisely to keep that guarantee.
+ *
+ * Note that a NULL reverse-lookup array is only evidence of an unindexed
+ * policydb when the symbol table claims entries: policydb_index_others()
+ * allocates these arrays with nprim elements, so a legitimately indexed
+ * but empty symbol table can have a NULL array too. The two predicates
+ * below keep that distinction.
+ */
+
+/* True when the index exists and has at least one slot to look at. */
+#define POLICYDB_SYM_INDEXED(p, nprim_field, index_field) \
+	((p)->index_field != NULL && (p)->nprim_field.nprim > 0)
+
+/*
+ * True when the index is missing although the symbol table claims
+ * entries - i.e. genuinely unindexed, as opposed to indexed-but-empty.
+ */
+#define POLICYDB_SYM_UNINDEXED(p, nprim_field, index_field) \
+	((p)->index_field == NULL && (p)->nprim_field.nprim > 0)
+
+/*
+ * Generate a sepol_*_value_to_name() implementation: bounds-check "value"
+ * against p->p.NPRIM_FIELD.nprim and index p->p.VAL_TO_NAME_FIELD[value - 1].
+ * All sepol_*_value_to_name() functions share this exact shape, differing
+ * only in which symbol table / reverse-lookup array they use.
+ */
+#define DEFINE_VALUE_TO_NAME(fn, desc, nprim_field, val_to_name_field)   \
+	int fn(sepol_handle_t *handle, const sepol_policydb_t *p,        \
+	       uint32_t value, const char **name)                        \
+	{                                                                \
+		if (!name)                                               \
+			return STATUS_ERR;                               \
+                                                                         \
+		if (!p) {                                                \
+			*name = NULL;                                    \
+			return STATUS_ERR;                               \
+		}                                                        \
+                                                                         \
+		if (value < 1 || value > p->p.nprim_field.nprim) {       \
+			ERR(handle, "invalid " desc " value %u", value); \
+			*name = NULL;                                    \
+			return STATUS_ERR;                               \
+		}                                                        \
+                                                                         \
+		/* See "Unindexed policydbs" above. */                   \
+		if (POLICYDB_SYM_UNINDEXED(&p->p, nprim_field,           \
+					   val_to_name_field)) {         \
+			ERR(handle,                                      \
+			    "policy " desc " name index is not built");  \
+			*name = NULL;                                    \
+			return STATUS_ERR;                               \
+		}                                                        \
+                                                                         \
+		*name = p->p.val_to_name_field[value - 1];               \
+		return STATUS_SUCCESS;                                   \
+	}
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/src/util.c b/libsepol/src/util.c
index 52faeaa6..cb1fbd0b 100644
--- a/libsepol/src/util.c
+++ b/libsepol/src/util.c
@@ -27,7 +27,9 @@
 #include <sepol/policydb/flask_types.h>
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/util.h>
+#include <string.h>
 
+#include "debug.h"
 #include "private.h"
 
 struct val_to_name {
@@ -87,14 +89,28 @@ char *sepol_av_to_string(const policydb_t *policydbp,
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
+	if (POLICYDB_SYM_UNINDEXED(policydbp, p_classes, class_val_to_struct))
+		return NULL;
+	cladatum = policydbp->class_val_to_struct[tclass - 1];
+	if (!cladatum)
+		return NULL;
+
 retry:
 	if (__builtin_mul_overflow(size, 2, &size))
 		goto err;
@@ -332,3 +348,100 @@ exit:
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

