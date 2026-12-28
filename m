Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492107;
	b=MEYYcQ1yFxw1hSt97rBKJt90UXPE63dYhBgGox5GiJ6FwsZhOz+iVhhpAWq6NjGoPoIK
	 TC4/ULt1QUGL8jsLxYjKKyRd4bSxbkxo6AEP1q8IrhpKThJLVjUU1m7qD+reaSv4/GBiB
	 Di+9lRIlSnRsnDKKJHHk+eod+aTWxSbWtMchniFT9ya+Nz+DxWCal8gItOAXcJKzxHzvi
	 5oFViuZ+E09gyGvuwBuIdkrTNhlkOv/5a2/YIyHWYfgCbo5QJo4YJES0fD9ZkEd6F2JeC
	 aGGVIY8vyfuU1VcMpGTSKUfq6UZEJq7r7JuR4A2VrD/cyVuDd5zBORqkaH/dmq60D3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1OccM0wcNb546iribtCn7v7K9ogj1U9+UJGfqqjYF58=;
	b=bQ3eSjHkkU6p1Gay2IBM0kCmb2Hv9cGju5ZWqBQ2J14i1Fz28RK8eWRLqNvc1B7u7m+m
	 GBtj9WN+wnlXouW3rDHWI+1PyMYqfMbgb+gFh3Dgu1q7mfjRbqS11QcS/8PbVKLkkG/3G
	 zAe4qlGPnFeA+DGpl8AGU+GeKcGd0zBkCcatDm4fqL8czEyNBjLjoRTUqbKbmxqKtQ0MA
	 YuBy/D/6nMsHP1PcEIJSWfWhdyZy6esQhp5LaAOAvl0Bud2LIkm1r3t96oWEJ2Rb/tLmg
	 q4VCzSdQtqmbnFjaYoC+cYXfJlAxfG7Mb3TXTbck9LPL5DAZmpVy0ZLYHi7Ux/c0rvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6+epahE;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8BA606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M6+epahE
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9528b562a48so671794785a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492106; x=1799096906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OccM0wcNb546iribtCn7v7K9ogj1U9+UJGfqqjYF58=;
        b=M6+epahEyYhxYJ0etoVpwJzfrARd6rf3Ao6aBs+Nue9lP+q3FxmHnbpIQcC5OirVPU
         uO74He+4r3ZsEZky7dhVUDBIN+OGOzyEbRE6W/sHYoEXZjZLhF3UD0HXCiDJmWGl5dcE
         A2ajgrjgreIkxP0r2imi+pq9LKTLWCoWg3EcUFhoBOnEoO+UBCUxJUrGREJF5n+xQtyK
         mHqv+F8hXOEeuj4QLA4WTtWTEF2NKguV2KRZ60c7wBzyAswx9LHb/WEvA0lyr9F1ETEM
         qQ6YCszSWM61ZE8C6o4QtsU6k+d1BziXawFos2iORSKJjHNakmhfJidZ9ElHhb6Np2X8
         m7jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492106; x=1799096906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1OccM0wcNb546iribtCn7v7K9ogj1U9+UJGfqqjYF58=;
        b=Hk4AZXUrA20KcWHUkelE83cpoonPXWbYNc/8xArxIgtd4LoR5H/WlTgXXfz2oNyV3l
         mJWn5Dy0wWrPgcNo8zbKq2RF/pqKLrRY5irNwc22Jwo7k+I0WWXVDme2UqVCv/BuyTSl
         /t8yscebMldWfOnQY/ud4x7oNtHqkudeYyrdtIXHZb/gQ2NezGZaf71A2xu/FmWGOMSk
         wVwWMnGgt0hgaq/NefcjMN2lBNEToZCmQp+eIQQ25Fy/jUD4HDIPKQLquLFfowtGNvVn
         w768nsaX4HqclBav/4iWxMWGz4Hwg/a3//KqRNS9In5vjVECu78QRYgU967qXdSCF0Yb
         TbEg==
X-Gm-Message-State: AB4q+uHhyd+kD81tXhNlMFWX3KjlM3bYxMcqKI5m8h/CfCSbPUWldmBN
	yEYPb1JwLnNqeQRgcPUrzPB9CYVjWPozxHDCA0RgX0qY9PW2ofPaTqqcuG0UHytV
X-Gm-Gg: AZFdTZdiKNsWu+2oLfLHmIcO9qSN5XJrEZgRNrFubKJVj1SyWyByrYRlr32MjMKM12E
	QTqpDJBY55AtsAqlCmVPuk0IwCdrmepyB27wCvH81QR569k2kaKainn1AAddOjE7XNrdKEYHIYq
	XgLfpWXHOlkqtvnzn/PD5TBHgx8gIkXLHAjpTMOBRmaEOItmm2f03QteP443GKLD6XbTZf9i1I1
	NM83mXUzN5UcLbXmCmzHb3yrS0Iitfq1OIqryRko/JsXFaspIh7W8e7hBcoOBBNf+r8PYAcInJ8
	KvwpDG+ebdWywAee/VAPImIu4P4hNHmNXmsJjCvFSA6oJKER/FxgA1cKj3oglprlX8j2VkiDbM1
	gE4f9Ny8f4eW66Gb3fYrc1agmuUq1sqi0SGKg0g8ZhV/xYU4yQc2S2hj4jENR6JVBHe4u8HtPf+
	4mIHtI+FhZxYyEojWiFACpUvTs9wIDs3sJGjgcSTkn6eOoLMK1q3mV597zOV24P8uehC8r/BWi1
	NKKiwhLfK8QH5zbxOZtJq736qrDBdgi9o1B3152h+w/xitLL06DP/MaOIqy1Gk2lg6qZ84D68a2
	Ul0dDDt9PRs7crNnGIgqcIEnyYDqhtu517uG+UlHjnJhSwqbouMulYDLW3HYKmR11a+KrvbRBFz
	aOtiaEdv1eWkRm1Ej+ndjZhfLucCwZw0U3igGWTyWjQitX7/60uZ5sZ7cPEGUe0g/dguR2Fmony
	Ajc1oH4Rir82yZiTH7pVtdwzNmiqxhpGOj8ylW2+/V4uVtmn5xuJIAKqRWjCILRUhvQDz7UkaqM
	KmmgJSo1LPcBWj3pg==
X-Received: by 2002:a05:620a:1788:b0:94d:6c7c:f990 with SMTP id af79cd13be357-9562b3666c6mr3939138585a.27.1798492106353;
        Mon, 28 Dec 2026 13:08:26 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 127/423] libsepol/cil: take a named or enclosed ipaddr argument of a call
Date: Mon, 28 Dec 2026 16:01:18 -0500
Message-ID: <20261228210648.3758819-127-stephen.smalley.work@gmail.com>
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

A call that passes an ipaddr parameter by a name with a dot in it, or
as an address in parentheses, is refused:

    (macro node ((ipaddr addr))
        (nodecon addr (255.255.255.255) (u r t ((s0) (s0)))))
    (block net (ipaddr loopback 127.0.0.1))
    (call node (net.loopback))
    (call node ((127.0.0.1)))

    Bad ip address or netmask: net.loopback
    Failed to create anonymous ip address at ...

    Invalid macro parameter at ...

Both forms are accepted in a nodecon statement.

cil_build_call_args() takes every argument with a '.' or a ':' in it
for an address, although the dot also separates the names of blocks,
and takes a list for no argument at all.  Decide as cil_gen_nodecon()
does: a list with one item is an address, and a string is an address
when it has a ':' in it, or a '.' and begins with a digit.

Fixes: 9ac9d2dab408 ("libsepol/cil: Fix anonymous IP address call arguments")
Reference: ANT-2026-O10Q9YW6
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c    |  18 ++-
 libsepol/tests/libsepol-tests.c       |   2 +
 libsepol/tests/test-cil-call-ipaddr.c | 186 ++++++++++++++++++++++++++
 libsepol/tests/test-cil-call-ipaddr.h |  10 ++
 4 files changed, 212 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/test-cil-call-ipaddr.c
 create mode 100644 libsepol/tests/test-cil-call-ipaddr.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index a073e73ccd81..7d9f432f4d1d 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -30,6 +30,7 @@
 #include <stdlib.h>
 #include <stdio.h>
 #include <string.h>
+#include <ctype.h>
 
 #include <sepol/policydb/conditional.h>
 
@@ -3233,18 +3234,27 @@ static int cil_build_call_args(struct cil_tree_node *call_node,
 			break;
 		}
 		case CIL_IPADDR: {
-			if (arg_node->data == NULL) {
+			struct cil_tree_node *str_node = arg_node;
+			const char *str;
+			/* A literal address may be written in parentheses */
+			if (arg_node->cl_head != NULL &&
+			    arg_node->cl_head->next == NULL) {
+				str_node = arg_node->cl_head;
+			}
+			str = str_node->data;
+			if (str == NULL) {
 				cil_tree_log(call_node, CIL_ERR,
 					     "Invalid macro parameter");
 				cil_destroy_args(arg);
 				rc = SEPOL_ERR;
 				goto exit;
-			} else if (strchr(arg_node->data, '.') ||
-				   strchr(arg_node->data, ':')) {
+			} else if (str_node != arg_node || strchr(str, ':') ||
+				   (strchr(str, '.') &&
+				    isdigit((unsigned char)str[0]))) {
 				struct cil_ipaddr *ipaddr = NULL;
 				struct cil_tree_node *addr_node = NULL;
 				cil_ipaddr_init(&ipaddr);
-				rc = cil_fill_ipaddr(arg_node, ipaddr);
+				rc = cil_fill_ipaddr(str_node, ipaddr);
 				if (rc != SEPOL_OK) {
 					cil_tree_log(
 						call_node, CIL_ERR,
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 05dced510a06..707cd49727e4 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -26,6 +26,7 @@
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
 #include "test-cil-order.h"
+#include "test-cil-call-ipaddr.h"
 #include "test-expander.h"
 #include "test-expander-xperms.h"
 #include "test-deps.h"
@@ -100,6 +101,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
 	DECLARE_SUITE(cil_order);
+	DECLARE_SUITE(cil_call_ipaddr);
 	DECLARE_SUITE(expander);
 	DECLARE_SUITE(expander_xperms);
 	DECLARE_SUITE(deps);
diff --git a/libsepol/tests/test-cil-call-ipaddr.c b/libsepol/tests/test-cil-call-ipaddr.c
new file mode 100644
index 000000000000..0e0096be7233
--- /dev/null
+++ b/libsepol/tests/test-cil-call-ipaddr.c
@@ -0,0 +1,186 @@
+#include "test-cil-call-ipaddr.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <arpa/inet.h>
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
+			   "(allow t self (file (read)))\n"
+			   "(sidcontext kernel (u r t ((s0) (s0))))\n"
+			   "(ipaddr addr 192.0.2.0)\n"
+			   "(ipaddr mask 255.255.255.0)\n"
+			   "(block net\n"
+			   "  (ipaddr addr 198.51.0.0)\n"
+			   "  (ipaddr mask 255.255.0.0)\n"
+			   "  (ipaddr addr6 2001:db8::)\n"
+			   "  (ipaddr mask6 ffff:ffff::))\n"
+			   "(macro m ((ipaddr A) (ipaddr M))\n"
+			   "  (nodecon A M (u r t ((s0) (s0)))))\n";
+
+int cil_call_ipaddr_test_init(void)
+{
+	return 0;
+}
+
+int cil_call_ipaddr_test_cleanup(void)
+{
+	return 0;
+}
+
+static int compile_call(const char *call, sepol_policydb_t **sepol_db)
+{
+	cil_db_t *db = NULL;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_add_file(db, "call.cil", call, strlen(call));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	rc = cil_compile(db);
+	if (rc == SEPOL_OK)
+		rc = cil_build_policydb(db, sepol_db);
+
+	cil_db_destroy(&db);
+
+	return rc;
+}
+
+/* The policy must hold exactly one node context, with this addr and mask. */
+static void check_accepted(const char *call, int family, const char *addr,
+			   const char *mask)
+{
+	sepol_policydb_t *sepol_db = NULL;
+	const ocontext_t *c;
+	char abuf[INET6_ADDRSTRLEN], mbuf[INET6_ADDRSTRLEN];
+
+	CU_ASSERT_FATAL(compile_call(call, &sepol_db) == SEPOL_OK);
+
+	if (family == AF_INET) {
+		CU_ASSERT_PTR_NULL(sepol_db->p.ocontexts[OCON_NODE6]);
+		c = sepol_db->p.ocontexts[OCON_NODE];
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		inet_ntop(family, &c->u.node.addr, abuf, sizeof(abuf));
+		inet_ntop(family, &c->u.node.mask, mbuf, sizeof(mbuf));
+	} else {
+		CU_ASSERT_PTR_NULL(sepol_db->p.ocontexts[OCON_NODE]);
+		c = sepol_db->p.ocontexts[OCON_NODE6];
+		CU_ASSERT_PTR_NOT_NULL_FATAL(c);
+		inet_ntop(family, c->u.node6.addr, abuf, sizeof(abuf));
+		inet_ntop(family, c->u.node6.mask, mbuf, sizeof(mbuf));
+	}
+	CU_ASSERT_STRING_EQUAL(abuf, addr);
+	CU_ASSERT_STRING_EQUAL(mbuf, mask);
+	CU_ASSERT_PTR_NULL(c->next);
+
+	sepol_policydb_free(sepol_db);
+}
+
+static void check_rejected(const char *call)
+{
+	sepol_policydb_t *sepol_db = NULL;
+
+	CU_ASSERT(compile_call(call, &sepol_db) != SEPOL_OK);
+
+	sepol_policydb_free(sepol_db);
+}
+
+static void test_cil_call_ipaddr_name(void)
+{
+	check_accepted("(call m (addr mask))", AF_INET, "192.0.2.0",
+		       "255.255.255.0");
+}
+
+static void test_cil_call_ipaddr_qualified_name(void)
+{
+	check_accepted("(call m (net.addr net.mask))", AF_INET, "198.51.0.0",
+		       "255.255.0.0");
+	check_accepted("(call m (.net.addr .mask))", AF_INET, "198.51.0.0",
+		       "255.255.255.0");
+	check_accepted("(call m (net.addr6 .net.mask6))", AF_INET6,
+		       "2001:db8::", "ffff:ffff::");
+}
+
+static void test_cil_call_ipaddr_address(void)
+{
+	check_accepted("(call m (203.0.113.0 mask))", AF_INET, "203.0.113.0",
+		       "255.255.255.0");
+	check_accepted("(call m (fd00:: ff00::))", AF_INET6,
+		       "fd00::", "ff00::");
+	check_accepted("(call m (::ffff:192.0.2.0 ffff::))", AF_INET6,
+		       "::ffff:192.0.2.0", "ffff::");
+}
+
+static void test_cil_call_ipaddr_enclosed_address(void)
+{
+	check_accepted("(call m ((203.0.113.0) mask))", AF_INET, "203.0.113.0",
+		       "255.255.255.0");
+	check_accepted("(call m (addr (255.255.255.128)))", AF_INET,
+		       "192.0.2.0", "255.255.255.128");
+	check_accepted("(call m ((fd00::) (ff00::)))", AF_INET6,
+		       "fd00::", "ff00::");
+}
+
+static void test_cil_call_ipaddr_invalid(void)
+{
+	check_rejected("(call m (() mask))");
+	check_rejected("(call m ((()) mask))");
+	check_rejected("(call m (((203.0.113.0)) mask))");
+	check_rejected("(call m ((203.0.113.0 203.0.113.1) mask))");
+	check_rejected("(call m ((addr) mask))");
+	check_rejected("(call m ((net.addr) mask))");
+	check_rejected("(call m (203.0.113 mask))");
+	check_rejected("(call m (net.missing mask))");
+}
+
+int cil_call_ipaddr_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_call_ipaddr_name",
+				test_cil_call_ipaddr_name)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_ipaddr_qualified_name",
+				test_cil_call_ipaddr_qualified_name)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_ipaddr_address",
+				test_cil_call_ipaddr_address)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_ipaddr_enclosed_address",
+				test_cil_call_ipaddr_enclosed_address)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL == CU_add_test(suite, "cil_call_ipaddr_invalid",
+				test_cil_call_ipaddr_invalid)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-call-ipaddr.h b/libsepol/tests/test-cil-call-ipaddr.h
new file mode 100644
index 000000000000..5c22fe07fb2b
--- /dev/null
+++ b/libsepol/tests/test-cil-call-ipaddr.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_CALL_IPADDR_H__
+#define TEST_CIL_CALL_IPADDR_H__
+
+#include <CUnit/Basic.h>
+
+int cil_call_ipaddr_test_init(void);
+int cil_call_ipaddr_test_cleanup(void);
+int cil_call_ipaddr_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

