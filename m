Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492172;
	b=xewNtLvI9wxQ50NZLbR9FLqT+SiKbbHFvsjN0Bgm58PTMrCa3ikY+XlwmByWiQA1tPoB
	 dlfhgcn5bQNbx9LXEEkDG2joR7uAsK7urLFfJtOCtVKLGxZ/5Vp5e+n2sMvJGoaxwd7Y3
	 GQeDNtTtROMLnb8qWk1P7SVTC2FmVYg8R2G3sqEBs4WtnK/71A8GBaMOMEXEga4vQ6xOl
	 cQjvn4yZPowPbivKQ3Qtc02ngXccD+7t0ubb2FGG3iPqqv3WN5X1uhG/RLd7ysILmhdn8
	 IKojPAXslS2+OfuYLAlZ2LXO7ZhsCSmCpB8+aTAWoa7IPPkJIuzREBSOyAmbfYuKdDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vB28ZfcSAi3yHypQKCv698slLj5ZuNJuBxtLvkZBV8g=;
	b=qptvvwd0G1wadpA7eExkAhB47hmKz/bzLdRR2z2S80wzN0r8WT4pc6t9nXT1uCawpwbi
	 Z+ZqOQeSXmQW9nh2eRU8z6AZxg6gqqqWsrk7pCF6fsqvymcsQ3qAtaPZi6vouVQbiVL47
	 vLBA8r1fA0pLFpjEgOUxQytmFXI7E9mtl1D1BY4p9LE3YsPMNlrt5ZVDYc+UZbdwfO0M4
	 kk2FZK9yhhCaRpkN/PWhDtIK1aayLg2NiqGzyqBHSQrshjtOG62/pXTfGI+zVsPPY0jLh
	 Vtxg4NK53dW3j57mjtxf2raRgpQLuv3+gHKT6Llu+g1EZUCbJuSgec1zS/3dy+1UjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T46UdX8K;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF63606A6A1
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF63606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T46UdX8K
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94bc68130cfso584946685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492171; x=1799096971; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vB28ZfcSAi3yHypQKCv698slLj5ZuNJuBxtLvkZBV8g=;
        b=T46UdX8K3ec4rOjmogCVRUv+jiGzOYrf12sE4pTYSPkK3IObvzlndkgck48rrZHc+n
         CvPgWuJoF5cpauSxrZMEc92JICnfRjLGKjgaumtCa5PrjVFkTN4wagrZTkk8jnUrOyet
         YxzzV1gDZAunQOtxV3mAzWynK/Fhbr8dtX1f9RtXDVjFysl/G8B6DGMUZXUUmRUqjwsR
         IjK+wLtBRLANTkK4DdsT2QwNkSwQSBi+92GoOr8vama2+E72C6JR/UwDx6SKJo5GLvAJ
         pl/eE7L7Ofifdyt5PIla38BsbUfPU68WICq7uUbxjg+AiME6fkUiZ4iODCmCU0GF4Vp0
         LjjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492171; x=1799096971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vB28ZfcSAi3yHypQKCv698slLj5ZuNJuBxtLvkZBV8g=;
        b=lq3jd9Iz46GWp5KQLVsIbXtqCrow+R7zTdQNKZl1IblGyQ37DY52v0nIZm4kEp4Frd
         5D9sZCCkFbXzKgQ8d3gSCLg+lnR9UbHHMPX672xZBytVswdNn54T7v6sX5OjAlePZWn9
         S/IIhq1w36gOocj5BwYZ5WqmOPgLt3BRsu8THlMNYtkzYvdwuHwFCnTM+8dYjzX+rnFZ
         kP5SVaLYZ3bqPOf3dFEGDGz3bRlWibGaJXi2TvMc1TxWCQZmX3zCq+ax7G4Kqz8hH5vx
         dk8huQ7P8Hrcc/DsIIrkRGdoPICFlz4Uz7TLme09UWd/Di/J7hzaSB4TcpvETmkp4kkS
         UTRQ==
X-Gm-Message-State: AB4q+uG/2I7/8d8kF5a8Jo+CiW0mb/LHp7HkcQNtrjXq67TprOgMKVuO
	Ntq8OdgiYlAaeDKkcKSzCo5G7tr7LNeoDH9M88dUKXleRSLTSdRUDCX13GrBMevc
X-Gm-Gg: AZFdTZeOiQzd7/Tly0h9g7qIpA/ghpZj2jxd3p+Za+2uwxbn1vaUtnbUMqsv2v4LSjw
	P6XdUtGLFpCpnQkFLWxvIZH2H7tYA/hn4eHOBncG1LDjIvgReLzz+B9yzTiHWf+ZvuKbKVWO57B
	yu1xm7JvjlEK4Y63KQBGtiBnaWaR0sVUIyJHYi2IKP6mh04Copy+l7Twt9FUAEZvbtQ4tcgUntf
	3mmrnmaF/SlNOvfOIjRrFz43WSUT/vk4dF+AlqnBin6xx8Db32cETgm4JdtolDSUuaEUn5kSBv+
	XCzcEVI6tdu5BHREQ2jnyT/oAHFgik8dTb9jEnOz6kQOLVm+Plu24kBup7dVhzSyGF8383p3BBF
	u7o5Afd8jLZleozME2TeZ/AMZ3imRfszHZKADGZSYFAZycTQsSdh5ILip87XojWV+++O/EiTkzd
	utoUnVpXKGxfoYgNKN2HVKA4C4QRVd5XLxu1doL4yyMSdJO3DHRJO62IgYF0eVrDGKlZdSp65vS
	bnNysD4Wh5KQthYjOfniUNUnmu74wKdgokujLTpXejj9mG2HALgkcCL9/Uu8V0HGFJllYnsnGSa
	clG9JCABYTHbNV+YtdRbGkEUnZCfF/iG6jsPv9f5Q0KwVNT5i9BlHlQl3qhsSTmsuHawj0C0Fl7
	J4JirL606UEKUPc97nxuwwDICv2N1y+xbX53rWSN/tVs1f7m9Pd8IL3xWPLGC4GY5h5FeCQO1/j
	6EKtAEo5+Ta7q78mQOddn6hlYHmMhKHyz7kXQHR8b9mGWyFVbupJtjS2Aax35Ztc6lXOrr
X-Received: by 2002:a05:620a:d95:b0:964:8e23:9aa3 with SMTP id af79cd13be357-9648e23a0d9mr752131685a.16.1798492171435;
        Mon, 28 Dec 2026 13:09:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 239/423] libsepol/cil: do not check the order of declarations in templates
Date: Mon, 28 Dec 2026 16:03:10 -0500
Message-ID: <20261228210648.3758819-239-stephen.smalley.work@gmail.com>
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

A class that is declared in an abstract block cannot be used:

    (block tmpl
        (blockabstract tmpl)
        (class x (use))
        (classorder (unordered x)))
    (block a
        (blockinherit tmpl))

    Class x not in classorder statement at test.cil:3

The same goes for a class in a macro, and for sids, categories and
sensitivities.  The statements in a macro or an abstract block are
not resolved, only their copies where the macro is called or the
block is inherited are, so the declaration in the template is never
marked as ordered, and the check that every declaration is in an
order statement looks at it all the same.

Skip macros and abstract blocks in that check.  The copies are checked
as before.

Fixes: b19eafb97feb ("Squashed 'libsepol/cil/' content from commit c13ce01")
Reference: ANT-2026-KRFABB1N
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_verify.c      |  12 +-
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-template.c | 260 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-template.h |  10 ++
 4 files changed, 281 insertions(+), 3 deletions(-)
 create mode 100644 libsepol/tests/test-cil-template.c
 create mode 100644 libsepol/tests/test-cil-template.h

diff --git a/libsepol/cil/src/cil_verify.c b/libsepol/cil/src/cil_verify.c
index cf9ae848c546..8d1ff9177bce 100644
--- a/libsepol/cil/src/cil_verify.c
+++ b/libsepol/cil/src/cil_verify.c
@@ -687,13 +687,19 @@ struct cil_args_verify_order {
 };
 
 int __cil_verify_ordered_node_helper(struct cil_tree_node *node,
-				     __attribute__((unused)) uint32_t *finished,
-				     void *extra_args)
+				     uint32_t *finished, void *extra_args)
 {
 	struct cil_args_verify_order *args = extra_args;
 	uint32_t *flavor = args->flavor;
 
-	if (node->flavor == *flavor) {
+	if (node->flavor == CIL_BLOCK) {
+		struct cil_block *blk = node->data;
+		if (blk->is_abstract == CIL_TRUE) {
+			*finished = CIL_TREE_SKIP_HEAD;
+		}
+	} else if (node->flavor == CIL_MACRO) {
+		*finished = CIL_TREE_SKIP_HEAD;
+	} else if (node->flavor == *flavor) {
 		if (node->flavor == CIL_SID) {
 			struct cil_sid *sid = node->data;
 			if (sid->ordered == CIL_FALSE) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index ee9b9359aece..6b843297458d 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -85,6 +85,7 @@
 #include "test-cil-filecon-any.h"
 #include "test-cil-tunableif.h"
 #include "test-cil-userlevel-range.h"
+#include "test-cil-template.h"
 #include "test-bounds-cond.h"
 #include "test-cil-write-ast-classorder.h"
 #include "test-cil-write-ast-blockinherit.h"
@@ -201,6 +202,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_filecon_any);
 	DECLARE_SUITE(cil_tunableif);
 	DECLARE_SUITE(cil_userlevel_range);
+	DECLARE_SUITE(cil_template);
 	DECLARE_SUITE(bounds_cond);
 	DECLARE_SUITE(cil_write_ast_classorder);
 	DECLARE_SUITE(cil_write_ast_blockinherit);
diff --git a/libsepol/tests/test-cil-template.c b/libsepol/tests/test-cil-template.c
new file mode 100644
index 000000000000..beab30caf433
--- /dev/null
+++ b/libsepol/tests/test-cil-template.c
@@ -0,0 +1,260 @@
+#include "test-cil-template.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+#include <sepol/policydb/avtab.h>
+#include <sepol/policydb/hashtab.h>
+
+#include <stdbool.h>
+#include <stdio.h>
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
+			   "(type t)\n"
+			   "(roletype r t)\n"
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(allow t self (file (read)))\n";
+
+/* How a template is opened and the statement that expands it at the root. */
+struct tmpl {
+	const char *start;
+	const char *use;
+};
+
+static const struct tmpl macro = { "(macro m ()", "(call m)" };
+static const struct tmpl abstract = { "(block a (blockabstract a)",
+				      "(blockinherit a)" };
+
+/* A declaration, its order statement and the message when that is missing. */
+struct decl {
+	const char *decl;
+	const char *order;
+	const char *error;
+};
+
+static const struct decl class = { "(class x (p))", "(classorder (file x))",
+				   "Class x not in classorder statement" };
+static const struct decl sid = { "(sid x)", "(sidorder (kernel x))",
+				 "SID x not in sidorder statement" };
+static const struct decl cat = { "(category x)", "(categoryorder (c0 x))",
+				 "Category x not in categoryorder statement" };
+static const struct decl sens = {
+	"(sensitivity x)", "(sensitivityorder (s0 x))",
+	"Sensitivity x not in sensitivityorder statement"
+};
+
+/* Common permissions get the low bits: a b are 0x01 0x02, c d e follow. */
+static const char class_and_common[] = "(class x (c d e))\n"
+				       "(classorder (file x))\n"
+				       "(common y (a b))\n"
+				       "(classcommon x y)\n";
+
+static const char *expected_error;
+static bool found_error;
+
+static void log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	if (!expected_error)
+		fprintf(stderr, "%s", msg);
+	else if (strstr(msg, expected_error))
+		found_error = true;
+}
+
+int cil_template_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_template_test_cleanup(void)
+{
+	return 0;
+}
+
+/*
+ * Compile a policy whose template holds decl and stmt, and expand the
+ * template if use is set. With error set the build must fail and log that
+ * text, otherwise it must succeed. Returns what t may do to itself in
+ * class x, or 0 if there is no such class or rule.
+ */
+static uint32_t build(const struct tmpl *tmpl, bool use, const char *decl,
+		      const char *stmt, const char *error)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	const type_datum_t *type;
+	const class_datum_t *tclass;
+	const avtab_datum_t *avdatum;
+	avtab_key_t avkey;
+	uint32_t allowed = 0;
+	char cil[512];
+	int rc;
+
+	rc = snprintf(cil, sizeof(cil), "%s\n%s\n%s)\n%s\n", tmpl->start, decl,
+		      stmt, use ? tmpl->use : "");
+	CU_ASSERT_FATAL(rc > 0 && (size_t)rc < sizeof(cil));
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "test.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	expected_error = error;
+	found_error = false;
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK)
+		rc = cil_build_policydb(db, &sepol_db);
+	expected_error = NULL;
+
+	if (error) {
+		CU_ASSERT(rc != SEPOL_OK);
+		CU_ASSERT(found_error);
+	} else {
+		CU_ASSERT(rc == SEPOL_OK);
+	}
+
+	if (rc == SEPOL_OK) {
+		type = hashtab_search(sepol_db->p.p_types.table, "t");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+		tclass = hashtab_search(sepol_db->p.p_classes.table, "x");
+		if (tclass) {
+			avkey.source_type = type->s.value;
+			avkey.target_type = type->s.value;
+			avkey.target_class = tclass->s.value;
+			avkey.specified = AVTAB_ALLOWED;
+			avdatum = avtab_search(&sepol_db->p.te_avtab, &avkey);
+			if (avdatum)
+				allowed = avdatum->data;
+		}
+		sepol_policydb_free(sepol_db);
+	}
+
+	cil_db_destroy(&db);
+
+	return allowed;
+}
+
+/*
+ * What is declared in a template does not belong to the policy. Only the
+ * copy made when the template is expanded needs an order statement, and
+ * without one it is still refused.
+ */
+static void test_order(const struct tmpl *tmpl, const struct decl *d)
+{
+	build(tmpl, false, d->decl, d->order, NULL);
+	build(tmpl, false, d->decl, "", NULL);
+	build(tmpl, true, d->decl, d->order, NULL);
+	build(tmpl, true, d->decl, "", d->error);
+}
+
+static void test_cil_template_order_macro(void)
+{
+	test_order(&macro, &class);
+	test_order(&macro, &sid);
+	test_order(&macro, &cat);
+	test_order(&macro, &sens);
+}
+
+/* A block may not hold a category or a sensitivity, so none are tried. */
+static void test_cil_template_order_abstract(void)
+{
+	test_order(&abstract, &class);
+	test_order(&abstract, &sid);
+}
+
+static void test_allowed(const struct tmpl *tmpl, const char *stmt,
+			 uint32_t expected)
+{
+	CU_ASSERT_EQUAL(build(tmpl, true, class_and_common, stmt, NULL),
+			expected);
+}
+
+/*
+ * A permission expression is evaluated from the permission count of its
+ * class, common or classmap and from the value of each permission. The
+ * copies of a template have to carry both, or the result is wrong.
+ */
+static void test_perms(const struct tmpl *tmpl)
+{
+	test_allowed(tmpl, "(allow t self (x (a d)))", 0x09);
+	test_allowed(tmpl, "(allow t self (x (all)))", 0x1f);
+	test_allowed(tmpl, "(allow t self (x (not (b d))))", 0x15);
+	test_allowed(tmpl, "(allow t self (x (and (a c d) (b d e))))", 0x08);
+	test_allowed(tmpl, "(allow t self (x (xor (a e) (b e))))", 0x03);
+	test_allowed(tmpl,
+		     "(allow t self (x (all)))\n"
+		     "(deny t self (x (not (a e))))",
+		     0x11);
+	test_allowed(tmpl,
+		     "(classmap z (f g h))\n"
+		     "(classmapping z f (x (a)))\n"
+		     "(classmapping z g (x (c)))\n"
+		     "(classmapping z h (x (e)))\n"
+		     "(allow t self (z (not (f))))",
+		     0x14);
+
+	build(tmpl, true, class_and_common,
+	      "(allow t self (x (e)))\n"
+	      "(neverallow t self (x (not (a b c))))",
+	      "neverallow check failed");
+
+	build(tmpl, true,
+	      "(class x (a b c d e f g h i j k l m n o p q))\n"
+	      "(classorder (file x))\n"
+	      "(common y (A B C D E F G H I J K L M N O P))",
+	      "(classcommon x y)", "Too many permissions in class 'x'");
+}
+
+static void test_cil_template_perms_macro(void)
+{
+	test_perms(&macro);
+}
+
+static void test_cil_template_perms_abstract(void)
+{
+	test_perms(&abstract);
+}
+
+int cil_template_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_template_order_macro",
+				test_cil_template_order_macro)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_template_order_abstract",
+				test_cil_template_order_abstract)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_template_perms_macro",
+				test_cil_template_perms_macro)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_template_perms_abstract",
+				test_cil_template_perms_abstract)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-template.h b/libsepol/tests/test-cil-template.h
new file mode 100644
index 000000000000..5bedba8a7e78
--- /dev/null
+++ b/libsepol/tests/test-cil-template.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_TEMPLATE_H__
+#define TEST_CIL_TEMPLATE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_template_test_init(void);
+int cil_template_test_cleanup(void);
+int cil_template_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

