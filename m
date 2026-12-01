Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115844;
	b=uhkTm/BC4xafp6MgYzcl0ZNUCn55nmjkuG9AuK7JXABdG6N/hyZLWoQscSmKC5n44+tQ
	 UNr7E77Ti03K7rQL4JlWIK0xXLDM4aEDN3QrCnSAZsj5MnfCD5L3Z6ztTAEn/4yL1iexz
	 bGea0XWblLPu8F6Lp5nptyNfoQFMLBhyPD9Qwe+BpTBeUkC5KCa/4eXO7nrJmIG6sOKha
	 XvVa9BSY1E3fBPe1f0Ve+7Onripscx5W0Ibwki35UUtKpMs/xDjJeHugGUTQFnpGRn5fd
	 U1HpTvIEGQtShA4HXtosjMKiVrEK2IMHLEAVN9gVbafZQDzbN6dVpUIZxdqZla64goA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115844;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=pvsz95n0S/YEP85EMC3C0hEPPuiE1rbc9DeULk8DtOM=;
	b=wS4LxRF3q+ITeu5dXE6fYxcZSvwms0d50qrZQ1Lg+JBOlSKLVmKKXeNcMifwUVE2lYEL
	 mVj6SbYabDEyZbsajl2XR4gchHotTGyhPDk3G+qOc/kqy5jPg9TU+jJ4hLNXLNKU3Rrmp
	 J1BgBX07H5kkQeBqMt+5UJOtzCxrlKjkFsr9tu8ud2TQ/lNKo/GzdXOqs5zsBnlrA1gEk
	 7hieVd4P6IK0ootv/HLxiJX1V4tgcyvAnZWxYvfNzh+t/P3j49jLWVDVyyJIXs02WQlvA
	 CXpq59luTZ3knBShY0sn9ufn7zKUGEjPD7jrVp28T6tiB4a5/qu6FnpkaZYNtSUSmow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BS7g+pYZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36963606A325
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36963606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BS7g+pYZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796115843;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pvsz95n0S/YEP85EMC3C0hEPPuiE1rbc9DeULk8DtOM=;
	b=BS7g+pYZUWVP7cIGC8yLEwlYy+c6HxlGqg1a54X/R22AEalpfwA1ksNIRmZfZltXv/2Pn8
	kNbXJmcBfvp4X1TJzzxSUKuNWgV26orI05A58caK5cCTwzhuH2YpuLHK9DAcA3noDdYdiC
	d1/czFw0cp+an3Jx29H8IRne3Mm5lKE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-57-G1BYnr6NMxGS_fsMAhB_Ew-1; Tue,
 1 Dec 2026 09:04:00 +0000
X-MC-Unique: G1BYnr6NMxGS_fsMAhB_Ew-1
X-Mimecast-MFC-AGG-ID: G1BYnr6NMxGS_fsMAhB_Ew_1796115839
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6AFFB195FE2F
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:03:59 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7D7D21956064
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:03:58 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v2 02/17] libsepol: add MLS, category set, and common permission iterators
Date: Tue,  1 Dec 2026 10:03:39 +0100
Message-ID: <20261201090354.86511-3-jjanasek@redhat.com>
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

Add sepol_cat_set_iter for iterating an ebitmap-backed category set
without exposing struct ebitmap. Add sepol_sens_iter/sepol_cat_iter
plus sepol_sens_value_to_name()/sepol_cat_value_to_name() for MLS
sensitivities and categories. Add sepol_common_iter and
sepol_common_value_to_name() for common permission sets shared across
classes.
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/cat_set.h     |  49 ++++++++
 libsepol/include/sepol/common_perm.h |  75 ++++++++++++
 libsepol/include/sepol/mls_iter.h    |  99 ++++++++++++++++
 libsepol/src/cat_set.c               |  79 +++++++++++++
 libsepol/src/cat_set_internal.h      |  10 ++
 libsepol/src/common_perm.c           | 167 ++++++++++++++++++++++++++
 libsepol/src/mls_iter.c              | 171 +++++++++++++++++++++++++++
 7 files changed, 650 insertions(+)
 create mode 100644 libsepol/include/sepol/cat_set.h
 create mode 100644 libsepol/include/sepol/common_perm.h
 create mode 100644 libsepol/include/sepol/mls_iter.h
 create mode 100644 libsepol/src/cat_set.c
 create mode 100644 libsepol/src/cat_set_internal.h
 create mode 100644 libsepol/src/common_perm.c
 create mode 100644 libsepol/src/mls_iter.c

diff --git a/libsepol/include/sepol/cat_set.h b/libsepol/include/sepol/cat_set.h
new file mode 100644
index 00000000..8e01d338
--- /dev/null
+++ b/libsepol/include/sepol/cat_set.h
@@ -0,0 +1,49 @@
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
+ * on it exactly once when done -- it is not borrowed from, and does not
+ * alias, any other iterator or the policydb. This applies even when the
+ * underlying category set is empty: *cat_iter is only left NULL on
+ * success when the *outer* iterator argument (e.g. the sepol_isid_iter_t)
+ * is itself NULL or already exhausted, not merely because the category
+ * set has no members -- an empty set still yields a real iterator whose
+ * first sepol_cat_set_iter_next() call sets *has_next to 0.
+ *
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a category was produced (*cat_value is the 1-based category value), or
+ * 0 when the iterator is exhausted (*cat_value is left unspecified).
+ * Returns non-zero on error.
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
index 00000000..3f4e58eb
--- /dev/null
+++ b/libsepol/include/sepol/common_perm.h
@@ -0,0 +1,75 @@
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
+ * 1-based), or 0 when the iterator is exhausted (other out-parameters are
+ * left unspecified). Returns non-zero on error.
+ */
+extern int sepol_common_iter_next(sepol_handle_t *handle,
+				  sepol_common_iter_t *iter, const char **name,
+				  uint32_t *value, int *has_next);
+
+typedef struct sepol_common_perm_iter sepol_common_perm_iter_t;
+
+extern int sepol_common_perm_iter_create(sepol_handle_t *handle,
+					 const sepol_policydb_t *p,
+					 uint32_t common_value,
+					 sepol_common_perm_iter_t **iter);
+
+extern void sepol_common_perm_iter_destroy(sepol_common_perm_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_common_perm_iter_get_count(const sepol_common_perm_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a permission was produced (*perm_name is borrowed from the policydb;
+ * *value is the 1-based permission value), or 0 when the iterator is
+ * exhausted (other out-parameters are left unspecified). Returns
+ * non-zero on error.
+ */
+extern int sepol_common_perm_iter_next(sepol_handle_t *handle,
+				       sepol_common_perm_iter_t *iter,
+				       const char **perm_name,
+				       uint32_t *value, int *has_next);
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
index 00000000..ec26a928
--- /dev/null
+++ b/libsepol/include/sepol/mls_iter.h
@@ -0,0 +1,99 @@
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
+ * ownership contract documented in cat_set.h. The callee always allocates
+ * a new, caller-owned iterator that must be freed with
+ * sepol_cat_set_iter_destroy().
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
+ * 1-based), or 0 when the iterator is exhausted (other out-parameters are
+ * left unspecified). Returns non-zero on error.
+ */
+extern int sepol_cat_iter_next(sepol_handle_t *handle, sepol_cat_iter_t *iter,
+			       const char **name, uint32_t *value,
+			       int *isalias, int *has_next);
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
+ * *sens_value is 1-based), or 0 when the iterator is exhausted (other
+ * out-parameters are left unspecified). Returns non-zero on error.
+ */
+extern int sepol_sens_iter_next(sepol_handle_t *handle, sepol_sens_iter_t *iter,
+				const char **name, uint32_t *sens_value,
+				int *isalias, int *has_next);
+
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
index 00000000..0d93a3ae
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
+	tmp->bit = ebitmap_start(map, &tmp->node);
+	tmp->highbit = ebitmap_length(map);
+
+	tmp->count = 0;
+	{
+		ebitmap_node_t *n;
+		uint32_t bit;
+		ebitmap_for_each_positive_bit(map, n, bit)
+			tmp->count++;
+	}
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
index 00000000..bcdcb29a
--- /dev/null
+++ b/libsepol/src/common_perm.c
@@ -0,0 +1,167 @@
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
+	hashtab_iter_init(p->p.p_commons.table, &tmp->ht_iter);
+
+	tmp->count = p->p.p_commons.table ? p->p.p_commons.table->nel : 0;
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
index 00000000..89a0322d
--- /dev/null
+++ b/libsepol/src/mls_iter.c
@@ -0,0 +1,171 @@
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
+	hashtab_iter_init(p->p.p_cats.table, &tmp->ht_iter);
+
+	tmp->count = p->p.p_cats.table ? p->p.p_cats.table->nel : 0;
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
+	hashtab_iter_init(p->p.p_levels.table, &tmp->ht_iter);
+	tmp->last = NULL;
+
+	tmp->count = p->p.p_levels.table ? p->p.p_levels.table->nel : 0;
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

