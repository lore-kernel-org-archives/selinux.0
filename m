Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492133;
	b=SvzqT9naUtJAwKsVSaVjmXo5juuViDY0pdEWD0ewZWUX+j+40GButuDlUUPHKgmTkB0O
	 n8MaKo3j7ZCJ28pqGk+6uZMFdPZszsi437TgKdRZjK9nHC+oJonPBKGoSQrBXZZIn+Dnd
	 2WEwe5FCtLTvWdRcfL27TBHHy+rFEJpRxFzxkbCt/Vp4oXh+ETxgGmy56D9DPaBy5NEFH
	 JF7oWZhTw2KSfg2yjesVpGwICKfh8kMAyTt1xvGQQ2ImxVBowRlN2fDNZMK7LLhzE/Rcm
	 St72LN4yy7aHUn9HfLpdMyEhgUKagtdwlrtPTOKRJcSH8dhbruNNhnUhf3a0YtFjaoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KNVami1FJptnLx7411q1KONA57bf7n8b0ZCT4jOBh8Q=;
	b=NrHcFf9qe8fgZ4tBKkfNzJ3tnR5tULSA1pc50F/nwrRrK41bQCEQblGxxlluvHn24IRY
	 cgfI6uW2b9n5MBrF5n7XrpuG2FISjDB4SHtcQfduXrwSFohiGIJV/Dko5PwUxuWQX4Bkd
	 zimKS18tLJC5YciXYMjfU9iMNIDswW8OJ61Y9CyCEQM1KMnsPrBLz93a+wVJmWDX0Y/yW
	 czQUYYb/ojSRrdgTVk/ycZ8hEDy47JNPMKq719msoXjgrlQfLdWSULGaRZa2QIAoEPHLy
	 YnZ11CiYaNcN24X+0AJCEIKHr/XzgqxrQjLXH5VaCB8YTnkWuP2UhhMDnc02JhBsKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBhg6LSN;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21109606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21109606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBhg6LSN
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952c36154ceso565373885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492132; x=1799096932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KNVami1FJptnLx7411q1KONA57bf7n8b0ZCT4jOBh8Q=;
        b=kBhg6LSNbQ7ihyfywwfRw3NoCi1BkR8kz/DymQLtWMB3OqWqyBxSkw6TBspyUdCKJZ
         tubC/16YjHFbdkHKat5TkPyYdFIdc4INrWXRGM1eXSkOmQS80n69zkF2rxYM2SvDRZAg
         S2GS8p5gqXicSPbPkohzcegu2NMaBB56t2z07NJ/tp4VA5D8YFjLOY+zCYkE0pxE8s7N
         xEC3gixWTaYRJww9rNosPXI7Td+dYQjthqY+ChqODG99Xgn2og7N9tfNaSbqGi+zLeSn
         MZGRKl96xR/4IuDNHNhVUnRFmz/zzLGloJ8Dvwi5JPn0gZpayfsk5V5qhqSsY6Z0JyDg
         ZwSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492132; x=1799096932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KNVami1FJptnLx7411q1KONA57bf7n8b0ZCT4jOBh8Q=;
        b=x0NFUqD3mr0qzSGZmLMiJbmRrslZYcPevPx9Ctuzn2Uyspj/tDKoNO2yJlyzcCL05t
         k3GjHMZBKEHfhkGHGdDVL8Nb3qpuYxbBT8Nin7+4OE3Nxl40GyddLFnvkprjBaZuPIro
         +fvcUes6v38D6aZVNA/Grpd/qU7s0U33b7uCFxA+X5FlADkRlwkvq4uiacPC2N1rNXUC
         7JF3T9SuAZJz4mUFU4InD+ayFSGlvAKX2ctsgEw+A8PQPQHA/DfohvobwasmSUPEI1zo
         bA5YnG80MgqjqrDrI8xI6goUS/alV5ZjkDN2hDeY0hl7OmUkMMkgP4HZptCCR0BDP/gu
         YyBA==
X-Gm-Message-State: AB4q+uGKMf9E0v/BbMBKW8x9JK3pIq3rwsP6+lnaxtmQthiyDCWi8Bpc
	FJYilhjkwkmzG6/QMPPrJij2ClXpIcsLkELV86wIr35TIVDdElbSdk+FBDn1C+uf
X-Gm-Gg: AZFdTZfa+McQamMd/sCjB3wI1OSTZNcI1CYibIP4Ex5CCspgqJ8FBN014WRlch8EO8b
	yfpnSq9Uw7gtx7NHEGe0N4Ok1fedqJNfznToP6z1vAs/nCcrMrDDgUqxg6VQZd00b1zNT8xvu4/
	/zEieW5fT9sUoUt9TkrmHR2pGGFQJQ1DqojNpFqEFRD22IBZFXxh53DeMUZyWa38ykvxnJwt3m3
	E5z+fFGpkEVNbyYOlr902jNJSshzappvfr+1W6DAQwoFyhQNpc63KV6cSL3GWhHV0b6RVe7rOtF
	7/H8GINSCPKwehTNBT5hTOgbKXPLPoVeUMcxaf5B0rVg3pUdKror74ShFEBd1d8yhvaRjGUnQ9T
	IJvIoNeL6AbyMk5immy6vD6cGbJJzj9AjTvCNj2eL2fPTcBY2inKPgJabcLMwO3j/o8PnpZ5WrG
	kf/QNioGMFKsPK9gmmEtVyIW7dawp5NqYDYbGVocQwnf4d5AecXs1ckDDEndO5W/uw6AB+phKTm
	f5lFqLX15zaCo91j4NbB72oWZTCuz5n6CL22bNc5v9vfE1vmH231KRMVJGI47f7nSIY5eLwxvtM
	HPU+n/pwHT0njSu1j4GhGXt0RqyBVPy90g7IVE/gUh/JhvsljHl8kn6fIYRecTxRnBdWSPskHGx
	uoRcK+w4zd818QXcrldkjzKsawbGmhuBEsBybehAnmw93xsSzSsjYMEXfjZoYAnbVglyKeqgQu+
	mrLbRtxLvf43suWDqI51NG0Q7PFPlCAy9QKfTxcadszpXjY18Cwv5bGygdCtLeXjO4/SE9
X-Received: by 2002:a05:620a:a70f:b0:949:bda2:194d with SMTP id af79cd13be357-9562c9bc295mr3078620985a.83.1798492132091;
        Mon, 28 Dec 2026 13:08:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 171/423] libsepol/cil: write the InfiniBand contexts after the other contexts
Date: Mon, 28 Dec 2026 16:02:02 -0500
Message-ID: <20261228210648.3758819-171-stephen.smalley.work@gmail.com>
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

secil2conf writes the ibpkeycon and ibendportcon statements before
the nodecon statements, and checkpolicy reads them after the node
and the device contexts only:

    ibendportcon mlx5_0 1 u:r:t
    nodecon 127.0.0.1 255.255.255.255 u:r:t
    ERROR 'syntax error' at token 'nodecon'

so that a policy with a nodecon and one of the two could not be
written as a policy.conf that compiles.  Write them last.

Fixes: e564f7b5bd51 ("libsepol: Add Infiniband Pkey handling to CIL")
Fixes: 28663ff13555 ("libsepol: Add IB end port handling to CIL")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c            |   5 +-
 libsepol/tests/libsepol-tests.c          |   2 +
 libsepol/tests/test-cil-policy-conf-ib.c | 149 +++++++++++++++++++++++
 libsepol/tests/test-cil-policy-conf-ib.h |  10 ++
 4 files changed, 164 insertions(+), 2 deletions(-)
 create mode 100644 libsepol/tests/test-cil-policy-conf-ib.c
 create mode 100644 libsepol/tests/test-cil-policy-conf-ib.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 6c9a353bb583..54c1ac5772f5 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -2461,14 +2461,15 @@ int cil_gen_policy(FILE *out, struct cil_db *db)
 	cil_genfscons_to_policy(out, db->genfscon, db->mls);
 	cil_portcons_to_policy(out, db->portcon, db->mls);
 	cil_netifcons_to_policy(out, db->netifcon, db->mls);
-	cil_ibpkeycons_to_policy(out, db->ibpkeycon, db->mls);
-	cil_ibendportcons_to_policy(out, db->ibendportcon, db->mls);
 	cil_nodecons_to_policy(out, db->nodecon, db->mls);
 	cil_pirqcons_to_policy(out, db->pirqcon, db->mls);
 	cil_iomemcons_to_policy(out, db->iomemcon, db->mls);
 	cil_ioportcons_to_policy(out, db->ioportcon, db->mls);
 	cil_pcidevicecons_to_policy(out, db->pcidevicecon, db->mls);
 	cil_devicetreecons_to_policy(out, db->devicetreecon, db->mls);
+	/* checkpolicy reads these after all the other contexts */
+	cil_ibpkeycons_to_policy(out, db->ibpkeycon, db->mls);
+	cil_ibendportcons_to_policy(out, db->ibendportcon, db->mls);
 
 	rc = SEPOL_OK;
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 34708c1e3e45..53764e948726 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -66,6 +66,7 @@
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
 #include "test-cil-write-ast-unsigned.h"
+#include "test-cil-policy-conf-ib.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -156,6 +157,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
 	DECLARE_SUITE(cil_write_ast_unsigned);
+	DECLARE_SUITE(cil_policy_conf_ib);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/test-cil-policy-conf-ib.c b/libsepol/tests/test-cil-policy-conf-ib.c
new file mode 100644
index 000000000000..c73786c4a376
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf-ib.c
@@ -0,0 +1,149 @@
+#include "test-cil-policy-conf-ib.h"
+
+#include "helpers.h"
+#include "parse_util.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+
+extern int mls;
+
+static const char base[] = "(class resource (use))\n"
+			   "(classorder (resource))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(category c0)\n"
+			   "(categoryorder (c0))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(sensitivitycategory s0 (c0))\n"
+			   "(mlsconstrain (resource (use)) (eq l1 l2))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(type t)\n"
+			   "(userrole u r)\n"
+			   "(roletype r t)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(allow t self (resource (use)))\n"
+			   "(context ctx (u r t ((s0) (s0))))\n"
+			   "(sidcontext kernel ctx)\n";
+
+int cil_policy_conf_ib_test_init(void)
+{
+	return 0;
+}
+
+int cil_policy_conf_ib_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy together with the given statements, have CIL
+ * write the result out as a policy.conf and parse that file into p with the
+ * checkpolicy parser.
+ */
+static void roundtrip(policydb_t *p, const char *cil)
+{
+	char filename[] = "cil-policy-conf.XXXXXX";
+	cil_db_t *db = NULL;
+	FILE *out;
+	int fd, rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "ib.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	rc = policydb_init(p);
+	CU_ASSERT_FATAL(rc == 0);
+	p->policy_type = POLICY_BASE;
+	p->mls = mls;
+	p->policyvers = MOD_POLICYDB_VERSION_MAX;
+
+	fd = mkstemp(filename);
+	CU_ASSERT_FATAL(fd >= 0);
+	out = fdopen(fd, "w");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT(fclose(out) == 0);
+	cil_db_destroy(&db);
+
+	rc = read_source_policy(p, filename, "cil-policy-conf");
+	unlink(filename);
+	CU_ASSERT_FATAL(rc == 0);
+}
+
+/* The one and only entry of a list of contexts */
+static const ocontext_t *only(const policydb_t *p, int ocon)
+{
+	CU_ASSERT_PTR_NOT_NULL_FATAL(p->ocontexts[ocon]);
+	CU_ASSERT_PTR_NULL(p->ocontexts[ocon]->next);
+
+	return p->ocontexts[ocon];
+}
+
+/* InfiniBand statements next to those that checkpolicy reads before them */
+static void test_cil_policy_conf_ib_order(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	roundtrip(
+		&p,
+		"(portcon tcp 22 ctx)\n"
+		"(netifcon eth0 ctx ctx)\n"
+		"(nodecon (127.0.0.1) (255.255.255.255) ctx)\n"
+		"(nodecon (::1) (ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff) ctx)\n"
+		"(ibendportcon mlx5_0 1 ctx)\n");
+	c = only(&p, OCON_PORT);
+	CU_ASSERT_EQUAL(c->u.port.low_port, 22);
+	c = only(&p, OCON_NETIF);
+	CU_ASSERT_STRING_EQUAL(c->u.name, "eth0");
+	only(&p, OCON_NODE);
+	only(&p, OCON_NODE6);
+	c = only(&p, OCON_IBENDPORT);
+	CU_ASSERT_STRING_EQUAL(c->u.ibendport.dev_name, "mlx5_0");
+	CU_ASSERT_EQUAL(c->u.ibendport.port, 1);
+	policydb_destroy(&p);
+}
+
+/* An end port alone is read after the node contexts as well */
+static void test_cil_policy_conf_ibendportcon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	roundtrip(&p, "(nodecon (127.0.0.1) (255.255.255.255) ctx)\n"
+		      "(ibendportcon mlx5_0 2 ctx)\n");
+	only(&p, OCON_NODE);
+	c = only(&p, OCON_IBENDPORT);
+	CU_ASSERT_STRING_EQUAL(c->u.ibendport.dev_name, "mlx5_0");
+	CU_ASSERT_EQUAL(c->u.ibendport.port, 2);
+	policydb_destroy(&p);
+}
+
+int cil_policy_conf_ib_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_policy_conf_ib_order",
+				test_cil_policy_conf_ib_order)) {
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_ibendportcon",
+				test_cil_policy_conf_ibendportcon)) {
+		return CU_get_error();
+	}
+
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-policy-conf-ib.h b/libsepol/tests/test-cil-policy-conf-ib.h
new file mode 100644
index 000000000000..c03d47acb0f7
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf-ib.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_POLICY_CONF_IB_H__
+#define TEST_CIL_POLICY_CONF_IB_H__
+
+#include <CUnit/Basic.h>
+
+int cil_policy_conf_ib_test_init(void);
+int cil_policy_conf_ib_test_cleanup(void);
+int cil_policy_conf_ib_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

