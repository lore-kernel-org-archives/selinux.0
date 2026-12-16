Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461730;
	b=fzu5y5Txywqgx68XJqd7cA3nyIiZ7DSqz49MsdOp/TaiEy8V+xsjAqhQwSIzwWdC1QYE
	 Ik2fnwOzeyFs2a1qUqTcsoqd+qbZkbavsnsEj7zaToHJ+9yZYNjTZBPZyM3BEUnqR+sjW
	 lqRKN3266Mci7+n/TX9Rx3VNsVfXjp2jTvXzBFbSmHjBVjYR36Zg5MexmTRH3bOo6i05T
	 LBadwwoSXb+a5cV2oBrTcYRHT51tbVGukwhRxuCq8QeBF/5uOISJZV5l/JPNluE8FL78c
	 l5ahB6rcUD6hbl4fR97EjNTzcBpussICtScmjWRit3MQJEob4WRcJNW6UylU/cW6OXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ozuXr0ZIBaicoRTo68I2DOPoswdS2rDWxQsd9lpRRXE=;
	b=5rdJkcm8y5eCHfAzMo7jLo923vTmefmji+rS1A2B82r+Z5tmke7cudVWeT4xCVSrXu0U
	 SwWrqUrqs19029U3XpSFiBlN1RVnEzUMmkicEdV7+7j+ZWe7ioc5CPiey4evvbvEVEYAS
	 cefq82Vvw6p8OSjNHlcLLidcHdYT+89CUO83yqUOIOoqGd3ascTS6sxQfOopriQzinxYh
	 x4ANBQczY0zpN8Jbgw2JgG9IO1qHwlvydubOuzcew7XU4Fw8GLhnanF+KMvV5tWKt83xC
	 TwWpO2zGvHDhkvBgxCmQWaUKx7BZIfayTHZpxs02qZtfwLxlIg2JBV1yd2dijrZBOQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="fsD/WFrc";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778CD606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778CD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fsD/WFrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461728;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ozuXr0ZIBaicoRTo68I2DOPoswdS2rDWxQsd9lpRRXE=;
	b=fsD/WFrcH+7w4iHUXKL7q1UN4GPZqm9wCZnGiUNdDRFrIExbj2Kc0htAMq1eHWmBX975jA
	biQmipv6w6b7WReizijVsdz/BtYWZ88qjwx2zU0z20hVrYOicbRn0gKIre5Q9myKnSvTsA
	2+Ec73IkLto2WvkebIVvp+6vEgbq8kU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-29-eFR97m7GNWi56RNyPJSRCA-1; Wed,
 16 Dec 2026 22:55:26 +0000
X-MC-Unique: eFR97m7GNWi56RNyPJSRCA-1
X-Mimecast-MFC-AGG-ID: eFR97m7GNWi56RNyPJSRCA_1797461725
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 507491800488
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:25 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 65E94195608B
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:24 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 06/17] libsepol: add public role record structure and iterator
Date: Wed, 16 Dec 2026 23:55:04 +0100
Message-ID: <20261216225515.837661-7-jjanasek@redhat.com>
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

Introduce sepol_role_t with a getter API for a role's name,
type membership, subrole (role-attribute membership) list, bounds, and
flavor, without exposing role_datum_t. As with sepol_type_t there is
no accessor for the numeric value, and none for the dominance set.

Add sepol_role_iter for iterating all roles in a policy, together
with sepol_role_count(), sepol_role_exists() and sepol_role_query()
for the usual lookup-by-key operations, and
sepol_role_value_to_name()/sepol_role_query_by_value() for resolving
a 1-based role value.

The bounds field is carried through the record and the iterator for
completeness, but note it is not reachable from a checkpolicy source
policy: the grammar has no rolebounds production, so only CIL sets it.
The tests set it directly rather than reading it from a policy. A
missing name for a role's bounds makes the lookup fail rather than
return a record without it.

A role record reports the role's resolved set of concrete types, not
its type set as written. On a base or module policy an attribute can
still contain other attributes, which only expand_module() flattens,
so the record code flattens nested attributes itself before
subtracting the negative set. It does not use type_set_expand() for
this: that only expands one level, which is enough for kernel
policies, so { OUTER -TYPE3 } with ATTR1 nested in OUTER would yield
the unexpanded ATTR1. The flattening is iterative, so a deeply nested
chain in an untrusted module cannot exhaust the stack, and it expands
each attribute once, so a cycle terminates. A test checks that, for a
policy without optional blocks, the base and the expanded policy give
the same answer, and another that a cycle (which only a base policy
can hold) resolves. On a base or module policy, the types and subroles
that an optional block adds to a role are not reported; a later patch
documents this in sepol/policydb.h.

role_datum_to_record() checks the type name index at the point of
use rather than up front, for the same reason user_to_record() does:
a role with an empty type set must stay retrievable on a policydb
whose type symbol space is unindexed, or count()/exists() could
report a role that query() refuses to return.

As for types, the constructor and setters are internal
(src/role_record_internal.h), and the SEPOL_ROLE_* flavors are
static_assert()ed equal to the internal ones.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/role_record.h          |  80 ++++
 libsepol/include/sepol/roles.h                |  76 ++++
 libsepol/src/role_record.c                    | 332 ++++++++++++++
 libsepol/src/role_record_internal.h           |  31 ++
 libsepol/src/roles.c                          | 411 ++++++++++++++++++
 libsepol/tests/policies/test-iter/iter.conf   |   2 +
 .../tests/policies/test-iter/nested-attr.conf |  44 ++
 .../policies/test-iter/nested-cycle.conf      |  44 ++
 libsepol/tests/test-iter-roles.c              | 318 ++++++++++++++
 libsepol/tests/test-iter-roles.h              |   9 +
 libsepol/tests/test-iter.c                    |  13 +
 11 files changed, 1360 insertions(+)
 create mode 100644 libsepol/include/sepol/role_record.h
 create mode 100644 libsepol/include/sepol/roles.h
 create mode 100644 libsepol/src/role_record.c
 create mode 100644 libsepol/src/role_record_internal.h
 create mode 100644 libsepol/src/roles.c
 create mode 100644 libsepol/tests/policies/test-iter/nested-attr.conf
 create mode 100644 libsepol/tests/policies/test-iter/nested-cycle.conf
 create mode 100644 libsepol/tests/test-iter-roles.c
 create mode 100644 libsepol/tests/test-iter-roles.h

diff --git a/libsepol/include/sepol/role_record.h b/libsepol/include/sepol/role_record.h
new file mode 100644
index 00000000..2567c2c6
--- /dev/null
+++ b/libsepol/include/sepol/role_record.h
@@ -0,0 +1,80 @@
+#ifndef _SEPOL_ROLE_RECORD_H_
+#define _SEPOL_ROLE_RECORD_H_
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+struct sepol_role;
+typedef struct sepol_role sepol_role_t;
+struct sepol_role_key;
+typedef struct sepol_role_key sepol_role_key_t;
+
+/* Key */
+extern int sepol_role_key_create(sepol_handle_t *handle, const char *name,
+				 sepol_role_key_t **key);
+extern void sepol_role_key_unpack(const sepol_role_key_t *key,
+				  const char **name);
+extern int sepol_role_key_extract(sepol_handle_t *handle,
+				  const sepol_role_t *role,
+				  sepol_role_key_t **key);
+extern void sepol_role_key_free(sepol_role_key_t *key);
+
+extern int sepol_role_compare(const sepol_role_t *role,
+			      const sepol_role_key_t *key);
+extern int sepol_role_compare2(const sepol_role_t *role,
+			       const sepol_role_t *role2);
+
+/* Role name */
+extern const char *sepol_role_get_name(const sepol_role_t *role);
+
+/*
+ * Authorized types
+ *
+ * sepol_role_get_types() returns a freshly allocated array of pointers
+ * that are BORROWED from the role: the strings themselves still belong
+ * to it. free() the array when done, never its elements, and do not use
+ * it after sepol_role_free() on the same role.
+ */
+extern int sepol_role_has_type(const sepol_role_t *role, const char *type);
+extern int sepol_role_get_types(sepol_handle_t *handle,
+				const sepol_role_t *role, const char ***types,
+				uint32_t *num_types);
+
+/* Bounds role */
+extern const char *sepol_role_get_bounds(const sepol_role_t *role);
+
+/* Flavor */
+#define SEPOL_ROLE_ROLE 0
+#define SEPOL_ROLE_ATTRIB 1
+/* A NULL role also gives 0, which is SEPOL_ROLE_ROLE. */
+extern uint32_t sepol_role_get_flavor(const sepol_role_t *role);
+
+/*
+ * Subroles in attribute
+ *
+ * Same ownership rules as sepol_role_get_types() above: the returned
+ * array is the caller's to free(), the strings in it are not, and the
+ * strings are valid until sepol_role_free().
+ */
+/* Only a role attribute has subroles. A kernel policy read from a file
+ * has no role attributes, so its roles have none. */
+extern int sepol_role_get_subroles(sepol_handle_t *handle,
+				   const sepol_role_t *role,
+				   const char ***subroles,
+				   uint32_t *num_subroles);
+
+/* Clone/Destroy */
+extern int sepol_role_clone(sepol_handle_t *handle, const sepol_role_t *role,
+			    sepol_role_t **role_ptr);
+extern void sepol_role_free(sepol_role_t *role);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/roles.h b/libsepol/include/sepol/roles.h
new file mode 100644
index 00000000..a0d347eb
--- /dev/null
+++ b/libsepol/include/sepol/roles.h
@@ -0,0 +1,76 @@
+#ifndef _SEPOL_ROLES_H_
+#define _SEPOL_ROLES_H_
+
+#include <sepol/policydb.h>
+#include <sepol/role_record.h>
+#include <sepol/handle.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+struct sepol_role_iter;
+typedef struct sepol_role_iter sepol_role_iter_t;
+
+/*
+ * Return the number of roles, including role attributes. A kernel policy
+ * read from a file has no role attributes, but checkpolicy leaves an unused
+ * role value for each one, so the count can be smaller than the highest
+ * role value: a loop over 1..count with sepol_role_value_to_name() can
+ * fail and miss roles.
+ */
+extern int sepol_role_count(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    unsigned int *response);
+
+/* Check if the specified role exists */
+extern int sepol_role_exists(sepol_handle_t *handle, const sepol_policydb_t *p,
+			     const sepol_role_key_t *key, int *response);
+
+/* Query a role - returns the role or NULL if not found */
+extern int sepol_role_query(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    const sepol_role_key_t *key,
+			    sepol_role_t **response);
+
+/* Resolve a role value to its name.  Returns non-zero on invalid value,
+ * including a value that no role uses: a kernel policy built by
+ * checkpolicy has one for each role attribute, which it does not keep.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_role_value_to_name(sepol_handle_t *handle,
+				    const sepol_policydb_t *p, uint32_t value,
+				    const char **name);
+
+/* Query a role by value - returns the role or NULL if not found */
+extern int sepol_role_query_by_value(sepol_handle_t *handle,
+				     const sepol_policydb_t *p, uint32_t value,
+				     sepol_role_t **response);
+
+/*
+ * Iterating roles. Iteration order follows ascending role value. Values
+ * need not follow declaration order: when checkpolicy builds a kernel
+ * policy it assigns them in hash order.
+ *
+ * Ownership: each successful sepol_role_iter_next() that produces an
+ * item heap-allocates a fresh caller-owned sepol_role_t (free with
+ * sepol_role_free()), including strdup'd type/subrole name lists.
+ * Exhaustion: on success *_next() returns 0 and sets *has_next to
+ * 1 when an item was produced, or 0 when the iterator is exhausted.
+ * *item is additionally set to NULL on exhaustion, so either signal
+ * may be tested. Returns non-zero on error.
+ */
+extern int sepol_role_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_role_iter_t **iter);
+extern void sepol_role_iter_destroy(sepol_role_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_role_iter_get_count(const sepol_role_iter_t *iter);
+extern int sepol_role_iter_next(sepol_handle_t *handle, sepol_role_iter_t *iter,
+				sepol_role_t **item, int *has_next);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/role_record.c b/libsepol/src/role_record.c
new file mode 100644
index 00000000..051f19a2
--- /dev/null
+++ b/libsepol/src/role_record.c
@@ -0,0 +1,332 @@
+#include <sepol/role_record.h>
+
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include "sepol/policydb/util.h"
+#include "debug.h"
+#include "role_record_internal.h"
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
+SEPOL_SAME_VALUE(SEPOL_ROLE_ROLE, ROLE_ROLE);
+SEPOL_SAME_VALUE(SEPOL_ROLE_ATTRIB, ROLE_ATTRIB);
+#undef SEPOL_SAME_VALUE
+
+struct sepol_role {
+	char *name; /* role name */
+	char **types; /* authorized types */
+	uint32_t num_types;
+	char *bounds; /* bounded role */
+	uint32_t flavor; /* role or attribute */
+	char **subroles; /* roles within attribute */
+	uint32_t num_subroles;
+};
+
+struct sepol_role_key {
+	char *name;
+};
+
+/* Key */
+int sepol_role_key_create(sepol_handle_t *handle, const char *name,
+			  sepol_role_key_t **key)
+{
+	if (!key)
+		return STATUS_ERR;
+	if (!name) {
+		ERR(handle, "name is NULL");
+		*key = NULL;
+		return STATUS_ERR;
+	}
+	sepol_role_key_t *tmp_key = malloc(sizeof(sepol_role_key_t));
+	if (!tmp_key)
+		goto omem;
+	tmp_key->name = strdup(name);
+	if (!tmp_key->name)
+		goto omem;
+
+	*key = tmp_key;
+	return STATUS_SUCCESS;
+
+omem:
+	ERR(handle, "out of memory");
+	free(tmp_key);
+	*key = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_role_key_unpack(const sepol_role_key_t *key, const char **name)
+{
+	if (name)
+		*name = key ? key->name : NULL;
+}
+
+int sepol_role_key_extract(sepol_handle_t *handle, const sepol_role_t *role,
+			   sepol_role_key_t **key)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	if (!role->name) {
+		ERR(handle, "role name is NULL");
+		return STATUS_ERR;
+	}
+	return sepol_role_key_create(handle, role->name, key);
+}
+
+void sepol_role_key_free(sepol_role_key_t *key)
+{
+	if (!key)
+		return;
+	free(key->name);
+	free(key);
+}
+
+int sepol_role_compare(const sepol_role_t *role, const sepol_role_key_t *key)
+{
+	if (!role || !key || !role->name || !key->name)
+		return -1;
+	return strcmp(role->name, key->name);
+}
+
+int sepol_role_compare2(const sepol_role_t *role, const sepol_role_t *role2)
+{
+	if (!role || !role2 || !role->name || !role2->name)
+		return -1;
+	return strcmp(role->name, role2->name);
+}
+
+/* Role name */
+const char *sepol_role_get_name(const sepol_role_t *role)
+{
+	return role ? role->name : NULL;
+}
+
+int sepol_role_set_name(sepol_handle_t *handle, sepol_role_t *role,
+			const char *name)
+{
+	if (!role || !name) {
+		ERR(handle, "role or name is NULL");
+		return STATUS_ERR;
+	}
+	char *tmp_name = strdup(name);
+	if (!tmp_name) {
+		ERR(handle, "out of memory, could not set name");
+		return STATUS_ERR;
+	}
+	free(role->name);
+	role->name = tmp_name;
+	return STATUS_SUCCESS;
+}
+
+/* Authorized types */
+int sepol_role_has_type(const sepol_role_t *role, const char *type)
+{
+	if (!role)
+		return 0;
+	return string_list_contains(role->types, role->num_types, type);
+}
+
+int sepol_role_get_types(sepol_handle_t *handle, const sepol_role_t *role,
+			 const char ***types, uint32_t *num_types)
+{
+	if (!types || !num_types)
+		return STATUS_ERR;
+	if (!role) {
+		*types = NULL;
+		*num_types = 0;
+		return STATUS_ERR;
+	}
+	return string_list_scopy(handle, role->types, role->num_types, types,
+				 num_types);
+}
+
+int sepol_role_add_type(sepol_handle_t *handle, sepol_role_t *role,
+			const char *type)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_add_unique(handle, &role->types, &role->num_types,
+				      type);
+}
+
+int sepol_role_del_type(sepol_handle_t *handle, sepol_role_t *role,
+			const char *type)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_del(role->types, &role->num_types, type);
+}
+
+/* Bounds role */
+const char *sepol_role_get_bounds(const sepol_role_t *role)
+{
+	return role ? role->bounds : NULL;
+}
+
+int sepol_role_set_bounds(sepol_handle_t *handle, sepol_role_t *role,
+			  const char *bounds)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+
+	if (!bounds) {
+		free(role->bounds);
+		role->bounds = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	char *tmp_bounds = strdup(bounds);
+	if (!tmp_bounds) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+
+	free(role->bounds);
+	role->bounds = tmp_bounds;
+
+	return STATUS_SUCCESS;
+}
+
+/* Flavor */
+uint32_t sepol_role_get_flavor(const sepol_role_t *role)
+{
+	return role ? role->flavor : 0;
+}
+
+int sepol_role_set_flavor(sepol_handle_t *handle, sepol_role_t *role,
+			  uint32_t flavor)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	role->flavor = flavor;
+	return STATUS_SUCCESS;
+}
+
+/* Subroles in attribute */
+int sepol_role_get_subroles(sepol_handle_t *handle, const sepol_role_t *role,
+			    const char ***subroles, uint32_t *num_subroles)
+{
+	if (!subroles || !num_subroles)
+		return STATUS_ERR;
+	if (!role) {
+		*subroles = NULL;
+		*num_subroles = 0;
+		return STATUS_ERR;
+	}
+	return string_list_scopy(handle, role->subroles, role->num_subroles,
+				 subroles, num_subroles);
+}
+
+int sepol_role_add_subrole(sepol_handle_t *handle, sepol_role_t *role,
+			   const char *subrole)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_add_unique(handle, &role->subroles,
+				      &role->num_subroles, subrole);
+}
+
+int sepol_role_del_subrole(sepol_handle_t *handle, sepol_role_t *role,
+			   const char *subrole)
+{
+	if (!role) {
+		ERR(handle, "role is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_del(role->subroles, &role->num_subroles, subrole);
+}
+
+/* Create/Clone/Destroy */
+int sepol_role_create(sepol_handle_t *handle, sepol_role_t **role_ptr)
+{
+	sepol_role_t *tmp;
+
+	if (!role_ptr)
+		return STATUS_ERR;
+
+	tmp = malloc(sizeof(sepol_role_t));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*role_ptr = NULL;
+		return STATUS_ERR;
+	}
+	memset(tmp, 0, sizeof(sepol_role_t));
+	*role_ptr = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_role_clone(sepol_handle_t *handle, const sepol_role_t *role,
+		     sepol_role_t **role_ptr)
+{
+	if (!role_ptr)
+		return STATUS_ERR;
+	if (!role) {
+		*role_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_role_t *tmp = NULL;
+	if (sepol_role_create(handle, &tmp))
+		goto err;
+
+	if (sepol_role_set_name(handle, tmp, role->name))
+		goto err;
+	for (size_t i = 0; i < role->num_types; i++) {
+		if (sepol_role_add_type(handle, tmp, role->types[i]))
+			goto err;
+	}
+	if (sepol_role_set_bounds(handle, tmp, role->bounds))
+		goto err;
+	for (size_t i = 0; i < role->num_subroles; i++) {
+		if (sepol_role_add_subrole(handle, tmp, role->subroles[i]))
+			goto err;
+	}
+
+	if (sepol_role_set_flavor(handle, tmp, role->flavor))
+		goto err;
+
+	*role_ptr = tmp;
+	return STATUS_SUCCESS;
+
+err:
+	sepol_role_free(tmp);
+	*role_ptr = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_role_free(sepol_role_t *role)
+{
+	if (!role)
+		return;
+
+	free(role->name);
+	for (size_t i = 0; i < role->num_types; i++)
+		free(role->types[i]);
+	free(role->types);
+	free(role->bounds);
+	for (size_t i = 0; i < role->num_subroles; i++)
+		free(role->subroles[i]);
+	free(role->subroles);
+	free(role);
+}
diff --git a/libsepol/src/role_record_internal.h b/libsepol/src/role_record_internal.h
new file mode 100644
index 00000000..0f8be0af
--- /dev/null
+++ b/libsepol/src/role_record_internal.h
@@ -0,0 +1,31 @@
+#ifndef _SEPOL_ROLE_RECORD_INTERNAL_H_
+#define _SEPOL_ROLE_RECORD_INTERNAL_H_
+
+/*
+ * Constructors and mutators for the role records. The library builds
+ * these records itself; only their getters, clone, free and key
+ * functions are public. Not installed.
+ */
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+#include <sepol/role_record.h>
+
+extern int sepol_role_set_name(sepol_handle_t *handle, sepol_role_t *role,
+			       const char *name);
+extern int sepol_role_add_type(sepol_handle_t *handle, sepol_role_t *role,
+			       const char *type);
+extern int sepol_role_del_type(sepol_handle_t *handle, sepol_role_t *role,
+			       const char *type);
+extern int sepol_role_set_bounds(sepol_handle_t *handle, sepol_role_t *role,
+				 const char *bounds);
+extern int sepol_role_set_flavor(sepol_handle_t *handle, sepol_role_t *role,
+				 uint32_t flavor);
+extern int sepol_role_add_subrole(sepol_handle_t *handle, sepol_role_t *role,
+				  const char *subrole);
+extern int sepol_role_del_subrole(sepol_handle_t *handle, sepol_role_t *role,
+				  const char *subrole);
+extern int sepol_role_create(sepol_handle_t *handle, sepol_role_t **role_ptr);
+
+#endif
diff --git a/libsepol/src/roles.c b/libsepol/src/roles.c
new file mode 100644
index 00000000..fe892b51
--- /dev/null
+++ b/libsepol/src/roles.c
@@ -0,0 +1,411 @@
+#include <sepol/roles.h>
+
+#include <stddef.h>
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/policydb.h>
+
+#include "debug.h"
+#include "role_record_internal.h"
+#include "private.h"
+
+struct sepol_role_iter {
+	const policydb_t *policydb;
+	uint32_t idx;
+	/* Upper bound on idx; 0 when the index is not built. */
+	uint32_t nprim;
+	size_t count;
+};
+
+/*
+ * Add the concrete types in `in` to `out`, expanding attributes through
+ * any depth of nesting. On a kernel policy an attribute's members are
+ * always concrete types, but on a base or module policy an attribute
+ * can contain other attributes (typeattribute ATTR1 OUTER), which are
+ * only flattened at expand time. The walk is iterative, so a deeply
+ * nested chain in an untrusted module cannot exhaust the stack, and
+ * `seen` makes each attribute be expanded once, which also stops cycles.
+ *
+ * A value with no type_val_to_struct entry is an error in the positive
+ * set and a plain type in the negative one (negative != 0), as in
+ * type_set_expand().
+ */
+static int flatten_types(const policydb_t *p, const ebitmap_t *in,
+			 ebitmap_t *out, int negative)
+{
+	ebitmap_t pending, seen, next;
+	ebitmap_node_t *node;
+	const type_datum_t *type;
+	uint32_t i;
+	int rc = -1;
+
+	ebitmap_init(&seen);
+	ebitmap_init(&next);
+	if (ebitmap_cpy(&pending, in))
+		goto out;
+
+	while (!ebitmap_is_empty(&pending)) {
+		ebitmap_for_each_positive_bit(&pending, node, i) {
+			if (ebitmap_get_bit(&seen, i))
+				continue;
+			if (ebitmap_set_bit(&seen, i, 1))
+				goto out;
+			if (i >= p->p_types.nprim || !p->type_val_to_struct)
+				goto out;
+			type = p->type_val_to_struct[i];
+			if (!type && !negative)
+				goto out;
+			if (type && type->flavor == TYPE_ATTRIB) {
+				if (ebitmap_union(&next, &type->types))
+					goto out;
+			} else if (ebitmap_set_bit(out, i, 1)) {
+				goto out;
+			}
+		}
+		ebitmap_destroy(&pending);
+		pending = next;
+		ebitmap_init(&next);
+	}
+	rc = 0;
+out:
+	ebitmap_destroy(&pending);
+	ebitmap_destroy(&next);
+	ebitmap_destroy(&seen);
+	return rc;
+}
+
+static int is_concrete_type(const policydb_t *p, uint32_t i)
+{
+	return !p->type_val_to_struct[i] ||
+	       p->type_val_to_struct[i]->flavor != TYPE_ATTRIB;
+}
+
+/*
+ * Resolve a role's type set to concrete types, with the same semantics
+ * as type_set_expand(set, t, p, 1) but with nested attributes flattened
+ * before the negative set is subtracted. On a kernel policy the result
+ * is identical to type_set_expand(). `t` is always initialized.
+ */
+static int role_types_resolve(const policydb_t *p, const type_set_t *set,
+			      ebitmap_t *t)
+{
+	ebitmap_t types, neg;
+	uint32_t i;
+	int rc = -1;
+
+	ebitmap_init(t);
+	ebitmap_init(&types);
+	ebitmap_init(&neg);
+
+	if (flatten_types(p, &set->types, &types, 0))
+		goto out;
+	if (flatten_types(p, &set->negset, &neg, 1))
+		goto out;
+
+	if ((set->flags & (TYPE_STAR | TYPE_COMP)) && !p->type_val_to_struct)
+		goto out;
+
+	if (set->flags & TYPE_STAR) {
+		for (i = 0; i < p->p_types.nprim; i++) {
+			if (ebitmap_get_bit(&neg, i) || !is_concrete_type(p, i))
+				continue;
+			if (ebitmap_set_bit(t, i, 1))
+				goto out;
+		}
+		rc = 0;
+		goto out;
+	}
+
+	if (ebitmap_andnot(t, &types, &neg, p->p_types.nprim))
+		goto out;
+
+	if (set->flags & TYPE_COMP) {
+		for (i = 0; i < p->p_types.nprim; i++) {
+			if (!is_concrete_type(p, i))
+				continue;
+			if (ebitmap_set_bit(t, i, !ebitmap_get_bit(t, i)))
+				goto out;
+		}
+	}
+	rc = 0;
+
+out:
+	ebitmap_destroy(&types);
+	ebitmap_destroy(&neg);
+	return rc;
+}
+
+static int role_datum_to_record(sepol_handle_t *handle,
+				const policydb_t *policydb,
+				const role_datum_t *role_datum,
+				sepol_role_t **record)
+{
+	sepol_role_t *new_role = NULL;
+
+	if (role_datum->s.value == 0 ||
+	    role_datum->s.value > policydb->p_roles.nprim) {
+		*record = NULL;
+		return STATUS_ERR;
+	}
+
+	/*
+	 * The type names are checked where they are used below, as in
+	 * user_to_record(): a role without types must stay retrievable.
+	 */
+	if (policydb_sym_unindexed(policydb, SYM_ROLES)) {
+		ERR(handle, "policy symbol indexes are not built");
+		*record = NULL;
+		return STATUS_ERR;
+	}
+
+	if (sepol_role_create(handle, &new_role))
+		goto err;
+
+	if (sepol_role_set_name(
+		    handle, new_role,
+		    policydb->p_role_val_to_name[role_datum->s.value - 1]))
+		goto err;
+
+	/*
+	 * role_datum->types is the type set as written in the policy:
+	 * positive and negative members, "*"/"~" flags and, on a base or
+	 * module policy, attributes that may themselves contain attributes.
+	 * Report the resolved set of concrete types instead.
+	 */
+	ebitmap_t expanded_types;
+	if (role_types_resolve(policydb, &role_datum->types, &expanded_types)) {
+		ebitmap_destroy(&expanded_types);
+		goto err;
+	}
+
+	ebitmap_node_t *enode;
+	uint32_t bit;
+	ebitmap_for_each_positive_bit(&expanded_types, enode, bit) {
+		if (bit >= policydb->p_types.nprim ||
+		    !policydb->p_type_val_to_name) {
+			ERR(handle, "policy type name index is not built");
+			ebitmap_destroy(&expanded_types);
+			goto err;
+		}
+		if (sepol_role_add_type(handle, new_role,
+					policydb->p_type_val_to_name[bit])) {
+			ebitmap_destroy(&expanded_types);
+			goto err;
+		}
+	}
+	ebitmap_destroy(&expanded_types);
+
+	if (role_datum->bounds &&
+	    (role_datum->bounds > policydb->p_roles.nprim ||
+	     !policydb->p_role_val_to_name[role_datum->bounds - 1] ||
+	     sepol_role_set_bounds(
+		     handle, new_role,
+		     policydb->p_role_val_to_name[role_datum->bounds - 1])))
+		goto err;
+
+	switch (role_datum->flavor) {
+	case ROLE_ROLE:
+		if (sepol_role_set_flavor(handle, new_role, SEPOL_ROLE_ROLE))
+			goto err;
+		break;
+	case ROLE_ATTRIB:
+		if (sepol_role_set_flavor(handle, new_role, SEPOL_ROLE_ATTRIB))
+			goto err;
+		break;
+	default:
+		/*
+		 * role_datum->flavor is read straight from the binary
+		 * policy (policydb_read()) without being validated against
+		 * this enum, so a corrupt/crafted policy could carry an
+		 * out-of-range value here. Reject it explicitly instead of
+		 * silently reporting the zero-initialized ROLE_ROLE default
+		 * from sepol_role_create(), which would misrepresent the
+		 * actual on-disk data to API callers.
+		 */
+		goto err;
+	}
+
+	ebitmap_for_each_positive_bit(&role_datum->roles, enode, bit) {
+		if (bit >= policydb->p_roles.nprim)
+			goto err;
+		if (sepol_role_add_subrole(handle, new_role,
+					   policydb->p_role_val_to_name[bit]))
+			goto err;
+	}
+
+	*record = new_role;
+	return STATUS_SUCCESS;
+
+err:
+	*record = NULL;
+	sepol_role_free(new_role);
+	return STATUS_ERR;
+}
+
+DEFINE_VALUE_TO_NAME(sepol_role_value_to_name, "role", SYM_ROLES)
+
+int sepol_role_query_by_value(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      uint32_t value, sepol_role_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_ROLES) || value < 1 ||
+	    value > p->p.p_roles.nprim) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	role_datum_t *role_datum = p->p.role_val_to_struct[value - 1];
+	if (!role_datum) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return role_datum_to_record(handle, &p->p, role_datum, response);
+}
+
+int sepol_role_count(sepol_handle_t *handle __attribute__((unused)),
+		     const sepol_policydb_t *p, unsigned int *response)
+{
+	if (!p || !response)
+		return STATUS_ERR;
+
+	if (policydb_sym_unindexed(&p->p, SYM_ROLES) || !p->p.p_roles.table) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = p->p.p_roles.table->nel;
+	return STATUS_SUCCESS;
+}
+
+int sepol_role_exists(sepol_handle_t *handle __attribute__((unused)),
+		      const sepol_policydb_t *p, const sepol_role_key_t *key,
+		      int *response)
+{
+	if (!p || !response)
+		return STATUS_ERR;
+
+	const char *name;
+	sepol_role_key_unpack(key, &name);
+
+	if (policydb_sym_unindexed(&p->p, SYM_ROLES)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*response = name && (hashtab_search(p->p.p_roles.table, name) != NULL);
+
+	return STATUS_SUCCESS;
+}
+
+int sepol_role_query(sepol_handle_t *handle, const sepol_policydb_t *p,
+		     const sepol_role_key_t *key, sepol_role_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	const char *name;
+	sepol_role_key_unpack(key, &name);
+
+	if (!name) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_ROLES)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	role_datum_t *role_datum = hashtab_search(p->p.p_roles.table, name);
+	if (!role_datum) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return role_datum_to_record(handle, &p->p, role_datum, response);
+}
+
+int sepol_role_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_role_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		ERR(handle, "invalid argument to sepol_role_iter_create");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	sepol_role_iter_t *tmp = malloc(sizeof(sepol_role_iter_t));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->policydb = &p->p;
+	tmp->idx = 0;
+	tmp->count = 0;
+	tmp->nprim = !policydb_sym_unindexed(&p->p, SYM_ROLES) ?
+			     p->p.p_roles.nprim :
+			     0;
+	for (uint32_t i = 0; i < tmp->nprim; i++) {
+		if (tmp->policydb->role_val_to_struct[i])
+			tmp->count++;
+	}
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_role_iter_destroy(sepol_role_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_role_iter_get_count(const sepol_role_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_role_iter_next(sepol_handle_t *handle, sepol_role_iter_t *iter,
+			 sepol_role_t **item, int *has_next)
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
+		role_datum_t *datum =
+			iter->policydb->role_val_to_struct[iter->idx];
+		iter->idx++;
+		if (datum) {
+			sepol_role_t *role;
+			int status = role_datum_to_record(
+				handle, iter->policydb, datum, &role);
+			*item = role;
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
diff --git a/libsepol/tests/policies/test-iter/iter.conf b/libsepol/tests/policies/test-iter/iter.conf
index 2cc4cde7..752b9d9a 100644
--- a/libsepol/tests/policies/test-iter/iter.conf
+++ b/libsepol/tests/policies/test-iter/iter.conf
@@ -82,6 +82,8 @@ role ROLE1;
 role ROLE1 types { TYPE1 };
 role ROLE2;
 role ROLE2 types { TYPE2 };
+role ROLE3;
+role ROLE3 types { ATTR1 -TYPE3 };
 
 attribute_role ATTR_ROLE1;
 roleattribute ROLE1 ATTR_ROLE1;
diff --git a/libsepol/tests/policies/test-iter/nested-attr.conf b/libsepol/tests/policies/test-iter/nested-attr.conf
new file mode 100644
index 00000000..1aa7a39d
--- /dev/null
+++ b/libsepol/tests/policies/test-iter/nested-attr.conf
@@ -0,0 +1,44 @@
+#
+# A role whose type set names an attribute that contains another
+# attribute. On a base policy the nesting is still present; it is only
+# flattened by expand_module(). Used to check that role records report
+# the same resolved types on the base and on the expanded policy.
+#
+class CLASS1
+
+sid kernel
+
+class CLASS1 { PERM1 }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain CLASS1 { PERM1 } ( h1 dom h2 );
+')
+
+type TYPE1;
+type TYPE2;
+type TYPE3;
+
+attribute ATTR1;
+typeattribute TYPE2 ATTR1;
+typeattribute TYPE3 ATTR1;
+
+attribute OUTER;
+typeattribute ATTR1 OUTER;
+
+allow TYPE1 self : CLASS1 { PERM1 };
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+role ROLE_NESTED;
+role ROLE_NESTED types { OUTER -TYPE3 };
+role ROLE_NESTED_NEG;
+role ROLE_NESTED_NEG types { TYPE1 TYPE2 -OUTER };
+
+gen_user(USER1,, ROLE1 ROLE_NESTED ROLE_NESTED_NEG, s0, s0 - s0:c0)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/policies/test-iter/nested-cycle.conf b/libsepol/tests/policies/test-iter/nested-cycle.conf
new file mode 100644
index 00000000..d608423f
--- /dev/null
+++ b/libsepol/tests/policies/test-iter/nested-cycle.conf
@@ -0,0 +1,44 @@
+#
+# Two attributes that contain each other. A base policy can hold such a
+# cycle, but expand_module() rejects it, so this is only checked on the
+# base policy.
+#
+class CLASS1
+
+sid kernel
+
+class CLASS1 { PERM1 }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain CLASS1 { PERM1 } ( h1 dom h2 );
+')
+
+type TYPE1;
+type TYPE2;
+type TYPE3;
+
+attribute ATTR1;
+typeattribute TYPE2 ATTR1;
+typeattribute TYPE3 ATTR1;
+
+attribute CYC1;
+attribute CYC2;
+typeattribute TYPE1 CYC1;
+typeattribute CYC1 CYC2;
+typeattribute CYC2 CYC1;
+
+allow TYPE1 self : CLASS1 { PERM1 };
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+role ROLE_CYCLE;
+role ROLE_CYCLE types { CYC2 };
+
+gen_user(USER1,, ROLE1 ROLE_CYCLE, s0, s0 - s0:c0)
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-iter-roles.c b/libsepol/tests/test-iter-roles.c
new file mode 100644
index 00000000..56b06479
--- /dev/null
+++ b/libsepol/tests/test-iter-roles.c
@@ -0,0 +1,318 @@
+#include "test-iter-roles.h"
+
+#include <CUnit/CUnit.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/role_record.h>
+#include <sepol/roles.h>
+
+#include "helpers.h"
+#include "parse_util.h"
+
+extern int mls;
+
+extern sepol_handle_t *handle;
+extern sepol_policydb_t *empty_policy;
+extern sepol_policydb_t *iter_policy;
+
+struct expected_role {
+	int seen;
+
+	const char *name;
+	uint32_t ntypes;
+	const char *types[32]; /* authorized types */
+	char *bounds; /* bounded role */
+	uint32_t flavor; /* role or attribute */
+	uint32_t nsubroles;
+	const char *subroles[32]; /* roles within attribute */
+};
+
+struct expected_role expected_roles[] = {
+	{ 0, "ROLE1", 1, { "TYPE1" }, NULL, SEPOL_ROLE_ROLE, 0, {} },
+	{ 0, "ROLE2", 1, { "TYPE2" }, NULL, SEPOL_ROLE_ROLE, 0, {} },
+	/*
+	 * ROLE3's types are declared as "{ ATTR1 -TYPE3 }" (iter.conf), where
+	 * ATTR1 itself has members { TYPE2, TYPE3 }. This only resolves to
+	 * the correct authorized type set, { TYPE2 }, if the attribute
+	 * membership is expanded and the negset subtraction is applied;
+	 * naively reading type_set_t.types verbatim would instead report a single bogus "type" named "ATTR1".
+	 */
+	{ 0, "ROLE3", 1, { "TYPE2" }, NULL, SEPOL_ROLE_ROLE, 0, {} },
+	{ 0,
+	  "ATTR_ROLE1",
+	  0,
+	  {},
+	  NULL,
+	  SEPOL_ROLE_ATTRIB,
+	  2,
+	  { "ROLE1", "ROLE2" } },
+	{ 0, "object_r", 0, {}, NULL, SEPOL_ROLE_ROLE, 0, {} },
+	{ 0, NULL, 0, {}, NULL, 0, 0, {} },
+};
+
+static void unseen(void)
+{
+	for (struct expected_role *e = expected_roles; e->name; e++) {
+		e->seen = 0;
+	}
+}
+
+static void seen(const sepol_role_t *item)
+{
+	const char *actual_name = sepol_role_get_name(item);
+	uint32_t nactual_types;
+	const char **actual_types;
+	/*
+	 * Deliberately non-fatal, for the same reason as seen() in
+	 * test-iter-types.c: this runs inside the walk loop of
+	 * test_iter_roles_non_empty(), which still owns the live iterator
+	 * and the current item, so a CU_ASSERT_*_FATAL here would longjmp
+	 * past sepol_role_free(item) and sepol_role_iter_destroy().
+	 */
+	int rc = sepol_role_get_types(handle, item, &actual_types,
+				      &nactual_types);
+	CU_ASSERT_EQUAL(rc, 0);
+	if (rc)
+		return;
+	uint32_t actual_flavor = sepol_role_get_flavor(item);
+	const char *actual_bounds = sepol_role_get_bounds(item);
+	uint32_t nactual_subroles;
+	const char **actual_subroles;
+	rc = sepol_role_get_subroles(handle, item, &actual_subroles,
+				     &nactual_subroles);
+	CU_ASSERT_EQUAL(rc, 0);
+	if (rc) {
+		free(actual_types);
+		return;
+	}
+
+	struct expected_role *e;
+	for (e = expected_roles; e->name; e++) {
+		if (strcmp(actual_name, e->name) == 0)
+			break;
+	}
+	CU_ASSERT_PTR_NOT_NULL(e->name);
+	if (!e->name) {
+		free(actual_types);
+		free(actual_subroles);
+		return;
+	}
+	e->seen = 1;
+
+	CU_ASSERT_EQUAL(nactual_types, e->ntypes);
+	/* qsort()'s base is declared nonnull; skip the call entirely for
+	 * an empty (possibly NULL) array rather than relying on nmemb==0
+	 * making the NULL harmless. */
+	if (nactual_types > 0)
+		qsort(actual_types, nactual_types, sizeof(char *), qstrcmp);
+	for (size_t i = 0; i < nactual_types && i < e->ntypes; i++) {
+		CU_ASSERT_STRING_EQUAL(actual_types[i], e->types[i]);
+	}
+
+	CU_ASSERT_EQUAL(actual_flavor, e->flavor);
+
+	CU_ASSERT_EQUAL(nactual_subroles, e->nsubroles);
+	/* qsort()'s base is declared nonnull; skip the call entirely for
+	 * an empty (possibly NULL) array rather than relying on nmemb==0
+	 * making the NULL harmless. */
+	if (nactual_subroles > 0)
+		qsort(actual_subroles, nactual_subroles, sizeof(char *),
+		      qstrcmp);
+	for (size_t i = 0; i < nactual_subroles && i < e->nsubroles; i++) {
+		CU_ASSERT_STRING_EQUAL(actual_subroles[i], e->subroles[i]);
+	}
+
+	if (e->bounds) {
+		CU_ASSERT_STRING_EQUAL(actual_bounds, e->bounds);
+	} else {
+		CU_ASSERT_PTR_NULL(actual_bounds);
+	}
+
+	free(actual_types);
+	free(actual_subroles);
+}
+
+void test_iter_roles_empty(void)
+{
+	sepol_role_iter_t *role_iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_role_iter_create(handle, empty_policy, &role_iter), 0);
+
+	/*
+	 * The empty policydb is indexed, and object_r is always implicitly
+	 * defined, so it is the one and only role.
+	 */
+	sepol_role_t *item;
+	int has_next;
+	int count = 0;
+	while (1) {
+		int rc = sepol_role_iter_next(handle, role_iter, &item,
+					      &has_next);
+		CU_ASSERT_EQUAL(rc, 0);
+		if (rc || !has_next)
+			break;
+		CU_ASSERT_PTR_NOT_NULL(item);
+		sepol_role_free(item);
+		count++;
+	}
+	CU_ASSERT_EQUAL(count, 1);
+	CU_ASSERT_EQUAL(sepol_role_iter_get_count(role_iter), 1);
+
+	sepol_role_iter_destroy(role_iter);
+}
+
+void test_iter_roles_non_empty(void)
+{
+	unseen();
+	sepol_role_t *item;
+	sepol_role_iter_t *role_iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_role_iter_create(handle, iter_policy, &role_iter), 0);
+	CU_ASSERT_EQUAL(sepol_role_iter_get_count(NULL), 0);
+	size_t expected = sepol_role_iter_get_count(role_iter);
+	CU_ASSERT(expected > 0);
+
+	size_t walked = 0;
+	int has_next;
+	while (1) {
+		CU_ASSERT_EQUAL(sepol_role_iter_next(handle, role_iter, &item,
+						     &has_next),
+				0);
+		if (!has_next)
+			break;
+		CU_ASSERT_PTR_NOT_NULL(item);
+		walked++;
+		seen(item);
+		sepol_role_free(item);
+	}
+	CU_ASSERT_EQUAL(walked, expected);
+	CU_ASSERT_EQUAL(
+		sepol_role_iter_next(handle, role_iter, &item, &has_next), 0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+
+	for (struct expected_role *e = expected_roles; e->name; e++) {
+		CU_ASSERT_TRUE(e->seen);
+	}
+
+	sepol_role_iter_destroy(role_iter);
+}
+
+/*
+ * Check that role `name` resolves to exactly the types in `want` (a
+ * NULL-terminated list). Non-fatal, so the caller always gets to free
+ * its policydbs.
+ */
+static void check_role_types(sepol_policydb_t *p, const char *name,
+			     const char *const *want)
+{
+	sepol_role_key_t *key = NULL;
+	sepol_role_t *role = NULL;
+	const char **types = NULL;
+	uint32_t ntypes = 0, nwant = 0;
+
+	while (want[nwant])
+		nwant++;
+
+	CU_ASSERT_EQUAL(sepol_role_key_create(handle, name, &key), 0);
+	if (!key)
+		return;
+	CU_ASSERT_EQUAL(sepol_role_query(handle, p, key, &role), 0);
+	sepol_role_key_free(key);
+	CU_ASSERT_PTR_NOT_NULL(role);
+	if (!role)
+		return;
+
+	CU_ASSERT_EQUAL(sepol_role_get_types(handle, role, &types, &ntypes), 0);
+	CU_ASSERT_EQUAL(ntypes, nwant);
+	for (uint32_t i = 0; i < nwant; i++) {
+		bool found = false;
+		for (uint32_t j = 0; j < ntypes; j++)
+			if (!strcmp(types[j], want[i]))
+				found = true;
+		CU_ASSERT_TRUE(found);
+	}
+	free(types);
+	sepol_role_free(role);
+}
+
+/*
+ * nested-attr.conf: OUTER contains ATTR1, which contains TYPE2 and
+ * TYPE3. The base policy keeps that nesting; expand_module() flattens
+ * it. A role record must report the same resolved types on both.
+ */
+void test_iter_roles_nested_attributes(void)
+{
+	static const char *const nested[] = { "TYPE2", NULL };
+	static const char *const nested_neg[] = { "TYPE1", NULL };
+	sepol_policydb_t *base = NULL, *expanded = NULL;
+	char filename[PATH_MAX];
+
+	CU_ASSERT_FATAL(snprintf(filename, sizeof(filename),
+				 "policies/test-iter/nested-attr.conf%s",
+				 mls ? ".mls" : ".std") > 0);
+
+	CU_ASSERT_EQUAL_FATAL(sepol_policydb_create(&base), 0);
+	base->p.policy_type = POLICY_BASE;
+	base->p.policyvers = MOD_POLICYDB_VERSION_MAX;
+	base->p.mls = mls;
+	if (read_source_policy(&base->p, filename, "test")) {
+		CU_FAIL("could not read nested-attr.conf");
+		goto out;
+	}
+
+	check_role_types(base, "ROLE_NESTED", nested);
+	check_role_types(base, "ROLE_NESTED_NEG", nested_neg);
+
+	if (sepol_policydb_create(&expanded)) {
+		CU_FAIL("sepol_policydb_create failed");
+		goto out;
+	}
+	if (link_modules(NULL, &base->p, NULL, 0, 0) ||
+	    expand_module(NULL, &base->p, &expanded->p, 0, 0)) {
+		CU_FAIL("could not link and expand nested-attr.conf");
+		goto out;
+	}
+
+	check_role_types(expanded, "ROLE_NESTED", nested);
+	check_role_types(expanded, "ROLE_NESTED_NEG", nested_neg);
+
+out:
+	sepol_policydb_free(expanded);
+	sepol_policydb_free(base);
+}
+
+/*
+ * nested-cycle.conf: CYC1 and CYC2 contain each other, and CYC1 contains
+ * TYPE1. Resolving a role over the cycle must terminate with { TYPE1 }.
+ * expand_module() rejects the cycle, so only the base policy is checked.
+ */
+void test_iter_roles_attribute_cycle(void)
+{
+	static const char *const want[] = { "TYPE1", NULL };
+	sepol_policydb_t *base = NULL;
+	char filename[PATH_MAX];
+
+	CU_ASSERT_FATAL(snprintf(filename, sizeof(filename),
+				 "policies/test-iter/nested-cycle.conf%s",
+				 mls ? ".mls" : ".std") > 0);
+
+	CU_ASSERT_EQUAL_FATAL(sepol_policydb_create(&base), 0);
+	base->p.policy_type = POLICY_BASE;
+	base->p.policyvers = MOD_POLICYDB_VERSION_MAX;
+	base->p.mls = mls;
+	if (read_source_policy(&base->p, filename, "test")) {
+		CU_FAIL("could not read nested-cycle.conf");
+	} else {
+		check_role_types(base, "ROLE_CYCLE", want);
+	}
+	sepol_policydb_free(base);
+}
diff --git a/libsepol/tests/test-iter-roles.h b/libsepol/tests/test-iter-roles.h
new file mode 100644
index 00000000..e8be0e58
--- /dev/null
+++ b/libsepol/tests/test-iter-roles.h
@@ -0,0 +1,9 @@
+#ifndef TEST_ITER_ROLES_H
+#define TEST_ITER_ROLES_H
+
+void test_iter_roles_empty(void);
+void test_iter_roles_non_empty(void);
+void test_iter_roles_nested_attributes(void);
+void test_iter_roles_attribute_cycle(void);
+
+#endif
diff --git a/libsepol/tests/test-iter.c b/libsepol/tests/test-iter.c
index 0815c1eb..5448d732 100644
--- a/libsepol/tests/test-iter.c
+++ b/libsepol/tests/test-iter.c
@@ -12,6 +12,7 @@
 #include "parse_util.h"
 #include "test-iter-types.h"
 #include "test-iter-users.h"
+#include "test-iter-roles.h"
 
 extern int mls;
 
@@ -123,5 +124,17 @@ int iter_add_tests(CU_pSuite suite)
 	if (CU_add_test(suite, "iter_users_unexpanded_mls",
 			test_iter_users_unexpanded_mls) == NULL)
 		return CU_get_error();
+	if (CU_add_test(suite, "iter_roles_empty", test_iter_roles_empty) ==
+	    NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_roles_non_empty",
+			test_iter_roles_non_empty) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_roles_nested_attributes",
+			test_iter_roles_nested_attributes) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_roles_attribute_cycle",
+			test_iter_roles_attribute_cycle) == NULL)
+		return CU_get_error();
 	return 0;
 }
-- 
2.56.1

