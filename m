Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492081;
	b=QOHdePEzRdxGUP8uoy/QQI4zmYZlkNuemW6kSln6SDxT4MdREGENPceOb/8LSjYyVtaZ
	 ZdZMQqQ0T0NjJ0fIB6rFgoeDTgNx0uV8KTQuqhzYk8gz3rUEzIVb789wMI/2e3RDs50Vr
	 KtyF6tzGZapOd21G8mglFbZziUF41ZY0cHLV+IYRAuK+u5B4PasYZsF5HnJM/SbdNdCIn
	 VyemcHBdia7KBIInrI47p0lae7246mLL6/wyM2qX+saCVfpM8NmWFIBKydk1JJOKKDdaB
	 Ieb9jli8ZC1Lho+mBk1FCqZEhtUuX6YLEQYVPl7gdrU0/7SB7NnH7NjFY/8ajdldPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6zNYICY8H1b1nyFKZWxT/s9O5NVBwQNqRSdDseyBTEQ=;
	b=B8cro8tboB/+/CkERtDubuqR17o+hQORdKhlprHJpUbPIHjN9NB+YrdsGVkG/69leXrP
	 YddvV7n4nuCKQE2xh819ATGHT6GS7aOZgg3LIfJ2ENs/cTq1m33WjG/kXmYFTyBU1xf+W
	 DtfeFbwsbRCvPVKzbVPj7UaEx3EmomdZzRQ3NcFvmF9/O3JE47fHVWlsXhYGd/se9kQ61
	 y/PFTj1XPJyk3m+Nfg3W77NXiNjkXTqYE7/TONJA9bDa9XMX90qzb4/QhnToXkWT/HPTZ
	 ICwvUJ21q3z/e3X5tSaXzwa2aMQ7p/MapY201aXU0CDvYBA4T/TIRhcGdyiHtv9ydSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZLe75Bg;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD512606A69B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD512606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZLe75Bg
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5608e3fb864so65797531cf.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492080; x=1799096880; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zNYICY8H1b1nyFKZWxT/s9O5NVBwQNqRSdDseyBTEQ=;
        b=RZLe75BgHVA7RijsEISxFULoY9c6PgD1XmVHMT9cyFBfL2U8ocT9mWJ2NOeuO0AewO
         enFy3gOpfa7WcT6RyJiLWMl0Qkiq/6BgawvxxneI221Xo0VHCWcE9GGpYV3VtiHC8AUQ
         W28jQ2qnPxb9V4FJKkve/FW/o5c4K/NgBCPLvqmPqNs/sbT8LgUlWX5gXXaaTbHcnvXP
         7oGBX1HzGY5VhgiC3PQPueMBzO8+OC2sS+h0xC7xPH9fky9PBNIWSrPwaH6dLKo73tF7
         Gpkt2k+lBy2IooHXHSP1c/OUihmlAX5AJas0rz5Tr1+ROmskMcABPlFuFM2z+Zg9ez+D
         YDWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492080; x=1799096880;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6zNYICY8H1b1nyFKZWxT/s9O5NVBwQNqRSdDseyBTEQ=;
        b=PgIQjSRdSl+u1ueoz0DsJHSDDIfK578IrCmUIZcHdpA4QGtM3fAZZSaxwQVfOxmAUO
         1NzHI0+olnCRYCgf0mjBfJpHpezopp2KIC1Cn7zXvs0BDNFsMMY+A1bRrflDmSUYl1eW
         6otqzHIclweY/ar/ZTeVUUQu1CmGpkd/TtsRE3FTrsgO1AnWt4xlvYQ4HZhG4al5pcqi
         f9Jl7OjHjs5SXaT9ozI2nQ49PspjBZeS9a1TSHtd8vbkAgoNhCnij/ZvgQSox3H8hh4j
         yiZ8oU3Xw7wmk2KAwcNPnjABz0eGTBVid8/R5iI13gfNdbSif6b0jdOKsYdAKCEyhXCU
         +Y2g==
X-Gm-Message-State: AB4q+uE8PB+h1zzqqj5AzSFsO/uQzfPJHkQyY9U3866zAB1GlfErI7lt
	R1cKNdeP7ID0BbdujKND0aiZdk0DRwZDkx64xu/xJj/SQ4AaMuhkjExvGac0+Xjf
X-Gm-Gg: AZFdTZfV3FlN+GZ6yS7DsaGLKanGatG1+nOJ1CyPPBxW8uWgVi3W4K+yKGVpDz7MZ4e
	wEUdoDZ5q4iDFxmOEjIYTcz9r1TgrSHLA1fLRb4bDBnagKENaAy49BuEWKCywi+dGJiMkN+Fx4D
	SNDTFvpPQf8YgeWxyPFBr6je/OIdLjfvFwaGWAXCoMF1LgZZYvn/3eSH2lThTFOamB7yYwy0/hb
	SG2VpZAJm8NWKy5MdolEFTQyYVJyIQHPBAIGv1cqcZvtP2WEwBhYKTvuNqYcVzIBwZx2+IFZ7vr
	LXzRE7ZJtHE9rM5KkI5niKDEG4jfwoZ60OeNVdDBLz1VHHhZWX6nvAPGwXkf0UPxwDyEl9cS937
	sxwlnhEzaAp4K5QthoXHMbO38xlHTQxxfR5+CwY6YHYF4n9B5d/HUVF8qCzMzkQjcQYKcK/nFNe
	KbTBH2hZBicBCtW5+Lt0qGWUf+b6SGBHZv3ZEsyQmuo7FiA3tflX2WCdhpYf3xrgu7lqp7zcPV/
	cKUg2DzmQpcIlTOQuX18dqVNZcuKivhE7E1hiaS5BBHYhz0lCOsss0Q8zaCO5vAUIHAsEx5Myqm
	lVDRS7jqg623QRqvFSgyC9VDAIGxzyNLKOkn5ggNPyvw3VKmKJNC0n8mgCzRfW8+Ow+7lcdMqEv
	nIGUEf3geVjUSjJAVRg3r6XIpzxb5BdBWb98yjFzGxXkOyMN7Aeyktcdu08OWhjwJ0ibr05P24m
	2QSuO9BV6Ofnr60iDSAwOYWitL4JWhnRnPzrO2rG1+WujglGopkg1W9sYn1DX4y1UozAm/
X-Received: by 2002:a05:620a:2986:b0:94c:9c7d:6615 with SMTP id af79cd13be357-9562c2ecc5cmr3782350085a.24.1798492079485;
        Mon, 28 Dec 2026 13:07:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 085/423] libsepol/cil: fail for a wildcard-only netifcon with an inline context
Date: Mon, 28 Dec 2026 16:00:36 -0500
Message-ID: <20261228210648.3758819-85-stephen.smalley.work@gmail.com>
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

A netifcon statement for the interface name "*" or "?" is reported
as invalid, but the policy is built all the same when one of its two
contexts is written in place:

    (netifcon * (u r t ((s0) (s0))) (u r t ((s0) (s0))))

"Invalid netifcon" is logged, cil_compile() returns success and the
statement is in the policy.  With two named contexts the compilation
fails as intended.

__cil_verify_netifcon() jumps to its error label without setting the
return value, which is still that of the last context check, and
only named contexts are not checked there.  Set it.

Fixes: b98552bab19c ("libsepol/cil: reject wildcard only network interface names")
Reference: ANT-2026-LV4SXDU3
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c      |  1 +
 libsepol/tests/libsepol-tests.c    |  2 +
 libsepol/tests/test-cil-netifcon.c | 98 ++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-netifcon.h | 10 +++
 4 files changed, 111 insertions(+)
 create mode 100644 libsepol/tests/test-cil-netifcon.c
 create mode 100644 libsepol/tests/test-cil-netifcon.h

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index c14d6e2ae21a..a721facf0046 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -1406,6 +1406,7 @@ static int __cil_verify_netifcon(struct cil_db *db, struct cil_tree_node *node)
 
 	if (strcmp(netif->interface_str, "?") == 0 ||
 	    strcmp(netif->interface_str, "*") == 0) {
+		rc = SEPOL_ERR;
 		goto exit;
 	}
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 786bea6e61d3..40699683e307 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -22,6 +22,7 @@
 #include "test-cond-normalize.h"
 #include "test-ebitmap.h"
 #include "test-linker.h"
+#include "test-cil-netifcon.h"
 #include "test-expander.h"
 #include "test-expander-xperms.h"
 #include "test-deps.h"
@@ -86,6 +87,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cond);
 	DECLARE_SUITE(cond_normalize);
 	DECLARE_SUITE(linker);
+	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(expander);
 	DECLARE_SUITE(expander_xperms);
 	DECLARE_SUITE(deps);
diff --git a/libsepol/tests/test-cil-netifcon.c b/libsepol/tests/test-cil-netifcon.c
new file mode 100644
index 000000000000..60df5f329c75
--- /dev/null
+++ b/libsepol/tests/test-cil-netifcon.c
@@ -0,0 +1,98 @@
+#include "test-cil-netifcon.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+#define NAMED "c"
+#define ANON "(u r t ((s0) (s0)))"
+
+static const char base_policy[] = "(class file (read))\n"
+				  "(classorder (file))\n"
+				  "(sid kernel)\n"
+				  "(sidorder (kernel))\n"
+				  "(sensitivity s0)\n"
+				  "(sensitivityorder (s0))\n"
+				  "(user u)\n"
+				  "(role r)\n"
+				  "(type t)\n"
+				  "(roletype r t)\n"
+				  "(userrole u r)\n"
+				  "(userlevel u (s0))\n"
+				  "(userrange u ((s0) (s0)))\n"
+				  "(context c " ANON ")\n"
+				  "(sidcontext kernel c)\n"
+				  "(allow t self (file (read)))\n";
+
+int cil_netifcon_test_init(void)
+{
+	return 0;
+}
+
+int cil_netifcon_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile_netifcon(const char *name, const char *if_ctx,
+			    const char *pkt_ctx)
+{
+	cil_db_t *db = NULL;
+	char buf[128];
+	int rc;
+
+	rc = snprintf(buf, sizeof(buf), "(netifcon %s %s %s)\n", name, if_ctx,
+		      pkt_ctx);
+	CU_ASSERT_FATAL(rc > 0 && (size_t)rc < sizeof(buf));
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base_policy, strlen(base_policy));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+
+	rc = cil_add_file(db, "netifcon.cil", buf, strlen(buf));
+	CU_ASSERT_EQUAL_FATAL(rc, SEPOL_OK);
+
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/*
+ * An interface name that consists only of a wildcard is invalid, no matter
+ * whether the contexts of the statement are named or anonymous.
+ */
+static void test_cil_netifcon_wildcard_only(void)
+{
+	CU_ASSERT_EQUAL(compile_netifcon("eth0", NAMED, NAMED), SEPOL_OK);
+	CU_ASSERT_EQUAL(compile_netifcon("eth0", ANON, ANON), SEPOL_OK);
+	CU_ASSERT_EQUAL(compile_netifcon("eth*", NAMED, NAMED), SEPOL_OK);
+	CU_ASSERT_EQUAL(compile_netifcon("eth?", ANON, ANON), SEPOL_OK);
+
+	CU_ASSERT_EQUAL(compile_netifcon("*", NAMED, NAMED), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("*", ANON, NAMED), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("*", NAMED, ANON), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("*", ANON, ANON), SEPOL_ERR);
+
+	CU_ASSERT_EQUAL(compile_netifcon("?", NAMED, NAMED), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("?", ANON, NAMED), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("?", NAMED, ANON), SEPOL_ERR);
+	CU_ASSERT_EQUAL(compile_netifcon("?", ANON, ANON), SEPOL_ERR);
+}
+
+int cil_netifcon_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_netifcon_wildcard_only",
+				test_cil_netifcon_wildcard_only)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-netifcon.h b/libsepol/tests/test-cil-netifcon.h
new file mode 100644
index 000000000000..a007177409ff
--- /dev/null
+++ b/libsepol/tests/test-cil-netifcon.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_NETIFCON_H__
+#define TEST_CIL_NETIFCON_H__
+
+#include <CUnit/Basic.h>
+
+int cil_netifcon_test_init(void);
+int cil_netifcon_test_cleanup(void);
+int cil_netifcon_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

