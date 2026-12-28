Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492155;
	b=YVVmK4eHn+/nfhbLcsntKwMwy2Eep1LYKO53gU19cwgLbRg7E4Q1JiJl2zuCg9v5QqTs
	 v2ULTK9Z3t0CIfeP7iOFfhMFgrb7NOtUbBvDwD/GvzlJEpmWQXvJRJln2Z3wRdaclGCxd
	 sNshXV2mANTcHoXpryeiTNLUeyxc4J2iO5cfi4db2vGcbVS7x0hUPcrioSl/h29HvrITB
	 GikH1/77Qn4Jq29B0tAeizkeIUwQLK9Mfv+CeHaKYH77uCl2JJ8FU6uKd9h0TlQyEKodp
	 JExP1slrLgOv8HgnTEjgr1I7kVh7P69/tToaHUqR2fwYJo42sndKQ/9Zolzs/c5/FOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HAnfIS5L6SrJk9F4QRakHOdFVz+lRva+1oEqd21gzS4=;
	b=cZ1HOWvFY/5M1zUzPvdOoC8es8GJDxDm+LcfoYGavGjWzeDmND2U4WpTcX/IxoaxQHd0
	 EcV9PHGSBLsMOOCDWp+7Bl64VpNZ4rSSmpMHrUv73Way6EzqiH++N1nn6SbANqoff5dkx
	 fFJRivKD14fEM1I+0Bky1JDxz5523P+H2vifXoccfVL1fEMj7sLcNeAwCi5iw8Zs67BoU
	 CdV3VOlHIxiHuc87b7wRrTJoJDpJdTrIRL97eXsPGr7fmzFZpiMKhdqUBCw0puvqBn4gY
	 QqVlAg3bmcTjy7qR6ugJ7ohS7DJTEY6J/mQe8/2qDt4yLpHVsMMNTgLZRfjv0yu+YDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7nnWZ3n;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC1D606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC1D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z7nnWZ3n
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9543c361cb3so691880085a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492154; x=1799096954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HAnfIS5L6SrJk9F4QRakHOdFVz+lRva+1oEqd21gzS4=;
        b=z7nnWZ3ne5PleNaC0waZ8/InKN2fgkC6JDWWCNu8XyaMkWPX3p5ROhxN4y9bZFOoCP
         5cyEyZPxgdtGQkrwunFCO12BO/Wt/mEJjyfNQcuA6axqV7vetAefdPcSurZKEj6Ig4g1
         As4RiDT4TWYK7Qo81VkRwXJkJP3lsh5ZT55LvrqvTPpaX3eI4wZbeh9gHJGFYfcjmOY/
         tnaN2ehI0oAIIvVFXmfebMzc8OMLC5BWRCEQKU6IOmARPbPhQfhW+1yoK6iXA7hJvx7d
         Sf31wxeDZZdGqM45OyCBnm6xUx3mbQmm/Xjhs8FMw3OTzoJwzWts65t3tNDRPHmeZJ2J
         16Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492154; x=1799096954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HAnfIS5L6SrJk9F4QRakHOdFVz+lRva+1oEqd21gzS4=;
        b=SGN/5Rl124896Ptq/QW9GvTUEfyeNvUHUhDy0/3J5YtnTqH6LCPSEkuyJGktXvgt9L
         9GfUlBy6lszdB3gGlnP9O2lDMj8FaS89mQeZgS3IeiOD8zM43TZqERv0FMwqcPIXDKAL
         T98fY0Hu2P63Ui2AqAQnU4gmh+8QjCWzSPtiJUxkpjsiqVx5Lx+dFh8hul+ddRlCKwQ5
         9ooVHduCND9T62S0xE4wR0XQutNs8PqdjZxtFJ5Y/uIE8YIeK/9Ojv8ufgRgvgDZ98bg
         tT7hM7xUshJz9w5e6mlCY4xElilupy5dRsH7hadt1fd8zZjE2figkR7dbvHLjCbZ7Xrh
         9aPw==
X-Gm-Message-State: AB4q+uHGrps1XrF2v5K/T3ZrzfORMUdtzTGXMNw6X7sUzbPcVgH92wjL
	94sNZRorsGi7L+Rj7HNWcb/9LPGXGJvbNDx12v0G21HEr8zqdqtbk+m+K8MiLetN
X-Gm-Gg: AZFdTZcZ7SYoOhiBCAZVf+4RpSGkgv7roNsfukPrCve7d8Tz7h0/V1KENjtUyQF8C6E
	nYgCe5uU5XfDylZagBiv8zw66uSZKuS4PC4hfKE17GIbdIs0RQ0aSWiGk33E95M1nIayKlczdZJ
	Wy4Jc3zmB/k6RAoX/tnhIyBV3cjRh9bU7HWz6swIfH3PGTMbHG3gIa1azdWk5dpxY2zcC/YwB2d
	aA5kXe9LIq31LYIOkT323TW7X5FVMLAY5P4GBGNkh+sle1bMD/G3jrtmKAzld38pWmzh7Ak44Wh
	n3T2Qm7ZzqIp8zbxtme242AcnFO4hXmnWAORZsdOqnxlqWAhMO2r7z/DXnQFfmGKE/92n8miyqA
	NO+bKkiYBfOxEClldzd3qsEuknrViJVfLPyXqHE6LsemOFFIfZceXl2hBtu1ysh87XjRAsc+bp+
	tZMuWccARpD3F/DMsd3Jr6RhDNt2fyC+WZPjRBS7WjBsa1a2zRh+CGdIGvhBx+1NaCJjJNQQqa8
	3P1G8tWWsZvB0xQQ4KzumHbMMdg0vXo/TVUDbntQnhLCs88FDY/OMjmVrX3ETjYiYUwXlOh6Xb/
	ZF+jYtRx0CD4Ut/ZWTIaUmMb6FTpJ7j7oVwXOjIXDejwKFpNJ8NiwGalnyFcpIS61tnwUq/yNOX
	Q6cNm4ofF+Gk/25q9/G4KxAQcdX9tEfe9Nu34CYJP8N4+o09JzQl57Q4bk894w4H7WUc6VwndWu
	2kqkJ6zpRFDn2C/acOHiglv/eMimw/pOhGEvAsPsq6w1RP5jAQ4BeVxf5yk3iGPgnizZ2K
X-Received: by 2002:a05:620a:2981:b0:93e:c12c:9b6d with SMTP id af79cd13be357-9562cf9191cmr3868389685a.72.1798492154282;
        Mon, 28 Dec 2026 13:09:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:14 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 209/423] libsepol: keep neverallowxperm rules for different drivers apart when expanded
Date: Mon, 28 Dec 2026 16:02:40 -0500
Message-ID: <20261228210648.3758819-209-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

A program that has the neverallow rules of a module expanded gets
one entry where two neverallowxperm rules have the same source,
target and class:

    neverallowxperm subject_t object_t:file ioctl { 0x1211 };
    neverallowxperm subject_t object_t:file ioctl { 0x5622 };

come back as the single entry { 0x5611 0x5622 }.  The driver of the
second rule replaces that of the first, and the functions of both
are put together.

Entries of extended permissions are told apart by their driver when
they are looked up and inserted, but that was done for the allowxperm,
auditallowxperm and dontauditxperm entries only.  Do it for the
neverallowxperm entries as well.

The check of the neverallow rules when a policy is built does not
use this table.

Fixes: 0ca5562e9782 ("libsepol: Fully expand neverallowxperm rules")
Reference: ANT-2026-M0JWL0BP
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/avtab.c                          |   3 +-
 libsepol/src/expand.c                         |   5 +-
 .../test-expander/neverallowxperm.conf        |  34 ++++
 .../tests/test-expander-neverallowxperm.c     | 184 ++++++++++++++++++
 .../tests/test-expander-neverallowxperm.h     |  22 +++
 libsepol/tests/test-expander.c                |   6 +
 6 files changed, 251 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/neverallowxperm.conf
 create mode 100644 libsepol/tests/test-expander-neverallowxperm.c
 create mode 100644 libsepol/tests/test-expander-neverallowxperm.h

diff --git a/libsepol/src/avtab.c b/libsepol/src/avtab.c
index 34fb5ce5a518..9709d5b28069 100644
--- a/libsepol/src/avtab.c
+++ b/libsepol/src/avtab.c
@@ -151,7 +151,8 @@ int avtab_insert(avtab_t *h, avtab_key_t *key, avtab_datum_t *datum)
 		    key->target_class == cur->key.target_class &&
 		    (specified & cur->key.specified)) {
 			/* Extended permissions are not necessarily unique */
-			if (specified & AVTAB_XPERMS)
+			if (specified &
+			    (AVTAB_XPERMS | AVTAB_XPERMS_NEVERALLOW))
 				break;
 			return SEPOL_EEXIST;
 		}
diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index f591d7178d18..803f01dc0f61 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -1919,7 +1919,7 @@ static avtab_ptr_t find_avtab_node(sepol_handle_t *handle, avtab_t *avtab,
 	int match = 0;
 
 	/* AVTAB_XPERMS entries are not necessarily unique */
-	if (key->specified & AVTAB_XPERMS) {
+	if (key->specified & (AVTAB_XPERMS | AVTAB_XPERMS_NEVERALLOW)) {
 		if (xperms == NULL) {
 			ERR(handle, "searching xperms NULL");
 			node = NULL;
@@ -3707,7 +3707,7 @@ static int expand_avtab_insert(avtab_t *a, avtab_key_t *k, avtab_datum_t *d)
 	unsigned int i;
 	unsigned int match = 0;
 
-	if (k->specified & AVTAB_XPERMS) {
+	if (k->specified & (AVTAB_XPERMS | AVTAB_XPERMS_NEVERALLOW)) {
 		/*
 		 * AVTAB_XPERMS entries are not necessarily unique.
 		 * find node with matching xperms
@@ -3751,6 +3751,7 @@ static int expand_avtab_insert(avtab_t *a, avtab_key_t *k, avtab_datum_t *d)
 	case AVTAB_XPERMS_ALLOWED:
 	case AVTAB_XPERMS_AUDITALLOW:
 	case AVTAB_XPERMS_DONTAUDIT:
+	case AVTAB_XPERMS_NEVERALLOW:
 		for (i = 0; i < ARRAY_SIZE(xperms->perms); i++)
 			xperms->perms[i] |= d->xperms->perms[i];
 		break;
diff --git a/libsepol/tests/policies/test-expander/neverallowxperm.conf b/libsepol/tests/policies/test-expander/neverallowxperm.conf
new file mode 100644
index 000000000000..a59484f47c2f
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/neverallowxperm.conf
@@ -0,0 +1,34 @@
+class file
+class netlink_route_socket
+sid kernel
+class file { read ioctl }
+class netlink_route_socket { ioctl nlmsg }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+mlsconstrain file read ( h1 dom h2 );
+')
+
+attribute subject_attr;
+type subject_t, subject_attr;
+type object_t;
+type other_t;
+allow subject_t object_t:file read;
+
+neverallowxperm subject_t object_t:file ioctl 0x1211;
+neverallowxperm subject_t object_t:file ioctl 0x5622;
+neverallowxperm subject_t object_t:file ioctl 0x1233;
+neverallowxperm subject_attr object_t:file ioctl 0x1244;
+
+neverallowxperm subject_t other_t:file ioctl ~0x1211;
+
+neverallowxperm subject_t object_t:netlink_route_socket ioctl 0x1211;
+neverallowxperm subject_t object_t:netlink_route_socket nlmsg 0x1222;
+
+role sys_role;
+role sys_role types { subject_t object_t other_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:subject_t, s0)
diff --git a/libsepol/tests/test-expander-neverallowxperm.c b/libsepol/tests/test-expander-neverallowxperm.c
new file mode 100644
index 000000000000..d43ba8098909
--- /dev/null
+++ b/libsepol/tests/test-expander-neverallowxperm.c
@@ -0,0 +1,184 @@
+/*
+ *  This library is free software; you can redistribute it and/or
+ *  modify it under the terms of the GNU Lesser General Public
+ *  License as published by the Free Software Foundation; either
+ *  version 2.1 of the License, or (at your option) any later version.
+ *
+ *  This library is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ *  Lesser General Public License for more details.
+ *
+ *  You should have received a copy of the GNU Lesser General Public
+ *  License along with this library; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ */
+
+#include "test-expander-neverallowxperm.h"
+#include "helpers.h"
+
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <CUnit/Basic.h>
+
+#include <stdlib.h>
+
+extern int mls;
+
+static uint32_t nax_value(const policydb_t *p, int symtab, const char *name)
+{
+	const symtab_datum_t *datum =
+		hashtab_search(p->symtab[symtab].table, name);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
+	return datum->value;
+}
+
+static void nax_key(const policydb_t *p, const char *target, const char *tclass,
+		    avtab_key_t *key)
+{
+	key->source_type = nax_value(p, SYM_TYPES, "subject_t");
+	key->target_type = nax_value(p, SYM_TYPES, target);
+	key->target_class = nax_value(p, SYM_CLASSES, tclass);
+	key->specified = AVTAB_XPERMS_NEVERALLOW;
+}
+
+static unsigned int nax_count_entries(avtab_t *avtab, avtab_key_t *key)
+{
+	avtab_ptr_t node;
+	unsigned int count = 0;
+
+	for (node = avtab_search_node(avtab, key); node;
+	     node = avtab_search_node_next(node, key->specified))
+		count++;
+
+	return count;
+}
+
+/* Bitmap of the key's entry for this kind and driver; it has to be there. */
+static const uint32_t *nax_perms(avtab_t *avtab, avtab_key_t *key,
+				 uint8_t specified, uint8_t driver)
+{
+	avtab_ptr_t node;
+
+	for (node = avtab_search_node(avtab, key); node;
+	     node = avtab_search_node_next(node, key->specified)) {
+		if (node->datum.xperms->specified == specified &&
+		    node->datum.xperms->driver == driver)
+			break;
+	}
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(node);
+	return node->datum.xperms->perms;
+}
+
+static unsigned int nax_count_bits(const uint32_t *perms)
+{
+	unsigned int i, count = 0;
+
+	for (i = 0; i < EXTENDED_PERMS_LEN * 32; i++)
+		count += xperm_test(i, perms);
+
+	return count;
+}
+
+static void nax_check(const policydb_t *p, avtab_t *avtab, int attr_expanded)
+{
+	avtab_key_t key;
+	const uint32_t *perms;
+
+	/* two drivers give two entries, rules of one driver share theirs */
+	nax_key(p, "object_t", "file", &key);
+	CU_ASSERT_EQUAL(nax_count_entries(avtab, &key), 2);
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_IOCTLFUNCTION, 0x12);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), attr_expanded ? 3 : 2);
+	CU_ASSERT_TRUE(xperm_test(0x11, perms));
+	CU_ASSERT_TRUE(xperm_test(0x33, perms));
+	if (attr_expanded)
+		CU_ASSERT_TRUE(xperm_test(0x44, perms));
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_IOCTLFUNCTION, 0x56);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), 1);
+	CU_ASSERT_TRUE(xperm_test(0x22, perms));
+
+	/* a complement: whole drivers beside the functions of one driver */
+	nax_key(p, "other_t", "file", &key);
+	CU_ASSERT_EQUAL(nax_count_entries(avtab, &key), 2);
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_IOCTLDRIVER, 0);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), 255);
+	CU_ASSERT_FALSE(xperm_test(0x12, perms));
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_IOCTLFUNCTION, 0x12);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), 255);
+	CU_ASSERT_FALSE(xperm_test(0x11, perms));
+
+	/* same driver byte, but ioctl and nlmsg do not share an entry */
+	nax_key(p, "object_t", "netlink_route_socket", &key);
+	CU_ASSERT_EQUAL(nax_count_entries(avtab, &key), 2);
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_IOCTLFUNCTION, 0x12);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), 1);
+	CU_ASSERT_TRUE(xperm_test(0x11, perms));
+	perms = nax_perms(avtab, &key, AVTAB_XPERMS_NLMSG, 0x12);
+	CU_ASSERT_EQUAL(nax_count_bits(perms), 1);
+	CU_ASSERT_TRUE(xperm_test(0x22, perms));
+}
+
+static int nax_copy(avtab_key_t *key, avtab_datum_t *datum, void *args)
+{
+	return avtab_insert(args, key, datum);
+}
+
+/*
+ * An expanded neverallowxperm rule gets an entry of its own for each
+ * kind of extended permission and each driver, just as allowxperm,
+ * auditallowxperm and dontauditxperm rules do.
+ */
+void test_expander_neverallowxperm(void)
+{
+	policydb_t base, out;
+	avtab_t expanded, copy;
+	uint32_t *typemap, i;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-expander",
+			     "neverallowxperm.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &base, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	if (policydb_init(&out))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &base, &out, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	typemap = calloc(base.p_types.nprim, sizeof(*typemap));
+	CU_ASSERT_PTR_NOT_NULL_FATAL(typemap);
+	for (i = 0; i < base.p_types.nprim; i++)
+		typemap[i] =
+			nax_value(&out, SYM_TYPES, base.p_type_val_to_name[i]);
+
+	avtab_destroy(&out.te_avtab);
+	avtab_destroy(&out.te_cond_avtab);
+	if (expand_module_avrules(NULL, &base, &out, typemap, NULL, NULL, NULL,
+				  0, 1))
+		CU_FAIL_FATAL("Failed to expand rules");
+	nax_check(&out, &out.te_avtab, 0);
+
+	avtab_init(&expanded);
+	if (expand_avtab(&out, &out.te_avtab, &expanded))
+		CU_FAIL_FATAL("Failed to expand attributes");
+	nax_check(&out, &expanded, 1);
+
+	avtab_init(&copy);
+	if (avtab_alloc(&copy, out.te_avtab.nel) ||
+	    avtab_map(&out.te_avtab, nax_copy, &copy))
+		CU_FAIL_FATAL("Failed to copy rules");
+	nax_check(&out, &copy, 0);
+
+	avtab_destroy(&copy);
+	avtab_destroy(&expanded);
+	free(typemap);
+	policydb_destroy(&out);
+	policydb_destroy(&base);
+}
diff --git a/libsepol/tests/test-expander-neverallowxperm.h b/libsepol/tests/test-expander-neverallowxperm.h
new file mode 100644
index 000000000000..84dbf2d23b7b
--- /dev/null
+++ b/libsepol/tests/test-expander-neverallowxperm.h
@@ -0,0 +1,22 @@
+/*
+ *  This library is free software; you can redistribute it and/or
+ *  modify it under the terms of the GNU Lesser General Public
+ *  License as published by the Free Software Foundation; either
+ *  version 2.1 of the License, or (at your option) any later version.
+ *
+ *  This library is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ *  Lesser General Public License for more details.
+ *
+ *  You should have received a copy of the GNU Lesser General Public
+ *  License along with this library; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ */
+
+#ifndef __TEST_EXPANDER_NEVERALLOWXPERM_H__
+#define __TEST_EXPANDER_NEVERALLOWXPERM_H__
+
+void test_expander_neverallowxperm(void);
+
+#endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index e8500e4592ed..80cf3e487bec 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -40,6 +40,7 @@
 #include "test-expander-alias.h"
 #include "test-expander-tunables.h"
 #include "test-expander-nested-attr.h"
+#include "test-expander-neverallowxperm.h"
 
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -378,5 +379,10 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "expander_neverallowxperm",
+				test_expander_neverallowxperm)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

