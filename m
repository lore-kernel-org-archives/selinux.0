Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325564;
	b=UbjPco8xS2MVOqSetcAuVrzV4ObBB5LrDOUsw+ZEDMNzdIRSFhayfjXJlLga4KkmSsr1
	 Mdzkf8ZGAeUoqv7lph2cg4dI8Y12J/XOlIR4xQa0rT7WWKv8Pw0EDS4kfCIuIe2PEJ02D
	 OuK83pTaMDzrdvQaI7D2SN5uGD6nt2389wszPM3uriCHoN5/N8dVhPcB81uL2edEVj6+X
	 cQxPSskhVZLco35xLE1MZ8/5EpHDzLO967sAUJCCbuF9DYsRi4zoR03HgTQwOP6zwXCiV
	 6HQehMGfg4ga5f02HtdN1Kmsn8YvzXP+pQ7aLsmffefCe98iJ4bsc09IuJ+xYBiuOCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325564;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=3P9gqqB6MgEyltGwmHC5uX+j4M1Sg68oPkJ+LdKPXtk=;
	b=PKpEXMfhDKqtPbK11I3nBEI8V0OpU6Uu1dzxTzHg5CexpLlns+eHmI6LBW9nItdTTSHG
	 jlfRdoHqVFT92vEreBIPjKOjWKXdFsaepr7F7IcG3I5FtPFVkXCFT4E7fZvu4xXPO+gMr
	 LAdsmW8yJrIKijI94ITbeiFxaPxRVRSJCFev62lseP7aF4yuv2e5NreJ6a4gYP7eONlxC
	 vCs5jsBwl+zdxQg7cSegI93LE8KGpUkHITee/KuTVcD5Q4FUPwA2nWzk1hVGYudpCBABS
	 lGHDIvYY2a18dBdnSmlacrrY+OrBQuSyYtfiWVdGH648veTOuRTr37rAo5dL4mtVEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fFWn5c5y;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A24D606A324
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A24D606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fFWn5c5y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325562;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3P9gqqB6MgEyltGwmHC5uX+j4M1Sg68oPkJ+LdKPXtk=;
	b=fFWn5c5yeqJH3GptLjCd6elDqPQ26SwlW2rYrz2N5qfbufyjtU2XTqICMDDDFLRoL/zJYT
	LvwobUKy6CF4Iw8EgSLlp2Mic5u+XDI3e7B977oPxW+eVck/dhmRKbdML3Wgm3xZODFdQD
	Yrs4bc8gwluwnMlTu5hib/W1g4/E414=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-247-rSS18VvNNeewOKo5TwIHiw-1; Tue,
 15 Dec 2026 09:05:59 +0000
X-MC-Unique: rSS18VvNNeewOKo5TwIHiw-1
X-Mimecast-MFC-AGG-ID: rSS18VvNNeewOKo5TwIHiw_1797325559
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EEBDD195608D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:58 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 42D5B1956088
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:58 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v4 10/17] libsepol: add context resolution from policy values and SIDs
Date: Tue, 15 Dec 2026 10:05:37 +0100
Message-ID: <20261215090544.173864-11-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-1-jjanasek@redhat.com>
References: <20261215090544.173864-1-jjanasek@redhat.com>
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

Add sepol_values_to_context_string()/sepol_values_to_context_record()
to build a security context string or sepol_context_t from raw
user/role/type values plus an optional MLS range string, without the
caller ever touching context_struct_t.

Add sepol_policydb_sid_to_context_string()/_record() to resolve an
initial SID to its context in a given sepol_policydb_t, by walking the
policy's initial-SID list. They use no process-global state and,
unlike the kernel and sepol_sid_to_context(), fail for a SID the
policy does not define instead of reporting the unlabeled context.

Add index and bounds checks to context_to_record() and range checks
to context_to_string(): both indexed p_user_val_to_name[]
unconditionally, so resolving against a policydb whose reverse-lookup
arrays were never built segfaulted rather than failing.
context_to_string() now also sets *result to NULL first, because
several callers in services.c print and free it without checking the
return value.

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
 libsepol/include/sepol/context.h              |  41 +++
 libsepol/include/sepol/flask.h                |  41 +++
 libsepol/include/sepol/policydb/flask_types.h |  55 +--
 libsepol/src/context.c                        | 259 +++++++++++++-
 libsepol/src/context_record.c                 |  62 +++-
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-iter/iter.conf   |  10 +
 libsepol/tests/test-context-api.c             | 329 ++++++++++++++++++
 libsepol/tests/test-context-api.h             |  10 +
 9 files changed, 737 insertions(+), 72 deletions(-)
 create mode 100644 libsepol/include/sepol/flask.h
 create mode 100644 libsepol/tests/test-context-api.c
 create mode 100644 libsepol/tests/test-context-api.h

diff --git a/libsepol/include/sepol/context.h b/libsepol/include/sepol/context.h
index b0e8701b..c11e2eb3 100644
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
@@ -27,6 +29,45 @@ extern int sepol_mls_contains(sepol_handle_t *handle,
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
+ * Resolve an initial SID to its context in the given policydb.
+ *
+ * *out_len counts the terminating NUL, so it is strlen(*out) + 1.
+ *
+ * Fails if the policy does not define the SID. This differs from the
+ * process-global sepol_sid_to_context(), which follows the kernel and
+ * reports the unlabeled context for an unknown SID.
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
diff --git a/libsepol/src/context.c b/libsepol/src/context.c
index 23be7139..d72ed5e8 100644
--- a/libsepol/src/context.c
+++ b/libsepol/src/context.c
@@ -2,6 +2,7 @@
 #include <string.h>
 #include <errno.h>
 
+#include <sepol/context.h>
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/services.h>
 #include "context_internal.h"
@@ -33,10 +34,7 @@ int context_is_valid(const policydb_t *p, const context_struct_t *c)
 {
 	role_datum_t *role;
 	user_datum_t *usrdatum;
-	ebitmap_t types, roles;
 
-	ebitmap_init(&types);
-	ebitmap_init(&roles);
 	if (!c->role || c->role > p->p_roles.nprim)
 		return 0;
 
@@ -88,6 +86,23 @@ int context_to_string(sepol_handle_t *handle, const policydb_t *policydb,
 	size_t scontext_len = 0;
 	char *ptr;
 
+	/* Some callers in services.c print and free *result on failure. */
+	*result = NULL;
+
+	if (!context->user || context->user > policydb->p_users.nprim ||
+	    !context->role || context->role > policydb->p_roles.nprim ||
+	    !context->type || context->type > policydb->p_types.nprim) {
+		ERR(handle, "invalid context values u:%u r:%u t:%u",
+		    context->user, context->role, context->type);
+		return STATUS_ERR;
+	}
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
@@ -142,10 +157,24 @@ int context_from_record(sepol_handle_t *handle, const policydb_t *policydb,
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
@@ -234,6 +263,21 @@ int context_to_record(sepol_handle_t *handle, const policydb_t *policydb,
 	sepol_context_t *tmp_record = NULL;
 	char *mls = NULL;
 
+	if (policydb_sym_unindexed(policydb, SYM_USERS) ||
+	    policydb_sym_unindexed(policydb, SYM_ROLES) ||
+	    policydb_sym_unindexed(policydb, SYM_TYPES)) {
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
 
@@ -281,6 +325,8 @@ int context_from_string(sepol_handle_t *handle, const policydb_t *policydb,
 	char *con_cpy = NULL;
 	sepol_context_t *ctx_record = NULL;
 
+	*cptr = NULL;
+
 	if (zero_or_saturated(con_str_len)) {
 		ERR(handle, "Invalid context length");
 		goto err;
@@ -318,9 +364,206 @@ int sepol_context_check(sepol_handle_t *handle,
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
+	if (policydb_sym_unindexed(p, SYM_USERS) ||
+	    policydb_sym_unindexed(p, SYM_ROLES) ||
+	    policydb_sym_unindexed(p, SYM_TYPES)) {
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
+/*
+ * Find the context of initial SID `sid` in the policy. Unlike a sidtab
+ * lookup, an unknown SID is not mapped to the unlabeled SID. The context
+ * is borrowed from the policydb.
+ */
+static const context_struct_t *
+policydb_isid_context(sepol_handle_t *handle, const policydb_t *p, uint32_t sid)
+{
+	const ocontext_t *c;
+
+	for (c = p->ocontexts[OCON_ISID]; c; c = c->next) {
+		if (c->sid[0] == sid)
+			return &c->context[0];
+	}
+	ERR(handle, "SID %u not found in policy", sid);
+	return NULL;
+}
+
+int sepol_policydb_sid_to_context_string(sepol_handle_t *handle,
+					 const sepol_policydb_t *policydb,
+					 uint32_t sid, char **out,
+					 size_t *out_len)
+{
+	const context_struct_t *ctx;
+
+	if (!policydb || !out || !out_len)
+		return STATUS_ERR;
+
+	*out = NULL;
+	*out_len = 0;
+
+	ctx = policydb_isid_context(handle, &policydb->p, sid);
+	if (!ctx)
+		return STATUS_ERR;
+
+	return context_to_string(handle, &policydb->p, ctx, out, out_len);
+}
+
+int sepol_policydb_sid_to_context_record(sepol_handle_t *handle,
+					 const sepol_policydb_t *policydb,
+					 uint32_t sid, sepol_context_t **record)
+{
+	const context_struct_t *ctx;
+
+	if (!policydb || !record)
+		return STATUS_ERR;
+
+	*record = NULL;
+
+	ctx = policydb_isid_context(handle, &policydb->p, sid);
+	if (!ctx)
+		return STATUS_ERR;
+
+	return context_to_record(handle, &policydb->p, ctx, record);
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
index 00000000..e01729b1
--- /dev/null
+++ b/libsepol/tests/test-context-api.c
@@ -0,0 +1,329 @@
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
+
+#include "parse_util.h"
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
+/*
+ * Read the SID of a declared initial SID from the policy itself;
+ * sepol_context_to_sid() would mint a new dynamic SID instead.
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
+	 * Under MLS, resolve "isid_mls_cat", whose context has a non-empty
+	 * category set, so the MLS part of the conversion is exercised.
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
+ * define, even when the policy defines the "unlabeled" initial SID, which the
+ * kernel (and sepol_sidtab_search()) substitutes for an unknown SID. The
+ * shared fixture defines no such initial SID, so one is added to the loaded
+ * policy for the duration of this test.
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
+int context_api_add_tests(CU_pSuite suite)
+{
+	if (CU_add_test(suite, "values_to_context_string",
+			test_values_to_context_string) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "values_to_context_record",
+			test_values_to_context_record) == NULL)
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

