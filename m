Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492162;
	b=uD8Ft3ssqgCuHmHGjRMlF5w6sEZXNPuoMDWuZE9lxyLKsOoTNvuLDbE1EJ47UcPyIDyG
	 P9OR56YEzh833mgamMdcsM1qnskXchg33Q8VFSGj6XhHS6aoxW5WGVVdA7DNZjGsZ2KbR
	 NnfHuqEnfTYPhRApJCvdV4/BIU3OZDMQswYOmoL1ugTLgB3dm2ti/aAxh1XonAHWuM4Wz
	 S/mDkgLFy0QmOJlJg6u2NhocSsAysolbvUn0mcgN2FdfGAz++dxDLmrVI8BvaErZeWfJ2
	 Reu9WiSSIRkHRdd5WCG2jev6u+49YHc/QwhCybf5bM7UOxvFefJ46wsEfGQz7rDDw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iGAgAUQLUWkgJ7qxKDrznj5NDtT7vQUwNDDPE9NbkFc=;
	b=y85qpsl1bvaCkdny2qjBdWLBx78DEE3lFo30a4WvoAUnl9OwMYUdL7zVoQcJMOmrlb4r
	 8KxprxMYYnfr19g0PgF+SFDUbqDSjpyuQ4V360BCCxucgV8deouTKYMpFfS7VNZmOMAeb
	 j7X5zBNJABGfo0l+YjMUkQz+Y6oN/uKdrzusLrA9MqBGdWIk9uIuxf11abEA+xqYVpPZ5
	 v3ESxjI8Y7EgSVlsc3eNQawIIJPD+rpFg5I/V2YRlkVLRn2JgAnOo25snEUV0z4+P4c/h
	 m/eZMszmGPb9dzrxu1Pb82pX+AyJOHd74yeHlbvZK/6WtEY2WFgKOHPh8OcpVwiFmTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0gVms9r;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47515606A68A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47515606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0gVms9r
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9543c361cb3so691887585a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492161; x=1799096961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iGAgAUQLUWkgJ7qxKDrznj5NDtT7vQUwNDDPE9NbkFc=;
        b=l0gVms9rTJhrirpOCqUq2y8yqCORT0d/UOpj4yP+7EaW4eLa7LflIOR1BoV6GYCg/g
         vqIpnFhNmK7qtaoTiAdwi+07QxG0XWsSixBdki8kA0lIUkCOu/d0Ee/RVeB1IUo1XlUD
         XMV+xBQdMcmAwI2BN8nhoK0dBLpEg3lssU9GXORz7WBD6tB/PRFuywH+nfr9W1Lt7oyO
         WYSgGxyamQF1MVHZpHopFoVp8Cl+fr95ZjLa2v707z7CBXIQCnMz8tftqt4PLAlJ0U67
         l7WCc8HudpHY3RLrYRE+Z/Sq6f248lpST+8n4pXLbR/rs/DT0cEeJLqRxykpJRsy8Nb7
         dmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492161; x=1799096961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iGAgAUQLUWkgJ7qxKDrznj5NDtT7vQUwNDDPE9NbkFc=;
        b=EkZ0HyWMWj23TGQsfmD5YZmC4p5wfthf2uAiwReaPFi3dIHONanzA7XNbyLCZh3Qcv
         LN+YgnBg/xSyBwWCZT9qpJ4fzbHUBMX1rCuch/hOO+CPj6E94o8cgsrar1T9T5V/4CM9
         ne6kzVdKfV2SE4G1quvr+SJdeN/1dK+eXWdm4GpU9tYQAZIJ6Lo2cGzRb1tZ0euFB5+O
         BDSymQVGnyIb726zJyERN4dN+Pm/nVixLAPRzYqzF3xRJzrn6GHd51peNn5lPoTNlrRO
         4DvjU9h7gO9waN0noigNiYe+XgGtfaiddbZVxigD0CSlUIMg/zHM7dW1n2GavR/f7G6m
         7Wxg==
X-Gm-Message-State: AB4q+uGQA45Al642Bhbk7/iGjtYnY6aROEUirhAIq+TTSLdO+jOou9H8
	32+0R1+GLSAN01S6cbXhopt75br+DPhRxkSHb49fQU9bizxha1yanEZrTgE95J8U
X-Gm-Gg: AZFdTZcSUeHQTfFWyRir0mi8EQ1O+eCZlfxe3n8dh7GzjNb+if1GHMNDaRDWw893PyX
	yTKzu8+FNtA7zKHXbvPuRIQXdJYJRqKvps8ycYlj/E8YVIQzYP8mHWRuMTsWYnTE2cO1TGsANEI
	DA60nfz/NH2G5b8akYrConFtfyk7YdmTUUV/peE0aqdeMyqKDBEjPzkdZoNPmgAiKIr9b3W9jTK
	JgOCypSAio0eSXvlzoBGpoLKuyMsUOY3zjUc4sJ3YtN+ccQmQELVSwvxyn17DNSKSivtrTnPV1w
	e9cQ0fWYkDgOp/ViwsTXajn+UK3wgOq0yu3h/ypbBrIFF0kj6Gpsi53HEVi0is9z0GW5lxRAfEW
	CKO5PJpDIc8MBKJwLAMAGmhL7ov/vdlTzs8ZlQSFBuSx9oqHSOK6GXQOV+j95tKYw2XKnl5cztl
	40jatr7rS7fGxOJlQEq9t2zScknjv5AfbNIyvSxSxj94G79/Vx/sD562dHR+J+OOB17razfIwWk
	BF7RkBT22rV0efqdGjlQhLywfvXDIIOhkAf0v4CTMnwY90i1U+w+nwBPxJcP9kpVFkFehRjeOx7
	w8y8M5x/Mc8G3jf3ROh8t1C/eZh+wNzf0lpjrFnX7ED5LWzMFwlCbwiJv1s6JRzuhDbTY8hcuZi
	2xL7Iw/ACcsGeGVkNIOMKoHJpGl6ZTp0KXz2bvqcbmy/Nu0rA6H4adL+vmYRDUYr5XU74Kxpf2f
	N6nbPXUdyyvleP6cZKBsjC+K77egceHBj3e4M5wy8dhwAIhYZTYuqL2haYzb8D45SGyj4fZw==
X-Received: by 2002:a05:620a:29c9:b0:94c:9869:262a with SMTP id af79cd13be357-9562c002be1mr3742608085a.15.1798492161234;
        Mon, 28 Dec 2026 13:09:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:21 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 221/423] libsepol/tests: an anonymous call argument that a disabled optional declares
Date: Mon, 28 Dec 2026 16:02:52 -0500
Message-ID: <20261228210648.3758819-221-stephen.smalley.work@gmail.com>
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

When an optional is disabled, the tree is reset and resolved again.  A
call resets its anonymous levels, level ranges and category sets with
it since "libsepol/cil: resolve anonymous call arguments where the call
is".  Before that they kept what they had resolved to, so that a call
with an argument such as

    (call label (dep_u (s0) ((s0) (gone))))

was still accepted after the optional that declares "gone" was
disabled: an optional with the call was kept with its rules, and a
call outside of an optional did not fail the build.

Test both, with a sensitivity alias, a category alias and a category
set as what the disabled optional declares.  Without the reset in
cil_reset_call() the test ends in a segmentation fault.

Reference: ANT-2026-GJRF3RY0
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/tests/test-cil-call-args.c | 106 ++++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)

diff --git a/libsepol/tests/test-cil-call-args.c b/libsepol/tests/test-cil-call-args.c
index a6c8f0ffb7bb..cee60a15bb3e 100644
--- a/libsepol/tests/test-cil-call-args.c
+++ b/libsepol/tests/test-cil-call-args.c
@@ -1,8 +1,12 @@
+#define _GNU_SOURCE
+
 #include "test-cil-call-args.h"
 
 #include <sepol/cil/cil.h>
 #include <sepol/policydb/policydb.h>
 
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 
 /*
@@ -355,8 +359,110 @@ static void test_cil_call_args_optional(void)
 	sepol_policydb_free(pdb);
 }
 
+/*
+ * An anonymous argument that names something that a disabled optional
+ * declares cannot be resolved: an optional with such a call is disabled
+ * as well, and a policy with such a call outside of an optional is not
+ * built.
+ */
+static void test_cil_call_args_disabled_declaration(void)
+{
+	static const char macros[] =
+		"(allow kernel_t data_t (file (read)))\n"
+		"(macro label ((user U) (level L) (levelrange R))\n"
+		"  (userlevel U L)\n"
+		"  (userrange U R))\n"
+		"(macro clear ((user U) (categoryset C))\n"
+		"  (userlevel U (s0))\n"
+		"  (userrange U ((s0) (s1 (C)))))\n";
+	static const char sens_alias[] =
+		"(sensitivityalias gone) (sensitivityaliasactual gone s1)";
+	static const char cat_alias[] =
+		"(categoryalias gone) (categoryaliasactual gone c0)";
+	static const char cat_set[] = "(categoryset gone (c0))";
+	static const struct {
+		const char *decl;
+		const char *call;
+	} tests[] = {
+		{ sens_alias, "(call label (dep_u (s0) ((s0) (gone))))" },
+		{ sens_alias, "(call label (dep_u (gone) ((s0) (s1))))" },
+		{ cat_alias, "(call clear (dep_u (gone)))" },
+		{ cat_set, "(call clear (dep_u (gone)))" },
+		{ cat_set, "(call label (dep_u (s0 (gone)) ((s0) (s1))))" },
+		{ cat_set, "(call label (dep_u (s0) ((s0) (s1 (gone)))))" },
+	};
+	sepol_policydb_t *pdb;
+	char *policy;
+	size_t i;
+
+	for (i = 0; i < sizeof(tests) / sizeof(tests[0]); i++) {
+		/* the declaration stays: the call is resolved */
+		CU_ASSERT_FATAL(asprintf(&policy,
+					 "%s"
+					 "(optional kept %s)\n"
+					 "(optional dependent\n"
+					 "  (user dep_u)\n"
+					 "  (userrole dep_u r)\n"
+					 "  %s)\n",
+					 macros, tests[i].decl,
+					 tests[i].call) >= 0);
+		pdb = compile("kept.cil", policy);
+		free(policy);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+		CU_ASSERT_PTR_NOT_NULL(
+			hashtab_search(pdb->p.p_users.table, "dep_u"));
+		sepol_policydb_free(pdb);
+
+		/* the declaration goes, and the optional of the call */
+		CU_ASSERT_FATAL(
+			asprintf(
+				&policy,
+				"%s"
+				"(optional disabled %s\n"
+				"  (allow kernel_t missing_t (file (read))))\n"
+				"(optional dependent\n"
+				"  (user dep_u)\n"
+				"  (userrole dep_u r)\n"
+				"  %s)\n"
+				"(optional independent\n"
+				"  (user keep_u)\n"
+				"  (userrole keep_u r)\n"
+				"  (call label (keep_u (s0) ((s0) (s1 (c0))))))\n",
+				macros, tests[i].decl, tests[i].call) >= 0);
+		pdb = compile("disabled.cil", policy);
+		free(policy);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(pdb);
+		CU_ASSERT_PTR_NULL(
+			hashtab_search(pdb->p.p_users.table, "dep_u"));
+		CU_ASSERT_PTR_NOT_NULL(
+			hashtab_search(pdb->p.p_users.table, "keep_u"));
+		sepol_policydb_free(pdb);
+
+		/* the declaration goes, and the call cannot */
+		CU_ASSERT_FATAL(
+			asprintf(&policy,
+				 "%s"
+				 "(optional disabled %s\n"
+				 "  (allow kernel_t missing_t (file (read))))\n"
+				 "(user dep_u)\n"
+				 "(userrole dep_u r)\n"
+				 "%s\n",
+				 macros, tests[i].decl, tests[i].call) >= 0);
+		pdb = compile("required.cil", policy);
+		free(policy);
+		CU_ASSERT_PTR_NULL(pdb);
+		if (pdb)
+			sepol_policydb_free(pdb);
+	}
+}
+
 int cil_call_args_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_call_args_disabled_declaration",
+				test_cil_call_args_disabled_declaration)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_call_args_namespace",
 				test_cil_call_args_namespace)) {
 		CU_cleanup_registry();
-- 
2.56.1

