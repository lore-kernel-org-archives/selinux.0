Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492105;
	b=1ztfTLygJutEdGaa/TAiNTBsBP19Y+/mvwlcB7BlorGWdmQest7fzHBEc4UntbsmEPZP
	 hG8GC51uf98fWvlhIakHDmcVAaLftubQ6fjy0+lI4+olAOKnCOWs7XsyfkzuTE7pQ0rxX
	 1HAdie0RTH1ubjMJ9fEFi/0n6OIgrN/WYdEWtnU5/mDpJLuOe3DVJsHE/B5FtISXK+CWq
	 E19ZUnUVOaakOKMHOV+sp9wyTQds4g6GcmNSL46DwbdsOZjDxEKAVF4UzZtkEDWMGTJ9N
	 zHXd/WyDx2qYxcFLj14eJzODkDYeGrUk3mQPD/i1Jg5kVg5xvxCg9LJYhC5cg3CrRrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5PSzTw9P0LweyW3V50QGkYi7v9+RLDFbSRRPtNLc5hY=;
	b=R2iki0XEJ9d4oEP6BwN07OEvCP6gpERgU4OlMUagCWxdL9f1zjBQuhLCofzYOX/KYtz3
	 n/qGVVQKvL7Qn2pREqH9vHCirgqyTY0p97KR6eB7Mj3V3h4Ocmzx93pWOlayba8/6T/Vj
	 hWunSNnD4ALMWhMPqYMTwCSAPpmIqdBDw+y+BzUU0YpcScteMYQBSzPj1HHt1dnOHVJ1y
	 Qd6weZuLtKjyVIB7a6ZiFM54fv+TDKhJNzFNV7gtwIrJGQkEL8i/rev92zuo9PhDi41Gq
	 3SvwSyGbuR4OI1giDrX+3+UpjBGsaLIDcjMyGFcgsqT0kQhImhxIsym4kYe5KTfg6Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPF2oi1y;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8BA606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPF2oi1y
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94c649bfee7so428106585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492104; x=1799096904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5PSzTw9P0LweyW3V50QGkYi7v9+RLDFbSRRPtNLc5hY=;
        b=TPF2oi1yiIYUJ5goSwh/1+ACHeSj2Sab3HYlUPJNQLESiehtCqgHwQknuPgg26TvfW
         9RZua6oAy9mYfpaL+TNcBEh96XS/V/yKKXrd6sHgELbfFt2vKwhnJ3BNZi2W9c9unKuy
         czAcGS7cFsXPRS5q6rOsAKJNE7DbhHNrlt6QavWx6zjPiNnpAq6nUg9WIpwYYGlV8iRC
         hN6+46Ecde1fN/5PM8nn/pMB/12w3pRPxbSomdRGqe9vXccod4mVpFnR4sAriGYtbSIl
         zrze/HAzxBCxE7KVqWIiXBBjzypRgKF/EOlglKdyH/YIuPtR5CugdtAibgHlAsbii3Vw
         f3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492104; x=1799096904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5PSzTw9P0LweyW3V50QGkYi7v9+RLDFbSRRPtNLc5hY=;
        b=opoJMDR9ktV3Io4slAuYRhSVjCzJBEfqKBwEz4Kh+dKRVJSZ/HHNntDddLBE1M+dtw
         Km55cehuVTVTCUkr9eOU9wlLqfeP9idIIRx3FunH7ADpAyTTxBpGwbaJIhDZV3cBaF/o
         Fnx6WyNOzYa5eXpnulb7VlI+h9XJwDPUN6kXS6owpDO/vSYihbb470J7Sx7OikzGTlGX
         q9PYGltjkrelaYH0JpbY4FnMS1oid0qjFdo7hXQohpEqZosxqBI3RveRdNpFgwnp8bn6
         KGkYWSbcYVxkYV7xgdWDlPLAZcN6oZBK1ovZAyzLfTZ+1jPTkuMY9I9+9269oV1e+Avs
         6QUg==
X-Gm-Message-State: AB4q+uFIfsT4Rpd7IferMzbXv1Xkouda5hE1LjKNzholDh50AmxsVrMQ
	PIZo3hqrgNUBKk27PYLkP1Fz9GFhZhWsizPVcPgOBt76mHEKEJ7UhBw3GEk/DNwn
X-Gm-Gg: AZFdTZcnwb59fQ/x57oEFCAZX1c1/MPHpvavHYsg04d+82rpnskRh0dUAX0GLueklJO
	q0l8NXpJrtFOgrDhTyzaPbSUN93G2zLp3htiwDoXHNWIGs22OX1jVRHWv8Cek7/zu0mHi2f7heB
	NuLLk6pEW6uy1S23/wLF9cqeTYKosyJswSsUAeR1gSqhLOQo3B9kGPj8DXoFp4ZxoLAGdBVihIK
	tuXec23igzGoyVOdeYjFmskkOvY5QAW1gylpKPqN8mvFbHh9CsoITagNfBVvHQDunibGNuvBH/X
	P4JHy+LMS4Xl2kWjvfWbUvfKSnbC+hM02xnyRJugWfqoluysb4YjdYIcvQwS5457hKafJXH3369
	gjgFkJyV/Ejgson4bnsVMraMFx7xB+JsNxLbsefyYWlRB6TocLuwuGQpSCMWkJGFOsDAVk3aiqr
	igtlwDTYK77NL9j/yyEZDF6IsqB7O9CKLwSPcKHL1+ESWY7A0Etrwvu1pgAOxlIFtkzt0GX4aYJ
	IGIItlQtwxnDOSDXsGMWKg2pAdWJLcQ2e8tBKUjMns05okSdJ3B9h281rLtTgfwvxEdmRmtTId1
	+vF+s5UGHmNyJyaDF/ZQbUMB+72ZluC6ATpipBgWP/08pKbYVSLUz8jF7UEeJAs5zuGxGhnD0wj
	Hkrc5aKWNQWSyCqcngjOlTk0tPhPccQ8/lVlrU6Yo483wB48YYEOVW+OQ68NbrpJg/4ymExxSIt
	6YlSb4Q+RulQGPjTqcv+KatYPhISVApHMGn+tflfkal6PYGZEo85pq8rlx/7mlkSl4MfuA
X-Received: by 2002:a05:620a:28ce:b0:954:41a2:c209 with SMTP id af79cd13be357-9562d184903mr3757030185a.24.1798492104399;
        Mon, 28 Dec 2026 13:08:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 124/423] libsepol/cil: refuse a macro parameter shadowed from inside an optional
Date: Mon, 28 Dec 2026 16:01:15 -0500
Message-ID: <20261228210648.3758819-124-stephen.smalley.work@gmail.com>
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

A declaration in a macro cannot have the name and the flavor of one of
the parameters of the macro: when a call is resolved, the name is
looked up in the symbol table of the macro before the arguments of the
call.  cil_gen_node() only makes this check for a declaration whose
parent node is the macro.  An optional and a line mark have no symbol
table of their own, so a declaration inside of them is added to the one
of the macro as well, without the check.  For

    (macro read_secret ((type domain))
        (optional extra (type domain))
        (allow domain secret_t (file (read))))
    (call read_secret (app_t))

nothing is reported, the rule is for a new type named domain, and
app_t gets none.

Go up past optionals and line marks to the node whose symbol table is
used, and make the check when that is a macro.  Such a policy now fails
with the error of the same declaration directly in the macro:

    Declaration of type domain shadows a macro parameter with the same flavor

Not changed: a branch of a tunableif has a symbol table of its own
while the AST is built.  What the chosen branch declares is checked
when it is copied into the macro, and a declaration in the other branch
stays valid.

Reference: ANT-2026-6PBRY1YB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c | 11 ++++-
 libsepol/tests/test-cil-macro.c  | 84 ++++++++++++++++++++++++++++++++
 2 files changed, 93 insertions(+), 2 deletions(-)

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index 3b6e1cd31f6b..945b6e98a2a6 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -226,6 +226,7 @@ int cil_gen_node(struct cil_db *db, struct cil_tree_node *ast_node,
 {
 	int rc = SEPOL_ERR;
 	symtab_t *symtab = NULL;
+	struct cil_tree_node *namespace = ast_node->parent;
 
 	rc = cil_verify_name(db, (const char *)key, nflavor);
 	if (rc != SEPOL_OK) {
@@ -245,9 +246,15 @@ int cil_gen_node(struct cil_db *db, struct cil_tree_node *ast_node,
 		goto exit;
 	}
 
-	if (ast_node->parent->flavor == CIL_MACRO) {
+	/* An optional or a line mark has no symtab: the one above it is used */
+	while (namespace->flavor == CIL_OPTIONAL ||
+	       namespace->flavor == CIL_SRC_INFO) {
+		namespace = namespace->parent;
+	}
+
+	if (namespace->flavor == CIL_MACRO) {
 		rc = cil_verify_decl_does_not_shadow_macro_parameter(
-			ast_node->parent->data, ast_node, key);
+			namespace->data, ast_node, key);
 		if (rc != SEPOL_OK) {
 			goto exit;
 		}
diff --git a/libsepol/tests/test-cil-macro.c b/libsepol/tests/test-cil-macro.c
index ef982b576f8c..1f48a9d7639f 100644
--- a/libsepol/tests/test-cil-macro.c
+++ b/libsepol/tests/test-cil-macro.c
@@ -1,9 +1,13 @@
+#define _GNU_SOURCE
+
 #include "test-cil-macro.h"
 
 #include <sepol/cil/cil.h>
 #include <sepol/errcodes.h>
 #include <sepol/policydb/policydb.h>
 
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 
 extern int mls;
@@ -140,8 +144,88 @@ static void test_cil_macro_nested_decl(void)
 	sepol_policydb_free(pdb);
 }
 
+/* Compile a macro with the parameter (type x) and these statements, and
+ * a call of it with kernel_t */
+static sepol_policydb_t *test_compile_macro(const char *body)
+{
+	sepol_policydb_t *pdb;
+	char *policy;
+
+	if (asprintf(&policy,
+		     "(tunable on true)"
+		     "(tunable off false)"
+		     "(type secret)"
+		     "(macro m ((type x))\n%s\n"
+		     "  (allow x secret (file (read))))"
+		     "(call m (kernel_t))",
+		     body) < 0)
+		return NULL;
+
+	pdb = test_compile_cil(policy);
+	free(policy);
+
+	return pdb;
+}
+
+/*
+ * A declaration in a macro cannot have the name of a parameter of the
+ * same kind: the rules of the macro would be for what is declared, not
+ * for what the macro is called with. That holds for a declaration that
+ * is put into the namespace of the macro from an optional or from
+ * between line marks as well.
+ */
+static void test_cil_macro_shadowed_parameter(void)
+{
+	static const char *const refused[] = {
+		"(type x)",
+		"(optional o (type x))",
+		"(optional o (optional p (type x)))",
+		";;* lms 1 x.te\n(type x)\n;;* lme",
+		";;* lmx 1 x.te\n(type x)\n;;* lme",
+		";;* lms 1 x.te\n(optional o\n;;* lms 2 y.te\n(type x)\n;;* lme\n)\n;;* lme",
+		"(tunableif on (true (type x)))",
+		"(tunableif on (true (optional o (type x))))",
+		"(tunableif off (true (allow x self (file (write)))) (false (type x)))",
+	};
+	static const char *const accepted[] = {
+		"(optional o (type y))",
+		/* another kind of name */
+		"(optional o (role x))",
+		/* the branch that is not taken declares nothing */
+		"(tunableif off (true (optional o (type x))))",
+	};
+	sepol_policydb_t *pdb;
+	size_t i;
+
+	for (i = 0; i < sizeof(refused) / sizeof(refused[0]); i++) {
+		pdb = test_compile_macro(refused[i]);
+		CU_ASSERT_PTR_NULL(pdb);
+		if (pdb != NULL) {
+			fprintf(stderr, "accepted: %s\n", refused[i]);
+			sepol_policydb_free(pdb);
+		}
+	}
+
+	for (i = 0; i < sizeof(accepted) / sizeof(accepted[0]); i++) {
+		pdb = test_compile_macro(accepted[i]);
+		CU_ASSERT_PTR_NOT_NULL(pdb);
+		if (pdb == NULL) {
+			fprintf(stderr, "refused: %s\n", accepted[i]);
+			continue;
+		}
+		CU_ASSERT_TRUE(
+			test_file_allowed(&pdb->p, "kernel_t", "secret"));
+		sepol_policydb_free(pdb);
+	}
+}
+
 int cil_macro_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_macro_shadowed_parameter",
+				test_cil_macro_shadowed_parameter)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL == CU_add_test(suite, "cil_macro_nested_decl",
 				test_cil_macro_nested_decl)) {
 		CU_cleanup_registry();
-- 
2.56.1

