Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461732;
	b=lRnqVwx9Oymkb1Z0w7RqiubROQ6GqrhaZqjujUms636yrLuC6/IBZJtO9n2gb2fNM0e1
	 oJ6WSXLE7L6P+9kpprJMX068kXu0R0xVMuYIzQ5AjRdqhBayD4AGv73WK/126P0+YlHsm
	 4paEoAsQULVhJeDN/BlYkTpbdrkggKPeKCA+0lzs6eomzpXtlGp+5ICNArs4T2W85QcQ1
	 oco9OuDi/8RaEPh0Mh6NS0xsAli9+GWuXafY8mt9LfOXyMln0s4bApbc36zleGVIvwUdt
	 cqrnKNlrHdP25xXvdoJxji7G1joNEX/Zu5KdwiHE/AwEYZELsjOAzti/TUq8jB1Uexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461732;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=cho7H1Xj5p+LSFhy4iy+MymeuJK/gO3OKD+VWjo01G4=;
	b=P2IphPMVkPwyacHTcrr/kdE3aV2qcJt9BUQf0oeEB7v298cE2rnzITDkQUs6eORm0JAF
	 Gg+ES9Q5MV7FveGRFr5TfaQgkFU5oMBOjHduX+RT36hPiVRtfCXGslMVNagxvF/PAG1BJ
	 kHMnDlu5o9M/cg9b25DRwk5lm6x7ePEzrK378D8gZkqvpl4SdkIuuIlidVJuH7LyV45ko
	 x6snVUapQOzUAGWODdkCNDgt7ODztGV+wFA8eKl6e0BB0Oquw/fRLCIVDC+/M38VbAu+2
	 AQd5xRRGSbCA0z2uvLrlvcmPKvki+Ekx/9NOYWkgqOPlQbHlRUToflIxLVP6zOKzxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+atEAHH;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D4F606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4D4F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+atEAHH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cho7H1Xj5p+LSFhy4iy+MymeuJK/gO3OKD+VWjo01G4=;
	b=G+atEAHHqK85pRh+ZEfWMA8HfzKbnS7bSoezLwRJrV5PpbuMo97OeV2HXvTOkCvHfI+BIp
	Z21zUgfcKS+VFttiVX4ft4sCeacsxGLg7HOcV6wQaeN9/u9o7tzfkKc6yBzmb9SYRuNsIq
	S7j1eK+BC+OTEUoswSWqJ7/Ad0wsRfI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-128-Is8fAFFfMNGhF0RwkgzVNA-1; Wed,
 16 Dec 2026 22:55:27 +0000
X-MC-Unique: Is8fAFFfMNGhF0RwkgzVNA-1
X-Mimecast-MFC-AGG-ID: Is8fAFFfMNGhF0RwkgzVNA_1797461726
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6A9881956094
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:26 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B9C451956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:25 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 07/17] libsepol: add public class record structure
Date: Wed, 16 Dec 2026 23:55:05 +0100
Message-ID: <20261216225515.837661-8-jjanasek@redhat.com>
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

Introduce sepol_class_t with a getter API for a class's name,
common, permissions, constraints, validatetrans expressions, and the
four default_* object-labelling rules (default_user, default_role,
default_type, default_range), without exposing internal class_datum_t
or constraint_node_t. As with sepol_type_t and sepol_role_t there is
no accessor for the numeric value.

Only the getters, clone, free and the key functions are public. The
constructors and setters of the class, constraint and constraint
expression records are declared in the uninstalled
src/class_record_internal.h. Inside the library, adding a constraint
to a class, or an expression to a constraint, transfers ownership,
and a second add of the same object is rejected, so nothing can be
freed twice.

The SEPOL_CEXPR_* and SEPOL_CLASS_DEFAULT_* values are static_assert()ed
equal to the internal ones.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/class_record.h |  201 +++++
 libsepol/src/class_record.c           | 1052 +++++++++++++++++++++++++
 libsepol/src/class_record_internal.h  |  142 ++++
 3 files changed, 1395 insertions(+)
 create mode 100644 libsepol/include/sepol/class_record.h
 create mode 100644 libsepol/src/class_record.c
 create mode 100644 libsepol/src/class_record_internal.h

diff --git a/libsepol/include/sepol/class_record.h b/libsepol/include/sepol/class_record.h
new file mode 100644
index 00000000..5a6d1e68
--- /dev/null
+++ b/libsepol/include/sepol/class_record.h
@@ -0,0 +1,201 @@
+#ifndef _SEPOL_CLASS_RECORD_H_
+#define _SEPOL_CLASS_RECORD_H_
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+struct sepol_class;
+typedef struct sepol_class sepol_class_t;
+struct sepol_class_key;
+typedef struct sepol_class_key sepol_class_key_t;
+
+struct sepol_constraint;
+typedef struct sepol_constraint sepol_constraint_t;
+struct sepol_constraint_expr;
+typedef struct sepol_constraint_expr sepol_constraint_expr_t;
+
+/* Key */
+extern int sepol_class_key_create(sepol_handle_t *handle, const char *name,
+				  sepol_class_key_t **key);
+extern void sepol_class_key_unpack(const sepol_class_key_t *key,
+				   const char **name);
+extern int sepol_class_key_extract(sepol_handle_t *handle,
+				   const sepol_class_t *cls,
+				   sepol_class_key_t **key);
+extern void sepol_class_key_free(sepol_class_key_t *key);
+
+extern int sepol_class_compare(const sepol_class_t *cls,
+			       const sepol_class_key_t *key);
+extern int sepol_class_compare2(const sepol_class_t *cls,
+				const sepol_class_t *class2);
+
+/* Class name */
+extern const char *sepol_class_get_name(const sepol_class_t *cls);
+
+/* Common name */
+extern const char *sepol_class_get_common(const sepol_class_t *cls);
+
+/* Class-specific permissions. sepol_class_get_perms() allocates the array
+ * (free() it) but the strings in it are borrowed from the record and are
+ * valid until sepol_class_free(). */
+extern int sepol_class_has_perm(const sepol_class_t *cls, const char *perm);
+extern int sepol_class_get_perms(sepol_handle_t *handle,
+				 const sepol_class_t *cls, const char ***perms,
+				 uint32_t *num_perms);
+
+/*
+ * Constraints
+ *
+ * The *_get_* accessors below (sepol_class_get_constraints(),
+ * sepol_class_get_validatetrans(), sepol_constraint_get_exprs(), and
+ * their perm/name siblings) allocate the outer array but fill it with
+ * pointers BORROWED from the record. free() the array; never call
+ * sepol_constraint_free() / sepol_constraint_expr_free() on an element,
+ * since those objects are still owned by the class and will be freed
+ * again by sepol_class_free(). The array is valid until the record
+ * is freed.
+ */
+extern int sepol_class_get_constraints(sepol_handle_t *handle,
+				       const sepol_class_t *cls,
+				       const sepol_constraint_t ***constraints,
+				       uint32_t *num_constraints);
+
+/* Validate transitions */
+extern int
+sepol_class_get_validatetrans(sepol_handle_t *handle, const sepol_class_t *cls,
+			      const sepol_constraint_t ***validatetrans,
+			      uint32_t *num_validatetrans);
+
+/*
+ * Defaults. Each getter returns 0, which is no SEPOL_CLASS_DEFAULT_*, when
+ * the class sets no default, and for a NULL class.
+ */
+#define SEPOL_CLASS_DEFAULT_SOURCE 1
+#define SEPOL_CLASS_DEFAULT_TARGET 2
+extern int sepol_class_get_default_user(const sepol_class_t *cls);
+extern int sepol_class_get_default_role(const sepol_class_t *cls);
+extern int sepol_class_get_default_type(const sepol_class_t *cls);
+
+#define SEPOL_CLASS_DEFAULT_SOURCE_LOW 1
+#define SEPOL_CLASS_DEFAULT_SOURCE_HIGH 2
+#define SEPOL_CLASS_DEFAULT_SOURCE_LOW_HIGH 3
+#define SEPOL_CLASS_DEFAULT_TARGET_LOW 4
+#define SEPOL_CLASS_DEFAULT_TARGET_HIGH 5
+#define SEPOL_CLASS_DEFAULT_TARGET_LOW_HIGH 6
+#define SEPOL_CLASS_DEFAULT_GLBLUB 7
+extern int sepol_class_get_default_range(const sepol_class_t *cls);
+
+/* Clone/Destroy */
+extern int sepol_class_clone(sepol_handle_t *handle, const sepol_class_t *cls,
+			     sepol_class_t **class_ptr);
+extern void sepol_class_free(sepol_class_t *cls);
+
+/* Constraints */
+extern int sepol_constraint_clone(sepol_handle_t *handle,
+				  const sepol_constraint_t *constraint,
+				  sepol_constraint_t **constraint_ptr);
+extern void sepol_constraint_free(sepol_constraint_t *constraint);
+
+/* Constrained permissions */
+extern int sepol_constraint_has_perm(const sepol_constraint_t *constraint,
+				     const char *perm);
+extern int sepol_constraint_get_perms(sepol_handle_t *handle,
+				      const sepol_constraint_t *constraint,
+				      const char ***perms, uint32_t *num_perms);
+
+/* Constraint sub expressions, in postfix (reverse polish) order, as the
+ * policy stores them: an operator (SEPOL_CEXPR_TYPE_NOT, _AND or _OR)
+ * follows its operands and has no attributes, names or operator of its
+ * own. */
+extern int sepol_constraint_get_exprs(sepol_handle_t *handle,
+				      const sepol_constraint_t *constraint,
+				      const sepol_constraint_expr_t ***exprs,
+				      uint32_t *num_exprs);
+
+/* Constraint expressions.
+ *
+ * For a type expression, sepol_constraint_expr_get_names() reports the
+ * type set as written in policy source, not the set the kernel actually
+ * evaluates: policy expansion keeps the written set for
+ * sepol_compute_av_reason_buffer() and the resolved membership is not
+ * exposed. So `constrain file write (t1 == some_attr)` yields
+ * "some_attr", not the types belonging to it, on every policy type,
+ * including SEPOL_POLICY_KERN. Callers wanting the resolved set should
+ * expand the attribute themselves via sepol_type_query().
+ *
+ * Role names are different: on a kernel policy a role attribute is
+ * replaced by its member roles, so `r1 == some_role_attr` yields the
+ * member roles there, but the role attribute on a base or module policy.
+ * On a base or module policy, a role attribute that an optional block
+ * declares or extends can also change the names; see "Optional blocks" in
+ * sepol/policydb.h.
+ *
+ * Separately, a negated type set and the "*" and "~" forms of a type set
+ * have no representation on the public record. No compiler in this tree
+ * currently emits them for a constraint -- checkpolicy does not accept
+ * them in constraint type lists and CIL expresses negation with a "not"
+ * expression -- but the binary format permits them, so a policy from
+ * another producer would lose them here.
+ */
+
+extern int sepol_constraint_expr_clone(sepol_handle_t *handle,
+				       const sepol_constraint_expr_t *expr,
+				       sepol_constraint_expr_t **expr_ptr);
+extern void sepol_constraint_expr_free(sepol_constraint_expr_t *expr);
+
+/* Constraint expr type */
+#define SEPOL_CEXPR_TYPE_NOT 1 /* not expr */
+#define SEPOL_CEXPR_TYPE_AND 2 /* expr and expr */
+#define SEPOL_CEXPR_TYPE_OR 3 /* expr or expr */
+#define SEPOL_CEXPR_TYPE_ATTR 4 /* attr op attr */
+#define SEPOL_CEXPR_TYPE_NAMES 5 /* attr op names */
+/* Returns 0, which is no SEPOL_CEXPR_TYPE_*, for a NULL expression. */
+extern uint32_t
+sepol_constraint_expr_get_type(const sepol_constraint_expr_t *expr);
+
+/* Constraint expr attr */
+#define SEPOL_CEXPR_ATTR_USER 1 /* user */
+#define SEPOL_CEXPR_ATTR_ROLE 2 /* role */
+#define SEPOL_CEXPR_ATTR_TYPE 4 /* type */
+#define SEPOL_CEXPR_ATTR_TARGET 8 /* target if set, source otherwise */
+#define SEPOL_CEXPR_ATTR_XTARGET \
+	16 /* special 3rd target for validatetrans rule */
+#define SEPOL_CEXPR_ATTR_L1L2 32 /* low level 1 vs. low level 2 */
+#define SEPOL_CEXPR_ATTR_L1H2 64 /* low level 1 vs. high level 2 */
+#define SEPOL_CEXPR_ATTR_H1L2 128 /* high level 1 vs. low level 2 */
+#define SEPOL_CEXPR_ATTR_H1H2 256 /* high level 1 vs. high level 2 */
+#define SEPOL_CEXPR_ATTR_L1H1 512 /* low level 1 vs. high level 1 */
+#define SEPOL_CEXPR_ATTR_L2H2 1024 /* low level 2 vs. high level 2 */
+/* True if the expression has any of the attribute bits in attr. */
+extern int sepol_constraint_expr_has_attr(const sepol_constraint_expr_t *expr,
+					  uint32_t attr);
+
+/* Constraint expr attr or names operator */
+#define SEPOL_CEXPR_OP_EQ 1 /* == or eq */
+#define SEPOL_CEXPR_OP_NEQ 2 /* != */
+#define SEPOL_CEXPR_OP_DOM 3 /* dom */
+#define SEPOL_CEXPR_OP_DOMBY 4 /* domby  */
+#define SEPOL_CEXPR_OP_INCOMP 5 /* incomp */
+/* Returns 0, which is no SEPOL_CEXPR_OP_*, for a NULL expression or one
+ * without an operator. */
+extern uint32_t
+sepol_constraint_expr_get_op(const sepol_constraint_expr_t *expr);
+
+/* Constraint names */
+extern int sepol_constraint_expr_has_name(const sepol_constraint_expr_t *expr,
+					  const char *name);
+extern int sepol_constraint_expr_get_names(sepol_handle_t *handle,
+					   const sepol_constraint_expr_t *expr,
+					   const char ***names,
+					   uint32_t *num_names);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/class_record.c b/libsepol/src/class_record.c
new file mode 100644
index 00000000..c17616f1
--- /dev/null
+++ b/libsepol/src/class_record.c
@@ -0,0 +1,1052 @@
+#include <sepol/class_record.h>
+
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include "sepol/policydb/util.h"
+#include "debug.h"
+#include "class_record_internal.h"
+#include "iter_helpers.h"
+#include <assert.h>
+#include <sepol/policydb/constraint.h>
+#include <sepol/policydb/policydb.h>
+
+/*
+ * These public values repeat internal ones from the sepol/policydb/
+ * headers, which callers of the public API do not include. Keep the two
+ * in step.
+ */
+#define SEPOL_SAME_VALUE(pub, internal) \
+	static_assert((pub) == (internal), #pub " != " #internal)
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_SOURCE, DEFAULT_SOURCE);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_TARGET, DEFAULT_TARGET);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_SOURCE_LOW, DEFAULT_SOURCE_LOW);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_SOURCE_HIGH, DEFAULT_SOURCE_HIGH);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_SOURCE_LOW_HIGH, DEFAULT_SOURCE_LOW_HIGH);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_TARGET_LOW, DEFAULT_TARGET_LOW);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_TARGET_HIGH, DEFAULT_TARGET_HIGH);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_TARGET_LOW_HIGH, DEFAULT_TARGET_LOW_HIGH);
+SEPOL_SAME_VALUE(SEPOL_CLASS_DEFAULT_GLBLUB, DEFAULT_GLBLUB);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_TYPE_NOT, CEXPR_NOT);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_TYPE_AND, CEXPR_AND);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_TYPE_OR, CEXPR_OR);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_TYPE_ATTR, CEXPR_ATTR);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_TYPE_NAMES, CEXPR_NAMES);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_USER, CEXPR_USER);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_ROLE, CEXPR_ROLE);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_TYPE, CEXPR_TYPE);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_TARGET, CEXPR_TARGET);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_XTARGET, CEXPR_XTARGET);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_L1L2, CEXPR_L1L2);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_L1H2, CEXPR_L1H2);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_H1L2, CEXPR_H1L2);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_H1H2, CEXPR_H1H2);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_L1H1, CEXPR_L1H1);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_ATTR_L2H2, CEXPR_L2H2);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_OP_EQ, CEXPR_EQ);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_OP_NEQ, CEXPR_NEQ);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_OP_DOM, CEXPR_DOM);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_OP_DOMBY, CEXPR_DOMBY);
+SEPOL_SAME_VALUE(SEPOL_CEXPR_OP_INCOMP, CEXPR_INCOMP);
+#undef SEPOL_SAME_VALUE
+
+struct sepol_class {
+	char *name;
+	char *common;
+	char **perms;
+	uint32_t num_perms;
+	sepol_constraint_t **constraints;
+	uint32_t num_constraints;
+	sepol_constraint_t **validatetrans;
+	uint32_t num_validatetrans;
+	int default_user;
+	int default_role;
+	int default_type;
+	int default_range;
+};
+
+struct sepol_class_key {
+	char *name;
+};
+
+struct sepol_constraint {
+	char **perms;
+	uint32_t num_perms;
+	sepol_constraint_expr_t **exprs;
+	uint32_t num_exprs;
+	/*
+	 * Set once this constraint has been handed to a class, by either
+	 * sepol_class_add_constraint() or sepol_class_add_validatetrans().
+	 * Both take ownership, and sepol_class_free() frees every element
+	 * of both arrays, so accepting the same constraint a second time -
+	 * into the other array of the same class, into the same array
+	 * twice, or into a second class - would free it more than once.
+	 * constraint_array_add() rejects that; see the comment there.
+	 */
+	int owned;
+};
+
+struct sepol_constraint_expr {
+	uint32_t expr_type;
+	uint32_t attr;
+	uint32_t op;
+	char **names;
+	uint32_t num_names;
+	/*
+	 * Set once this expression has been handed to a constraint by
+	 * sepol_constraint_insert_expr(), for the same reason as
+	 * sepol_constraint::owned above: the insert stores the pointer
+	 * rather than a copy, and both sepol_constraint_free() and
+	 * sepol_constraint_remove_expr() free whatever is in the slot, so
+	 * aliasing one expression into two constraints - or twice into one
+	 * - would free it more than once.
+	 */
+	int owned;
+};
+
+/* Key */
+int sepol_class_key_create(sepol_handle_t *handle, const char *name,
+			   sepol_class_key_t **key)
+{
+	if (!key)
+		return STATUS_ERR;
+	if (!name) {
+		ERR(handle, "name is NULL");
+		*key = NULL;
+		return STATUS_ERR;
+	}
+	sepol_class_key_t *tmp_key = malloc(sizeof(sepol_class_key_t));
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
+void sepol_class_key_unpack(const sepol_class_key_t *key, const char **name)
+{
+	if (name)
+		*name = key ? key->name : NULL;
+}
+
+int sepol_class_key_extract(sepol_handle_t *handle, const sepol_class_t *cls,
+			    sepol_class_key_t **key)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	if (!cls->name) {
+		ERR(handle, "class name is NULL");
+		return STATUS_ERR;
+	}
+	return sepol_class_key_create(handle, cls->name, key);
+}
+
+void sepol_class_key_free(sepol_class_key_t *key)
+{
+	if (!key)
+		return;
+	free(key->name);
+	free(key);
+}
+
+int sepol_class_compare(const sepol_class_t *cls, const sepol_class_key_t *key)
+{
+	if (!cls || !key || !cls->name || !key->name)
+		return -1;
+	return strcmp(cls->name, key->name);
+}
+
+int sepol_class_compare2(const sepol_class_t *cls, const sepol_class_t *cls2)
+{
+	if (!cls || !cls2 || !cls->name || !cls2->name)
+		return -1;
+	return strcmp(cls->name, cls2->name);
+}
+
+/* Class name */
+const char *sepol_class_get_name(const sepol_class_t *cls)
+{
+	return cls ? cls->name : NULL;
+}
+
+int sepol_class_set_name(sepol_handle_t *handle, sepol_class_t *cls,
+			 const char *name)
+{
+	if (!cls || !name) {
+		ERR(handle, "class or name is NULL");
+		return STATUS_ERR;
+	}
+	char *tmp_name = strdup(name);
+	if (!tmp_name) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+	free(cls->name);
+	cls->name = tmp_name;
+	return STATUS_SUCCESS;
+}
+
+/* Common name */
+const char *sepol_class_get_common(const sepol_class_t *cls)
+{
+	return cls ? cls->common : NULL;
+}
+
+int sepol_class_set_common(sepol_handle_t *handle, sepol_class_t *cls,
+			   const char *common)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	if (common) {
+		char *tmp_common = strdup(common);
+		if (!tmp_common) {
+			ERR(handle, "out of memory");
+			return STATUS_ERR;
+		}
+		free(cls->common);
+		cls->common = tmp_common;
+	} else {
+		free(cls->common);
+		cls->common = NULL;
+	}
+	return STATUS_SUCCESS;
+}
+
+/* Class-specific permissions */
+int sepol_class_has_perm(const sepol_class_t *cls, const char *perm)
+{
+	if (!cls)
+		return 0;
+	return string_list_contains(cls->perms, cls->num_perms, perm);
+}
+
+int sepol_class_get_perms(sepol_handle_t *handle, const sepol_class_t *cls,
+			  const char ***perms, uint32_t *num_perms)
+{
+	if (!perms || !num_perms)
+		return STATUS_ERR;
+	if (!cls) {
+		*perms = NULL;
+		*num_perms = 0;
+		return STATUS_ERR;
+	}
+	return string_list_scopy(handle, cls->perms, cls->num_perms, perms,
+				 num_perms);
+}
+
+int sepol_class_add_perm(sepol_handle_t *handle, sepol_class_t *cls,
+			 const char *perm)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_add_unique(handle, &cls->perms, &cls->num_perms,
+				      perm);
+}
+
+int sepol_class_del_perm(sepol_handle_t *handle, sepol_class_t *cls,
+			 const char *perm)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_del(cls->perms, &cls->num_perms, perm);
+}
+
+/*
+ * sepol_class_t stores two separate but identically-shaped arrays of
+ * sepol_constraint_t* (constraints and validatetrans). The following three
+ * helpers implement the shared get/add/del logic once; the public
+ * constraint/validatetrans functions below are thin wrappers that select
+ * which array/count pair to operate on.
+ */
+static int constraint_array_copy_out(sepol_handle_t *handle,
+				     sepol_constraint_t *const *arr,
+				     uint32_t count,
+				     const sepol_constraint_t ***out_arr,
+				     uint32_t *out_count)
+{
+	if (!out_arr || !out_count)
+		return STATUS_ERR;
+
+	if (count == 0) {
+		*out_arr = NULL;
+		*out_count = 0;
+		return STATUS_SUCCESS;
+	}
+
+	const sepol_constraint_t **tmp =
+		calloc(count, sizeof(const sepol_constraint_t *));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+
+	for (uint32_t i = 0; i < count; i++)
+		tmp[i] = arr[i];
+
+	*out_arr = tmp;
+	*out_count = count;
+
+	return STATUS_SUCCESS;
+}
+
+static int constraint_array_add(sepol_handle_t *handle,
+				sepol_constraint_t ***arr, uint32_t *count,
+				sepol_constraint_t *constraint,
+				const char *desc)
+{
+	if (!constraint) {
+		ERR(handle, "%s is NULL", desc);
+		return STATUS_ERR;
+	}
+	/*
+	 * Adding a constraint transfers ownership to the class, and
+	 * sepol_class_free() frees each element of constraints[] and of
+	 * validatetrans[]. A constraint that is already owned must
+	 * therefore be rejected rather than aliased into a second slot,
+	 * which would be freed twice. Callers that want the same rule in
+	 * both roles should pass a sepol_constraint_clone().
+	 */
+	if (constraint->owned) {
+		ERR(handle, "%s is already owned by a class", desc);
+		return STATUS_ERR;
+	}
+	if (*count == UINT32_MAX) {
+		ERR(handle, "too many %ss", desc);
+		return STATUS_ERR;
+	}
+	sepol_constraint_t **tmp =
+		reallocarray(*arr, *count + 1, sizeof(sepol_constraint_t *));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+	*arr = tmp;
+	(*arr)[*count] = constraint;
+	(*count)++;
+	constraint->owned = 1;
+
+	return STATUS_SUCCESS;
+}
+
+/*
+ * Removes exactly the constraint object identified by `constraint`'s
+ * pointer identity, not by deep value equality. sepol_class_add_constraint()/
+ * sepol_class_add_validatetrans() explicitly document that a constraint is
+ * "stored by reference (not copied)", and legitimate policies can and do
+ * have multiple structurally-identical constrain/validatetrans rules
+ * (nothing about the add path deduplicates by value) -- so matching by
+ * value here would delete every value-equal sibling object too, freeing
+ * ones the caller never asked to remove and may still hold a pointer to
+ * (a real use-after-free/double-free risk for the caller), not just the
+ * one instance actually passed in.
+ */
+static int constraint_array_del(sepol_handle_t *handle,
+				sepol_constraint_t **arr, uint32_t *count,
+				const sepol_constraint_t *constraint)
+{
+	if (!constraint)
+		return STATUS_ERR;
+
+	for (uint32_t i = *count; i > 0; i--) {
+		if (arr[i - 1] == constraint) {
+			sepol_constraint_free(arr[i - 1]);
+			(*count)--;
+			if (i - 1 < *count)
+				arr[i - 1] = arr[*count];
+			return STATUS_SUCCESS;
+		}
+	}
+	ERR(handle, "constraint not found");
+	return STATUS_ERR;
+}
+
+/* Constraints */
+int sepol_class_get_constraints(sepol_handle_t *handle,
+				const sepol_class_t *cls,
+				const sepol_constraint_t ***constraints,
+				uint32_t *num_constraints)
+{
+	if (!constraints || !num_constraints)
+		return STATUS_ERR;
+	if (!cls) {
+		*constraints = NULL;
+		*num_constraints = 0;
+		return STATUS_ERR;
+	}
+
+	return constraint_array_copy_out(handle, cls->constraints,
+					 cls->num_constraints, constraints,
+					 num_constraints);
+}
+
+int sepol_class_add_constraint(sepol_handle_t *handle, sepol_class_t *cls,
+			       sepol_constraint_t *constraint)
+{
+	if (!cls) {
+		ERR(handle, "class or constraint is NULL");
+		return STATUS_ERR;
+	}
+
+	return constraint_array_add(handle, &cls->constraints,
+				    &cls->num_constraints, constraint,
+				    "constraint");
+}
+
+int sepol_class_del_constraint(sepol_handle_t *handle, sepol_class_t *cls,
+			       const sepol_constraint_t *constraint)
+{
+	if (!cls)
+		return STATUS_ERR;
+
+	return constraint_array_del(handle, cls->constraints,
+				    &cls->num_constraints, constraint);
+}
+
+/* Validate transitions */
+int sepol_class_get_validatetrans(sepol_handle_t *handle,
+				  const sepol_class_t *cls,
+				  const sepol_constraint_t ***validatetrans,
+				  uint32_t *num_validatetrans)
+{
+	if (!validatetrans || !num_validatetrans)
+		return STATUS_ERR;
+	if (!cls) {
+		*validatetrans = NULL;
+		*num_validatetrans = 0;
+		return STATUS_ERR;
+	}
+
+	return constraint_array_copy_out(handle, cls->validatetrans,
+					 cls->num_validatetrans, validatetrans,
+					 num_validatetrans);
+}
+
+int sepol_class_add_validatetrans(sepol_handle_t *handle, sepol_class_t *cls,
+				  sepol_constraint_t *validatetrans)
+{
+	if (!cls) {
+		ERR(handle, "class or validatetrans is NULL");
+		return STATUS_ERR;
+	}
+
+	return constraint_array_add(handle, &cls->validatetrans,
+				    &cls->num_validatetrans, validatetrans,
+				    "validatetrans");
+}
+
+int sepol_class_del_validatetrans(sepol_handle_t *handle, sepol_class_t *cls,
+				  const sepol_constraint_t *validatetrans)
+{
+	if (!cls)
+		return STATUS_ERR;
+
+	return constraint_array_del(handle, cls->validatetrans,
+				    &cls->num_validatetrans, validatetrans);
+}
+
+/* Defaults */
+int sepol_class_get_default_user(const sepol_class_t *cls)
+{
+	return cls ? cls->default_user : 0;
+}
+
+int sepol_class_set_default_user(sepol_handle_t *handle, sepol_class_t *cls,
+				 int default_user)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	cls->default_user = default_user;
+	return STATUS_SUCCESS;
+}
+
+int sepol_class_get_default_role(const sepol_class_t *cls)
+{
+	return cls ? cls->default_role : 0;
+}
+
+int sepol_class_set_default_role(sepol_handle_t *handle, sepol_class_t *cls,
+				 int default_role)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	cls->default_role = default_role;
+	return STATUS_SUCCESS;
+}
+
+int sepol_class_get_default_type(const sepol_class_t *cls)
+{
+	return cls ? cls->default_type : 0;
+}
+
+int sepol_class_set_default_type(sepol_handle_t *handle, sepol_class_t *cls,
+				 int default_type)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	cls->default_type = default_type;
+	return STATUS_SUCCESS;
+}
+
+int sepol_class_get_default_range(const sepol_class_t *cls)
+{
+	return cls ? cls->default_range : 0;
+}
+
+int sepol_class_set_default_range(sepol_handle_t *handle, sepol_class_t *cls,
+				  int default_range)
+{
+	if (!cls) {
+		ERR(handle, "class is NULL");
+		return STATUS_ERR;
+	}
+	cls->default_range = default_range;
+	return STATUS_SUCCESS;
+}
+
+/* Create/Clone/Destroy */
+int sepol_class_create(sepol_handle_t *handle, sepol_class_t **class_ptr)
+{
+	sepol_class_t *tmp;
+
+	if (!class_ptr)
+		return STATUS_ERR;
+
+	tmp = malloc(sizeof(sepol_class_t));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*class_ptr = NULL;
+		return STATUS_ERR;
+	}
+	memset(tmp, 0, sizeof(sepol_class_t));
+	*class_ptr = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_class_clone(sepol_handle_t *handle, const sepol_class_t *cls,
+		      sepol_class_t **class_ptr)
+{
+	sepol_class_t *tmp = NULL;
+
+	if (!class_ptr)
+		return STATUS_ERR;
+	if (!cls) {
+		*class_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	if (sepol_class_create(handle, &tmp))
+		goto err;
+
+	if (sepol_class_set_name(handle, tmp, cls->name))
+		goto err;
+	if (sepol_class_set_common(handle, tmp, cls->common))
+		goto err;
+	for (size_t i = 0; i < cls->num_perms; i++) {
+		if (sepol_class_add_perm(handle, tmp, cls->perms[i]))
+			goto err;
+	}
+	for (size_t i = 0; i < cls->num_constraints; i++) {
+		sepol_constraint_t *cloned_constraint = NULL;
+		if (sepol_constraint_clone(handle, cls->constraints[i],
+					   &cloned_constraint))
+			goto err;
+		if (sepol_class_add_constraint(handle, tmp,
+					       cloned_constraint)) {
+			sepol_constraint_free(cloned_constraint);
+			goto err;
+		}
+	}
+	for (size_t i = 0; i < cls->num_validatetrans; i++) {
+		sepol_constraint_t *cloned_vt = NULL;
+		if (sepol_constraint_clone(handle, cls->validatetrans[i],
+					   &cloned_vt))
+			goto err;
+		if (sepol_class_add_validatetrans(handle, tmp, cloned_vt)) {
+			sepol_constraint_free(cloned_vt);
+			goto err;
+		}
+	}
+	if (sepol_class_set_default_user(handle, tmp, cls->default_user))
+		goto err;
+	if (sepol_class_set_default_role(handle, tmp, cls->default_role))
+		goto err;
+	if (sepol_class_set_default_type(handle, tmp, cls->default_type))
+		goto err;
+	if (sepol_class_set_default_range(handle, tmp, cls->default_range))
+		goto err;
+
+	*class_ptr = tmp;
+	return STATUS_SUCCESS;
+
+err:
+	sepol_class_free(tmp);
+	*class_ptr = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_class_free(sepol_class_t *cls)
+{
+	if (!cls)
+		return;
+
+	free(cls->name);
+	free(cls->common);
+	for (size_t i = 0; i < cls->num_perms; i++)
+		free(cls->perms[i]);
+	free(cls->perms);
+	for (size_t i = 0; i < cls->num_constraints; i++)
+		sepol_constraint_free(cls->constraints[i]);
+	free(cls->constraints);
+	for (size_t i = 0; i < cls->num_validatetrans; i++)
+		sepol_constraint_free(cls->validatetrans[i]);
+	free(cls->validatetrans);
+	free(cls);
+}
+
+/* Constraints */
+int sepol_constraint_create(sepol_handle_t *handle,
+			    sepol_constraint_t **constraint_ptr)
+{
+	sepol_constraint_t *tmp;
+
+	if (!constraint_ptr)
+		return STATUS_ERR;
+
+	tmp = malloc(sizeof(sepol_constraint_t));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*constraint_ptr = NULL;
+		return STATUS_ERR;
+	}
+	memset(tmp, 0, sizeof(sepol_constraint_t));
+	*constraint_ptr = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_clone(sepol_handle_t *handle,
+			   const sepol_constraint_t *constraint,
+			   sepol_constraint_t **constraint_ptr)
+{
+	if (!constraint_ptr)
+		return STATUS_ERR;
+	if (!constraint) {
+		*constraint_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_constraint_t *tmp;
+	if (sepol_constraint_create(handle, &tmp)) {
+		*constraint_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	for (size_t i = 0; i < constraint->num_perms; i++) {
+		if (sepol_constraint_add_perm(handle, tmp,
+					      constraint->perms[i]))
+			goto err;
+	}
+
+	for (size_t i = 0; i < constraint->num_exprs; i++) {
+		sepol_constraint_expr_t *cloned_expr = NULL;
+		if (sepol_constraint_expr_clone(handle, constraint->exprs[i],
+						&cloned_expr))
+			goto err;
+		if (sepol_constraint_insert_expr(handle, tmp, i, cloned_expr)) {
+			sepol_constraint_expr_free(cloned_expr);
+			goto err;
+		}
+	}
+	*constraint_ptr = tmp;
+	return STATUS_SUCCESS;
+
+err:
+	sepol_constraint_free(tmp);
+	*constraint_ptr = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_constraint_free(sepol_constraint_t *constraint)
+{
+	if (!constraint)
+		return;
+
+	for (size_t i = 0; i < constraint->num_perms; i++)
+		free(constraint->perms[i]);
+	free(constraint->perms);
+	for (size_t i = 0; i < constraint->num_exprs; i++)
+		sepol_constraint_expr_free(constraint->exprs[i]);
+	free(constraint->exprs);
+	free(constraint);
+}
+
+/* Constrained permissions */
+int sepol_constraint_has_perm(const sepol_constraint_t *constraint,
+			      const char *perm)
+{
+	if (!constraint)
+		return 0;
+	return string_list_contains(constraint->perms, constraint->num_perms,
+				    perm);
+}
+
+int sepol_constraint_get_perms(sepol_handle_t *handle,
+			       const sepol_constraint_t *constraint,
+			       const char ***perms, uint32_t *num_perms)
+{
+	if (!perms || !num_perms)
+		return STATUS_ERR;
+	if (!constraint) {
+		*perms = NULL;
+		*num_perms = 0;
+		return STATUS_ERR;
+	}
+	return string_list_scopy(handle, constraint->perms,
+				 constraint->num_perms, perms, num_perms);
+}
+
+int sepol_constraint_add_perm(sepol_handle_t *handle,
+			      sepol_constraint_t *constraint, const char *perm)
+{
+	if (!constraint) {
+		ERR(handle, "constraint is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_add_unique(handle, &constraint->perms,
+				      &constraint->num_perms, perm);
+}
+
+int sepol_constraint_del_perm(sepol_handle_t *handle,
+			      sepol_constraint_t *constraint, const char *perm)
+{
+	if (!constraint) {
+		ERR(handle, "constraint is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_del(constraint->perms, &constraint->num_perms, perm);
+}
+
+/* Constraint sub expresessions */
+int sepol_constraint_get_exprs(sepol_handle_t *handle,
+			       const sepol_constraint_t *constraint,
+			       const sepol_constraint_expr_t ***exprs,
+			       uint32_t *num_exprs)
+{
+	if (!exprs || !num_exprs)
+		return STATUS_ERR;
+	if (!constraint) {
+		*exprs = NULL;
+		*num_exprs = 0;
+		return STATUS_ERR;
+	}
+
+	if (constraint->num_exprs == 0) {
+		*exprs = NULL;
+		*num_exprs = 0;
+		return STATUS_SUCCESS;
+	}
+
+	const sepol_constraint_expr_t **tmp = calloc(
+		constraint->num_exprs, sizeof(const sepol_constraint_expr_t *));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+
+	for (uint32_t i = 0; i < constraint->num_exprs; i++)
+		tmp[i] = constraint->exprs[i];
+
+	*exprs = tmp;
+	*num_exprs = constraint->num_exprs;
+
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_insert_expr(sepol_handle_t *handle,
+				 sepol_constraint_t *constraint, uint32_t index,
+				 sepol_constraint_expr_t *expr)
+{
+	if (!constraint || !expr) {
+		ERR(handle, "constraint or expr is NULL");
+		return STATUS_ERR;
+	}
+	/*
+	 * Inserting transfers ownership to the constraint; see the comment
+	 * on sepol_constraint_expr::owned. Reject an expression that is
+	 * already owned instead of aliasing it into a second slot, which
+	 * would later be freed twice. Callers that want the same expression
+	 * in two places should pass a sepol_constraint_expr_clone().
+	 */
+	if (expr->owned) {
+		ERR(handle, "expr is already owned by a constraint");
+		return STATUS_ERR;
+	}
+	if (index > constraint->num_exprs) {
+		ERR(handle, "index out of bounds");
+		return STATUS_ERR;
+	}
+	if (constraint->num_exprs == UINT32_MAX) {
+		ERR(handle, "too many expressions");
+		return STATUS_ERR;
+	}
+	sepol_constraint_expr_t **tmp_array =
+		reallocarray(constraint->exprs, constraint->num_exprs + 1,
+			     sizeof(sepol_constraint_expr_t *));
+	if (!tmp_array) {
+		ERR(handle, "out of memory");
+		return STATUS_ERR;
+	}
+	constraint->exprs = tmp_array;
+	constraint->exprs[constraint->num_exprs] = NULL;
+
+	/*
+	 * Mark ownership before the shift loop below, which reuses `expr`
+	 * as its scratch variable and so no longer holds the caller's
+	 * pointer once it has run.
+	 */
+	expr->owned = 1;
+
+	constraint->num_exprs++;
+	for (uint32_t i = 0; i < constraint->num_exprs; i++) {
+		if (i >= index) {
+			sepol_constraint_expr_t *tmp = constraint->exprs[i];
+			constraint->exprs[i] = expr;
+			expr = tmp;
+		}
+	}
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_remove_expr(sepol_handle_t *handle,
+				 sepol_constraint_t *constraint, uint32_t index)
+{
+	if (!constraint) {
+		ERR(handle, "constraint is NULL");
+		return STATUS_ERR;
+	}
+	if (index >= constraint->num_exprs) {
+		ERR(handle, "index out of bounds");
+		return STATUS_ERR;
+	}
+
+	sepol_constraint_expr_free(constraint->exprs[index]);
+
+	for (uint32_t i = index; i < constraint->num_exprs - 1; i++)
+		constraint->exprs[i] = constraint->exprs[i + 1];
+
+	constraint->num_exprs--;
+	return STATUS_SUCCESS;
+}
+
+/* Constraint expresessions */
+/*
+ * Public constraint-expr records expose only positive names; see
+ * class_record.h. Setters support clone/round-trip of that view only.
+ */
+int sepol_constraint_expr_create(sepol_handle_t *handle,
+				 sepol_constraint_expr_t **expr_ptr)
+{
+	sepol_constraint_expr_t *tmp;
+
+	if (!expr_ptr)
+		return STATUS_ERR;
+
+	tmp = malloc(sizeof(sepol_constraint_expr_t));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*expr_ptr = NULL;
+		return STATUS_ERR;
+	}
+	memset(tmp, 0, sizeof(sepol_constraint_expr_t));
+	*expr_ptr = tmp;
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_expr_clone(sepol_handle_t *handle,
+				const sepol_constraint_expr_t *expr,
+				sepol_constraint_expr_t **expr_ptr)
+{
+	if (!expr_ptr)
+		return STATUS_ERR;
+	if (!expr) {
+		*expr_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_constraint_expr_t *tmp;
+	if (sepol_constraint_expr_create(handle, &tmp)) {
+		*expr_ptr = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->expr_type = expr->expr_type;
+	tmp->attr = expr->attr;
+	tmp->op = expr->op;
+	for (uint32_t i = 0; i < expr->num_names; i++) {
+		if (sepol_constraint_expr_add_name(handle, tmp, expr->names[i]))
+			goto err;
+	}
+	*expr_ptr = tmp;
+	return STATUS_SUCCESS;
+
+err:
+	sepol_constraint_expr_free(tmp);
+	*expr_ptr = NULL;
+	return STATUS_ERR;
+}
+
+void sepol_constraint_expr_free(sepol_constraint_expr_t *expr)
+{
+	if (!expr)
+		return;
+
+	for (uint32_t i = 0; i < expr->num_names; i++)
+		free(expr->names[i]);
+	free(expr->names);
+	free(expr);
+}
+
+/* Constraint expr type */
+uint32_t sepol_constraint_expr_get_type(const sepol_constraint_expr_t *expr)
+{
+	return expr ? expr->expr_type : 0;
+}
+
+int sepol_constraint_expr_set_type(sepol_handle_t *handle,
+				   sepol_constraint_expr_t *expr, uint32_t type)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	expr->expr_type = type;
+	return STATUS_SUCCESS;
+}
+
+/* Constraint expr attr */
+int sepol_constraint_expr_has_attr(const sepol_constraint_expr_t *expr,
+				   uint32_t attr)
+{
+	return expr ? (expr->attr & attr) != 0 : 0;
+}
+
+int sepol_constraint_expr_set_attr(sepol_handle_t *handle,
+				   sepol_constraint_expr_t *expr, uint32_t attr)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	expr->attr |= attr;
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_expr_unset_attr(sepol_handle_t *handle,
+				     sepol_constraint_expr_t *expr,
+				     uint32_t attr)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	expr->attr &= ~attr;
+	return STATUS_SUCCESS;
+}
+
+int sepol_constraint_expr_clear_attr(sepol_handle_t *handle,
+				     sepol_constraint_expr_t *expr)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	expr->attr = 0;
+	return STATUS_SUCCESS;
+}
+
+/* Constraint expr attr or names operator */
+uint32_t sepol_constraint_expr_get_op(const sepol_constraint_expr_t *expr)
+{
+	return expr ? expr->op : 0;
+}
+
+int sepol_constraint_expr_set_op(sepol_handle_t *handle,
+				 sepol_constraint_expr_t *expr, uint32_t op)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	expr->op = op;
+	return STATUS_SUCCESS;
+}
+
+/* Constraint names */
+int sepol_constraint_expr_has_name(const sepol_constraint_expr_t *expr,
+				   const char *name)
+{
+	if (!expr)
+		return 0;
+	return string_list_contains(expr->names, expr->num_names, name);
+}
+
+int sepol_constraint_expr_get_names(sepol_handle_t *handle,
+				    const sepol_constraint_expr_t *expr,
+				    const char ***names, uint32_t *num_names)
+{
+	if (!names || !num_names)
+		return STATUS_ERR;
+	if (!expr) {
+		*names = NULL;
+		*num_names = 0;
+		return STATUS_ERR;
+	}
+	return string_list_scopy(handle, expr->names, expr->num_names, names,
+				 num_names);
+}
+
+int sepol_constraint_expr_add_name(sepol_handle_t *handle,
+				   sepol_constraint_expr_t *expr,
+				   const char *name)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_add_unique(handle, &expr->names, &expr->num_names,
+				      name);
+}
+
+int sepol_constraint_expr_del_name(sepol_handle_t *handle,
+				   sepol_constraint_expr_t *expr,
+				   const char *name)
+{
+	if (!expr) {
+		ERR(handle, "expr is NULL");
+		return STATUS_ERR;
+	}
+	return string_list_del(expr->names, &expr->num_names, name);
+}
diff --git a/libsepol/src/class_record_internal.h b/libsepol/src/class_record_internal.h
new file mode 100644
index 00000000..6b599bf9
--- /dev/null
+++ b/libsepol/src/class_record_internal.h
@@ -0,0 +1,142 @@
+#ifndef _SEPOL_CLASS_RECORD_INTERNAL_H_
+#define _SEPOL_CLASS_RECORD_INTERNAL_H_
+
+/*
+ * Constructors and mutators for the class, constraint and constraint expression records. The library builds
+ * these records itself; only their getters, clone, free and key
+ * functions are public. Not installed.
+ */
+
+#include <stdint.h>
+
+#include <sepol/handle.h>
+#include <sepol/class_record.h>
+
+extern int sepol_class_set_name(sepol_handle_t *handle, sepol_class_t *cls,
+				const char *name);
+extern int sepol_class_set_common(sepol_handle_t *handle, sepol_class_t *cls,
+				  const char *common);
+extern int sepol_class_add_perm(sepol_handle_t *handle, sepol_class_t *cls,
+				const char *perm);
+extern int sepol_class_del_perm(sepol_handle_t *handle, sepol_class_t *cls,
+				const char *perm);
+/*
+ * On success, cls takes ownership of constraint: it is stored by
+ * reference (not copied) and will be freed when cls is freed or when
+ * constraint is removed via sepol_class_del_constraint(). The caller
+ * must not free or otherwise reuse constraint after a successful call.
+ * On failure, ownership is not transferred and the caller remains
+ * responsible for freeing constraint.
+ *
+ * A constraint can be owned only once. Passing one that has already
+ * been accepted -- by this function, by sepol_class_add_validatetrans(),
+ * or by either of them on a different class -- fails with SEPOL_ERR
+ * rather than storing a second reference that would later be freed
+ * twice. To use the same rule as both a constraint and a validatetrans,
+ * pass a sepol_constraint_clone().
+ */
+extern int sepol_class_add_constraint(sepol_handle_t *handle,
+				      sepol_class_t *cls,
+				      sepol_constraint_t *constraint);
+/*
+ * Removes and frees exactly the constraint object passed in, matched by
+ * pointer identity (i.e. it must be a value previously passed to
+ * sepol_class_add_constraint() on this cls, such as one obtained from
+ * sepol_class_get_constraints()), not by comparing field values. Two
+ * structurally-identical but distinct constraint objects are never
+ * conflated: adding both and deleting one leaves the other untouched.
+ * Returns an error, without freeing anything, if constraint is not
+ * currently stored in cls.
+ */
+extern int sepol_class_del_constraint(sepol_handle_t *handle,
+				      sepol_class_t *cls,
+				      const sepol_constraint_t *constraint);
+/*
+ * On success, cls takes ownership of validatetrans: it is stored by
+ * reference (not copied) and will be freed when cls is freed or when
+ * validatetrans is removed via sepol_class_del_validatetrans(). The
+ * caller must not free or otherwise reuse validatetrans after a
+ * successful call. On failure, ownership is not transferred and the
+ * caller remains responsible for freeing validatetrans.
+ */
+extern int sepol_class_add_validatetrans(sepol_handle_t *handle,
+					 sepol_class_t *cls,
+					 sepol_constraint_t *validatetrans);
+/*
+ * Removes and frees exactly the validatetrans object passed in, matched
+ * by pointer identity, not by comparing field values -- see
+ * sepol_class_del_constraint()'s documentation for the rationale, which
+ * applies identically here. Returns an error, without freeing anything,
+ * if validatetrans is not currently stored in cls.
+ */
+extern int
+sepol_class_del_validatetrans(sepol_handle_t *handle, sepol_class_t *cls,
+			      const sepol_constraint_t *validatetrans);
+extern int sepol_class_set_default_user(sepol_handle_t *handle,
+					sepol_class_t *cls, int default_user);
+extern int sepol_class_set_default_role(sepol_handle_t *handle,
+					sepol_class_t *cls, int default_role);
+extern int sepol_class_set_default_type(sepol_handle_t *handle,
+					sepol_class_t *cls, int default_type);
+extern int sepol_class_set_default_range(sepol_handle_t *handle,
+					 sepol_class_t *cls, int default_range);
+extern int sepol_class_create(sepol_handle_t *handle,
+			      sepol_class_t **class_ptr);
+extern int sepol_constraint_create(sepol_handle_t *handle,
+				   sepol_constraint_t **constraint_ptr);
+extern int sepol_constraint_add_perm(sepol_handle_t *handle,
+				     sepol_constraint_t *constraint,
+				     const char *perm);
+extern int sepol_constraint_del_perm(sepol_handle_t *handle,
+				     sepol_constraint_t *constraint,
+				     const char *perm);
+/*
+ * Insert `expr` at `index`, shifting any later expressions up. `index`
+ * may equal the current count, which appends.
+ *
+ * On success the constraint takes ownership of `expr`: it is stored by
+ * reference, not copied, and sepol_constraint_free() will free it. An
+ * expression may therefore belong to at most one constraint, and to only
+ * one slot of it. A second insert of the same expression - into another
+ * constraint, or again into this one - is rejected with SEPOL_ERR rather
+ * than aliased, because both slots would later be freed. Use
+ * sepol_constraint_expr_clone() to put an equivalent expression in two
+ * places. On failure ownership stays with the caller.
+ */
+extern int sepol_constraint_insert_expr(sepol_handle_t *handle,
+					sepol_constraint_t *constraint,
+					uint32_t index,
+					sepol_constraint_expr_t *expr);
+/*
+ * Remove and free the expression at `index`, shifting any later ones
+ * down. The expression is destroyed, so any pointer the caller still
+ * holds to it - including one returned by sepol_constraint_get_exprs() -
+ * is dangling afterwards.
+ */
+extern int sepol_constraint_remove_expr(sepol_handle_t *handle,
+					sepol_constraint_t *constraint,
+					uint32_t index);
+extern int sepol_constraint_expr_create(sepol_handle_t *handle,
+					sepol_constraint_expr_t **expr_ptr);
+extern int sepol_constraint_expr_set_type(sepol_handle_t *handle,
+					  sepol_constraint_expr_t *expr,
+					  uint32_t type);
+extern int sepol_constraint_expr_set_attr(sepol_handle_t *handle,
+					  sepol_constraint_expr_t *expr,
+					  uint32_t attr);
+extern int sepol_constraint_expr_unset_attr(sepol_handle_t *handle,
+					    sepol_constraint_expr_t *expr,
+					    uint32_t attr);
+extern int sepol_constraint_expr_clear_attr(sepol_handle_t *handle,
+					    sepol_constraint_expr_t *expr);
+extern int sepol_constraint_expr_set_op(sepol_handle_t *handle,
+					sepol_constraint_expr_t *expr,
+					uint32_t op);
+extern int sepol_constraint_expr_add_name(sepol_handle_t *handle,
+					  sepol_constraint_expr_t *expr,
+					  const char *name);
+extern int sepol_constraint_expr_del_name(sepol_handle_t *handle,
+					  sepol_constraint_expr_t *expr,
+					  const char *name);
+
+#endif
-- 
2.56.1

