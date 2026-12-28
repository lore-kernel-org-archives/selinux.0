Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492175;
	b=xsgfWZwDCUic0ejFxj3D4x65GgLxrE4oWz7/iF8oDWtYsD62nX/bR7nz2U6OkC+12W6N
	 D2UfX+63CnwRl5FiqskrwUR23MXSYIplb4nL19PJiXfEJRd4ylqKaUvrbyJVTn+LBwlWO
	 X9epc02AZ6EjKA0CJGSoWlaPx1+78Tr2MJqXOXR9s5lz22zKXblUGbVWRrMvjKnoUeUY1
	 yvA4c/OcYk9n/uOHrmUg74HBp7buPOi+jpwDKXSbTASkTpLGnWEgVqmBCx8jGLJnM+2gf
	 hn+NOr029wv8TAvHFVfZ2BUsHlQcQNJTLE8gXeyF02QvSvNPTb8SJv/2IOI+kbNp5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cOC5BZiHyRIZJSxODvNt6ZS/PUuG+gmwGqQRYS1fdBk=;
	b=d3hVwBwjKoazSlD/t8g4SXFWfeSNrgOyi9Lav+DZq/rnJyWutm1P3mHQLKajv7lMaANc
	 jouxKdbcjEjG0veztwW8RPBKVAf0G9LAGKD/mTEcAC93+K2ymV8UwwaIoSYuefue4JJU5
	 xCB/re7LjzqjVMOF7V6ezUGixS08jnr5xYm3N+gUyp24LS5jQ+Awp5biRSmnlH3cmtnkC
	 Naq2VtY/DG8XjFwXXfbAbJVv0rJkFyy7q7hsGVhWDpnMuleA3MvH7I5MMwLNDvzoCrf18
	 vdGSzlc6DvfkPW9YZW/Mc0phX9agac1fjBTs+hDPvNYzaVWpOHdWc6RW3Ihaw5i1QVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEQ4LKgB;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A65606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A65606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEQ4LKgB
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b0803169eso573686685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492174; x=1799096974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOC5BZiHyRIZJSxODvNt6ZS/PUuG+gmwGqQRYS1fdBk=;
        b=nEQ4LKgBL2/R8H1sIUC8g8ZFg2f3shJevl/3t6sWC0rxq75Il6oWSjpprypBtj6Vn3
         /EDCHkfJR3Wbcle6A+vTwOlByisVdxXfzHLfj01lBbJtccp6GtYB0ZztiI2q7xSLvh34
         vPT5L0iIarR5sXbdlfgSY9/DRb+IUx0IlsH5yic/LVdkt2COfpxNVklk0XDFlSt4Hd5Y
         woIFuNYWTqWaAg/QPpJ6UpS3YV/H8cMFio6bFwwNDeB7MmskBWXDZA2HicVYdryxLkhG
         yHjlPLJ4N5HJzr+gFzpwBTk9AotXGrosH6K5GMnX4gMhMz2YImP84wo4kYIuYwkuun5a
         3/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492174; x=1799096974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cOC5BZiHyRIZJSxODvNt6ZS/PUuG+gmwGqQRYS1fdBk=;
        b=sLo961iqT+/AZ3MjKZw5/u9jbG9Xq/vfnFraSnsFvgmuIbWaIulltC/c/R3nCy1Hux
         j3vsG0rXhnpwa90Sst3wE+E5zAfklBLK4xel4NMy8JVroMp1F00jV5obSTip2bklOg/4
         5cb6lixetmHZ9RMckrAcbz1jOTwh98OeTSs9J/m6haLJhOnAJksN7yrtI99Xbo7UEjuZ
         IM1fzM0tJ5ENsWbN0mBUaPRRkizjMwu0aSoIakNVeTTFf494fOXeiiMHZ0Op3V6HucXJ
         U7RajHgXb839GwB8/PaOvBBUl5g2phRGsxVS8n5iUhTfabQT5sxv/DXoanxcOZUn+t0I
         KcTA==
X-Gm-Message-State: AB4q+uHwTHJlhcDcVqybg8u3ftEYgte5TyugY9nxsva1LSuTj3CURq4P
	RaGZV0ZCbk9Ca8AzzDPMv25DvJhir34/AFK8qIbS1EzWdDq4W/KSwSCba2Ozm1n3
X-Gm-Gg: AZFdTZeROnhDpYcUT8/oNfERntn1nU/JMemY8KhbHCCZRMTV1tLPMHjouRC9kJWO+y0
	Xg03mxZ0TWK6Kq3xkAkuXpqhZiGx0GQTjO0qKdKifq348BQTofo+d3w/+RAKmOGRAcz7Ex8oWJJ
	f7thsoXmRLqTEAMeY/L1cjjqcDZPWho1h5hRo2eXFVWkbA+OQbh+bhe3SlIsxcOB6Hwpgrtr3Ty
	TJKMxlhBvjyTOk86oTL6Uh/WJvzHJsMlok+/ty7GLLqv4Wh7sPMkaQEU5lPDx11mlfkYwBPZBqA
	z8ckUkdfuYlImlcZA1K0+O1Zz1FC6fsBsX1idbKfprh7m9rTPbwxO2lEIBLN16rCeKJmq7XrCgU
	Uah6oem5rR15WHYmMdb8Y+roAVgkc38Gh5eeFX7RIYrsAFCBdPqq+EHEQN/ZNjIwg5zc1t+VRHP
	/qrglXtS6skP9wkfBuNrOszwrfWaCULHmXcbOeMw0GKb1s622XMYtPTUmrUeLQh39QfIwO8r56N
	wMN/+MIuJ9mCbYCMmNe1DANkrMBZVnW0tfvPDp29oxveM4qHYrY2HVPSlZ88hbALxUWx+QGbaeJ
	Cg+boYkPVOmIIz0wOY4nkyjp/HMKZFoqxdykYPhhMtACGU1RoOSwStTY426QCTFeYC34ZfTMxDG
	K2CsdzJHlYrzR01BAHz8Ijh0A51t2t6R3lofuHNZCkthRPYkGJWCgHD1kryYxskXM2jIj50VXgB
	bq+LAqF/a8ZLByCgt8CEd140O1zbesLKuVt1w7+ok6Hlt/Npeim7uE8F3kqE4+6sQb9szv
X-Received: by 2002:a05:620a:318b:b0:94c:8bb7:dfe2 with SMTP id af79cd13be357-9562be1226cmr3713098085a.47.1798492173873;
        Mon, 28 Dec 2026 13:09:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 243/423] libsepol/cil: write no SELinux object contexts to a Xen policy
Date: Mon, 28 Dec 2026 16:03:14 -0500
Message-ID: <20261228210648.3758819-243-stephen.smalley.work@gmail.com>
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

When secilc compiles for Xen, a nodecon statement in the policy

    (nodecon (10.1.2.3) (255.255.255.255) (u r t ((s0) (s0))))

is written to the binary policy as a statement for a PCI device:

    (pcidevicecon 0x302010a (u r t ((s0) (s0))))

The lists of object contexts in a policy mean other things for Xen
than for SELinux, and the statements for SELinux (portcon, netifcon,
nodecon, fsuse, genfscon, ibpkeycon, ibendportcon) are put in these
lists whatever the target is.  Convert them for SELinux only; for
Xen they are ignored, as the statements for Xen are for SELinux.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-FL48AGNZ
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_binary.c    |  60 +++++------
 libsepol/tests/libsepol-tests.c  |   2 +
 libsepol/tests/test-cil-target.c | 170 +++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-target.h |  10 ++
 4 files changed, 212 insertions(+), 30 deletions(-)
 create mode 100644 libsepol/tests/test-cil-target.c
 create mode 100644 libsepol/tests/test-cil-target.h

diff --git a/libsepol/cil/src/cil_binary.c b/libsepol/cil/src/cil_binary.c
index 5c3cceaf9ecf..5a158c1c6d23 100644
--- a/libsepol/cil/src/cil_binary.c
+++ b/libsepol/cil/src/cil_binary.c
@@ -4886,42 +4886,42 @@ static int __cil_contexts_to_policydb(policydb_t *pdb, const struct cil_db *db)
 {
 	int rc = SEPOL_ERR;
 
-	rc = cil_portcon_to_policydb(pdb, db->portcon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
-
-	rc = cil_netifcon_to_policydb(pdb, db->netifcon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+	if (db->target_platform == SEPOL_TARGET_SELINUX) {
+		rc = cil_portcon_to_policydb(pdb, db->portcon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	rc = cil_nodecon_to_policydb(pdb, db->nodecon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+		rc = cil_netifcon_to_policydb(pdb, db->netifcon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	rc = cil_fsuse_to_policydb(pdb, db->fsuse);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+		rc = cil_nodecon_to_policydb(pdb, db->nodecon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	rc = cil_genfscon_to_policydb(pdb, db->genfscon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+		rc = cil_fsuse_to_policydb(pdb, db->fsuse);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	rc = cil_ibpkeycon_to_policydb(pdb, db->ibpkeycon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+		rc = cil_genfscon_to_policydb(pdb, db->genfscon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	rc = cil_ibendportcon_to_policydb(pdb, db->ibendportcon);
-	if (rc != SEPOL_OK) {
-		goto exit;
-	}
+		rc = cil_ibpkeycon_to_policydb(pdb, db->ibpkeycon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
 
-	if (db->target_platform == SEPOL_TARGET_XEN) {
+		rc = cil_ibendportcon_to_policydb(pdb, db->ibendportcon);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
+	} else if (db->target_platform == SEPOL_TARGET_XEN) {
 		rc = cil_pirqcon_to_policydb(pdb, db->pirqcon);
 		if (rc != SEPOL_OK) {
 			goto exit;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 25d529413374..2ea641fdcc5e 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -89,6 +89,7 @@
 #include "test-cil-context.h"
 #include "test-cil-cond-typerule.h"
 #include "test-cil-copy-stmts.h"
+#include "test-cil-target.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -209,6 +210,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_context);
 	DECLARE_SUITE(cil_cond_typerule);
 	DECLARE_SUITE(cil_copy_stmts);
+	DECLARE_SUITE(cil_target);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-target.c b/libsepol/tests/test-cil-target.c
new file mode 100644
index 000000000000..2e55e0994267
--- /dev/null
+++ b/libsepol/tests/test-cil-target.c
@@ -0,0 +1,170 @@
+#include "test-cil-target.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <arpa/inet.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(userrole u r)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(context ctx (u r t ((s0) (s0))))\n"
+			   "(sidcontext kernel ctx)\n"
+			   "(allow t self (file (read)))\n";
+
+static const char selinux_contexts[] =
+	"(portcon tcp 80 ctx)\n"
+	"(netifcon eth0 ctx ctx)\n"
+	"(nodecon (10.1.2.3) (255.255.255.255) ctx)\n"
+	"(nodecon (2001:db8::) (ffff:ffff::) ctx)\n"
+	"(fsuse xattr ext4 ctx)\n"
+	"(genfscon proc \"/\" ctx)\n"
+	"(ibpkeycon fe80:: (1 2) ctx)\n"
+	"(ibendportcon mlx5_0 1 ctx)\n";
+
+static const char xen_contexts[] = "(pirqcon 1 ctx)\n"
+				   "(ioportcon (2 3) ctx)\n"
+				   "(iomemcon (4 5) ctx)\n"
+				   "(pcidevicecon 6 ctx)\n"
+				   "(devicetreecon \"/path\" ctx)\n";
+
+int cil_target_test_init(void)
+{
+	return 0;
+}
+
+int cil_target_test_cleanup(void)
+{
+	return 0;
+}
+
+static sepol_policydb_t *build(int target, int with_xen_contexts)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	cil_set_target_platform(db, target);
+	if (target == SEPOL_TARGET_XEN)
+		cil_set_policy_version(db, POLICYDB_XEN_VERSION_MAX);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "selinux.cil", selinux_contexts,
+			  strlen(selinux_contexts));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	if (with_xen_contexts) {
+		rc = cil_add_file(db, "xen.cil", xen_contexts,
+				  strlen(xen_contexts));
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+	}
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_build_policydb(db, &sepol_db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	cil_db_destroy(&db);
+
+	return sepol_db;
+}
+
+/* Expect exactly one object context in slot i of the policy and return it. */
+static const ocontext_t *single(const policydb_t *p, unsigned int i)
+{
+	CU_ASSERT_PTR_NOT_NULL_FATAL(p->ocontexts[i]);
+	CU_ASSERT_PTR_NULL(p->ocontexts[i]->next);
+
+	return p->ocontexts[i];
+}
+
+/*
+ * A Xen policy gives the slots of the SELinux object contexts to its own kinds
+ * of objects: an IPv4 nodecon kept in its slot would come out a pcidevicecon.
+ */
+static void test_cil_target_xen_selinux_contexts(void)
+{
+	sepol_policydb_t *sepol_db = build(SEPOL_TARGET_XEN, 0);
+	unsigned int i;
+
+	for (i = OCON_XEN_ISID + 1; i < OCON_NUM; i++)
+		CU_ASSERT_PTR_NULL(sepol_db->p.ocontexts[i]);
+	CU_ASSERT_PTR_NULL(sepol_db->p.genfs);
+
+	sepol_policydb_free(sepol_db);
+}
+
+static void test_cil_target_xen_all_contexts(void)
+{
+	sepol_policydb_t *sepol_db = build(SEPOL_TARGET_XEN, 1);
+	const policydb_t *p = &sepol_db->p;
+	unsigned int i;
+
+	CU_ASSERT_EQUAL(single(p, OCON_XEN_PIRQ)->u.pirq, 1);
+	CU_ASSERT_EQUAL(single(p, OCON_XEN_IOPORT)->u.ioport.low_ioport, 2);
+	CU_ASSERT_EQUAL(single(p, OCON_XEN_IOMEM)->u.iomem.low_iomem, 4);
+	CU_ASSERT_EQUAL(single(p, OCON_XEN_PCIDEVICE)->u.device, 6);
+	CU_ASSERT_STRING_EQUAL(single(p, OCON_XEN_DEVICETREE)->u.name, "/path");
+	for (i = OCON_XEN_DEVICETREE + 1; i < OCON_NUM; i++)
+		CU_ASSERT_PTR_NULL(p->ocontexts[i]);
+	CU_ASSERT_PTR_NULL(p->genfs);
+
+	sepol_policydb_free(sepol_db);
+}
+
+static void test_cil_target_selinux_all_contexts(void)
+{
+	sepol_policydb_t *sepol_db = build(SEPOL_TARGET_SELINUX, 1);
+	const policydb_t *p = &sepol_db->p;
+
+	CU_ASSERT_PTR_NULL(p->ocontexts[OCON_FS]);
+	CU_ASSERT_EQUAL(single(p, OCON_PORT)->u.port.low_port, 80);
+	CU_ASSERT_STRING_EQUAL(single(p, OCON_NETIF)->u.name, "eth0");
+	CU_ASSERT_EQUAL(single(p, OCON_NODE)->u.node.addr, htonl(0x0a010203));
+	CU_ASSERT_STRING_EQUAL(single(p, OCON_FSUSE)->u.name, "ext4");
+	CU_ASSERT_EQUAL(single(p, OCON_NODE6)->u.node6.addr[0],
+			htonl(0x20010db8));
+	CU_ASSERT_EQUAL(single(p, OCON_IBPKEY)->u.ibpkey.low_pkey, 1);
+	CU_ASSERT_EQUAL(single(p, OCON_IBENDPORT)->u.ibendport.port, 1);
+	CU_ASSERT_PTR_NOT_NULL(p->genfs);
+
+	sepol_policydb_free(sepol_db);
+}
+
+int cil_target_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_target_xen_selinux_contexts",
+				test_cil_target_xen_selinux_contexts)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_target_xen_all_contexts",
+				test_cil_target_xen_all_contexts)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_target_selinux_all_contexts",
+				test_cil_target_selinux_all_contexts)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-target.h b/libsepol/tests/test-cil-target.h
new file mode 100644
index 000000000000..7e3c0aff2cc4
--- /dev/null
+++ b/libsepol/tests/test-cil-target.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_TARGET_H__
+#define TEST_CIL_TARGET_H__
+
+#include <CUnit/Basic.h>
+
+int cil_target_test_init(void);
+int cil_target_test_cleanup(void);
+int cil_target_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

