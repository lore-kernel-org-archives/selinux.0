Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997096;
	b=GLqvp2IKcgqmh8TsuuKfdSTVbqEl9fNdemeYqrMp5dcUR7df0ANviSXJm7lnkLWG650c
	 j0MT8wlEMdT7wEsHc1drcD0a+ohJ+ANyBSqhAyg3S9NBde2qDjG6eOJzp3cCbFFfedBMx
	 B5AlkBDGMLVnIHwAXNxFFXhQtbclA1GaSqTbgIjiCBpB98tjO+jsPw3c8VEaDD0lNIyx7
	 CEGTaP48+L+kz8MiUmVlbx8MR86AW4yeY0vsDjFoHFl0rlXX7I494ECvc8c9mW94uH6WH
	 urcicO/yTNWib+KynDiqavFvAMD5XSyTwQtrNubwTLeEe4w4ObkPFSyn43yRO/smAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997096;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=43pwbBgN9B94BDtiXHXzBUJD1yBkzuoHI2xo279ZU2A=;
	b=SmezSvPIysEzNVrgyUsxkn0isAyABsmqZ8Bl2GkvJRUNJ+tWmhs8T3q0ASEW8ylTHnKe
	 7RpzuwWtuxJrzyRXjgHmGKKzl2iBV/XuDC/I9t+nk41EpDRqJG/H4KneEgUR/S47b411S
	 jJnZjrc2yx9ZNZ3ENAUFEeXKbHEAzRBBPCb2rrH7LbqLE4gaA1NsTZ20srksUkBY29h4N
	 9hSLg6HX9KuOd1muvEIlOo4xWs4KpFDwXlgs68Lz/sgbhdNRvC/U+/qq7w2wtNIlfnoWU
	 nSRZh+EljPzjYsqsgT9b0fdymiGAryYIJpr+BHQtCx5euq+bC/wzpjPq7WcvuL/nm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UBjpGgMM;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F66D606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F66D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UBjpGgMM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997095;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=43pwbBgN9B94BDtiXHXzBUJD1yBkzuoHI2xo279ZU2A=;
	b=UBjpGgMMfa9Q8FrTNGxcDd22QLHe20izDhmntAK64QNk2uwFMDERm914Kf9+FVxWTTesKA
	o/ArWOIfVRWQdOZIs0b45t7dGDzj04bwV4xu4M0IAyliN8LiPIGQEhCpsP/NYZNMnwQVhP
	4uzSdUbsX1YLBxQtfkihOQIKQVRwBnU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-196-xSMx6QPEOjGVsNb5XRQjbQ-1; Fri,
 11 Dec 2026 13:51:31 +0000
X-MC-Unique: xSMx6QPEOjGVsNb5XRQjbQ-1
X-Mimecast-MFC-AGG-ID: xSMx6QPEOjGVsNb5XRQjbQ_1796997090
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 98288195609E
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:30 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B5D18180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:29 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 09/17] libsepol: add public policy constants and policydb property getters
Date: Fri, 11 Dec 2026 14:50:57 +0100
Message-ID: <20261211135105.905254-10-jjanasek@redhat.com>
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

Add sepol/constants.h, which exports the AVTAB_*, OCON_*,
SECURITY_FS_USE_* and related policydb constants under an SEPOL_
namespace, so that a caller can interpret the values the introspection
API returns without pulling in sepol/policydb/*.h. The internal headers
keep their unprefixed names, now defined as aliases of the new SEPOL_
ones and each wrapped in its own #ifndef, so a translation unit that
includes both the public and the internal header does not hit a
redefinition error.

Three of those macros are deliberately left unguarded:
EXTENDED_PERMS_LEN, SYM_NUM and OCON_NUM. Unlike the rest they are not
semantic constants - they size arrays embedded by value in
av_extended_perms_t, avrule_decl_t and policydb_t. Those structs cross
the library boundary by value (checkpolicy declares a policydb_t and
passes its address into libsepol), so letting a caller's pre-existing
definition win would give that translation unit a differently sized
struct than the library was built with, and the mismatch would corrupt
memory with no diagnostic. They are instead guarded by an explicit #error
on a conflicting value (a plain redefinition with a different value is
only a warning, and silent under -w), followed by #undef/#define so a
consumer who spelled the same value differently still builds. The
reasoning is recorded next to each one.

Add three getters alongside the opaque-policydb accessors already in
policydb_public.c, each mirroring the sepol_policydb_set_*() next to it:

  sepol_policydb_get_vers()
  sepol_policydb_get_handle_unknown()
  sepol_policydb_get_target_platform()

Declare sepol_sid_to_context_record() in sepol/policydb/services.h.
Only the declaration lands here, next to the SECURITY_FS_USE_* aliases
this patch adds to the same header; the implementation and its tests
come with the context-resolution patch later in the series, which is
also where sepol/context.h cross-references it.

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
 libsepol/include/sepol/constants.h         | 119 ++++++++++
 libsepol/include/sepol/policydb.h          |  96 +++++++-
 libsepol/include/sepol/policydb/avtab.h    | 110 ++++++---
 libsepol/include/sepol/policydb/policydb.h | 261 ++++++++++++++++-----
 libsepol/include/sepol/policydb/services.h |  33 ++-
 libsepol/src/policydb_public.c             |  20 ++
 6 files changed, 543 insertions(+), 96 deletions(-)
 create mode 100644 libsepol/include/sepol/constants.h

diff --git a/libsepol/include/sepol/constants.h b/libsepol/include/sepol/constants.h
new file mode 100644
index 00000000..a9dbd02f
--- /dev/null
+++ b/libsepol/include/sepol/constants.h
@@ -0,0 +1,119 @@
+#ifndef _SEPOL_CONSTANTS_H_
+#define _SEPOL_CONSTANTS_H_
+
+/*
+ * Policy interpretation constants for public API consumers (e.g. SETools)
+ * that need stable numeric tokens without pulling in full policydb, avtab,
+ * or service API headers.
+ *
+ * Values match the kernel / policy binary format and must stay in sync
+ * with libsepol's internal policy representation.
+ *
+ * This header exports only the SEPOL_-prefixed names. Unprefixed
+ * compatibility spellings (AVTAB_*, OCON_*, ...) live in the
+ * sepol/policydb/ headers for code that already includes those
+ * internal headers.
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
 
diff --git a/libsepol/include/sepol/policydb/avtab.h b/libsepol/include/sepol/policydb/avtab.h
index 83e1033f..df76ca87 100644
--- a/libsepol/include/sepol/policydb/avtab.h
+++ b/libsepol/include/sepol/policydb/avtab.h
@@ -43,40 +43,98 @@
 #include <sys/types.h>
 #include <stdint.h>
 
+#include <sepol/constants.h>
+
 #ifdef __cplusplus
 extern "C" {
 #endif
 
+/*
+ * Unprefixed aliases for internal / legacy callers of this header.
+ * Per-macro #ifndef guards keep a pre-existing definition from being
+ * redefined when both this header and an older include path are used
+ * together.
+ */
+#ifndef AVTAB_ALLOWED
+#define AVTAB_ALLOWED SEPOL_AVTAB_ALLOWED
+#endif
+#ifndef AVTAB_AUDITALLOW
+#define AVTAB_AUDITALLOW SEPOL_AVTAB_AUDITALLOW
+#endif
+#ifndef AVTAB_AUDITDENY
+#define AVTAB_AUDITDENY SEPOL_AVTAB_AUDITDENY
+#endif
+#ifndef AVTAB_NEVERALLOW
+#define AVTAB_NEVERALLOW SEPOL_AVTAB_NEVERALLOW
+#endif
+#ifndef AVTAB_AV
+#define AVTAB_AV SEPOL_AVTAB_AV
+#endif
+#ifndef AVTAB_TRANSITION
+#define AVTAB_TRANSITION SEPOL_AVTAB_TRANSITION
+#endif
+#ifndef AVTAB_MEMBER
+#define AVTAB_MEMBER SEPOL_AVTAB_MEMBER
+#endif
+#ifndef AVTAB_CHANGE
+#define AVTAB_CHANGE SEPOL_AVTAB_CHANGE
+#endif
+#ifndef AVTAB_TYPE
+#define AVTAB_TYPE SEPOL_AVTAB_TYPE
+#endif
+#ifndef AVTAB_XPERMS_ALLOWED
+#define AVTAB_XPERMS_ALLOWED SEPOL_AVTAB_XPERMS_ALLOWED
+#endif
+#ifndef AVTAB_XPERMS_AUDITALLOW
+#define AVTAB_XPERMS_AUDITALLOW SEPOL_AVTAB_XPERMS_AUDITALLOW
+#endif
+#ifndef AVTAB_XPERMS_DONTAUDIT
+#define AVTAB_XPERMS_DONTAUDIT SEPOL_AVTAB_XPERMS_DONTAUDIT
+#endif
+#ifndef AVTAB_XPERMS_NEVERALLOW
+#define AVTAB_XPERMS_NEVERALLOW SEPOL_AVTAB_XPERMS_NEVERALLOW
+#endif
+#ifndef AVTAB_XPERMS
+#define AVTAB_XPERMS SEPOL_AVTAB_XPERMS
+#endif
+#ifndef AVTAB_ENABLED_OLD
+#define AVTAB_ENABLED_OLD SEPOL_AVTAB_ENABLED_OLD
+#endif
+#ifndef AVTAB_ENABLED
+#define AVTAB_ENABLED SEPOL_AVTAB_ENABLED
+#endif
+#ifndef AVTAB_XPERMS_IOCTLFUNCTION
+#define AVTAB_XPERMS_IOCTLFUNCTION SEPOL_AVTAB_XPERMS_IOCTLFUNCTION
+#endif
+#ifndef AVTAB_XPERMS_IOCTLDRIVER
+#define AVTAB_XPERMS_IOCTLDRIVER SEPOL_AVTAB_XPERMS_IOCTLDRIVER
+#endif
+#ifndef AVTAB_XPERMS_NLMSG
+#define AVTAB_XPERMS_NLMSG SEPOL_AVTAB_XPERMS_NLMSG
+#endif
+
+#ifndef MAX_AVTAB_HASH_BITS
+#define MAX_AVTAB_HASH_BITS SEPOL_MAX_AVTAB_HASH_BITS
+#endif
+#ifndef MAX_AVTAB_HASH_BUCKETS
+#define MAX_AVTAB_HASH_BUCKETS SEPOL_MAX_AVTAB_HASH_BUCKETS
+#endif
+#ifndef MAX_AVTAB_HASH_MASK
+#define MAX_AVTAB_HASH_MASK (MAX_AVTAB_HASH_BUCKETS - 1)
+#endif
+#ifndef MAX_AVTAB_SIZE
+#define MAX_AVTAB_SIZE SEPOL_MAX_AVTAB_SIZE
+#endif
+
 typedef struct avtab_key {
 	uint16_t source_type;
 	uint16_t target_type;
 	uint16_t target_class;
-#define AVTAB_ALLOWED 0x0001
-#define AVTAB_AUDITALLOW 0x0002
-#define AVTAB_AUDITDENY 0x0004
-#define AVTAB_NEVERALLOW 0x0080
-#define AVTAB_AV (AVTAB_ALLOWED | AVTAB_AUDITALLOW | AVTAB_AUDITDENY)
-#define AVTAB_TRANSITION 0x0010
-#define AVTAB_MEMBER 0x0020
-#define AVTAB_CHANGE 0x0040
-#define AVTAB_TYPE (AVTAB_TRANSITION | AVTAB_MEMBER | AVTAB_CHANGE)
-#define AVTAB_XPERMS_ALLOWED 0x0100
-#define AVTAB_XPERMS_AUDITALLOW 0x0200
-#define AVTAB_XPERMS_DONTAUDIT 0x0400
-#define AVTAB_XPERMS_NEVERALLOW 0x0800
-#define AVTAB_XPERMS                                      \
-	(AVTAB_XPERMS_ALLOWED | AVTAB_XPERMS_AUDITALLOW | \
-	 AVTAB_XPERMS_DONTAUDIT)
-#define AVTAB_ENABLED_OLD 0x80000000
-#define AVTAB_ENABLED 0x8000 /* reserved for used in cond_avtab */
-	uint16_t specified; /* what fields are specified */
+	uint16_t specified; /* what fields are specified; see AVTAB_* above */
 } avtab_key_t;
 
 typedef struct avtab_extended_perms {
-#define AVTAB_XPERMS_IOCTLFUNCTION 0x01
-#define AVTAB_XPERMS_IOCTLDRIVER 0x02
-#define AVTAB_XPERMS_NLMSG 0x03
-	/* extension of the avtab_key specified */
+	/* extension of the avtab_key specified; see AVTAB_XPERMS_* above */
 	uint8_t specified;
 	uint8_t driver;
 	uint32_t perms[8];
@@ -139,12 +197,6 @@ extern avtab_ptr_t avtab_search_node(avtab_t *h, avtab_key_t *key);
 
 extern avtab_ptr_t avtab_search_node_next(avtab_ptr_t node, int specified);
 
-#define MAX_AVTAB_HASH_BITS 20
-#define MAX_AVTAB_HASH_BUCKETS (1 << MAX_AVTAB_HASH_BITS)
-#define MAX_AVTAB_HASH_MASK (MAX_AVTAB_HASH_BUCKETS - 1)
-/* avtab_alloc uses one bucket per 2-4 elements, so adjust to get maximum buckets */
-#define MAX_AVTAB_SIZE (MAX_AVTAB_HASH_BUCKETS << 1)
-
 #ifdef __cplusplus
 }
 #endif
diff --git a/libsepol/include/sepol/policydb/policydb.h b/libsepol/include/sepol/policydb/policydb.h
index a5f8f40b..28810a4e 100644
--- a/libsepol/include/sepol/policydb/policydb.h
+++ b/libsepol/include/sepol/policydb/policydb.h
@@ -57,6 +57,7 @@
 #include <sepol/policydb.h>
 
 #include <sepol/policydb/flask_types.h>
+#include <sepol/constants.h>
 #include <sepol/policydb/symtab.h>
 #include <sepol/policydb/avtab.h>
 #include <sepol/policydb/context.h>
@@ -252,15 +253,208 @@ typedef struct class_perm_node {
 	struct class_perm_node *next;
 } class_perm_node_t;
 
+/*
+ * Unprefixed aliases for internal / legacy callers of this header.
+ * Per-macro #ifndef guards keep a pre-existing definition from being
+ * redefined when both this header and an older include path are used
+ * together.
+ */
+/*
+ * Left exactly as they were before the aliases were introduced: these
+ * are function-like macros with no SEPOL_-prefixed counterpart in
+ * sepol/constants.h, so there is nothing for a guard to resolve a
+ * conflict against, and UINT32_C(1) is deliberate - the shift below can
+ * reach bit 31, which is only well defined if the shifted operand is
+ * known to be at least 32 bits wide.
+ */
 #define xperm_test(x, p) (UINT32_C(1) & ((p)[(x) >> 5] >> ((x) & 0x1f)))
 #define xperm_set(x, p) ((p)[(x) >> 5] |= (UINT32_C(1) << ((x) & 0x1f)))
 #define xperm_clear(x, p) ((p)[(x) >> 5] &= ~(UINT32_C(1) << ((x) & 0x1f)))
-#define EXTENDED_PERMS_LEN 8
+
+/*
+ * Like SYM_NUM and OCON_NUM above, EXTENDED_PERMS_LEN is NOT
+ * #ifndef-guarded: it sizes the perms[] array inside
+ * av_extended_perms_t below, so it is part of this header's ABI rather
+ * than a semantic constant. Letting a consumer's pre-existing definition
+ * win would silently give that translation unit a differently sized
+ * struct than the one libsepol was built with - av_extended_perms_t is
+ * allocated in checkpolicy and passed into libsepol, so the result is a
+ * heap overflow with no diagnostic.
+ *
+ * A plain unguarded #define is not enough to catch that: a macro
+ * redefinition is only a warning, and is silent under -w, so a consumer
+ * without -Werror would still build. The explicit #error below is what
+ * actually makes a conflicting value fail the build; the #undef then
+ * lets a consumer who defined the same value a different way (say via
+ * an enum-like expression) through without a spurious warning.
+ */
+#if defined(EXTENDED_PERMS_LEN) && \
+	(EXTENDED_PERMS_LEN != SEPOL_EXTENDED_PERMS_LEN)
+#error "EXTENDED_PERMS_LEN already defined with a conflicting value; it sizes av_extended_perms_t and must match libsepol"
+#endif
+#undef EXTENDED_PERMS_LEN
+#define EXTENDED_PERMS_LEN SEPOL_EXTENDED_PERMS_LEN
+
+#ifndef AVRULE_ALLOWED
+#define AVRULE_ALLOWED SEPOL_AVRULE_ALLOWED
+#endif
+#ifndef AVRULE_AUDITALLOW
+#define AVRULE_AUDITALLOW SEPOL_AVRULE_AUDITALLOW
+#endif
+#ifndef AVRULE_AUDITDENY
+#define AVRULE_AUDITDENY SEPOL_AVRULE_AUDITDENY
+#endif
+#ifndef AVRULE_DONTAUDIT
+#define AVRULE_DONTAUDIT SEPOL_AVRULE_DONTAUDIT
+#endif
+#ifndef AVRULE_NEVERALLOW
+#define AVRULE_NEVERALLOW SEPOL_AVRULE_NEVERALLOW
+#endif
+#ifndef AVRULE_AV
+#define AVRULE_AV SEPOL_AVRULE_AV
+#endif
+#ifndef AVRULE_TRANSITION
+#define AVRULE_TRANSITION SEPOL_AVRULE_TRANSITION
+#endif
+#ifndef AVRULE_MEMBER
+#define AVRULE_MEMBER SEPOL_AVRULE_MEMBER
+#endif
+#ifndef AVRULE_CHANGE
+#define AVRULE_CHANGE SEPOL_AVRULE_CHANGE
+#endif
+#ifndef AVRULE_TYPE
+#define AVRULE_TYPE SEPOL_AVRULE_TYPE
+#endif
+#ifndef AVRULE_XPERMS_ALLOWED
+#define AVRULE_XPERMS_ALLOWED SEPOL_AVRULE_XPERMS_ALLOWED
+#endif
+#ifndef AVRULE_XPERMS_AUDITALLOW
+#define AVRULE_XPERMS_AUDITALLOW SEPOL_AVRULE_XPERMS_AUDITALLOW
+#endif
+#ifndef AVRULE_XPERMS_DONTAUDIT
+#define AVRULE_XPERMS_DONTAUDIT SEPOL_AVRULE_XPERMS_DONTAUDIT
+#endif
+#ifndef AVRULE_XPERMS_NEVERALLOW
+#define AVRULE_XPERMS_NEVERALLOW SEPOL_AVRULE_XPERMS_NEVERALLOW
+#endif
+#ifndef AVRULE_XPERMS
+#define AVRULE_XPERMS SEPOL_AVRULE_XPERMS
+#endif
+#ifndef AVRULE_XPERMS_IOCTLFUNCTION
+#define AVRULE_XPERMS_IOCTLFUNCTION SEPOL_AVRULE_XPERMS_IOCTLFUNCTION
+#endif
+#ifndef AVRULE_XPERMS_IOCTLDRIVER
+#define AVRULE_XPERMS_IOCTLDRIVER SEPOL_AVRULE_XPERMS_IOCTLDRIVER
+#endif
+#ifndef AVRULE_XPERMS_NLMSG
+#define AVRULE_XPERMS_NLMSG SEPOL_AVRULE_XPERMS_NLMSG
+#endif
+
+#ifndef RULE_SELF
+#define RULE_SELF SEPOL_RULE_SELF
+#endif
+#ifndef RULE_NOTSELF
+#define RULE_NOTSELF SEPOL_RULE_NOTSELF
+#endif
+
+#ifndef SYM_COMMONS
+#define SYM_COMMONS SEPOL_SYM_COMMONS
+#endif
+#ifndef SYM_CLASSES
+#define SYM_CLASSES SEPOL_SYM_CLASSES
+#endif
+#ifndef SYM_ROLES
+#define SYM_ROLES SEPOL_SYM_ROLES
+#endif
+#ifndef SYM_TYPES
+#define SYM_TYPES SEPOL_SYM_TYPES
+#endif
+#ifndef SYM_USERS
+#define SYM_USERS SEPOL_SYM_USERS
+#endif
+#ifndef SYM_BOOLS
+#define SYM_BOOLS SEPOL_SYM_BOOLS
+#endif
+#ifndef SYM_LEVELS
+#define SYM_LEVELS SEPOL_SYM_LEVELS
+#endif
+#ifndef SYM_CATS
+#define SYM_CATS SEPOL_SYM_CATS
+#endif
+/*
+ * SYM_NUM is NOT #ifndef-guarded, for the same reason as
+ * EXTENDED_PERMS_LEN below: it sizes symtab[], sym_val_to_name[] and
+ * scope[] inside policydb_t and avrule_decl_t, so it is part of this
+ * header's ABI rather than a semantic constant. policydb_t is not only
+ * reached through an opaque pointer - checkpolicy and the dispol/dismod
+ * tools instantiate it by value and pass its address into libsepol - so
+ * letting a caller's pre-existing definition win would give that
+ * translation unit a differently sized struct than the library was built
+ * with, and every libsepol access past the caller's shorter array would
+ * run off the end with no diagnostic. See EXTENDED_PERMS_LEN below for
+ * why this needs an explicit #error rather than just an unguarded
+ * #define.
+ */
+#if defined(SYM_NUM) && (SYM_NUM != SEPOL_SYM_NUM)
+#error "SYM_NUM already defined with a conflicting value; it sizes policydb_t and must match libsepol"
+#endif
+#undef SYM_NUM
+#define SYM_NUM SEPOL_SYM_NUM
+
+#ifndef OCON_ISID
+#define OCON_ISID SEPOL_OCON_ISID
+#endif
+#ifndef OCON_FS
+#define OCON_FS SEPOL_OCON_FS
+#endif
+#ifndef OCON_PORT
+#define OCON_PORT SEPOL_OCON_PORT
+#endif
+#ifndef OCON_NETIF
+#define OCON_NETIF SEPOL_OCON_NETIF
+#endif
+#ifndef OCON_NODE
+#define OCON_NODE SEPOL_OCON_NODE
+#endif
+#ifndef OCON_FSUSE
+#define OCON_FSUSE SEPOL_OCON_FSUSE
+#endif
+#ifndef OCON_NODE6
+#define OCON_NODE6 SEPOL_OCON_NODE6
+#endif
+#ifndef OCON_IBPKEY
+#define OCON_IBPKEY SEPOL_OCON_IBPKEY
+#endif
+#ifndef OCON_IBENDPORT
+#define OCON_IBENDPORT SEPOL_OCON_IBENDPORT
+#endif
+#ifndef OCON_XEN_ISID
+#define OCON_XEN_ISID SEPOL_OCON_XEN_ISID
+#endif
+#ifndef OCON_XEN_PIRQ
+#define OCON_XEN_PIRQ SEPOL_OCON_XEN_PIRQ
+#endif
+#ifndef OCON_XEN_IOPORT
+#define OCON_XEN_IOPORT SEPOL_OCON_XEN_IOPORT
+#endif
+#ifndef OCON_XEN_IOMEM
+#define OCON_XEN_IOMEM SEPOL_OCON_XEN_IOMEM
+#endif
+#ifndef OCON_XEN_PCIDEVICE
+#define OCON_XEN_PCIDEVICE SEPOL_OCON_XEN_PCIDEVICE
+#endif
+#ifndef OCON_XEN_DEVICETREE
+#define OCON_XEN_DEVICETREE SEPOL_OCON_XEN_DEVICETREE
+#endif
+/* Guarded by #error rather than #ifndef for the same ABI reason as
+ * SYM_NUM: it sizes policydb_t.ocontexts[]. */
+#if defined(OCON_NUM) && (OCON_NUM != SEPOL_OCON_NUM)
+#error "OCON_NUM already defined with a conflicting value; it sizes policydb_t and must match libsepol"
+#endif
+#undef OCON_NUM
+#define OCON_NUM SEPOL_OCON_NUM
 
 typedef struct av_extended_perms {
-#define AVRULE_XPERMS_IOCTLFUNCTION 0x01
-#define AVRULE_XPERMS_IOCTLDRIVER 0x02
-#define AVRULE_XPERMS_NLMSG 0x03
 	uint8_t specified;
 	uint8_t driver;
 	/* 256 bits of permissions */
@@ -268,30 +462,8 @@ typedef struct av_extended_perms {
 } av_extended_perms_t;
 
 typedef struct avrule {
-/* these typedefs are almost exactly the same as those in avtab.h - they are
- * here because of the need to include neverallow and dontaudit messages */
-#define AVRULE_ALLOWED AVTAB_ALLOWED
-#define AVRULE_AUDITALLOW AVTAB_AUDITALLOW
-#define AVRULE_AUDITDENY AVTAB_AUDITDENY
-#define AVRULE_DONTAUDIT 0x0008
-#define AVRULE_NEVERALLOW AVTAB_NEVERALLOW
-#define AVRULE_AV                                                \
-	(AVRULE_ALLOWED | AVRULE_AUDITALLOW | AVRULE_AUDITDENY | \
-	 AVRULE_DONTAUDIT | AVRULE_NEVERALLOW)
-#define AVRULE_TRANSITION AVTAB_TRANSITION
-#define AVRULE_MEMBER AVTAB_MEMBER
-#define AVRULE_CHANGE AVTAB_CHANGE
-#define AVRULE_TYPE (AVRULE_TRANSITION | AVRULE_MEMBER | AVRULE_CHANGE)
-#define AVRULE_XPERMS_ALLOWED AVTAB_XPERMS_ALLOWED
-#define AVRULE_XPERMS_AUDITALLOW AVTAB_XPERMS_AUDITALLOW
-#define AVRULE_XPERMS_DONTAUDIT AVTAB_XPERMS_DONTAUDIT
-#define AVRULE_XPERMS_NEVERALLOW AVTAB_XPERMS_NEVERALLOW
-#define AVRULE_XPERMS                                       \
-	(AVRULE_XPERMS_ALLOWED | AVRULE_XPERMS_AUDITALLOW | \
-	 AVRULE_XPERMS_DONTAUDIT | AVRULE_XPERMS_NEVERALLOW)
+	/* specified: AVRULE_* (same bits as AVTAB_*); flags: RULE_* */
 	uint32_t specified;
-#define RULE_SELF (1U << 0)
-#define RULE_NOTSELF (1U << 1)
 	uint32_t flags;
 	type_set_t stypes;
 	type_set_t ttypes;
@@ -395,39 +567,6 @@ typedef struct genfs {
 	struct genfs *next;
 } genfs_t;
 
-/* symbol table array indices */
-#define SYM_COMMONS 0
-#define SYM_CLASSES 1
-#define SYM_ROLES 2
-#define SYM_TYPES 3
-#define SYM_USERS 4
-#define SYM_BOOLS 5
-#define SYM_LEVELS 6
-#define SYM_CATS 7
-#define SYM_NUM 8
-
-/* object context array indices */
-#define OCON_ISID 0 /* initial SIDs */
-#define OCON_FS 1 /* unlabeled file systems */
-#define OCON_PORT 2 /* TCP and UDP port numbers */
-#define OCON_NETIF 3 /* network interfaces */
-#define OCON_NODE 4 /* nodes */
-#define OCON_FSUSE 5 /* fs_use */
-#define OCON_NODE6 6 /* IPv6 nodes */
-#define OCON_IBPKEY 7 /* Infiniband PKEY */
-#define OCON_IBENDPORT 8 /* Infiniband End Port */
-
-/* object context array indices for Xen */
-#define OCON_XEN_ISID 0 /* initial SIDs */
-#define OCON_XEN_PIRQ 1 /* physical irqs */
-#define OCON_XEN_IOPORT 2 /* io ports */
-#define OCON_XEN_IOMEM 3 /* io memory */
-#define OCON_XEN_PCIDEVICE 4 /* pci devices */
-#define OCON_XEN_DEVICETREE 5 /* device tree node */
-
-/* OCON_NUM needs to be the largest index in any platform's ocontext array */
-#define OCON_NUM 9
-
 /* section: module information */
 
 /* scope_index_t holds all of the symbols that are in scope in a
@@ -623,7 +762,7 @@ typedef struct policydb {
 	sepol_access_vector_t process_trans;
 	sepol_access_vector_t process_trans_dyntrans;
 
-	/* avrules whose line markes will be printed. Defaults to neverallow and
+	/* avrules whose line markers will be printed. Defaults to neverallow and
 	   neverallowxperm */
 	uint32_t line_marker_avrules;
 
diff --git a/libsepol/include/sepol/policydb/services.h b/libsepol/include/sepol/policydb/services.h
index 4534c183..0320d770 100644
--- a/libsepol/include/sepol/policydb/services.h
+++ b/libsepol/include/sepol/policydb/services.h
@@ -12,6 +12,9 @@
  * Security server interface.
  */
 
+#include <sepol/constants.h>
+#include <sepol/context_record.h>
+#include <sepol/handle.h>
 #include <sepol/policydb/flask_types.h>
 #include <sepol/policydb/policydb.h>
 #include <stddef.h>
@@ -146,6 +149,16 @@ extern int sepol_sid_to_context(sepol_security_id_t sid, /* IN */
 				sepol_security_context_t *scontext, /* OUT */
 				size_t *scontext_len); /* OUT */
 
+/*
+ * Allocate and return a new sepol_context_t with the context associated
+ * with `sid'. The caller owns *record and must free it with
+ * sepol_context_free().
+ * Requires an active policydb and sidtab (see sepol_set_policydb / sepol_set_sidtab).
+ */
+extern int sepol_sid_to_context_record(sepol_handle_t *handle,
+				       sepol_security_id_t sid,
+				       sepol_context_t **record);
+
 /*
  * Return a SID associated with the security context that
  * has the string representation specified by `scontext'.
@@ -221,11 +234,21 @@ extern int sepol_node_sid(uint16_t domain, void *addr, size_t addrlen,
  * the specified filesystem type, and optionally return a SID
  * for the filesystem object.  
  */
-#define SECURITY_FS_USE_XATTR 1 /* use xattr */
-#define SECURITY_FS_USE_TRANS 2 /* use transition SIDs, e.g. devpts/tmpfs */
-#define SECURITY_FS_USE_TASK 3 /* use task SIDs, e.g. pipefs/sockfs */
-#define SECURITY_FS_USE_GENFS 4 /* use the genfs support */
-#define SECURITY_FS_USE_NONE 5 /* no labeling support */
+#ifndef SECURITY_FS_USE_XATTR
+#define SECURITY_FS_USE_XATTR SEPOL_SECURITY_FS_USE_XATTR
+#endif
+#ifndef SECURITY_FS_USE_TRANS
+#define SECURITY_FS_USE_TRANS SEPOL_SECURITY_FS_USE_TRANS
+#endif
+#ifndef SECURITY_FS_USE_TASK
+#define SECURITY_FS_USE_TASK SEPOL_SECURITY_FS_USE_TASK
+#endif
+#ifndef SECURITY_FS_USE_GENFS
+#define SECURITY_FS_USE_GENFS SEPOL_SECURITY_FS_USE_GENFS
+#endif
+#ifndef SECURITY_FS_USE_NONE
+#define SECURITY_FS_USE_NONE SEPOL_SECURITY_FS_USE_NONE
+#endif
 extern int sepol_fs_use(const char *fstype, /* IN */
 			unsigned int *behavior, /* OUT */
 			sepol_security_id_t *sid); /* OUT  */
diff --git a/libsepol/src/policydb_public.c b/libsepol/src/policydb_public.c
index e45e1a70..d203cb70 100644
--- a/libsepol/src/policydb_public.c
+++ b/libsepol/src/policydb_public.c
@@ -1,6 +1,7 @@
 #include <stdlib.h>
 
 #include "debug.h"
+#include <sepol/policydb.h>
 #include <sepol/policydb/policydb.h>
 #include "policydb_internal.h"
 
@@ -130,6 +131,11 @@ int sepol_policydb_set_vers(sepol_policydb_t *sp, unsigned int vers)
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
@@ -148,6 +154,11 @@ int sepol_policydb_set_handle_unknown(sepol_policydb_t *sp,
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
@@ -165,6 +176,11 @@ int sepol_policydb_set_target_platform(sepol_policydb_t *sp,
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
@@ -194,6 +210,8 @@ int sepol_policydb_to_image(sepol_handle_t *handle, sepol_policydb_t *p,
 
 int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
 {
+	if (!p)
+		return 0;
 	return p->p.mls;
 }
 
@@ -204,6 +222,8 @@ int sepol_policydb_mls_enabled(const sepol_policydb_t *p)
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

