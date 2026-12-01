Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115852;
	b=gTlMbuJTxNQCu/bkuWnIC3DBjC3/xkrv8F1ZANGrMRN3TYUn+BTKV1qo2x/NzW4pWwFH
	 ayp7Zu0He2MDkgp2uPPSPxorq1Lbair2MpVJxKPHWhahjdz12yGwKBA2Oywwqod95eF/W
	 L25N9TtiIW/HCxwdYgKV5rGy5LA/cV2woww6A+0O8ClD7y1zp+p6lyIKnn1FA6e0E2Z4P
	 25t9LlwbTFEInX6d7LtazqNF8UXjuRrEISRJWGviCwjmxJzsEiJycXbSaWkENkumPq54D
	 POgFNHOlJyVFCDumUQqD8CbzI6/zKlTiBt56uYQ9UNebwNJ1EU+zrM1FtAqgG3wzgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115852;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=zdfVsY5LLGb6zqy6sEuyUHedau1R+RhFTbKFVrkU9Vc=;
	b=hGe63LbNYI8/yCXcPALPIrIU3xL2uShW+a+jDWdONiH68C+6AxiXSFFHmm9SSAW4dihm
	 sj2ybeivjzWAnj71pESdD5sgk22Esnz93jZFs6BJGEqPtq9j18aY+kTmuHlgp/8NC7Hug
	 rrj+cK+/FrPGy3Z+8zx/+/ZjateqsjKJYZhpfD8vcvcJZ+ol89q8LEmC9VFCu24ZOG91k
	 ET22mLgM0oh/8Z4YW/KQAF7WPbe3lKQ/s8a/GAnlmljirNyIcY1vDci5bdN6zXJjyh6sP
	 O+ui98aTMuiqhIkn2P87q4ZyUvE7d1wV4rZj1jDjT8rYz99jgmx54OL601NadeHYTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fNI1kSB0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D7F606A327
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90D7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fNI1kSB0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796115851;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zdfVsY5LLGb6zqy6sEuyUHedau1R+RhFTbKFVrkU9Vc=;
	b=fNI1kSB0BfD2EQYG/29sWdOKQqe4YS+BCx58taFVB3aUM3njaha4uehTZzdYxoMgdMPs/+
	NHvNlK40rHUAc8BD7pvOLPOmTrQrnrg+SM9vxJE+9DdzxK1QQJbCd6+D1aDGFKZ6RQrQYz
	tCWkDU1FVNlFbNVKDOLMd5C8peQw91E=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-135-cbpMf5HIOWucX8XifJgVWw-1; Tue,
 1 Dec 2026 09:04:08 +0000
X-MC-Unique: cbpMf5HIOWucX8XifJgVWw-1
X-Mimecast-MFC-AGG-ID: cbpMf5HIOWucX8XifJgVWw_1796115847
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 63F331956060
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:07 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id AE33B1956064
	for <selinux@vger.kernel.org>; Tue,  1 Dec 2026 09:04:06 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v2 09/17] libsepol: add policy properties API and public constants
Date: Tue,  1 Dec 2026 10:03:46 +0100
Message-ID: <20261201090354.86511-10-jjanasek@redhat.com>
In-Reply-To: <20261201090354.86511-1-jjanasek@redhat.com>
References: <20261201090354.86511-1-jjanasek@redhat.com>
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

Add sepol/constants.h exporting AVTAB_*, OCON_*, SECURITY_FS_USE_*, and
related policydb constants under an SEPOL_ namespace. Keep unprefixed
aliases in the existing sepol/policydb/*.h headers behind separate
per-macro ifndef guards so callers that include both public and
internal headers do not hit redefinition errors.

Add opaque-policydb property helpers: sepol_policydb_mls_enabled() and
sepol_policydb_compat_net(). Public readers use permissive_map and
attr maps directly; no separate query-init or attr-map rebuild helper
is required.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/include/sepol/constants.h         | 119 +++++++++++
 libsepol/include/sepol/policydb.h          |  12 ++
 libsepol/include/sepol/policydb/avtab.h    | 110 +++++++---
 libsepol/include/sepol/policydb/policydb.h | 225 +++++++++++++++------
 libsepol/include/sepol/policydb/services.h |  33 ++-
 5 files changed, 401 insertions(+), 98 deletions(-)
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
index 98357ee4..39253a06 100644
--- a/libsepol/include/sepol/policydb.h
+++ b/libsepol/include/sepol/policydb.h
@@ -87,6 +87,11 @@ extern int sepol_policydb_set_typevers(sepol_policydb_t *p, unsigned int type);
  */
 extern int sepol_policydb_set_vers(sepol_policydb_t *p, unsigned int vers);
 
+/*
+ * Get the policy version.
+ */
+extern unsigned int sepol_policydb_get_vers(const sepol_policydb_t *p);
+
 /* Set how to handle unknown class/perms. */
 #define SEPOL_DENY_UNKNOWN 0
 #define SEPOL_REJECT_UNKNOWN 2
@@ -94,12 +99,19 @@ extern int sepol_policydb_set_vers(sepol_policydb_t *p, unsigned int vers);
 extern int sepol_policydb_set_handle_unknown(sepol_policydb_t *p,
 					     unsigned int handle_unknown);
 
+/* Get how to handle unknown class/perms. */
+extern unsigned int
+sepol_policydb_get_handle_unknown(const sepol_policydb_t *p);
+
 /* Set the target platform */
 #define SEPOL_TARGET_SELINUX 0
 #define SEPOL_TARGET_XEN 1
 extern int sepol_policydb_set_target_platform(sepol_policydb_t *p,
 					      int target_platform);
 
+/* Get the target platform. */
+extern int sepol_policydb_get_target_platform(const sepol_policydb_t *p);
+
 /*
  * Optimize the policy by removing redundant rules.
  */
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
index ae125fd5..b9f0f36d 100644
--- a/libsepol/include/sepol/policydb/policydb.h
+++ b/libsepol/include/sepol/policydb/policydb.h
@@ -57,6 +57,7 @@
 #include <sepol/policydb.h>
 
 #include <sepol/policydb/flask_types.h>
+#include <sepol/constants.h>
 #include <sepol/policydb/symtab.h>
 #include <sepol/policydb/avtab.h>
 #include <sepol/policydb/context.h>
@@ -252,15 +253,166 @@ typedef struct class_perm_node {
 	struct class_perm_node *next;
 } class_perm_node_t;
 
-#define xperm_test(x, p) (UINT32_C(1) & ((p)[(x) >> 5] >> ((x) & 0x1f)))
-#define xperm_set(x, p) ((p)[(x) >> 5] |= (UINT32_C(1) << ((x) & 0x1f)))
-#define xperm_clear(x, p) ((p)[(x) >> 5] &= ~(UINT32_C(1) << ((x) & 0x1f)))
-#define EXTENDED_PERMS_LEN 8
+/*
+ * Unprefixed aliases for internal / legacy callers of this header.
+ * Per-macro #ifndef guards keep a pre-existing definition from being
+ * redefined when both this header and an older include path are used
+ * together.
+ */
+#ifndef xperm_test
+#define xperm_test(x, p) (1U & ((p)[(x) >> 5] >> ((x) & 0x1f)))
+#endif
+#ifndef xperm_set
+#define xperm_set(x, p) ((p)[(x) >> 5] |= (1U << ((x) & 0x1f)))
+#endif
+#ifndef xperm_clear
+#define xperm_clear(x, p) ((p)[(x) >> 5] &= ~(1U << ((x) & 0x1f)))
+#endif
+
+#ifndef EXTENDED_PERMS_LEN
+#define EXTENDED_PERMS_LEN SEPOL_EXTENDED_PERMS_LEN
+#endif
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
+#ifndef SYM_NUM
+#define SYM_NUM SEPOL_SYM_NUM
+#endif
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
+#ifndef OCON_NUM
+#define OCON_NUM SEPOL_OCON_NUM
+#endif
 
 typedef struct av_extended_perms {
-#define AVRULE_XPERMS_IOCTLFUNCTION 0x01
-#define AVRULE_XPERMS_IOCTLDRIVER 0x02
-#define AVRULE_XPERMS_NLMSG 0x03
 	uint8_t specified;
 	uint8_t driver;
 	/* 256 bits of permissions */
@@ -268,30 +420,8 @@ typedef struct av_extended_perms {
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
@@ -395,39 +525,6 @@ typedef struct genfs {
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
@@ -627,7 +724,7 @@ typedef struct policydb {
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
-- 
2.56.1

