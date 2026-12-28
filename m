Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492134;
	b=v38LL8PVqfn2cehOnu8IgS1Fc2tY/CimwqL/7yRo3lqYQjTC2ZyOr1urpnFl7h8VrBHb
	 xXSvII5UiKyhsKJRx4G0f2BfXgsEdWOVRNZXXvH92ThQg1JNOwzQ/LkBhFbhJ2eDMrYxc
	 vyw45P3ieEVXEtN4w2axBPH1CICcHPnJT0lK6q2PqvEsmdLF7MA3Nd00aNmE+7G/Q1IOS
	 HeKDFb4YAfRlEhRxOPx8MWdFgurprBh9rs5dufYjmembkgdtwsAIT92qlwRATxp5GFhyG
	 S8LlKZK5zCEpDWUYdJozH5fZDDPFP/pBXEN8Gd/nowGXFDAPmiUGbj9kEXQ8N+LVlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WaptChidwDUWyvf9PrtWke/mw9B9QG0oaH+ZzQ0RLas=;
	b=wcJmNLgcoQAcSxfPgj5z2AQFatwS32Sb3uizsOzepImNJ8tUy/1wR3ihGra0KUX//bq2
	 /9bBvRkAuqldE6C7pc8um4QfO3nA/hEFdMumm8QMfh5oqkDrbuzvodEVzob9ireAcS4EV
	 bq4aZVqfU+3meribo2MxXuM/ucIJRli0j9Qsu+iTx+QTjlUd9i2VAlGeABX2JBXWSnpvJ
	 c6tdiQL4vWmb4CE4/fDKg9LWMP9NW+jC5i2vz4fNcaQtMOCvYHl8N9KfxQEraWHaX4o14
	 +jsMC8zslnGw0m4Fm0cgU+BzUB4Ot3cqQixk2cPoARu2HBm+0pmrRJRCJJjWRPEIWzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXKPCFY+;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98692606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98692606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXKPCFY+
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-95270c9b52eso632424385a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492132; x=1799096932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WaptChidwDUWyvf9PrtWke/mw9B9QG0oaH+ZzQ0RLas=;
        b=DXKPCFY+zBHOcctpJsXr9kNs77ywTpdkBSULPxWPL8V4j28o89Kw+invoRKFox1A6r
         ESPo+Ux+uDJMs7v/1KStFWsqk4rbOmCFl1mGKvRvytGwvPOQsBb0oxmqT67s+OZkWy6t
         /OFYCOqSwwLyk1V2VYBKXlrdz51QkCrG0d6dVN9eegwBKOePFbXv+5GREwlOE1l+vFPE
         r/zM0huBTIlEe++yW58JmDOUECyQ+BNKkgzmn2qogcTGYWtLOh+1Dtc6gaodk0SZW5An
         xkYz0PMGDpbU23J8iLC6/+6h3X4oz3IxAX9Y2LuvF6ogK+zgAbl3incqf9VprIFVsqoX
         qFvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492132; x=1799096932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WaptChidwDUWyvf9PrtWke/mw9B9QG0oaH+ZzQ0RLas=;
        b=dIOZ9doyn4cCLs+Hte7g7SlBQJtee6ZQOikCDBFHL2wiipbqKIkJkDDQCBkWBBH6ZA
         wZqb6ZyOE6S/0kpSL/KupCEoJ69d/XY4F6zLzq0nogim0LDYPLkpN5HzmIIwxuyoRpUz
         7rpMSxbJv3+azqvzhBD5at7V8qGH9JOjETWMenyb4gSCrAiH0gdjt2BiYGunfp+h42VE
         GXfzH92lR+1SmCPQkPNBEWAlWq+obYkeiS7xg9qN0acVmvwlT3G2meMePHbd6UktwhUu
         X1kdWpsf/uVmNNGC+3TPhDMGN/kucytLutg9pnnGgs3HYj1fG565Y0G76Z02ilGx4T9Y
         J7hw==
X-Gm-Message-State: AB4q+uGW23RJsqrdP2j6hlCnlXlYhSdqVXtAh3XumONyFXq62SK0/ul4
	yS+wB0eVt9eXYf3rvplRK58Rmj4rTgo8oBOaTILBG2X6ckz4it+Ytnsu6F4es1G1
X-Gm-Gg: AZFdTZdkbTO14MtRxn8vRxr9N6ZZ7Y4RNjUqxC7Y8QMTTJgqgUfkaNmOR/wxbZkjBkc
	8P7trB+qAXE1AT5or249REkbHVoaLXgxsw8f0GOw1nilKvpc1EQaF+LOOhQ4lcbqhIVoXenHfIj
	tqDBWMEIjZ6c75op+9WEnY5zTFoncZAS7q4QtoR8n7QNbCq1JrQaNTNuvWv+IWuJ9P1tAKMjZD8
	nlaMt1vA23djhO11Fg0c5LlKFP1L/3uDo875iFuxhFmseFlwGZQa8wIzMwi9+nXcW7ybkRxrOna
	NXIRwT0cKXv6yXYOVi+ZBnYgA9JtqPS7gLtjZiSRd8b4+YoLgki30gIUXscSIs4LrPcJCaafJb7
	kU8/sNbQ/hk7c/SqnJO4dQuNbrme0ZuWK8h5dIZjoelZyCAZiEARRAxHfzOGLaK9GJZlbySaZ83
	wEvCHr9x7Sz6zWCJNs6JEeBJSErjSOUkYbVKFXIWh2Dv7V8XATWgJ2sFtT5GQz6Z5+o5kOZDAmt
	PdQRSYYJ/7qmIIhZ9tYrLwjMvwZr0H95T118uWmTFobss8EdQICMDGyj7L1tZLKb583b1PHLkYP
	RoI4vZ9W2aA3sszzo5MrYpSI85swnoBlLOy/+OnCXLcFoYd8QxuJ/uXqvGFTUKz3n3t0iUN8ni5
	v0zk5irAyC9A9ahEHXAbuQ3yL8Rlrxw6RnB1sxhVFaGpc0DwlSGbuNQ+W/OBFt1Howx2hRVQY/4
	z5MzMgr4buW3F7f4mI00sF8nYIfQ3Rt5IX9WsuLJzk0J4USUHebdily50gFH1xeOO0bnVrOlbzZ
	mVrwHJUuSIqfxSe4w==
X-Received: by 2002:a05:620a:408c:b0:949:57b4:387a with SMTP id af79cd13be357-9562ad920bcmr3856876185a.36.1798492132606;
        Mon, 28 Dec 2026 13:08:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 172/423] libsepol/cil: write the booleans of a condition to policy.conf
Date: Mon, 28 Dec 2026 16:02:03 -0500
Message-ID: <20261228210648.3758819-172-stephen.smalley.work@gmail.com>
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

secil2conf writes ??? for each boolean that is an operand of not, and,
or, xor, eq or neq in a booleanif, or in a tunableif with -P.  It
exits with 0, and checkpolicy stops at the ???.  The booleanif of
secilc/test/policy.cil with all of the operators should come out as

    if (! ((policy.secure_mode == policy.console_login) ^ ...

cil_cond_expr_to_policy() takes a list and handles its first item.
For an operand it is called with the data of the next item as if that
were a list, which is so only for a nested expression: for a boolean
the data is the boolean, and what is found there is neither an
operator nor a datum.

Pass the list item and choose by its flavor, as cil_binary.c does.

Reference: ANT-2026-TRI70RS3
Fixes: 3fe4499f7d55 ("libsepol/cil: Add ability to write policy.conf file from CIL AST")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_policy.c    | 37 ++++++--------
 libsepol/tests/test-cil-policy.c | 85 ++++++++++++++++++++++++++++++++
 2 files changed, 101 insertions(+), 21 deletions(-)

diff --git a/libsepol/cil/src/cil_policy.c b/libsepol/cil/src/cil_policy.c
index 54c1ac5772f5..25f73d265b00 100644
--- a/libsepol/cil/src/cil_policy.c
+++ b/libsepol/cil/src/cil_policy.c
@@ -283,47 +283,41 @@ static void cil_context_to_policy(FILE *out, struct cil_context *context,
 	}
 }
 
-static void cil_cond_expr_to_policy(FILE *out, struct cil_list *expr, int first)
+static void cil_cond_expr_to_policy(FILE *out, struct cil_list_item *i1,
+				    int first)
 {
-	struct cil_list_item *i1 = expr->head;
-
 	if (i1->flavor == CIL_OP) {
 		enum cil_flavor op = (enum cil_flavor)(uintptr_t)i1->data;
 		fprintf(out, "(");
 		switch (op) {
 		case CIL_NOT:
 			fprintf(out, "! ");
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			break;
 		case CIL_OR:
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			fprintf(out, " || ");
-			cil_cond_expr_to_policy(out, i1->next->next->data,
-						CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next->next, CIL_FALSE);
 			break;
 		case CIL_AND:
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			fprintf(out, " && ");
-			cil_cond_expr_to_policy(out, i1->next->next->data,
-						CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next->next, CIL_FALSE);
 			break;
 		case CIL_XOR:
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			fprintf(out, " ^ ");
-			cil_cond_expr_to_policy(out, i1->next->next->data,
-						CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next->next, CIL_FALSE);
 			break;
 		case CIL_EQ:
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			fprintf(out, " == ");
-			cil_cond_expr_to_policy(out, i1->next->next->data,
-						CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next->next, CIL_FALSE);
 			break;
 		case CIL_NEQ:
-			cil_cond_expr_to_policy(out, i1->next->data, CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next, CIL_FALSE);
 			fprintf(out, " != ");
-			cil_cond_expr_to_policy(out, i1->next->next->data,
-						CIL_FALSE);
+			cil_cond_expr_to_policy(out, i1->next->next, CIL_FALSE);
 			break;
 		default:
 			fprintf(out, "???");
@@ -339,7 +333,8 @@ static void cil_cond_expr_to_policy(FILE *out, struct cil_list *expr, int first)
 			fprintf(out, ")");
 		}
 	} else if (i1->flavor == CIL_LIST) {
-		cil_cond_expr_to_policy(out, i1->data, CIL_FALSE);
+		struct cil_list *l = i1->data;
+		cil_cond_expr_to_policy(out, l->head, CIL_FALSE);
 	} else {
 		fprintf(out, "???");
 	}
@@ -1634,7 +1629,7 @@ static int __cil_te_rules_to_policy_helper(struct cil_tree_node *node,
 		}
 
 		fprintf(args->out, "if ");
-		cil_cond_expr_to_policy(args->out, boolean->datum_expr,
+		cil_cond_expr_to_policy(args->out, boolean->datum_expr->head,
 					CIL_TRUE);
 		fprintf(args->out, " {\n");
 		if (true_node != NULL) {
diff --git a/libsepol/tests/test-cil-policy.c b/libsepol/tests/test-cil-policy.c
index d08adacbe9a1..05255df990ab 100644
--- a/libsepol/tests/test-cil-policy.c
+++ b/libsepol/tests/test-cil-policy.c
@@ -12,6 +12,43 @@
 
 extern int mls;
 
+static const char booleanif_cil[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(type t)\n"
+	"(roletype r t)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(sidcontext kernel (u r t ((s0) (s0))))\n"
+	"(boolean b1 true)\n"
+	"(boolean b2 false)\n"
+	"(boolean b3 false)\n"
+	"(booleanif b1\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (not b1)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (and b1 b2)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (or b1 b2)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (xor b1 b2)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (eq b1 b2)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (neq b1 b2)\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (and (or b1 b2) (not b3))\n"
+	"    (true (allow t self (file (read)))))\n"
+	"(booleanif (xor b1 (eq b2 b3))\n"
+	"    (true (allow t self (file (read)))))\n";
+
 static const char genfscon_cil[] =
 	"(class file (read))\n"
 	"(class dir (read))\n"
@@ -58,6 +95,49 @@ int cil_policy_test_cleanup(void)
 	return 0;
 }
 
+/*
+ * An operand of a conditional expression is either a boolean or a nested
+ * expression; the policy.conf writer must name the boolean in the former
+ * case instead of treating every operand as a nested expression.
+ */
+static void test_cil_policy_booleanif_operands(void)
+{
+	struct cil_db *db = NULL;
+	char *buf = NULL;
+	size_t len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	if (cil_add_file(db, "booleanif.cil", booleanif_cil,
+			 strlen(booleanif_cil)) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to parse policy");
+
+	if (cil_compile(db) != SEPOL_OK)
+		CU_FAIL_FATAL("Failed to compile policy");
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	cil_write_policy_conf(out, db);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NULL(strstr(buf, "???"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (! b1) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 && b2) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 || b2) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 ^ b2) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 == b2) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 != b2) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif ((b1 || b2) && (! b3)) {\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(buf, "\nif (b1 ^ (b2 == b3)) {\n"));
+
+	free(buf);
+	cil_db_destroy(&db);
+}
+
 /*
  * A genfscon rule can be for one type of file: policy.conf has a flag for
  * it between the path and the context. A rule without a type has none.
@@ -540,5 +620,10 @@ int cil_policy_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_policy_booleanif_operands",
+				test_cil_policy_booleanif_operands)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

