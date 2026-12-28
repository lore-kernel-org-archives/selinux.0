Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492071;
	b=pJq2B9TmPVErYvuRM7fCE0ATZtD9jj0jcTY/jeo3xzxH4/jGyORIDlz2W82J3+kUWg5h
	 97EnRjGeeMlxdnqn1VF1bAZCGCjSQ0k782+PYo/dJJFdurJZF4DM4VmXsjM2onC8kE3db
	 pkxr8luWIN8SpGgYl1lC1kwccOAa172VricNuqwitK/xSX9gMLQiq5Dyg7Sn4Cbxpjc8k
	 zNlQ+ttwt4c4fojzMUQbjochgOiQS+YaI/IxR5OZrfpJAbgwhHjBWKk7ed/duvR/i59pE
	 Uxf0B9MIP47zD3KUhdMlbbtDLqYfwqPrQ9HanlO505ymokJ5ZkrTCrN5c/x73/76ztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EMxIWGdDHW2Uj23KIwaNSPK/UX35WntltdyZBIjdGJs=;
	b=pFgbeCMqgRm73Gm+1yfanvyEGtBqLfiGeRMlA4dZwZ9OpD5ajNpGE0hqVZNeVg8PUBCM
	 YKxRzVa/brnBIKeOwCXBmSbbZ8vRo0c24zoOvdcavZr5TXi+weNjL654O+M+zceWpHXIC
	 6KykIj322znX5fw9fLWOHGHi7PJfuW5+GDpUiFRWRNsfQAcn50snFoV7gVa5N2S+mIDSY
	 0s/QpWJnanwY4wiq80lmoncro+EcnxXUEKeO3Vn1/AOIKyGu6D+g1KCscIjFEBSh2KGJp
	 LA+E/RekttTSeoY8azQCUnDnGkJxw7DdwShrXCpR8oDt4uAc90gK1T90yR9eZUu2ijQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If5uUCSU;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEA4606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEA4606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=If5uUCSU
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94b098d8ce5so448366285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492070; x=1799096870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMxIWGdDHW2Uj23KIwaNSPK/UX35WntltdyZBIjdGJs=;
        b=If5uUCSUQ6nrKUVfuu6ZsqU0MEfHQ91Gx+z3ERDKD7LU69ei1oATDQCGXW7GeunQ0g
         3R3HNT8bTIYQs3VVyl9IE5su9vuuODu9a2//5CfYDNtbtbcy/OHl08DVjCmQl+v6Fp7I
         sgqpQPD7Y34t9EPHBLVksWX/H4IPBa3i1LlU1wzqw106C2SXjoiYwV41RYdxKBwXdmYk
         PPQYLD7tewqqkGMln8G6ic3PM1h0GHPNASzR+cy5Dw9q76ZA6IK/+BslW1a8bPA0AHWy
         LUOLl6ToKMZK6tHFh7wca5Op1dmBkyoT+rZCO7B9srjwTubq6/inT81/umHiMqLjHrQN
         qazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492070; x=1799096870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMxIWGdDHW2Uj23KIwaNSPK/UX35WntltdyZBIjdGJs=;
        b=PApiKsNfKeyZaMQ3yEETv6LyUYNR4cxLO7L2WjvrsZqk8pIi+nyj0sACqQ2sEF2JHC
         NG4YYivyzWvimmW5PvYI1KTXDv/XvRoJOSgXoa2YOOr1eeRPSdypn4gH8dubyo+zCwjv
         MjHDw3FaBH5csGRGSUESqXW7WxrrssS5ColQ8TvbOXT0noAH4oOVN317Z6qr0NNPzlRA
         kCirmEmdKsUDJntQP3/9ksz7eGVgOs7SQbixKButNf8ZIrtZKMJfxLLZmgFIXM7z8v13
         Y0/1iiztQ5IYfZsZeY41NSy/8d5a9+2eMnvW2rDZ3Awz/D/esSpyHh+mBiI2hIcaoBKD
         EAuw==
X-Gm-Message-State: AB4q+uHlruv/unq1r2MdDRFfkrgMk3h3qFe2Yu7iStGPAka8hyk95Fee
	PYkSfn6LcqYNWioXKzAXWdtF3DDnC2jFZk0eDLq23LG2+rahnpT/XN9wgdU48zbr
X-Gm-Gg: AZFdTZft8ZGyIBYlFtzMELP3hwQrOMNRTOsp+W5cmheR+M7z6eUXbQM45lJrfwLgqit
	9LF7aYJYPwbgCYxP6F80fZTaBQe8ICPmiu8nmoP2Tj4viGA3ccy674GJlfuv04N78CoBc/FeZN+
	L6CpLZWpYPOH3c1ThGo/RrSKDB1CywyW927UsWiVM5HSi69dxnML4/qLHwcpuvWCyTYyDvu9Oui
	UGenCbxOz9W8zFDqNNl3HJVSr8UbgJ8+askEr93dVYI/cms5nUOJZFJHcMoksexUzdOx6j4jcxj
	zPx61gFcqXq3i0hSVQYI1Mp4Rc2g/3AeX6Wj4zQN+568Hg/X0h02sut3icbD2lGgL5EO04v7MQC
	0Q7QHZwrtxJXaHh3Ey/A4r953RLIJUdXd15b/9/v1HabpCsn4KBvcNiIh8vz2oFp0QEzBuiWVNJ
	dfQIWOm1/ADriBA1QIXIogY4imWPxy9RNBpXvdZizhGAjSJmPet2/bqJuYzs3857Ib/8nxGQxSE
	EIUEu/kh1PA4YcV5mSUbAvFyy9M1eQgI84qFAJMPnAK3G6MtRUJiyx6H5hYGIC2UdxVDTZPB80B
	DwH1/Osa30HLl7ZtVhJQHXjpGF+GR3SbFW5UfUMcuAfEFW472iEwXTEnOsvQpl+53yAasMHORqq
	5XOayKT+R9qbzwhgwkAZ2cE/msQgWHSenQVETOnhqzs+8ITYX27V6Qty7NI1Y/8Hc+kSyZhbv1l
	H8t3QWfxI1tzq3pWQ2dwbOxGscR51v50YyKZSOLd0eWIfzVwHbz3AMb+j5iOkF5f0aul0s
X-Received: by 2002:a05:620a:aa14:b0:94c:b69b:ba8f with SMTP id af79cd13be357-9562d937fc7mr2854022485a.38.1798492070073;
        Mon, 28 Dec 2026 13:07:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 068/423] libsepol/cil: say where a name is resolved through an abstract block
Date: Mon, 28 Dec 2026 16:00:19 -0500
Message-ID: <20261228210648.3758819-68-stephen.smalley.work@gmail.com>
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

A CIL policy that names something inside an abstract block from
outside of it, such as a call of a macro that a template block
declares, does not compile since commit bd56ae440e8f ("libsepol: When
resolving names check if a block is abstract").  At the default log
level secilc and semodule print only

    Failed to resolve AST
    Failed to compile cildb: -1

and nothing names the statement, the file or the line.  With many
modules in the store there is no pointer to the one at fault.

The message for it is a warning without a position, as is the one for
a name that goes through something that is not a block.  Both end the
compilation.

Log them as errors, with the position of the statement:

    Found tmpl which is an abstract block and invalid for name resolution at mymodule.cil:2

An in-statement that fails here is tried again later and reports its
own failure, so for it the first message stays a warning.

Reference: ANT-2026-CS9MYRYA
Fixes: bd56ae440e8f ("libsepol: When resolving names check if a block is abstract")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c     |  14 ++-
 libsepol/tests/libsepol-tests.c        |   2 +
 libsepol/tests/test-cil-resolve-name.c | 155 +++++++++++++++++++++++++
 libsepol/tests/test-cil-resolve-name.h |  10 ++
 4 files changed, 177 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/test-cil-resolve-name.c
 create mode 100644 libsepol/tests/test-cil-resolve-name.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 5b3e8d7c0e84..1c9602db77af 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -4905,8 +4905,13 @@ int cil_resolve_name_keep_aliases(struct cil_tree_node *ast_node, char *name,
 			if (node->flavor == CIL_BLOCK) {
 				if (((struct cil_block *)node->data)
 					    ->is_abstract) {
-					cil_log(CIL_WARN,
-						"Found %s which is an abstract block and invalid for name resolution\n",
+					/* An in-statement is tried again and reports its own failure */
+					cil_tree_log(
+						ast_node,
+						ast_node->flavor == CIL_IN ?
+							CIL_WARN :
+							CIL_ERR,
+						"Found %s which is an abstract block and invalid for name resolution",
 						current);
 					free(name_dup);
 					rc = SEPOL_ERR;
@@ -4916,8 +4921,9 @@ int cil_resolve_name_keep_aliases(struct cil_tree_node *ast_node, char *name,
 					((struct cil_block *)node->data)->symtab;
 			} else {
 				if (ast_node->flavor != CIL_IN) {
-					cil_log(CIL_WARN,
-						"Can only use %s name for name resolution in \"in\" blocks\n",
+					cil_tree_log(
+						ast_node, CIL_ERR,
+						"Can only use %s name for name resolution in \"in\" blocks",
 						cil_node_to_string(node));
 					free(name_dup);
 					rc = SEPOL_ERR;
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 2423830cd8da..b69b53db9848 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -34,6 +34,7 @@
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
 #include "test-cil-ast-size.h"
+#include "test-cil-resolve-name.h"
 #include "test-cil-constraint.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
@@ -95,6 +96,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
 	DECLARE_SUITE(cil_ast_size);
+	DECLARE_SUITE(cil_resolve_name);
 	DECLARE_SUITE(cil_constraint);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
diff --git a/libsepol/tests/test-cil-resolve-name.c b/libsepol/tests/test-cil-resolve-name.c
new file mode 100644
index 000000000000..f9c6be792420
--- /dev/null
+++ b/libsepol/tests/test-cil-resolve-name.c
@@ -0,0 +1,155 @@
+#include "test-cil-resolve-name.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/errcodes.h>
+
+#include <stdio.h>
+#include <string.h>
+
+extern int mls;
+
+static const char base[] =
+	"(class file (read write))\n"
+	"(classorder (file))\n"
+	"(sid kernel)\n"
+	"(sidorder (kernel))\n"
+	"(category c0)\n"
+	"(categoryorder (c0))\n"
+	"(sensitivity s0)\n"
+	"(sensitivityorder (s0))\n"
+	"(user u)\n"
+	"(role r)\n"
+	"(userrole u r)\n"
+	"(userlevel u (s0))\n"
+	"(userrange u ((s0) (s0)))\n"
+	"(type kernel_t)\n"
+	"(roletype r kernel_t)\n"
+	"(sidcontext kernel (u r kernel_t ((s0) (s0))))\n"
+	"(allow kernel_t self (file (read)))\n"
+	"(block tmpl\n"
+	"  (blockabstract tmpl)\n"
+	"  (type t)\n"
+	"  (block sub)\n"
+	"  (macro m ((type x)) (allow x self (file (write)))))\n"
+	"(macro mac ((type x)) (type t))\n"
+	"(optional opt (type opt_t))\n";
+
+static char log_buf[4096];
+
+static void capture_log_handler(__attribute__((unused)) int lvl,
+				const char *msg)
+{
+	size_t len = strlen(log_buf);
+
+	snprintf(log_buf + len, sizeof(log_buf) - len, "%s", msg);
+}
+
+static void stderr_log_handler(__attribute__((unused)) int lvl, const char *msg)
+{
+	fprintf(stderr, "%s", msg);
+}
+
+int cil_resolve_name_test_init(void)
+{
+	cil_set_log_level(CIL_ERR);
+	cil_set_log_handler(capture_log_handler);
+	return 0;
+}
+
+int cil_resolve_name_test_cleanup(void)
+{
+	cil_set_log_handler(stderr_log_handler);
+	return 0;
+}
+
+/* Compile base plus module, keeping what the default log level lets through. */
+static int compile(const char *module)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	log_buf[0] = '\0';
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "module.cil", module, strlen(module));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/* The module is refused and msg is logged for its second line. */
+static void test_failure(const char *module, const char *msg)
+{
+	CU_ASSERT(compile(module) != SEPOL_OK);
+	CU_ASSERT_PTR_NOT_NULL(strstr(log_buf, msg));
+	CU_ASSERT_PTR_NOT_NULL(strstr(log_buf, " at module.cil:2"));
+}
+
+/* The module compiles and nothing at all is logged. */
+static void test_success(const char *module)
+{
+	CU_ASSERT(compile(module) == SEPOL_OK);
+	CU_ASSERT_STRING_EQUAL(log_buf, "");
+}
+
+static void test_cil_resolve_name_abstract(void)
+{
+	static const char msg[] = "Found tmpl which is an abstract block";
+
+	test_failure("\n(call tmpl.m (kernel_t))\n", msg);
+	test_failure("\n(call .tmpl.m (kernel_t))\n", msg);
+	test_failure("\n(allow tmpl.t self (file (read)))\n", msg);
+	test_failure("(optional o\n(call tmpl.m (kernel_t)))\n", msg);
+}
+
+static void test_cil_resolve_name_not_block(void)
+{
+	test_failure("\n(allow mac.t self (file (read)))\n",
+		     "Can only use macro name");
+	test_failure("\n(allow opt.opt_t self (file (read)))\n",
+		     "Can only use optional name");
+}
+
+static void test_cil_resolve_name_in(void)
+{
+	test_failure("\n(in after tmpl.sub (type u_t))\n",
+		     "Failed to resolve in-statement");
+
+	/*
+	 * Until b.tmpl exists, tmpl.sub runs into the abstract block; the
+	 * in-statement is then tried again. A valid policy has to stay quiet.
+	 */
+	test_success("(in after b (block tmpl (block sub)))\n"
+		     "(block b (in after tmpl.sub (type u_t)))\n");
+	test_success("(block b (in after tmpl.sub (type u_t)))\n"
+		     "(in after b (block tmpl (block sub)))\n");
+}
+
+int cil_resolve_name_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_resolve_name_abstract",
+				test_cil_resolve_name_abstract)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_resolve_name_not_block",
+				test_cil_resolve_name_not_block)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_resolve_name_in",
+				test_cil_resolve_name_in)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-resolve-name.h b/libsepol/tests/test-cil-resolve-name.h
new file mode 100644
index 000000000000..caff1b24c14d
--- /dev/null
+++ b/libsepol/tests/test-cil-resolve-name.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_RESOLVE_NAME_H__
+#define TEST_CIL_RESOLVE_NAME_H__
+
+#include <CUnit/Basic.h>
+
+int cil_resolve_name_test_init(void);
+int cil_resolve_name_test_cleanup(void);
+int cil_resolve_name_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

