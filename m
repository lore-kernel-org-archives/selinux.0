Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375000;
	b=2WCh4odfbeD5VIl6H7k1M90vbYiNcDc3TIurcCbq5Tgg/qy5CgU2HmhEHQnYErc2In8A
	 w5ALk/JrdX3wkm3xdRAVgY/OwbQ0XcP3k59BIgUMc3RLBc7F72ekrY2vAxzuLHWwCk9V9
	 NxwvDqjmGL+R2pXLyexYMz456agmuRWtZN65GTtBhjJwxHigan/VzwZm74ZKG5+Qz3Ndi
	 DKggRB0k8Qa25D+C6iD8xWBK1mMp5cdrDsgMKH2AqHS8Ac279juM8cDVQb4Cey7hCfi8s
	 4wqw2B7IJ54U+wwqamLKIF5Ot7nVTaBZbjk/2aCwoSuS+aPF+Rh5sVPZ/5QvoRJNS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375000;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=j2wBRGHkMgZDTJVic5SJ1mLjmcIUzXwA9PGz+2fc12k=;
	b=rHaSZxwPd/0Pp/SMe256wxOVly6Og6pCTLSZLUZqK5lbadre6ZY5YA6F6T2ULhX54ubS
	 G2kIOaT3mvbyTZlzf0lRMggK+lQRehkLa79XWz6j0Y1tzdHeEkNM6wZh4jLkiBjuKpDe8
	 WdES0fK/5T+QDGF0MeNwKg8x2SaRtN+74kL+grP/j40dRGUcN0ni8t8EkBWvld/itvFNP
	 S1onaX8wiGhLtodvbnoadagMg/YrjjMRqLaTP/ggd5OSED8oXGj+w+TYr9R3rlDonWeq+
	 W9ddldaWR/CMqG42yEPoqDskJ0B4GMhzAnPeH3KUDaSH+AQvbfNXx4l4QZKMrE6shDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wfo63z4y;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D6C606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Wfo63z4y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797374997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=j2wBRGHkMgZDTJVic5SJ1mLjmcIUzXwA9PGz+2fc12k=;
	b=Wfo63z4yO8JvSlbGGSe9XKrjia56JGegjC3vAW1nDUDstpScUDahmQewBMnnams3RyS7vV
	od3qqlx/vwmx0qn84wJ13kuRtkP8ga9ODccWwKe5x9/aLZlf0GXzGVKp86WVLc70j9icy+
	Jarasbm7j0Fn1+mssb8HfmvhYB0rWPg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-378-ofji6Mw5NEaA7M6EoD0o1w-1; Tue,
 15 Dec 2026 22:49:55 +0000
X-MC-Unique: ofji6Mw5NEaA7M6EoD0o1w-1
X-Mimecast-MFC-AGG-ID: ofji6Mw5NEaA7M6EoD0o1w_1797374994
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id BBB0A19560AE
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:54 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 18F60195608D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:49:53 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v5 03/17] libsepol: add public type record structure and iterator
Date: Tue, 15 Dec 2026 23:49:34 +0100
Message-ID: <20261215224949.306324-4-jjanasek@redhat.com>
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

Introduce sepol_type_t with a getter API for a type's name,
flavor (type/attribute/alias), alias target, bounds, subtype
(attribute membership) list, and flag bits, without exposing
type_datum_t. The flags are SEPOL_TYPE_FLAGS_PERMISSIVE,
SEPOL_TYPE_FLAGS_NEVERAUDIT and the SEPOL_TYPE_FLAGS_EXPAND_ATTR_*
pair.

There is deliberately no accessor for a type's numeric value: callers
are only meant to obtain a value from a value-returning API, never to
mint one. Add sepol_type_iter for iterating all types in a policy via
the hashtab iterator, sepol_type_count(), sepol_type_exists() and
sepol_type_query() for the usual lookup-by-key operations, plus
sepol_type_value_to_name() and sepol_type_query_by_value() for
resolving a 1-based type value without touching internal symtab
structures.

Type iteration yields aliases as records of their own, with flavor
SEPOL_TYPE_ALIAS.

Only the getters, clone, free and the key functions are public. The
library builds type records itself, so the constructor and setters
are declared in the uninstalled src/type_record_internal.h.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/type_record.h |  85 +++++++
 libsepol/include/sepol/types.h       | 100 ++++++++
 libsepol/src/type_record.c           | 354 +++++++++++++++++++++++++++
 libsepol/src/type_record_internal.h  |  33 +++
 libsepol/src/types.c                 | 338 +++++++++++++++++++++++++
 5 files changed, 910 insertions(+)
 create mode 100644 libsepol/include/sepol/type_record.h
 create mode 100644 libsepol/include/sepol/types.h
 create mode 100644 libsepol/src/type_record.c
 create mode 100644 libsepol/src/type_record_internal.h
 create mode 100644 libsepol/src/types.c

diff --git a/libsepol/include/sepol/type_record.h b/libsepol/include/sepol/type_record.h
new file mode 100644
index 00000000..aa7dc63c
--- /dev/null
+++ b/libsepol/include/sepol/type_record.h
@@ -0,0 +1,85 @@
+#ifndef _SEPOL_TYPE_RECORD_H_
+#define _SEPOL_TYPE_RECORD_H_
+
+#include <sepol/handle.h>
+#include <stdint.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+struct sepol_type;
+typedef struct sepol_type sepol_type_t;
+struct sepol_type_key;
+typedef struct sepol_type_key sepol_type_key_t;
+
+/* Key */
+extern int sepol_type_key_create(sepol_handle_t *handle, const char *name,
+				 sepol_type_key_t **key);
+
+extern void sepol_type_key_unpack(const sepol_type_key_t *key,
+				  const char **name);
+
+extern int sepol_type_key_extract(sepol_handle_t *handle,
+				  const sepol_type_t *type,
+				  sepol_type_key_t **key_ptr);
+
+extern void sepol_type_key_free(sepol_type_key_t *key);
+
+extern int sepol_type_compare(const sepol_type_t *type,
+			      const sepol_type_key_t *key);
+
+extern int sepol_type_compare2(const sepol_type_t *type,
+			       const sepol_type_t *type2);
+
+/* Name */
+extern const char *sepol_type_get_name(const sepol_type_t *type);
+
+/* Flavor */
+#define SEPOL_TYPE_TYPE 0 /* regular type */
+#define SEPOL_TYPE_ATTRIB 1 /* attribute */
+#define SEPOL_TYPE_ALIAS 2 /* alias */
+
+extern uint32_t sepol_type_get_flavor(const sepol_type_t *type);
+
+/*
+ * Subtypes/Attributes
+ *
+ * sepol_type_get_subtypes() returns a freshly allocated array of
+ * pointers that are BORROWED from the type: the strings still belong to
+ * it. free() the array when done, never its elements, and do not use it
+ * after sepol_type_free() on the same type.
+ */
+extern int sepol_type_has_subtype(const sepol_type_t *type,
+				  const char *subtype);
+extern int sepol_type_get_subtypes(sepol_handle_t *handle,
+				   const sepol_type_t *type,
+				   const char ***subtypes,
+				   uint32_t *num_subtypes);
+
+/* Flags */
+#define SEPOL_TYPE_FLAGS_PERMISSIVE (1 << 0)
+#define SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE (1 << 1)
+#define SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE (1 << 2)
+#define SEPOL_TYPE_FLAGS_EXPAND_ATTR \
+	(SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE | SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE)
+#define SEPOL_TYPE_FLAGS_NEVERAUDIT (1 << 3)
+extern int sepol_type_has_flag(const sepol_type_t *type, uint32_t flag);
+
+/* Primary names of aliases */
+extern const char *sepol_type_get_alias_of(const sepol_type_t *type);
+
+/* Bounds */
+extern const char *sepol_type_get_bounds(const sepol_type_t *type);
+
+/* Clone/Destroy */
+extern int sepol_type_clone(sepol_handle_t *handle, const sepol_type_t *type,
+			    sepol_type_t **type_ptr);
+
+extern void sepol_type_free(sepol_type_t *type);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/types.h b/libsepol/include/sepol/types.h
new file mode 100644
index 00000000..4b9541a0
--- /dev/null
+++ b/libsepol/include/sepol/types.h
@@ -0,0 +1,100 @@
+#ifndef _SEPOL_TYPES_H_
+#define _SEPOL_TYPES_H_
+
+#include <sepol/policydb.h>
+#include <sepol/type_record.h>
+#include <sepol/handle.h>
+#include <stddef.h>
+#include <stdint.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+struct sepol_type_iter;
+typedef struct sepol_type_iter sepol_type_iter_t;
+
+/* Return the number of types */
+extern int sepol_type_count(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    unsigned int *response);
+
+/* Check if the specified type exists */
+extern int sepol_type_exists(sepol_handle_t *handle,
+			     const sepol_policydb_t *policydb,
+			     const sepol_type_key_t *key, int *response);
+
+/* Query a type - returns the type or NULL if not found.
+ * The subtypes/attributes reported via sepol_type_get_subtypes() on
+ * the returned record come from different sources depending on the
+ * policydb's format: for source-format (POLICY_BASE/POLICY_MOD)
+ * policydbs they are read directly off the type; for kernel-format
+ * (POLICY_KERN) policydbs they come from the derived attr_type_map/
+ * type_attr_map tables, which are only populated after loading a
+ * binary policy or expanding a module (see policydb_read()/
+ * expand_module()) -- a policydb that has neither happened to it
+ * (e.g. one freshly created via sepol_policydb_create()) will report
+ * an empty set rather than an error.
+ *
+ * For a plain (non-attribute) type the attributes it belongs to are reported
+ * only for kernel-format policydbs. In a source-format policydb the
+ * membership is recorded on the attribute, not on the type, so the same type
+ * reports an empty set.
+ *
+ * For an attribute the members are reported. In a kernel-format policydb
+ * these are types; in a source-format policydb an attribute can also list
+ * other attributes, which are reported as they are, not flattened. */
+extern int sepol_type_query(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    const sepol_type_key_t *key,
+			    sepol_type_t **response);
+
+/* Resolve a type value to its name.  Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_type_value_to_name(sepol_handle_t *handle,
+				    const sepol_policydb_t *p, uint32_t value,
+				    const char **name);
+
+/* Query a type by value - returns the type or NULL if not found */
+extern int sepol_type_query_by_value(sepol_handle_t *handle,
+				     const sepol_policydb_t *p, uint32_t value,
+				     sepol_type_t **response);
+
+/*
+ * Iterating types. Iteration order is unspecified (currently hash-bucket
+ * order of the internal symbol table) and may change between library
+ * versions or policydb loads; callers must not rely on it matching
+ * declaration order or being stable across calls.
+ *
+ * Ownership / cost: each successful sepol_type_iter_next() that produces
+ * an item heap-allocates a fresh caller-owned sepol_type_t (free with
+ * sepol_type_free()). Materializing a type record copies every member of
+ * the type's attribute/subtype lists via strdup, which on a real
+ * refpolicy can mean thousands of types times tens of attributes -- a
+ * significant allocation cost for a full walk. A cheap name+value+flavor
+ * iterator is intentionally not provided here and may arrive in a
+ * follow-up series.
+ *
+ * Aliases are included: each alias is yielded as its own record with
+ * flavor SEPOL_TYPE_ALIAS, so a walk yields more records than there are
+ * types and attributes.
+ *
+ * Exhaustion: on success *_next() returns 0 and sets *has_next to 1 when
+ * an item was produced, or 0 when the iterator is exhausted. *item is
+ * additionally set to NULL on exhaustion, so either signal may be
+ * tested. Returns non-zero
+ * on error.
+ */
+extern int sepol_type_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_type_iter_t **iter);
+extern void sepol_type_iter_destroy(sepol_type_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_type_iter_get_count(const sepol_type_iter_t *iter);
+extern int sepol_type_iter_next(sepol_handle_t *handle, sepol_type_iter_t *iter,
+				sepol_type_t **item, int *has_next);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/type_record.c b/libsepol/src/type_record.c
new file mode 100644
index 00000000..38977204
--- /dev/null
+++ b/libsepol/src/type_record.c
@@ -0,0 +1,354 @@
+#include <sepol/type_record.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+#include "sepol/policydb/util.h"
+#include "debug.h"
+#include "type_record_internal.h"
+#include "iter_helpers.h"
+
+struct sepol_type {
+	/* This type's name */
+	char *name;
+
+	/* This type's flavor */
+	uint32_t flavor;
+	/* This type attribute's subtypes */
+	uint32_t num_types;
+	char **types;
+	/* This type's flags */
+	uint32_t flags;
+
+	/* This type's bounds type, if exists */
+	char *bounds;
+
+	/* This alias' primary type name */
+	char *alias_of;
+};
+
+struct sepol_type_key {
+	/* This type's name */
+	char *name;
+};
+
+int sepol_type_key_create(sepol_handle_t *handle, const char *name,
+			  sepol_type_key_t **key_ptr)
+{
+	if (!key_ptr)
+		return STATUS_ERR;
+	if (!name) {
+		ERR(handle, "name is NULL");
+		*key_ptr = NULL;
+		return STATUS_ERR;
+	}
+	sepol_type_key_t *tmp_key = malloc(sizeof(sepol_type_key_t));
+
+	if (!tmp_key) {
+		ERR(handle, "out of memory, could not create selinux type key");
+		*key_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp_key->name = strdup(name);
+	if (!tmp_key->name) {
+		ERR(handle, "out of memory, could not create selinux type key");
+		free(tmp_key);
+		*key_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	*key_ptr = tmp_key;
+	return STATUS_SUCCESS;
+}
+
+void sepol_type_key_unpack(const sepol_type_key_t *key, const char **name)
+{
+	if (name)
+		*name = key ? key->name : NULL;
+}
+
+int sepol_type_key_extract(sepol_handle_t *handle, const sepol_type_t *type,
+			   sepol_type_key_t **key_ptr)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	if (!type->name) {
+		ERR(handle, "type name is NULL");
+		return STATUS_ERR;
+	}
+	if (sepol_type_key_create(handle, type->name, key_ptr) < 0)
+		return STATUS_ERR;
+	return STATUS_SUCCESS;
+}
+
+void sepol_type_key_free(sepol_type_key_t *key)
+{
+	if (!key)
+		return;
+	free(key->name);
+	free(key);
+}
+
+int sepol_type_compare(const sepol_type_t *type, const sepol_type_key_t *key)
+{
+	if (!type || !key || !type->name || !key->name)
+		return -1;
+	return strcmp(type->name, key->name);
+}
+
+int sepol_type_compare2(const sepol_type_t *type, const sepol_type_t *type2)
+{
+	if (!type || !type2 || !type->name || !type2->name)
+		return -1;
+	return strcmp(type->name, type2->name);
+}
+
+/* Name */
+const char *sepol_type_get_name(const sepol_type_t *type)
+{
+	return type ? type->name : NULL;
+}
+
+int sepol_type_set_name(sepol_handle_t *handle, sepol_type_t *type,
+			const char *name)
+{
+	if (!type || !name) {
+		ERR(handle, "type or name is NULL");
+		return STATUS_ERR;
+	}
+	char *tmp_name = strdup(name);
+	if (!tmp_name) {
+		ERR(handle, "out of memory, could not set name");
+		return STATUS_ERR;
+	}
+	free(type->name);
+	type->name = tmp_name;
+	return STATUS_SUCCESS;
+}
+
+/* Flavor */
+uint32_t sepol_type_get_flavor(const sepol_type_t *type)
+{
+	return type ? type->flavor : 0;
+}
+
+int sepol_type_set_flavor(sepol_handle_t *handle, sepol_type_t *type,
+			  uint32_t flavor)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	type->flavor = flavor;
+	return STATUS_SUCCESS;
+}
+
+/* Subtypes/Attributes */
+int sepol_type_has_subtype(const sepol_type_t *type, const char *subtype)
+{
+	if (!type)
+		return 0;
+	return string_list_contains(type->types, type->num_types, subtype);
+}
+
+int sepol_type_get_subtypes(sepol_handle_t *handle, const sepol_type_t *type,
+			    const char ***subtypes, uint32_t *num_subtypes)
+{
+	if (!subtypes || !num_subtypes)
+		return STATUS_ERR;
+	if (!type) {
+		*subtypes = NULL;
+		*num_subtypes = 0;
+		return STATUS_ERR;
+	}
+
+	return string_list_scopy(handle, type->types, type->num_types, subtypes,
+				 num_subtypes);
+}
+
+int sepol_type_add_subtype(sepol_handle_t *handle, sepol_type_t *type,
+			   const char *subtype)
+{
+	if (!type || !subtype)
+		return STATUS_ERR;
+
+	if (sepol_type_has_subtype(type, subtype))
+		return STATUS_SUCCESS;
+
+	return string_list_add(handle, &type->types, &type->num_types, subtype);
+}
+
+int sepol_type_del_subtype(sepol_handle_t *handle __attribute__((unused)),
+			   sepol_type_t *type, const char *subtype)
+{
+	if (!type || !subtype)
+		return STATUS_ERR;
+
+	return string_list_del(type->types, &type->num_types, subtype);
+}
+
+/* Flags */
+int sepol_type_has_flag(const sepol_type_t *type, uint32_t flag)
+{
+	if (!type)
+		return 0;
+	return (type->flags & flag) != 0;
+}
+
+int sepol_type_set_flag(sepol_handle_t *handle, sepol_type_t *type,
+			uint32_t flag)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	type->flags |= flag;
+	return STATUS_SUCCESS;
+}
+
+int sepol_type_unset_flag(sepol_handle_t *handle, sepol_type_t *type,
+			  uint32_t flag)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	type->flags &= ~flag;
+	return STATUS_SUCCESS;
+}
+
+/* Aliases */
+const char *sepol_type_get_alias_of(const sepol_type_t *type)
+{
+	return type ? type->alias_of : NULL;
+}
+
+int sepol_type_set_alias_of(sepol_handle_t *handle, sepol_type_t *type,
+			    const char *name)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	if (!name) {
+		free(type->alias_of);
+		type->alias_of = NULL;
+		return STATUS_SUCCESS;
+	}
+	char *tmp = strdup(name);
+	if (!tmp) {
+		ERR(handle,
+		    "out of memory, cannot set selinux alias primary type name");
+		return STATUS_ERR;
+	}
+	free(type->alias_of);
+	type->alias_of = tmp;
+	return STATUS_SUCCESS;
+}
+
+/* Bounds */
+const char *sepol_type_get_bounds(const sepol_type_t *type)
+{
+	return type ? type->bounds : NULL;
+}
+
+int sepol_type_set_bounds(sepol_handle_t *handle, sepol_type_t *type,
+			  const char *bounds)
+{
+	if (!type) {
+		ERR(handle, "type is NULL");
+		return STATUS_ERR;
+	}
+	if (!bounds) {
+		free(type->bounds);
+		type->bounds = NULL;
+		return STATUS_SUCCESS;
+	}
+	char *tmp = strdup(bounds);
+	if (!tmp) {
+		ERR(handle,
+		    "out of memory, cannot set selinux type bounds name");
+		return STATUS_ERR;
+	}
+	free(type->bounds);
+	type->bounds = tmp;
+	return STATUS_SUCCESS;
+}
+
+/* Create/Clone/Destroy */
+int sepol_type_create(sepol_handle_t *handle, sepol_type_t **type_ptr)
+{
+	sepol_type_t *tmp;
+
+	if (!type_ptr)
+		return STATUS_ERR;
+
+	tmp = malloc(sizeof(sepol_type_t));
+	if (!tmp) {
+		ERR(handle, "out of memory, could not create type record");
+		*type_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	memset(tmp, 0, sizeof(sepol_type_t));
+	*type_ptr = tmp;
+
+	return STATUS_SUCCESS;
+}
+
+int sepol_type_clone(sepol_handle_t *handle, const sepol_type_t *type,
+		     sepol_type_t **type_ptr)
+{
+	if (!type_ptr)
+		return STATUS_ERR;
+	if (!type) {
+		*type_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_type_t *tmp;
+	if (sepol_type_create(handle, &tmp)) {
+		*type_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	if (sepol_type_set_name(handle, tmp, type->name))
+		goto err;
+	if (type->bounds && sepol_type_set_bounds(handle, tmp, type->bounds))
+		goto err;
+	if (type->alias_of &&
+	    sepol_type_set_alias_of(handle, tmp, type->alias_of))
+		goto err;
+	for (size_t i = 0; i < type->num_types; i++) {
+		if (sepol_type_add_subtype(handle, tmp, type->types[i]))
+			goto err;
+	}
+	tmp->flags = type->flags;
+	if (sepol_type_set_flavor(handle, tmp, type->flavor))
+		goto err;
+
+	*type_ptr = tmp;
+	return STATUS_SUCCESS;
+
+err:
+	sepol_type_free(tmp);
+	*type_ptr = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_type_free(sepol_type_t *type)
+{
+	if (!type)
+		return;
+
+	free(type->name);
+	for (size_t i = 0; i < type->num_types; i++)
+		free(type->types[i]);
+	free(type->types);
+	free(type->bounds);
+	free(type->alias_of);
+	free(type);
+}
diff --git a/libsepol/src/type_record_internal.h b/libsepol/src/type_record_internal.h
new file mode 100644
index 00000000..7a6af207
--- /dev/null
+++ b/libsepol/src/type_record_internal.h
@@ -0,0 +1,33 @@
+#ifndef _SEPOL_TYPE_RECORD_INTERNAL_H_
+#define _SEPOL_TYPE_RECORD_INTERNAL_H_
+
+/*
+ * Constructors and mutators for the type records. The library builds
+ * these records itself; only their getters, clone, free and key
+ * functions are public. Not installed.
+ */
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+#include <sepol/type_record.h>
+
+extern int sepol_type_set_name(sepol_handle_t *handle, sepol_type_t *type,
+			       const char *name);
+extern int sepol_type_set_flavor(sepol_handle_t *handle, sepol_type_t *type,
+				 uint32_t flavor);
+extern int sepol_type_add_subtype(sepol_handle_t *handle, sepol_type_t *type,
+				  const char *subtype);
+extern int sepol_type_del_subtype(sepol_handle_t *handle, sepol_type_t *type,
+				  const char *subtype);
+extern int sepol_type_set_flag(sepol_handle_t *handle, sepol_type_t *type,
+			       uint32_t flag);
+extern int sepol_type_unset_flag(sepol_handle_t *handle, sepol_type_t *type,
+				 uint32_t flag);
+extern int sepol_type_set_alias_of(sepol_handle_t *handle, sepol_type_t *type,
+				   const char *name);
+extern int sepol_type_set_bounds(sepol_handle_t *handle, sepol_type_t *type,
+				 const char *bounds);
+extern int sepol_type_create(sepol_handle_t *handle, sepol_type_t **type_ptr);
+
+#endif
diff --git a/libsepol/src/types.c b/libsepol/src/types.c
new file mode 100644
index 00000000..d0ca77e3
--- /dev/null
+++ b/libsepol/src/types.c
@@ -0,0 +1,338 @@
+#include <sepol/types.h>
+
+#include <sepol/policydb/policydb.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include "debug.h"
+#include "type_record_internal.h"
+#include "iter_helpers.h"
+#include "sepol/policydb/ebitmap.h"
+#include "sepol/policydb/hashtab.h"
+#include "sepol/policydb/util.h"
+#include "sepol/type_record.h"
+#include "private.h"
+
+struct sepol_type_iter {
+	const sepol_policydb_t *p;
+	hashtab_iter_t hashtab_iter;
+	size_t count;
+};
+
+static int type_datum_to_record(sepol_handle_t *handle, const policydb_t *p,
+				const type_datum_t *type_datum,
+				const char *name, sepol_type_t **type)
+{
+	sepol_type_t *new_type = NULL;
+
+	if (type_datum->s.value == 0 ||
+	    type_datum->s.value > p->p_types.nprim) {
+		*type = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(p, SYM_TYPES)) {
+		ERR(handle, "policy type name index is not built");
+		*type = NULL;
+		return STATUS_ERR;
+	}
+
+	if (sepol_type_create(handle, &new_type))
+		goto err;
+
+	/* Copy name */
+	if (!name)
+		name = p->p_type_val_to_name[type_datum->s.value - 1];
+	if (sepol_type_set_name(handle, new_type, name))
+		goto err;
+
+	/* Copy flavor */
+	switch (type_datum->flavor) {
+	case TYPE_TYPE:
+		if (!type_datum->primary)
+			sepol_type_set_flavor(handle, new_type,
+					      SEPOL_TYPE_ALIAS);
+		else
+			sepol_type_set_flavor(handle, new_type,
+					      SEPOL_TYPE_TYPE);
+		break;
+	case TYPE_ATTRIB:
+		sepol_type_set_flavor(handle, new_type, SEPOL_TYPE_ATTRIB);
+		break;
+	case TYPE_ALIAS:
+		sepol_type_set_flavor(handle, new_type, SEPOL_TYPE_ALIAS);
+		break;
+	default:
+		ERR(handle, "unknown type flavor");
+		goto err;
+	}
+
+	/* Copy types */
+	const ebitmap_t *subtypes_bitmap = NULL;
+	ebitmap_node_t *node;
+	uint32_t bit;
+	if (p->policy_type == POLICY_KERN) {
+		/*
+		 * In kernel policy, attribute type relations are stored in a
+		 * global bitmap. These tables are derived/rebuilt after
+		 * loading a binary policy (see policydb_read()/
+		 * expand_module()) and may be absent -- e.g. for a policydb
+		 * freshly created via sepol_policydb_create(), which
+		 * defaults to POLICY_KERN but has no maps yet; treat that
+		 * as "no membership information available" rather than
+		 * dereferencing a NULL array.
+		 */
+		if (type_datum->flavor == TYPE_ATTRIB) {
+			if (p->attr_type_map)
+				subtypes_bitmap =
+					&p->attr_type_map[type_datum->s.value -
+							  1];
+		} else {
+			if (p->type_attr_map)
+				subtypes_bitmap =
+					&p->type_attr_map[type_datum->s.value -
+							  1];
+		}
+	} else {
+		subtypes_bitmap = &type_datum->types;
+	}
+	if (subtypes_bitmap) {
+		ebitmap_for_each_positive_bit(subtypes_bitmap, node, bit) {
+			if (bit >= p->p_types.nprim)
+				goto err;
+			if (type_datum->s.value != bit + 1 &&
+			    sepol_type_add_subtype(handle, new_type,
+						   p->p_type_val_to_name[bit]))
+				goto err;
+		}
+	}
+
+	/* Copy flags */
+	if ((type_datum->flags & TYPE_FLAGS_PERMISSIVE ||
+	     /* Kernel policy stores the permissive flag separately, in
+	      * the policydb-wide permissive_map bitmap keyed by type
+	      * value, rather than in type_datum->flags. */
+	     (p->policy_type == POLICY_KERN &&
+	      ebitmap_get_bit(&p->permissive_map, type_datum->s.value))) &&
+	    sepol_type_set_flag(handle, new_type, SEPOL_TYPE_FLAGS_PERMISSIVE))
+		goto err;
+	if (type_datum->flags & TYPE_FLAGS_EXPAND_ATTR_TRUE &&
+	    sepol_type_set_flag(handle, new_type,
+				SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE))
+		goto err;
+	if (type_datum->flags & TYPE_FLAGS_EXPAND_ATTR_FALSE &&
+	    sepol_type_set_flag(handle, new_type,
+				SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE))
+		goto err;
+	if ((type_datum->flags & TYPE_FLAGS_NEVERAUDIT ||
+	     /* Stored separately in neveraudit_map for a kernel policy,
+	      * exactly as the permissive flag is above. */
+	     (p->policy_type == POLICY_KERN &&
+	      ebitmap_get_bit(&p->neveraudit_map, type_datum->s.value))) &&
+	    sepol_type_set_flag(handle, new_type, SEPOL_TYPE_FLAGS_NEVERAUDIT))
+		goto err;
+
+	/* Copy alias' primary name */
+	if (!type_datum->primary && type_datum->flavor == TYPE_TYPE) {
+		if (sepol_type_set_alias_of(
+			    handle, new_type,
+			    p->p_type_val_to_name[type_datum->s.value - 1]))
+			goto err;
+	} else if (type_datum->flavor == TYPE_ALIAS) {
+		if (type_datum->primary < 1 ||
+		    type_datum->primary > p->p_types.nprim)
+			goto err;
+		if (sepol_type_set_alias_of(
+			    handle, new_type,
+			    p->p_type_val_to_name[type_datum->primary - 1]))
+			goto err;
+	}
+
+	/* Copy bounds name */
+	if (type_datum->bounds &&
+	    (type_datum->bounds > p->p_types.nprim ||
+	     sepol_type_set_bounds(
+		     handle, new_type,
+		     p->p_type_val_to_name[type_datum->bounds - 1])))
+		goto err;
+
+	*type = new_type;
+	return STATUS_SUCCESS;
+
+err:
+	*type = NULL;
+	if (new_type)
+		sepol_type_free(new_type);
+
+	return STATUS_ERR;
+}
+
+DEFINE_VALUE_TO_NAME(sepol_type_value_to_name, "type", SYM_TYPES)
+
+int sepol_type_query_by_value(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      uint32_t value, sepol_type_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_TYPES) || value < 1 ||
+	    value > p->p.p_types.nprim) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	type_datum_t *type_datum = p->p.type_val_to_struct[value - 1];
+	if (!type_datum) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return type_datum_to_record(handle, &p->p, type_datum, NULL, response);
+}
+
+/* Return the number of types */
+int sepol_type_count(sepol_handle_t *handle __attribute__((unused)),
+		     const sepol_policydb_t *p, unsigned int *response)
+{
+	if (!p || !response)
+		return STATUS_ERR;
+
+	if (policydb_sym_unindexed(&p->p, SYM_TYPES) || !p->p.p_types.table) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = p->p.p_types.table->nel;
+	return STATUS_SUCCESS;
+}
+
+/* Check if the specified type exists */
+int sepol_type_exists(sepol_handle_t *handle __attribute__((unused)),
+		      const sepol_policydb_t *policydb,
+		      const sepol_type_key_t *key, int *response)
+{
+	if (!policydb || !response)
+		return STATUS_ERR;
+
+	const char *name;
+	sepol_type_key_unpack(key, &name);
+
+	if (policydb_sym_unindexed(&policydb->p, SYM_TYPES)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = name &&
+		    hashtab_search(policydb->p.p_types.table, name) != NULL;
+
+	return STATUS_SUCCESS;
+}
+
+/* Query a type - returns the type or NULL if not found */
+int sepol_type_query(sepol_handle_t *handle, const sepol_policydb_t *p,
+		     const sepol_type_key_t *key, sepol_type_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	const char *name;
+	sepol_type_key_unpack(key, &name);
+
+	if (!name) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_TYPES)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	type_datum_t *type_datum = hashtab_search(p->p.p_types.table, name);
+	if (!type_datum) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return type_datum_to_record(handle, &p->p, type_datum, name, response);
+}
+
+/* Iterators */
+int sepol_type_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_type_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		ERR(handle, "invalid argument to sepol_type_iter_create");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	sepol_type_iter_t *new = malloc(sizeof(sepol_type_iter_t));
+	if (!new) {
+		ERR(handle, "cannot allocate memory for sepol_type_iter_t");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	new->p = p;
+	if (!policydb_sym_unindexed(&p->p, SYM_TYPES)) {
+		hashtab_iter_init(p->p.p_types.table, &new->hashtab_iter);
+		new->count = p->p.p_types.table ? p->p.p_types.table->nel : 0;
+	} else {
+		hashtab_iter_init(NULL, &new->hashtab_iter);
+		new->count = 0;
+	}
+	*iter = new;
+
+	return STATUS_SUCCESS;
+}
+
+void sepol_type_iter_destroy(sepol_type_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_type_iter_get_count(const sepol_type_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_type_iter_next(sepol_handle_t *handle, sepol_type_iter_t *iter,
+			 sepol_type_t **item, int *has_next)
+{
+	char *key;
+	type_datum_t *datum;
+	int status;
+
+	if (!item || !has_next)
+		return STATUS_ERR;
+	*has_next = 0;
+	if (!iter) {
+		*item = NULL;
+		return STATUS_ERR;
+	}
+
+	hashtab_iter_next(&iter->hashtab_iter, &key, (hashtab_datum_t *)&datum);
+	if (!key) {
+		*item = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	status = type_datum_to_record(handle, &iter->p->p, datum, key, item);
+	if (status)
+		return status;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
-- 
2.56.1

