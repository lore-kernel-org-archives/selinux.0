Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492165;
	b=OitDsuLCoD/9HBjgc5PsjBFeBCtiFF/ft9rtOAcbFyhLcBh/AtydW5PWdafJHgFt7vNz
	 EVLW4kDm6x4Nmn8g9LQNavSuyuScKVneMrrtAEUnyU2YUk9LD8GaRw4yVAZslpHV9Hpqd
	 EG54RD/7+SvUKhQhFRVKaFQdUqhjk+zxE0mGqhxhxtR5PTpyb+jhSr8P3DGHch9zlI2vI
	 XvYDhha9jTuDDtrXOTdWCyHoZBKR0YOmjGTeWENXIREt2MZeSIA5kBgejZyEk8qW1kGhH
	 cK6JrxGA0C0DqnT7cDcH3IejG9N1tVhjBljrzXMpKCkfooPK0pSc3VCA2j1UL8vQHkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SVWKIxMV6j/5P5aOpvwU3vo+xgQYqvFxp+ueEi6cRoM=;
	b=aQFJ6oDLlnRWtRpTQ9e6L+ivkXMpxKxb8TFZ3HFGOKv/RB+BxUwU35o4Bse9cfxkq+8E
	 DHyXjkna9FzpJJ5frfbF+zwhuYbJTA9epE0wJkj1OAE1owDGJAZOP4HMU5u+GZVRQk8jg
	 iQM20Fdei6WSZJY8rbB1nbranVJa7UiYmPUOIspBP+VVBxozfD4uP4cwegb72zpYiTYcR
	 7+zyHTLV+EisIIK6SPlaLPeSkkbIHCaco62ML0eS+xuvJbUjyiWbtZd1NzkI/3kXbcmsF
	 bQx53t/N4G7NGlXJWtF6G4NBXW7CyFQxmcidJuyj3Trhte1/9x9ulpqwsNn8xM1FzSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X67oS4CK;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A48C606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A48C606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X67oS4CK
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952c36154ceso565399885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492164; x=1799096964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVWKIxMV6j/5P5aOpvwU3vo+xgQYqvFxp+ueEi6cRoM=;
        b=X67oS4CKvM//zaw6xR4ePorRSgaUiOZyfN/WQd+hjXobaOqrH6GhuE1IHmDXAZ4mdi
         U8VWx2EE64VSOEl/64OmS2rpn6xtYuN+EwfbqOEYqpbq7AYJRaHczV3gDVnXv59DcJGB
         Bw2mjpzowDH+UW8tjjaSaPccMtO6GeKJwdrCBHQjKHDBigd1CGR+fvbiKJ2N2ARGt5na
         e/2VxPY8k3l4H7NKS6dFqemGBWde5UuZvCJyqctlRAw53L4CRO0lh2SmxGvWVqEbw/pL
         iU0WDaS0H5pyLr8eLjljT7Nz6IPrMsHAEJtUHSnZ3h6aMoneKvCyTeZLMiEBc8nAgjEJ
         vRmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492164; x=1799096964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVWKIxMV6j/5P5aOpvwU3vo+xgQYqvFxp+ueEi6cRoM=;
        b=BDKtXcyrMB11j6+TGR6kp7x9osqvomxRHid4Lt8g5JwYRWmHyUEuJ0DIe/iT9XdqxH
         Gybdq44gJrhGgFTACIbKAtv+3KaG59Q8DFdWDHoTK7zwtp0zuf3Tyb1impLB8lq8+gnV
         JuWG8QUhfpThKz3Wvi1hFURB426C5hjaTx4MRKX4PIwtqnPidI+D1nP38qSegMS15Ql5
         PNLQC/fioaFRAmkvLEqCWmNxfvtK5rBD2DK+1g7t9YFxotPbgqwzDJgXC4WAi4WFClX+
         D42J0xR26MBg32yu1QwUeOcoXVGTZoJq/b3NH5KKho15RFas5cW1QStfm2J5MqyjMrX3
         /wnw==
X-Gm-Message-State: AB4q+uF7im5uRGUtwhADZoyeRcooujM6suARFHwqxv2dEVsip3w0TjkR
	bnv7oZ+0dCj3qlNud4JfnMLPDmqk8239J3aqJvNuEuU9qUQp526rDQtZgISGeH2u
X-Gm-Gg: AZFdTZeAAsCxqWclAs3ey/m39TTnVCaD4hOFgUwlc7fQkfb7qzw1660j/rn8uJahq36
	kchut0BD4ZdLtocaS+FtVaerAl+SpMPJTshSdE6FHGFavYM84uU01rdcnbcEDhDOMEITg7/2bX1
	qFYvi/07+29QIqEk0PoOyUkCqlLtRmQ16cPhd9YnsJT63sk+RmEZg10w0KTsktWuNxTEqwUf3o0
	+lcEt7Wkry3fouyekzgYzGgeGJCiiQz6CcMX8cZIuj8qWSFRfD+lbRFTBWnP8IhzH0KKkBIv8PC
	x63ugFHg6IIBzdGh7w1ySjGUjH2/uDzEHOE/QsU6HJ7yq58SUkuyOyKY/RqA8yC4kFXgZWh9oqw
	HdJ/FyizSw10xT3JTLItd1IZlNxPwFNuM9OxPzE8jd0pgVvplmRX/KZLtytNehdXfF6gppk32OS
	7BMBItyyTe0zeRa0Fdhp72tpM4/d0uKp9ue1RASbciFWxwiAn7Tv1EWb3/y4htDt3mmN9jD9vCL
	KtNTrE6CXbakxP8fVt15MV+xhLOwctQ40QzHHBuVl6lbL3n+87KGHou1/+ktlfjzUCZd8Nrj0W9
	VNi+mkQz7XZMw2bu8b8foWWmiVTfdY7iD2F9s90kOkDcRhVN9QD9SzigXTupracsOZ57ALJnvM/
	eHnBXzhw9U7wahODOfsoqIH5tnc19M/pmmZohtOQpJQXXO0aArq9B4cooHFlhm0h8nz7Kr0fwJV
	spG7uO1u9B8cpD0Do/2UezD2jGRzAz8+8FGiw8VfnrB0rb0OrFMLXlGcZKSo7ThM8daHpX
X-Received: by 2002:a05:620a:690d:b0:939:6de6:9518 with SMTP id af79cd13be357-9562c001eddmr3946725385a.47.1798492163561;
        Mon, 28 Dec 2026 13:09:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 225/423] libsepol/cil: do not take a list of one element in a filecon for no context
Date: Mon, 28 Dec 2026 16:02:56 -0500
Message-ID: <20261228210648.3758819-225-stephen.smalley.work@gmail.com>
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

The context of a filecon that is a list of one element is taken for
the empty list, whatever the element is.  With a context that has a
name put in parentheses by mistake,

    (filecon "/etc/shadow" file (shadow_context))

is accepted with no message, and the entry in the file contexts is

    /etc/shadow    --    <<none>>

The name is not looked at, so this is also so for one that is not
declared.  The same list is refused in the other statements with a
context, such as portcon.

An empty list has no element and is handled before this test, so the
test only meets lists of one element.  Remove it: such a list is now
an error,

    Bad context
    Bad filecon declaration at policy.cil:17

and () is no context, as before.

Reference: ANT-2026-D4HBBKB2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c  |  16 ++---
 libsepol/tests/libsepol-tests.c   |   2 +
 libsepol/tests/test-cil-filecon.c | 104 ++++++++++++++++++++++++++++++
 libsepol/tests/test-cil-filecon.h |  10 +++
 4 files changed, 122 insertions(+), 10 deletions(-)
 create mode 100644 libsepol/tests/test-cil-filecon.c
 create mode 100644 libsepol/tests/test-cil-filecon.h

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index 3a6eaf44544c..df22e5a69efc 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -4278,19 +4278,15 @@ int cil_gen_filecon(struct cil_db *db, struct cil_tree_node *parse_current,
 	}
 
 	if (parse_current->next->next->next->cl_head == NULL) {
+		/* an empty list also ends up here, with a NULL context_str */
 		filecon->context_str = parse_current->next->next->next->data;
 	} else {
-		if (parse_current->next->next->next->cl_head->next == NULL) {
-			filecon->context = NULL;
-		} else {
-			cil_context_init(&filecon->context);
+		cil_context_init(&filecon->context);
 
-			rc = cil_fill_context(
-				parse_current->next->next->next->cl_head,
-				filecon->context);
-			if (rc != SEPOL_OK) {
-				goto exit;
-			}
+		rc = cil_fill_context(parse_current->next->next->next->cl_head,
+				      filecon->context);
+		if (rc != SEPOL_OK) {
+			goto exit;
 		}
 	}
 
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index f82b92d6120b..7914ec65524a 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -27,6 +27,7 @@
 #include "test-linker-bounds.h"
 #include "test-filename-trans.h"
 #include "test-cil-fsuse.h"
+#include "test-cil-filecon.h"
 #include "test-bounds.h"
 #include "test-cil-ibpkeycon.h"
 #include "test-cil-netifcon.h"
@@ -134,6 +135,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(linker_bounds);
 	DECLARE_SUITE(filename_trans);
 	DECLARE_SUITE(cil_fsuse);
+	DECLARE_SUITE(cil_filecon);
 	DECLARE_SUITE(bounds);
 	DECLARE_SUITE(cil_ibpkeycon);
 	DECLARE_SUITE(cil_netifcon);
diff --git a/libsepol/tests/test-cil-filecon.c b/libsepol/tests/test-cil-filecon.c
new file mode 100644
index 000000000000..9a5dcc53fcaa
--- /dev/null
+++ b/libsepol/tests/test-cil-filecon.c
@@ -0,0 +1,104 @@
+#include "test-cil-filecon.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdlib.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] = "(class file (read))\n"
+			   "(classorder (file))\n"
+			   "(sid kernel)\n"
+			   "(sidorder (kernel))\n"
+			   "(sensitivity s0)\n"
+			   "(sensitivityorder (s0))\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(type t)\n"
+			   "(userrole u r)\n"
+			   "(roletype r t)\n"
+			   "(userlevel u (s0))\n"
+			   "(userrange u ((s0) (s0)))\n"
+			   "(context ctx (u r t ((s0) (s0))))\n"
+			   "(sidcontext kernel ctx)\n"
+			   "(allow t self (file (read)))\n";
+
+int cil_filecon_test_init(void)
+{
+	return 0;
+}
+
+int cil_filecon_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile base together with one filecon statement. The file contexts must
+ * be equal to expected, or the compile must fail when expected is NULL.
+ */
+static void test_filecon(const char *filecon, const char *expected)
+{
+	cil_db_t *db = NULL;
+	char *fc = NULL;
+	size_t size;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "filecon.cil", filecon, strlen(filecon));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	if (expected) {
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		rc = cil_filecons_to_string(db, &fc, &size);
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		CU_ASSERT_STRING_EQUAL(fc, expected);
+		free(fc);
+	} else {
+		CU_ASSERT(rc != SEPOL_OK);
+	}
+
+	cil_db_destroy(&db);
+}
+
+static void test_cil_filecon_valid_context(void)
+{
+	const char *labeled = mls ? "/p\t--\tu:r:t:s0\n" : "/p\t--\tu:r:t\n";
+
+	test_filecon("(filecon \"/p\" file ctx)\n", labeled);
+	test_filecon("(filecon \"/p\" file (u r t ((s0) (s0))))\n", labeled);
+	test_filecon("(filecon \"/p\" file ())\n", "/p\t--\t<<none>>\n");
+}
+
+/* <<none>> is spelled (); a list holding a single element is not a context. */
+static void test_cil_filecon_one_element_list(void)
+{
+	test_filecon("(filecon \"/p\" file (ctx))\n", NULL);
+	test_filecon("(filecon \"/p\" file (undeclared))\n", NULL);
+	test_filecon("(filecon \"/p\" file ((u r t ((s0) (s0)))))\n", NULL);
+	test_filecon("(filecon \"/p\" file (()))\n", NULL);
+}
+
+int cil_filecon_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_filecon_valid_context",
+				test_cil_filecon_valid_context)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_filecon_one_element_list",
+				test_cil_filecon_one_element_list)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-filecon.h b/libsepol/tests/test-cil-filecon.h
new file mode 100644
index 000000000000..dfc603016310
--- /dev/null
+++ b/libsepol/tests/test-cil-filecon.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_FILECON_H__
+#define TEST_CIL_FILECON_H__
+
+#include <CUnit/Basic.h>
+
+int cil_filecon_test_init(void);
+int cil_filecon_test_cleanup(void);
+int cil_filecon_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

