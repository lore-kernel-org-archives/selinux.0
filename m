Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461736;
	b=Gs5NkRfzcHR3fQntyPA3j3zxOwfKbzeYJWxl74ZSfMXGvpDbds53+QoHJTuKFH0YvKJR
	 6a5BuaoJqGICA/EVWbgS57toH4c5Hj1ZdaELiXdq8ykep6DT7TqDLQGVFAvgtr+87xw8Z
	 g1MoCxUQzBrEnUYJ+2qO+UIcLZEZQGLQTa+ogWw1jHNOMTFhIZvZMiAnzx0AIiSRiQBwM
	 wjOucns2rMTmaFuKwyNbjK9sMAlx1voQFb9PW/DdnOTpZxHs7+efqqONVIee11AXHcYxi
	 rjsH2ek2AGrIUvd1za1trSihOHd703VgWS67EpumZ4mkZuppy8Tcmae58HM2lUEPApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461736;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PtJAfJRffnTU1b3Ffs8t1waPb/JvEruRFp//o3qvsFs=;
	b=erffW3/Y1AsYx+Ny6hjzTMnFqYsDjvbqFCbZzebSTo537IywyiccVHFQc3yGxm6UFJb7
	 K6r/1RMi5rVFS7WPRGOY0bHoLi4ejKZ07EYtzj3DQgvJwCQhbvawuldKS9HgjHXxGzJtH
	 b6+uWV0uM1BAyNWeiidcu81BOoHQ5jsgjuduaHPEZqWlypurb/GLVHsv3UpgCsw21m243
	 O1V+ACODTrGqgBEePUH9dps5kwiLxgHxO+7Vzj6MWnAGArzA6NbLlQcxHQgXI8EYfJMiK
	 1hCuiabJ0wP5A403GKJjRDpP/gfwF/lPiLR1esDGlFxby3gcWiLqmMR6e4rOiVWvDIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfNVLN96;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C9E606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C9E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IfNVLN96
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PtJAfJRffnTU1b3Ffs8t1waPb/JvEruRFp//o3qvsFs=;
	b=IfNVLN96UQsMKtRb3VROuJ3/R9HAMVQXaHXecDhe71FgiLN21MejNhS0c8aaLmB8x7SVqN
	4UpcAxpy3JNN8OEo8zrY70P/Rm/dgpPI8ATgksioTOEJD3xZej7DqbyzlSRlQ6gRifIkcP
	agh1xeaiB7RQFXTf1RiPP5nCVcZc9NY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-612-43DQOxMzOymSktx6ERjMSg-1; Wed,
 16 Dec 2026 22:55:31 +0000
X-MC-Unique: 43DQOxMzOymSktx6ERjMSg-1
X-Mimecast-MFC-AGG-ID: 43DQOxMzOymSktx6ERjMSg_1797461730
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AE70D195609D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:30 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0E68B1956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:29 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 11/17] libsepol: add AV rule, conditional, and boolean iterators
Date: Wed, 16 Dec 2026 23:55:09 +0100
Message-ID: <20261216225515.837661-12-jjanasek@redhat.com>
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

Add sepol_avtab_iter for iterating AV/type/xperm rules with
source/target type, class, and permission accessors, plus
sepol_perm_iter and sepol_xperm_iter sub-iterators for decoding a
permission bitmask or xperm bitmap into names/values.

Add sepol_cond_iter, sepol_cond_expr_iter, and sepol_cond_rule_iter
for inspecting conditional expressions and their true/false rule
lists, sharing accessor helpers with sepol_avtab_iter via
av_rule_internal.h.

Add sepol_bool_iter, sepol_bool_value_to_name(), and
sepol_bool_query_by_value() for boolean definitions. They build records
with bool_to_record(), which checks the value, the indexes and the name.

This changes three existing functions, exported since LIBSEPOL_1.0, so
that they agree with the new iterator on a policydb that has booleans
but whose boolean index is not built, as a failed read can leave:
sepol_bool_count() returns 0 there, sepol_bool_exists() reports 0, and
sepol_bool_query() returns NULL with success. On a policy that was read
or expanded, nothing changes.

Add sepol_policydb_av_to_string(), which formats a permission bitmask
for a class of a sepol_policydb_t, and
sepol_policydb_extended_perms_to_string(), which formats extended
permissions from their kind, driver and bitmap, as public wrappers
around the existing internal helpers.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/av_rule.h     | 167 +++++++++++
 libsepol/include/sepol/booleans.h    |  44 +++
 libsepol/include/sepol/conditional.h | 162 +++++++++++
 libsepol/src/av_rule.c               | 418 +++++++++++++++++++++++++++
 libsepol/src/av_rule_internal.h      |  62 ++++
 libsepol/src/booleans.c              | 127 ++++++++
 libsepol/src/conditional_public.c    | 309 ++++++++++++++++++++
 7 files changed, 1289 insertions(+)
 create mode 100644 libsepol/include/sepol/av_rule.h
 create mode 100644 libsepol/include/sepol/conditional.h
 create mode 100644 libsepol/src/av_rule.c
 create mode 100644 libsepol/src/av_rule_internal.h
 create mode 100644 libsepol/src/conditional_public.c

diff --git a/libsepol/include/sepol/av_rule.h b/libsepol/include/sepol/av_rule.h
new file mode 100644
index 00000000..39e64513
--- /dev/null
+++ b/libsepol/include/sepol/av_rule.h
@@ -0,0 +1,167 @@
+#ifndef _SEPOL_AV_RULE_H_
+#define _SEPOL_AV_RULE_H_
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
+/* --- Avtab entry iterator --- */
+
+struct sepol_avtab_iter;
+typedef struct sepol_avtab_iter sepol_avtab_iter_t;
+
+/*
+ * Create an iterator over the unconditional TE rules of a kernel policy.
+ * If 'specified' is 0, all rule types are returned. Otherwise it is a
+ * bitmask of SEPOL_AVTAB_* flags (from constants.h) to filter by.
+ * A dontaudit rule is reported as SEPOL_AVTAB_AUDITDENY with its
+ * permission bitmask inverted.
+ *
+ * Kernel-format only: only a SEPOL_POLICY_KERN policydb has this rule
+ * table. On a SEPOL_POLICY_BASE or SEPOL_POLICY_MOD policydb it is empty --
+ * the rules are kept with the block that declares them instead -- so
+ * this iterator silently yields nothing. Expand/link to a kernel
+ * policydb before using these iterators for analysis.
+ *
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal avtab) and may change between library versions or policydb
+ * loads; callers must not rely on it matching rule declaration order.
+ */
+extern int sepol_avtab_iter_create(sepol_handle_t *handle,
+				   const sepol_policydb_t *p,
+				   uint32_t specified,
+				   sepol_avtab_iter_t **iter);
+
+extern void sepol_avtab_iter_destroy(sepol_avtab_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_avtab_iter_get_count(const sepol_avtab_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * an entry was produced (values are 1-based; resolve with
+ * sepol_*_value_to_name()), or 0 when the iterator is exhausted (other
+ * out-parameters are left unspecified). Returns non-zero on error.
+ */
+extern int sepol_avtab_iter_next(sepol_handle_t *handle,
+				 sepol_avtab_iter_t *iter, uint32_t *ruletype,
+				 uint32_t *source_type, uint32_t *target_type,
+				 uint32_t *target_class, int *has_next);
+
+/*
+ * The getters below describe the rule that sepol_avtab_iter_next() last
+ * produced. Before the first rule and after the last they return 0. Each
+ * is meaningful only for the kind of rule it names; for another kind the
+ * value means nothing (the type getter on an AV rule, for example, returns
+ * its permission bitmask). 0 is also a valid xperm driver.
+ */
+
+/* For AV rules: permission bitmask (inverted for SEPOL_AVTAB_AUDITDENY). */
+extern uint32_t sepol_avtab_iter_get_av_data(const sepol_avtab_iter_t *iter);
+
+/* For type rules: 1-based default type value. */
+extern uint32_t sepol_avtab_iter_get_type_data(const sepol_avtab_iter_t *iter);
+
+/* For xperm rules: kind (SEPOL_AVTAB_XPERMS_IOCTLFUNCTION etc.). */
+extern uint8_t sepol_avtab_iter_get_xperm_type(const sepol_avtab_iter_t *iter);
+
+/* For xperm rules: driver/command group. */
+extern uint8_t
+sepol_avtab_iter_get_xperm_driver(const sepol_avtab_iter_t *iter);
+
+/* --- Permission name sub-iterator --- */
+
+struct sepol_perm_iter;
+typedef struct sepol_perm_iter sepol_perm_iter_t;
+
+/*
+ * Decode a permission bitmask into individual permission names for
+ * the given class. 'target_class' is 1-based.
+ */
+extern int sepol_perm_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  uint32_t target_class, uint32_t perm_data,
+				  sepol_perm_iter_t **iter);
+
+extern void sepol_perm_iter_destroy(sepol_perm_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_perm_iter_get_count(const sepol_perm_iter_t *iter);
+
+/*
+ * Exhaustion: on success *_next() returns 0 and sets *has_next to 1 when
+ * a permission name was produced, or 0 when the iterator is exhausted.
+ * *perm_name is additionally set to NULL and *value to 0 on exhaustion,
+ * so either signal may be tested. Returns non-zero on error.
+ *
+ * *value is the permission's 1-based value, i.e. the access vector bit
+ * this name came from is (1 << (*value - 1)), so a caller can line
+ * results up against bit positions without a second lookup.
+ *
+ * The name pointer is borrowed from the policydb and must not be freed.
+ * It remains valid only while the sepol_policydb_t is alive.
+ */
+extern int sepol_perm_iter_next(sepol_handle_t *handle, sepol_perm_iter_t *iter,
+				const char **perm_name, uint32_t *value,
+				int *has_next);
+
+/* --- Extended permission value sub-iterator --- */
+
+struct sepol_xperm_iter;
+typedef struct sepol_xperm_iter sepol_xperm_iter_t;
+
+/*
+ * Create an iterator over xperm values (0-255) from the current
+ * avtab entry's xperms bitmap. Fails if there is no current entry or it
+ * is not an xperm rule.
+ */
+extern int sepol_xperm_iter_create(sepol_handle_t *handle,
+				   const sepol_avtab_iter_t *iter,
+				   sepol_xperm_iter_t **xperm_iter);
+
+extern void sepol_xperm_iter_destroy(sepol_xperm_iter_t *xperm_iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_xperm_iter_get_count(const sepol_xperm_iter_t *iter);
+
+/* Get the next xperm value. Sets *has_next to 0 when done.
+ *
+ * For a rule whose xperm kind is SEPOL_AVTAB_XPERMS_IOCTLDRIVER the values are
+ * the driver numbers (0-255) and sepol_avtab_iter_get_xperm_driver() is 0; for
+ * the other kinds they are function or message numbers within that driver. */
+extern int sepol_xperm_iter_next(sepol_handle_t *handle,
+				 sepol_xperm_iter_t *xperm_iter,
+				 uint16_t *value, int *has_next);
+
+/*
+ * Format an access-vector permission bitmask as a list of permission names
+ * for the given class (1-based), each preceded by a space, so a non-empty
+ * result starts with one. A bitmask of 0, or bits that name no permission,
+ * give an empty string. Returns a newly allocated string (caller must
+ * free), or NULL on error.
+ */
+extern char *sepol_policydb_av_to_string(const sepol_policydb_t *policydb,
+					 uint32_t class_val, uint32_t av);
+
+/*
+ * Format extended permissions (ioctl driver/function or netlink message) as a
+ * human-readable string. 'specified' is SEPOL_AVTAB_XPERMS_IOCTLFUNCTION,
+ * SEPOL_AVTAB_XPERMS_IOCTLDRIVER or SEPOL_AVTAB_XPERMS_NLMSG, 'driver' is
+ * the driver/group byte, and 'perms' is the bitmap: 8 uint32_t, i.e. 32
+ * bytes / 256 bits, one bit per function or message number.
+ * Returns a newly allocated string (caller must free), or NULL on error.
+ */
+extern char *sepol_policydb_extended_perms_to_string(uint8_t specified,
+						     uint8_t driver,
+						     const uint32_t perms[8]);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/booleans.h b/libsepol/include/sepol/booleans.h
index 55029901..05b2477a 100644
--- a/libsepol/include/sepol/booleans.h
+++ b/libsepol/include/sepol/booleans.h
@@ -2,6 +2,7 @@
 #define _SEPOL_BOOLEANS_H_
 
 #include <stddef.h>
+#include <stdint.h>
 #include <sepol/policydb.h>
 #include <sepol/boolean_record.h>
 #include <sepol/handle.h>
@@ -40,6 +41,49 @@ sepol_bool_iterate(sepol_handle_t *handle, const sepol_policydb_t *policydb,
 		   int (*fn)(const sepol_bool_t *boolean, void *fn_arg),
 		   void *arg);
 
+/* Look up the name of a boolean by its 1-based value.
+ * Returns non-zero on invalid value.
+ * The returned pointer is borrowed from the policydb; do not free. */
+extern int sepol_bool_value_to_name(sepol_handle_t *handle,
+				    const sepol_policydb_t *p, uint32_t value,
+				    const char **name);
+
+/* Query a boolean by value - returns the boolean, or NULL with success if
+ * no boolean has the value. */
+extern int sepol_bool_query_by_value(sepol_handle_t *handle,
+				     const sepol_policydb_t *p, uint32_t value,
+				     sepol_bool_t **response);
+
+typedef struct sepol_bool_iter sepol_bool_iter_t;
+
+/*
+ * Iteration order follows ascending boolean value. Values need not follow
+ * declaration order: when checkpolicy builds a kernel policy it assigns
+ * them in hash order.
+ *
+ * On a base or module policydb, tunables are reported as booleans, and a
+ * record does not tell the two apart. A kernel policy has no tunables:
+ * expanding resolves them.
+ *
+ * Ownership: each successful sepol_bool_iter_next() that produces an item
+ * heap-allocates a fresh caller-owned sepol_bool_t (free with
+ * sepol_bool_free()). Exhaustion: on success *_next() returns 0 and sets
+ * *has_next to 1 when an item was produced, or 0 when the iterator is
+ * exhausted. *item is additionally set to NULL on exhaustion, so either signal
+ * may be tested. Returns non-zero on error.
+ */
+extern int sepol_bool_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_bool_iter_t **iter);
+
+extern void sepol_bool_iter_destroy(sepol_bool_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_bool_iter_get_count(const sepol_bool_iter_t *iter);
+
+extern int sepol_bool_iter_next(sepol_handle_t *handle, sepol_bool_iter_t *iter,
+				sepol_bool_t **item, int *has_next);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/include/sepol/conditional.h b/libsepol/include/sepol/conditional.h
new file mode 100644
index 00000000..3bc0f2c5
--- /dev/null
+++ b/libsepol/include/sepol/conditional.h
@@ -0,0 +1,162 @@
+#ifndef _SEPOL_CONDITIONAL_H_
+#define _SEPOL_CONDITIONAL_H_
+
+#include <sepol/av_rule.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#define SEPOL_COND_BOOL 1
+#define SEPOL_COND_NOT 2
+#define SEPOL_COND_OR 3
+#define SEPOL_COND_AND 4
+#define SEPOL_COND_XOR 5
+#define SEPOL_COND_EQ 6
+#define SEPOL_COND_NEQ 7
+
+/* --- Conditional block iterator --- */
+
+/*
+ * Kernel-format only: only a SEPOL_POLICY_KERN policydb has this list of
+ * conditionals. On a SEPOL_POLICY_BASE or SEPOL_POLICY_MOD policydb it is
+ * empty -- conditional rules are kept with the block that declares them
+ * instead -- so these iterators silently yield nothing until the policy
+ * is linked and expanded to kernel form.
+ */
+struct sepol_cond_iter;
+typedef struct sepol_cond_iter sepol_cond_iter_t;
+
+extern int sepol_cond_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_cond_iter_t **iter);
+
+extern void sepol_cond_iter_destroy(sepol_cond_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_cond_iter_get_count(const sepol_cond_iter_t *iter);
+
+/*
+ * Advance to the next conditional block.
+ * Sets *has_next to 0 when done.
+ */
+extern int sepol_cond_iter_next(sepol_handle_t *handle, sepol_cond_iter_t *iter,
+				int *has_next);
+
+/* --- Conditional expression sub-iterator --- */
+
+struct sepol_cond_expr_iter;
+typedef struct sepol_cond_expr_iter sepol_cond_expr_iter_t;
+
+/*
+ * Create an iterator over the boolean expression of the conditional
+ * block the parent iterator last produced.
+ *
+ * The returned iterator borrows from the policydb, not from
+ * `cond_iter`: it remains valid after `cond_iter` is advanced or
+ * destroyed, and stays valid only while the sepol_policydb_t is
+ * alive. The caller owns it and must release it with
+ * sepol_cond_expr_iter_destroy().
+ */
+extern int sepol_cond_expr_iter_create(sepol_handle_t *handle,
+				       const sepol_cond_iter_t *cond_iter,
+				       sepol_cond_expr_iter_t **iter);
+
+extern void sepol_cond_expr_iter_destroy(sepol_cond_expr_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_cond_expr_iter_get_count(const sepol_cond_expr_iter_t *iter);
+
+/*
+ * Get the next expression node (reverse polish notation).
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a node was produced (for SEPOL_COND_BOOL, *bool_value is the 1-based
+ * boolean value; for operators it is 0), or 0 when the iterator is
+ * exhausted (other out-parameters are left unspecified). Returns
+ * non-zero on error.
+ */
+extern int sepol_cond_expr_iter_next(sepol_handle_t *handle,
+				     sepol_cond_expr_iter_t *iter,
+				     uint32_t *expr_type, uint32_t *bool_value,
+				     int *has_next);
+
+/* --- Conditional rule list sub-iterator --- */
+
+struct sepol_cond_rule_iter;
+typedef struct sepol_cond_rule_iter sepol_cond_rule_iter_t;
+
+/*
+ * Create an iterator over the true (is_true_list=1) or false
+ * (is_true_list=0) rule list of the current conditional block.
+ *
+ * As with sepol_cond_expr_iter_create(), the returned iterator borrows
+ * from the policydb rather than from `cond_iter`, so it outlives both
+ * advancing and destroying the parent.
+ */
+extern int sepol_cond_rule_iter_create(sepol_handle_t *handle,
+				       const sepol_cond_iter_t *cond_iter,
+				       int is_true_list,
+				       sepol_cond_rule_iter_t **iter);
+
+extern void sepol_cond_rule_iter_destroy(sepol_cond_rule_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_cond_rule_iter_get_count(const sepol_cond_rule_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a rule was produced, or 0 when the iterator is exhausted (other
+ * out-parameters are left unspecified). Returns non-zero on error.
+ *
+ * Limitation: *ruletype has the internal "enabled" bit masked off, and no
+ * accessor currently exposes it. For a conditional rule that bit is the live
+ * "in effect given the current boolean values" flag, so the true and false
+ * lists of a condition are reported identically regardless of which branch is
+ * active. Callers reproducing sesearch-style "currently enabled" output must
+ * evaluate the condition themselves from the boolean states.
+ */
+extern int sepol_cond_rule_iter_next(sepol_handle_t *handle,
+				     sepol_cond_rule_iter_t *iter,
+				     uint32_t *ruletype, uint32_t *source_type,
+				     uint32_t *target_type,
+				     uint32_t *target_class, int *has_next);
+
+/*
+ * The rule data of the rule that sepol_cond_rule_iter_next() last
+ * produced, with the same meaning and the same caveats as the
+ * sepol_avtab_iter_get_*() getters in <sepol/av_rule.h>: 0 before the first
+ * rule and after the last, and meaningful only for the kind of rule each
+ * getter names.
+ */
+extern uint32_t
+sepol_cond_rule_iter_get_av_data(const sepol_cond_rule_iter_t *iter);
+
+extern uint32_t
+sepol_cond_rule_iter_get_type_data(const sepol_cond_rule_iter_t *iter);
+
+extern uint8_t
+sepol_cond_rule_iter_get_xperm_type(const sepol_cond_rule_iter_t *iter);
+
+extern uint8_t
+sepol_cond_rule_iter_get_xperm_driver(const sepol_cond_rule_iter_t *iter);
+
+/*
+ * Create an xperm sub-iterator from the current conditional rule entry.
+ * Reuses sepol_xperm_iter_t from av_rule.h. Fails if there is no current
+ * entry or it is not an xperm rule.
+ */
+extern int sepol_cond_rule_xperm_iter_create(sepol_handle_t *handle,
+					     const sepol_cond_rule_iter_t *iter,
+					     sepol_xperm_iter_t **xperm_iter);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/av_rule.c b/libsepol/src/av_rule.c
new file mode 100644
index 00000000..5e87df06
--- /dev/null
+++ b/libsepol/src/av_rule.c
@@ -0,0 +1,418 @@
+#include <sepol/av_rule.h>
+#include <sepol/constants.h>
+
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/util.h>
+#include <stddef.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include "av_rule_internal.h"
+#include "debug.h"
+#include "private.h"
+
+/* --- Avtab iterator --- */
+
+struct sepol_avtab_iter {
+	const avtab_t *avtab;
+	uint32_t bucket;
+	avtab_ptr_t node;
+	uint32_t specified_filter;
+	const avtab_datum_t *last_datum;
+	uint16_t last_specified;
+	size_t count;
+};
+
+static void avtab_iter_advance(sepol_avtab_iter_t *iter)
+{
+	while (iter->bucket < iter->avtab->nslot) {
+		while (iter->node) {
+			uint16_t spec = iter->node->key.specified;
+			if (!iter->specified_filter ||
+			    (spec & iter->specified_filter))
+				return;
+			iter->node = iter->node->next;
+		}
+		iter->bucket++;
+		if (iter->bucket < iter->avtab->nslot)
+			iter->node = iter->avtab->htable[iter->bucket];
+	}
+}
+
+int sepol_avtab_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    uint32_t specified, sepol_avtab_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_avtab_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->avtab = &p->p.te_avtab;
+	tmp->specified_filter = specified;
+	tmp->bucket = 0;
+	tmp->node = tmp->avtab->nslot > 0 ? tmp->avtab->htable[0] : NULL;
+	tmp->last_datum = NULL;
+	tmp->last_specified = 0;
+
+	if (!tmp->specified_filter) {
+		tmp->count = tmp->avtab->nel;
+	} else {
+		tmp->count = 0;
+		for (uint32_t b = 0; b < tmp->avtab->nslot; b++) {
+			for (avtab_ptr_t n = tmp->avtab->htable[b]; n;
+			     n = n->next) {
+				if (n->key.specified & tmp->specified_filter)
+					tmp->count++;
+			}
+		}
+	}
+
+	avtab_iter_advance(tmp);
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_avtab_iter_destroy(sepol_avtab_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_avtab_iter_get_count(const sepol_avtab_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_avtab_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			  sepol_avtab_iter_t *iter, uint32_t *ruletype,
+			  uint32_t *source_type, uint32_t *target_type,
+			  uint32_t *target_class, int *has_next)
+{
+	if (!iter || !ruletype || !source_type || !target_type ||
+	    !target_class || !has_next)
+		return STATUS_ERR;
+
+	if (iter->bucket >= iter->avtab->nslot || !iter->node) {
+		iter->last_datum = NULL;
+		iter->last_specified = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	avtab_key_t *key = &iter->node->key;
+	iter->last_datum = &iter->node->datum;
+	iter->last_specified = key->specified;
+
+	*ruletype = key->specified & ~AVTAB_ENABLED;
+	*source_type = key->source_type;
+	*target_type = key->target_type;
+	*target_class = key->target_class;
+	*has_next = 1;
+
+	iter->node = iter->node->next;
+	avtab_iter_advance(iter);
+
+	return STATUS_SUCCESS;
+}
+
+uint32_t sepol_avtab_iter_get_av_data(const sepol_avtab_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_av_data(iter->last_datum, iter->last_specified);
+}
+
+uint32_t sepol_avtab_iter_get_type_data(const sepol_avtab_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_type_data(iter->last_datum);
+}
+
+uint8_t sepol_avtab_iter_get_xperm_type(const sepol_avtab_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_xperm_type(iter->last_datum);
+}
+
+uint8_t sepol_avtab_iter_get_xperm_driver(const sepol_avtab_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_xperm_driver(iter->last_datum);
+}
+
+/* --- Permission name sub-iterator --- */
+
+struct sepol_perm_iter {
+	const policydb_t *p;
+	uint32_t target_class;
+	uint32_t perm_data;
+	uint32_t current_bit;
+	size_t count;
+};
+
+struct perm_search_data {
+	uint32_t val;
+	const char *name;
+};
+
+static int find_perm_name(hashtab_key_t key, hashtab_datum_t datum, void *data)
+{
+	struct perm_search_data *d = data;
+	perm_datum_t *perm = datum;
+	if (perm->s.value == d->val) {
+		d->name = key;
+		return 1;
+	}
+	return 0;
+}
+
+int sepol_perm_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   uint32_t target_class, uint32_t perm_data,
+			   sepol_perm_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (target_class < 1 || target_class > p->p.p_classes.nprim) {
+		ERR(handle, "invalid class value %u", target_class);
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_CLASSES)) {
+		ERR(handle, "policy class index is not built");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_perm_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->p = &p->p;
+	tmp->target_class = target_class;
+	tmp->perm_data = perm_data;
+	tmp->current_bit = 0;
+	tmp->count = 0;
+
+	{
+		const class_datum_t *cladatum =
+			p->p.class_val_to_struct[target_class - 1];
+		if (cladatum) {
+			uint32_t bit;
+			uint32_t max = cladatum->permissions.nprim;
+			if (max > sizeof(perm_data) * 8)
+				max = sizeof(perm_data) * 8;
+			for (bit = 0; bit < max; bit++) {
+				if (!(perm_data & (UINT32_C(1) << bit)))
+					continue;
+				struct perm_search_data d = { .val = bit + 1,
+							      .name = NULL };
+				int rc =
+					hashtab_map(cladatum->permissions.table,
+						    find_perm_name, &d);
+				if (!rc && cladatum->comdatum) {
+					rc = hashtab_map(
+						cladatum->comdatum->permissions
+							.table,
+						find_perm_name, &d);
+				}
+				if (rc == 1 && d.name)
+					tmp->count++;
+			}
+		}
+	}
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_perm_iter_destroy(sepol_perm_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_perm_iter_get_count(const sepol_perm_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_perm_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			 sepol_perm_iter_t *iter, const char **perm_name,
+			 uint32_t *value, int *has_next)
+{
+	if (!iter || !perm_name || !value || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	const class_datum_t *cladatum =
+		iter->p->class_val_to_struct[iter->target_class - 1];
+	if (!cladatum) {
+		*perm_name = NULL;
+		*value = 0;
+		return STATUS_SUCCESS;
+	}
+
+	while (iter->current_bit < cladatum->permissions.nprim &&
+	       iter->current_bit < sizeof(iter->perm_data) * 8) {
+		uint32_t bit = iter->current_bit++;
+		if (!(iter->perm_data & (UINT32_C(1) << bit)))
+			continue;
+
+		struct perm_search_data d = { .val = bit + 1, .name = NULL };
+		int rc = hashtab_map(cladatum->permissions.table,
+				     find_perm_name, &d);
+		if (!rc && cladatum->comdatum) {
+			rc = hashtab_map(cladatum->comdatum->permissions.table,
+					 find_perm_name, &d);
+		}
+		if (rc == 1 && d.name) {
+			*perm_name = d.name;
+			*value = d.val;
+			*has_next = 1;
+			return STATUS_SUCCESS;
+		}
+	}
+
+	*perm_name = NULL;
+	*value = 0;
+	return STATUS_SUCCESS;
+}
+
+/* --- Xperm value sub-iterator (struct in av_rule_internal.h) --- */
+
+int sepol_xperm_iter_create_from_datum(sepol_handle_t *handle,
+				       const avtab_extended_perms_t *xperms,
+				       sepol_xperm_iter_t **xperm_iter)
+{
+	if (!xperm_iter)
+		return STATUS_ERR;
+	if (!xperms) {
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_xperm_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+	memcpy(tmp->perms, xperms->perms, sizeof(tmp->perms));
+	tmp->current_bit = 0;
+	tmp->count = 0;
+	for (uint16_t bit = 0; bit < 256; bit++) {
+		if (xperm_test(bit, tmp->perms))
+			tmp->count++;
+	}
+
+	*xperm_iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_xperm_iter_create(sepol_handle_t *handle,
+			    const sepol_avtab_iter_t *iter,
+			    sepol_xperm_iter_t **xperm_iter)
+{
+	if (!xperm_iter)
+		return STATUS_ERR;
+	if (!iter) {
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (!iter->last_datum || !iter->last_datum->xperms) {
+		ERR(handle, "no xperms data on current avtab entry");
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+
+	return sepol_xperm_iter_create_from_datum(
+		handle, iter->last_datum->xperms, xperm_iter);
+}
+
+void sepol_xperm_iter_destroy(sepol_xperm_iter_t *xperm_iter)
+{
+	free(xperm_iter);
+}
+
+size_t sepol_xperm_iter_get_count(const sepol_xperm_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_xperm_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			  sepol_xperm_iter_t *xperm_iter, uint16_t *value,
+			  int *has_next)
+{
+	if (!xperm_iter || !value || !has_next)
+		return STATUS_ERR;
+
+	while (xperm_iter->current_bit < 256) {
+		uint16_t bit = xperm_iter->current_bit++;
+		if (xperm_test(bit, xperm_iter->perms)) {
+			*value = bit;
+			*has_next = 1;
+			return STATUS_SUCCESS;
+		}
+	}
+	*value = 0;
+	*has_next = 0;
+	return STATUS_SUCCESS;
+}
+
+char *sepol_policydb_av_to_string(const sepol_policydb_t *policydb,
+				  uint32_t class_val, uint32_t av)
+{
+	if (!policydb)
+		return NULL;
+	/*
+	 * sepol_av_to_string() takes a uint16_t sepol_security_class_t, so
+	 * without this an out-of-range class_val would be truncated and
+	 * silently decoded against a different, existing class instead of
+	 * being reported as an error.
+	 */
+	if (class_val > UINT16_MAX)
+		return NULL;
+	return sepol_av_to_string(&policydb->p, class_val, av);
+}
+
+char *sepol_policydb_extended_perms_to_string(uint8_t specified, uint8_t driver,
+					      const uint32_t perms[8])
+{
+	avtab_extended_perms_t xperms;
+
+	if (!perms)
+		return NULL;
+
+	memset(&xperms, 0, sizeof(xperms));
+	xperms.specified = specified;
+	xperms.driver = driver;
+	memcpy(xperms.perms, perms, sizeof(xperms.perms));
+	return sepol_extended_perms_to_string(&xperms);
+}
diff --git a/libsepol/src/av_rule_internal.h b/libsepol/src/av_rule_internal.h
new file mode 100644
index 00000000..d0c31220
--- /dev/null
+++ b/libsepol/src/av_rule_internal.h
@@ -0,0 +1,62 @@
+#ifndef _SEPOL_AV_RULE_INTERNAL_H_
+#define _SEPOL_AV_RULE_INTERNAL_H_
+
+#include <sepol/av_rule.h>
+#include <sepol/constants.h>
+#include <sepol/policydb/avtab.h>
+#include <stddef.h>
+#include <stdint.h>
+
+struct sepol_xperm_iter {
+	uint32_t perms[8];
+	uint16_t current_bit;
+	size_t count;
+};
+
+/* Internal helper - not part of the public ABI. */
+extern int
+sepol_xperm_iter_create_from_datum(sepol_handle_t *handle,
+				   const avtab_extended_perms_t *xperms,
+				   sepol_xperm_iter_t **xperm_iter);
+
+/*
+ * sepol_avtab_iter and sepol_cond_rule_iter both cache the last-visited
+ * avtab_datum_t + its "specified" bits so their get_{av,type}_data() and
+ * get_xperm_{type,driver}() accessors can be implemented identically here,
+ * rather than duplicated verbatim in av_rule.c and conditional_public.c.
+ */
+static inline uint32_t avtab_datum_get_av_data(const avtab_datum_t *last_datum,
+					       uint16_t last_specified)
+{
+	if (!last_datum)
+		return 0;
+	if (last_specified & AVTAB_AUDITDENY)
+		return ~last_datum->data;
+	return last_datum->data;
+}
+
+static inline uint32_t
+avtab_datum_get_type_data(const avtab_datum_t *last_datum)
+{
+	if (!last_datum)
+		return 0;
+	return last_datum->data;
+}
+
+static inline uint8_t
+avtab_datum_get_xperm_type(const avtab_datum_t *last_datum)
+{
+	if (!last_datum || !last_datum->xperms)
+		return 0;
+	return last_datum->xperms->specified;
+}
+
+static inline uint8_t
+avtab_datum_get_xperm_driver(const avtab_datum_t *last_datum)
+{
+	if (!last_datum || !last_datum->xperms)
+		return 0;
+	return last_datum->xperms->driver;
+}
+
+#endif
diff --git a/libsepol/src/booleans.c b/libsepol/src/booleans.c
index 8e801e9f..3c67414a 100644
--- a/libsepol/src/booleans.c
+++ b/libsepol/src/booleans.c
@@ -1,4 +1,5 @@
 #include <string.h>
+#include <stddef.h>
 #include <stdlib.h>
 
 #include "handle.h"
@@ -116,6 +117,11 @@ int sepol_bool_count(sepol_handle_t *handle __attribute__((unused)),
 		     const sepol_policydb_t *p, unsigned int *response)
 {
 	const policydb_t *policydb = &p->p;
+	if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
 	/* The booleans in the table: nprim also counts values no boolean uses. */
 	*response = policydb->p_bools.table->nel;
 
@@ -130,6 +136,12 @@ int sepol_bool_exists(sepol_handle_t *handle, const sepol_policydb_t *p,
 	const char *cname;
 	char *name = NULL;
 	sepol_bool_key_unpack(key, &cname);
+
+	if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
+		*response = 0;
+		return STATUS_SUCCESS;
+	}
+
 	name = strdup(cname);
 
 	if (!name) {
@@ -154,6 +166,12 @@ int sepol_bool_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 	const char *cname;
 	char *name = NULL;
 	sepol_bool_key_unpack(key, &cname);
+
+	if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
 	name = strdup(cname);
 
 	if (!name)
@@ -227,3 +245,112 @@ err:
 	sepol_bool_free(boolean);
 	return STATUS_ERR;
 }
+
+DEFINE_VALUE_TO_NAME(sepol_bool_value_to_name, "boolean", SYM_BOOLS)
+
+int sepol_bool_query_by_value(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      uint32_t value, sepol_bool_t **response)
+{
+	if (!response)
+		return STATUS_ERR;
+	if (!p) {
+		*response = NULL;
+		return STATUS_ERR;
+	}
+
+	if (policydb_sym_unindexed(&p->p, SYM_BOOLS) || value < 1 ||
+	    value > p->p.p_bools.nprim) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	if (!p->p.bool_val_to_struct[value - 1]) {
+		*response = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	return bool_to_record(handle, &p->p, value - 1, response);
+}
+
+/* ---- Boolean iterator ---- */
+
+struct sepol_bool_iter {
+	const policydb_t *policydb;
+	uint32_t idx;
+	/* Upper bound on idx; 0 when the index is not built. */
+	uint32_t nprim;
+	size_t count;
+};
+
+int sepol_bool_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_bool_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_bool_iter_t *new_iter = malloc(sizeof(sepol_bool_iter_t));
+	if (!new_iter) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	new_iter->policydb = &p->p;
+	new_iter->idx = 0;
+	new_iter->count = 0;
+	new_iter->nprim = !policydb_sym_unindexed(&p->p, SYM_BOOLS) ?
+				  p->p.p_bools.nprim :
+				  0;
+	for (uint32_t i = 0; i < new_iter->nprim; i++) {
+		if (new_iter->policydb->bool_val_to_struct[i])
+			new_iter->count++;
+	}
+
+	*iter = new_iter;
+	return STATUS_SUCCESS;
+}
+
+void sepol_bool_iter_destroy(sepol_bool_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_bool_iter_get_count(const sepol_bool_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_bool_iter_next(sepol_handle_t *handle, sepol_bool_iter_t *iter,
+			 sepol_bool_t **item, int *has_next)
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
+		unsigned int idx = iter->idx;
+		cond_bool_datum_t *datum =
+			iter->policydb->bool_val_to_struct[idx];
+		iter->idx++;
+		if (datum) {
+			int status = bool_to_record(handle, iter->policydb, idx,
+						    item);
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
diff --git a/libsepol/src/conditional_public.c b/libsepol/src/conditional_public.c
new file mode 100644
index 00000000..edf2df3f
--- /dev/null
+++ b/libsepol/src/conditional_public.c
@@ -0,0 +1,309 @@
+#include <assert.h>
+#include <sepol/conditional.h>
+#include <sepol/constants.h>
+
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/conditional.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "av_rule_internal.h"
+#include "debug.h"
+
+/*
+ * sepol_cond_expr_iter_next() returns the internal expr_type unchanged,
+ * so the public SEPOL_COND_* values must stay equal to COND_*.
+ */
+#define SEPOL_COND_SAME_AS(name) \
+	static_assert(SEPOL_##name == (name), "SEPOL_" #name " != " #name)
+SEPOL_COND_SAME_AS(COND_BOOL);
+SEPOL_COND_SAME_AS(COND_NOT);
+SEPOL_COND_SAME_AS(COND_OR);
+SEPOL_COND_SAME_AS(COND_AND);
+SEPOL_COND_SAME_AS(COND_XOR);
+SEPOL_COND_SAME_AS(COND_EQ);
+SEPOL_COND_SAME_AS(COND_NEQ);
+#undef SEPOL_COND_SAME_AS
+
+/* --- Conditional block iterator --- */
+
+struct sepol_cond_iter {
+	const cond_node_t *cur;
+	const cond_node_t *next;
+	size_t count;
+};
+
+int sepol_cond_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_cond_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_cond_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->cur = NULL;
+	tmp->next = p->p.cond_list;
+	tmp->count = 0;
+	for (const cond_node_t *n = p->p.cond_list; n; n = n->next)
+		tmp->count++;
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_cond_iter_destroy(sepol_cond_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_cond_iter_get_count(const sepol_cond_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_cond_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			 sepol_cond_iter_t *iter, int *has_next)
+{
+	if (!iter || !has_next)
+		return STATUS_ERR;
+
+	iter->cur = iter->next;
+	if (!iter->cur) {
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->next = iter->cur->next;
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+/* --- Conditional expression sub-iterator --- */
+
+struct sepol_cond_expr_iter {
+	const cond_expr_t *expr;
+	size_t count;
+};
+
+int sepol_cond_expr_iter_create(sepol_handle_t *handle,
+				const sepol_cond_iter_t *cond_iter,
+				sepol_cond_expr_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!cond_iter) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (!cond_iter->cur) {
+		ERR(handle, "no current conditional block");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_cond_expr_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->expr = cond_iter->cur->expr;
+	tmp->count = 0;
+	for (const cond_expr_t *e = tmp->expr; e; e = e->next)
+		tmp->count++;
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_cond_expr_iter_destroy(sepol_cond_expr_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_cond_expr_iter_get_count(const sepol_cond_expr_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_cond_expr_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			      sepol_cond_expr_iter_t *iter, uint32_t *expr_type,
+			      uint32_t *bool_value, int *has_next)
+{
+	if (!iter || !expr_type || !bool_value || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->expr) {
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*expr_type = iter->expr->expr_type;
+	*bool_value = iter->expr->boolean;
+	*has_next = 1;
+
+	iter->expr = iter->expr->next;
+	return STATUS_SUCCESS;
+}
+
+/* --- Conditional rule list sub-iterator --- */
+
+struct sepol_cond_rule_iter {
+	const cond_av_list_t *cur;
+	const avtab_datum_t *last_datum;
+	uint16_t last_specified;
+	size_t count;
+};
+
+int sepol_cond_rule_iter_create(sepol_handle_t *handle,
+				const sepol_cond_iter_t *cond_iter,
+				int is_true_list, sepol_cond_rule_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!cond_iter) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (!cond_iter->cur) {
+		ERR(handle, "no current conditional block");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_cond_rule_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+	tmp->cur = is_true_list ? cond_iter->cur->true_list :
+				  cond_iter->cur->false_list;
+	tmp->last_datum = NULL;
+	tmp->last_specified = 0;
+	tmp->count = 0;
+	for (const cond_av_list_t *c = tmp->cur; c; c = c->next) {
+		if (c->node)
+			tmp->count++;
+	}
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_cond_rule_iter_destroy(sepol_cond_rule_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_cond_rule_iter_get_count(const sepol_cond_rule_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_cond_rule_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			      sepol_cond_rule_iter_t *iter, uint32_t *ruletype,
+			      uint32_t *source_type, uint32_t *target_type,
+			      uint32_t *target_class, int *has_next)
+{
+	if (!iter || !ruletype || !source_type || !target_type ||
+	    !target_class || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last_datum = NULL;
+		iter->last_specified = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	/* Skip entries with NULL node (pruned/disabled rules) */
+	while (iter->cur && !iter->cur->node)
+		iter->cur = iter->cur->next;
+
+	if (!iter->cur) {
+		iter->last_datum = NULL;
+		iter->last_specified = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	avtab_ptr_t node = iter->cur->node;
+	avtab_key_t *key = &node->key;
+
+	iter->last_datum = &node->datum;
+	iter->last_specified = key->specified;
+
+	*ruletype = key->specified & ~AVTAB_ENABLED;
+	*source_type = key->source_type;
+	*target_type = key->target_type;
+	*target_class = key->target_class;
+	*has_next = 1;
+
+	iter->cur = iter->cur->next;
+	return STATUS_SUCCESS;
+}
+
+uint32_t sepol_cond_rule_iter_get_av_data(const sepol_cond_rule_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_av_data(iter->last_datum, iter->last_specified);
+}
+
+uint32_t sepol_cond_rule_iter_get_type_data(const sepol_cond_rule_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_type_data(iter->last_datum);
+}
+
+uint8_t sepol_cond_rule_iter_get_xperm_type(const sepol_cond_rule_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_xperm_type(iter->last_datum);
+}
+
+uint8_t
+sepol_cond_rule_iter_get_xperm_driver(const sepol_cond_rule_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return avtab_datum_get_xperm_driver(iter->last_datum);
+}
+
+int sepol_cond_rule_xperm_iter_create(sepol_handle_t *handle,
+				      const sepol_cond_rule_iter_t *iter,
+				      sepol_xperm_iter_t **xperm_iter)
+{
+	if (!xperm_iter)
+		return STATUS_ERR;
+	if (!iter) {
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (!iter->last_datum || !iter->last_datum->xperms) {
+		ERR(handle, "no xperms data on current conditional rule entry");
+		*xperm_iter = NULL;
+		return STATUS_ERR;
+	}
+
+	return sepol_xperm_iter_create_from_datum(
+		handle, iter->last_datum->xperms, xperm_iter);
+}
-- 
2.56.1

