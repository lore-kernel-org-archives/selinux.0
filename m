Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997098;
	b=2NIpgGVAbL34DhdwG/LbctOtS7x4Em0bFTmHRGe2DoDFNc0eEyogRbSbe3RVHM4PH8OC
	 bUI4sxFbRcJmutPSGKop/vSBrgqfYOY0+UKThuUOZjxgFFmJKP++sfnH8jUSl2+Lk1qE7
	 KO0fb3lXhqObae7wTFs6Smlt0SXYqGI718MDmPd+k+NMZps4qIe1f4zqgyKJlqQQC/7If
	 ktU+/yIdAoKeO9GmsKe2QuC3ivupn5Jn3+98egBxapCTfV6jsmqHULrtEFSAM9yykWQgJ
	 V3ZHbhWwV+IIEp2FjFWpTJuyfPLN9jjgsTWS64TQZBXlxvBdMb8zfieVyrsVykqKydg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997098;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=eydw3RcFpzckRt09ZR4goc51Kyu+rjsSEoJYelacbbs=;
	b=V8/rnlp6ELut9lOEi22NYIzUQ2MjCf5qsCOedX+5le20UKjMZTb8IciEKfuOv7UlhlU2
	 bY5eDkaBF4S7ZyyCJHskxKnMgbdFjVcEnBqxbWxfFOBiPEBomlyHfWik+QfN+XqNkChbW
	 3GUntGseN4pFGDVszZswnDGY5KiUpP02/aTw3DmnYWlqhLsPl1wL4YK87MdEFIZ4Vv86G
	 m7KUm69d61aKO+lMJeaqx/PQkyiMNNi/7lKK8ydii8+SsmvMf1rhruRIBuuNmycMsxuW3
	 ypJOAuz0FgfFLrX0xhzFlI5OqVnYueLqiwn3RJazOT62kA2YWvDTE8ALPRZPeCBjqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V8cXWGq4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49BE606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49BE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=V8cXWGq4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997096;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eydw3RcFpzckRt09ZR4goc51Kyu+rjsSEoJYelacbbs=;
	b=V8cXWGq4syg8Et6Gw+eKmXwXjl/5La19GVUHNVbk+HUFTFveXAMrLtVbOURu0Et15zcwI8
	KKHXD7zjp9SjuqshMHb8q+0zvM+NKydtfJtnALKpgekfAD7+WLthwWnHTiLjqJCQ+YqCZL
	pxq1n0Q7KUX7IAiV9Fnp3IyzGqeYNgM=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-323-T9ZO-mX5MPa6K7d7eJu54g-1; Fri,
 11 Dec 2026 13:51:33 +0000
X-MC-Unique: T9ZO-mX5MPa6K7d7eJu54g-1
X-Mimecast-MFC-AGG-ID: T9ZO-mX5MPa6K7d7eJu54g_1796997092
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 56C24195608E
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:32 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 71F68180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:31 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 10/17] libsepol: add context resolution from policy values and SIDs
Date: Fri, 11 Dec 2026 14:50:58 +0100
Message-ID: <20261211135105.905254-11-jjanasek@redhat.com>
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

Add sepol_values_to_context_string()/sepol_values_to_context_record()
to build a security context string or sepol_context_t from raw
user/role/type values plus an optional MLS range string, without the
caller ever touching context_struct_t.

Add sepol_policydb_sid_to_context_string()/_record() to resolve a SID
to a context using only a given sepol_policydb_t, without requiring a
process-global active policydb/sidtab via sepol_set_policydb()/
sepol_set_sidtab(). Add sepol_sid_to_context_record(), the record-
returning counterpart of the existing sepol_sid_to_context(), which
does use the process-global tables. It is declared in
<sepol/context.h> next to the rest of the public context API, so it
is reachable through <sepol/sepol.h>, as well as in
<sepol/policydb/services.h> alongside sepol_sid_to_context().

Add sepol_sid_table_t, an opaque wrapper around sidtab_t
(sepol_sid_table_new/load_isids/activate/free), so callers can load
and install a policy's initial-SID table without including
policydb/sidtab.h directly. sepol_sid_table_free() reinstalls the
library's built-in default table through the new internal
sepol_reset_sidtab(), declared in private.h, so the process-global
sidtab is never left NULL - an invariant the rest of services.c
relies on. sepol_reset_sidtab() also clears the sticky shutdown flag,
which nothing else on that path clears: sepol_sidtab_destroy() leaves
it set, so a sepol_load_policy() that failed after its
sepol_sidtab_shutdown() call would otherwise leave the default table
permanently refusing to allocate new SIDs.

sepol_sid_table_activate() is the first exported way to install the
process-global sidtab independently of the process-global policydb,
so the two can now be mismatched. Give context_to_record() the index
and bounds checks its string-returning sibling context_to_string()
already had: it indexed p_user_val_to_name[] unconditionally, so
resolving a SID against a policydb whose reverse-lookup arrays were
never built segfaulted rather than failing. A test covers that case.

While here, harden the pre-existing context_record.c accessors
against NULL arguments, which they did not check:
sepol_context_get_user/role/type/mls() now return NULL instead of
dereferencing a NULL record, the matching setters reject a NULL
record or value instead of calling strdup(NULL), and
sepol_context_create()/_clone()/_from_string()/_to_string() gained
NULL-argument checks. sepol_context_clone() additionally tolerates a
source whose user/role/type are unset, which the port/node/ibpkey
set_con helpers rely on.

Move the basic Flask types and constants from
<sepol/policydb/flask_types.h> into a new <sepol/flask.h>, which
flask_types.h now re-exports so existing includes keep working. This
lets the public context API be used without including anything from
the policydb/ subdirectory.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/context.h              |  68 +++
 libsepol/include/sepol/flask.h                |  41 ++
 libsepol/include/sepol/policydb/flask_types.h |  55 +-
 libsepol/include/sepol/sid_table.h            |  55 ++
 libsepol/src/context.c                        | 352 +++++++++++-
 libsepol/src/context_record.c                 |  62 ++-
 libsepol/src/private.h                        |  10 +
 libsepol/src/services.c                       |  73 +++
 libsepol/src/sidtab.c                         | 114 ++++
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-iter/iter.conf   |  10 +
 libsepol/tests/test-context-api.c             | 504 ++++++++++++++++++
 libsepol/tests/test-context-api.h             |  10 +
 13 files changed, 1284 insertions(+), 72 deletions(-)
 create mode 100644 libsepol/include/sepol/flask.h
 create mode 100644 libsepol/include/sepol/sid_table.h
 create mode 100644 libsepol/tests/test-context-api.c
 create mode 100644 libsepol/tests/test-context-api.h

diff --git a/libsepol/include/sepol/context.h b/libsepol/include/sepol/context.h
index b0e8701b..d640e16f 100644
--- a/libsepol/include/sepol/context.h
+++ b/libsepol/include/sepol/context.h
@@ -2,8 +2,10 @@
 #define _SEPOL_CONTEXT_H_
 
 #include <sepol/context_record.h>
+#include <sepol/flask.h>
 #include <sepol/policydb.h>
 #include <sepol/handle.h>
+#include <stdint.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -27,6 +29,72 @@ extern int sepol_mls_contains(sepol_handle_t *handle,
 extern int sepol_mls_check(sepol_handle_t *handle,
 			   const sepol_policydb_t *policydb, const char *mls);
 
+/*
+ * Build a security context string from policy-internal symbol values (1-based)
+ * and optional MLS range string (same MLS syntax as in full context strings).
+ * When MLS is disabled for the policy, mls_range must be NULL or empty.
+ * *out_len counts the terminating NUL, so it is strlen(*out) + 1.
+ */
+extern int sepol_values_to_context_string(sepol_handle_t *handle,
+					  const sepol_policydb_t *policydb,
+					  uint32_t user_val, uint32_t role_val,
+					  uint32_t type_val,
+					  const char *mls_range, char **out,
+					  size_t *out_len);
+
+extern int sepol_values_to_context_record(sepol_handle_t *handle,
+					  const sepol_policydb_t *policydb,
+					  uint32_t user_val, uint32_t role_val,
+					  uint32_t type_val,
+					  const char *mls_range,
+					  sepol_context_t **record);
+
+/*
+ * Resolve a SID to a context using only the given policydb (no process-global
+ * sepol_set_policydb / sepol_set_sidtab). Builds a temporary SID table from
+ * the policy's initial SID contexts on each call; for many lookups prefer
+ * sepol_sid_table_t with sepol_sid_table_load_isids().
+ *
+ * *out_len counts the terminating NUL, so it is strlen(*out) + 1.
+ *
+ * Fails if the policy does not define the SID. This differs from the
+ * process-global sepol_sid_to_context_*() below, which follow the kernel
+ * and report the unlabeled context for an unknown SID.
+ */
+extern int
+sepol_policydb_sid_to_context_string(sepol_handle_t *handle,
+				     const sepol_policydb_t *policydb,
+				     uint32_t sid, char **out, size_t *out_len);
+
+extern int
+sepol_policydb_sid_to_context_record(sepol_handle_t *handle,
+				     const sepol_policydb_t *policydb,
+				     uint32_t sid, sepol_context_t **record);
+
+/*
+ * Resolve a SID against the process-global policydb and sidtab (see
+ * sepol_set_policydb() and sepol_sid_table_activate()). The caller owns
+ * *record and must free it with sepol_context_free().
+ *
+ * The two globals are set independently, so it is the caller's job to
+ * keep them consistent: a sidtab installed by sepol_sid_table_activate()
+ * is only meaningful alongside the policydb its SIDs were loaded from.
+ * A never-set policydb, or one whose symbol indexes are not built, fails
+ * with STATUS_ERR, as does a context whose user, role, type, sensitivity or
+ * categories the policydb does not define. Two different but valid policies
+ * cannot be told apart: such a mismatch resolves to a context whose names
+ * come from the policydb, not from the policy the SIDs were loaded from.
+ * Prefer sepol_policydb_sid_to_context_record() above, which takes the
+ * policydb explicitly and cannot be mispaired.
+ *
+ * Also declared in <sepol/policydb/services.h> alongside the older
+ * string-returning sepol_sid_to_context(), which this header does not
+ * re-declare.
+ */
+extern int sepol_sid_to_context_record(sepol_handle_t *handle,
+				       sepol_security_id_t sid,
+				       sepol_context_t **record);
+
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/include/sepol/flask.h b/libsepol/include/sepol/flask.h
new file mode 100644
index 00000000..8ab4d0d3
--- /dev/null
+++ b/libsepol/include/sepol/flask.h
@@ -0,0 +1,41 @@
+#ifndef _SEPOL_FLASK_H_
+#define _SEPOL_FLASK_H_
+
+/*
+ * <sys/types.h> is not needed by anything declared below, but
+ * sepol/policydb/flask_types.h has always included it and now gets it
+ * from here. Keep it so out-of-tree users that relied on that
+ * transitive include keep building.
+ */
+#include <sys/types.h>
+#include <stdint.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+typedef char *sepol_security_context_t;
+typedef const char *sepol_const_security_context_t;
+typedef uint32_t sepol_access_vector_t;
+typedef uint16_t sepol_security_class_t;
+#define SEPOL_SECCLASS_NULL 0x0000
+
+#define SELINUX_MAGIC 0xf97cff8c
+#define SELINUX_MOD_MAGIC 0xf97cff8d
+
+typedef uint32_t sepol_security_id_t;
+#define SEPOL_SECSID_NULL 0
+
+struct sepol_av_decision {
+	sepol_access_vector_t allowed;
+	sepol_access_vector_t decided;
+	sepol_access_vector_t auditallow;
+	sepol_access_vector_t auditdeny;
+	uint32_t seqno;
+};
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/policydb/flask_types.h b/libsepol/include/sepol/policydb/flask_types.h
index 4675f36f..f948db61 100644
--- a/libsepol/include/sepol/policydb/flask_types.h
+++ b/libsepol/include/sepol/policydb/flask_types.h
@@ -9,58 +9,11 @@
 
 /*
  * The basic Flask types and constants.
+ *
+ * This header re-exports the public definitions from <sepol/flask.h>
+ * for backward compatibility.
  */
 
-#include <sys/types.h>
-#include <stdint.h>
-
-#ifdef __cplusplus
-extern "C" {
-#endif
-
-/*
- * A security context is a set of security attributes 
- * associated with each subject and object controlled
- * by the security policy.  The security context type
- * is defined as a variable-length string that can be
- * interpreted by any application or user with an 
- * understanding of the security policy.
- */
-typedef char *sepol_security_context_t;
-typedef const char *sepol_const_security_context_t;
-
-/*
- * An access vector (AV) is a collection of related permissions
- * for a pair of SIDs.  The bits within an access vector
- * are interpreted differently depending on the class of
- * the object.  The access vector interpretations are specified
- * in policy.
- */
-typedef uint32_t sepol_access_vector_t;
-
-/*
- * Each object class is identified by a fixed-size value.
- * The set of security classes is specified in policy.
- */
-typedef uint16_t sepol_security_class_t;
-#define SEPOL_SECCLASS_NULL 0x0000 /* no class */
-
-#define SELINUX_MAGIC 0xf97cff8c
-#define SELINUX_MOD_MAGIC 0xf97cff8d
-
-typedef uint32_t sepol_security_id_t;
-#define SEPOL_SECSID_NULL 0
-
-struct sepol_av_decision {
-	sepol_access_vector_t allowed;
-	sepol_access_vector_t decided;
-	sepol_access_vector_t auditallow;
-	sepol_access_vector_t auditdeny;
-	uint32_t seqno;
-};
-
-#ifdef __cplusplus
-}
-#endif
+#include <sepol/flask.h>
 
 #endif
diff --git a/libsepol/include/sepol/sid_table.h b/libsepol/include/sepol/sid_table.h
new file mode 100644
index 00000000..3632c68e
--- /dev/null
+++ b/libsepol/include/sepol/sid_table.h
@@ -0,0 +1,55 @@
+#ifndef _SEPOL_SID_TABLE_H_
+#define _SEPOL_SID_TABLE_H_
+
+#include <sepol/policydb.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ * Opaque SID table for use with the security server helpers (sepol_sid_to_context,
+ * sepol_context_to_sid, etc.) without exposing sidtab_t.
+ */
+
+typedef struct sepol_sid_table sepol_sid_table_t;
+
+extern sepol_sid_table_t *sepol_sid_table_new(void);
+
+/*
+ * Frees a SID table created by sepol_sid_table_new(). If this table is
+ * currently installed as the process-global active table (via
+ * sepol_sid_table_activate()), it is automatically uninstalled first,
+ * so subsequent calls into the security server helpers (sepol_sid_to_context,
+ * sepol_context_to_sid, etc.) will not dereference the freed table.
+ */
+extern void sepol_sid_table_free(sepol_sid_table_t *tab);
+
+extern int sepol_sid_table_load_isids(sepol_sid_table_t *tab,
+				      sepol_policydb_t *policydb);
+
+/*
+ * Installs tab as the process-global active SID table used internally by
+ * the security server helpers (sepol_sid_to_context, sepol_context_to_sid,
+ * etc.). Only one table can be active at a time; calling this again with
+ * a different table replaces the previous one as the active table.
+ * Replacing a table does not free it and does not transfer ownership:
+ * the caller still owns the displaced table and must sepol_sid_table_free()
+ * it, or it leaks.
+ *
+ * The active SID table and the process-global policydb (sepol_set_policydb())
+ * are set independently and are not checked against each other. A table
+ * is only meaningful alongside the policy its SIDs were loaded from, so
+ * activate the table and set the matching policydb together.
+ *
+ * Order matters: sepol_set_policydb_from_file() re-initializes whichever
+ * table is active when it runs, discarding the SIDs it holds (and leaking
+ * them). Call it before sepol_sid_table_activate(), never after.
+ */
+extern int sepol_sid_table_activate(sepol_sid_table_t *tab);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/context.c b/libsepol/src/context.c
index 23be7139..3990cca0 100644
--- a/libsepol/src/context.c
+++ b/libsepol/src/context.c
@@ -2,8 +2,10 @@
 #include <string.h>
 #include <errno.h>
 
+#include <sepol/context.h>
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/services.h>
+#include <sepol/policydb/sidtab.h>
 #include "context_internal.h"
 
 #include "debug.h"
@@ -33,10 +35,7 @@ int context_is_valid(const policydb_t *p, const context_struct_t *c)
 {
 	role_datum_t *role;
 	user_datum_t *usrdatum;
-	ebitmap_t types, roles;
 
-	ebitmap_init(&types);
-	ebitmap_init(&roles);
 	if (!c->role || c->role > p->p_roles.nprim)
 		return 0;
 
@@ -88,6 +87,17 @@ int context_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 	size_t scontext_len = 0;
 	char *ptr;
 
+	if (!context->user || context->user > policydb->p_users.nprim ||
+	    !context->role || context->role > policydb->p_roles.nprim ||
+	    !context->type || context->type > policydb->p_types.nprim)
+		return STATUS_ERR;
+
+	if (policydb->mls && !mls_context_in_policy(policydb, context)) {
+		ERR(handle,
+		    "MLS level or categories are not defined in this policy");
+		return STATUS_ERR;
+	}
+
 	/* Compute the size of the context. */
 	scontext_len +=
 		strlen(policydb->p_user_val_to_name[context->user - 1]) + 1;
@@ -142,10 +152,24 @@ int context_from_record(sepol_handle_t *handle, const policydb_t *policydb,
 	role_datum_t *roldatum;
 	type_datum_t *typdatum;
 
+	*cptr = NULL;
+
+	if (!record) {
+		ERR(handle, "context record is NULL");
+		return STATUS_ERR;
+	}
+
+	const char *user_str = sepol_context_get_user(record);
+	const char *role_str = sepol_context_get_role(record);
+	const char *type_str = sepol_context_get_type(record);
+	if (!user_str || !role_str || !type_str) {
+		ERR(handle, "context record has NULL user, role, or type");
+		return STATUS_ERR;
+	}
 	/* Hashtab keys are not constant - suppress warnings */
-	char *user = strdup(sepol_context_get_user(record));
-	char *role = strdup(sepol_context_get_role(record));
-	char *type = strdup(sepol_context_get_type(record));
+	char *user = strdup(user_str);
+	char *role = strdup(role_str);
+	char *type = strdup(type_str);
 	const char *mls = sepol_context_get_mls(record);
 
 	scontext = (context_struct_t *)malloc(sizeof(context_struct_t));
@@ -234,6 +258,32 @@ int context_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	sepol_context_t *tmp_record = NULL;
 	char *mls = NULL;
 
+	/*
+	 * Every caller reaches this with a context that came out of the same
+	 * policydb, so the values are in range for a policydb that has been
+	 * indexed. They are not in range for one that has not: the global
+	 * sidtab can be swapped independently of the global policydb (see
+	 * sepol_sid_table_activate()), so sepol_sid_to_context_record() can
+	 * be handed a valid context and a policydb whose reverse-lookup
+	 * arrays were never built. Check before indexing them, the way
+	 * context_to_string() already bounds-checks against nprim. See
+	 * "Unindexed policydbs" in private.h.
+	 */
+	if (!POLICYDB_SYM_INDEXED(policydb, p_users, p_user_val_to_name) ||
+	    !POLICYDB_SYM_INDEXED(policydb, p_roles, p_role_val_to_name) ||
+	    !POLICYDB_SYM_INDEXED(policydb, p_types, p_type_val_to_name)) {
+		ERR(handle, "policy symbol name indexes are not built");
+		goto err;
+	}
+
+	if (context->user < 1 || context->user > policydb->p_users.nprim ||
+	    context->role < 1 || context->role > policydb->p_roles.nprim ||
+	    context->type < 1 || context->type > policydb->p_types.nprim) {
+		ERR(handle, "invalid context values u:%u r:%u t:%u",
+		    context->user, context->role, context->type);
+		goto err;
+	}
+
 	if (sepol_context_create(handle, &tmp_record) < 0)
 		goto err;
 
@@ -281,6 +331,8 @@ int context_from_string(sepol_handle_t *handle, const policydb_t *policydb,
 	char *con_cpy = NULL;
 	sepol_context_t *ctx_record = NULL;
 
+	*cptr = NULL;
+
 	if (zero_or_saturated(con_str_len)) {
 		ERR(handle, "Invalid context length");
 		goto err;
@@ -318,9 +370,293 @@ int sepol_context_check(sepol_handle_t *handle,
 			const sepol_policydb_t *policydb,
 			const sepol_context_t *context)
 {
+	if (!policydb || !context)
+		return STATUS_ERR;
+
 	context_struct_t *con = NULL;
 	int ret = context_from_record(handle, &policydb->p, &con, context);
-	context_destroy(con);
-	free(con);
+	if (con) {
+		context_destroy(con);
+		free(con);
+	}
 	return ret;
 }
+
+/*
+ * Populate ctx from policy-internal values (1-based) and optional MLS range text.
+ */
+static int values_prepare_context(sepol_handle_t *handle, const policydb_t *p,
+				  uint32_t user_val, uint32_t role_val,
+				  uint32_t type_val, const char *mls_range,
+				  context_struct_t *ctx)
+{
+	type_datum_t *typdatum;
+
+	/*
+	 * No context can be resolved from policy values before the
+	 * reverse-lookup indexes exist, and the checks below would
+	 * dereference them. See "Unindexed policydbs" in private.h.
+	 */
+	if (POLICYDB_SYM_UNINDEXED(p, p_users, p_user_val_to_name) ||
+	    POLICYDB_SYM_UNINDEXED(p, p_roles, p_role_val_to_name) ||
+	    POLICYDB_SYM_UNINDEXED(p, p_types, p_type_val_to_name) ||
+	    POLICYDB_SYM_UNINDEXED(p, p_types, type_val_to_struct)) {
+		ERR(handle, "policy symbol indexes are not built");
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	if (user_val < 1 || user_val > p->p_users.nprim ||
+	    !p->p_user_val_to_name[user_val - 1]) {
+		ERR(handle, "invalid user value %u", user_val);
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	if (role_val < 1 || role_val > p->p_roles.nprim ||
+	    !p->p_role_val_to_name[role_val - 1]) {
+		ERR(handle, "invalid role value %u", role_val);
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	if (type_val < 1 || type_val > p->p_types.nprim ||
+	    !p->p_type_val_to_name[type_val - 1]) {
+		ERR(handle, "invalid type value %u", type_val);
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	typdatum = p->type_val_to_struct[type_val - 1];
+	if (!typdatum || typdatum->flavor == TYPE_ATTRIB) {
+		ERR(handle, "invalid type value %u", type_val);
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	ctx->user = user_val;
+	ctx->role = role_val;
+	ctx->type = type_val;
+
+	if (p->mls) {
+		if (!mls_range || !*mls_range) {
+			ERR(handle, "MLS is enabled but MLS range is missing");
+			errno = EINVAL;
+			return STATUS_ERR;
+		}
+		if (mls_from_string(handle, p, mls_range, ctx) < 0)
+			return STATUS_ERR;
+	} else {
+		if (mls_range && *mls_range) {
+			ERR(handle,
+			    "MLS is disabled, but MLS range \"%s\" was supplied",
+			    mls_range);
+			errno = EINVAL;
+			return STATUS_ERR;
+		}
+	}
+
+	if (!context_is_valid(p, ctx)) {
+		ERR(handle, "invalid security context from values");
+		errno = EINVAL;
+		return STATUS_ERR;
+	}
+
+	return STATUS_SUCCESS;
+}
+
+int sepol_values_to_context_string(sepol_handle_t *handle,
+				   const sepol_policydb_t *policydb,
+				   uint32_t user_val, uint32_t role_val,
+				   uint32_t type_val, const char *mls_range,
+				   char **out, size_t *out_len)
+{
+	const policydb_t *p;
+	context_struct_t ctx;
+	int rc;
+
+	if (!policydb || !out || !out_len)
+		return STATUS_ERR;
+
+	*out = NULL;
+	*out_len = 0;
+
+	p = &policydb->p;
+	context_init(&ctx);
+
+	rc = values_prepare_context(handle, p, user_val, role_val, type_val,
+				    mls_range, &ctx);
+	if (rc < 0)
+		goto out;
+
+	rc = context_to_string(handle, p, &ctx, out, out_len);
+out:
+	context_destroy(&ctx);
+	return rc;
+}
+
+int sepol_values_to_context_record(sepol_handle_t *handle,
+				   const sepol_policydb_t *policydb,
+				   uint32_t user_val, uint32_t role_val,
+				   uint32_t type_val, const char *mls_range,
+				   sepol_context_t **record)
+{
+	const policydb_t *p;
+	context_struct_t ctx;
+	int rc;
+
+	if (!policydb || !record)
+		return STATUS_ERR;
+
+	*record = NULL;
+
+	p = &policydb->p;
+	context_init(&ctx);
+
+	rc = values_prepare_context(handle, p, user_val, role_val, type_val,
+				    mls_range, &ctx);
+	if (rc < 0)
+		goto out;
+
+	rc = context_to_record(handle, p, &ctx, record);
+out:
+	context_destroy(&ctx);
+	return rc;
+}
+
+/* True if the table holds exactly this SID (no unlabeled-SID remapping). */
+static int sidtab_has_sid(const sidtab_t *s, uint32_t sid)
+{
+	const sidtab_node_t *cur;
+
+	if (!s->htable)
+		return 0;
+	for (cur = s->htable[sid & SIDTAB_HASH_MASK]; cur && cur->sid <= sid;
+	     cur = cur->next) {
+		if (cur->sid == sid)
+			return 1;
+	}
+	return 0;
+}
+
+static int policydb_sid_lookup_context(sepol_handle_t *handle,
+				       const sepol_policydb_t *policydb,
+				       uint32_t sid, context_struct_t **ctx_out)
+{
+	sidtab_t sidtab;
+	context_struct_t *ctx;
+	int rc;
+
+	/*
+	 * handle may legitimately be NULL here, same as in
+	 * sepol_values_to_context_string()/_record() above: ERR()
+	 * (via msg_write()) falls back to sepol_compat_handle when handle
+	 * is NULL, and nothing else in this function dereferences handle
+	 * directly.
+	 */
+	if (!policydb || !ctx_out)
+		return STATUS_ERR;
+
+	*ctx_out = NULL;
+	memset(&sidtab, 0, sizeof(sidtab));
+
+	/*
+	 * Casting away const is safe here: policydb_load_isids() only reads
+	 * p->ocontexts[OCON_ISID] and copies each initial SID's context into
+	 * the sidtab. Its parameter is simply not const-qualified.
+	 */
+	rc = policydb_load_isids((policydb_t *)&policydb->p, &sidtab);
+	if (rc < 0) {
+		ERR(handle, "failed to load initial SID table from policy");
+		/*
+		 * policydb_load_isids() may have partially populated sidtab
+		 * (sepol_sidtab_init() succeeded, then a later insert failed)
+		 * before returning an error; destroy it to avoid leaking the
+		 * hash table and any contexts already inserted into it.
+		 */
+		sepol_sidtab_destroy(&sidtab);
+		return STATUS_ERR;
+	}
+
+	/*
+	 * sepol_sidtab_search() maps an unknown SID to the unlabeled SID, as
+	 * the kernel does. That would make this function report
+	 * system_u:object_r:unlabeled_t for any SID the policy does not
+	 * define, so require an exact match first.
+	 */
+	ctx = sidtab_has_sid(&sidtab, sid) ? sepol_sidtab_search(&sidtab, sid) :
+					     NULL;
+	if (!ctx) {
+		ERR(handle, "SID %u not found in policy", sid);
+		sepol_sidtab_destroy(&sidtab);
+		return STATUS_ERR;
+	}
+
+	/*
+	 * context_to_string/record only read fields from ctx; deep-copy the
+	 * struct (context_cpy(), not a shallow assignment) so we can destroy
+	 * sidtab before returning without leaving *ctx_out's MLS range
+	 * pointing at ebitmap nodes that sepol_sidtab_destroy() just freed.
+	 */
+	*ctx_out = malloc(sizeof(**ctx_out));
+	if (!*ctx_out) {
+		ERR(handle, "out of memory");
+		sepol_sidtab_destroy(&sidtab);
+		return STATUS_ERR;
+	}
+	if (context_cpy(*ctx_out, ctx) < 0) {
+		ERR(handle, "out of memory");
+		free(*ctx_out);
+		*ctx_out = NULL;
+		sepol_sidtab_destroy(&sidtab);
+		return STATUS_ERR;
+	}
+	sepol_sidtab_destroy(&sidtab);
+	return STATUS_SUCCESS;
+}
+
+int sepol_policydb_sid_to_context_string(sepol_handle_t *handle,
+					 const sepol_policydb_t *policydb,
+					 uint32_t sid, char **out,
+					 size_t *out_len)
+{
+	context_struct_t *ctx = NULL;
+	int rc;
+
+	if (!out || !out_len)
+		return STATUS_ERR;
+
+	*out = NULL;
+	*out_len = 0;
+
+	rc = policydb_sid_lookup_context(handle, policydb, sid, &ctx);
+	if (rc < 0)
+		return rc;
+
+	rc = context_to_string(handle, &policydb->p, ctx, out, out_len);
+	context_destroy(ctx);
+	free(ctx);
+	return rc;
+}
+
+int sepol_policydb_sid_to_context_record(sepol_handle_t *handle,
+					 const sepol_policydb_t *policydb,
+					 uint32_t sid, sepol_context_t **record)
+{
+	context_struct_t *ctx = NULL;
+	int rc;
+
+	if (!record)
+		return STATUS_ERR;
+
+	*record = NULL;
+
+	rc = policydb_sid_lookup_context(handle, policydb, sid, &ctx);
+	if (rc < 0)
+		return rc;
+
+	rc = context_to_record(handle, &policydb->p, ctx, record);
+	context_destroy(ctx);
+	free(ctx);
+	return rc;
+}
diff --git a/libsepol/src/context_record.c b/libsepol/src/context_record.c
index 00beb334..2c3c0e89 100644
--- a/libsepol/src/context_record.c
+++ b/libsepol/src/context_record.c
@@ -24,12 +24,14 @@ struct sepol_context {
 /* User */
 const char *sepol_context_get_user(const sepol_context_t *con)
 {
-	return con->user;
+	return con ? con->user : NULL;
 }
 
 int sepol_context_set_user(sepol_handle_t *handle, sepol_context_t *con,
 			   const char *user)
 {
+	if (!con || !user)
+		return STATUS_ERR;
 	char *tmp_user = strdup(user);
 	if (!tmp_user) {
 		ERR(handle,
@@ -47,12 +49,14 @@ int sepol_context_set_user(sepol_handle_t *handle, sepol_context_t *con,
 /* Role */
 const char *sepol_context_get_role(const sepol_context_t *con)
 {
-	return con->role;
+	return con ? con->role : NULL;
 }
 
 int sepol_context_set_role(sepol_handle_t *handle, sepol_context_t *con,
 			   const char *role)
 {
+	if (!con || !role)
+		return STATUS_ERR;
 	char *tmp_role = strdup(role);
 	if (!tmp_role) {
 		ERR(handle,
@@ -69,12 +73,14 @@ int sepol_context_set_role(sepol_handle_t *handle, sepol_context_t *con,
 /* Type */
 const char *sepol_context_get_type(const sepol_context_t *con)
 {
-	return con->type;
+	return con ? con->type : NULL;
 }
 
 int sepol_context_set_type(sepol_handle_t *handle, sepol_context_t *con,
 			   const char *type)
 {
+	if (!con || !type)
+		return STATUS_ERR;
 	char *tmp_type = strdup(type);
 	if (!tmp_type) {
 		ERR(handle,
@@ -91,12 +97,14 @@ int sepol_context_set_type(sepol_handle_t *handle, sepol_context_t *con,
 /* MLS */
 const char *sepol_context_get_mls(const sepol_context_t *con)
 {
-	return con->mls;
+	return con ? con->mls : NULL;
 }
 
 int sepol_context_set_mls(sepol_handle_t *handle, sepol_context_t *con,
 			  const char *mls)
 {
+	if (!con || !mls)
+		return STATUS_ERR;
 	char *tmp_mls = strdup(mls);
 	if (!tmp_mls) {
 		ERR(handle,
@@ -113,11 +121,15 @@ int sepol_context_set_mls(sepol_handle_t *handle, sepol_context_t *con,
 /* Create */
 int sepol_context_create(sepol_handle_t *handle, sepol_context_t **con_ptr)
 {
-	sepol_context_t *con =
-		(sepol_context_t *)malloc(sizeof(sepol_context_t));
+	sepol_context_t *con;
+
+	if (!con_ptr)
+		return STATUS_ERR;
 
+	con = (sepol_context_t *)malloc(sizeof(sepol_context_t));
 	if (!con) {
 		ERR(handle, "out of memory, could not create context");
+		*con_ptr = NULL;
 		return STATUS_ERR;
 	}
 
@@ -135,21 +147,29 @@ int sepol_context_clone(sepol_handle_t *handle, const sepol_context_t *con,
 {
 	sepol_context_t *new_con = NULL;
 
+	if (!con_ptr)
+		return STATUS_ERR;
+
+	/*
+	 * Unlike other _clone() functions, a NULL source is not an error
+	 * here: sepol_{port,node,ibpkey,ibendport,iface}_set_con() rely on
+	 * this to implement "pass NULL to clear the (optional) context".
+	 */
 	if (!con) {
 		*con_ptr = NULL;
-		return 0;
+		return STATUS_SUCCESS;
 	}
 
 	if (sepol_context_create(handle, &new_con) < 0)
 		goto err;
 
-	if (!(new_con->user = strdup(con->user)))
+	if (con->user && !(new_con->user = strdup(con->user)))
 		goto omem;
 
-	if (!(new_con->role = strdup(con->role)))
+	if (con->role && !(new_con->role = strdup(con->role)))
 		goto omem;
 
-	if (!(new_con->type = strdup(con->type)))
+	if (con->type && !(new_con->type = strdup(con->type)))
 		goto omem;
 
 	if (con->mls && !(new_con->mls = strdup(con->mls)))
@@ -164,6 +184,7 @@ omem:
 err:
 	ERR(handle, "could not clone context record");
 	sepol_context_free(new_con);
+	*con_ptr = NULL;
 	return STATUS_ERR;
 }
 
@@ -186,11 +207,18 @@ int sepol_context_from_string(sepol_handle_t *handle, const char *str,
 	char *tmp = NULL, *low, *high;
 	sepol_context_t *tmp_con = NULL;
 
-	if (!strcmp(str, "<<none>>")) {
-		*con = NULL;
-		return STATUS_SUCCESS;
+	if (!con)
+		return STATUS_ERR;
+	*con = NULL;
+
+	if (!str) {
+		ERR(handle, "context string is NULL");
+		return STATUS_ERR;
 	}
 
+	if (!strcmp(str, "<<none>>"))
+		return STATUS_SUCCESS;
+
 	if (sepol_context_create(handle, &tmp_con) < 0)
 		goto err;
 
@@ -257,6 +285,14 @@ int sepol_context_to_string(sepol_handle_t *handle, const sepol_context_t *con,
 	int rc;
 	char *str = NULL;
 	size_t total_sz = 0, i;
+	if (!str_ptr)
+		return STATUS_ERR;
+	*str_ptr = NULL;
+	if (!con || !con->user || !con->role || !con->type) {
+		ERR(handle, "incomplete context record");
+		return STATUS_ERR;
+	}
+
 	const size_t sizes[] = {
 		strlen(con->user), /* user length */
 		strlen(con->role), /* role length */
diff --git a/libsepol/src/private.h b/libsepol/src/private.h
index e10281ce..20f2ec6e 100644
--- a/libsepol/src/private.h
+++ b/libsepol/src/private.h
@@ -195,6 +195,16 @@ extern int str_read(char **strp, struct policy_file *fp, size_t len);
 		return STATUS_SUCCESS;                                   \
 	}
 
+/* Process-global active SID table (services.c); used by sid_table wrappers. */
+sidtab_t *sepol_get_sidtab(void);
+
+/*
+ * Reinstall the library's built-in default SID table as the process-global
+ * one. Used by sepol_sid_table_free() to preserve the invariant that the
+ * global sidtab is never NULL, which the rest of services.c relies on.
+ */
+void sepol_reset_sidtab(void);
+
 #ifndef HAVE_REALLOCARRAY
 static inline void *reallocarray(void *ptr, size_t nmemb, size_t size)
 {
diff --git a/libsepol/src/services.c b/libsepol/src/services.c
index fdd84078..89c041ba 100644
--- a/libsepol/src/services.c
+++ b/libsepol/src/services.c
@@ -48,6 +48,7 @@
 #define EXPR_BUF_SIZE 1024
 #define STACK_LEN 32
 
+#include <errno.h>
 #include <stdlib.h>
 #include <sys/types.h>
 #include <sys/socket.h>
@@ -127,6 +128,58 @@ int sepol_set_sidtab(sidtab_t *s)
 	return 0;
 }
 
+/*
+ * Returns the sidtab currently installed via sepol_set_sidtab(), or NULL
+ * if none is active. Used internally (e.g. by sepol_sid_table_free()) to
+ * detect whether a given sidtab is the one actually in use, since
+ * sepol_set_sidtab() can be called directly and bypass any bookkeeping
+ * done by higher-level wrappers such as sepol_sid_table_activate().
+ */
+sidtab_t *sepol_get_sidtab(void)
+{
+	return sidtab;
+}
+
+/*
+ * Reinstall the built-in default SID table. Every sidtab user in this file
+ * dereferences the global unconditionally (sepol_sidtab_init(),
+ * sepol_sidtab_shutdown()) or degrades to a silent lookup failure
+ * (sepol_sidtab_search()), so the global must never be left NULL. Callers
+ * that destroy the currently-active table - sepol_sid_table_free() - use
+ * this instead of clearing the global.
+ *
+ * Note this reinstalls the built-in default, not whatever happened to be
+ * installed before the freed table was activated: no previous-sidtab
+ * bookkeeping is kept, deliberately, for the reason documented at
+ * sepol_sid_table_free(). A caller that installed its own table via
+ * sepol_set_sidtab() and wants it back must reinstall it.
+ *
+ * This restores the pointer only; it deliberately does not allocate
+ * mysidtab.htable. That leaves the global in exactly the state a fresh
+ * process starts in - non-NULL, empty, htable not yet allocated - which
+ * is the state every caller here is already written to cope with, and it
+ * is what makes the reinstalled table safe to hand straight back to
+ * sepol_sidtab_init(). Allocating here instead would be worse than
+ * useless: sepol_set_policydb_from_file(), the very path whose crash this
+ * function exists to prevent, calls sepol_sidtab_init(sidtab)
+ * unconditionally on the next line, which would overwrite and leak the
+ * table just allocated (confirmed under -fsanitize=address). There is
+ * also no way to report an allocation failure through a void interface.
+ *
+ * The shutdown flag is cleared explicitly because nothing else clears
+ * it: sepol_sidtab_shutdown() sets it, sepol_sidtab_destroy() leaves it
+ * alone, and only sepol_sidtab_init()/sepol_sidtab_set() reset it. If a
+ * sepol_load_policy() failed on a path after its sepol_sidtab_shutdown()
+ * call, mysidtab would otherwise stay permanently shut down and every
+ * later sepol_context_to_sid() that needs a new SID would return
+ * -ENOMEM, which is not "the state a fresh process starts in".
+ */
+void sepol_reset_sidtab(void)
+{
+	mysidtab.shutdown = 0;
+	sidtab = &mysidtab;
+}
+
 int sepol_set_policydb(policydb_t *p)
 {
 	policydb = p;
@@ -1307,6 +1360,26 @@ out:
 	return rc;
 }
 
+int sepol_sid_to_context_record(sepol_handle_t *handle, sepol_security_id_t sid,
+				sepol_context_t **record)
+{
+	context_struct_t *context;
+	int rc;
+
+	if (!record)
+		return STATUS_ERR;
+	*record = NULL;
+
+	context = sepol_sidtab_search(sidtab, sid);
+	if (!context) {
+		ERR(handle, "unrecognized SID %u", sid);
+		return STATUS_ERR;
+	}
+
+	rc = context_to_record(handle, policydb, context, record);
+	return rc;
+}
+
 /*
  * Return a SID associated with the security context that
  * has the string representation specified by `scontext'.
diff --git a/libsepol/src/sidtab.c b/libsepol/src/sidtab.c
index b301c7cd..6be4129d 100644
--- a/libsepol/src/sidtab.c
+++ b/libsepol/src/sidtab.c
@@ -12,11 +12,20 @@
 #include <limits.h>
 #include <stdio.h>
 
+#include <sepol/policydb/policydb.h>
 #include <sepol/policydb/sidtab.h>
+#include <sepol/sid_table.h>
 
+#include "debug.h"
 #include "flask.h"
 #include "private.h"
 
+extern int sepol_set_sidtab(sidtab_t *s);
+
+struct sepol_sid_table {
+	sidtab_t tab;
+};
+
 #define SIDTAB_HASH(sid) (sid & SIDTAB_HASH_MASK)
 
 #define INIT_SIDTAB_LOCK(s)
@@ -25,6 +34,9 @@
 
 int sepol_sidtab_init(sidtab_t *s)
 {
+	if (!s)
+		return -EINVAL;
+
 	s->htable = calloc(SIDTAB_SIZE, sizeof(sidtab_ptr_t));
 	if (!s->htable)
 		return -ENOMEM;
@@ -175,6 +187,17 @@ sepol_sidtab_search_context(sidtab_t *s, context_struct_t *context)
 	int i;
 	sidtab_node_t *cur;
 
+	/*
+	 * The only htable[] walk in this file that was not already guarded.
+	 * A sidtab whose htable has not been allocated yet is empty, not
+	 * invalid: that is the state the process-global table is in before
+	 * any policy is loaded, and the state sepol_reset_sidtab() puts it
+	 * back into. Report "not found", the same answer an allocated but
+	 * empty table gives.
+	 */
+	if (!s || !s->htable)
+		return 0;
+
 	for (i = 0; i < SIDTAB_SIZE; i++) {
 		cur = s->htable[i];
 		while (cur != NULL) {
@@ -194,6 +217,16 @@ int sepol_sidtab_context_to_sid(sidtab_t *s, context_struct_t *context,
 
 	*out_sid = SEPOL_SECSID_NULL;
 
+	/*
+	 * Defence in depth, to match the guards on the rest of this file:
+	 * the allocate-a-new-SID path below dereferences s unconditionally
+	 * (s->next_sid, s->shutdown), and sepol_sidtab_search_context()
+	 * now reports "not found" rather than crashing, which would
+	 * otherwise route a NULL table straight into that path.
+	 */
+	if (!s)
+		return -EINVAL;
+
 	sid = sepol_sidtab_search_context(s, context);
 	if (!sid) {
 		SIDTAB_LOCK(s);
@@ -273,6 +306,9 @@ void sepol_sidtab_destroy(sidtab_t *s)
 
 void sepol_sidtab_set(sidtab_t *dst, sidtab_t *src)
 {
+	if (!dst || !src)
+		return;
+
 	SIDTAB_LOCK(src);
 	dst->htable = src->htable;
 	dst->nel = src->nel;
@@ -283,9 +319,87 @@ void sepol_sidtab_set(sidtab_t *dst, sidtab_t *src)
 
 void sepol_sidtab_shutdown(sidtab_t *s)
 {
+	if (!s)
+		return;
+
 	SIDTAB_LOCK(s);
 	s->shutdown = 1;
 	SIDTAB_UNLOCK(s);
 }
 
+sepol_sid_table_t *sepol_sid_table_new(void)
+{
+	sepol_sid_table_t *st;
+
+	st = calloc(1, sizeof(*st));
+	if (!st)
+		return NULL;
+	if (sepol_sidtab_init(&st->tab) < 0) {
+		free(st);
+		return NULL;
+	}
+	return st;
+}
+
+void sepol_sid_table_free(sepol_sid_table_t *tab)
+{
+	if (!tab)
+		return;
+	/*
+	 * Compare against the actual, currently-installed sidtab rather
+	 * than tracking "did we last install this via
+	 * sepol_sid_table_activate()" in a separate variable: the latter
+	 * can desynchronize from reality if sepol_set_sidtab() is later
+	 * called directly (it is a separate public API), which would
+	 * otherwise cause this function to incorrectly clear an unrelated,
+	 * still-active global sidtab.
+	 *
+	 * Restore the library's built-in default table rather than clearing
+	 * the global to NULL: services.c has always been able to assume a
+	 * non-NULL global sidtab, and installing NULL here would crash
+	 * pre-existing public entry points such as
+	 * sepol_set_policydb_from_file() (sepol_sidtab_init()) and
+	 * sepol_load_policy() (sepol_sidtab_shutdown()).
+	 */
+	if (sepol_get_sidtab() == &tab->tab)
+		sepol_reset_sidtab();
+	sepol_sidtab_destroy(&tab->tab);
+	free(tab);
+}
+
+int sepol_sid_table_load_isids(sepol_sid_table_t *tab,
+			       sepol_policydb_t *policydb)
+{
+	sidtab_t tmp;
+	int rc;
+
+	if (!tab || !policydb)
+		return STATUS_ERR;
+
+	/*
+	 * Build the reloaded table into a local temporary first. Destroying
+	 * the caller's existing table before knowing whether the reload
+	 * even succeeds (policydb_load_isids() can fail on OOM or on a
+	 * malformed policydb with duplicate initial SIDs) would permanently
+	 * blank out a previously-valid SID table on failure, breaking every
+	 * subsequent sepol_sidtab_search() lookup with no way to recover.
+	 */
+	rc = policydb_load_isids(&policydb->p, &tmp);
+	if (rc) {
+		sepol_sidtab_destroy(&tmp);
+		return STATUS_ERR;
+	}
+
+	sepol_sidtab_destroy(&tab->tab);
+	sepol_sidtab_set(&tab->tab, &tmp);
+	return 0;
+}
+
+int sepol_sid_table_activate(sepol_sid_table_t *tab)
+{
+	if (!tab)
+		return STATUS_ERR;
+	return sepol_set_sidtab(&tab->tab);
+}
+
 /* FLASK */
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 8e04b492..370fac8b 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -28,6 +28,7 @@
 #include "test-kernel-to-cil.h"
 #include "test-ocontext.h"
 #include "test-iter.h"
+#include "test-context-api.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -80,6 +81,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(kernel_to_cil);
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(iter);
+	DECLARE_SUITE(context_api);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-iter/iter.conf b/libsepol/tests/policies/test-iter/iter.conf
index 752b9d9a..de32f8d7 100644
--- a/libsepol/tests/policies/test-iter/iter.conf
+++ b/libsepol/tests/policies/test-iter/iter.conf
@@ -7,6 +7,15 @@ class CLASS05
 class CLASS06
 
 sid kernel
+#
+# A second initial SID whose context carries an actual (non-empty)
+# category set under MLS, so tests can verify MLS category handling
+# (e.g. the ebitmap deep-copy in policydb_sid_lookup_context()) without
+# having to fabricate an ad hoc SID at runtime. Under non-MLS builds
+# gen_context() below drops the category argument entirely, so this
+# just gets the same context as "kernel".
+#
+sid isid_mls_cat
 
 common COMMON1 { COMMONPERM1 }
 
@@ -108,6 +117,7 @@ constrain CLASS1 { PERM1 } (
 );
 
 sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
+sid isid_mls_cat	gen_context(USER1:ROLE1:TYPE1, `s0:c0,c1')
 
 fs_use_xattr ext3 gen_context(USER1:ROLE1:TYPE1, s0);
 fs_use_trans devpts gen_context(USER1:ROLE1:TYPE1, s0);
diff --git a/libsepol/tests/test-context-api.c b/libsepol/tests/test-context-api.c
new file mode 100644
index 00000000..8e9e4a08
--- /dev/null
+++ b/libsepol/tests/test-context-api.c
@@ -0,0 +1,504 @@
+#include "test-context-api.h"
+
+#include <limits.h>
+#include <stdint.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <CUnit/CUnit.h>
+
+#include <sepol/context.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/services.h>
+#include <sepol/policydb/sidtab.h>
+#include <sepol/sid_table.h>
+
+#include "parse_util.h"
+
+/*
+ * Reinstalls the library's built-in default SID table; see src/private.h.
+ * Used instead of sepol_set_sidtab(NULL) below, because the rest of
+ * services.c relies on the process-global sidtab never being NULL.
+ */
+extern void sepol_reset_sidtab(void);
+
+extern int mls;
+
+static sepol_handle_t *handle;
+static sepol_policydb_t *policy;
+
+int context_api_test_init(void)
+{
+	char filename[PATH_MAX];
+
+	handle = sepol_handle_create();
+	if (!handle)
+		return -1;
+
+	if (sepol_policydb_create(&policy)) {
+		sepol_handle_destroy(handle);
+		handle = NULL;
+		return -1;
+	}
+
+	policydb_t *p = &policy->p;
+	p->policy_type = POLICY_BASE;
+	p->policyvers = MOD_POLICYDB_VERSION_MAX;
+	p->mls = mls;
+
+	if (snprintf(filename, PATH_MAX, "policies/test-iter/%s%s", "iter.conf",
+		     mls ? ".mls" : ".std") < 0)
+		goto err;
+
+	if (read_source_policy(p, filename, "test-context-api"))
+		goto err;
+
+	return 0;
+
+err:
+	sepol_policydb_free(policy);
+	policy = NULL;
+	sepol_handle_destroy(handle);
+	handle = NULL;
+	return -1;
+}
+
+int context_api_test_cleanup(void)
+{
+	/*
+	 * Tests in this suite install `policy` as the process-global active
+	 * policydb via sepol_set_policydb(). Reset it before freeing the
+	 * policydb so no dangling global pointer is left behind for other
+	 * test suites (or later runs) to dereference.
+	 */
+	sepol_set_policydb(NULL);
+	sepol_policydb_free(policy);
+	sepol_handle_destroy(handle);
+	return 0;
+}
+
+static void test_values_to_context_string(void)
+{
+	policydb_t *p = &policy->p;
+	user_datum_t *u =
+		hashtab_search(p->p_users.table, (hashtab_key_t) "USER1");
+	role_datum_t *r =
+		hashtab_search(p->p_roles.table, (hashtab_key_t) "ROLE1");
+	type_datum_t *t =
+		hashtab_search(p->p_types.table, (hashtab_key_t) "TYPE1");
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(u);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(r);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(t);
+
+	char *str = NULL;
+	size_t len = 0;
+	const char *mls_part = mls ? "s0" : NULL;
+
+	CU_ASSERT_EQUAL(sepol_values_to_context_string(
+				handle, policy, u->s.value, r->s.value,
+				t->s.value, mls_part, &str, &len),
+			0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(str);
+
+	if (!mls) {
+		CU_ASSERT_STRING_EQUAL(str, "USER1:ROLE1:TYPE1");
+	} else {
+		CU_ASSERT(strncmp(str, "USER1:ROLE1:TYPE1:", 18) == 0);
+		CU_ASSERT(strlen(str) > 18);
+	}
+
+	free(str);
+}
+
+static void test_values_to_context_record(void)
+{
+	policydb_t *p = &policy->p;
+	user_datum_t *u =
+		hashtab_search(p->p_users.table, (hashtab_key_t) "USER1");
+	role_datum_t *r =
+		hashtab_search(p->p_roles.table, (hashtab_key_t) "ROLE1");
+	type_datum_t *t =
+		hashtab_search(p->p_types.table, (hashtab_key_t) "TYPE1");
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(u);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(r);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(t);
+
+	sepol_context_t *rec = NULL;
+	const char *mls_part = mls ? "s0" : NULL;
+
+	CU_ASSERT_EQUAL(sepol_values_to_context_record(
+				handle, policy, u->s.value, r->s.value,
+				t->s.value, mls_part, &rec),
+			0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(rec);
+
+	CU_ASSERT_STRING_EQUAL(sepol_context_get_user(rec), "USER1");
+	CU_ASSERT_STRING_EQUAL(sepol_context_get_role(rec), "ROLE1");
+	CU_ASSERT_STRING_EQUAL(sepol_context_get_type(rec), "TYPE1");
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(sepol_context_get_mls(rec));
+		CU_ASSERT(strlen(sepol_context_get_mls(rec)) > 0);
+	}
+
+	sepol_context_free(rec);
+}
+
+static void test_sid_to_context_record(void)
+{
+	sidtab_t sidtab;
+
+	memset(&sidtab, 0, sizeof(sidtab));
+	CU_ASSERT_EQUAL(policydb_load_isids(&policy->p, &sidtab), 0);
+
+	sepol_set_policydb(&policy->p);
+	sepol_set_sidtab(&sidtab);
+
+	const char *ctxstr = mls ? "USER1:ROLE1:TYPE1:s0" : "USER1:ROLE1:TYPE1";
+	sepol_security_id_t sid;
+
+	/*
+	 * Nothing from here to the cleanup below may be fatal: `sidtab` is
+	 * a stack local that is currently installed as the process-global
+	 * table, so a longjmp out of this function would skip the
+	 * sepol_reset_sidtab() below and leave the global pointing into a
+	 * popped stack frame for every later test to trip over.
+	 */
+	int rc = sepol_context_to_sid(ctxstr, strlen(ctxstr) + 1, &sid);
+	CU_ASSERT_EQUAL(rc, 0);
+
+	sepol_context_t *rec = NULL;
+
+	if (rc == 0) {
+		CU_ASSERT_EQUAL(sepol_sid_to_context_record(handle, sid, &rec),
+				0);
+		CU_ASSERT_PTR_NOT_NULL(rec);
+	}
+
+	if (rec) {
+		CU_ASSERT_STRING_EQUAL(sepol_context_get_user(rec), "USER1");
+		CU_ASSERT_STRING_EQUAL(sepol_context_get_role(rec), "ROLE1");
+		CU_ASSERT_STRING_EQUAL(sepol_context_get_type(rec), "TYPE1");
+	}
+
+	sepol_context_free(rec);
+	/*
+	 * `sidtab` is a local, so it must not stay installed past this
+	 * point -- but installing NULL instead would leave the process
+	 * global in the state the rest of services.c is documented never
+	 * to see (sepol_sidtab_init()/shutdown() dereference it). Put the
+	 * library's own default back, the same thing sepol_sid_table_free()
+	 * does.
+	 */
+	sepol_reset_sidtab();
+	sepol_sidtab_destroy(&sidtab);
+}
+
+static void test_sid_table_activate(void)
+{
+	sepol_sid_table_t *st = sepol_sid_table_new();
+	sepol_sid_table_t *st2;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(st);
+	CU_ASSERT_EQUAL(sepol_sid_table_load_isids(st, policy), 0);
+
+	sepol_set_policydb(&policy->p);
+	CU_ASSERT_EQUAL(sepol_sid_table_activate(st), 0);
+
+	st2 = sepol_sid_table_new();
+	/*
+	 * Non-fatal from here on: `st` is allocated and currently
+	 * activated as the process-global table, so a longjmp would both
+	 * leak it and leave the global installed past the end of the test.
+	 */
+	CU_ASSERT_PTR_NOT_NULL(st2);
+	if (!st2) {
+		sepol_sid_table_free(st);
+		return;
+	}
+	CU_ASSERT_EQUAL(sepol_sid_table_load_isids(st2, policy), 0);
+	CU_ASSERT_EQUAL(sepol_sid_table_activate(st2), 0);
+
+	sepol_sid_table_free(st);
+
+	const char *ctxstr = mls ? "USER1:ROLE1:TYPE1:s0" : "USER1:ROLE1:TYPE1";
+	sepol_security_id_t sid;
+
+	CU_ASSERT_EQUAL(sepol_context_to_sid(ctxstr, strlen(ctxstr) + 1, &sid),
+			0);
+
+	sepol_context_t *rec = NULL;
+	CU_ASSERT_EQUAL(sepol_sid_to_context_record(handle, sid, &rec), 0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	sepol_context_free(rec);
+
+	sepol_sid_table_free(st2);
+}
+
+/*
+ * Look up the numeric SID of a declared initial SID by name directly from
+ * the policy's OCON_ISID ocontext list, rather than trying to (re)derive it
+ * via sepol_context_to_sid(): that function resolves against whatever
+ * sidtab happens to be globally installed at the time, and if the exact
+ * context string isn't already present there, it *allocates a brand new,
+ * dynamic SID* rather than an error. Since
+ * sepol_policydb_sid_to_context_string()/_record() (via
+ * policydb_sid_lookup_context()) only ever resolve SIDs against a sidtab
+ * rebuilt strictly from the policy's *declared* initial SIDs
+ * (policydb_load_isids()), a dynamically-minted SID that happens not to
+ * match any declared initial SID's context would never be found there --
+ * that's a test-construction bug, not a libsepol bug. Reading the SID
+ * number straight out of the policy's own ocontexts list sidesteps that
+ * mismatch entirely.
+ */
+static sepol_security_id_t find_isid(const char *name)
+{
+	const ocontext_t *c;
+
+	for (c = policy->p.ocontexts[OCON_ISID]; c; c = c->next) {
+		if (!strcmp(c->u.name, name))
+			return c->sid[0];
+	}
+	CU_FAIL_FATAL("initial SID not found in test policy");
+	return 0;
+}
+
+static void test_policydb_sid_to_context_without_globals(void)
+{
+	/*
+	 * Under MLS, resolve the dedicated "isid_mls_cat" initial SID, whose
+	 * context carries an actual (non-empty) category set: policydb_sid_
+	 * lookup_context() copies the resolved context's MLS range out of a
+	 * temporary sidtab that it destroys before returning, and a category
+	 * set is the only field of context_struct_t that owns its own heap
+	 * allocation (an ebitmap). A context with an empty category set
+	 * would not exercise that allocation at all and would silently pass
+	 * even if the copy were a shallow one sharing (and thus later
+	 * dangling into) the destroyed sidtab's freed ebitmap nodes.
+	 */
+	const char *ctxstr = mls ? "USER1:ROLE1:TYPE1:s0:c0,c1" :
+				   "USER1:ROLE1:TYPE1";
+	sepol_security_id_t sid = find_isid(mls ? "isid_mls_cat" : "kernel");
+	char *str = NULL;
+	size_t len = 0;
+	sepol_context_t *rec = NULL;
+
+	CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(handle, policy,
+							     sid, &str, &len),
+			0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(str);
+	CU_ASSERT_STRING_EQUAL(str, ctxstr);
+	free(str);
+
+	CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_record(handle, policy,
+							     sid, &rec),
+			0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(rec);
+	CU_ASSERT_STRING_EQUAL(sepol_context_get_user(rec), "USER1");
+	if (mls) {
+		CU_ASSERT_PTR_NOT_NULL(sepol_context_get_mls(rec));
+		CU_ASSERT_STRING_EQUAL(sepol_context_get_mls(rec), "s0:c0,c1");
+	}
+	sepol_context_free(rec);
+}
+
+/*
+ * The policydb-only resolvers must fail for a SID the policy does not
+ * define. sepol_sidtab_search() maps an unknown SID to the unlabeled SID, so
+ * without an exact-match check a policy that defines "unlabeled" answered
+ * every unknown SID with the unlabeled context. The shared fixture defines
+ * no such initial SID, so one is added to the loaded policy for the
+ * duration of this test.
+ */
+/* Kernel-fixed value of the unlabeled initial SID (src/flask.h is private). */
+#define TEST_SECINITSID_UNLABELED 3
+
+static void test_policydb_sid_to_context_unknown_sid(void)
+{
+	const sepol_security_id_t unknown[] = { 0, 100, 0xffffffffU };
+	ocontext_t *unl;
+	ocontext_t *first = policy->p.ocontexts[OCON_ISID];
+	size_t i;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(first);
+	unl = calloc(1, sizeof(*unl));
+	CU_ASSERT_PTR_NOT_NULL_FATAL(unl);
+	unl->u.name = strdup("unlabeled");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(unl->u.name);
+	unl->sid[0] = TEST_SECINITSID_UNLABELED;
+	CU_ASSERT_EQUAL_FATAL(context_cpy(&unl->context[0], &first->context[0]),
+			      0);
+	unl->next = first;
+	policy->p.ocontexts[OCON_ISID] = unl;
+
+	/* The defined unlabeled SID itself still resolves. */
+	{
+		char *str = NULL;
+		size_t len = 0;
+
+		CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(
+					NULL, policy, TEST_SECINITSID_UNLABELED,
+					&str, &len),
+				0);
+		free(str);
+	}
+
+	for (i = 0; i < sizeof(unknown) / sizeof(unknown[0]); i++) {
+		char *str = NULL;
+		size_t len = 0;
+		sepol_context_t *rec = NULL;
+
+		CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_string(
+					    NULL, policy, unknown[i], &str,
+					    &len),
+				    0);
+		CU_ASSERT_PTR_NULL(str);
+		CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_record(
+					    NULL, policy, unknown[i], &rec),
+				    0);
+		CU_ASSERT_PTR_NULL(rec);
+	}
+
+	policy->p.ocontexts[OCON_ISID] = first;
+	context_destroy(&unl->context[0]);
+	free(unl->u.name);
+	free(unl);
+}
+
+/*
+ * A context whose MLS level names a sensitivity the policy does not define
+ * must be refused, not formatted: the name lookup indexes
+ * p_sens_val_to_name[sens - 1] unchecked, so sensitivity 0 (a SID table
+ * loaded from a non-MLS policy, resolved against an MLS one) read before the
+ * array and any value past the end read out of bounds.
+ */
+static void test_policydb_sid_to_context_bad_mls_level(void)
+{
+	const sepol_security_id_t sid = find_isid("isid_mls_cat");
+	ocontext_t *c;
+	const uint32_t bad[] = { 0, 1000000 };
+	size_t i;
+	int l;
+
+	if (!mls)
+		return;
+
+	for (c = policy->p.ocontexts[OCON_ISID]; c; c = c->next) {
+		if (c->sid[0] == sid)
+			break;
+	}
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+
+	for (l = 0; l < 2; l++) {
+		for (i = 0; i < sizeof(bad) / sizeof(bad[0]); i++) {
+			const uint32_t saved =
+				c->context[0].range.level[l].sens;
+			char *str = NULL;
+			size_t len = 0;
+			sepol_context_t *rec = NULL;
+
+			c->context[0].range.level[l].sens = bad[i];
+			CU_ASSERT_NOT_EQUAL(
+				sepol_policydb_sid_to_context_string(
+					NULL, policy, sid, &str, &len),
+				0);
+			CU_ASSERT_PTR_NULL(str);
+			CU_ASSERT_NOT_EQUAL(
+				sepol_policydb_sid_to_context_record(
+					NULL, policy, sid, &rec),
+				0);
+			CU_ASSERT_PTR_NULL(rec);
+			c->context[0].range.level[l].sens = saved;
+		}
+	}
+
+	/* Restored: the context resolves again. */
+	{
+		char *str = NULL;
+		size_t len = 0;
+
+		CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(
+					NULL, policy, sid, &str, &len),
+				0);
+		free(str);
+	}
+}
+
+/*
+ * sepol_sid_table_activate() installs the global sidtab independently of
+ * the global policydb, so the two can be mismatched. Resolving a SID
+ * against a policydb whose reverse-lookup indexes were never built must
+ * fail cleanly: before context_to_record() was given its index guard it
+ * indexed p_user_val_to_name[] unconditionally and segfaulted here.
+ */
+static void test_sid_to_context_record_unindexed_policydb(void)
+{
+	sepol_policydb_t *fresh = NULL;
+	sepol_sid_table_t *st = sepol_sid_table_new();
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(st);
+
+	/* Non-fatal from here: `st` is live. */
+	CU_ASSERT_EQUAL(sepol_policydb_create(&fresh), 0);
+	if (!fresh) {
+		sepol_sid_table_free(st);
+		return;
+	}
+
+	CU_ASSERT_EQUAL(sepol_sid_table_load_isids(st, policy), 0);
+
+	sepol_set_policydb(&policy->p);
+	CU_ASSERT_EQUAL(sepol_sid_table_activate(st), 0);
+
+	const char *ctxstr = mls ? "USER1:ROLE1:TYPE1:s0" : "USER1:ROLE1:TYPE1";
+	sepol_security_id_t sid;
+	CU_ASSERT_EQUAL(sepol_context_to_sid(ctxstr, strlen(ctxstr) + 1, &sid),
+			0);
+
+	/*
+	 * Now point the global policydb at a freshly created one, which has
+	 * no name indexes, while leaving the populated sidtab active.
+	 */
+	sepol_set_policydb(&fresh->p);
+
+	sepol_context_t *rec = (sepol_context_t *)(uintptr_t)0xdeadbeef;
+	CU_ASSERT_NOT_EQUAL(sepol_sid_to_context_record(handle, sid, &rec), 0);
+	CU_ASSERT_PTR_NULL(rec);
+
+	sepol_set_policydb(&policy->p);
+	sepol_sid_table_free(st);
+	sepol_policydb_free(fresh);
+}
+
+int context_api_add_tests(CU_pSuite suite)
+{
+	if (CU_add_test(suite, "values_to_context_string",
+			test_values_to_context_string) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "values_to_context_record",
+			test_values_to_context_record) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "sid_to_context_record",
+			test_sid_to_context_record) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "sid_table_activate", test_sid_table_activate) ==
+	    NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "policydb_sid_to_context_without_globals",
+			test_policydb_sid_to_context_without_globals) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "policydb_sid_to_context_unknown_sid",
+			test_policydb_sid_to_context_unknown_sid) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "policydb_sid_to_context_bad_mls_level",
+			test_policydb_sid_to_context_bad_mls_level) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "sid_to_context_record_unindexed_policydb",
+			test_sid_to_context_record_unindexed_policydb) == NULL)
+		return CU_get_error();
+	return 0;
+}
diff --git a/libsepol/tests/test-context-api.h b/libsepol/tests/test-context-api.h
new file mode 100644
index 00000000..fb5ec841
--- /dev/null
+++ b/libsepol/tests/test-context-api.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CONTEXT_API_H
+#define TEST_CONTEXT_API_H
+
+#include <CUnit/Basic.h>
+
+int context_api_test_init(void);
+int context_api_test_cleanup(void);
+int context_api_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

