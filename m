Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461726;
	b=mBnT6rmYASCWfHj2p3ACbNXsSfseqwTNoqr7XJZX1TuMjuzWaAwtFOnzdn+Erqms24dR
	 Sm162waB/OOa0NIXq23f2D/SFSs3FVrhzinI1tOObF1bB7w+FFNyGLdTTnxk1COhLys8G
	 +e7AxrS+ppGQdzjC1JaTye1569BCEXxEn2WRI/3jVywOJQHNU41ZnDgKf+a+wJbx3F5AG
	 sFPcAAD4UDOAsuJmXdgSw8wzb1bHLhxaDM8yo90MXVCFsSLL5h8g6Evc/BQ/4Z09DM9cd
	 YytyJu0Xs0mUFcBufWHznEEtYleXvJ6jDS9PdQtYCTTMFY6pH3s0AQSLTI+4t9sACtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461726;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=FgX/C1vAgfuMA7ONPQPkDqDJlaogxFHnageSdgaaRvE=;
	b=uLHijVNFyK5ulbA525duEwK7+B7MmMLBqjqXaUF+exwzWKITZ1VS8ofiBdRoe5d43PQ2
	 uyAgn0N4zLPJjeavfBGP5qo4H3cyppqWlNjC8WF7lDXuhpJf1Sk7JDEcmzG9aRsAKcKJm
	 XJGGm7edTCn+YjMgFTBMhLiv3bDlXxs7rcJBdpiR6tNVDxbjYn8IktbZxB6Yw1zDmlz4F
	 aLlB9du6Cwn4WVIhTvhiZdqcPgnrY1bAcgEpZ4Z/9Bk0Xycyw5uBSMWl+JXWOmGPBI7rD
	 6S/Y5wrzm2bb351BIRwohCNXKPhS1EUpBOw9nHhOw4QOj6Hwg8DITbY6TC/IMV9pZxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MtoOrZaJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 311B8606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 311B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MtoOrZaJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FgX/C1vAgfuMA7ONPQPkDqDJlaogxFHnageSdgaaRvE=;
	b=MtoOrZaJKafei9Czfz51A0ujVc8VALrRB63VK8w8Y+dtAwV+/E2oVuTaBTIsllSR7TPcxB
	w4W+T4Ln+Q5JjavntE6B+8MYTEL515KHpwiJRRN+6kw3fI/+2ktPy+Bc6AIw2pgLgn5J3M
	+dnkZgV6Rkcrwr4XN0TAmIWeClzI8u4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-552-C_JcnptcPjW91ly8z-_ylg-1; Wed,
 16 Dec 2026 22:55:21 +0000
X-MC-Unique: C_JcnptcPjW91ly8z-_ylg-1
X-Mimecast-MFC-AGG-ID: C_JcnptcPjW91ly8z-_ylg_1797461720
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D0D7B19560B9
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:20 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EC8791956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:19 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 02/17] libsepol: add MLS, category set, and common permission iterators
Date: Wed, 16 Dec 2026 23:55:00 +0100
Message-ID: <20261216225515.837661-3-jjanasek@redhat.com>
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
 libsepol/include/sepol/cat_set.h     |  58 +++++++++
 libsepol/include/sepol/common_perm.h |  84 ++++++++++++
 libsepol/include/sepol/mls_iter.h    | 123 ++++++++++++++++++
 libsepol/src/cat_set.c               |  79 ++++++++++++
 libsepol/src/cat_set_internal.h      |  10 ++
 libsepol/src/common_perm.c           | 182 ++++++++++++++++++++++++++
 libsepol/src/mls_iter.c              | 186 +++++++++++++++++++++++++++
 7 files changed, 722 insertions(+)
 create mode 100644 libsepol/include/sepol/cat_set.h
 create mode 100644 libsepol/include/sepol/common_perm.h
 create mode 100644 libsepol/include/sepol/mls_iter.h
 create mode 100644 libsepol/src/cat_set.c
 create mode 100644 libsepol/src/cat_set_internal.h
 create mode 100644 libsepol/src/common_perm.c
 create mode 100644 libsepol/src/mls_iter.c

diff --git a/libsepol/include/sepol/cat_set.h b/libsepol/include/sepol/cat_set.h
new file mode 100644
index 00000000..44df635a
--- /dev/null
+++ b/libsepol/include/sepol/cat_set.h
@@ -0,0 +1,58 @@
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
+ * MLS-related APIs such as sepol_sens_iter_get_level_cat().
+ *
+ * Ownership: every function that hands out a sepol_cat_set_iter_t **
+ * (in mls_iter.h, range_trans.h and users.h) heap
+ * allocates a new, caller-owned iterator whenever it returns 0 with a
+ * non-NULL *cat_iter. The caller must call sepol_cat_set_iter_destroy()
+ * on it exactly once when done. This applies even when the
+ * underlying category set is empty: an empty set still yields a real
+ * iterator whose first sepol_cat_set_iter_next() call sets *has_next to
+ * 0. *cat_iter is left NULL on success only when there is no category set
+ * to iterate at all; each function that hands one out says when that is
+ * (for example, an outer iterator that has no current entry, or a user
+ * value that no user has).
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
+/* O(1): the number of categories in the set, fixed when the iterator was
+ * handed out; not refreshed if the policydb mutates. NULL iter returns 0. */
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
index 00000000..f59bc123
--- /dev/null
+++ b/libsepol/include/sepol/mls_iter.h
@@ -0,0 +1,123 @@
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
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates.
+ * Aliases are counted, so this can exceed the number of categories. NULL
+ * iter returns 0. */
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
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates.
+ * Aliases are counted, so this can exceed the number of sensitivities.
+ * NULL iter returns 0. */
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
+/* Resolve a category value to its name.  Returns non-zero on invalid value,
+ * including a value that no category uses: an MLS kernel policy built by
+ * checkpolicy has such values when it has category aliases.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_cat_value_to_name(sepol_handle_t *handle,
+				   const sepol_policydb_t *p, uint32_t value,
+				   const char **name);
+
+/* Resolve a sensitivity value to its name.  Returns non-zero on invalid
+ * value, including a value that no sensitivity uses: an MLS kernel policy
+ * built by checkpolicy has such values when it has sensitivity aliases.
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
index 00000000..855c8ccf
--- /dev/null
+++ b/libsepol/src/cat_set.c
@@ -0,0 +1,79 @@
+#include <sepol/cat_set.h>
+
+#include <sepol/policydb/ebitmap.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "cat_set_internal.h"
+#include "iter_helpers.h"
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
index 00000000..c49bb34c
--- /dev/null
+++ b/libsepol/src/common_perm.c
@@ -0,0 +1,182 @@
+#include <sepol/common_perm.h>
+
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+#include "iter_helpers.h"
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
+	if (!policydb_sym_unindexed(&p->p, SYM_COMMONS)) {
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
+	if (policydb_sym_unindexed(&p->p, SYM_COMMONS)) {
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
+DEFINE_VALUE_TO_NAME(sepol_common_value_to_name, "common", SYM_COMMONS)
diff --git a/libsepol/src/mls_iter.c b/libsepol/src/mls_iter.c
new file mode 100644
index 00000000..232f10eb
--- /dev/null
+++ b/libsepol/src/mls_iter.c
@@ -0,0 +1,186 @@
+#include <sepol/mls_iter.h>
+
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "cat_set_internal.h"
+#include "iter_helpers.h"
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
+	if (!policydb_sym_unindexed(&p->p, SYM_CATS)) {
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
+	if (!policydb_sym_unindexed(&p->p, SYM_LEVELS)) {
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
+DEFINE_VALUE_TO_NAME(sepol_cat_value_to_name, "category", SYM_CATS)
+
+DEFINE_VALUE_TO_NAME(sepol_sens_value_to_name, "sensitivity", SYM_LEVELS)
-- 
2.56.1

