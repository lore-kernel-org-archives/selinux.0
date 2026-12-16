Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461738;
	b=c33XOcIcJ3Z3OERpix7nh5rNNZYDFC6uiPqz/V2rXVyy4o1SyOfWg5dyNzyOxxA8FCVj
	 4Upb1U1Wuw0glMX0jGL50IdA+xDy7T4p9HQPHeSTZLoLaySjlIrJ1Uw+HeWpy55fZbNlo
	 ScGOXjFemCkdn1ttnY1yqljnIeNf/fA2cTzkXXqZNl3ioZs5Qg4GzRDepqtYhEVoqVfLm
	 /AUElBvMJ+A6PNxMeYRgCyeY40/Et/v4xIYz/dARo99CuuiS8parMOohDmpsDBvGJt8OL
	 jd5O2y2mFEC5s/sy52tQAmyI3bpWiOC8Z9svTwgXyacRDQRkpBZi4pXkskMFGxIvmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461738;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Ye2UrWl9MYw0Xp67AtXep7i2Z7XOE3DckMRbhUZgbhA=;
	b=ZoWJTGvQnryhlZAAQaYJqJKiAFXWa/0WolAnl24Uruyo68rF2yHUGSh8ymYO4jdih/Tn
	 HdP0keN6XhUGqWgFK+Lope9Yp0rD/n8XDaj85Ok256z/XmaF7l3nO3c+pqbpSKxPm4V7A
	 wbuwt0qRjG0lc05ZD7trdw864dko0pctX+BofV8SQHdh845dZdGW+jumlCnWFlvNYdXSr
	 kw4MopXmYWyMWUm3La+YnOB9BZci9xa+sFP0G5QFRkiSWxEEBJBTZ5wIKmlrqW8kniw2T
	 aLWnGD+0bvBQmbem4yr6pK52PQCEt3V3Z5sgJqmcCsmYzYkTvtRToD+lNHcg1Lco9Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XtlgX8xK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F98F606A326
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F98F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XtlgX8xK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461736;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ye2UrWl9MYw0Xp67AtXep7i2Z7XOE3DckMRbhUZgbhA=;
	b=XtlgX8xKiwPezjca+95DDle4zF1SmNIKX7KWnGdw0S2NLKUzBV0E5A+1oVpCz65zesJ/L6
	BgCX7EMev8cF42+5m2V9eZz0aql9cDN5p8pkO5Ms+dYTe5Zn4308KJd6+FBsMfsoecNQQy
	aZ7Tf5TQb5fWyFnKCevp2UhUlOkjyrg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-29-VHKGod8sN4WhxB7jRB7i6g-1; Wed,
 16 Dec 2026 22:55:33 +0000
X-MC-Unique: VHKGod8sN4WhxB7jRB7i6g-1
X-Mimecast-MFC-AGG-ID: VHKGod8sN4WhxB7jRB7i6g_1797461732
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CB3911956045
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:32 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 2B21E195608D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:31 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 13/17] libsepol: add ocontext iterators for initial SIDs and named contexts
Date: Wed, 16 Dec 2026 23:55:11 +0100
Message-ID: <20261216225515.837661-14-jjanasek@redhat.com>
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

Add per-kind ocontext iterators (initial SIDs, fs_use, genfscon,
netifcon, node/node6, port, ibpkey, ibendport, pirq/iomem/ioport/
pcidevice/devicetree for Xen) with name/address accessors. Each
iterator has one sepol_<kind>_iter_get_context() (netifcon also
sepol_netifcon_iter_get_msg_context()), which returns the context of
the current item as a caller-owned sepol_context_t with names, the
same record the rest of the context API returns.

Extract the initial-SID name table (indexed by SID value, not stored
in the binary policy) into a shared libsepol/src/initial_sids.h, used
by both sepol_isid_iter_get_name() here and the existing CIL and
policy.conf writers (kernel_to_cil.c, kernel_to_conf.c and
module_to_cil.c), instead of duplicating the table.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/ocontext.h |  453 +++++++++++
 libsepol/src/initial_sids.h       |   31 +
 libsepol/src/kernel_to_common.h   |   22 +-
 libsepol/src/ocontext.c           | 1217 +++++++++++++++++++++++++++++
 4 files changed, 1703 insertions(+), 20 deletions(-)
 create mode 100644 libsepol/include/sepol/ocontext.h
 create mode 100644 libsepol/src/initial_sids.h
 create mode 100644 libsepol/src/ocontext.c

diff --git a/libsepol/include/sepol/ocontext.h b/libsepol/include/sepol/ocontext.h
new file mode 100644
index 00000000..c6de284f
--- /dev/null
+++ b/libsepol/include/sepol/ocontext.h
@@ -0,0 +1,453 @@
+#ifndef _SEPOL_OCONTEXT_H_
+#define _SEPOL_OCONTEXT_H_
+
+#include <sepol/context_record.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <stdint.h>
+#include <stddef.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ * Contexts: each iterator has a sepol_<kind>_iter_get_context() (and
+ * netifcon a sepol_netifcon_iter_get_msg_context()) that returns the
+ * context of the item most recently produced by *_next() as a new
+ * sepol_context_t, with user, role and type names and, on an MLS policy,
+ * the MLS range as a string. The caller frees it with
+ * sepol_context_free(). It fails if *_next() has not produced an item.
+ *
+ * NOTE on every `const char **`/`const uint32_t **` out-parameter
+ * populated by an `_iter_next()` function below (e.g. fsuse's name,
+ * genfscon's fstype/path, netifcon's name, ibendportcon's dev_name,
+ * devicetreecon's path, nodecon6's addr/mask): the returned pointer is
+ * borrowed from the policydb and must not be freed by the caller. It
+ * stays valid for as long as the policydb is neither modified nor freed.
+ * The one exception, the isid name, is stated at its declaration.
+ *
+ * Unlike the permissive types and the role and filename transition
+ * tables, these labeling statements are not kernel-format only:
+ * sepol_policydb_write() and sepol_policydb_read() handle them for every
+ * policy type. So these iterators can legitimately yield entries from a
+ * SEPOL_POLICY_BASE or SEPOL_POLICY_MOD policydb as well as from a linked
+ * kernel one.
+ *
+ * The Xen-only kinds (pirqcon, iomemcon, ioportcon, pcidevicecon and
+ * devicetreecon) fail at _create() on a policydb that is not a Xen policy,
+ * and the SELinux-only kinds (fsuse, portcon, netifcon, nodecon, nodecon6,
+ * ibpkeycon and ibendportcon) fail on a Xen one.
+ *
+ * The initial SID and genfscon iterators work on both platforms; a Xen
+ * policy has no genfscon entries, so that iterator yields nothing there.
+ *
+ * Prefer these raw-value iterators for read-only introspection.
+ * The pre-existing record-based sepol_port_iterate()/sepol_port_t (and
+ * likewise node/iface/ibpkey/ibendport) remain available for legacy
+ * record workflows; new introspection code should use the iterators
+ * below.
+ */
+
+/* Initial SID iterator */
+
+typedef struct sepol_isid_iter sepol_isid_iter_t;
+
+extern int sepol_isid_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_isid_iter_t **iter);
+
+extern void sepol_isid_iter_destroy(sepol_isid_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_isid_iter_get_count(const sepol_isid_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * an initial SID was produced (*sid is the SID value), or 0 when the
+ * iterator is exhausted (*sid is additionally set to 0). Returns
+ * non-zero on error.
+ */
+extern int sepol_isid_iter_next(sepol_handle_t *handle, sepol_isid_iter_t *iter,
+				uint32_t *sid, int *has_next);
+
+extern int sepol_isid_iter_get_context(sepol_handle_t *handle,
+				       const sepol_isid_iter_t *iter,
+				       sepol_context_t **ctx);
+
+/* Returns the initial SID name.
+ * Initial SID names are not stored in the binary or .pp policy, so this
+ * is not policydb data: it points into a static, built-in name table
+ * that lives for the life of the process and is selected by the
+ * policy's target platform. Do not free it; unlike the other borrowed
+ * pointers here, its validity is not tied to the policydb or iterator.
+ * Returns NULL for a SID this build has no name for, and before the first
+ * sepol_isid_iter_next() or after the last. */
+extern const char *sepol_isid_iter_get_name(const sepol_isid_iter_t *iter);
+
+/* fs_use iterator */
+
+typedef struct sepol_fsuse_iter sepol_fsuse_iter_t;
+
+extern int sepol_fsuse_iter_create(sepol_handle_t *handle,
+				   const sepol_policydb_t *p,
+				   sepol_fsuse_iter_t **iter);
+
+extern void sepol_fsuse_iter_destroy(sepol_fsuse_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_fsuse_iter_get_count(const sepol_fsuse_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *name is additionally set to NULL on exhaustion. *behavior is one of
+ * the SEPOL_SECURITY_FS_USE_* values from <sepol/constants.h>.
+ * The name pointer is borrowed from the policydb; do not free. */
+extern int sepol_fsuse_iter_next(sepol_handle_t *handle,
+				 sepol_fsuse_iter_t *iter, const char **name,
+				 uint32_t *behavior, int *has_next);
+
+extern int sepol_fsuse_iter_get_context(sepol_handle_t *handle,
+					const sepol_fsuse_iter_t *iter,
+					sepol_context_t **ctx);
+
+/* genfscon iterator */
+
+typedef struct sepol_genfscon_iter sepol_genfscon_iter_t;
+
+extern int sepol_genfscon_iter_create(sepol_handle_t *handle,
+				      const sepol_policydb_t *p,
+				      sepol_genfscon_iter_t **iter);
+
+extern void sepol_genfscon_iter_destroy(sepol_genfscon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_genfscon_iter_get_count(const sepol_genfscon_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *fstype and *path are additionally set to NULL on exhaustion. *sclass
+ * is the policy's value of the class the entry is limited to, or 0 for an
+ * entry that applies to all classes.
+ * Those pointers are borrowed from the policydb; do not free. */
+extern int sepol_genfscon_iter_next(sepol_handle_t *handle,
+				    sepol_genfscon_iter_t *iter,
+				    const char **fstype, const char **path,
+				    uint32_t *sclass, int *has_next);
+
+extern int sepol_genfscon_iter_get_context(sepol_handle_t *handle,
+					   const sepol_genfscon_iter_t *iter,
+					   sepol_context_t **ctx);
+
+/* portcon iterator */
+
+typedef struct sepol_portcon_iter sepol_portcon_iter_t;
+
+extern int sepol_portcon_iter_create(sepol_handle_t *handle,
+				     const sepol_policydb_t *p,
+				     sepol_portcon_iter_t **iter);
+
+extern void sepol_portcon_iter_destroy(sepol_portcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_portcon_iter_get_count(const sepol_portcon_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *protocol, *low_port and *high_port are additionally zeroed on
+ * exhaustion. Both checkpolicy and the validation of a policy that is
+ * read reject a low_port of 0, so a zero *low_port happens to be
+ * distinguishable from a real entry -- test *has_next anyway, for
+ * consistency with the other families here. */
+extern int sepol_portcon_iter_next(sepol_handle_t *handle,
+				   sepol_portcon_iter_t *iter,
+				   uint8_t *protocol, uint16_t *low_port,
+				   uint16_t *high_port, int *has_next);
+
+extern int sepol_portcon_iter_get_context(sepol_handle_t *handle,
+					  const sepol_portcon_iter_t *iter,
+					  sepol_context_t **ctx);
+
+/* netifcon iterator */
+
+typedef struct sepol_netifcon_iter sepol_netifcon_iter_t;
+
+extern int sepol_netifcon_iter_create(sepol_handle_t *handle,
+				      const sepol_policydb_t *p,
+				      sepol_netifcon_iter_t **iter);
+
+extern void sepol_netifcon_iter_destroy(sepol_netifcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_netifcon_iter_get_count(const sepol_netifcon_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *name is additionally set to NULL on exhaustion.
+ * The name pointer is borrowed from the policydb; do not free. */
+extern int sepol_netifcon_iter_next(sepol_handle_t *handle,
+				    sepol_netifcon_iter_t *iter,
+				    const char **name, int *has_next);
+
+extern int sepol_netifcon_iter_get_context(sepol_handle_t *handle,
+					   const sepol_netifcon_iter_t *iter,
+					   sepol_context_t **ctx);
+
+extern int
+sepol_netifcon_iter_get_msg_context(sepol_handle_t *handle,
+				    const sepol_netifcon_iter_t *iter,
+				    sepol_context_t **ctx);
+
+/* nodecon IPv4 iterator */
+
+typedef struct sepol_nodecon_iter sepol_nodecon_iter_t;
+
+extern int sepol_nodecon_iter_create(sepol_handle_t *handle,
+				     const sepol_policydb_t *p,
+				     sepol_nodecon_iter_t **iter);
+
+extern void sepol_nodecon_iter_destroy(sepol_nodecon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_nodecon_iter_get_count(const sepol_nodecon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; addr/mask cannot
+ * be used to detect end-of-iteration since 0.0.0.0/0.0.0.0 is a
+ * valid nodecon entry. addr and mask are each a single IPv4 address
+ * or mask in network byte order (big-endian), as they appear in the
+ * policy source (e.g. "nodecon 192.168.1.0 255.255.255.0 ..."). */
+extern int sepol_nodecon_iter_next(sepol_handle_t *handle,
+				   sepol_nodecon_iter_t *iter, uint32_t *addr,
+				   uint32_t *mask, int *has_next);
+
+extern int sepol_nodecon_iter_get_context(sepol_handle_t *handle,
+					  const sepol_nodecon_iter_t *iter,
+					  sepol_context_t **ctx);
+
+/* nodecon6 IPv6 iterator */
+
+typedef struct sepol_nodecon6_iter sepol_nodecon6_iter_t;
+
+extern int sepol_nodecon6_iter_create(sepol_handle_t *handle,
+				      const sepol_policydb_t *p,
+				      sepol_nodecon6_iter_t **iter);
+
+extern void sepol_nodecon6_iter_destroy(sepol_nodecon6_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_nodecon6_iter_get_count(const sepol_nodecon6_iter_t *iter);
+
+/* addr and mask are each set to point at a borrowed, 4-element array
+ * of uint32_t (the 128-bit IPv6 address or mask split into four
+ * 32-bit words, each in network byte order (big-endian)). Like the
+ * other borrowed pointers, they point into the policydb. */
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *addr and *mask are additionally set to NULL on exhaustion.
+ * Those pointers are borrowed from the policydb; do not free. */
+extern int sepol_nodecon6_iter_next(sepol_handle_t *handle,
+				    sepol_nodecon6_iter_t *iter,
+				    const uint32_t **addr,
+				    const uint32_t **mask, int *has_next);
+
+extern int sepol_nodecon6_iter_get_context(sepol_handle_t *handle,
+					   const sepol_nodecon6_iter_t *iter,
+					   sepol_context_t **ctx);
+
+/* ibpkeycon iterator */
+
+typedef struct sepol_ibpkeycon_iter sepol_ibpkeycon_iter_t;
+
+extern int sepol_ibpkeycon_iter_create(sepol_handle_t *handle,
+				       const sepol_policydb_t *p,
+				       sepol_ibpkeycon_iter_t **iter);
+
+extern void sepol_ibpkeycon_iter_destroy(sepol_ibpkeycon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_ibpkeycon_iter_get_count(const sepol_ibpkeycon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; the other
+ * out-parameters cannot be used to detect end-of-iteration since 0
+ * is a valid pkey value.
+ *
+ * *subnet_prefix is the 64-bit subnet prefix exactly as the policy stores
+ * it: the eight bytes of the IPv6 prefix in network order, read back as a
+ * native uint64_t. The integer is therefore host-endian dependent (on a
+ * little-endian host fe80:1234:5678:9abc:: reads 0xbc9a7856341280fe); copy
+ * it with memcpy() to get the prefix bytes, do not compare it numerically. */
+extern int sepol_ibpkeycon_iter_next(sepol_handle_t *handle,
+				     sepol_ibpkeycon_iter_t *iter,
+				     uint64_t *subnet_prefix,
+				     uint16_t *low_pkey, uint16_t *high_pkey,
+				     int *has_next);
+
+extern int sepol_ibpkeycon_iter_get_context(sepol_handle_t *handle,
+					    const sepol_ibpkeycon_iter_t *iter,
+					    sepol_context_t **ctx);
+
+/* ibendportcon iterator */
+
+typedef struct sepol_ibendportcon_iter sepol_ibendportcon_iter_t;
+
+extern int sepol_ibendportcon_iter_create(sepol_handle_t *handle,
+					  const sepol_policydb_t *p,
+					  sepol_ibendportcon_iter_t **iter);
+
+extern void sepol_ibendportcon_iter_destroy(sepol_ibendportcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_ibendportcon_iter_get_count(const sepol_ibendportcon_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *dev_name is additionally set to NULL on exhaustion, and is the
+ * signal to test: *port is also zeroed, but reading a policy rejects a
+ * port of 0, so unlike the other families here a zero *port happens to
+ * be distinguishable -- test *dev_name anyway, for consistency with
+ * them.
+ * The name pointer is borrowed from the policydb; do not free. */
+extern int sepol_ibendportcon_iter_next(sepol_handle_t *handle,
+					sepol_ibendportcon_iter_t *iter,
+					const char **dev_name, uint8_t *port,
+					int *has_next);
+
+extern int
+sepol_ibendportcon_iter_get_context(sepol_handle_t *handle,
+				    const sepol_ibendportcon_iter_t *iter,
+				    sepol_context_t **ctx);
+
+/* Xen pirqcon iterator */
+
+typedef struct sepol_pirqcon_iter sepol_pirqcon_iter_t;
+
+extern int sepol_pirqcon_iter_create(sepol_handle_t *handle,
+				     const sepol_policydb_t *p,
+				     sepol_pirqcon_iter_t **iter);
+
+extern void sepol_pirqcon_iter_destroy(sepol_pirqcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_pirqcon_iter_get_count(const sepol_pirqcon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; irq cannot be
+ * used to detect end-of-iteration since 0 is a valid IRQ value. */
+extern int sepol_pirqcon_iter_next(sepol_handle_t *handle,
+				   sepol_pirqcon_iter_t *iter, uint32_t *irq,
+				   int *has_next);
+
+extern int sepol_pirqcon_iter_get_context(sepol_handle_t *handle,
+					  const sepol_pirqcon_iter_t *iter,
+					  sepol_context_t **ctx);
+
+/* Xen iomemcon iterator */
+
+typedef struct sepol_iomemcon_iter sepol_iomemcon_iter_t;
+
+extern int sepol_iomemcon_iter_create(sepol_handle_t *handle,
+				      const sepol_policydb_t *p,
+				      sepol_iomemcon_iter_t **iter);
+
+extern void sepol_iomemcon_iter_destroy(sepol_iomemcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_iomemcon_iter_get_count(const sepol_iomemcon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; low_iomem/
+ * high_iomem cannot be used to detect end-of-iteration since 0 is a
+ * valid address value. */
+extern int sepol_iomemcon_iter_next(sepol_handle_t *handle,
+				    sepol_iomemcon_iter_t *iter,
+				    uint64_t *low_iomem, uint64_t *high_iomem,
+				    int *has_next);
+
+extern int sepol_iomemcon_iter_get_context(sepol_handle_t *handle,
+					   const sepol_iomemcon_iter_t *iter,
+					   sepol_context_t **ctx);
+
+/* Xen ioportcon iterator */
+
+typedef struct sepol_ioportcon_iter sepol_ioportcon_iter_t;
+
+extern int sepol_ioportcon_iter_create(sepol_handle_t *handle,
+				       const sepol_policydb_t *p,
+				       sepol_ioportcon_iter_t **iter);
+
+extern void sepol_ioportcon_iter_destroy(sepol_ioportcon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_ioportcon_iter_get_count(const sepol_ioportcon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; low_ioport/
+ * high_ioport cannot be used to detect end-of-iteration since 0 is
+ * a valid address value. */
+extern int sepol_ioportcon_iter_next(sepol_handle_t *handle,
+				     sepol_ioportcon_iter_t *iter,
+				     uint32_t *low_ioport,
+				     uint32_t *high_ioport, int *has_next);
+
+extern int sepol_ioportcon_iter_get_context(sepol_handle_t *handle,
+					    const sepol_ioportcon_iter_t *iter,
+					    sepol_context_t **ctx);
+
+/* Xen pcidevicecon iterator */
+
+typedef struct sepol_pcidevicecon_iter sepol_pcidevicecon_iter_t;
+
+extern int sepol_pcidevicecon_iter_create(sepol_handle_t *handle,
+					  const sepol_policydb_t *p,
+					  sepol_pcidevicecon_iter_t **iter);
+
+extern void sepol_pcidevicecon_iter_destroy(sepol_pcidevicecon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_pcidevicecon_iter_get_count(const sepol_pcidevicecon_iter_t *iter);
+
+/* has_next is set to 0 once iteration is exhausted; device cannot
+ * be used to detect end-of-iteration since 0 is a valid device
+ * value. */
+extern int sepol_pcidevicecon_iter_next(sepol_handle_t *handle,
+					sepol_pcidevicecon_iter_t *iter,
+					uint32_t *device, int *has_next);
+
+extern int
+sepol_pcidevicecon_iter_get_context(sepol_handle_t *handle,
+				    const sepol_pcidevicecon_iter_t *iter,
+				    sepol_context_t **ctx);
+
+/* Xen devicetreecon iterator */
+
+typedef struct sepol_devicetreecon_iter sepol_devicetreecon_iter_t;
+
+extern int sepol_devicetreecon_iter_create(sepol_handle_t *handle,
+					   const sepol_policydb_t *p,
+					   sepol_devicetreecon_iter_t **iter);
+
+extern void sepol_devicetreecon_iter_destroy(sepol_devicetreecon_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_devicetreecon_iter_get_count(const sepol_devicetreecon_iter_t *iter);
+
+/* Exhaustion: on success *_next() returns 0 and sets *has_next to 1
+ * when an entry was produced, or 0 when the iterator is exhausted.
+ * *path is additionally set to NULL on exhaustion.
+ * The path pointer is borrowed from the policydb; do not free. */
+extern int sepol_devicetreecon_iter_next(sepol_handle_t *handle,
+					 sepol_devicetreecon_iter_t *iter,
+					 const char **path, int *has_next);
+
+extern int
+sepol_devicetreecon_iter_get_context(sepol_handle_t *handle,
+				     const sepol_devicetreecon_iter_t *iter,
+				     sepol_context_t **ctx);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/initial_sids.h b/libsepol/src/initial_sids.h
new file mode 100644
index 00000000..b08af02b
--- /dev/null
+++ b/libsepol/src/initial_sids.h
@@ -0,0 +1,31 @@
+#ifndef _SEPOL_INITIAL_SIDS_H_
+#define _SEPOL_INITIAL_SIDS_H_
+
+#include <stddef.h>
+
+/*
+ * Initial SID (isid) name tables, indexed by SID value. Initial SID names
+ * aren't actually stored in the binary/pp policy files, so callers that
+ * need to print or look up an initial SID by name (kernel_to_common.c's
+ * CIL/conf writers, and the sepol_isid_iter_t public API in ocontext.c)
+ * share this single mapping, taken from the Linux kernel.
+ */
+static const char *const selinux_sid_to_str[] = {
+	NULL,	"kernel", "security",	"unlabeled", NULL,    "file",
+	NULL,	"init",	  "any_socket", "port",	     "netif", "netmsg",
+	"node", NULL,	  NULL,		NULL,	     NULL,    NULL,
+	NULL,	NULL,	  NULL,		NULL,	     NULL,    NULL,
+	NULL,	NULL,	  NULL,		"devnull",
+};
+
+#define SELINUX_SID_SZ \
+	(sizeof(selinux_sid_to_str) / sizeof(selinux_sid_to_str[0]))
+
+static const char *const xen_sid_to_str[] = {
+	"null",	  "xen",   "dom0", "domio",  "domxen", "unlabeled", "security",
+	"ioport", "iomem", "irq",  "device", "domU",   "domDM",
+};
+
+#define XEN_SID_SZ (sizeof(xen_sid_to_str) / sizeof(xen_sid_to_str[0]))
+
+#endif /* _SEPOL_INITIAL_SIDS_H_ */
diff --git a/libsepol/src/kernel_to_common.h b/libsepol/src/kernel_to_common.h
index 6c17ca23..46163b93 100644
--- a/libsepol/src/kernel_to_common.h
+++ b/libsepol/src/kernel_to_common.h
@@ -12,30 +12,12 @@
 #include <sepol/policydb/avtab.h>
 #include <sepol/policydb/policydb.h>
 
+#include "initial_sids.h"
+
 #define STACK_SIZE 16
 #define DEFAULT_LEVEL "systemlow"
 #define DEFAULT_OBJECT "object_r"
 
-// initial sid names aren't actually stored in the pp files, need to a have
-// a mapping, taken from the linux kernel
-static const char *const selinux_sid_to_str[] = {
-	NULL,	"kernel", "security",	"unlabeled", NULL,    "file",
-	NULL,	"init",	  "any_socket", "port",	     "netif", "netmsg",
-	"node", NULL,	  NULL,		NULL,	     NULL,    NULL,
-	NULL,	NULL,	  NULL,		NULL,	     NULL,    NULL,
-	NULL,	NULL,	  NULL,		"devnull",
-};
-
-#define SELINUX_SID_SZ \
-	(sizeof(selinux_sid_to_str) / sizeof(selinux_sid_to_str[0]))
-
-static const char *const xen_sid_to_str[] = {
-	"null",	  "xen",   "dom0", "domio",  "domxen", "unlabeled", "security",
-	"ioport", "iomem", "irq",  "device", "domU",   "domDM",
-};
-
-#define XEN_SID_SZ (sizeof(xen_sid_to_str) / sizeof(xen_sid_to_str[0]))
-
 static const uint32_t avtab_flavors[] = {
 	AVTAB_ALLOWED,
 	AVTAB_AUDITALLOW,
diff --git a/libsepol/src/ocontext.c b/libsepol/src/ocontext.c
new file mode 100644
index 00000000..fe30fba0
--- /dev/null
+++ b/libsepol/src/ocontext.c
@@ -0,0 +1,1217 @@
+#include <sepol/ocontext.h>
+
+#include <sepol/policydb/context.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "context.h"
+#include "debug.h"
+#include "initial_sids.h"
+
+/*
+ * Define the context accessor of an ocontext iterator: it converts
+ * context[CTX_IDX] of the most recently yielded node (iter->last) into
+ * a caller-owned sepol_context_t. netifcon has a second, message
+ * context at index 1.
+ */
+#define DEFINE_OCON_CONTEXT_GETTER(FN, ITER_TYPE, CTX_IDX)                    \
+	int FN(sepol_handle_t *handle, const ITER_TYPE *iter,                 \
+	       sepol_context_t **ctx)                                         \
+	{                                                                     \
+		if (!ctx)                                                     \
+			return STATUS_ERR;                                    \
+		*ctx = NULL;                                                  \
+		if (!iter || !iter->last) {                                   \
+			ERR(handle, "iterator has no current item");          \
+			return STATUS_ERR;                                    \
+		}                                                             \
+		return context_to_record(handle, iter->policydb,              \
+					 &iter->last->context[CTX_IDX], ctx); \
+	}
+
+static size_t ocon_list_count(const ocontext_t *c)
+{
+	size_t n = 0;
+	while (c) {
+		n++;
+		c = c->next;
+	}
+	return n;
+}
+
+static size_t genfscon_list_count(const genfs_t *g)
+{
+	size_t n = 0;
+	for (; g; g = g->next) {
+		for (const ocontext_t *c = g->head; c; c = c->next)
+			n++;
+	}
+	return n;
+}
+
+/* ---- Initial SID iterator ---- */
+
+struct sepol_isid_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	int target_platform;
+	size_t count;
+};
+
+int sepol_isid_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			   sepol_isid_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_isid_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_ISID];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+	tmp->target_platform = p->p.target_platform;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_isid_iter_destroy(sepol_isid_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_isid_iter_get_count(const sepol_isid_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_isid_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			 sepol_isid_iter_t *iter, uint32_t *sid, int *has_next)
+{
+	if (!iter || !sid || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*sid = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*sid = iter->cur->sid[0];
+	*has_next = 1;
+	iter->cur = iter->cur->next;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_isid_iter_get_context, sepol_isid_iter_t, 0)
+
+const char *sepol_isid_iter_get_name(const sepol_isid_iter_t *iter)
+{
+	uint32_t sid;
+
+	if (!iter || !iter->last)
+		return NULL;
+
+	sid = iter->last->sid[0];
+
+	if (iter->target_platform == SEPOL_TARGET_XEN) {
+		if (sid < XEN_SID_SZ)
+			return xen_sid_to_str[sid];
+		return NULL;
+	}
+
+	if (sid < SELINUX_SID_SZ)
+		return selinux_sid_to_str[sid];
+	return NULL;
+}
+
+/* ---- fs_use iterator ---- */
+
+struct sepol_fsuse_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_fsuse_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			    sepol_fsuse_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "fsuse requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_fsuse_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_FSUSE];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_fsuse_iter_destroy(sepol_fsuse_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_fsuse_iter_get_count(const sepol_fsuse_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_fsuse_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			  sepol_fsuse_iter_t *iter, const char **name,
+			  uint32_t *behavior, int *has_next)
+{
+	if (!iter || !name || !behavior || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*name = NULL;
+		*behavior = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*name = iter->cur->u.name;
+	*behavior = iter->cur->v.behavior;
+	iter->cur = iter->cur->next;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_fsuse_iter_get_context, sepol_fsuse_iter_t, 0)
+
+/* ---- genfscon iterator ---- */
+
+struct sepol_genfscon_iter {
+	const policydb_t *policydb;
+	const genfs_t *cur_genfs;
+	const ocontext_t *cur_ocon;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_genfscon_iter_create(sepol_handle_t *handle,
+			       const sepol_policydb_t *p,
+			       sepol_genfscon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_genfscon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	/*
+	 * No Xen rejection here, unlike the other SELinux-only families in
+	 * this file: those index ocontexts[] at a slot Xen reuses for a
+	 * different union member, so reading it on a Xen policy would
+	 * misinterpret the data. genfscon lives in its own p->genfs list,
+	 * which a Xen policy simply never populates, so the natural result
+	 * is an empty iterator rather than a misread one.
+	 */
+	tmp->cur_genfs = p->p.genfs;
+	while (tmp->cur_genfs && !tmp->cur_genfs->head)
+		tmp->cur_genfs = tmp->cur_genfs->next;
+	tmp->cur_ocon = tmp->cur_genfs ? tmp->cur_genfs->head : NULL;
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = genfscon_list_count(p->p.genfs);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_genfscon_iter_destroy(sepol_genfscon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_genfscon_iter_get_count(const sepol_genfscon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_genfscon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			     sepol_genfscon_iter_t *iter, const char **fstype,
+			     const char **path, uint32_t *sclass, int *has_next)
+{
+	if (!iter || !fstype || !path || !sclass || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur_ocon) {
+		iter->last = NULL;
+		*fstype = NULL;
+		*path = NULL;
+		*sclass = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur_ocon;
+	*fstype = iter->cur_genfs->fstype;
+	*path = iter->cur_ocon->u.name;
+	*sclass = iter->cur_ocon->v.sclass;
+
+	iter->cur_ocon = iter->cur_ocon->next;
+	if (!iter->cur_ocon) {
+		iter->cur_genfs = iter->cur_genfs->next;
+		while (iter->cur_genfs && !iter->cur_genfs->head)
+			iter->cur_genfs = iter->cur_genfs->next;
+		if (iter->cur_genfs)
+			iter->cur_ocon = iter->cur_genfs->head;
+	}
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_genfscon_iter_get_context,
+			   sepol_genfscon_iter_t, 0)
+
+/* ---- Xen pirqcon iterator ---- */
+
+struct sepol_pirqcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_pirqcon_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      sepol_pirqcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform != SEPOL_TARGET_XEN) {
+		ERR(handle, "pirqcon requires a Xen policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_pirqcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_XEN_PIRQ];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_pirqcon_iter_destroy(sepol_pirqcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_pirqcon_iter_get_count(const sepol_pirqcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_pirqcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			    sepol_pirqcon_iter_t *iter, uint32_t *irq,
+			    int *has_next)
+{
+	if (!iter || !irq || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*irq = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*irq = iter->cur->u.pirq;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_pirqcon_iter_get_context, sepol_pirqcon_iter_t,
+			   0)
+
+/* ---- Xen iomemcon iterator ---- */
+
+struct sepol_iomemcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_iomemcon_iter_create(sepol_handle_t *handle,
+			       const sepol_policydb_t *p,
+			       sepol_iomemcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform != SEPOL_TARGET_XEN) {
+		ERR(handle, "iomemcon requires a Xen policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_iomemcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_XEN_IOMEM];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_iomemcon_iter_destroy(sepol_iomemcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_iomemcon_iter_get_count(const sepol_iomemcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_iomemcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			     sepol_iomemcon_iter_t *iter, uint64_t *low_iomem,
+			     uint64_t *high_iomem, int *has_next)
+{
+	if (!iter || !low_iomem || !high_iomem || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*low_iomem = 0;
+		*high_iomem = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*low_iomem = iter->cur->u.iomem.low_iomem;
+	*high_iomem = iter->cur->u.iomem.high_iomem;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_iomemcon_iter_get_context,
+			   sepol_iomemcon_iter_t, 0)
+
+/* ---- Xen ioportcon iterator ---- */
+
+struct sepol_ioportcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_ioportcon_iter_create(sepol_handle_t *handle,
+				const sepol_policydb_t *p,
+				sepol_ioportcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform != SEPOL_TARGET_XEN) {
+		ERR(handle, "ioportcon requires a Xen policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_ioportcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_XEN_IOPORT];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_ioportcon_iter_destroy(sepol_ioportcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_ioportcon_iter_get_count(const sepol_ioportcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_ioportcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			      sepol_ioportcon_iter_t *iter,
+			      uint32_t *low_ioport, uint32_t *high_ioport,
+			      int *has_next)
+{
+	if (!iter || !low_ioport || !high_ioport || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*low_ioport = 0;
+		*high_ioport = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*low_ioport = iter->cur->u.ioport.low_ioport;
+	*high_ioport = iter->cur->u.ioport.high_ioport;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_ioportcon_iter_get_context,
+			   sepol_ioportcon_iter_t, 0)
+
+/* ---- Xen pcidevicecon iterator ---- */
+
+struct sepol_pcidevicecon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_pcidevicecon_iter_create(sepol_handle_t *handle,
+				   const sepol_policydb_t *p,
+				   sepol_pcidevicecon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform != SEPOL_TARGET_XEN) {
+		ERR(handle, "pcidevicecon requires a Xen policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_pcidevicecon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_XEN_PCIDEVICE];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_pcidevicecon_iter_destroy(sepol_pcidevicecon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_pcidevicecon_iter_get_count(const sepol_pcidevicecon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_pcidevicecon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+				 sepol_pcidevicecon_iter_t *iter,
+				 uint32_t *device, int *has_next)
+{
+	if (!iter || !device || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*device = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*device = iter->cur->u.device;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_pcidevicecon_iter_get_context,
+			   sepol_pcidevicecon_iter_t, 0)
+
+/* ---- Xen devicetreecon iterator ---- */
+
+struct sepol_devicetreecon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_devicetreecon_iter_create(sepol_handle_t *handle,
+				    const sepol_policydb_t *p,
+				    sepol_devicetreecon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform != SEPOL_TARGET_XEN) {
+		ERR(handle, "devicetreecon requires a Xen policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_devicetreecon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_XEN_DEVICETREE];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_devicetreecon_iter_destroy(sepol_devicetreecon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t
+sepol_devicetreecon_iter_get_count(const sepol_devicetreecon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_devicetreecon_iter_next(sepol_handle_t *handle
+				  __attribute__((unused)),
+				  sepol_devicetreecon_iter_t *iter,
+				  const char **path, int *has_next)
+{
+	if (!iter || !path || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*path = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*path = iter->cur->u.name;
+	iter->cur = iter->cur->next;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_devicetreecon_iter_get_context,
+			   sepol_devicetreecon_iter_t, 0)
+
+/* ---- portcon iterator ---- */
+
+struct sepol_portcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_portcon_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      sepol_portcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "portcon requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_portcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_PORT];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_portcon_iter_destroy(sepol_portcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_portcon_iter_get_count(const sepol_portcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_portcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			    sepol_portcon_iter_t *iter, uint8_t *protocol,
+			    uint16_t *low_port, uint16_t *high_port,
+			    int *has_next)
+{
+	if (!iter || !protocol || !low_port || !high_port || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*protocol = 0;
+		*low_port = 0;
+		*high_port = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*protocol = iter->cur->u.port.protocol;
+	*low_port = iter->cur->u.port.low_port;
+	*high_port = iter->cur->u.port.high_port;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_portcon_iter_get_context, sepol_portcon_iter_t,
+			   0)
+
+/* ---- netifcon iterator ---- */
+
+struct sepol_netifcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_netifcon_iter_create(sepol_handle_t *handle,
+			       const sepol_policydb_t *p,
+			       sepol_netifcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "netifcon requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_netifcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_NETIF];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_netifcon_iter_destroy(sepol_netifcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_netifcon_iter_get_count(const sepol_netifcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_netifcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			     sepol_netifcon_iter_t *iter, const char **name,
+			     int *has_next)
+{
+	if (!iter || !name || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*name = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*name = iter->cur->u.name;
+	iter->cur = iter->cur->next;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_netifcon_iter_get_context,
+			   sepol_netifcon_iter_t, 0)
+DEFINE_OCON_CONTEXT_GETTER(sepol_netifcon_iter_get_msg_context,
+			   sepol_netifcon_iter_t, 1)
+
+/* ---- nodecon IPv4 iterator ---- */
+
+struct sepol_nodecon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_nodecon_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			      sepol_nodecon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "nodecon requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_nodecon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_NODE];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_nodecon_iter_destroy(sepol_nodecon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_nodecon_iter_get_count(const sepol_nodecon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_nodecon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			    sepol_nodecon_iter_t *iter, uint32_t *addr,
+			    uint32_t *mask, int *has_next)
+{
+	if (!iter || !addr || !mask || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*addr = 0;
+		*mask = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*addr = iter->cur->u.node.addr;
+	*mask = iter->cur->u.node.mask;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_nodecon_iter_get_context, sepol_nodecon_iter_t,
+			   0)
+
+/* ---- nodecon6 IPv6 iterator ---- */
+
+struct sepol_nodecon6_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_nodecon6_iter_create(sepol_handle_t *handle,
+			       const sepol_policydb_t *p,
+			       sepol_nodecon6_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "nodecon6 requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_nodecon6_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_NODE6];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_nodecon6_iter_destroy(sepol_nodecon6_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_nodecon6_iter_get_count(const sepol_nodecon6_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_nodecon6_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			     sepol_nodecon6_iter_t *iter, const uint32_t **addr,
+			     const uint32_t **mask, int *has_next)
+{
+	if (!iter || !addr || !mask || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*addr = NULL;
+		*mask = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*addr = iter->cur->u.node6.addr;
+	*mask = iter->cur->u.node6.mask;
+	iter->cur = iter->cur->next;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_nodecon6_iter_get_context,
+			   sepol_nodecon6_iter_t, 0)
+
+/* ---- ibpkeycon iterator ---- */
+
+struct sepol_ibpkeycon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_ibpkeycon_iter_create(sepol_handle_t *handle,
+				const sepol_policydb_t *p,
+				sepol_ibpkeycon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "ibpkeycon requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_ibpkeycon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_IBPKEY];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_ibpkeycon_iter_destroy(sepol_ibpkeycon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_ibpkeycon_iter_get_count(const sepol_ibpkeycon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_ibpkeycon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			      sepol_ibpkeycon_iter_t *iter,
+			      uint64_t *subnet_prefix, uint16_t *low_pkey,
+			      uint16_t *high_pkey, int *has_next)
+{
+	if (!iter || !subnet_prefix || !low_pkey || !high_pkey || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*subnet_prefix = 0;
+		*low_pkey = 0;
+		*high_pkey = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*subnet_prefix = iter->cur->u.ibpkey.subnet_prefix;
+	*low_pkey = iter->cur->u.ibpkey.low_pkey;
+	*high_pkey = iter->cur->u.ibpkey.high_pkey;
+	iter->cur = iter->cur->next;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_ibpkeycon_iter_get_context,
+			   sepol_ibpkeycon_iter_t, 0)
+
+/* ---- ibendportcon iterator ---- */
+
+struct sepol_ibendportcon_iter {
+	const policydb_t *policydb;
+	const ocontext_t *cur;
+	const ocontext_t *last;
+	size_t count;
+};
+
+int sepol_ibendportcon_iter_create(sepol_handle_t *handle,
+				   const sepol_policydb_t *p,
+				   sepol_ibendportcon_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	if (p->p.target_platform == SEPOL_TARGET_XEN) {
+		ERR(handle, "ibendportcon requires a SELinux policy");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_ibendportcon_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.ocontexts[OCON_IBENDPORT];
+	tmp->last = NULL;
+	tmp->policydb = &p->p;
+
+	tmp->count = ocon_list_count(tmp->cur);
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_ibendportcon_iter_destroy(sepol_ibendportcon_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_ibendportcon_iter_get_count(const sepol_ibendportcon_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_ibendportcon_iter_next(sepol_handle_t *handle __attribute__((unused)),
+				 sepol_ibendportcon_iter_t *iter,
+				 const char **dev_name, uint8_t *port,
+				 int *has_next)
+{
+	if (!iter || !dev_name || !port || !has_next)
+		return STATUS_ERR;
+
+	*has_next = 0;
+
+	if (!iter->cur) {
+		iter->last = NULL;
+		*dev_name = NULL;
+		*port = 0;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last = iter->cur;
+	*dev_name = iter->cur->u.ibendport.dev_name;
+	*port = iter->cur->u.ibendport.port;
+	iter->cur = iter->cur->next;
+
+	*has_next = 1;
+	return STATUS_SUCCESS;
+}
+
+DEFINE_OCON_CONTEXT_GETTER(sepol_ibendportcon_iter_get_context,
+			   sepol_ibendportcon_iter_t, 0)
-- 
2.56.1

