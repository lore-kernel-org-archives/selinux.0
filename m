Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325562;
	b=TMjJqaqxlTOid2/qFusKEhxMEyN+P6g2ICGh/F4o4lWBmTV6a0VwKNen05vzHQw+nspm
	 ESxZ+FMUTL7jIzI5+vRiXATlUldPLofsPFE3fQqHuikytKdXn6vPmJq9eUUbPleVHFsBF
	 9j67ui1sgHiwfLIY7uj0s1FFlVLbibm9umFY8qT2JAxoGG8u02IHOFRTcsbmYHkifvauu
	 VEWo4Pn/uaTeUqj1LzeBxJ/AawDrsAfUXJJJa9qwkEEa6gI0ar0C/2ULhdqI8ZI73vb3M
	 U5Vr8ezN0gWxGT8WzImpNtfT2RDup8QkZj4VnMN9qHjNrvEGF8MS9hJsyZS19ebqxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325562;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=558wcA25H9IS3iy0gJbPCOOyHeJttbfATV9ymCPjknk=;
	b=XykaI2YIHdolm3TorNKvbT5c1LPaXn1QhrbKxUw6BgqzD0B2Z/vJJzIBRghpZQQR9rPt
	 JbNji9a2xfNCzI2KGMDIAaeEZyDJT3ol/XPegCB2GRjmdnwJjoLvVXxQUIsPlVOAzhXSR
	 oZRLXzKuwe2JTAIpUbba4NY+/koW8xhRXYjWnXsAHs0nJ+AOXrXc2CIVFluxUBX8paG31
	 +BHikvkupaz55mHe6NRkR2jjbK91czCbjhwT8ClW8SYi4m5A2YEsiZQiCeCjIKLiYPnyQ
	 oX+CxJjAgPd8YJtGhh2WjAHs4YkTUfkajBPvetHDt3I6O0gfmZ++dl5KZ5lCJoragFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AoHlSBr+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50F6606A329
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D50F6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AoHlSBr+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797325560;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=558wcA25H9IS3iy0gJbPCOOyHeJttbfATV9ymCPjknk=;
	b=AoHlSBr+84sjLuy/EOiCLOV3T4paJ+R2lbmsouKeCxiKxKFfbgt7QGVxVXInQeiaKpV+Yd
	oxyPkWQVu9HG0FzUtzmoexU1GycO4rFV03u9aDbwSAKbcVlGQ9SBzS3Xm/BB6AVLIcDbhX
	4kBR839aizo6sLXYXkOUloSrDnUyiv4=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-600-YB-d23maPI2UbhK0V8b6iA-1; Tue,
 15 Dec 2026 09:05:58 +0000
X-MC-Unique: YB-d23maPI2UbhK0V8b6iA-1
X-Mimecast-MFC-AGG-ID: YB-d23maPI2UbhK0V8b6iA_1797325557
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CFAA119541AF
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:57 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.tpbc.com (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 258371956086
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 09:05:56 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v4 09/17] libsepol: add public policy constants and policydb property getters
Date: Tue, 15 Dec 2026 10:05:36 +0100
Message-ID: <20261215090544.173864-10-jjanasek@redhat.com>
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

Harden sepol_policydb_mls_enabled() and sepol_policydb_compat_net()
against a NULL policydb to match the rest of the API.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/constants.h | 115 +++++++++++++++++++++++++++++
 libsepol/include/sepol/policydb.h  |  96 +++++++++++++++++++++++-
 libsepol/src/policydb_public.c     | 112 ++++++++++++++++++++++++++++
 3 files changed, 322 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/include/sepol/constants.h

diff --git a/libsepol/include/sepol/constants.h b/libsepol/include/sepol/constants.h
new file mode 100644
index 00000000..e92fc3de
--- /dev/null
+++ b/libsepol/include/sepol/constants.h
@@ -0,0 +1,115 @@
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
+#define SEPOL_AVTAB_ENABLED_OLD 0x80000000
+#define SEPOL_AVTAB_ENABLED 0x8000
+
+#define SEPOL_AVTAB_XPERMS_IOCTLFUNCTION 0x01
+#define SEPOL_AVTAB_XPERMS_IOCTLDRIVER 0x02
+#define SEPOL_AVTAB_XPERMS_NLMSG 0x03
+
+#define SEPOL_AVRULE_ALLOWED SEPOL_AVTAB_ALLOWED
+#define SEPOL_AVRULE_AUDITALLOW SEPOL_AVTAB_AUDITALLOW
+#define SEPOL_AVRULE_AUDITDENY SEPOL_AVTAB_AUDITDENY
+#define SEPOL_AVRULE_DONTAUDIT 0x0008
+#define SEPOL_AVRULE_NEVERALLOW SEPOL_AVTAB_NEVERALLOW
+#define SEPOL_AVRULE_AV                                    \
+	(SEPOL_AVRULE_ALLOWED | SEPOL_AVRULE_AUDITALLOW |  \
+	 SEPOL_AVRULE_AUDITDENY | SEPOL_AVRULE_DONTAUDIT | \
+	 SEPOL_AVRULE_NEVERALLOW)
+#define SEPOL_AVRULE_TRANSITION SEPOL_AVTAB_TRANSITION
+#define SEPOL_AVRULE_MEMBER SEPOL_AVTAB_MEMBER
+#define SEPOL_AVRULE_CHANGE SEPOL_AVTAB_CHANGE
+#define SEPOL_AVRULE_TYPE \
+	(SEPOL_AVRULE_TRANSITION | SEPOL_AVRULE_MEMBER | SEPOL_AVRULE_CHANGE)
+#define SEPOL_AVRULE_XPERMS_ALLOWED SEPOL_AVTAB_XPERMS_ALLOWED
+#define SEPOL_AVRULE_XPERMS_AUDITALLOW SEPOL_AVTAB_XPERMS_AUDITALLOW
+#define SEPOL_AVRULE_XPERMS_DONTAUDIT SEPOL_AVTAB_XPERMS_DONTAUDIT
+#define SEPOL_AVRULE_XPERMS_NEVERALLOW SEPOL_AVTAB_XPERMS_NEVERALLOW
+#define SEPOL_AVRULE_XPERMS                                             \
+	(SEPOL_AVRULE_XPERMS_ALLOWED | SEPOL_AVRULE_XPERMS_AUDITALLOW | \
+	 SEPOL_AVRULE_XPERMS_DONTAUDIT | SEPOL_AVRULE_XPERMS_NEVERALLOW)
+#define SEPOL_AVRULE_XPERMS_IOCTLFUNCTION SEPOL_AVTAB_XPERMS_IOCTLFUNCTION
+#define SEPOL_AVRULE_XPERMS_IOCTLDRIVER SEPOL_AVTAB_XPERMS_IOCTLDRIVER
+#define SEPOL_AVRULE_XPERMS_NLMSG SEPOL_AVTAB_XPERMS_NLMSG
+
+#define SEPOL_RULE_SELF (1U << 0)
+#define SEPOL_RULE_NOTSELF (1U << 1)
+
+#define SEPOL_SECURITY_FS_USE_XATTR 1
+#define SEPOL_SECURITY_FS_USE_TRANS 2
+#define SEPOL_SECURITY_FS_USE_TASK 3
+#define SEPOL_SECURITY_FS_USE_GENFS 4
+#define SEPOL_SECURITY_FS_USE_NONE 5
+
+#define SEPOL_SYM_COMMONS 0
+#define SEPOL_SYM_CLASSES 1
+#define SEPOL_SYM_ROLES 2
+#define SEPOL_SYM_TYPES 3
+#define SEPOL_SYM_USERS 4
+#define SEPOL_SYM_BOOLS 5
+#define SEPOL_SYM_LEVELS 6
+#define SEPOL_SYM_CATS 7
+#define SEPOL_SYM_NUM 8
+
+#define SEPOL_OCON_ISID 0
+#define SEPOL_OCON_FS 1
+#define SEPOL_OCON_PORT 2
+#define SEPOL_OCON_NETIF 3
+#define SEPOL_OCON_NODE 4
+#define SEPOL_OCON_FSUSE 5
+#define SEPOL_OCON_NODE6 6
+#define SEPOL_OCON_IBPKEY 7
+#define SEPOL_OCON_IBENDPORT 8
+#define SEPOL_OCON_XEN_ISID 0
+#define SEPOL_OCON_XEN_PIRQ 1
+#define SEPOL_OCON_XEN_IOPORT 2
+#define SEPOL_OCON_XEN_IOMEM 3
+#define SEPOL_OCON_XEN_PCIDEVICE 4
+#define SEPOL_OCON_XEN_DEVICETREE 5
+#define SEPOL_OCON_NUM 9
+
+#define SEPOL_EXTENDED_PERMS_LEN 8
+#define SEPOL_MAX_AVTAB_HASH_BITS 20
+#define SEPOL_MAX_AVTAB_HASH_BUCKETS (1 << SEPOL_MAX_AVTAB_HASH_BITS)
+#define SEPOL_MAX_AVTAB_SIZE (SEPOL_MAX_AVTAB_HASH_BUCKETS << 1)
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* _SEPOL_CONSTANTS_H_ */
diff --git a/libsepol/include/sepol/policydb.h b/libsepol/include/sepol/policydb.h
index 98357ee4..2063256d 100644
--- a/libsepol/include/sepol/policydb.h
+++ b/libsepol/include/sepol/policydb.h
@@ -56,6 +56,63 @@ extern void sepol_policy_file_set_handle(sepol_policy_file_t *pf,
 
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
 /* Create and free memory associated with a policydb. */
 extern int sepol_policydb_create(sepol_policydb_t **p);
 extern void sepol_policydb_free(sepol_policydb_t *p);
@@ -87,6 +144,15 @@ extern int sepol_policydb_set_typevers(sepol_policydb_t *p, unsigned int type);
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
@@ -94,12 +160,32 @@ extern int sepol_policydb_set_vers(sepol_policydb_t *p, unsigned int vers);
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
@@ -137,14 +223,22 @@ extern int sepol_policydb_from_image(sepol_handle_t *handle, void *data,
 extern int sepol_policydb_to_image(sepol_handle_t *handle, sepol_policydb_t *p,
 				   void **newdata, size_t *newlen);
 
-/* 
+/*
  * Check whether the policydb has MLS enabled.
+ *
+ * `p` must not be NULL: the value returned for a NULL policydb is 0,
+ * which is indistinguishable from a real policy without MLS, so it
+ * cannot be used to detect the error.
  */
 extern int sepol_policydb_mls_enabled(const sepol_policydb_t *p);
 
 /*
  * Check whether the compatibility mode for SELinux network
  * checks should be enabled when using this policy.
+ *
+ * `p` must not be NULL: the value returned for a NULL policydb is 0,
+ * which is indistinguishable from a real policy that defines the
+ * "packet" class, so it cannot be used to detect the error.
  */
 extern int sepol_policydb_compat_net(const sepol_policydb_t *p);
 
diff --git a/libsepol/src/policydb_public.c b/libsepol/src/policydb_public.c
index e45e1a70..a596df98 100644
--- a/libsepol/src/policydb_public.c
+++ b/libsepol/src/policydb_public.c
@@ -1,9 +1,102 @@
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
+SEPOL_SAME_AS(ALLOW_UNKNOWN);
+SEPOL_SAME_AS(AVRULE_ALLOWED);
+SEPOL_SAME_AS(AVRULE_AUDITALLOW);
+SEPOL_SAME_AS(AVRULE_AUDITDENY);
+SEPOL_SAME_AS(AVRULE_AV);
+SEPOL_SAME_AS(AVRULE_CHANGE);
+SEPOL_SAME_AS(AVRULE_DONTAUDIT);
+SEPOL_SAME_AS(AVRULE_MEMBER);
+SEPOL_SAME_AS(AVRULE_NEVERALLOW);
+SEPOL_SAME_AS(AVRULE_TRANSITION);
+SEPOL_SAME_AS(AVRULE_TYPE);
+SEPOL_SAME_AS(AVRULE_XPERMS);
+SEPOL_SAME_AS(AVRULE_XPERMS_ALLOWED);
+SEPOL_SAME_AS(AVRULE_XPERMS_AUDITALLOW);
+SEPOL_SAME_AS(AVRULE_XPERMS_DONTAUDIT);
+SEPOL_SAME_AS(AVRULE_XPERMS_IOCTLDRIVER);
+SEPOL_SAME_AS(AVRULE_XPERMS_IOCTLFUNCTION);
+SEPOL_SAME_AS(AVRULE_XPERMS_NEVERALLOW);
+SEPOL_SAME_AS(AVRULE_XPERMS_NLMSG);
+SEPOL_SAME_AS(AVTAB_ALLOWED);
+SEPOL_SAME_AS(AVTAB_AUDITALLOW);
+SEPOL_SAME_AS(AVTAB_AUDITDENY);
+SEPOL_SAME_AS(AVTAB_AV);
+SEPOL_SAME_AS(AVTAB_CHANGE);
+SEPOL_SAME_AS(AVTAB_ENABLED);
+SEPOL_SAME_AS(AVTAB_ENABLED_OLD);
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
+SEPOL_SAME_AS(DENY_UNKNOWN);
+SEPOL_SAME_AS(EXTENDED_PERMS_LEN);
+SEPOL_SAME_AS(MAX_AVTAB_HASH_BITS);
+SEPOL_SAME_AS(MAX_AVTAB_HASH_BUCKETS);
+SEPOL_SAME_AS(MAX_AVTAB_SIZE);
+SEPOL_SAME_AS(OCON_FS);
+SEPOL_SAME_AS(OCON_FSUSE);
+SEPOL_SAME_AS(OCON_IBENDPORT);
+SEPOL_SAME_AS(OCON_IBPKEY);
+SEPOL_SAME_AS(OCON_ISID);
+SEPOL_SAME_AS(OCON_NETIF);
+SEPOL_SAME_AS(OCON_NODE);
+SEPOL_SAME_AS(OCON_NODE6);
+SEPOL_SAME_AS(OCON_NUM);
+SEPOL_SAME_AS(OCON_PORT);
+SEPOL_SAME_AS(OCON_XEN_DEVICETREE);
+SEPOL_SAME_AS(OCON_XEN_IOMEM);
+SEPOL_SAME_AS(OCON_XEN_IOPORT);
+SEPOL_SAME_AS(OCON_XEN_ISID);
+SEPOL_SAME_AS(OCON_XEN_PCIDEVICE);
+SEPOL_SAME_AS(OCON_XEN_PIRQ);
+SEPOL_SAME_AS(POLICY_BASE);
+SEPOL_SAME_AS(POLICY_KERN);
+SEPOL_SAME_AS(POLICY_MOD);
+SEPOL_SAME_AS(REJECT_UNKNOWN);
+SEPOL_SAME_AS(RULE_NOTSELF);
+SEPOL_SAME_AS(RULE_SELF);
+SEPOL_SAME_AS(SECURITY_FS_USE_GENFS);
+SEPOL_SAME_AS(SECURITY_FS_USE_NONE);
+SEPOL_SAME_AS(SECURITY_FS_USE_TASK);
+SEPOL_SAME_AS(SECURITY_FS_USE_TRANS);
+SEPOL_SAME_AS(SECURITY_FS_USE_XATTR);
+SEPOL_SAME_AS(SYM_BOOLS);
+SEPOL_SAME_AS(SYM_CATS);
+SEPOL_SAME_AS(SYM_CLASSES);
+SEPOL_SAME_AS(SYM_COMMONS);
+SEPOL_SAME_AS(SYM_LEVELS);
+SEPOL_SAME_AS(SYM_NUM);
+SEPOL_SAME_AS(SYM_ROLES);
+SEPOL_SAME_AS(SYM_TYPES);
+SEPOL_SAME_AS(SYM_USERS);
+#undef SEPOL_SAME_AS
+
 /* Policy file interfaces. */
 
 int sepol_policy_file_create(sepol_policy_file_t **pf)
@@ -130,6 +223,11 @@ int sepol_policydb_set_vers(sepol_policydb_t *sp, unsigned int vers)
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
@@ -148,6 +246,11 @@ int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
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
@@ -165,6 +268,11 @@ int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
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
@@ -194,6 +302,8 @@ int sepol_policydb_to_image(sepol_handle_t *handle, sepol_policydb_t *p,
 
 int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
 {
+	if (!p)
+		return 0;
 	return p->p.mls;
 }
 
@@ -204,6 +314,8 @@ int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
 #define PACKET_CLASS_NAME "packet"
 int sepol_policydb_compat_net(const sepol_policydb_t *p)
 {
+	if (!p)
+		return 0;
 	return (hashtab_search(p->p.p_classes.table, PACKET_CLASS_NAME) ==
 		NULL);
 }
-- 
2.56.1

