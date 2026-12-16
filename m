Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461727;
	b=t+6llW41rxB7P18ZklTRwC7FsdfuiOsvZUgHAQ9kXqGglyVH1lSwczDxUINP7loWlAch
	 wKPsqZgekfQybPQIBXs6oMwivIrMiVgfsjB6YaVnZJ2uQSX75mqCQOYutxDnYUlxmUZwi
	 gpjyGjoakqNsP3Pty2QQxSuGSMRvZa0Hc5b1GOCRyHGsOxcK+Tzhxvh+Gie+mMY7qrbwc
	 vw7JMnajOvO6kM39BbZtEMBJn3LpoFUMr9ITpD065yCwmVyaX34gEi4Iql+5L2k0SgVoy
	 8AgVf8YMBXXaLEbh1lvFLbN1eLVlnUevO6tBtVGFWMIJ/GvOfFKOPl+MDqN0TmUOoKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461727;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=/hbQeuhBPcw74dJrDqhAR8IVmEYzebntbR6M5x59X1k=;
	b=k0dj7CcpxkQsEiNKSilu9Ykzi6rBeIwfYZHN/TqBh5ZucLj9G3et097boc3IaxK11zTE
	 hfyVD6m3RjJP4V1E+EaF3pWLJrOIlIvPgC80vIlF9dPIH0zW6aW2/J2BAbd0zsSZnB+oF
	 WiEqwkL7C8Z4VikX79OWkC9fzKZfnwI/MpYPuK21t+drKy9n5Eb5ZMRHv3uq1ph1ujOQA
	 YOSSs125tjZfQFfoUAiys9U7P6EPAAes3+Jmm5cX8hACd8WGhVAPVZRT3sF3Okb0p9miX
	 H7EfzuZmqg6cGG+Q/S7qPobwuB8E8Hc74E4wBMdgQxrgZ5U6PaudaCqDJSeYKgtLKaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3J+yOF0;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3322F606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3322F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3J+yOF0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461725;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/hbQeuhBPcw74dJrDqhAR8IVmEYzebntbR6M5x59X1k=;
	b=G3J+yOF0kIZXoNLH28Cr6XDw/kEh2jj2V7WYxXt+QQUK0A12UnrIwr1MnDJ5WKI51jXIRw
	tyxGr6XkUApQM81v8/ZdJApaPlhcQ8fji0Itd97NmbZJiRWoPzHG5t81wxQR3w2UlA6tSf
	1Ck15OCTrqBDS6Gk/+lF9CDoomYy61E=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-410-oXYkJYyhNtiea6Vm9oyLzA-1; Wed,
 16 Dec 2026 22:55:22 +0000
X-MC-Unique: oXYkJYyhNtiea6Vm9oyLzA-1
X-Mimecast-MFC-AGG-ID: oXYkJYyhNtiea6Vm9oyLzA_1797461722
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE7431956096
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:21 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3DC7F1956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:21 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 03/17] libsepol: add public type record structure and iterator
Date: Wed, 16 Dec 2026 23:55:01 +0100
Message-ID: <20261216225515.837661-4-jjanasek@redhat.com>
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

Introduce sepol_type_t with a getter API for a type's name,
flavor (type/attribute/alias), alias target, bounds, subtype
(attribute membership) list, and flag bits, without exposing
type_datum_t. The flags are SEPOL_TYPE_FLAGS_PERMISSIVE and
SEPOL_TYPE_FLAGS_NEVERAUDIT. There are no flags for expandattribute:
no policy file stores them, so a policy that was read never has them.

There is deliberately no accessor for a type's numeric value: callers
are only meant to obtain a value from a value-returning API, never to
mint one. Add sepol_type_iter for iterating all types in a policy via
the hashtab iterator, sepol_type_count(), sepol_type_exists() and
sepol_type_query() for the usual lookup-by-key operations, plus
sepol_type_value_to_name() and sepol_type_query_by_value() for
resolving a 1-based type value without touching internal symtab
structures.

Type iteration yields aliases as records of their own, with flavor
SEPOL_TYPE_ALIAS. An alias reports the flags of its primary type as well
as its own: a checkmodule from before the permissive and neveraudit
statements honored optional blocks sets the flag of "permissive ALIAS;"
on the alias, a newer one on the primary type, and on a kernel policy
the lookup by value gives the primary's flags. type_record.h notes that
with an older module the primary type itself is not marked on the base.
An alias without bounds of its own reports those of its primary type. A
missing name for an alias's primary type or for a type's bounds makes
the lookup fail rather than return a record without it.
sepol_type_count() counts types, attributes and aliases, so it can
exceed the number of type values; types.h says so.

Only the getters, clone, free and the key functions are public. The
library builds type records itself, so the constructor and setters
are declared in the uninstalled src/type_record_internal.h. The
SEPOL_TYPE_* flavors and flags are static_assert()ed equal to the
internal ones.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/type_record.h |  88 +++++++
 libsepol/include/sepol/types.h       | 110 ++++++++
 libsepol/src/type_record.c           | 370 +++++++++++++++++++++++++++
 libsepol/src/type_record_internal.h  |  33 +++
 libsepol/src/types.c                 | 355 +++++++++++++++++++++++++
 5 files changed, 956 insertions(+)
 create mode 100644 libsepol/include/sepol/type_record.h
 create mode 100644 libsepol/include/sepol/types.h
 create mode 100644 libsepol/src/type_record.c
 create mode 100644 libsepol/src/type_record_internal.h
 create mode 100644 libsepol/src/types.c

diff --git a/libsepol/include/sepol/type_record.h b/libsepol/include/sepol/type_record.h
new file mode 100644
index 00000000..939f80a0
--- /dev/null
+++ b/libsepol/include/sepol/type_record.h
@@ -0,0 +1,88 @@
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
+/* A NULL type also gives 0, which is SEPOL_TYPE_TYPE. */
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
+/*
+ * Flags. An alias reports the flags of its primary type as well as its own.
+ * On a base or module policy built by a checkmodule from before the
+ * permissive and neveraudit statements honored optional blocks, such a
+ * statement for an alias marks only the alias, not its primary type; the
+ * kernel policy expanded from it marks both.
+ */
+#define SEPOL_TYPE_FLAGS_PERMISSIVE (1 << 0)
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
index 00000000..515d6af8
--- /dev/null
+++ b/libsepol/include/sepol/types.h
@@ -0,0 +1,110 @@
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
+/*
+ * Return the number of entries in the type symbol table: types, attributes
+ * and aliases, the same entries that the iterator returns. This is not the
+ * number of type values and can exceed it, since an alias in a kernel or
+ * base policy shares the value of its primary type: a loop over 1..count
+ * with sepol_type_value_to_name() can fail.
+ */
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
+ * policydb's format: for source-format (SEPOL_POLICY_BASE or
+ * SEPOL_POLICY_MOD) policydbs they are read directly off the type; for
+ * kernel-format (SEPOL_POLICY_KERN) policydbs they come from the attribute
+ * tables built when the policy is read or expanded. On a kernel policy an
+ * attribute that "expandattribute" expanded has no members, and its former
+ * members do not list it.
+ *
+ * In a module, an alias of a type that the module only requires has a
+ * value of its own, so other records of the module (attribute members,
+ * role types, bounds) can name the alias rather than the type; linking
+ * resolves it.
+ *
+ * For a plain (non-attribute) type the attributes it belongs to are reported
+ * only for kernel-format policydbs. In a source-format policydb the
+ * membership is recorded on the attribute, not on the type, so the same type
+ * reports an empty set. On a kernel-format policydb an alias reports the
+ * attributes of its primary type.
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
+/* Query a type by value - returns the type or NULL if not found. On a
+ * kernel or base policy an alias shares its primary type's value, so the
+ * value of an alias gives the primary type's record. */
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
+ * significant allocation cost for a full walk.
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
index 00000000..3f28ddd8
--- /dev/null
+++ b/libsepol/src/type_record.c
@@ -0,0 +1,370 @@
+#include <sepol/type_record.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+#include "sepol/policydb/util.h"
+#include "debug.h"
+#include "type_record_internal.h"
+#include "iter_helpers.h"
+#include <assert.h>
+#include <sepol/policydb/policydb.h>
+
+/*
+ * These public values repeat internal ones from the sepol/policydb/
+ * headers, which callers of the public API do not include. Keep the two
+ * in step.
+ */
+#define SEPOL_SAME_VALUE(pub, internal) \
+	static_assert((pub) == (internal), #pub " != " #internal)
+SEPOL_SAME_VALUE(SEPOL_TYPE_TYPE, TYPE_TYPE);
+SEPOL_SAME_VALUE(SEPOL_TYPE_ATTRIB, TYPE_ATTRIB);
+SEPOL_SAME_VALUE(SEPOL_TYPE_ALIAS, TYPE_ALIAS);
+SEPOL_SAME_VALUE(SEPOL_TYPE_FLAGS_PERMISSIVE, TYPE_FLAGS_PERMISSIVE);
+SEPOL_SAME_VALUE(SEPOL_TYPE_FLAGS_NEVERAUDIT, TYPE_FLAGS_NEVERAUDIT);
+#undef SEPOL_SAME_VALUE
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
index 00000000..2d177e32
--- /dev/null
+++ b/libsepol/src/types.c
@@ -0,0 +1,355 @@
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
+	/*
+	 * Copy flags. An alias reports the flags of its primary type as well
+	 * as its own: a checkmodule from before the permissive and neveraudit
+	 * statements honored optional blocks set the flag of "permissive
+	 * ALIAS;" on the alias's datum, a newer one on the primary's. On a
+	 * kernel policy the lookup by value below already gives the primary's.
+	 */
+	const type_datum_t *primary_datum = type_datum;
+	uint32_t primary_value = 0;
+	if (type_datum->flavor == TYPE_TYPE && !type_datum->primary)
+		primary_value = type_datum->s.value;
+	else if (type_datum->flavor == TYPE_ALIAS)
+		primary_value = type_datum->primary;
+	if (primary_value >= 1 && primary_value <= p->p_types.nprim &&
+	    p->type_val_to_struct && p->type_val_to_struct[primary_value - 1])
+		primary_datum = p->type_val_to_struct[primary_value - 1];
+	/*
+	 * A kernel policy keeps the permissive and neveraudit flags in the
+	 * policydb-wide permissive_map and neveraudit_map, keyed by type
+	 * value, rather than in the type's flags.
+	 */
+	const uint32_t type_flags = type_datum->flags | primary_datum->flags;
+	const int is_kern = p->policy_type == POLICY_KERN;
+	if (((type_flags & TYPE_FLAGS_PERMISSIVE) ||
+	     (is_kern &&
+	      ebitmap_get_bit(&p->permissive_map, type_datum->s.value))) &&
+	    sepol_type_set_flag(handle, new_type, SEPOL_TYPE_FLAGS_PERMISSIVE))
+		goto err;
+	if (((type_flags & TYPE_FLAGS_NEVERAUDIT) ||
+	     (is_kern &&
+	      ebitmap_get_bit(&p->neveraudit_map, type_datum->s.value))) &&
+	    sepol_type_set_flag(handle, new_type, SEPOL_TYPE_FLAGS_NEVERAUDIT))
+		goto err;
+
+	/* Copy alias' primary name */
+	if (!type_datum->primary && type_datum->flavor == TYPE_TYPE) {
+		const char *pname =
+			p->p_type_val_to_name[type_datum->s.value - 1];
+
+		if (!pname || sepol_type_set_alias_of(handle, new_type, pname))
+			goto err;
+	} else if (type_datum->flavor == TYPE_ALIAS) {
+		const char *pname;
+
+		if (type_datum->primary < 1 ||
+		    type_datum->primary > p->p_types.nprim)
+			goto err;
+		pname = p->p_type_val_to_name[type_datum->primary - 1];
+		if (!pname || sepol_type_set_alias_of(handle, new_type, pname))
+			goto err;
+	}
+
+	/* Copy bounds name. An alias without bounds of its own has those of
+	 * its primary type, as it has its flags. */
+	const uint32_t bounds = type_datum->bounds ? type_datum->bounds :
+						     primary_datum->bounds;
+	if (bounds) {
+		const char *bname;
+
+		if (bounds > p->p_types.nprim)
+			goto err;
+		bname = p->p_type_val_to_name[bounds - 1];
+		if (!bname || sepol_type_set_bounds(handle, new_type, bname))
+			goto err;
+	}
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

