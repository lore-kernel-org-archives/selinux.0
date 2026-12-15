Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375011;
	b=xnITZGAruEz+HHyBon6F30QbhJEITvMz0OV7l+CFzPoZZeTCRAFx4P/KUzcEtg60omBo
	 Tv2fmqihgHt4mvrOidiGps4mKrunsryIKTSaGlg0QGLozwSNJ6eBdwFLAO0smm7Mno0fZ
	 OjYXZNjyG6IuqIONOJu4C2q9jTK2JnGcINnxE+tw82lBOiKc+4NZIsNgM4ytZ24XSjKHo
	 IHGuMjZevaZNm6RGlRvBd2fjW0RRxZ5vdJRbsKs18HHVZNaZn2+RoImAfFXPnokJwFi0W
	 5Udk7YssOon3TFpsIgosy6kfsHN62j8R8PEJGlPstNVj/Vg0dYRH6FDPV4HIuLERhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375011;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=aaSaYCCVR2brJxrR7SEYh6Q5n4Zau1m/MFdX5e6G7UE=;
	b=jU3ZPMKuKJGbagoSIVMXVR0f7aNGBVm2nF56/GtgAB8XpvHfR4Iqlpkpsv+b38snjdCE
	 x3LHlJ+f95oj+7Zcqy0Cqgx7YcuCXm9rutS3+RCxDY218VVdpsZc/lzp3lXMzpvNX7UkM
	 Mqepgoei1Az9m32e/F+6wdnueH4nPI4Uefn9NV/wK8NxOs+/IEhn3YWBr5BKTw1NhSLxb
	 WPBW8LTbr1NjR5oeRJsWIeQ6+N11ySG8g4lUJ2QHiczEcqYo6J7gxSVdYXLb7t08GgWXN
	 /fV19f6MQETkiIaN1v8X+8Ne9KrOnEkxr+P9/4S+qmBrOmlYc4QtQHKQAcPWwLlHCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MpBsKxzB;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1731F606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1731F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MpBsKxzB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797375009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aaSaYCCVR2brJxrR7SEYh6Q5n4Zau1m/MFdX5e6G7UE=;
	b=MpBsKxzBVoQAnNg+ows/9973hutJ8ciH0HQ8hW2sX7VYMsHePYF82hl6ldHoyWpaJuWpWZ
	96/qd0+9i9JvSacwEjSr0MYqjuY+IgGRHc1nVu5dGu9CV6MRfUYryn51GsDFpZAzmOLmEG
	BBD3cIFGWLRotxRIyUB0dx4EoAlyCwo=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-367-CSx0tOCEM4CWzZz7sVRQuA-1; Tue,
 15 Dec 2026 22:50:07 +0000
X-MC-Unique: CSx0tOCEM4CWzZz7sVRQuA-1
X-Mimecast-MFC-AGG-ID: CSx0tOCEM4CWzZz7sVRQuA_1797375006
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 990761800471
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:06 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id ED3CE195608B
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 22:50:05 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v5 14/17] libsepol: add filename transition, permissive, polcap, range transition, and role rule iterators
Date: Tue, 15 Dec 2026 23:49:45 +0100
Message-ID: <20261215224949.306324-15-jjanasek@redhat.com>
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

Add sepol_filename_trans_iter for filename_trans rules,
sepol_permissive_iter for permissive types, sepol_polcap_iter for
policy capabilities, and sepol_range_trans_iter for MLS range
transition rules, with sepol_range_trans_iter_get_low_sens()/
_high_sens() and _get_low_cat()/_get_high_cat() to reach the level
endpoints; the category accessors hand back a sepol_cat_set_iter.

sepol_polcap_getname() and sepol_polcap_getnum() are not new here.
They have been exported since LIBSEPOL_1.1 and are unchanged; a caller
that needs them includes <sepol/policydb/polcaps.h>. The new
<sepol/polcap.h> does not include it, so that <sepol/sepol.h> does not
pull the internal POLICYDB_CAP_* names into the public namespace.

Add two separate role-rule iterators: sepol_role_allow_iter for
role-allow rules and sepol_role_trans_iter for role-transition rules.
They are kept apart because the two rule kinds carry different
operands - a role-transition additionally has a target type and a
target class - so a single iterator would have to leave fields
unset for half its items.

sepol_filename_trans_iter_get_count() walks the table rather than
reading policydb_t::filename_trans_count, so the snapshot is
guaranteed to match what the iterator yields: the iterator emits one
item per set bit of each datum's stypes ebitmap, which is the same
walk. The policydb field is maintained separately by the insert and
read paths.

Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/filename_trans.h |  67 +++++++++
 libsepol/include/sepol/permissive.h     |  47 +++++++
 libsepol/include/sepol/polcap.h         |  67 +++++++++
 libsepol/include/sepol/range_trans.h    |  76 +++++++++++
 libsepol/include/sepol/role_rule.h      |  81 +++++++++++
 libsepol/src/filename_trans.c           | 172 ++++++++++++++++++++++++
 libsepol/src/permissive_iter.c          |  85 ++++++++++++
 libsepol/src/polcap_iter.c              |  87 ++++++++++++
 libsepol/src/range_trans.c              | 132 ++++++++++++++++++
 libsepol/src/role_rule.c                | 144 ++++++++++++++++++++
 10 files changed, 958 insertions(+)
 create mode 100644 libsepol/include/sepol/filename_trans.h
 create mode 100644 libsepol/include/sepol/permissive.h
 create mode 100644 libsepol/include/sepol/polcap.h
 create mode 100644 libsepol/include/sepol/range_trans.h
 create mode 100644 libsepol/include/sepol/role_rule.h
 create mode 100644 libsepol/src/filename_trans.c
 create mode 100644 libsepol/src/permissive_iter.c
 create mode 100644 libsepol/src/polcap_iter.c
 create mode 100644 libsepol/src/range_trans.c
 create mode 100644 libsepol/src/role_rule.c

diff --git a/libsepol/include/sepol/filename_trans.h b/libsepol/include/sepol/filename_trans.h
new file mode 100644
index 00000000..db4ca0eb
--- /dev/null
+++ b/libsepol/include/sepol/filename_trans.h
@@ -0,0 +1,67 @@
+#ifndef _SEPOL_FILENAME_TRANS_H_
+#define _SEPOL_FILENAME_TRANS_H_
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
+struct sepol_filename_trans_iter;
+typedef struct sepol_filename_trans_iter sepol_filename_trans_iter_t;
+
+/*
+ * Effectively kernel-format only, with one caveat. filename_trans is
+ * serialized only for POLICY_KERN, so a POLICY_BASE/POLICY_MOD policydb
+ * read back from a compiled module has an empty table -- filename
+ * transitions live on per-decl lists instead -- and this iterator
+ * yields nothing. Expand/link to a kernel policydb before using it for
+ * analysis.
+ *
+ * The caveat is a policydb taken straight from the policy parser rather
+ * than from policydb_read(): checkpolicy's define_filename_trans()
+ * calls policydb_filetrans_insert() during parsing whatever the policy
+ * type, so such a policydb can already have entries here. Do not treat
+ * "POLICY_BASE/POLICY_MOD" as a guarantee of emptiness.
+ *
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal symbol table) and may change between library versions or
+ * policydb loads; callers must not rely on it matching declaration order
+ * or being stable across calls.
+ *
+ * get_count is an O(1) snapshot taken at *_create(); it is not refreshed
+ * if the policydb mutates. A NULL iter returns 0.
+ */
+extern int sepol_filename_trans_iter_create(sepol_handle_t *handle,
+					    const sepol_policydb_t *p,
+					    sepol_filename_trans_iter_t **iter);
+
+extern void
+sepol_filename_trans_iter_destroy(sepol_filename_trans_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a filename transition was produced (type/class values are 1-based), or
+ * 0 when the iterator is exhausted (value outs may be zeroed). Returns
+ * non-zero on error.
+ *
+ * *filename points at the policydb's own copy of the name; it is
+ * borrowed, must not be freed by the caller, and is only valid for as
+ * long as the policydb is.
+ */
+extern int sepol_filename_trans_iter_next(
+	sepol_handle_t *handle, sepol_filename_trans_iter_t *iter,
+	uint32_t *source_type, uint32_t *target_type, uint32_t *target_class,
+	const char **filename, uint32_t *default_type, int *has_next);
+
+extern size_t
+sepol_filename_trans_iter_get_count(const sepol_filename_trans_iter_t *iter);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/permissive.h b/libsepol/include/sepol/permissive.h
new file mode 100644
index 00000000..1ece0c43
--- /dev/null
+++ b/libsepol/include/sepol/permissive.h
@@ -0,0 +1,47 @@
+#ifndef _SEPOL_PERMISSIVE_H_
+#define _SEPOL_PERMISSIVE_H_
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
+typedef struct sepol_permissive_iter sepol_permissive_iter_t;
+
+/*
+ * Kernel-format only: permissive_map is populated by policydb_read() and
+ * by expand_module(). A POLICY_BASE/POLICY_MOD policydb that has only
+ * been parsed carries its permissive declarations on the type flags and
+ * leaves this bitmap empty, so this iterator silently yields nothing.
+ * Expand/link to a kernel policydb before using it for analysis.
+ */
+extern int sepol_permissive_iter_create(sepol_handle_t *handle,
+					const sepol_policydb_t *p,
+					sepol_permissive_iter_t **iter);
+
+extern void sepol_permissive_iter_destroy(sepol_permissive_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t
+sepol_permissive_iter_get_count(const sepol_permissive_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a permissive type was produced (*type_value is the 1-based type value,
+ * matching sepol_type_query()/type_datum_t.s.value), or 0 when the
+ * iterator is exhausted (*type_value is left unspecified). Returns
+ * non-zero on error.
+ */
+extern int sepol_permissive_iter_next(sepol_handle_t *handle,
+				      sepol_permissive_iter_t *iter,
+				      uint32_t *type_value, int *has_next);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/polcap.h b/libsepol/include/sepol/polcap.h
new file mode 100644
index 00000000..b379a949
--- /dev/null
+++ b/libsepol/include/sepol/polcap.h
@@ -0,0 +1,67 @@
+#ifndef _SEPOL_POLCAP_H_
+#define _SEPOL_POLCAP_H_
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
+typedef struct sepol_polcap_iter sepol_polcap_iter_t;
+
+/*
+ * Unlike permissive types, policy capabilities are not kernel-format
+ * only: policydb_write() and policydb_read() both handle policycaps
+ * unconditionally, for every policy_type, and checkpolicy's
+ * define_polcap() sets the bits at parse time regardless of whether it
+ * is building a base, a module or a kernel policy. So this iterator can
+ * legitimately yield capabilities from a POLICY_BASE/POLICY_MOD
+ * policydb, including one read back from a compiled .pp.
+ *
+ * It is still empty on a policydb that has only been through
+ * sepol_policydb_create(), like every other iterator here; see
+ * "Introspecting a policydb that has not been populated" in
+ * sepol/policydb.h.
+ */
+extern int sepol_polcap_iter_create(sepol_handle_t *handle,
+				    const sepol_policydb_t *p,
+				    sepol_polcap_iter_t **iter);
+
+extern void sepol_polcap_iter_destroy(sepol_polcap_iter_t *iter);
+
+/* O(1) snapshot taken at *_create(); not refreshed if the policydb mutates. NULL iter returns 0. */
+extern size_t sepol_polcap_iter_get_count(const sepol_polcap_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a capability was produced (*cap_num is a 0-based POLICYDB_CAP_*
+ * number), or 0 when the iterator is exhausted, in which case *cap_num
+ * is set to 0 and *cap_name to NULL. Returns non-zero on error. Note
+ * that 0 is a valid capability number, so exhaustion must be detected
+ * via *has_next, not via *cap_num.
+ *
+ * *cap_name may be NULL even when *has_next is 1: a policy built against
+ * a newer libsepol can set a capability bit this build has no name for
+ * (sepol_polcap_getname() returns NULL above POLICYDB_CAP_MAX). The
+ * capability is still reported, because *cap_num is meaningful and
+ * dropping it would silently hide it. Always check *cap_name before
+ * dereferencing it.
+ */
+extern int sepol_polcap_iter_next(sepol_handle_t *handle,
+				  sepol_polcap_iter_t *iter, uint32_t *cap_num,
+				  const char **cap_name, int *has_next);
+
+/*
+ * sepol_polcap_getnum()/sepol_polcap_getname(), which convert between a
+ * capability number and its name, are declared in
+ * <sepol/policydb/polcaps.h>.
+ */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/range_trans.h b/libsepol/include/sepol/range_trans.h
new file mode 100644
index 00000000..d28598cb
--- /dev/null
+++ b/libsepol/include/sepol/range_trans.h
@@ -0,0 +1,76 @@
+#ifndef _SEPOL_RANGE_TRANS_H_
+#define _SEPOL_RANGE_TRANS_H_
+
+#include <sepol/cat_set.h>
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
+ * NOTE on sepol_cat_set_iter_t **cat_iter parameters below: see the
+ * ownership contract documented in cat_set.h. On success the callee sets
+ * *cat_iter to a new, caller-owned iterator that must be freed with
+ * sepol_cat_set_iter_destroy(), except that it sets it to NULL when there is
+ * no category set to walk, such as before the first _next() call or once the
+ * iterator is exhausted.
+ */
+
+typedef struct sepol_range_trans_iter sepol_range_trans_iter_t;
+
+/*
+ * Kernel-format only: range_tr is populated for POLICY_KERN policydbs.
+ * On a POLICY_BASE/POLICY_MOD (source/module) policydb the table is
+ * empty -- range transitions live on per-decl lists instead -- so this
+ * iterator silently yields nothing. Expand/link to a kernel policydb
+ * before using these iterators for analysis.
+ *
+ * Iteration order is unspecified (currently hash-bucket order of the
+ * internal symbol table) and may change between library versions or
+ * policydb loads; callers must not rely on it matching declaration order
+ * or being stable across calls.
+ *
+ * get_count is an O(1) snapshot taken at *_create(); it is not refreshed
+ * if the policydb mutates. A NULL iter returns 0.
+ */
+extern int sepol_range_trans_iter_create(sepol_handle_t *handle,
+					 const sepol_policydb_t *p,
+					 sepol_range_trans_iter_t **iter);
+
+extern void sepol_range_trans_iter_destroy(sepol_range_trans_iter_t *iter);
+
+extern size_t
+sepol_range_trans_iter_get_count(const sepol_range_trans_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a range transition was produced (type/class values are 1-based), or 0
+ * when the iterator is exhausted (value outs may be zeroed). Returns
+ * non-zero on error.
+ */
+extern int sepol_range_trans_iter_next(sepol_handle_t *handle,
+				       sepol_range_trans_iter_t *iter,
+				       uint32_t *source_type,
+				       uint32_t *target_type,
+				       uint32_t *target_class, int *has_next);
+
+extern uint32_t
+sepol_range_trans_iter_get_low_sens(const sepol_range_trans_iter_t *iter);
+extern uint32_t
+sepol_range_trans_iter_get_high_sens(const sepol_range_trans_iter_t *iter);
+extern int
+sepol_range_trans_iter_get_low_cat(const sepol_range_trans_iter_t *iter,
+				   sepol_cat_set_iter_t **cat_iter);
+extern int
+sepol_range_trans_iter_get_high_cat(const sepol_range_trans_iter_t *iter,
+				    sepol_cat_set_iter_t **cat_iter);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/include/sepol/role_rule.h b/libsepol/include/sepol/role_rule.h
new file mode 100644
index 00000000..034dca90
--- /dev/null
+++ b/libsepol/include/sepol/role_rule.h
@@ -0,0 +1,81 @@
+#ifndef _SEPOL_ROLE_RULE_H_
+#define _SEPOL_ROLE_RULE_H_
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
+/*
+ * Effectively kernel-format only, with one caveat. role_allow and
+ * role_tr are serialized only for POLICY_KERN, so a
+ * POLICY_BASE/POLICY_MOD policydb read back from a compiled module has
+ * empty lists -- role allow/transition rules live on per-decl lists
+ * instead -- and these iterators yield nothing. Expand/link to a kernel
+ * policydb before using them for analysis.
+ *
+ * The caveat is a policydb taken straight from the policy parser rather
+ * than from policydb_read(): checkpolicy's define_role_trans() appends
+ * to policydb->role_tr during parsing whatever the policy type, so such
+ * a policydb can already have role_transition entries here. (role_allow
+ * has no such path; define_role_allow() only builds decl rule lists.)
+ * Do not treat "POLICY_BASE/POLICY_MOD" as a guarantee of emptiness.
+ *
+ * get_count is an O(1) snapshot taken at *_create(); it is not refreshed
+ * if the policydb mutates. A NULL iter returns 0.
+ */
+
+typedef struct sepol_role_allow_iter sepol_role_allow_iter_t;
+
+extern int sepol_role_allow_iter_create(sepol_handle_t *handle,
+					const sepol_policydb_t *p,
+					sepol_role_allow_iter_t **iter);
+
+extern void sepol_role_allow_iter_destroy(sepol_role_allow_iter_t *iter);
+
+extern size_t
+sepol_role_allow_iter_get_count(const sepol_role_allow_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a role-allow rule was produced (role values are 1-based), or 0 when
+ * the iterator is exhausted (value outs may be zeroed). Returns
+ * non-zero on error.
+ */
+extern int sepol_role_allow_iter_next(sepol_handle_t *handle,
+				      sepol_role_allow_iter_t *iter,
+				      uint32_t *role, uint32_t *new_role,
+				      int *has_next);
+
+typedef struct sepol_role_trans_iter sepol_role_trans_iter_t;
+
+extern int sepol_role_trans_iter_create(sepol_handle_t *handle,
+					const sepol_policydb_t *p,
+					sepol_role_trans_iter_t **iter);
+
+extern void sepol_role_trans_iter_destroy(sepol_role_trans_iter_t *iter);
+
+extern size_t
+sepol_role_trans_iter_get_count(const sepol_role_trans_iter_t *iter);
+
+/*
+ * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 when
+ * a role-transition rule was produced (role/type/class values are
+ * 1-based), or 0 when the iterator is exhausted (value outs may be
+ * zeroed). Returns non-zero on error.
+ */
+extern int sepol_role_trans_iter_next(sepol_handle_t *handle,
+				      sepol_role_trans_iter_t *iter,
+				      uint32_t *role, uint32_t *type,
+				      uint32_t *tclass, uint32_t *new_role,
+				      int *has_next);
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif
diff --git a/libsepol/src/filename_trans.c b/libsepol/src/filename_trans.c
new file mode 100644
index 00000000..35ab63d2
--- /dev/null
+++ b/libsepol/src/filename_trans.c
@@ -0,0 +1,172 @@
+#include <sepol/filename_trans.h>
+
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+#include "iter_helpers.h"
+
+struct sepol_filename_trans_iter {
+	hashtab_iter_t ht_iter;
+	const filename_trans_key_t *cur_key;
+	const filename_trans_datum_t *cur_datum;
+	ebitmap_node_t *stype_node;
+	uint32_t stype_bit;
+	uint32_t stype_highbit;
+	size_t count;
+};
+
+/*
+ * Counted here rather than read from policydb_t::filename_trans_count so
+ * the snapshot is guaranteed to match what this iterator will actually
+ * yield: the iterator enumerates one item per set bit of each datum's
+ * stypes ebitmap, which is the same walk performed below. The policydb
+ * field is maintained separately, by the insert and read paths.
+ */
+static size_t filename_trans_count(hashtab_t table)
+{
+	size_t n = 0;
+	hashtab_iter_t ht;
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	if (!table)
+		return 0;
+
+	hashtab_iter_init(table, &ht);
+	for (;;) {
+		hashtab_iter_next(&ht, &hkey, &hdatum);
+		if (!hkey)
+			break;
+		for (const filename_trans_datum_t *d =
+			     (const filename_trans_datum_t *)hdatum;
+		     d; d = d->next) {
+			ebitmap_node_t *node;
+			uint32_t bit;
+			ebitmap_for_each_positive_bit(&d->stypes, node, bit)
+				n++;
+		}
+	}
+	return n;
+}
+
+static void init_ebitmap_walk(sepol_filename_trans_iter_t *iter,
+			      const ebitmap_t *e)
+{
+	iter->stype_bit = ebitmap_start(e, &iter->stype_node);
+	iter->stype_highbit = ebitmap_length(e);
+}
+
+static void advance(sepol_filename_trans_iter_t *iter)
+{
+	for (;;) {
+		if (iter->cur_datum &&
+		    ebitmap_find_next_set_bit(&iter->stype_node,
+					      &iter->stype_bit,
+					      iter->stype_highbit))
+			return;
+
+		if (iter->cur_datum && iter->cur_datum->next) {
+			iter->cur_datum = iter->cur_datum->next;
+			init_ebitmap_walk(iter, &iter->cur_datum->stypes);
+			continue;
+		}
+
+		hashtab_key_t hkey;
+		hashtab_datum_t hdatum;
+		hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+		if (!hkey) {
+			iter->cur_key = NULL;
+			iter->cur_datum = NULL;
+			return;
+		}
+
+		iter->cur_key = (const filename_trans_key_t *)hkey;
+		iter->cur_datum = (const filename_trans_datum_t *)hdatum;
+		init_ebitmap_walk(iter, &iter->cur_datum->stypes);
+	}
+}
+
+int sepol_filename_trans_iter_create(sepol_handle_t *handle,
+				     const sepol_policydb_t *p,
+				     sepol_filename_trans_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_filename_trans_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	hashtab_iter_init(p->p.filename_trans, &tmp->ht_iter);
+	tmp->cur_key = NULL;
+	tmp->cur_datum = NULL;
+	tmp->stype_node = NULL;
+	tmp->stype_bit = 0;
+	tmp->stype_highbit = 0;
+
+	tmp->count = filename_trans_count(p->p.filename_trans);
+
+	advance(tmp);
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_filename_trans_iter_destroy(sepol_filename_trans_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t
+sepol_filename_trans_iter_get_count(const sepol_filename_trans_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_filename_trans_iter_next(sepol_handle_t *handle
+				   __attribute__((unused)),
+				   sepol_filename_trans_iter_t *iter,
+				   uint32_t *source_type, uint32_t *target_type,
+				   uint32_t *target_class,
+				   const char **filename,
+				   uint32_t *default_type, int *has_next)
+{
+	if (!iter || !source_type || !target_type || !target_class ||
+	    !filename || !default_type || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur_key) {
+		*source_type = 0;
+		*target_type = 0;
+		*target_class = 0;
+		*filename = NULL;
+		*default_type = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*source_type = iter->stype_bit + 1;
+	*target_type = iter->cur_key->ttype;
+	*target_class = iter->cur_key->tclass;
+	*filename = iter->cur_key->name;
+	*default_type = iter->cur_datum->otype;
+	*has_next = 1;
+
+	iter->stype_bit = ebitmap_next(&iter->stype_node, iter->stype_bit);
+	advance(iter);
+
+	return STATUS_SUCCESS;
+}
diff --git a/libsepol/src/permissive_iter.c b/libsepol/src/permissive_iter.c
new file mode 100644
index 00000000..0d3b0efe
--- /dev/null
+++ b/libsepol/src/permissive_iter.c
@@ -0,0 +1,85 @@
+#include <sepol/permissive.h>
+
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+#include "iter_helpers.h"
+
+struct sepol_permissive_iter {
+	const ebitmap_t *map;
+	ebitmap_node_t *node;
+	uint32_t bit;
+	uint32_t highbit;
+	size_t count;
+};
+
+int sepol_permissive_iter_create(sepol_handle_t *handle,
+				 const sepol_policydb_t *p,
+				 sepol_permissive_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_permissive_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->map = &p->p.permissive_map;
+	tmp->bit = ebitmap_start(tmp->map, &tmp->node);
+	tmp->highbit = ebitmap_length(tmp->map);
+
+	tmp->count = 0;
+	{
+		ebitmap_node_t *n;
+		uint32_t bit;
+		ebitmap_for_each_positive_bit(tmp->map, n, bit)
+			tmp->count++;
+	}
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_permissive_iter_destroy(sepol_permissive_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_permissive_iter_get_count(const sepol_permissive_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_permissive_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			       sepol_permissive_iter_t *iter,
+			       uint32_t *type_value, int *has_next)
+{
+	if (!iter || !type_value || !has_next)
+		return STATUS_ERR;
+
+	if (!ebitmap_find_next_set_bit(&iter->node, &iter->bit,
+				       iter->highbit)) {
+		*type_value = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*type_value = iter->bit;
+	*has_next = 1;
+
+	iter->bit = ebitmap_next(&iter->node, iter->bit);
+
+	return STATUS_SUCCESS;
+}
diff --git a/libsepol/src/polcap_iter.c b/libsepol/src/polcap_iter.c
new file mode 100644
index 00000000..d880aa2c
--- /dev/null
+++ b/libsepol/src/polcap_iter.c
@@ -0,0 +1,87 @@
+#include <sepol/polcap.h>
+
+#include <sepol/policydb/ebitmap.h>
+#include <sepol/policydb/polcaps.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+#include "iter_helpers.h"
+
+struct sepol_polcap_iter {
+	const ebitmap_t *caps;
+	ebitmap_node_t *node;
+	uint32_t bit;
+	uint32_t highbit;
+	size_t count;
+};
+
+int sepol_polcap_iter_create(sepol_handle_t *handle, const sepol_policydb_t *p,
+			     sepol_polcap_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_polcap_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->caps = &p->p.policycaps;
+	tmp->bit = ebitmap_start(tmp->caps, &tmp->node);
+	tmp->highbit = ebitmap_length(tmp->caps);
+
+	tmp->count = 0;
+	{
+		ebitmap_node_t *n;
+		uint32_t bit;
+		ebitmap_for_each_positive_bit(tmp->caps, n, bit)
+			tmp->count++;
+	}
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_polcap_iter_destroy(sepol_polcap_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_polcap_iter_get_count(const sepol_polcap_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_polcap_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			   sepol_polcap_iter_t *iter, uint32_t *cap_num,
+			   const char **cap_name, int *has_next)
+{
+	if (!iter || !cap_num || !cap_name || !has_next)
+		return STATUS_ERR;
+
+	if (!ebitmap_find_next_set_bit(&iter->node, &iter->bit,
+				       iter->highbit)) {
+		*cap_num = 0;
+		*cap_name = NULL;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*cap_num = iter->bit;
+	*cap_name = sepol_polcap_getname(iter->bit);
+	*has_next = 1;
+
+	iter->bit = ebitmap_next(&iter->node, iter->bit);
+
+	return STATUS_SUCCESS;
+}
diff --git a/libsepol/src/range_trans.c b/libsepol/src/range_trans.c
new file mode 100644
index 00000000..4930df82
--- /dev/null
+++ b/libsepol/src/range_trans.c
@@ -0,0 +1,132 @@
+#include <sepol/range_trans.h>
+
+#include <sepol/policydb/hashtab.h>
+#include <sepol/policydb/mls_types.h>
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "cat_set_internal.h"
+#include "iter_helpers.h"
+#include "debug.h"
+
+struct sepol_range_trans_iter {
+	hashtab_iter_t ht_iter;
+	const range_trans_t *last_key;
+	const mls_range_t *last_range;
+	size_t count;
+};
+
+int sepol_range_trans_iter_create(sepol_handle_t *handle,
+				  const sepol_policydb_t *p,
+				  sepol_range_trans_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_range_trans_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	hashtab_iter_init(p->p.range_tr, &tmp->ht_iter);
+	tmp->last_key = NULL;
+	tmp->last_range = NULL;
+	tmp->count = p->p.range_tr ? p->p.range_tr->nel : 0;
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_range_trans_iter_destroy(sepol_range_trans_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_range_trans_iter_get_count(const sepol_range_trans_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_range_trans_iter_next(sepol_handle_t *handle __attribute__((unused)),
+				sepol_range_trans_iter_t *iter,
+				uint32_t *source_type, uint32_t *target_type,
+				uint32_t *target_class, int *has_next)
+{
+	if (!iter || !source_type || !target_type || !target_class || !has_next)
+		return STATUS_ERR;
+
+	hashtab_key_t hkey;
+	hashtab_datum_t hdatum;
+
+	hashtab_iter_next(&iter->ht_iter, &hkey, &hdatum);
+	if (!hkey) {
+		*source_type = 0;
+		*target_type = 0;
+		*target_class = 0;
+		*has_next = 0;
+		iter->last_key = NULL;
+		iter->last_range = NULL;
+		return STATUS_SUCCESS;
+	}
+
+	iter->last_key = (const range_trans_t *)hkey;
+	iter->last_range = (const mls_range_t *)hdatum;
+
+	*source_type = iter->last_key->source_type;
+	*target_type = iter->last_key->target_type;
+	*target_class = iter->last_key->target_class;
+	*has_next = 1;
+
+	return STATUS_SUCCESS;
+}
+
+uint32_t
+sepol_range_trans_iter_get_low_sens(const sepol_range_trans_iter_t *iter)
+{
+	if (!iter || !iter->last_range)
+		return 0;
+	return iter->last_range->level[0].sens;
+}
+
+uint32_t
+sepol_range_trans_iter_get_high_sens(const sepol_range_trans_iter_t *iter)
+{
+	if (!iter || !iter->last_range)
+		return 0;
+	return iter->last_range->level[1].sens;
+}
+
+int sepol_range_trans_iter_get_low_cat(const sepol_range_trans_iter_t *iter,
+				       sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+	if (!iter || !iter->last_range) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&iter->last_range->level[0].cat,
+						cat_iter);
+}
+
+int sepol_range_trans_iter_get_high_cat(const sepol_range_trans_iter_t *iter,
+					sepol_cat_set_iter_t **cat_iter)
+{
+	if (!cat_iter)
+		return STATUS_ERR;
+	if (!iter || !iter->last_range) {
+		*cat_iter = NULL;
+		return STATUS_SUCCESS;
+	}
+	return cat_set_iter_create_from_ebitmap(&iter->last_range->level[1].cat,
+						cat_iter);
+}
diff --git a/libsepol/src/role_rule.c b/libsepol/src/role_rule.c
new file mode 100644
index 00000000..28d7db56
--- /dev/null
+++ b/libsepol/src/role_rule.c
@@ -0,0 +1,144 @@
+#include <sepol/role_rule.h>
+
+#include <sepol/policydb/policydb.h>
+#include <stddef.h>
+#include <stdlib.h>
+
+#include "debug.h"
+
+struct sepol_role_allow_iter {
+	const role_allow_t *cur;
+	size_t count;
+};
+
+int sepol_role_allow_iter_create(sepol_handle_t *handle,
+				 const sepol_policydb_t *p,
+				 sepol_role_allow_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_role_allow_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.role_allow;
+	tmp->count = 0;
+	for (const role_allow_t *r = tmp->cur; r; r = r->next)
+		tmp->count++;
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_role_allow_iter_destroy(sepol_role_allow_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_role_allow_iter_get_count(const sepol_role_allow_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_role_allow_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			       sepol_role_allow_iter_t *iter, uint32_t *role,
+			       uint32_t *new_role, int *has_next)
+{
+	if (!iter || !role || !new_role || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		*role = 0;
+		*new_role = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*role = iter->cur->role;
+	*new_role = iter->cur->new_role;
+	*has_next = 1;
+	iter->cur = iter->cur->next;
+
+	return STATUS_SUCCESS;
+}
+
+struct sepol_role_trans_iter {
+	const role_trans_t *cur;
+	size_t count;
+};
+
+int sepol_role_trans_iter_create(sepol_handle_t *handle,
+				 const sepol_policydb_t *p,
+				 sepol_role_trans_iter_t **iter)
+{
+	if (!iter)
+		return STATUS_ERR;
+	if (!p) {
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	sepol_role_trans_iter_t *tmp = malloc(sizeof(*tmp));
+	if (!tmp) {
+		ERR(handle, "out of memory");
+		*iter = NULL;
+		return STATUS_ERR;
+	}
+
+	tmp->cur = p->p.role_tr;
+	tmp->count = 0;
+	for (const role_trans_t *r = tmp->cur; r; r = r->next)
+		tmp->count++;
+
+	*iter = tmp;
+	return STATUS_SUCCESS;
+}
+
+void sepol_role_trans_iter_destroy(sepol_role_trans_iter_t *iter)
+{
+	free(iter);
+}
+
+size_t sepol_role_trans_iter_get_count(const sepol_role_trans_iter_t *iter)
+{
+	if (!iter)
+		return 0;
+	return iter->count;
+}
+
+int sepol_role_trans_iter_next(sepol_handle_t *handle __attribute__((unused)),
+			       sepol_role_trans_iter_t *iter, uint32_t *role,
+			       uint32_t *type, uint32_t *tclass,
+			       uint32_t *new_role, int *has_next)
+{
+	if (!iter || !role || !type || !tclass || !new_role || !has_next)
+		return STATUS_ERR;
+
+	if (!iter->cur) {
+		*role = 0;
+		*type = 0;
+		*tclass = 0;
+		*new_role = 0;
+		*has_next = 0;
+		return STATUS_SUCCESS;
+	}
+
+	*role = iter->cur->role;
+	*type = iter->cur->type;
+	*tclass = iter->cur->tclass;
+	*new_role = iter->cur->new_role;
+	*has_next = 1;
+	iter->cur = iter->cur->next;
+
+	return STATUS_SUCCESS;
+}
-- 
2.56.1

