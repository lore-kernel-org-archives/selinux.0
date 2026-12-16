Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461735;
	b=QvgZV2yc2OeBsiYql4KIihuVT6qczUeutgJX3Sb73y0s8VUIAvULOejqnJclpUXbrTDq
	 Np2nZKMDuR+pZ5f00I4vJNl9PgJ5TqRa3BIGAeRCvMNmJmCPMzFJ9aa4q1VB4i62XlzGI
	 h1gSRN9Vw/IdBcCr9JiYE/Vz3sBAqiwXbowHEqAk32PoPnB8yazj7J1rK8kCwdfk804IC
	 wU4sCWAdaZo0AnHJE6UnVROfUupoAH6GM1URMLf8bZvsoxyemKRcHMIipMaktZzy7UHar
	 cXHmOcJCyYC3JcfkKtE4FRLbr1v1Vp00Kn81eOacPIuVagP4uP8eealxB6o/3mR5H2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461735;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=yyohOY7mQq2sKLLH0QWZN8VqtsqeofC90Mxbqm69/Ck=;
	b=AcNCjAu9aiYXXTrhAfiQ89l0nUMu0dIM2gxJbrznIBaiF41dXjndpJ2tEhs9LnrlnySq
	 zXku0KPjbpQK8QBzL0kC6wSABAGC3tfWCdyN2YFTNsjeDBgZfRCoBqSNP1aTM4ZOwBf5Y
	 w286oxNVwNudmZcPeF3Gh23c5lq8AvgS7HZV3z/y993YVO9+QOc8Mo1rUtqpDWaGjF4Iu
	 bD3bK2SCgb7dXdrxtUwa/5RVUN4zFm8VjbcQOTW4NTY5RDRmFxk25n8z5/1jDo8zHjKzV
	 Sqj0i7YtE7vFhLBH47PTnLkW8q5QoBLJBGOgHbS+2fibAw7PoWVlb0ZDRxh+d3mxbQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qt6IY8pf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E74B606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E74B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Qt6IY8pf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461733;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yyohOY7mQq2sKLLH0QWZN8VqtsqeofC90Mxbqm69/Ck=;
	b=Qt6IY8pfUTL+INUFeNglrZjTwxArdDpE0jSP7hVn5CdHdirnK5N7YLWcEdOaP5mtU8iNBA
	ekL58kVRefl5EUaOZMNhbNjarqkrBRhzrAlopYgUFcXg9a9SOgbZwCre3rC4n7IZomqm4h
	PoPOT7lhfUkj/RctGV3th+GYe4eAblc=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-246-Lvj_W4aSOM60T0X6YuMZUw-1; Wed,
 16 Dec 2026 22:55:30 +0000
X-MC-Unique: Lvj_W4aSOM60T0X6YuMZUw-1
X-Mimecast-MFC-AGG-ID: Lvj_W4aSOM60T0X6YuMZUw_1797461729
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A1F251956095
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:29 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id F34531956086
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:28 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 10/17] libsepol: add context resolution from policy values and SIDs
Date: Wed, 16 Dec 2026 23:55:08 +0100
Message-ID: <20261216225515.837661-11-jjanasek@redhat.com>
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

Add sepol_values_to_context_string()/sepol_values_to_context_record()
to build a security context string or sepol_context_t from raw
user/role/type values plus an MLS range string (required on an MLS
policy, absent otherwise), without the caller ever touching
context_struct_t.

Add sepol_policydb_sid_to_context_string()/_record() to resolve an
initial SID to its context in a given sepol_policydb_t, by walking the
policy's initial-SID list. They use no process-global state and,
unlike the kernel and sepol_sid_to_context(), fail for a SID the
policy does not define instead of reporting the unlabeled context.

Both resolve through context_to_string() and context_to_record(), which
check the indexes, the values and the names before formatting since
"libsepol: fail instead of crashing on a missing name in a context". A
test clears, one at a time, a name of each kind that an initial SID's
context uses (user, role, type and, with MLS, a sensitivity and a
category) and checks that both SID-to-context functions fail.

Move the basic Flask types and constants from
<sepol/policydb/flask_types.h> into a new <sepol/flask.h>, which
flask_types.h now re-exports so existing includes keep working. This
lets the public context API be used without including anything from
the policydb/ subdirectory. The policy file magic numbers,
SELINUX_MAGIC and SELINUX_MOD_MAGIC, and the include of <sys/types.h>
stay in flask_types.h, so that <sepol/sepol.h> adds no unprefixed
names.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/context.h              |  48 ++
 libsepol/include/sepol/flask.h                |  31 ++
 libsepol/include/sepol/policydb/flask_types.h |  52 +--
 libsepol/src/context.c                        | 201 +++++++++
 libsepol/tests/libsepol-tests.c               |   2 +
 libsepol/tests/policies/test-iter/iter.conf   |  10 +
 libsepol/tests/test-context-api.c             | 412 ++++++++++++++++++
 libsepol/tests/test-context-api.h             |  10 +
 8 files changed, 720 insertions(+), 46 deletions(-)
 create mode 100644 libsepol/include/sepol/flask.h
 create mode 100644 libsepol/tests/test-context-api.c
 create mode 100644 libsepol/tests/test-context-api.h

diff --git a/libsepol/include/sepol/context.h b/libsepol/include/sepol/context.h
index b0e8701b..c938d8f1 100644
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
@@ -27,6 +29,52 @@ extern int sepol_mls_contains(sepol_handle_t *handle,
 extern int sepol_mls_check(sepol_handle_t *handle,
 			   const sepol_policydb_t *policydb, const char *mls);
 
+/*
+ * Build a security context string from policy-internal symbol values (1-based)
+ * and an MLS range string (same MLS syntax as in full context strings).
+ * When MLS is enabled for the policy, mls_range is required; when it is
+ * disabled, mls_range must be NULL or empty.
+ * *out_len counts the terminating NUL, so it is strlen(*out) + 1.
+ *
+ * The context is checked against the policy as it is, including that the
+ * role may have the type and the user the role and MLS range. On a base or
+ * module policydb role attributes are not expanded, so a role attribute is
+ * accepted as the role, and a context that the kernel policy built from it
+ * accepts can be rejected. Use a kernel policy to check contexts.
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
index 00000000..9010f4c9
--- /dev/null
+++ b/libsepol/include/sepol/flask.h
@@ -0,0 +1,31 @@
+#ifndef _SEPOL_FLASK_H_
+#define _SEPOL_FLASK_H_
+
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
index 4675f36f..5bff0977 100644
--- a/libsepol/include/sepol/policydb/flask_types.h
+++ b/libsepol/include/sepol/policydb/flask_types.h
@@ -9,58 +9,18 @@
 
 /*
  * The basic Flask types and constants.
+ *
+ * This header re-exports the public definitions from <sepol/flask.h>
+ * for backward compatibility, and keeps the policy file magic numbers,
+ * which are not part of the public API.
  */
 
+/* Not needed here, but included before, so existing users keep building. */
 #include <sys/types.h>
-#include <stdint.h>
 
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
+#include <sepol/flask.h>
 
 #define SELINUX_MAGIC 0xf97cff8c
 #define SELINUX_MOD_MAGIC 0xf97cff8d
 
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
-
 #endif
diff --git a/libsepol/src/context.c b/libsepol/src/context.c
index 45448683..a70bff35 100644
--- a/libsepol/src/context.c
+++ b/libsepol/src/context.c
@@ -2,6 +2,7 @@
 #include <string.h>
 #include <errno.h>
 
+#include <sepol/context.h>
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/services.h>
 #include "context_internal.h"
@@ -369,3 +370,203 @@ int sepol_context_check(sepol_handle_t *handle,
 	free(con);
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
+	if (!out || !out_len)
+		return STATUS_ERR;
+
+	*out = NULL;
+	*out_len = 0;
+	if (!policydb)
+		return STATUS_ERR;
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
+	if (!record)
+		return STATUS_ERR;
+
+	*record = NULL;
+	if (!policydb)
+		return STATUS_ERR;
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
+	if (!out || !out_len)
+		return STATUS_ERR;
+
+	*out = NULL;
+	*out_len = 0;
+	if (!policydb)
+		return STATUS_ERR;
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
+	if (!record)
+		return STATUS_ERR;
+
+	*record = NULL;
+	if (!policydb)
+		return STATUS_ERR;
+
+	ctx = policydb_isid_context(handle, &policydb->p, sid);
+	if (!ctx)
+		return STATUS_ERR;
+
+	return context_to_record(handle, &policydb->p, ctx, record);
+}
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 255bca69..6bad18fc 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -37,6 +37,7 @@
 #include "test-mls-cats.h"
 #include "test-names.h"
 #include "test-iter.h"
+#include "test-context-api.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -98,6 +99,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(names);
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
index 00000000..4e78ac9e
--- /dev/null
+++ b/libsepol/tests/test-context-api.c
@@ -0,0 +1,412 @@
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
+#include <sepol/context_record.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/ebitmap.h>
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
+static void check_sid_fails(sepol_security_id_t sid)
+{
+	char *str = NULL;
+	size_t len = 0;
+	sepol_context_t *rec = NULL;
+
+	CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_string(
+				    NULL, policy, sid, &str, &len),
+			    0);
+	CU_ASSERT_PTR_NULL(str);
+	CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_record(NULL, policy,
+								 sid, &rec),
+			    0);
+	CU_ASSERT_PTR_NULL(rec);
+}
+
+/*
+ * A value in range does not guarantee that its name is there: a name slot
+ * that was never filled (a gap in a damaged or partly built index) makes
+ * the lookup fail instead of crashing.
+ */
+static void test_policydb_sid_to_context_missing_name(void)
+{
+	ocontext_t *c = policy->p.ocontexts[OCON_ISID];
+	char **slots[5];
+	size_t i, n = 0;
+	ebitmap_node_t *node;
+	unsigned int bit;
+
+	/* With MLS, use the initial SID whose context has categories. */
+	if (mls) {
+		const sepol_security_id_t sid = find_isid("isid_mls_cat");
+
+		for (; c; c = c->next) {
+			if (c->sid[0] == sid)
+				break;
+		}
+	}
+	CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+	slots[n++] = &policy->p.p_user_val_to_name[c->context[0].user - 1];
+	slots[n++] = &policy->p.p_role_val_to_name[c->context[0].role - 1];
+	slots[n++] = &policy->p.p_type_val_to_name[c->context[0].type - 1];
+	if (mls) {
+		slots[n++] = &policy->p.p_sens_val_to_name
+				      [c->context[0].range.level[0].sens - 1];
+		ebitmap_for_each_positive_bit(&c->context[0].range.level[1].cat,
+					      node, bit) {
+			slots[n++] = &policy->p.p_cat_val_to_name[bit];
+			break;
+		}
+	}
+
+	CU_ASSERT_EQUAL(n, mls ? 5 : 3);
+	for (i = 0; i < n; i++) {
+		char *saved = *slots[i];
+
+		*slots[i] = NULL;
+		check_sid_fails(c->sid[0]);
+		*slots[i] = saved;
+	}
+
+	/* Restored: the context resolves again. */
+	{
+		char *str = NULL;
+		size_t len = 0;
+		sepol_context_t *rec = NULL;
+
+		CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(
+					NULL, policy, c->sid[0], &str, &len),
+				0);
+		free(str);
+		CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_record(
+					NULL, policy, c->sid[0], &rec),
+				0);
+		sepol_context_free(rec);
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
+	if (CU_add_test(suite, "policydb_sid_to_context_missing_name",
+			test_policydb_sid_to_context_missing_name) == NULL)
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

