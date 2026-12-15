Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375005;
	b=GpNgL6EcF/mzllnb18OlhlIQfEEVq+DjbFZ8CiCl1HCyU/eiGrdycjlzIZSy6vbTrNxj
	 IzxfL6OHe8LgWnATDU7uUPKqaPsxKkUNGq90SWzPRmaf6DzAOxyeiLcOWLVKabjFnvOfZ
	 eLTx+3jO2S6tGlnV+95tJ6vLvSrhSmyYKhAuYbpAqyDa4aMmKb3rvUspU8bJQ/mUtPnaM
	 Eta5ybfEREkbThHafMvCymLnDYFUqPKf2JxwHEfGC0NNZbcjjKnAxh+dB9mu09xni1oPq
	 SQ170CG0GsGPdX2FxD+ayK8rtOwhmu49yzjKaHQbQ+5gM2dM66soON0ZrDJ58CnKN8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375005;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=2vWivP3TU0bePPnS6cVe6UgnhJqHaBrB7dcoyaJg2wU=;
	b=VEffoweoMZZQoESBzYSH2rJTQNvd2purbqAA/eLuro99EU8pbpm25Q9nBlSXM7dJLCA1
	 aqiXNrk0IBfdWNCjOW66ye2Uiv4MSEMMIhDSkMCYBe3yBvaQXB5kLPzAVsslT/zJ3y18d
	 oeQOodBqB4fs7RFuyL6qo8ldyLuul8KsJNJZW6pC0uwxS6XpUlD8PwALvg8j8zsTk4Iye
	 FQJKqQbTJvqszJvRi+Y+L9RkiPNdTgCb7A32XtgaoUbCg4oAWr4myx67PV8rcjI/+VdOj
	 +KapaUIezfQfszOmw4L37Ojw7reVSzKzXDNQkRbvmWDKHla8KUizn37Jnc5KC/5p7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YrDfyDOn;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FCA606A327
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FCA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YrDfyDOn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797375004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2vWivP3TU0bePPnS6cVe6UgnhJqHaBrB7dcoyaJg2wU=;
	b=YrDfyDOngcc2lIll45OyQPlBr3MTx5aZusTuK2HYUNcWHicMMtyvaeiDEH6ban0rrkhiHS
	2xEtQ7R91kyj1vylN5tV2G/yBMTmL+GeM6hxLsbI5bgDTEe7SGDfKZfbXoq6+ixYxyvFRN
	XOEulsVez9C0LJzUuwP33vBkf9azitw=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-616-DB6cLa-9Oy-3MnsXNkEKpA-1; Tue,
 15 Dec 2026 22:50:02 +0000
X-MC-Unique: DB6cLa-9Oy-3MnsXNkEKpA-1
X-Mimecast-MFC-AGG-ID: DB6cLa-9Oy-3MnsXNkEKpA_1797375001
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1C35918004FB
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:01 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 715891956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:00 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v5 09/17] libsepol: add public policy constants and policydb property getters
Date: Tue, 15 Dec 2026 23:49:40 +0100
Message-ID: <20261215224949.306324-10-jjanasek@redhat.com>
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

Add sepol/constants.h, which exports the AVTAB_*, OCON_*,
SECURITY_FS_USE_* and related policydb constants under an SEPOL_
namespace, so that a caller can interpret the values the introspection
API returns without pulling in sepol/policydb/*.h.

The internal headers that define the unprefixed names are not changed.
Instead, policydb_public.c has a static_assert() for each of the 79
pairs, so the build fails if a SEPOL_ value ever differs from its
internal counterpart.

Add three getters alongside the opaque-policydb accessors already in
policydb_public.c, each mirroring the sepol_policydb_set_*() next to it:

  sepol_policydb_get_vers()
  sepol_policydb_get_handle_unknown()
  sepol_policydb_get_target_platform()

Document in sepol/policydb.h the two conventions that hold across the
whole introspection API: the shape and end-of-iteration contract shared
by every sepol_*_iter_next(), including the rule that a policydb must
not be mutated while an iterator over it is live; and how the API
reports a policydb that has been created but never loaded or expanded
(uniformly as an empty symbol space, so that a caller is never told a
symbol exists and then unable to retrieve it).

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/constants.h | 55 +++++++++++++++++
 libsepol/include/sepol/policydb.h  | 95 ++++++++++++++++++++++++++++++
 libsepol/src/policydb_public.c     | 52 ++++++++++++++++
 3 files changed, 202 insertions(+)
 create mode 100644 libsepol/include/sepol/constants.h

diff --git a/libsepol/include/sepol/constants.h b/libsepol/include/sepol/constants.h
new file mode 100644
index 00000000..aac6a43a
--- /dev/null
+++ b/libsepol/include/sepol/constants.h
@@ -0,0 +1,55 @@
+#ifndef _SEPOL_CONSTANTS_H_
+#define _SEPOL_CONSTANTS_H_
+
+/*
+ * Policy interpretation constants for public API consumers (e.g. SETools)
+ * that need stable numeric tokens without pulling in full policydb, avtab,
+ * or service API headers.
+ *
+ * Each SEPOL_X has the value of the internal X (AVTAB_*, OCON_*, ...)
+ * from the sepol/policydb/ headers, which are unchanged; the build fails
+ * if the two ever differ (see src/policydb_public.c).
+ */
+
+#include <stdint.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+#define SEPOL_AVTAB_ALLOWED 0x0001
+#define SEPOL_AVTAB_AUDITALLOW 0x0002
+#define SEPOL_AVTAB_AUDITDENY 0x0004
+#define SEPOL_AVTAB_NEVERALLOW 0x0080
+#define SEPOL_AVTAB_AV \
+	(SEPOL_AVTAB_ALLOWED | SEPOL_AVTAB_AUDITALLOW | SEPOL_AVTAB_AUDITDENY)
+#define SEPOL_AVTAB_TRANSITION 0x0010
+#define SEPOL_AVTAB_MEMBER 0x0020
+#define SEPOL_AVTAB_CHANGE 0x0040
+#define SEPOL_AVTAB_TYPE \
+	(SEPOL_AVTAB_TRANSITION | SEPOL_AVTAB_MEMBER | SEPOL_AVTAB_CHANGE)
+#define SEPOL_AVTAB_XPERMS_ALLOWED 0x0100
+#define SEPOL_AVTAB_XPERMS_AUDITALLOW 0x0200
+#define SEPOL_AVTAB_XPERMS_DONTAUDIT 0x0400
+#define SEPOL_AVTAB_XPERMS_NEVERALLOW 0x0800
+#define SEPOL_AVTAB_XPERMS                                            \
+	(SEPOL_AVTAB_XPERMS_ALLOWED | SEPOL_AVTAB_XPERMS_AUDITALLOW | \
+	 SEPOL_AVTAB_XPERMS_DONTAUDIT)
+
+#define SEPOL_AVTAB_XPERMS_IOCTLFUNCTION 0x01
+#define SEPOL_AVTAB_XPERMS_IOCTLDRIVER 0x02
+#define SEPOL_AVTAB_XPERMS_NLMSG 0x03
+
+#define SEPOL_SECURITY_FS_USE_XATTR 1
+#define SEPOL_SECURITY_FS_USE_TRANS 2
+#define SEPOL_SECURITY_FS_USE_TASK 3
+#define SEPOL_SECURITY_FS_USE_GENFS 4
+#define SEPOL_SECURITY_FS_USE_NONE 5
+
+#define SEPOL_EXTENDED_PERMS_LEN 8
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _SEPOL_CONSTANTS_H_ */
diff --git a/libsepol/include/sepol/policydb.h b/libsepol/include/sepol/policydb.h
index 98357ee4..5140aaa3 100644
--- a/libsepol/include/sepol/policydb.h
+++ b/libsepol/include/sepol/policydb.h
@@ -56,6 +56,72 @@ extern void sepol_policy_file_set_handle(sepol_policy_file_t *pf,
 
 /* Policydb public interfaces. */
 
+/*
+ * Iterator conventions
+ * --------------------
+ * Every sepol_*_iter_next() in this library has the same shape and the
+ * same end-of-iteration contract:
+ *
+ *   int sepol_FOO_iter_next(sepol_handle_t *handle, sepol_FOO_iter_t *iter,
+ *                           <out params...>, int *has_next);
+ *
+ * On success it returns SEPOL_OK and sets *has_next to 1 when an entry was
+ * produced, or 0 when the iterator is exhausted; on error it returns
+ * non-zero. has_next is mandatory - passing NULL is an error - because for
+ * iterators whose outputs are all scalars no output value can serve as a
+ * sentinel (0 is a legitimate value for, e.g., a Xen pirq, ioport or PCI
+ * device).
+ *
+ * Where the first output is a pointer, it is additionally set to NULL on
+ * exhaustion, so `while (next(...), has_next)` and `while (item != NULL)`
+ * are both valid. New code should test has_next, since that is the one
+ * form which works for every iterator.
+ *
+ * sepol_*_iter_get_count() is an O(1) snapshot taken at _create() time and
+ * is not refreshed if the policydb is mutated afterwards.
+ *
+ * The policydb must not be mutated while an iterator over it is live.
+ * Adding or removing symbols invalidates any open iterator: the
+ * hashtab-backed ones (classes, types, commons, categories,
+ * sensitivities, filename and range transitions) hold a cursor into the
+ * table, so a rehash or a removal leaves them pointing at freed memory,
+ * while the value-indexed ones would silently skip or repeat entries.
+ * The AV rule iterator is in the same class: it holds a bucket index
+ * and node pointer into te_avtab, so inserting a rule can rehash the
+ * table under it. The same applies to the conditional iterators, which
+ * walk the per-condition rule lists. Finish iterating, or re-create the
+ * iterator after the change.
+ */
+
+/*
+ * Introspecting a policydb that has not been populated
+ * ----------------------------------------------------
+ * The introspection APIs in this library (roles.h, types.h, users.h,
+ * classes.h, booleans.h, common_perm.h, mls_iter.h, context.h, ...) read a
+ * policydb's reverse-lookup indexes, which are built when a policy is read
+ * with sepol_policydb_read() or produced by expanding a module. A policydb
+ * that has only been through sepol_policydb_create() has no such indexes.
+ *
+ * All of those APIs report such a policydb as an empty symbol space:
+ * *_count() yields 0, *_exists() yields 0, *_iter_create() yields an empty
+ * iterator, *_query() and *_query_by_value() yield NULL with
+ * SEPOL_OK, and *_value_to_name() fails. This holds even where the
+ * underlying symbol table is not strictly empty - object_r is declared by
+ * sepol_policydb_create() - so that a caller is never told a symbol exists,
+ * or given a non-zero count for it, and then unable to retrieve it.
+ *
+ * Load or expand a policy first if you expect results.
+ */
+
+/*
+ * Required symbols
+ * ----------------
+ * On a base or module policydb, the count, exists, query and iterate
+ * functions also report symbols that the policy only requires (in a
+ * require block) without declaring them, and do not tell them apart from
+ * declared ones. A kernel policydb has only declared symbols.
+ */
+
 /* Create and free memory associated with a policydb. */
 extern int sepol_policydb_create(sepol_policydb_t **p);
 extern void sepol_policydb_free(sepol_policydb_t *p);
@@ -87,6 +153,15 @@ extern int sepol_policydb_set_typevers(sepol_policydb_t *p, unsigned int type);
  */
 extern int sepol_policydb_set_vers(sepol_policydb_t *p, unsigned int vers);
 
+/*
+ * Get the policy version.
+ *
+ * `p` must not be NULL: the value returned for a NULL policydb is 0.
+ * Unlike the getters below, 0 is not a valid policy version, so it can
+ * be used to detect the error.
+ */
+extern unsigned int sepol_policydb_get_vers(const sepol_policydb_t *p);
+
 /* Set how to handle unknown class/perms. */
 #define SEPOL_DENY_UNKNOWN 0
 #define SEPOL_REJECT_UNKNOWN 2
@@ -94,12 +169,32 @@ extern int sepol_policydb_set_vers(sepol_policydb_t *p, unsigned int vers);
 extern int sepol_policydb_set_handle_unknown(sepol_policydb_t *p,
 					     unsigned int handle_unknown);
 
+/*
+ * Get how to handle unknown class/perms.
+ *
+ * `p` must not be NULL: the value returned for a NULL policydb is
+ * SEPOL_DENY_UNKNOWN, which is indistinguishable from a real policy
+ * that denies unknown classes and permissions, so it cannot be used to
+ * detect the error.
+ */
+extern unsigned int
+sepol_policydb_get_handle_unknown(const sepol_policydb_t *p);
+
 /* Set the target platform */
 #define SEPOL_TARGET_SELINUX 0
 #define SEPOL_TARGET_XEN 1
 extern int sepol_policydb_set_target_platform(sepol_policydb_t *p,
 					      int target_platform);
 
+/*
+ * Get the target platform.
+ *
+ * `p` must not be NULL: the value returned for a NULL policydb is
+ * SEPOL_TARGET_SELINUX, which is indistinguishable from a real SELinux
+ * policy, so it cannot be used to detect the error.
+ */
+extern int sepol_policydb_get_target_platform(const sepol_policydb_t *p);
+
 /*
  * Optimize the policy by removing redundant rules.
  */
diff --git a/libsepol/src/policydb_public.c b/libsepol/src/policydb_public.c
index e45e1a70..555e390f 100644
--- a/libsepol/src/policydb_public.c
+++ b/libsepol/src/policydb_public.c
@@ -1,9 +1,46 @@
+#include <assert.h>
 #include <stdlib.h>
 
 #include "debug.h"
+#include <sepol/constants.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
 #include <sepol/policydb/policydb.h>
+#include <sepol/policydb/services.h>
 #include "policydb_internal.h"
 
+/*
+ * <sepol/constants.h> repeats the values of these internal macros under a
+ * SEPOL_ prefix, so that API users need no internal header. Keep the two
+ * in step.
+ */
+#define SEPOL_SAME_AS(name) \
+	static_assert(SEPOL_##name == (name), "SEPOL_" #name " != " #name)
+SEPOL_SAME_AS(AVTAB_ALLOWED);
+SEPOL_SAME_AS(AVTAB_AUDITALLOW);
+SEPOL_SAME_AS(AVTAB_AUDITDENY);
+SEPOL_SAME_AS(AVTAB_AV);
+SEPOL_SAME_AS(AVTAB_CHANGE);
+SEPOL_SAME_AS(AVTAB_MEMBER);
+SEPOL_SAME_AS(AVTAB_NEVERALLOW);
+SEPOL_SAME_AS(AVTAB_TRANSITION);
+SEPOL_SAME_AS(AVTAB_TYPE);
+SEPOL_SAME_AS(AVTAB_XPERMS);
+SEPOL_SAME_AS(AVTAB_XPERMS_ALLOWED);
+SEPOL_SAME_AS(AVTAB_XPERMS_AUDITALLOW);
+SEPOL_SAME_AS(AVTAB_XPERMS_DONTAUDIT);
+SEPOL_SAME_AS(AVTAB_XPERMS_IOCTLDRIVER);
+SEPOL_SAME_AS(AVTAB_XPERMS_IOCTLFUNCTION);
+SEPOL_SAME_AS(AVTAB_XPERMS_NEVERALLOW);
+SEPOL_SAME_AS(AVTAB_XPERMS_NLMSG);
+SEPOL_SAME_AS(EXTENDED_PERMS_LEN);
+SEPOL_SAME_AS(SECURITY_FS_USE_GENFS);
+SEPOL_SAME_AS(SECURITY_FS_USE_NONE);
+SEPOL_SAME_AS(SECURITY_FS_USE_TASK);
+SEPOL_SAME_AS(SECURITY_FS_USE_TRANS);
+SEPOL_SAME_AS(SECURITY_FS_USE_XATTR);
+#undef SEPOL_SAME_AS
+
 /* Policy file interfaces. */
 
 int sepol_policy_file_create(sepol_policy_file_t **pf)
@@ -130,6 +167,11 @@ int sepol_policydb_set_vers(sepol_policydb_t *sp, unsigned int vers)
 	return 0;
 }
 
+unsigned int sepol_policydb_get_vers(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.policyvers : 0;
+}
+
 int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
 				      unsigned int handle_unknown)
 {
@@ -148,6 +190,11 @@ int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
 	return 0;
 }
 
+unsigned int sepol_policydb_get_handle_unknown(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.handle_unknown : 0;
+}
+
 int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
 				       int target_platform)
 {
@@ -165,6 +212,11 @@ int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
 	return 0;
 }
 
+int sepol_policydb_get_target_platform(const sepol_policydb_t *sp)
+{
+	return sp ? sp->p.target_platform : SEPOL_TARGET_SELINUX;
+}
+
 int sepol_policydb_optimize(sepol_policydb_t *p)
 {
 	return policydb_optimize(&p->p);
-- 
2.56.1

