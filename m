Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492091;
	b=pN2Y6BTzADPAF2h29MHaqooJ0jwcVom17rwXCbeW8dnyk55Mn9XkLlIIj7+JwvJs7AwW
	 xtstMS8rTDHq4cnUgDFQEv2kSGPq9oeTx0FTMzKcWvnhWw5z/uVs8frOf6SAJU4qPV5Dw
	 uJvPc6CWxrEDPs2cRGTl88zJad4aKmpYloNHaYWFUivWbquofg7Uy+p8uyb1QlEo6imTW
	 2cCjdIV37oA8pLwymkvImDIir1WED213joM2u5fwjlD6WmEYuPgf1SqNCTy8cZ8SyNAVg
	 7s5nql09oeCLMKTR48T0Qx0pMmd1H4HuPjmzjJY5II44JE/vVwJwrJB/4fMpspHshVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WFsy2DJUofXxUOxX21GM5eHYgQtlAbf8G26VPBUAcz8=;
	b=g32/gxVarF4XL0hBj3nZ/JGfzV1pG2CHmFJPl4nChsr/FJdmrgI/WjhWVUSrOWXAsqau
	 Q0hshKpi+oF/1Q2/DSXsXRO/6aGF2oFwS5hL5ylW3Tltc45ZwvIhe6A8d8zbTs7XYgyJP
	 PLfmzxUkgfMX4krd8ljR5NAYq+6LtuV1RGJkwGoAZpElw2M8gcNpXpyx2YHJ6GjvMFqhG
	 cUexnXUufHcEm+TIuKptQXSE4fNATOkukszuB/+4u7jKIaEDfQYvYm61kKlFdd4IXVHnk
	 19/w6BlwPL2qVFMAJ8quibWPqu7iwUj454v5trMZYSdLpAMZDwiWQ2ycTEUPGh+FHSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlZNhBvl;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9CB606A682
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlZNhBvl
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5607159eb85so69107321cf.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492090; x=1799096890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFsy2DJUofXxUOxX21GM5eHYgQtlAbf8G26VPBUAcz8=;
        b=OlZNhBvlKPR0XRCfrpLZRXGXuO/QYLAghF5xXZNplpVgKj4vFB4oClpEp/oJGDtOl6
         DjCsmnzMazw4UXk6xa+8LIuUSxsspibLzKfLUP9f6Acr0lb4Q2FgY3OcHfAG4hU5c/N5
         opqEtYUDQ/uM+OIaqNiwpBwHj+1DWqhGmkqLN4p9cHwcvb/BqPI74l0bxNrQv1OcbdVQ
         oTYhanB/Vh9igfsCJqdizs6vmGFV9vuPYJAKhhpSMDoZVGt8CqmHEhkyB5XpsVfVwZQI
         QTBku9yRjGdaFyiA0meM2d+0u1gUAbFbYolh5Zbz7/Jg0L07m26kDIgvH+snZvNWzO+r
         H9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492090; x=1799096890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFsy2DJUofXxUOxX21GM5eHYgQtlAbf8G26VPBUAcz8=;
        b=x3XTRnhjAp1omHxX37CGEiBF5NeuhvyRqZyYdI/nXV7jTirhlgJM3gAbVHfHI8Aiaz
         PkvvzcUnrYVzMfxmSooKCWQtWgc9Xx+PoFPBhzPKK4axeO6315mmLvXr4jvnQ3j/2vZN
         opxORXgwt+j+jJwm6Hh0Qt8ZPKTxey/mW2azySiVmO0SMGWd5YZZPbMP1i7NhtBTLKxt
         qDfT/gEo0EKdHOoVR/SBHYgKXfjeVwnUqODYwY6l6ucdxaD/bpmlcBCnfBUaRJC3xdag
         eoGU+mxYCXx0whoApNjawkeFT/TGwIuk8MRoVPuWkwbC/ueIlPrNJQLPmUKdqpQNwh/X
         a1GA==
X-Gm-Message-State: AB4q+uFoE4PHmPRa6bAiaH3/4DCO3gcZN4DQG2H5f89ktFZkZMYMOk4I
	vVkrZ9aAqI68yD9iyO/9ZeHOu+kQk6J0uoCIUY1NU4vaU40XQMzq9HYxxwrzjaAi
X-Gm-Gg: AZFdTZf/TCRs8r3H57z4owdv4eABnM6sQQoemXOkOcFAgWTTuFchLrakTRz32rNYN0W
	dM0QiXnJrXP9zVrRktMC/rtp18mrAg7mJIBR9a/pQctjMB0ylgd0PdS+mP6BmTTOLDxHk4I+m+s
	0qVyaMkZWXzTIWzBqH/CWNE5tkR+KZ/RLvhcnQEE9SFVb147NiOmz8hjOpa0151SEp0+wYPNp7U
	E2X5x5Qc06ba4IjAUu84/UmsU88P9c8/FgDxZsHkkQ0vw2wIVDd4Vh1HmNAobAs9WaJJZITIiGZ
	cRHFiMj9gKp2eqNHRrYCC5cT1cVbkVW/XcHnHQM73OjUT7/gfpptZubfUlkYGKZ2+p121dXINRo
	E9m+AOTIa4ESvTgV/3hyiQxbvqM8R+ugh9UBAMABWhRfeEEes5CEth5E1BgFJryVu4YpXFIEMQl
	sfze4fY+Txa0kc+HraPLwjt+xTs0ckFbla0JP+xTNSNTU+UpCb9kv4+1tzgoczp44EAHamguUm6
	qJjJLfB3nelc2S/wJLOcL11Jgdfrp5OPJ7E/FtyM9/VXAnkEGo5XehFpyYvuap7VPMwtzCXJL67
	jjmKYTn7MCpSIR7dvmLTZRmvepFN2XyxASaSSYYzG5ODjkL2Y3L58jbHscRKNOETwdWZJ0loYug
	+lGH3wKsP9xpktcNPxyxvBsKNSI/uQyD792r9XnvmxpjEKex0Qst2HmCy8oyd+R23zvlPdO+8Z8
	fhAFjzSp7CsJl42ePLO0ZJ/rnlwlERrf3hN2AZrEWebPKik06fpT3G0frNZjzfr2XXC7wh
X-Received: by 2002:a05:620a:410b:b0:95c:5f1f:88b2 with SMTP id af79cd13be357-95c5f1f8988mr2048297385a.27.1798492090101;
        Mon, 28 Dec 2026 13:08:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:09 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 101/423] libsepol/cil: use a macro's string parameters in rules added with "in"
Date: Mon, 28 Dec 2026 16:00:52 -0500
Message-ID: <20261228210648.3758819-101-stephen.smalley.work@gmail.com>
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

Whether the path of a filecon rule or the name of a typetransition rule
is a literal or a string or name parameter of the enclosing macro is
decided when the rule is built, by looking for a macro above the rule.
A rule in an in-statement has no macro above it then, so the name of
the parameter is taken as a literal and stays one after the rule has
been copied into the macro and into its calls.  With

    (macro app ((type T) (string PATH) (name NAME))
        (allow T self (file (read))))
    (in app
        (filecon PATH file (u r T ((s0) (s0))))
        (typetransition p_t T file NAME T))
    (call app (a_t "/srv/a/key" "key"))

secilc writes, without a warning, a file context for the path "PATH"
and a type transition for a file named "NAME":

    PATH    --      u:r:a_t
    (typetransition p_t a_t file "NAME" a_t)

where the same two rules written in the macro itself give "/srv/a/key"
and "key".  With two calls of such a macro that give different contexts
the policy is refused, as both file contexts are for the same path.

Make the decision again for the copy of such a rule, since the copy is
what puts a rule of an in-statement into its macro.  A copy that is not
in a macro or call with a parameter of that name keeps the string it
had.

Reference: ANT-2026-Z47J9HB9
Fixes: 9e1a8ee3e555 ("libsepol/cil: Refactor Named Type Transition Filename Creation")
Fixes: fb0a4ce146cb ("libsepol/cil: Allow paths in filecon rules to be passed as arguments")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_build_ast.c          |  5 +-
 libsepol/cil/src/cil_copy_ast.c           | 18 +++++
 libsepol/tests/test-cil-declared-string.c | 97 +++++++++++++++++++++++
 3 files changed, 119 insertions(+), 1 deletion(-)

diff --git a/libsepol/cil/src/cil_build_ast.c b/libsepol/cil/src/cil_build_ast.c
index 71aa6df607e5..3b6e1cd31f6b 100644
--- a/libsepol/cil/src/cil_build_ast.c
+++ b/libsepol/cil/src/cil_build_ast.c
@@ -108,7 +108,10 @@ struct cil_symtab_datum *cil_gen_declared_string(struct cil_db *db,
 
 	while (parent) {
 		if (parent->flavor == CIL_MACRO) {
-			/* This condition is only reached in the build phase */
+			/*
+			 * This condition is reached in the build phase and
+			 * when a rule is copied into a macro
+			 */
 			macro = parent->data;
 			break;
 		} else if (parent->flavor == CIL_CALL) {
diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index 9698d39a82e4..c463c9bed1b7 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -2043,6 +2043,24 @@ static int __cil_copy_node_helper(struct cil_tree_node *orig,
 		new->flavor = orig->flavor;
 		new->data = data;
 
+		/*
+		 * Whether the path of a filecon or the name of a
+		 * typetransition is a macro parameter depends on where the
+		 * rule is. A rule in an in-statement is only placed in its
+		 * macro by this copy, so the decision made in the build phase
+		 * has to be made again for the copy.
+		 */
+		if (new->flavor == CIL_FILECON) {
+			struct cil_filecon *filecon = new->data;
+			filecon->path = cil_gen_declared_string(
+				db, filecon->path_str, new);
+		} else if (new->flavor == CIL_NAMETYPETRANSITION) {
+			struct cil_nametypetransition *nametypetrans =
+				new->data;
+			nametypetrans->name = cil_gen_declared_string(
+				db, nametypetrans->name_str, new);
+		}
+
 		if (orig->flavor == CIL_BLOCK &&
 		    DATUM(data)->nodes->head != NULL) {
 			/* Duplicate block */
diff --git a/libsepol/tests/test-cil-declared-string.c b/libsepol/tests/test-cil-declared-string.c
index 5f58c7291875..49e3624e446b 100644
--- a/libsepol/tests/test-cil-declared-string.c
+++ b/libsepol/tests/test-cil-declared-string.c
@@ -3,10 +3,14 @@
 #include "helpers.h"
 
 #include <sepol/cil/cil.h>
+#include <sepol/kernel_to_cil.h>
 #include <sepol/policydb.h>
+#include <sepol/policydb/policydb.h>
 #include <sepol/policydb/ebitmap.h>
 #include <sepol/policydb/hashtab.h>
 
+#include <stdio.h>
+#include <stdlib.h>
 #include <string.h>
 
 extern int mls;
@@ -165,8 +169,101 @@ static void test_cil_declared_string_tunableif(void)
 	test_first_use("tunableif.cil", tunableif, 0);
 }
 
+/*
+ * The in-statement adds rules to the macro that use its string and name
+ * parameters. They must be replaced by the arguments of each call, as in the
+ * rule written in the macro itself, while "lock" is not a parameter and must
+ * be kept.
+ */
+static const char in_macro_policy[] =
+	"(class file (read))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(userrole u r)\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type p_t)\n"
+	"(type a_t)\n"
+	"(type a_key_t)\n"
+	"(type b_t)\n"
+	"(type b_key_t)\n"
+	"(roletype r p_t)\n"
+	"(roletype r a_t)\n"
+	"(roletype r a_key_t)\n"
+	"(roletype r b_t)\n"
+	"(roletype r b_key_t)\n"
+	"(sidcontext kernel (u r p_t ((s0) (s0))))\n"
+	"(allow p_t self (file (read)))\n"
+	"(macro app ((type DATA) (type KEY) (string DATADIR)\n"
+	"            (string KEYPATH) (name KEYNAME))\n"
+	"    (filecon DATADIR any (u r DATA ((s0) (s0)))))\n"
+	"(in app\n"
+	"    (filecon KEYPATH file (u r KEY ((s0) (s0))))\n"
+	"    (typetransition p_t DATA file KEYNAME KEY)\n"
+	"    (typetransition p_t DATA file \"lock\" DATA))\n"
+	"(call app (a_t a_key_t \"/srv/a(/.*)?\"\n"
+	"           \"/srv/a/tls\\.key\" \"a.key\"))\n"
+	"(call app (b_t b_key_t \"/srv/b(/.*)?\"\n"
+	"           \"/srv/b/tls\\.key\" \"b.key\"))\n";
+
+static void test_cil_declared_string_in_macro_params(void)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *pdb = NULL;
+	char *fc = NULL, *buf = NULL;
+	size_t fc_len = 0, len = 0;
+	FILE *out;
+
+	cil_db_init(&db);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(db);
+	cil_set_mls(db, mls);
+
+	CU_ASSERT_FATAL(cil_add_file(db, "in-macro.cil", in_macro_policy,
+				     sizeof(in_macro_policy) - 1) == 0);
+	CU_ASSERT_FATAL(cil_compile(db) == 0);
+	CU_ASSERT_FATAL(cil_build_policydb(db, &pdb) == 0);
+	CU_ASSERT_FATAL(cil_filecons_to_string(db, &fc, &fc_len) == 0);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/srv/a(/.*)?\tu:r:a_t"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/srv/b(/.*)?\tu:r:b_t"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/srv/a/tls\\.key\t--\tu:r:a_key_t"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(fc, "/srv/b/tls\\.key\t--\tu:r:b_key_t"));
+	CU_ASSERT_PTR_NULL(strstr(fc, "KEYPATH"));
+
+	out = open_memstream(&buf, &len);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+	CU_ASSERT(sepol_kernel_policydb_to_cil(out, &pdb->p) == 0);
+	CU_ASSERT_FATAL(fclose(out) == 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(buf);
+
+	CU_ASSERT_PTR_NOT_NULL(strstr(
+		buf, "(typetransition p_t a_t file \"a.key\" a_key_t)\n"));
+	CU_ASSERT_PTR_NOT_NULL(strstr(
+		buf, "(typetransition p_t b_t file \"b.key\" b_key_t)\n"));
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "(typetransition p_t a_t file \"lock\" a_t)\n"));
+	CU_ASSERT_PTR_NOT_NULL(
+		strstr(buf, "(typetransition p_t b_t file \"lock\" b_t)\n"));
+	CU_ASSERT_PTR_NULL(strstr(buf, "KEYNAME"));
+
+	free(buf);
+	free(fc);
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
 int cil_declared_string_add_tests(CU_pSuite suite)
 {
+	if (NULL == CU_add_test(suite, "cil_declared_string_in_macro_params",
+				test_cil_declared_string_in_macro_params)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	if (NULL ==
 	    CU_add_test(suite, "cil_declared_string_optional_typetransition",
 			test_cil_declared_string_optional_typetransition)) {
-- 
2.56.1

