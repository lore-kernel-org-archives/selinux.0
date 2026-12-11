Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997078;
	b=AMmvFUKaZu4wJRgpqfRFbrD4uLPOhMNru4dI+WrXo96QaHNnwXYxyJ3Kf57WVu1rxYvC
	 FO22dy2P+18DKnOE3T2Vd936b/AvMVI7J6Co0xFEwk+TJNpXjynQCaWiK4H2tYp5dgUNA
	 aB+CO11+ozFOz054cjtE2Je/2UvHvYJK+ynhtHs5IyfJdC+WCJAiMOdMVLWeNymXv1uPZ
	 u/GOXzwArsE70GtNP9YIMty7er9U2GsEc2pkBP1VSVyhM1D+fQd/Zn8rkGSuRzQKnFjLc
	 R/1fD+B+596nfJAjJLivPH5eZy0TH9r9FuPo2A02cLXSy5wq0yqA+LPALo4tKuGGXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997078;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=fvxpbqdPW4oWBWC0c4lEyE+Turc/xkMXUsaLmrdFiu0=;
	b=1IJlWxEW0YnZWRYYMX5t1vbrIexCEKCKg1N8h1ILP6h7b9i+NG4TE2/EHpjPV2gjgyqz
	 DdriZc7Kk4+yV8TxUnRv1V2RE/4pFkKYMD0CesatRZ4WP/L5rgUpxLGRUzTKc9tNlhq7J
	 HYcrJpPoFoMaUrgu3nPrOJ8giAjSA7n+C/idx/eUTtIOAzDRYO1rYPzlCFQhxAKdLXTx6
	 gb/rhVbUqAPG01ySemgqeISOrtZNsMhFlO7wYPmKsJ0ju1+ygpEQMhpUTtZCa673jwNE3
	 XYoZgaNHRRlqK/x4L/hQ+B1kwwNL/THzlqvFJ1CuaXOAeTgzK1E1L/4iZYrA6vZBnzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SsFr8SyI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69BC7606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69BC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SsFr8SyI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fvxpbqdPW4oWBWC0c4lEyE+Turc/xkMXUsaLmrdFiu0=;
	b=SsFr8SyItdzZdEBYOAV7Z65m35gDstgn6xu8CDPFbsoZwDzpDw41yEgfE6SMoWyptlbkAz
	D0tlAMfYWxo7g6SB+/eYNk3oGsAygQLz0NjLimD2vpohdEiv0eE1EFCP2QQis6tNI3/JnA
	dlUt9PRMeePRBSiQSJb/GY+ezFVjy8s=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-168-LrB2p2SrMtK_Se-PcED_Ew-1; Fri,
 11 Dec 2026 13:51:14 +0000
X-MC-Unique: LrB2p2SrMtK_Se-PcED_Ew-1
X-Mimecast-MFC-AGG-ID: LrB2p2SrMtK_Se-PcED_Ew_1796997073
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6651B1956046
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:13 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B6CB9180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:12 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 02/17] libsepol: add MLS, category set, and common permission iterators
Date: Fri, 11 Dec 2026 14:50:50 +0100
Message-ID: <20261211135105.905254-3-jjanasek@redhat.com>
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

Add sepol_cat_set_iter for iterating an ebitmap-backed category set
without exposing struct ebitmap, together with
sepol_cat_set_iter_destroy()/_get_count()/_next().

Add sepol_sens_iter and sepol_cat_iter for MLS sensitivities and
categories, plus sepol_sens_value_to_name()/sepol_cat_value_to_name()
for resolving a 1-based value. sepol_sens_iter_get_level_cat() bridges
the two: it produces a sepol_cat_set_iter over the category set of the
level the sensitivity iterator currently sits on.

Add sepol_common_iter and sepol_common_value_to_name() for the common
permission sets shared across classes, and sepol_common_perm_iter, a
second iterator that walks the permissions of one common.

All three creators report an unindexed policydb as an empty symbol
space, matching the contract in private.h and the behaviour of the
matching *_value_to_name() functions, so that iterating and resolving
do not disagree about whether a symbol is there.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/cat_set.h     |  57 ++++++++
 libsepol/include/sepol/common_perm.h |  84 ++++++++++++
 libsepol/include/sepol/mls_iter.h    | 115 ++++++++++++++++
 libsepol/src/cat_set.c               |  78 +++++++++++
 libsepol/src/cat_set_internal.h      |  10 ++
 libsepol/src/common_perm.c           | 188 ++++++++++++++++++++++++++
 libsepol/src/mls_iter.c              | 193 +++++++++++++++++++++++++++
 7 files changed, 725 insertions(+)
 create mode 100644 libsepol/include/sepol/cat_set.h
 create mode 100644 libsepol/include/sepol/common_perm.h
 create mode 100644 libsepol/include/sepol/mls_iter.h
 create mode 100644 libsepol/src/cat_set.c
 create mode 100644 libsepol/src/cat_set_internal.h
 create mode 100644 libsepol/src/common_perm.c
 create mode 100644 libsepol/src/mls_iter.c

diff --git a/libsepol/include/sepol/cat_set.h b/libsepol/include/sepol/cat_set.h
new file mode 100644
index 00000000..24a45cd0
--- /dev/null
+++ b/libsepol/include/sepol/cat_set.h
@@ -0,0 +1,57 @@
+#ifndef _SEPOL_CAT_SET_H_
+#define _SEPOL_CAT_SET_H_
+
+#include <sepol/handle.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ * Category set iterators are not created directly. Obtain instances from
+ * MLS-related APIs such as sepol_sens_iter_get_level_cat(),
+ * sepol_isid_iter_get_mls_range_low_cat(), etc.
+ *
+ * Ownership: every function that hands out a sepol_cat_set_iter_t **
+ * (throughout ocontext.h, mls_iter.h, range_trans.h, and users.h) heap
+ * allocates a new, caller-owned iterator whenever it returns 0 with a
+ * non-NULL *cat_iter. The caller must call sepol_cat_set_iter_destroy()
+ * on it exactly once when done. This applies even when the
+ * underlying category set is empty: *cat_iter is only left NULL on
+ * success when the *outer* iterator argument (e.g. the sepol_isid_iter_t)
+ * is itself NULL or already exhausted, not merely because the category
+ * set has no members -- an empty set still yields a real iterator whose
+ * first sepol_cat_set_iter_next() call sets *has_next to 0.
+ *
+ * Lifetime: the iterator walks the policydb's own category bitmap in
+ * place rather than copying it, so it is valid only for as long as the
+ * policydb it came from. Destroy it, or finish with it, before freeing
+ * that policydb; calling sepol_cat_set_iter_next() afterwards reads
+ * freed memory. The iterator does, however, keep no reference to the
+ * outer iterator it was obtained from: that one may be advanced to the
+ * next item or destroyed while this one is still in use.
+ *
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a category was produced (*cat_value is the 1-based category value), or
+ * 0 when the iterator is exhausted. *cat_value is additionally set to 0
+ * on exhaustion, which is never a valid category value, so either signal
+ * may be tested. Returns non-zero on error.
+ */
+typedef struct sepol_cat_set_iter sepol_cat_set_iter_t;
+
+extern int sepol_cat_set_iter_next(sepol_handle_t *handle,
+				   sepol_cat_set_iter_t *iter,
+				   uint32_t *cat_value, int *has_next);
+
+extern void sepol_cat_set_iter_destroy(sepol_cat_set_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_cat_set_iter_get_count(const sepol_cat_set_iter_t *iter);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/common_perm.h b/libsepol/include/sepol/common_perm.h
new file mode 100644
index 00000000..dc1a6c15
--- /dev/null
+++ b/libsepol/include/sepol/common_perm.h
@@ -0,0 +1,84 @@
+#ifndef _SEPOL_COMMON_PERM_H_
+#define _SEPOL_COMMON_PERM_H_
+
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+typedef struct sepol_common_iter sepol_common_iter_t;
+
+/*
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal symbol table) and may change between library versions or
+ * policydb loads; callers must not rely on it matching declaration order
+ * or being stable across calls.
+ */
+extern int sepol_common_iter_create(sepol_handle_t *handle,
+				    const sepol_policydb_t *p,
+				    sepol_common_iter_t **iter);
+
+extern void sepol_common_iter_destroy(sepol_common_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_common_iter_get_count(const sepol_common_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a common was produced (*name is borrowed from the policydb; *value is
+ * 1-based), or 0 when the iterator is exhausted, in which case *name is
+ * set to NULL and *value to 0. Returns non-zero on error.
+ */
+extern int sepol_common_iter_next(sepol_handle_t *handle,
+				  sepol_common_iter_t *iter, const char **name,
+				  uint32_t *value, int *has_next);
+
+typedef struct sepol_common_perm_iter sepol_common_perm_iter_t;
+
+/*
+ * Create an iterator over the permissions of one common, identified by
+ * its 1-based value as reported by sepol_common_iter_next(). Returns
+ * non-zero if `common_value` does not name a common in `p`.
+ *
+ * The caller owns the returned iterator and must release it with
+ * sepol_common_perm_iter_destroy().
+ */
+extern int sepol_common_perm_iter_create(sepol_handle_t *handle,
+					 const sepol_policydb_t *p,
+					 uint32_t common_value,
+					 sepol_common_perm_iter_t **iter);
+
+extern void sepol_common_perm_iter_destroy(sepol_common_perm_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_common_perm_iter_get_count(const sepol_common_perm_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a permission was produced (*perm_name is borrowed from the policydb;
+ * *value is the 1-based permission value), or 0 when the iterator is
+ * exhausted, in which case *perm_name is set to NULL and *value to 0.
+ * Returns non-zero on error.
+ */
+extern int sepol_common_perm_iter_next(sepol_handle_t *handle,
+				       sepol_common_perm_iter_t *iter,
+				       const char **perm_name, uint32_t *value,
+				       int *has_next);
+
+/* Resolve a common permission set value to its name.
+ * Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_common_value_to_name(sepol_handle_t *handle,
+				      const sepol_policydb_t *p, uint32_t value,
+				      const char **name);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/mls_iter.h b/libsepol/include/sepol/mls_iter.h
new file mode 100644
index 00000000..e49e1294
--- /dev/null
+++ b/libsepol/include/sepol/mls_iter.h
@@ -0,0 +1,115 @@
+#ifndef _SEPOL_MLS_ITER_H_
+#define _SEPOL_MLS_ITER_H_
+
+#include <sepol/cat_set.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ * NOTE on sepol_cat_set_iter_t **cat_iter parameters below: see the
+ * ownership contract documented in cat_set.h. On success the callee sets
+ * *cat_iter to a new, caller-owned iterator that must be freed with
+ * sepol_cat_set_iter_destroy(), except that it sets it to NULL when there is
+ * no category set to walk, such as before the first _next() call or once the
+ * iterator is exhausted.
+ */
+
+/* Category iterator */
+
+typedef struct sepol_cat_iter sepol_cat_iter_t;
+
+/*
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal symbol table) and may change between library versions or
+ * policydb loads; callers must not rely on it matching declaration order
+ * or being stable across calls.
+ */
+extern int sepol_cat_iter_create(sepol_handle_t *handle,
+				 const sepol_policydb_t *p,
+				 sepol_cat_iter_t **iter);
+
+extern void sepol_cat_iter_destroy(sepol_cat_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_cat_iter_get_count(const sepol_cat_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a category was produced (*name is borrowed from the policydb; *value is
+ * 1-based; *isalias is non-zero when this entry is an alias rather than
+ * the category's primary name), or 0 when the iterator is exhausted, in
+ * which case *name is set to NULL and *value and *isalias to 0. Returns
+ * non-zero on error.
+ */
+extern int sepol_cat_iter_next(sepol_handle_t *handle, sepol_cat_iter_t *iter,
+			       const char **name, uint32_t *value, int *isalias,
+			       int *has_next);
+
+/* Sensitivity iterator */
+
+typedef struct sepol_sens_iter sepol_sens_iter_t;
+
+/*
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal symbol table) and may change between library versions or
+ * policydb loads; callers must not rely on it matching declaration order
+ * or being stable across calls.
+ */
+extern int sepol_sens_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_sens_iter_t **iter);
+
+extern void sepol_sens_iter_destroy(sepol_sens_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_sens_iter_get_count(const sepol_sens_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a sensitivity was produced (*name is borrowed from the policydb;
+ * *sens_value is 1-based; *isalias is non-zero when this entry is an
+ * alias rather than the sensitivity's primary name), or 0 when the
+ * iterator is exhausted, in which case *name is set to NULL and
+ * *sens_value and *isalias to 0. Returns non-zero on error.
+ */
+extern int sepol_sens_iter_next(sepol_handle_t *handle, sepol_sens_iter_t *iter,
+				const char **name, uint32_t *sens_value,
+				int *isalias, int *has_next);
+
+/*
+ * Create an iterator over the categories of the level belonging to the
+ * sensitivity the parent iterator last produced. Call only after a
+ * sepol_sens_iter_next() that set *has_next to 1.
+ *
+ * The caller owns the returned iterator and must release it with
+ * sepol_cat_set_iter_destroy(). It borrows from the policydb, not from
+ * `iter`: see the lifetime rules in <sepol/cat_set.h>, which apply
+ * here in full. Returns non-zero on error.
+ */
+extern int sepol_sens_iter_get_level_cat(sepol_handle_t *handle,
+					 const sepol_sens_iter_t *iter,
+					 sepol_cat_set_iter_t **cat_iter);
+
+/* Resolve a category value to its name.  Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_cat_value_to_name(sepol_handle_t *handle,
+				   const sepol_policydb_t *p, uint32_t value,
+				   const char **name);
+
+/* Resolve a sensitivity value to its name.  Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_sens_value_to_name(sepol_handle_t *handle,
+				    const sepol_policydb_t *p, uint32_t value,
+				    const char **name);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/cat_set.c b/libsepol/src/cat_set.c
new file mode 100644
index 00000000..c7be4010
--- /dev/null
+++ b/libsepol/src/cat_set.c
@@ -0,0 +1,78 @@
+#include <sepol/cat_set.h>
+
+#include <sepol/policydb/ebitmap.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "cat_set_internal.h"
+#include "debug.h"
+
+struct sepol_cat_set_iter {
+	ebitmap_node_t *node;
+	uint32_t bit;
+	uint32_t highbit;
+	size_t count;
+};
+
+int cat_set_iter_create_from_ebitmap(const ebitmap_t *map,
+				     sepol_cat_set_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!map) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_cat_set_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	/*
+	 * ebitmap_start() hands back the map's own node chain rather than a
+	 * copy, so this iterator walks the policydb in place and must not
+	 * outlive it. That lifetime rule is documented in cat_set.h.
+	 */
+	tmp->bit = ebitmap_start(map, &tmp->node);
+	tmp->highbit = ebitmap_length(map);
+	tmp->count = ebitmap_cardinality(map);
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_cat_set_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			    sepol_cat_set_iter_t *iter, uint32_t *cat_value,
+			    int *has_next)
+{
+	if (!iter || !cat_value || !has_next)
+		return STATUS_ERR;
+
+	if (!ebitmap_find_next_set_bit(&iter->node, &iter->bit,
+				       iter->highbit)) {
+		*cat_value = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*cat_value = iter->bit + 1;
+	*has_next = 1;
+
+	iter->bit = ebitmap_next(&iter->node, iter->bit);
+
+	return STATUS_SUCCESS;
+}
+
+void sepol_cat_set_iter_destroy(sepol_cat_set_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_cat_set_iter_get_count(const sepol_cat_set_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
diff --git a/libsepol/src/cat_set_internal.h b/libsepol/src/cat_set_internal.h
new file mode 100644
index 00000000..c8b9df41
--- /dev/null
+++ b/libsepol/src/cat_set_internal.h
@@ -0,0 +1,10 @@
+#ifndef _SEPOL_CAT_SET_INTERNAL_H_
+#define _SEPOL_CAT_SET_INTERNAL_H_
+
+#include <sepol/cat_set.h>
+#include <sepol/policydb/ebitmap.h>
+
+int cat_set_iter_create_from_ebitmap(const ebitmap_t *map,
+				     sepol_cat_set_iter_t **iter);
+
+#endif
diff --git a/libsepol/src/common_perm.c b/libsepol/src/common_perm.c
new file mode 100644
index 00000000..3f79d09f
--- /dev/null
+++ b/libsepol/src/common_perm.c
@@ -0,0 +1,188 @@
+#include <sepol/common_perm.h>
+
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+#include "private.h"
+
+struct sepol_common_iter {
+	hashtab_iter_t ht_iter;
+	size_t count;
+};
+
+int sepol_common_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			     sepol_common_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_common_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	/*
+	 * Report an unindexed policydb as an empty symbol space, the same
+	 * way sepol_common_value_to_name() does, so that iterating and
+	 * resolving never disagree. See "Unindexed policydbs" in private.h.
+	 */
+	if (POLICYDB_SYM_INDEXED(&p->p, p_commons, p_common_val_to_name)) {
+		hashtab_iter_init(p->p.p_commons.table, &tmp->ht_iter);
+		tmp->count = p->p.p_commons.table ? p->p.p_commons.table->nel :
+						    0;
+	} else {
+		hashtab_iter_init(NULL, &tmp->ht_iter);
+		tmp->count = 0;
+	}
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_common_iter_destroy(sepol_common_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_common_iter_get_count(const sepol_common_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_common_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			   sepol_common_iter_t *iter, const char **name,
+			   uint32_t *value, int *has_next)
+{
+	if (!iter || !name || !value || !has_next)
+		return STATUS_ERR;
+
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+	if (!hkey) {
+		*has_next = 0;
+		*name = NULL;
+		*value = 0;
+		return STATUS_SUCCESS;
+	}
+
+	common_datum_t *d = (common_datum_t *)hdatum;
+
+	*name = hkey;
+	*value = d->s.value;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+struct sepol_common_perm_iter {
+	hashtab_iter_t ht_iter;
+	size_t count;
+};
+
+int sepol_common_perm_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  uint32_t common_value,
+				  sepol_common_perm_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (common_value == 0 || common_value > p->p.p_commons.nprim) {
+		ERR(handle, "invalid common value %u", common_value);
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	/* See "Unindexed policydbs" in private.h. */
+	if (POLICYDB_SYM_UNINDEXED(&p->p, p_commons, p_common_val_to_name)) {
+		ERR(handle, "policy common name index is not built");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	const char *name = p->p.p_common_val_to_name[common_value - 1];
+	if (!name) {
+		ERR(handle, "no name for common value %u", common_value);
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	common_datum_t *d = hashtab_search(p->p.p_commons.table, name);
+	if (!d) {
+		ERR(handle, "common %s not found", name);
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_common_perm_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	hashtab_iter_init(d->permissions.table, &tmp->ht_iter);
+
+	tmp->count = d->permissions.table ? d->permissions.table->nel : 0;
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_common_perm_iter_destroy(sepol_common_perm_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_common_perm_iter_get_count(const sepol_common_perm_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_common_perm_iter_next(sepol_handle_t *handle __attribute__((unused)),
+				sepol_common_perm_iter_t *iter,
+				const char **perm_name, uint32_t *value,
+				int *has_next)
+{
+	if (!iter || !perm_name || !value || !has_next)
+		return STATUS_ERR;
+
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+	if (!hkey) {
+		*has_next = 0;
+		*perm_name = NULL;
+		*value = 0;
+		return STATUS_SUCCESS;
+	}
+
+	perm_datum_t *d = (perm_datum_t *)hdatum;
+
+	*perm_name = hkey;
+	*value = d->s.value;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_VALUE_TO_NAME(sepol_common_value_to_name, "common", p_commons,
+		     p_common_val_to_name)
diff --git a/libsepol/src/mls_iter.c b/libsepol/src/mls_iter.c
new file mode 100644
index 00000000..1e1b82e2
--- /dev/null
+++ b/libsepol/src/mls_iter.c
@@ -0,0 +1,193 @@
+#include <sepol/mls_iter.h>
+
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "cat_set_internal.h"
+#include "debug.h"
+#include "private.h"
+
+/* ---- Category iterator ---- */
+
+struct sepol_cat_iter {
+	hashtab_iter_t ht_iter;
+	size_t count;
+};
+
+int sepol_cat_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			  sepol_cat_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_cat_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	/*
+	 * Report an unindexed policydb as an empty symbol space, the same
+	 * way sepol_cat_value_to_name() does, so that iterating and
+	 * resolving never disagree. See "Unindexed policydbs" in
+	 * private.h.
+	 */
+	if (POLICYDB_SYM_INDEXED(&p->p, p_cats, p_cat_val_to_name)) {
+		hashtab_iter_init(p->p.p_cats.table, &tmp->ht_iter);
+		tmp->count = p->p.p_cats.table ? p->p.p_cats.table->nel : 0;
+	} else {
+		hashtab_iter_init(NULL, &tmp->ht_iter);
+		tmp->count = 0;
+	}
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_cat_iter_destroy(sepol_cat_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_cat_iter_get_count(const sepol_cat_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_cat_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			sepol_cat_iter_t *iter, const char **name,
+			uint32_t *value, int *isalias, int *has_next)
+{
+	if (!iter || !name || !value || !isalias || !has_next)
+		return STATUS_ERR;
+
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+	if (!hkey) {
+		*has_next = 0;
+		*name = NULL;
+		*value = 0;
+		*isalias = 0;
+		return STATUS_SUCCESS;
+	}
+
+	cat_datum_t *d = (cat_datum_t *)hdatum;
+	*name = hkey;
+	*value = d->s.value;
+	*isalias = d->isalias;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+/* ---- Sensitivity iterator ---- */
+
+struct sepol_sens_iter {
+	hashtab_iter_t ht_iter;
+	const level_datum_t *last;
+	size_t count;
+};
+
+int sepol_sens_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_sens_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_sens_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->last = NULL;
+
+	/* See sepol_cat_iter_create() above. */
+	if (POLICYDB_SYM_INDEXED(&p->p, p_levels, p_sens_val_to_name)) {
+		hashtab_iter_init(p->p.p_levels.table, &tmp->ht_iter);
+		tmp->count = p->p.p_levels.table ? p->p.p_levels.table->nel : 0;
+	} else {
+		hashtab_iter_init(NULL, &tmp->ht_iter);
+		tmp->count = 0;
+	}
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_sens_iter_destroy(sepol_sens_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_sens_iter_get_count(const sepol_sens_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_sens_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			 sepol_sens_iter_t *iter, const char **name,
+			 uint32_t *sens_value, int *isalias, int *has_next)
+{
+	if (!iter || !name || !sens_value || !isalias || !has_next)
+		return STATUS_ERR;
+
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+	if (!hkey) {
+		iter->last = NULL;
+		*has_next = 0;
+		*name = NULL;
+		*sens_value = 0;
+		*isalias = 0;
+		return STATUS_SUCCESS;
+	}
+
+	level_datum_t *d = (level_datum_t *)hdatum;
+	iter->last = d;
+	*name = hkey;
+	*sens_value = d->level->sens;
+	*isalias = d->isalias;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+int sepol_sens_iter_get_level_cat(sepol_handle_t *handle
+				  __attribute__((unused)),
+				  const sepol_sens_iter_t *iter,
+				  sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+	if (!iter || !iter->last) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&iter->last->level->cat,
+						cat_iter);
+}
+
+DEFINE_VALUE_TO_NAME(sepol_cat_value_to_name, "category", p_cats,
+		     p_cat_val_to_name)
+
+DEFINE_VALUE_TO_NAME(sepol_sens_value_to_name, "sensitivity", p_levels,
+		     p_sens_val_to_name)
-- 
2.56.1

