Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797461727;
	b=OVmTRZPgEHUVVD8PhUgD79DrdV09hBQgGInQGyfzqc0+uv5aF3dqtycGqo3mGQ5TbimE
	 FdylMJOuWWY6s2q/xGsWr7c94/Qa+ZBnPVZ4PxKulEwsYzYB4q1ZJbaqGMcEZIfQVUYLD
	 bYjnTmnx26GnzeLKFlMXOBATbnCB2ZlYISLR1ut22K4Wv/MOM60T8emT66e8IkPEP+2J/
	 oJ6CkQRg0r3/NJySWsCE2hsl5Gd9Thv2KouTPs4U+aw8jIgKGFGAKqC9dHNAALc7LxrD/
	 zBnjh83itrfqXmJTAd9oqnOwZQDyTs1p8e0xlU3zlvcgA7J4rXyAgVEYqQ61OMGeyew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797461727;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=9j/c6AbPdA3eC91zoIvfRM7KoJuCJztDxIdAI0bCPK0=;
	b=0JUXjAOVZyd3PhArC2ec175bOGNie5bzTVJH68HO3ulpvgy/KdXSgEgLFOuzFc5Rkr4s
	 znpB59DJM0E3krnnJi+1Pxaaq+quzuX3KsGtB7uj1XWbXxkPfvsvpmjAUp5WMU+FhCpca
	 0GtpQtmKQ4BDyNWbqGXiI0rPFpyC0e2J2lbPynJzxcO6UZqCxje7Qrk/j7pUFuYvyZw/r
	 dsWXZFIsHnE4fz8JyfUBIZ8hQtj9bX6mBdG7DumfQngpI4VatlRrWl2/ppFr/B9nNcbGO
	 x+zGvbq16uUJnnBW9j55dKWPlV+djS8mmez69vj9LZT57jhh/hQCbYtaVTyJwG9VIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ayk4cAB9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F98606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ayk4cAB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797461726;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9j/c6AbPdA3eC91zoIvfRM7KoJuCJztDxIdAI0bCPK0=;
	b=ayk4cAB9O+7buCCSpankrC70W3RCsfcFu6b1TDkDNEl3oxfKK+Xp2YMXUOuNy3vqoRVGI0
	wYLmzEO1Ny5ynS/8NzsWlg8Nh1jB9lbebigUUNfajulCFhiDJ0RclGbnt3a9SlNIlf0Nup
	9oUZKM/pcSajL3toExyiKB5TTSdshOA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-265-jwPuz_LxM2K7aOta56B96w-1; Wed,
 16 Dec 2026 22:55:23 +0000
X-MC-Unique: jwPuz_LxM2K7aOta56B96w-1
X-Mimecast-MFC-AGG-ID: jwPuz_LxM2K7aOta56B96w_1797461723
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EB55A1800495
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:22 +0000 (UTC)
Received: from jjanasek-thinkpadt14gen5.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4ACE9195608B
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 22:55:22 +0000 (UTC)
From: Jan Janasek <jjanasek@redhat.com>
To: selinux@vger.kernel.org
Subject: [RFC PATCH userspace v6 04/17] libsepol: add test infrastructure and type iterator tests
Date: Wed, 16 Dec 2026 23:55:02 +0100
Message-ID: <20261216225515.837661-5-jjanasek@redhat.com>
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
 libsepol/tests/helpers.c                      |   6 +
 libsepol/tests/helpers.h                      |   5 +
 libsepol/tests/libsepol-tests.c               |   2 +
 .../tests/policies/test-iter/alias-mod.conf   |  13 +
 libsepol/tests/policies/test-iter/iter.conf   | 127 +++++++
 libsepol/tests/test-iter-types.c              | 324 ++++++++++++++++++
 libsepol/tests/test-iter-types.h              |  11 +
 libsepol/tests/test-iter.c                    | 117 +++++++
 libsepol/tests/test-iter.h                    |  10 +
 9 files changed, 615 insertions(+)
 create mode 100644 libsepol/tests/policies/test-iter/alias-mod.conf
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
index c8c4b446..255bca69 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -36,6 +36,7 @@
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 #include "test-names.h"
+#include "test-iter.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -96,6 +97,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 	DECLARE_SUITE(names);
+	DECLARE_SUITE(iter);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-iter/alias-mod.conf b/libsepol/tests/policies/test-iter/alias-mod.conf
new file mode 100644
index 00000000..050727d4
--- /dev/null
+++ b/libsepol/tests/policies/test-iter/alias-mod.conf
@@ -0,0 +1,13 @@
+#
+# A module that requires a type and a name, and declares the name an alias
+# of the type. In a module such an alias is a TYPE_ALIAS datum with a value
+# of its own.
+#
+module aliasmod 1.0;
+
+require {
+	type TYPE1;
+	type XA;
+}
+
+typealias TYPE1 alias XA;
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
index 00000000..be4a4ed5
--- /dev/null
+++ b/libsepol/tests/test-iter-types.c
@@ -0,0 +1,324 @@
+#include "test-iter-types.h"
+
+#include <CUnit/CUnit.h>
+#include <limits.h>
+#include <stdbool.h>
+#include <stdlib.h>
+#include <string.h>
+
+#include <sepol/policydb.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/type_record.h>
+#include <sepol/types.h>
+
+#include "helpers.h"
+
+extern sepol_handle_t *handle;
+extern int mls;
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
+	/* An alias reports the flags of its primary type. */
+	{ 0,
+	  "ALIAS1",
+	  "TYPE1",
+	  SEPOL_TYPE_ALIAS,
+	  SEPOL_TYPE_FLAGS_PERMISSIVE,
+	  0,
+	  {} },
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
+
+static int query_type_flag(sepol_policydb_t *p, const char *name, uint32_t flag)
+{
+	sepol_type_key_t *key = NULL;
+	sepol_type_t *type = NULL;
+	int ret = -1;
+
+	if (sepol_type_key_create(handle, name, &key))
+		return -1;
+	if (!sepol_type_query(handle, p, key, &type) && type)
+		ret = sepol_type_has_flag(type, flag);
+	sepol_type_free(type);
+	sepol_type_key_free(key);
+	return ret;
+}
+
+/*
+ * The base policy and the kernel policy expanded from it give an alias the
+ * same flags: those of its primary type.
+ */
+void test_iter_types_alias_flags_kernel(void)
+{
+	sepol_policydb_t base, *kern = NULL;
+
+	CU_ASSERT_EQUAL(query_type_flag(iter_policy, "ALIAS1",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			1);
+	CU_ASSERT_EQUAL(query_type_flag(iter_policy, "ALIAS2",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			0);
+
+	/* A private copy: linking changes the base. */
+	memset(&base, 0, sizeof(base));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&base.p, POLICY_BASE, mls,
+					       "test-iter", "iter.conf"),
+			      0);
+	CU_ASSERT_EQUAL_FATAL(link_modules(handle, &base.p, NULL, 0, 0), 0);
+	CU_ASSERT_EQUAL_FATAL(sepol_policydb_create(&kern), 0);
+	CU_ASSERT_EQUAL_FATAL(expand_module(handle, &base.p, &kern->p, 0, 0),
+			      0);
+	CU_ASSERT_EQUAL(query_type_flag(kern, "ALIAS1",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			1);
+	CU_ASSERT_EQUAL(query_type_flag(kern, "ALIAS2",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			0);
+	CU_ASSERT_EQUAL(
+		query_type_flag(kern, "TYPE1", SEPOL_TYPE_FLAGS_PERMISSIVE), 1);
+	sepol_policydb_free(kern);
+	policydb_destroy(&base.p);
+}
+
+/*
+ * An alias reports the flags of its primary type and its own: a checkmodule
+ * from before the permissive statement honored optional blocks set the flag
+ * of "permissive ALIAS;" on the alias.
+ */
+void test_iter_types_alias_own_flags(void)
+{
+	type_datum_t *alias2 =
+		hashtab_search(iter_policy->p.p_types.table, "ALIAS2");
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(alias2);
+	CU_ASSERT_EQUAL(query_type_flag(iter_policy, "ALIAS2",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			0);
+	alias2->flags |= TYPE_FLAGS_PERMISSIVE;
+	CU_ASSERT_EQUAL(query_type_flag(iter_policy, "ALIAS2",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			1);
+	CU_ASSERT_EQUAL(query_type_flag(iter_policy, "TYPE3",
+					SEPOL_TYPE_FLAGS_PERMISSIVE),
+			0);
+	alias2->flags &= ~TYPE_FLAGS_PERMISSIVE;
+}
+
+/* In a module, an alias declared for a required type is a TYPE_ALIAS datum. */
+void test_iter_types_module_alias(void)
+{
+	sepol_policydb_t mod;
+	type_datum_t *xa, *type1;
+	sepol_type_key_t *key = NULL;
+	sepol_type_t *rec = NULL;
+
+	memset(&mod, 0, sizeof(mod));
+	CU_ASSERT_EQUAL_FATAL(test_load_policy(&mod.p, POLICY_MOD, mls,
+					       "test-iter", "alias-mod.conf"),
+			      0);
+	xa = hashtab_search(mod.p.p_types.table, "XA");
+	type1 = hashtab_search(mod.p.p_types.table, "TYPE1");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(xa);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type1);
+	CU_ASSERT_EQUAL(xa->flavor, TYPE_ALIAS);
+
+	CU_ASSERT_EQUAL_FATAL(sepol_type_key_create(handle, "XA", &key), 0);
+	CU_ASSERT_EQUAL(sepol_type_query(handle, &mod, key, &rec), 0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_EQUAL(sepol_type_get_flavor(rec), SEPOL_TYPE_ALIAS);
+		CU_ASSERT_STRING_EQUAL(sepol_type_get_alias_of(rec), "TYPE1");
+		CU_ASSERT_FALSE(
+			sepol_type_has_flag(rec, SEPOL_TYPE_FLAGS_PERMISSIVE));
+		sepol_type_free(rec);
+		rec = NULL;
+	}
+
+	/* The flags of the primary type. */
+	type1->flags |= TYPE_FLAGS_PERMISSIVE;
+	CU_ASSERT_EQUAL(sepol_type_query(handle, &mod, key, &rec), 0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_TRUE(
+			sepol_type_has_flag(rec, SEPOL_TYPE_FLAGS_PERMISSIVE));
+		sepol_type_free(rec);
+	}
+	sepol_type_key_free(key);
+	policydb_destroy(&mod.p);
+}
+
+/* An alias without bounds of its own reports those of its primary type. */
+void test_iter_types_alias_bounds(void)
+{
+	type_datum_t *type1 =
+		hashtab_search(iter_policy->p.p_types.table, "TYPE1");
+	type_datum_t *type2 =
+		hashtab_search(iter_policy->p.p_types.table, "TYPE2");
+	sepol_type_key_t *key = NULL;
+	sepol_type_t *rec = NULL;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type1);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type2);
+	CU_ASSERT_EQUAL_FATAL(type1->bounds, 0);
+	type1->bounds = type2->s.value;
+
+	CU_ASSERT_EQUAL_FATAL(sepol_type_key_create(handle, "ALIAS1", &key), 0);
+	CU_ASSERT_EQUAL(sepol_type_query(handle, iter_policy, key, &rec), 0);
+	CU_ASSERT_PTR_NOT_NULL(rec);
+	if (rec) {
+		CU_ASSERT_PTR_NOT_NULL(sepol_type_get_bounds(rec));
+		if (sepol_type_get_bounds(rec))
+			CU_ASSERT_STRING_EQUAL(sepol_type_get_bounds(rec),
+					       "TYPE2");
+		sepol_type_free(rec);
+	}
+	sepol_type_key_free(key);
+	type1->bounds = 0;
+}
diff --git a/libsepol/tests/test-iter-types.h b/libsepol/tests/test-iter-types.h
new file mode 100644
index 00000000..2921732b
--- /dev/null
+++ b/libsepol/tests/test-iter-types.h
@@ -0,0 +1,11 @@
+#ifndef TEST_ITER_TYPES_H
+#define TEST_ITER_TYPES_H
+
+void test_iter_types_empty(void);
+void test_iter_types_non_empty(void);
+void test_iter_types_alias_flags_kernel(void);
+void test_iter_types_alias_own_flags(void);
+void test_iter_types_module_alias(void);
+void test_iter_types_alias_bounds(void);
+
+#endif
diff --git a/libsepol/tests/test-iter.c b/libsepol/tests/test-iter.c
new file mode 100644
index 00000000..5f26a722
--- /dev/null
+++ b/libsepol/tests/test-iter.c
@@ -0,0 +1,117 @@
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
+	if (CU_add_test(suite, "iter_types_alias_flags_kernel",
+			test_iter_types_alias_flags_kernel) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_types_alias_own_flags",
+			test_iter_types_alias_own_flags) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_types_module_alias",
+			test_iter_types_module_alias) == NULL)
+		return CU_get_error();
+	if (CU_add_test(suite, "iter_types_alias_bounds",
+			test_iter_types_alias_bounds) == NULL)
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

