Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997081;
	b=eBatInHFqaJA1TdejulJNVEXXHwGEBl7Mt0Sn2OLstx7y6gtFVa4KgfgZ1vmsqKa/jT/
	 iLoZ6uso9fw6n3jwMLEQsTJcBNJK8r2igRJkIQGFLnfqgayOYTsd9l044ydVa2xLVukXQ
	 hGCN74S/6YSSrHJp1D8La/+U1TYSVBoZcVV2B/pF5++PnPMXLL79jKvVd7rQ6fabTAskc
	 3jwD2MPXChW4qdvC8GR4fDoZdhi9SXdIxARDu5d1HL6R9bdf9Jlj1Okn+niVz1nQ9RdKL
	 NWOLBKWG9ujt5oTmlWbttzzGE8lxDVS9QKXtb99fU3OyIqf38SZ7EWIXo52hi4eDHSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997081;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=jsdOpHs5NN0mOZ0tGHWH0g29uJIaknSqM//EaZqZ79A=;
	b=wDNbqPXYdfH9tEr7D34KxYaIYCNwPRt8vbpa3lNE5KADlTF1zGuI0rYaxYx7BISGG2Ru
	 eOaZqhvZHcpHcqBWWzamVapH3uWF69gbvbFHnRFSn9He/7k4rtN7RgYsdntpU+6j9+rc6
	 oQ/hJFuvSyQ+h2u48dygFJZFB/BXIB1NAO1koB4q8Z3EDEo8aLRgeruMCCJjxWlee8aCn
	 vdJ6tqQRWEZFT1iK1qyTlUvpKncNEYcxJ3DrlBwu+5QiZrx9bE6XiZ6tElripbpkdK/6B
	 j0sLKB6axCS7pLbf1XaEPvagHluEKUrGahrC3k3dgpNR09ElDraNDb1wamJoMe+egTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hneb+wAY;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBDC606A680
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBDC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hneb+wAY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796997080;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jsdOpHs5NN0mOZ0tGHWH0g29uJIaknSqM//EaZqZ79A=;
	b=Hneb+wAYnl7g9HEsAVGhLJ/VIZzozdANv7UNraCEwZieGr5Slrxxv0XE3xqIkS+cJlqqpN
	jOvhs+h+GqZhdppPLsza0yvSCXJGvbkdXdlPrLjm3j5w0f/+VPkncp5w0ePA2YqlKF+Ge3
	aOSxmNekLtj2mx1yVKWFQucFWZih3/w=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-144-opHaAEyxM-iJ8VgNlJZtPQ-1; Fri,
 11 Dec 2026 13:51:18 +0000
X-MC-Unique: opHaAEyxM-iJ8VgNlJZtPQ-1
X-Mimecast-MFC-AGG-ID: opHaAEyxM-iJ8VgNlJZtPQ_1796997077
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A9FB1956095
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:17 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9B334180047A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 13:51:16 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v3 04/17] libsepol: add test infrastructure and type iterator tests
Date: Fri, 11 Dec 2026 14:50:52 +0100
Message-ID: <20261211135105.905254-5-jjanasek@redhat.com>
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

Add a shared test fixture for the iterator suites: an `iter.conf`
source policy plus iter_test_init()/_cleanup(), which build two
sepol_policydb_t instances - `iter_policy`, a source-format
(POLICY_BASE) policydb read with read_source_policy(), and
`empty_policy`, an indexed but otherwise empty policydb used to
check that every iterator reports an empty symbol space rather than
failing. Neither is run through link_modules()/expand_module(); the
tests that need an expanded policy build their own.

iter.conf deliberately carries a few shapes a minimal fixture would
miss: three filename transitions sharing one (target, class, name)
key, two of them with the same default type, so the stored form is a
filename_trans_datum_t with a two-bit stypes ebitmap plus a second
datum behind its ->next pointer; and an ioctl allowxperm whose
function bytes span words 0, 1, 4 and 7 of the 256-bit xperm bitmap.
Later patches in this series walk both structures, and neither is
reachable with one entry per key or with low function numbers only.

Add the qstrcmp() helper so tests can sort a returned string array
before comparing it, since no iterator promises an order.

Cover the new type iterator and record API against both fixtures.

Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
Signed-off-by: Jan Janasek <jjanasek@redhat.com>
---
 libsepol/tests/helpers.c                    |   6 +
 libsepol/tests/helpers.h                    |   5 +
 libsepol/tests/libsepol-tests.c             |   2 +
 libsepol/tests/policies/test-iter/iter.conf | 127 +++++++++++++++
 libsepol/tests/test-iter-types.c            | 166 ++++++++++++++++++++
 libsepol/tests/test-iter-types.h            |   7 +
 libsepol/tests/test-iter.c                  | 105 +++++++++++++
 libsepol/tests/test-iter.h                  |  10 ++
 8 files changed, 428 insertions(+)
 create mode 100644 libsepol/tests/policies/test-iter/iter.conf
 create mode 100644 libsepol/tests/test-iter-types.c
 create mode 100644 libsepol/tests/test-iter-types.h
 create mode 100644 libsepol/tests/test-iter.c
 create mode 100644 libsepol/tests/test-iter.h

diff --git a/libsepol/tests/helpers.c b/libsepol/tests/helpers.c
index 439ceae1..b1c33b16 100644
--- a/libsepol/tests/helpers.c
+++ b/libsepol/tests/helpers.c
@@ -31,6 +31,7 @@
 
 #include <stdlib.h>
 #include <limits.h>
+#include <string.h>
 
 int test_load_policy(policydb_t *p, int policy_type, int mls,
 		     const char *test_name, const char *policy_name)
@@ -84,3 +85,8 @@ avrule_decl_t *test_find_decl_by_sym(policydb_t *p, int symtab, const char *sym)
 
 	return p->decl_val_to_struct[scope->decl_ids[0] - 1];
 }
+
+int qstrcmp(const void *a, const void *b)
+{
+	return strcmp(*(char **)a, *(char **)b);
+}
diff --git a/libsepol/tests/helpers.h b/libsepol/tests/helpers.h
index 2885173f..b9463093 100644
--- a/libsepol/tests/helpers.h
+++ b/libsepol/tests/helpers.h
@@ -89,4 +89,9 @@ extern int test_load_policy(policydb_t *p, int policy_type, int mls,
 extern avrule_decl_t *test_find_decl_by_sym(policydb_t *p, int symtab,
 					    const char *sym);
 
+/*
+ * qsort comparator for an array of strings
+ */
+extern int qstrcmp(const void *a, const void *b);
+
 #endif
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 1b70be01..8e04b492 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -27,6 +27,7 @@
 #include "test-neverallow.h"
 #include "test-kernel-to-cil.h"
 #include "test-ocontext.h"
+#include "test-iter.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -78,6 +79,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(neverallow);
 	DECLARE_SUITE(kernel_to_cil);
 	DECLARE_SUITE(ocontext);
+	DECLARE_SUITE(iter);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-iter/iter.conf b/libsepol/tests/policies/test-iter/iter.conf
new file mode 100644
index 00000000..2cc4cde7
--- /dev/null
+++ b/libsepol/tests/policies/test-iter/iter.conf
@@ -0,0 +1,127 @@
+class CLASS1
+class CLASS01
+class CLASS02
+class CLASS03
+class CLASS04
+class CLASS05
+class CLASS06
+
+sid kernel
+
+common COMMON1 { COMMONPERM1 }
+
+class CLASS1 inherits COMMON1 { PERM1 ioctl }
+class CLASS01 { PERM01 }
+class CLASS02 { PERM02 }
+class CLASS03 { PERM03 }
+class CLASS04 { PERM04 }
+class CLASS05 { PERM05 }
+class CLASS06 { PERM06 }
+
+ifdef(`enable_mls',`
+
+sensitivity s0;
+
+#
+# Define the ordering of the sensitivity levels (least to greatest)
+#
+dominance { s0 }
+
+
+#
+# Define the categories
+#
+# Each category has a name and zero or more aliases.
+#
+category c0; category c1; category c2; category c3;
+
+level s0:c0.c3;
+
+mlsconstrain CLASS1 { PERM1 }
+	( h1 dom h2 );
+')
+
+type TYPE1;
+type TYPE2;
+type TYPE3;
+
+typealias TYPE1 alias ALIAS1;
+typealias TYPE3 alias ALIAS2;
+
+attribute ATTR1;
+typeattribute TYPE2 ATTR1;
+typeattribute TYPE3 ATTR1;
+
+permissive TYPE1;
+
+allow TYPE1 self : CLASS1 { PERM1 };
+allow TYPE1 TYPE2 : CLASS01 { PERM01 };
+allow TYPE3 ATTR1 : CLASS02 { PERM02 };
+allow TYPE1 TYPE3 : CLASS03 { PERM03 };
+
+allowxperm TYPE1 TYPE2:CLASS1 ioctl { 0x5401 0x5402 0x5420 0x5480 0x54ff };
+
+bool BOOL1 true;
+bool BOOL2 false;
+
+type_transition TYPE1 TYPE2 : CLASS01 TYPE3;
+
+if (BOOL1 && BOOL2) {
+	allow TYPE2 TYPE3 : CLASS01 { PERM01 };
+	type_transition TYPE1 TYPE3 : CLASS02 TYPE2;
+	allowxperm TYPE2 TYPE3 : CLASS1 ioctl { 0x5401 0x5402 };
+} else {
+	allow TYPE3 TYPE1 : CLASS01 { PERM01 };
+}
+
+type_transition TYPE1 TYPE3 : CLASS01 TYPE2 "testfile";
+type_transition TYPE3 TYPE3 : CLASS01 TYPE2 "testfile";
+type_transition TYPE2 TYPE3 : CLASS01 TYPE1 "testfile";
+
+role ROLE1;
+role ROLE1 types { TYPE1 };
+role ROLE2;
+role ROLE2 types { TYPE2 };
+
+attribute_role ATTR_ROLE1;
+roleattribute ROLE1 ATTR_ROLE1;
+roleattribute ROLE2 ATTR_ROLE1;
+
+allow ROLE1 ROLE2;
+role_transition ROLE1 TYPE1 : CLASS01 ROLE2;
+
+ifdef(`enable_mls',`
+range_transition TYPE1 TYPE2 : CLASS01 s0 - s0:c0.c3;
+')
+
+policycap network_peer_controls;
+
+gen_user(USER1,, ROLE1, s0, s0 - s0:c0.c3)
+
+constrain CLASS1 { PERM1 } ( t1 == { TYPE1 } );
+validatetrans CLASS1 (t1 == TYPE1);
+constrain CLASS1 { PERM1 } (
+    ( r1 == ROLE1 ) or
+    ( u2 == USER1 )
+);
+
+sid kernel	gen_context(USER1:ROLE1:TYPE1, s0)
+
+fs_use_xattr ext3 gen_context(USER1:ROLE1:TYPE1, s0);
+fs_use_trans devpts gen_context(USER1:ROLE1:TYPE1, s0);
+
+genfscon proc / gen_context(USER1:ROLE1:TYPE1, s0)
+genfscon proc /sys gen_context(USER1:ROLE1:TYPE1, s0)
+
+portcon tcp 80 gen_context(USER1:ROLE1:TYPE1, s0)
+portcon udp 1024-65535 gen_context(USER1:ROLE1:TYPE1, s0)
+
+netifcon eth0 gen_context(USER1:ROLE1:TYPE1, s0) gen_context(USER1:ROLE1:TYPE1, s0)
+
+nodecon 127.0.0.1 255.255.255.255 gen_context(USER1:ROLE1:TYPE1, s0)
+
+nodecon ::1 ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff gen_context(USER1:ROLE1:TYPE1, s0)
+
+ibpkeycon fe80:: 0x0-0xffff gen_context(USER1:ROLE1:TYPE1, s0)
+
+ibendportcon mlx4_0 1 gen_context(USER1:ROLE1:TYPE1, s0)
diff --git a/libsepol/tests/test-iter-types.c b/libsepol/tests/test-iter-types.c
new file mode 100644
index 00000000..6cca83ad
--- /dev/null
+++ b/libsepol/tests/test-iter-types.c
@@ -0,0 +1,166 @@
+#include "test-iter-types.h"
+
+#include <CUnit/CUnit.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb.h>
+#include <sepol/type_record.h>
+#include <sepol/types.h>
+
+#include "helpers.h"
+
+extern sepol_handle_t *handle;
+extern sepol_policydb_t *empty_policy;
+extern sepol_policydb_t *iter_policy;
+
+struct expected_type {
+	int seen;
+
+	const char *name;
+	const char *alias_of;
+	uint32_t flavor;
+	uint32_t flags;
+	size_t nsubtypes;
+	const char *subtypes[32];
+};
+
+static struct expected_type expected_types[] = {
+	{ 0, "TYPE1", NULL, SEPOL_TYPE_TYPE, SEPOL_TYPE_FLAGS_PERMISSIVE, 0, {} },
+	{ 0, "TYPE2", NULL, SEPOL_TYPE_TYPE, 0, 0, {} },
+	{ 0, "TYPE3", NULL, SEPOL_TYPE_TYPE, 0, 0, {} },
+	{ 0, "ALIAS1", "TYPE1", SEPOL_TYPE_ALIAS, 0, 0, {} },
+	{ 0, "ALIAS2", "TYPE3", SEPOL_TYPE_ALIAS, 0, 0, {} },
+	{ 0, "ATTR1", NULL, SEPOL_TYPE_ATTRIB, 0, 2, { "TYPE2", "TYPE3" } },
+	{ 0, NULL, NULL, 0, 0, 0, {} },
+};
+
+static void unseen(void)
+{
+	for (struct expected_type *e = expected_types; e->name; e++) {
+		e->seen = 0;
+	}
+}
+
+void test_iter_types_empty(void)
+{
+	int has_next;
+	sepol_type_iter_t *type_iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_type_iter_create(handle, empty_policy, &type_iter), 0);
+
+	sepol_type_t *item;
+	CU_ASSERT_EQUAL(
+		sepol_type_iter_next(handle, type_iter, &item, &has_next), 0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+	/* all values after end should return NULL as item */
+	CU_ASSERT_EQUAL(
+		sepol_type_iter_next(handle, type_iter, &item, &has_next), 0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+
+	sepol_type_iter_destroy(type_iter);
+}
+
+static void seen(const sepol_type_t *item)
+{
+	const char *actual_name = sepol_type_get_name(item);
+	uint32_t actual_flavor = sepol_type_get_flavor(item);
+	uint32_t nactual_subtypes;
+	const char **actual_subtypes;
+	/*
+	 * Deliberately non-fatal. seen() runs inside the walk loop of
+	 * test_iter_types_non_empty(), which still owns the live iterator
+	 * and the current item; a CU_ASSERT_*_FATAL here would longjmp out
+	 * of the whole test function, past sepol_type_free(item) and
+	 * sepol_type_iter_destroy(). That turns one real assertion failure
+	 * into that failure plus unrelated leak reports pointing here.
+	 */
+	int rc = sepol_type_get_subtypes(handle, item, &actual_subtypes,
+					 &nactual_subtypes);
+	CU_ASSERT_EQUAL(rc, 0);
+	if (rc)
+		return;
+	const char *actual_alias_of = sepol_type_get_alias_of(item);
+
+	struct expected_type *e;
+	for (e = expected_types; e->name; e++) {
+		if (strcmp(actual_name, e->name) == 0)
+			break;
+	}
+	CU_ASSERT_PTR_NOT_NULL(e->name);
+	if (!e->name) {
+		free(actual_subtypes);
+		return;
+	}
+	e->seen = 1;
+
+	CU_ASSERT_EQUAL(actual_flavor, e->flavor);
+
+	for (size_t i = 0; i < sizeof(uint32_t) * CHAR_BIT; i++) {
+		if ((1u << i) & e->flags) {
+			CU_ASSERT_TRUE(sepol_type_has_flag(item, 1u << i));
+		} else {
+			CU_ASSERT_FALSE(sepol_type_has_flag(item, 1u << i));
+		}
+	}
+
+	CU_ASSERT_EQUAL(nactual_subtypes, e->nsubtypes);
+	/* qsort()'s base is declared nonnull; skip the call entirely for
+	 * an empty (possibly NULL) array rather than relying on nmemb==0
+	 * making the NULL harmless. */
+	if (nactual_subtypes > 0)
+		qsort(actual_subtypes, nactual_subtypes, sizeof(char *),
+		      qstrcmp);
+	for (size_t i = 0; i < nactual_subtypes && i < e->nsubtypes; i++) {
+		CU_ASSERT_STRING_EQUAL(actual_subtypes[i], e->subtypes[i]);
+	}
+
+	if (e->alias_of) {
+		CU_ASSERT_STRING_EQUAL(actual_alias_of, e->alias_of);
+	} else {
+		CU_ASSERT_PTR_NULL(actual_alias_of);
+	}
+
+	free(actual_subtypes);
+}
+
+void test_iter_types_non_empty(void)
+{
+	int has_next;
+	unseen();
+	sepol_type_t *item;
+	sepol_type_iter_t *type_iter;
+	CU_ASSERT_EQUAL_FATAL(
+		sepol_type_iter_create(handle, iter_policy, &type_iter), 0);
+	CU_ASSERT_EQUAL(sepol_type_iter_get_count(NULL), 0);
+	size_t expected = sepol_type_iter_get_count(type_iter);
+	CU_ASSERT(expected > 0);
+
+	size_t walked = 0;
+	while (1) {
+		CU_ASSERT_EQUAL(sepol_type_iter_next(handle, type_iter, &item,
+						     &has_next),
+				0);
+		if (!has_next)
+			break;
+		CU_ASSERT_PTR_NOT_NULL(item);
+		walked++;
+		seen(item);
+		sepol_type_free(item);
+	}
+	CU_ASSERT_EQUAL(walked, expected);
+	CU_ASSERT_EQUAL(
+		sepol_type_iter_next(handle, type_iter, &item, &has_next), 0);
+	CU_ASSERT_PTR_NULL(item);
+	CU_ASSERT_EQUAL(has_next, 0);
+
+	for (struct expected_type *e = expected_types; e->name; e++) {
+		CU_ASSERT_TRUE(e->seen);
+	}
+
+	sepol_type_iter_destroy(type_iter);
+}
diff --git a/libsepol/tests/test-iter-types.h b/libsepol/tests/test-iter-types.h
new file mode 100644
index 00000000..39bf4523
--- /dev/null
+++ b/libsepol/tests/test-iter-types.h
@@ -0,0 +1,7 @@
+#ifndef TEST_ITER_TYPES_H
+#define TEST_ITER_TYPES_H
+
+void test_iter_types_empty(void);
+void test_iter_types_non_empty(void);
+
+#endif
diff --git a/libsepol/tests/test-iter.c b/libsepol/tests/test-iter.c
new file mode 100644
index 00000000..ce9e31ed
--- /dev/null
+++ b/libsepol/tests/test-iter.c
@@ -0,0 +1,105 @@
+#include "test-iter.h"
+
+#include <CUnit/CUError.h>
+#include <CUnit/CUnit.h>
+#include <CUnit/TestDB.h>
+#include <sepol/handle.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/type_record.h>
+#include <sepol/types.h>
+
+#include "parse_util.h"
+#include "test-iter-types.h"
+
+extern int mls;
+
+sepol_handle_t *handle;
+sepol_policydb_t *empty_policy;
+sepol_policydb_t *iter_policy;
+
+struct policy_entry {
+	sepol_policydb_t **sepol_policy;
+	const char *name;
+};
+
+static struct policy_entry entries[] = {
+	{ .sepol_policy = &empty_policy, .name = NULL },
+	{ .sepol_policy = &iter_policy, .name = "iter.conf" },
+	{ .sepol_policy = NULL, .name = NULL },
+};
+
+int iter_test_init(void)
+{
+	handle = sepol_handle_create();
+	if (!handle)
+		return -1;
+
+	for (struct policy_entry *entry = entries; entry->sepol_policy;
+	     entry++) {
+		if (sepol_policydb_create(entry->sepol_policy))
+			goto err;
+		policydb_t *pol = &(*entry->sepol_policy)->p;
+		pol->policy_type = POLICY_BASE;
+		pol->policyvers = MOD_POLICYDB_VERSION_MAX;
+		pol->mls = mls;
+		if (entry->name) {
+			char filename[PATH_MAX] = { 0 };
+			if (snprintf(filename, PATH_MAX,
+				     "policies/test-iter/%s%s", entry->name,
+				     mls ? ".mls" : ".std") < 0)
+				goto err;
+			if (read_source_policy(pol, filename, "test"))
+				goto err;
+		} else {
+			if (policydb_index_classes(pol))
+				goto err;
+			if (policydb_index_others(handle, pol, 0))
+				goto err;
+		}
+	}
+	return 0;
+
+err:
+	for (struct policy_entry *entry = entries; entry->sepol_policy;
+	     entry++) {
+		if (*entry->sepol_policy) {
+			sepol_policydb_free(*entry->sepol_policy);
+			*entry->sepol_policy = NULL;
+		}
+	}
+	sepol_handle_destroy(handle);
+	handle = NULL;
+	return -1;
+}
+
+int iter_test_cleanup(void)
+{
+	/*
+	 * Null everything out, not just free it: libsepol-tests runs every
+	 * suite twice in one process (non-MLS then MLS) against these same
+	 * globals. Leaving stale pointers behind would mean that if the
+	 * second iter_test_init() failed partway through its loop, its
+	 * error path would free an entry the first pass had already freed.
+	 */
+	for (struct policy_entry *entry = entries; entry->sepol_policy;
+	     entry++) {
+		sepol_policydb_free(*entry->sepol_policy);
+		*entry->sepol_policy = NULL;
+	}
+	sepol_handle_destroy(handle);
+	handle = NULL;
+
+	return 0;
+}
+
+int iter_add_tests(CU_pSuite suite)
+{
+	if (CU_add_test(suite, "iter_types_empty", test_iter_types_empty) ==
+	    NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_types_non_empty",
+			test_iter_types_non_empty) == NULL)
+		return CU_get_error();
+	return 0;
+}
diff --git a/libsepol/tests/test-iter.h b/libsepol/tests/test-iter.h
new file mode 100644
index 00000000..d3124356
--- /dev/null
+++ b/libsepol/tests/test-iter.h
@@ -0,0 +1,10 @@
+#ifndef TEST_ITER_H
+#define TEST_ITER_H
+
+#include <CUnit/Basic.h>
+
+int iter_test_init(void);
+int iter_test_cleanup(void);
+int iter_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

