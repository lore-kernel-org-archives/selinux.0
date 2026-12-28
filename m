Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492170;
	b=TZmQX37RMkMxvJExIYnXkMjMCVQn03Ld6yQ0LDcJmD7YkoPnlsaHrSo/HdXVH4OvKCZp
	 Z4wxNgLMYQARYQvn8jo812XAb7+2lGI6fx2uSKEaTSIz5qxWvjg7DOSDEtvY6p1vBsJ5z
	 1FWDKgJ9kFB5rK77VjhAkTcSNWrh7GyOHxVVV5IP7Do2z4VmuvO0+B2nKIYhYTNVh73nG
	 lV+pDEBDfuMlUC5sWGB5ROb01t6BqnIKbOpg4+lv4f3AuKwoY8WljkkH5Q1uOXc+anVrp
	 nbN9wzhWuW35IKsaHt0TgF9f19+yQ3sBGQtB77yg8TM0br0o2h5joCIpHWgYNLmz3pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8oikV1jQaaQw+8W4CkfugSJJqjFNTskx1Jj04yXxznE=;
	b=JF9sDf2LEyHNE9UV2F1OVlhml4BnUSeIzCGYS0W+WqTH2k2LeIBq7IIotZ9UJ7Wq4QD3
	 XcWcCd5E0xXVYmi+iHhFZw0Cz6wfMSDUd9or12c5IgD2Kh86QyaK4IMLOUUdboSNq9oWh
	 x/ov2B/0KohxlMfFp0ptR3/KZGW/XOBWjc4xT54pNp0ZdYo5iQpLiuVmoW6/WIu17skYa
	 ygebEjLOHryT5OrvK+HbI7eSxqT5A2YbEtGB0UwykrE4HWPNgwVeOu/FqYaLY0t4GHAyw
	 Jbkgsnlw55Hd4LMJHumHaYnqnikjF/1tCALIAJM+K0JjjG71Y+hp/HQ3vQTL11N7O4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq7kDbeC;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D718606A6A2
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D718606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yq7kDbeC
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-953020da262so852638485a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492169; x=1799096969; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oikV1jQaaQw+8W4CkfugSJJqjFNTskx1Jj04yXxznE=;
        b=yq7kDbeCFsOkVtNXL9KbOTADrTEYC1DSOOACcCpwCi8w8diYdNsz/SOxskLfdpqWkS
         6MIAQN8HogqexCx7J09nTfO/ASI1uBzuoLVSHMUVx1jA5SWTjGXUyctAeMipfOkdWJLg
         gyLTAAIELBQi6RsgqA/mjLj0dgdcO40v7YuZKWS64b2J0toHJ37Qjn8l90ja7Ug/vcrG
         ZyIIIGmXt5TUYX1mZnM/EMlaN4zFJ1qBGsBeRawbm8ZcpPTuLiAz9Byvl8RFH53wLxFu
         +DC+PU3JcUcMNFCU/LLcv/jfpk689V9Y1to7ShvrlbPVRPaD+/HsMk1peOr7s+UnJ0k/
         rrsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492169; x=1799096969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8oikV1jQaaQw+8W4CkfugSJJqjFNTskx1Jj04yXxznE=;
        b=jXU9gKKqjZtNRPfQgZsTRaXdpRCvNU8IaZ0Q0K+VaIMvlHPTF5/I34tVhzJhCccNYi
         GRFu9R+xajHzJgi9bpvmoGTdaW/S2/5emkk4LzuoRDteeW6+7XtArNJvVVZsCUme1YbM
         lZhRrrzfMSXEzzMtOTOAYgwItpgBESYMYxSs4NM3pk1u2cCj5lSE4UBcUnOaKOUQ35gj
         P7OKV9Dw/pGXBTVDMUAGO4/dKm2vhRElZOSKqCwTyQE542Ocuq9bYzvHzLYTdWEjjubs
         8UauudjazPRfdeSqlZlpJ9CJh3HTvd5cujyRN5uwuiiwDitqK7FjxSuhoYulJLHAnyu7
         KRWg==
X-Gm-Message-State: AB4q+uHP0gL2k5Yh4T+g6HzIkDUtKAIxk4Jgex6H/MusvFjNQneTnu1r
	fMfok/y9h2AKBgvW9CjGiYiGpsHMhQ6dPPkoai6uor845Z+RwlszwhJgYfTK8U1l
X-Gm-Gg: AZFdTZfmdsqUjlRClgf4UgaDkQZublUwxX/CtTsTyJpFYB3arZYPiqUXjEw6xb/muIL
	tk8oQPaWTjmbAvnAkZ8dV69aI3kCl0fQMFi659N/MMvUg4yeU6QbH+hKwrZOp2YoAV/soGkYwho
	wZd75FOADlDcLo+drL8mjNpNDXEmFomcmUPi+4m1pXkMfQN7rrJxUlBwrhzq2FK0UEFAa9Shvbx
	hFJKV/1DEkeVZZzpZ2xTEH57QTPLXATZzXrAEEpsPTosy17Kj4hcFEyFjFsCDmnYVK5dkWU+G4y
	OaNNEnjAK08sjmHlr1tCcILc/x5Yf41og3WZDyv+WxmgJVkuui3Y7C1++HMQckgNZqRg50rPsZb
	X1dWH9u/s7+T/+Q+WrgPCGt1Ia3CRoVj+jSoPobmeHUmg+CoS+9C08eOVySpdMEZ+1aBEgUPq2p
	w6NI+mSv+8p6FhSmAFU8VvHrXQp7dEvlwrozjXsflfbUFpbB6iYfJsyZOWIrFfLNpYBJjzA8ZN3
	o780mU85MKMZcmXs6GdydZ9ntrJjuX+xlu4/YDcOk5embzxBJhUQPwGWfQ4JB5vFbdJ6RaHHt2h
	NsA3dYmL3ftAbv50heKS6PB7xJNoyfzqzakNWs5YxltGTemvMdOXpDmPX6nnRg/9MvrR0GODWKS
	XMH8gKU+zM+sbyaZOGd9JjGc3jAo02TdxJuRBUJzMwaOvYjgSux1GP4EjIYrR/eH9a/lPcooTJj
	fBXWoIpa8/jNz/vhW2cD7kHT7Ci3ntOOYgm12jE3Fy26DuqcI23DLiZKQUOg8+IvkskPFm
X-Received: by 2002:a05:620a:40ce:b0:952:e017:3829 with SMTP id af79cd13be357-9562a7bdf1dmr3533636685a.25.1798492169251;
        Mon, 28 Dec 2026 13:09:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 235/423] libsepol/cil: refuse a tunable that follows a nested tunableif
Date: Mon, 28 Dec 2026 16:03:06 -0500
Message-ID: <20261228210648.3758819-235-stephen.smalley.work@gmail.com>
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

A tunable may not be declared in a tunableif, and secilc says so:

    tunable is not allowed in tunableif

It does not when the tunable comes after a tunableif that is nested
in the same branch:

    (tunableif a
        (true
            (tunableif a (true (type t)))
            (tunable c true)))

When a tunableif ends, the builder forgets that it is in a tunableif,
also when the one that ends is in another one.  Look for an enclosing
tunableif at that point.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-JBGQ84QX
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c    |   9 +++
 libsepol/tests/libsepol-tests.c     |   2 +
 libsepol/tests/test-cil-tunableif.c | 118 ++++++++++++++++++++++++++++
 libsepol/tests/test-cil-tunableif.h |  10 +++
 4 files changed, 139 insertions(+)
 create mode 100644 libsepol/tests/test-cil-tunableif.c
 create mode 100644 libsepol/tests/test-cil-tunableif.h

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index df22e5a69efc..8fa74e095277 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -6788,7 +6788,16 @@ __cil_build_ast_last_child_helper(struct cil_tree_node *parse_current,
 	args->ast = ast->parent;
 
 	if (ast->flavor == CIL_TUNABLEIF) {
+		struct cil_tree_node *n = ast->parent;
 		args->tunif = NULL;
+		/* Tunableifs can be nested */
+		while (n && n->flavor != CIL_ROOT) {
+			if (n->flavor == CIL_TUNABLEIF) {
+				args->tunif = n;
+				break;
+			}
+			n = n->parent;
+		}
 	}
 
 	if (ast->flavor == CIL_IN) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 27f5b05949d7..765551a68bbb 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -83,6 +83,7 @@
 #include "test-cil-validatetrans.h"
 #include "test-cil-constraint-names.h"
 #include "test-cil-filecon-any.h"
+#include "test-cil-tunableif.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -197,6 +198,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_validatetrans);
 	DECLARE_SUITE(cil_constraint_names);
 	DECLARE_SUITE(cil_filecon_any);
+	DECLARE_SUITE(cil_tunableif);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-tunableif.c b/libsepol/tests/test-cil-tunableif.c
new file mode 100644
index 000000000000..0a54b56cd8c2
--- /dev/null
+++ b/libsepol/tests/test-cil-tunableif.c
@@ -0,0 +1,118 @@
+#include "test-cil-tunableif.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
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
+			   "(type kernel_t)\n"
+			   "(roletype r kernel_t)\n"
+			   "(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+			   "(tunable a true)\n";
+
+/* Tunable declared ahead of a nested tunableif. */
+static const char before[] = "(tunableif a\n"
+			     "  (true\n"
+			     "    (tunable c true)\n"
+			     "    (tunableif a (true (type t)))))\n";
+
+/* Tunable declared once a nested tunableif has ended. */
+static const char after[] = "(tunableif a\n"
+			    "  (true\n"
+			    "    (tunableif a (true (type t)))\n"
+			    "    (tunable c true)))\n";
+
+/* Same as above, but in the false branch, which is not taken. */
+static const char after_false[] = "(tunableif a\n"
+				  "  (true (type t))\n"
+				  "  (false\n"
+				  "    (tunableif a (true (type t)))\n"
+				  "    (tunable c true)))\n";
+
+/* A block sits between the outer tunableif and the nested one. */
+static const char after_block[] = "(tunableif a\n"
+				  "  (true\n"
+				  "    (block b\n"
+				  "      (tunableif a (true (type t)))\n"
+				  "      (tunable c true))))\n";
+
+/* Tunable declared once the outermost tunableif has ended. */
+static const char outside[] = "(tunableif a\n"
+			      "  (true\n"
+			      "    (tunableif a (true (type t)))))\n"
+			      "(tunable c true)\n";
+
+int cil_tunableif_test_init(void)
+{
+	return 0;
+}
+
+int cil_tunableif_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile(const char *name, const char *cil)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, name, cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/* No tunable may be declared below a tunableif, at any depth. */
+static void test_cil_tunableif_tunable_inside(void)
+{
+	CU_ASSERT_NOT_EQUAL(compile("before.cil", before), SEPOL_OK);
+	CU_ASSERT_NOT_EQUAL(compile("after.cil", after), SEPOL_OK);
+	CU_ASSERT_NOT_EQUAL(compile("after_false.cil", after_false), SEPOL_OK);
+	CU_ASSERT_NOT_EQUAL(compile("after_block.cil", after_block), SEPOL_OK);
+}
+
+static void test_cil_tunableif_tunable_outside(void)
+{
+	CU_ASSERT_EQUAL(compile("outside.cil", outside), SEPOL_OK);
+}
+
+int cil_tunableif_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_tunableif_tunable_inside",
+				test_cil_tunableif_tunable_inside)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_tunableif_tunable_outside",
+				test_cil_tunableif_tunable_outside)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-tunableif.h b/libsepol/tests/test-cil-tunableif.h
new file mode 100644
index 000000000000..892339834aa1
--- /dev/null
+++ b/libsepol/tests/test-cil-tunableif.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_TUNABLEIF_H__
+#define TEST_CIL_TUNABLEIF_H__
+
+#include <CUnit/Basic.h>
+
+int cil_tunableif_test_init(void);
+int cil_tunableif_test_cleanup(void);
+int cil_tunableif_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

