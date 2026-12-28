Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492154;
	b=XtriZ23keZwqJyyes2DtRPJN+Fa7PsdYUaMzvs77Tfk2xzC35fig6xbPFMJBPhw9kmLc
	 dAttRkLtf/WDLzDKu9xn7r1FbtP7Wn4hauHZT5OqtvGtFvphNMEj2rkGMA+RgtiCCVRky
	 k5EZIscRR+w7dwHhfTdX+JY7Z9m7L4/VpG0xoB76mdKDGYhEjoJUOTiy1aj0wQ0lu6CLJ
	 HePXqZCsd6KpXMhGPNARdaOLgDG+HviAQXEM3sfUdlCNLZUgZqpyKcfs4n75HO+ZN8pf6
	 AYkqeir5zTaCJTjkAEz8SOT8OFNo+RhNtted8nsgob+6HscrALSYTPAKhWkb8u54O2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cQke5c2AAKcmyb0Qf1uBlgzPXHgXcHSLFpvH9JEvqnU=;
	b=x8L0qWlNpmyr2qa6bwNIVJ72glhnYaF3eZZ4yJYUTGKjz8irR8vrpRqlgq5l/xs1fcQp
	 YHrAJ6vlEUvbEKCfy7FBkZNjdyb8nRB/BcvCkNYn5+BWjSNd/L5n/QkZXL0m7wQNWI/IX
	 DTacmrV4rZ64ssJNhRR0M4E2YKKDILxLFCJksryqxrMk3Q8OQcj4zRiufoyXbuCq3kp3I
	 4dZxB8Z6siseVmAeUJ9bNWr9IfwdosTnDLL2d4BAGIv3feP3fTbzF73bn9nO6mCFJjDcy
	 DWEyazxS/Qqak0G0mJjWLl3IKAHQjnElzBDdQRwd9p/wIUhjKCYun06ycVqlad5wssg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJ6waq7K;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8EF606A68F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E8EF606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJ6waq7K
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9525216ba0bso715843285a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492153; x=1799096953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cQke5c2AAKcmyb0Qf1uBlgzPXHgXcHSLFpvH9JEvqnU=;
        b=zJ6waq7KFlNAmcw9I8xmlo87KY1tbM61b77D1dBQOTOFXxSTrNG392L3K1Nx4dArTy
         oGIZHujp5n+/z8YIrCqeZfoqCEI7pXakGkNP3mf6aVNZaWzUaDl/BN4PoGtSeFr3n29W
         gGkUJuzpG2Dju64fA1jcr4cVq4javRdR5RC6hsjiT/a+svrcVx5fVpwvy857EAKy4WcG
         m/yj1iMlhOdOVUmJUEx2eIVRsc5TYZUHn2gHZz1H8Gsu8JBIjl3ryzW/wWQDjzrRYOT8
         v9oxzcMNfZlXatJ0fvYEOX+Z8fVFLa9LDO0YGJEfkbLzgyC7eSLEdiQYVK2xY2flKsB9
         1FMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492153; x=1799096953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cQke5c2AAKcmyb0Qf1uBlgzPXHgXcHSLFpvH9JEvqnU=;
        b=H9JvOkEP0XXMjDLsVRjnmiyE14GscLG29FLe1ZqCyo70DI0/sHhWCg8tjERfG92Gal
         9BKBhTfqRqubltqcRUSN1HKGHl3k43MW7bqIurH6dbdKeNy8mmNup4aruXqFpJUscSZO
         apJT90JEaq0tK/STOTGEUuxPPiHWppQCeeg/j4RPe0Eq/axkktQuDXD+VrNv+5g3xOGf
         NM8fjquG8KaPlzVuB8Q4nxmLA6mMVWR7ebRRQ9ldAlS7dn9vH74ik6sxUUJuNo0jm2ib
         dw+n/gZEQKBpuCl3Kbo006kDng59hk6783BP+wNh2KRvIx4TfqH1Zyl8dk1fIFlJwAOK
         u62w==
X-Gm-Message-State: AB4q+uFLezeaYQUmo564YFekurF0m/lFqjkD+NX5aNunDgRHq9gj1djh
	z8hUiQkqP+lLESCnz8k6ghRyJKJKnm6e6vVRcuu/t+hq0xA9r9d9PG1f83xRHMkJ
X-Gm-Gg: AZFdTZf5jSo498YOX3sUBnFusGHemlhPbQ90ABnvA9eNbFoZ7sKrN36sn7EpjfwLfU6
	F38mlJZaAO6FkScTF15I2n64g/HQSGZQ4fEUKIs5OK024mdUks8wWcRK9TK9bazoLw7WfOUDnlE
	cEEjtyBpPNqMcr8hAHJeFyXFc1xrXvNMa1W/u0fk5BxZ0kX4N53EGDmGYD0pdkuHvXPWh8phZmg
	hR768M77uLkS6K9PIkeoEMKYdurtReOJp1Yh6FM2WP5L1PLzvKHpML2YPnzGMiiE0vQgR4r3hYs
	WVpIguMAiTHDOrxvd2GuUqkISoHrfPGNp0QLbN+N7Vej3P8y/4ngR+8W3b2KV/ISuu2pkMJ4WRJ
	US/5jzpx7gL3svS7dSkFCFJMBlTWe4qfXK4ooc8z6rd7tq1WW8ctO+exX0j539um9VrzL7KqyqN
	wVGxOgNNVEo+FAJAKk3j3LGrSaPptDm6rJPeKmKfyd67VYJMbJ/7mQrr9kJsU6d9y/f70u3gZBd
	pLha/f5rRhVMUfMpzYWy5hsC7ITSe8oP0GHaabiCZ8fTJYih1wjmUZj5osm1girjUzhsy5To7Bk
	zahysDtWa0mECxnfQCOa3ZU0buZFmSMrptwmQcKT+NTJv1OzDBP5qz/A0cGv1IX28PbAcaVe708
	OAM1CKWAc4VCq4wLehb531i1tfQhT6TNIfZ4seDdgGzA0Cvo3nSNIZz11BBq9MPQrRXiWUsdfXj
	fIufmrXsfBmsnHcNjY0tAtwkfAZaVO6T+MbOquv8ReR/05LZe1hoLYfP975OSZm94IVXg7WX3Qe
	NIaHJbEdt4pqB/uTw==
X-Received: by 2002:a05:620a:1a2a:b0:953:bac:6471 with SMTP id af79cd13be357-9562bf08591mr3367045385a.27.1798492153078;
        Mon, 28 Dec 2026 13:09:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 207/423] libsepol: write the devicetreecon statements of a module to CIL
Date: Mon, 28 Dec 2026 16:02:38 -0500
Message-ID: <20261228210648.3758819-207-stephen.smalley.work@gmail.com>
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

When a Xen policy is converted to CIL from its module form, as
"checkpolicy -C" does for a policy.conf, its devicetreecon statements
are left out without a message, and the policy that is compiled from
the CIL does not label these device tree nodes.

The table of the functions that write the Xen object contexts has no
entry for the device tree contexts.  Add one that writes them as the
converter for kernel policies does.

Fixes: f0290677091e ("libsepol, checkpolicy: add device tree ocontext nodes to Xen policy")
Reference: ANT-2026-UWMF32TL
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/module_to_cil.c                  | 16 +++-
 libsepol/tests/libsepol-tests.c               |  2 +
 .../test-module-to-cil/xen-devicetreecon.conf | 27 ++++++
 libsepol/tests/test-module-to-cil-xen.c       | 82 +++++++++++++++++++
 libsepol/tests/test-module-to-cil-xen.h       | 10 +++
 5 files changed, 136 insertions(+), 1 deletion(-)
 create mode 100644 libsepol/tests/policies/test-module-to-cil/xen-devicetreecon.conf
 create mode 100644 libsepol/tests/test-module-to-cil-xen.c
 create mode 100644 libsepol/tests/test-module-to-cil-xen.h

diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 837218383cfb..29de7186a6d0 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -3478,6 +3478,20 @@ static int ocontext_xen_pcidevice_to_cil(struct policydb *pdb,
 	return 0;
 }
 
+static int ocontext_xen_devicetree_to_cil(struct policydb *pdb,
+					  struct ocontext *dtrees)
+{
+	struct ocontext *dtree;
+
+	for (dtree = dtrees; dtree != NULL; dtree = dtree->next) {
+		cil_printf("(devicetreecon \"%s\" ", dtree->u.name);
+		context_to_cil(pdb, &dtree->context[0]);
+		cil_printf(")\n");
+	}
+
+	return 0;
+}
+
 static int ocontexts_to_cil(struct policydb *pdb)
 {
 	int rc = -1;
@@ -3504,7 +3518,7 @@ static int ocontexts_to_cil(struct policydb *pdb)
 		ocontext_xen_ioport_to_cil,
 		ocontext_xen_iomem_to_cil,
 		ocontext_xen_pcidevice_to_cil,
-		NULL,
+		ocontext_xen_devicetree_to_cil,
 		NULL,
 	};
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 39812cd7c036..cebabd123e34 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -70,6 +70,7 @@
 #include "test-write.h"
 #include "test-cil-emptyname.h"
 #include "test-cil-neverallowx.h"
+#include "test-module-to-cil-xen.h"
 #include "test-cil-validatetrans.h"
 #include "test-cil-filecon-any.h"
 #include "test-cil-write-ast-classorder.h"
@@ -172,6 +173,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(write);
 	DECLARE_SUITE(cil_emptyname);
 	DECLARE_SUITE(cil_neverallowx);
+	DECLARE_SUITE(module_to_cil_xen);
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_write_ast_classorder);
diff --git a/libsepol/tests/policies/test-module-to-cil/xen-devicetreecon.conf b/libsepol/tests/policies/test-module-to-cil/xen-devicetreecon.conf
new file mode 100644
index 000000000000..877ca42f0392
--- /dev/null
+++ b/libsepol/tests/policies/test-module-to-cil/xen-devicetreecon.conf
@@ -0,0 +1,27 @@
+class xen
+
+sid xen
+
+class xen { settime }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain xen { settime } ( h1 dom h2 );
+')
+
+type sys_isid;
+type serial_t;
+type crypto_t;
+allow sys_isid self : xen settime;
+role sys_role;
+role sys_role types { sys_isid serial_t crypto_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid xen gen_context(sys_user:sys_role:sys_isid, s0)
+
+pcidevicecon 0xc800 gen_context(sys_user:sys_role:crypto_t, s0)
+devicetreecon "/soc/serial@1c28000" gen_context(sys_user:sys_role:serial_t, s0)
+devicetreecon "/soc/crypto@30900000" gen_context(sys_user:sys_role:crypto_t, s0)
diff --git a/libsepol/tests/test-module-to-cil-xen.c b/libsepol/tests/test-module-to-cil-xen.c
new file mode 100644
index 000000000000..96e1acff2923
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-xen.c
@@ -0,0 +1,82 @@
+#include "test-module-to-cil-xen.h"
+
+#include "helpers.h"
+#include "parse_util.h"
+
+#include <sepol/module_to_cil.h>
+#include <sepol/policydb/link.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+
+#define POLICY "policies/test-module-to-cil/xen-devicetreecon.conf"
+
+extern int mls;
+
+int module_to_cil_xen_test_init(void)
+{
+	return 0;
+}
+
+int module_to_cil_xen_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Every Xen object context of a source policy must be written to CIL;
+ * devicetreecon statements used to be left out without any message, so the
+ * policy compiled from the CIL no longer labeled those device tree nodes.
+ */
+static void test_module_to_cil_xen_devicetreecon(void)
+{
+	policydb_t basemod;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	/* test_load_policy() cannot select the Xen target platform */
+	if (policydb_init(&basemod))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	basemod.policy_type = POLICY_BASE;
+	basemod.mls = mls;
+	basemod.policyvers = MOD_POLICYDB_VERSION_MAX;
+	policydb_set_target_platform(&basemod, SEPOL_TARGET_XEN);
+
+	if (read_source_policy(&basemod, mls ? POLICY ".mls" : POLICY ".std",
+			       "test-module-to-cil"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_module_policydb_to_cil(out, &basemod, 1) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(
+		buf, "(pcidevicecon 0xc800 (sys_user sys_role crypto_t ("));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf,
+				      "(devicetreecon \"/soc/serial@1c28000\" "
+				      "(sys_user sys_role serial_t ("));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf,
+				      "(devicetreecon \"/soc/crypto@30900000\" "
+				      "(sys_user sys_role crypto_t ("));
+
+	free(buf);
+	policydb_destroy(&basemod);
+}
+
+int module_to_cil_xen_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "module_to_cil_xen_devicetreecon",
+				test_module_to_cil_xen_devicetreecon)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-module-to-cil-xen.h b/libsepol/tests/test-module-to-cil-xen.h
new file mode 100644
index 000000000000..4dd73b7f1052
--- /dev/null
+++ b/libsepol/tests/test-module-to-cil-xen.h
@@ -0,0 +1,10 @@
+#ifndef TEST_MODULE_TO_CIL_XEN_H__
+#define TEST_MODULE_TO_CIL_XEN_H__
+
+#include <CUnit/Basic.h>
+
+int module_to_cil_xen_test_init(void);
+int module_to_cil_xen_test_cleanup(void);
+int module_to_cil_xen_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

