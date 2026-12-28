Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492138;
	b=qTINdxDcN/RN3ClPG1IYQY83o5YvclPSk0yHe4UkAxBYEMnaJt+eTGR+KFNh+FjYDCUh
	 BYq5LURUuX+HRZGajpLtnNiSMQZX4FYvqk+UfhAAc1rvaQb/RY9Sl9F3LYQ1ZZfhNoy1o
	 n6yR0W7AzykRKmQkDy9TIYwvYn6Io9daOE9kne614yKgLn8HrE1Pbc7sbz/DsoTFcQHTg
	 BQMibPIcgwroLFg6NQEn6fgb4CGD5bEXUgHeuM0UziwGfPEHMqfT7PmOV7PDOX84Vmee9
	 K9m5dVWnnxiuADtk+5fxKmTRvy3Sek2gmZnOM7dMc0k00+vda3hIAiqoEVGgbvJdS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d/z20wtuMlVjjNspKisvkcR/iCY8K5SF2gllGlpgiRI=;
	b=dsnImjuOxjKZtezkKqHJdj24VqJfhnE/Wj3EoXHrWGZVagsNd5GmIc+Le0Zn590oG1Ab
	 ydTBQTbFAtScTeat46Axy6fVEzSW0JW0mbf7i1n+08Kcw94qVDnX1nRN5/+idUvvNGUx5
	 Ualxea/WwMfowodV5X44TVamzWMetgd2uidgfjNNKkGRRmmxqglDL2wSQxNsaMTrZC+qv
	 M5jH1SApTG+7iOTkjng7BX0t5NPrqG2lFwOu6gI2EjkhfSUTpfH+EffQTq1ELyu44abZX
	 7iCXdMm4j+6HlJQ228vblOt8IMuLZq8NBUOrvTqpIwJasgLEAdh/0tpOgamimBw6bwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mh9uus/8";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82933606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82933606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mh9uus/8
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5607be82928so91779481cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492137; x=1799096937; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/z20wtuMlVjjNspKisvkcR/iCY8K5SF2gllGlpgiRI=;
        b=Mh9uus/8P5ihAJAgEwtQRtVS3Mtg7QH5Hg3SgBhIK83eMfxM1YkYTjxBzQIVwEw0jo
         LjzIEvW/lyWTChf0jZQWO3MIgAYAXG++dLTJMKGOceSyAQAlqCkPeUR3v1Xh8yTT96WM
         ESkvdU8EfuP1L7NzFeU9lZIDC+zTxdAa8Ig65cAuRavg/m9pGTMzBC4faTcJuNH7uiWa
         OWgivKVFXc0RwWn+t1SVouDgGJQiYS4O8JsOzgzshFxLOKLH1FczC0Q6FrlmJAQ9ApXd
         MdpUUQUbVqJFxHXng8ODTTY4xr6JGK9+yVZK88QMhPo5195NPSjVNVDQkXq16JZNm4ZZ
         YNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492137; x=1799096937;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/z20wtuMlVjjNspKisvkcR/iCY8K5SF2gllGlpgiRI=;
        b=B10k4AcuacWUbalpe6PZHGik5O7t/xcwDok4PyhpNkKf/v2jXTcpDObdKESBgd19To
         0pfNMBpb7Vth9SgMVyTktt1769jc+Rrns/Tn0AwYyPgbZaT9FXx5vSVwwRSU9MYCyb7X
         6Onj1vUAITI8U7JrUbqnUh05l4h8n+2PwxmgfloKDnlIycQTFjqqdi13YXPgRyVq35vk
         CngF45dALd/wiS9UMkWXnwlbOFgqFGFBppXehfz8Fq0Go4jGDJATjIR7qNgAMgS6vwzR
         U3wuY33pAYluweXAqO0DG5sw973MK2wsTqTeksy2boXTtErPPUkaF2Lx6mg5l1ptsCKJ
         hlvg==
X-Gm-Message-State: AB4q+uGqpUPNHvrU+n+oTTl7kRoYLRzK1au27TQtvC3SkLeyNPB/x3tQ
	10Q074BAxqjVK5FlUaVksShMlgEG8pcYOvJgLG+E0zQwqpsaeBZ69zfF1OYrORaG
X-Gm-Gg: AZFdTZeOuVmMB9RefXEmauhKm47Njt/dXmbAMVFAi1tz8vMmrnAUxyxOsYeVxpqinwn
	P/5JPJ5xC5EiYdOrOdG5XISfsTL449JUjQGZJNyxpXaN3/BYx+FPWMQ44hMkuDjTLIKTBySh2Q3
	3K0u4lpD1RAoVgwEvgBcB9TxEfVpXaer0WDsHdv9VOaUBIqNBktb3TTOxosbzOi6OCgSuSc8AzY
	VoeSHH/iTwChjHdYVGQ5DqYAiaCiCHjywODFqiZikHFKPYkaRoneI2pW8HAwamZ3Y9c7JU6vMSZ
	d9nTwDmet06R/w+DMMfqmU+YptW93WNDrOMYj1BmuwwWy9PObUXJOLPkgrwT52vCxOd+O0CVbky
	juQrBj/ma1qhYzC3ytMOryfaR+SAbpAR7YUWOZziBMHpqaPBLeDjsIRHwo603VRr1i/8bgT9UiJ
	4fy17EJ8/U16WViJiG2stdSXkYMuQBji/hV+KWDhNq6Tf6yxMyVMDoLCWs45zU6GlQPbhRhwmnr
	V6R4n4wiOnuPAJuIS06w+CwPCRyF2rO+wXRLbUT1k7wPd2aPc/YMWOZKDSNfG7MmnjlWxg1J3lo
	rrLLyYPmmaV+Sud+uJKehmeEN4fwytU9iHw098TsXAwtfpuyWJkOIpBWe1ooGBDP7S8Ml2uAKK5
	yrBgHUFe/eNgEmnJ9OsXUa7T6RvWp2GSA8CXZ1cBN6oSwOavTFH+n6nvBLEdra3WE9nmr57RyeX
	sRhC0CRzkD7gsjsZALPUy8jVhzG5neQKO1d4DaDmedrOPQbQxmbgR8avNL7PxoZknoAD5y
X-Received: by 2002:a05:620a:aa01:b0:94c:8549:9a23 with SMTP id af79cd13be357-9562bb2d939mr3236628385a.43.1798492137444;
        Mon, 28 Dec 2026 13:08:57 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:57 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 180/423] libsepol/cil: write Xen device statements that checkpolicy can read
Date: Mon, 28 Dec 2026 16:02:11 -0500
Message-ID: <20261228210648.3758819-180-stephen.smalley.work@gmail.com>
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

The policy.conf that secil2conf writes for a Xen policy is refused
by checkpolicy:

    pirqcon 33 u:r:t;
    ERROR 'syntax error' at token ';'

pirqcon, iomemcon, ioportcon, pcidevicecon and devicetreecon end
without a semicolon in a policy.conf.  The addresses of an iomemcon
were written in hexadecimal without a prefix, so that they were read
as decimal numbers, or not at all.

Leave the semicolon out and write 0x in front of the addresses.

Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Reference: ANT-2026-G6VI7TGR
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c             |  14 +-
 libsepol/tests/libsepol-tests.c           |   2 +
 libsepol/tests/test-cil-policy-conf-xen.c | 196 ++++++++++++++++++++++
 libsepol/tests/test-cil-policy-conf-xen.h |  10 ++
 4 files changed, 215 insertions(+), 7 deletions(-)
 create mode 100644 libsepol/tests/test-cil-policy-conf-xen.c
 create mode 100644 libsepol/tests/test-cil-policy-conf-xen.h

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 4ef2364c036d..edaade29261a 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -2137,7 +2137,7 @@ static void cil_pirqcons_to_policy(FILE *out, struct cil_sort *pirqcons,
 		pirqcon = pirqcons->array[i];
 		fprintf(out, "pirqcon %d ", pirqcon->pirq);
 		cil_context_to_policy(out, pirqcon->context, mls);
-		fprintf(out, ";\n");
+		fprintf(out, "\n");
 	}
 }
 
@@ -2150,14 +2150,14 @@ static void cil_iomemcons_to_policy(FILE *out, struct cil_sort *iomemcons,
 	for (i = 0; i < iomemcons->count; i++) {
 		iomemcon = iomemcons->array[i];
 		if (iomemcon->iomem_low == iomemcon->iomem_high) {
-			fprintf(out, "iomemcon %" PRIx64 " ",
+			fprintf(out, "iomemcon 0x%" PRIx64 " ",
 				iomemcon->iomem_low);
 		} else {
-			fprintf(out, "iomemcon %" PRIx64 "-%" PRIx64 " ",
+			fprintf(out, "iomemcon 0x%" PRIx64 "-0x%" PRIx64 " ",
 				iomemcon->iomem_low, iomemcon->iomem_high);
 		}
 		cil_context_to_policy(out, iomemcon->context, mls);
-		fprintf(out, ";\n");
+		fprintf(out, "\n");
 	}
 }
 
@@ -2172,7 +2172,7 @@ static void cil_ioportcons_to_policy(FILE *out, struct cil_sort *ioportcons,
 		fprintf(out, "ioportcon 0x%x-0x%x ", ioportcon->ioport_low,
 			ioportcon->ioport_high);
 		cil_context_to_policy(out, ioportcon->context, mls);
-		fprintf(out, ";\n");
+		fprintf(out, "\n");
 	}
 }
 
@@ -2186,7 +2186,7 @@ static void cil_pcidevicecons_to_policy(FILE *out,
 		pcidevicecon = pcidevicecons->array[i];
 		fprintf(out, "pcidevicecon 0x%x ", pcidevicecon->dev);
 		cil_context_to_policy(out, pcidevicecon->context, mls);
-		fprintf(out, ";\n");
+		fprintf(out, "\n");
 	}
 }
 
@@ -2201,7 +2201,7 @@ static void cil_devicetreecons_to_policy(FILE *out,
 		devicetreecon = devicetreecons->array[i];
 		fprintf(out, "devicetreecon %s ", devicetreecon->path);
 		cil_context_to_policy(out, devicetreecon->context, mls);
-		fprintf(out, ";\n");
+		fprintf(out, "\n");
 	}
 }
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 033e9c56e8c8..e33d34fdef48 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -72,6 +72,7 @@
 #include "test-cil-write-ast-blockinherit.h"
 #include "test-cil-write-ast-defaultrange.h"
 #include "test-cil-write-ast-unsigned.h"
+#include "test-cil-policy-conf-xen.h"
 #include "test-cil-policy-conf-ib.h"
 
 #include <CUnit/Basic.h>
@@ -169,6 +170,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_write_ast_blockinherit);
 	DECLARE_SUITE(cil_write_ast_defaultrange);
 	DECLARE_SUITE(cil_write_ast_unsigned);
+	DECLARE_SUITE(cil_policy_conf_xen);
 	DECLARE_SUITE(cil_policy_conf_ib);
 
 	if (verbose)
diff --git a/libsepol/tests/test-cil-policy-conf-xen.c b/libsepol/tests/test-cil-policy-conf-xen.c
new file mode 100644
index 000000000000..d83eaea4635e
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf-xen.c
@@ -0,0 +1,196 @@
+#include "test-cil-policy-conf-xen.h"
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
+			   "(sid xen)\n"
+			   "(sidorder (xen))\n"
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
+			   "(sidcontext xen ctx)\n";
+
+int cil_policy_conf_xen_test_init(void)
+{
+	return 0;
+}
+
+int cil_policy_conf_xen_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile the base policy together with one Xen statement, have CIL write
+ * the result out as a policy.conf and parse that file into p as a Xen policy
+ * with the checkpolicy parser. Returns the one and only entry of the
+ * requested ocontext list.
+ */
+static const ocontext_t *xen_roundtrip(policydb_t *p, const char *cil, int ocon)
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
+	rc = cil_add_file(db, "xen.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	rc = policydb_init(p);
+	CU_ASSERT_FATAL(rc == 0);
+	p->policy_type = POLICY_BASE;
+	p->mls = mls;
+	p->policyvers = MOD_POLICYDB_VERSION_MAX;
+	policydb_set_target_platform(p, SEPOL_TARGET_XEN);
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
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(p->ocontexts[ocon]);
+	CU_ASSERT_PTR_NULL(p->ocontexts[ocon]->next);
+
+	return p->ocontexts[ocon];
+}
+
+static void test_cil_policy_conf_pirqcon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(pirqcon 33 ctx)\n", OCON_XEN_PIRQ);
+	CU_ASSERT_EQUAL(c->u.pirq, 33);
+	policydb_destroy(&p);
+}
+
+/* 0x1000 without its prefix still parses, as the decimal number 1000. */
+static void test_cil_policy_conf_iomemcon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(iomemcon 0x1000 ctx)\n", OCON_XEN_IOMEM);
+	CU_ASSERT_EQUAL(c->u.iomem.low_iomem, 0x1000);
+	CU_ASSERT_EQUAL(c->u.iomem.high_iomem, 0x1000);
+	policydb_destroy(&p);
+}
+
+static void test_cil_policy_conf_iomemcon_range(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(iomemcon (0xa0000 0xfffffffffffffffe) ctx)\n",
+			  OCON_XEN_IOMEM);
+	CU_ASSERT_EQUAL(c->u.iomem.low_iomem, 0xa0000);
+	CU_ASSERT_EQUAL(c->u.iomem.high_iomem, UINT64_C(0xfffffffffffffffe));
+	policydb_destroy(&p);
+}
+
+static void test_cil_policy_conf_ioportcon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(ioportcon (0x3f8 0x3ff) ctx)\n",
+			  OCON_XEN_IOPORT);
+	CU_ASSERT_EQUAL(c->u.ioport.low_ioport, 0x3f8);
+	CU_ASSERT_EQUAL(c->u.ioport.high_ioport, 0x3ff);
+	policydb_destroy(&p);
+}
+
+static void test_cil_policy_conf_pcidevicecon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(pcidevicecon 0xc800 ctx)\n",
+			  OCON_XEN_PCIDEVICE);
+	CU_ASSERT_EQUAL(c->u.device, 0xc800);
+	policydb_destroy(&p);
+}
+
+static void test_cil_policy_conf_devicetreecon(void)
+{
+	policydb_t p;
+	const ocontext_t *c;
+
+	c = xen_roundtrip(&p, "(devicetreecon \"/soc/uart@1c090000\" ctx)\n",
+			  OCON_XEN_DEVICETREE);
+	CU_ASSERT_STRING_EQUAL(c->u.name, "/soc/uart@1c090000");
+	policydb_destroy(&p);
+}
+
+int cil_policy_conf_xen_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_policy_conf_pirqcon",
+				test_cil_policy_conf_pirqcon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_iomemcon",
+				test_cil_policy_conf_iomemcon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_iomemcon_range",
+				test_cil_policy_conf_iomemcon_range)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_ioportcon",
+				test_cil_policy_conf_ioportcon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_pcidevicecon",
+				test_cil_policy_conf_pcidevicecon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_policy_conf_devicetreecon",
+				test_cil_policy_conf_devicetreecon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-policy-conf-xen.h b/libsepol/tests/test-cil-policy-conf-xen.h
new file mode 100644
index 000000000000..f2540a73ac7b
--- /dev/null
+++ b/libsepol/tests/test-cil-policy-conf-xen.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_POLICY_CONF_XEN_H__
+#define TEST_CIL_POLICY_CONF_XEN_H__
+
+#include <CUnit/Basic.h>
+
+int cil_policy_conf_xen_test_init(void);
+int cil_policy_conf_xen_test_cleanup(void);
+int cil_policy_conf_xen_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

