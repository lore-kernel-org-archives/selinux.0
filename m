Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115842;
	b=v6yY1d4RFTcOi1BDZGLzBKxnjaGRC46YqMTNPk+XxcnuQBrcmF3TrUbgJ8sVCwnoo1AD
	 cCoXKLOvoyq+jmhxAHurqqYFaN33NROZ+ihPwlUKQkerzMX8DRmut+S3On2oq7T1f+ifR
	 ikfYPWSe0ZrOikyt1y1FzHAscaXSwFOql4yC/D24oYC4EaqURgXjLld82vBHkRsQgvQrg
	 eXhgJsIfBMhKl7HgnSiF0cMeMOMXxw0QvITwSXLIAw+6xDLdafMWl31ur++4HVYh5HcfE
	 2BxEhsZ7i4KePRm7x2lwTe241pdK0y8x4dRuwc5tu1NXjAfESWwFWX2tuYd7sOHAoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115842;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Mztr1sxtMsduFDf32z5A06j5TpzhJ6DV5GVM76bqtwY=;
	b=mn3GBfvFwH1UPJZXC16GYWXhVuE5Ro8kjCK5zRJlDuioLHXXdxTqe9VDzbRR2jw5Ogyo
	 3oT+/O35Qb3JKFwVB6E2wYWgpK9uHQT/1tCjpZ6Bt6+Ip3MGXfMS9cHdhmOZ4Rw7xiRns
	 +KUIBAJukXu212mIy1aH3in6QQQjZM5j+1mx9E0dVkMYQFjb6eS8NJ7WI9xGdQBh5GQMq
	 rmPEkzQX6nSLwLZWOuFTI6eWUp5DglaaqI0Ry0zli4hcGOj0Sly/mfSM9OWU1Tc7uhnnA
	 P7mRPFN91OmE/MSgLUZg839Tw+24KmVAl9NLLtTYMfCmsvBAprFugiC94q+EdOiOPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="U5N/9We4";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AD0606A331
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AD0606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U5N/9We4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796115842;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mztr1sxtMsduFDf32z5A06j5TpzhJ6DV5GVM76bqtwY=;
	b=U5N/9We4e5Ddql4V7hpzO1HBvimRXlh+Bnaic0P3DYk2A225TdBa5fVwWqLYfUNeZ2nVOf
	RRcPNKxusz82sIJ6xSnbdTEaEDNY+bipqEtW+Ox4nS32cRwLHdMR+x/qhtcxGFcCtdDG3+
	jgmm6Vy2kzC5nDjCMvIN9GGCoaYWBlA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-620-SQhA6amXPY6t3RvpBnSXpQ-1; Tue,
 1 Dec 2026 09:03:59 +0000
X-MC-Unique: SQhA6amXPY6t3RvpBnSXpQ-1
X-Mimecast-MFC-AGG-ID: SQhA6amXPY6t3RvpBnSXpQ_1796115838
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1429C180ACDE
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:03:58 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5DBE71956064
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:03:57 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v2 01/17] libsepol: add hashtab iterator and string list utilities
Date: Tue,  1 Dec 2026 10:03:38 +0100
Message-ID: <20261201090354.86511-2-jjanasek@redhat.com>
In-Reply-To: <20261201090354.86511-1-jjanasek@redhat.com>
References: <20261201090354.86511-1-jjanasek@redhat.com>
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

Add a generic hashtab_iter for walking any policydb symbol table, used
as the shared backend for the per-symbol public iterators added in
later commits. Add string_list_add_unique() and an ebitmap
find-next-set-bit helper shared by several ebitmap-backed iterators.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/policydb/ebitmap.h |  18 ++++
 libsepol/include/sepol/policydb/hashtab.h |  15 +++
 libsepol/include/sepol/policydb/util.h    |  22 ++++-
 libsepol/src/hashtab.c                    |  48 +++++++++
 libsepol/src/policydb_public.c            |  23 +++++
 libsepol/src/private.h                    |  27 ++++++
 libsepol/src/util.c                       | 113 +++++++++++++++++++++-
 7 files changed, 263 insertions(+), 3 deletions(-)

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
index 124f673e..e641dfac 100644
--- a/libsepol/include/sepol/policydb/hashtab.h
+++ b/libsepol/include/sepol/policydb/hashtab.h
@@ -110,6 +110,21 @@ extern int hashtab_map(hashtab_t h,
 
 extern void hashtab_hash_eval(hashtab_t h, const char *tag);
 
+struct hashtab_iter {
+	hashtab_t table;
+	hashtab_node_t *curr;
+	unsigned int bucket;
+};
+typedef struct hashtab_iter hashtab_iter_t;
+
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
index 03b99a92..6e64247a 100644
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
@@ -43,6 +44,25 @@ char *sepol_extended_perms_to_string(const avtab_extended_perms_t *xperms);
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
+extern int string_list_scopy(sepol_handle_t *handle, char **list, uint32_t num,
+			     const char ***copy, uint32_t *num_copy);
+
+/*
+ * Compare indirect strings (in qsort)
+ */
+extern int strcmp_qsort(const void *str1, const void *str2);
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
diff --git a/libsepol/src/policydb_public.c b/libsepol/src/policydb_public.c
index e45e1a70..e8060448 100644
--- a/libsepol/src/policydb_public.c
+++ b/libsepol/src/policydb_public.c
@@ -1,8 +1,12 @@
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
 
 #include "debug.h"
+#include <sepol/policydb/ebitmap.h>
 #include <sepol/policydb/policydb.h>
 #include "policydb_internal.h"
+#include "sepol/policydb.h"
 
 /* Policy file interfaces. */
 
@@ -130,6 +134,11 @@ int sepol_policydb_set_vers(sepol_policydb_t *sp, unsigned int vers)
 	return 0;
 }
 
+unsigned int sepol_policydb_get_vers(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.policyvers : 0;
+}
+
 int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
 				      unsigned int handle_unknown)
 {
@@ -148,6 +157,11 @@ int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
 	return 0;
 }
 
+unsigned int sepol_policydb_get_handle_unknown(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.handle_unknown : 0;
+}
+
 int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
 				       int target_platform)
 {
@@ -165,6 +179,11 @@ int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
 	return 0;
 }
 
+int sepol_policydb_get_target_platform(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.target_platform : SEPOL_TARGET_SELINUX;
+}
+
 int sepol_policydb_optimize(sepol_policydb_t *p)
 {
 	return policydb_optimize(&p->p);
@@ -194,6 +213,8 @@ int sepol_policydb_to_image(sepol_handle_t *handle, sepol_policydb_t *p,
 
 int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
 {
+	if (!p)
+		return 0;
 	return p->p.mls;
 }
 
@@ -204,6 +225,8 @@ int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
 #define PACKET_CLASS_NAME "packet"
 int sepol_policydb_compat_net(const sepol_policydb_t *p)
 {
+	if (!p)
+		return 0;
 	return (hashtab_search(p->p.p_classes.table, PACKET_CLASS_NAME) ==
 		NULL);
 }
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index 111be23a..050fa36e 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -112,6 +112,33 @@ extern size_t put_entry(const void *ptr, size_t size, size_t n,
 			struct policy_file *fp);
 extern int str_read(char **strp, struct policy_file *fp, size_t len);
 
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
+		if (!p || !name)                                         \
+			return STATUS_ERR;                               \
+                                                                         \
+		if (value < 1 || value > p->p.nprim_field.nprim) {       \
+			ERR(handle, "invalid " desc " value %u", value); \
+			*name = NULL;                                    \
+			return STATUS_ERR;                               \
+		}                                                        \
+                                                                         \
+		*name = p->p.val_to_name_field[value - 1];               \
+		return STATUS_SUCCESS;                                   \
+	}
+
+
+/* Process-global active SID table (services.c); used by sid_table wrappers. */
+sidtab_t *sepol_get_sidtab(void);
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/src/util.c b/libsepol/src/util.c
index 52faeaa6..921614d7 100644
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
@@ -87,14 +89,19 @@ char *sepol_av_to_string(const policydb_t *policydbp,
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
+	cladatum = policydbp->class_val_to_struct[tclass - 1];
+	if (!cladatum)
+		return NULL;
+
 retry:
 	if (__builtin_mul_overflow(size, 2, &size))
 		goto err;
@@ -332,3 +339,105 @@ exit:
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
+
+int strcmp_qsort(const void *str1, const void *str2)
+{
+	return strcmp(*((const char **)str1), *((const char **)str2));
+}
-- 
2.56.1

