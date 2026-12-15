Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342099;
	b=OnGJGtGLSRi57lVicEoYPysy+K6+F7svKMHX8xHC+uNZkU5BMGG7ycZ9OssOfZfITHe5
	 oIuRJjf4kjKgPfYZ5q6qhMwONG7Bl2XXHRZqPm6BzB5R2EQEy/JI8cDSB1jlsu3OQGv15
	 pL+Sem5xVAuR28bItnqUiPA6qp6Z37xOVxI3e603sM4hvPpKgQV2q8/mKk7AFRBLPg/zR
	 tgYIbfv/W3HtnxiO1uIHVOMpyihjtKhYikowGa2WffiGvjb8W91yY4VADz1C7f5k4fjoI
	 tbDGkDJinQNc0Hj1tVqESM7VOIbhREy0aaNDmew/JoshnCe/spoUYisx2LdGMzzKBng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TVbnL1o7irqe+/aS7oLdFTnsEzQtlm8+kC0axs67vvs=;
	b=lJNTiq30t6Nkv1tCJ+Xa6hMA1YaBk63wcE3rBSadfsc30BwZ2O/Vnu4gIIqb2I1Km1BC
	 YNlkFHbJyGKhxVOCGH3s7wCO7mqMTiJWexpZ/iWbBoOk4pls82UGrDdel0yIcy8ItwubQ
	 fwJ+5GeIsPAoAIV/0uQ2sS87axNg0no6NI+VYYerEXH9sPmPidcTfHUDVWSTfHlWvuwzC
	 SJ+DCbUDfFKMlqKotxLJ60KlmBXuF4jr7OaryHwqOm7vgDWRCHnzeAfVEtdGrv5Nx5kFA
	 hHkNOvs4QUIFjzph2K9lZbiSp5vLYvStuB1XVb/rKz8Mbc7FZzL8nydC+fEKpd6YCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fzq6ej/u";
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BFD606A32D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 13:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzq6ej/u
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94965745d92so68904285a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 05:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797342097; x=1797946897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TVbnL1o7irqe+/aS7oLdFTnsEzQtlm8+kC0axs67vvs=;
        b=Fzq6ej/uYK3F9/WM7vtsulUZmgiLyrsIbXQnUGIYsgf3AhSx96a/7E1pPhKVwBdYeq
         RlxqT0ZA7114Kzxid6gl+nFJwaa8KFq56p2NYYH+WbOsttahTr58bWXsfm4SsAs0CB1W
         dMFVmmebORXmpb9JCya/FgpnZR3id6EOtdZ1R9fFMJu+8wh5M9ZpI69kgDtEKutV9fK9
         qoCF/+R0azPS3EbVWWbbvmp+oD8v7p4vNVov8UehdKahXw9MkZ1u9EZGWX+iXt6yyQYz
         UsFFjTDAyf8DecKQxSvR4MI3to7ROyDUT9mFeJgfY09u83mMjSNGBhQZ/L8U6+iozJzI
         pk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342097; x=1797946897;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVbnL1o7irqe+/aS7oLdFTnsEzQtlm8+kC0axs67vvs=;
        b=Mn9dD0r38lABgsGLT/7l17HylYLd6xPTwppQlphhGXyxMkjObfpPYM/DAMSEIL+9Eq
         gBLKYtyFffxnVSHxiNqLbBedb/2Wv6yAGgnQIIs16fvN5Tfo1EU59mAoa/cGs+q81dWk
         cgbi0etXXaXOOQoKp6Kkpk8qPyVXcfynWQ5Szl1jLPXoK0ToaGWiSN++saROv0Zrv9Mb
         GMWqR+9QeCEiSPZSr9+xLU1gY51JUkmUjLOQojk3He+TyWduCN4dBr9T+/XoF8axxlJa
         xIxPPvxGpg8YDpWNz11yofj3HdNxDqHJXNEdLGt4pZuw4CC8Vici6sYtg2EReAQLTSKa
         au9Q==
X-Gm-Message-State: AB4q+uG2rly2jUQh4BLqMtcZ2LPVvrKY3dx9SV7OBAyDSl24Rx0M056Y
	T89GxHw+ncbF8KFpRRe8/9Bg3jqCM1ekdE2dGLbRrROodtoFtNKsXtFIp64udqQJ
X-Gm-Gg: AZFdTZfWKUqi7xznUK/Inj4EdscMYk1RF0ir5MBQ0J/8PeC7wLYAF1MeE+N1TDSMtz7
	08K9o0OtnKLnm9oqcz/m5WCoE5nPzTnn+Dua8V6jwVtgI4MtDfw0aWCGirSPTJKJdu6oUz8utcS
	tiOR6ASk1U06LjLchwNnwYwP/l3IWE1i8GfcCf0z4Ps9K6IjBGg15jAnh4kxhlh0bBP0EYFbfSQ
	pDP4jZ3uMF3OApjVWFGpRtyVXvwFpBFqyp3egQFHh5cODwneTf5YhdkcECU1iJzbz66Yp90ogck
	7GaFF0EznsUwfPkGDhqFiqPv5BejQbc9V3oSaTyJcf5EPINULujca17Nk+2fTRVkMxyBOTUZNtB
	3JK1SC3eQk1nWkIiGsEK2wf5/36HlS0aOjcx36rv1/VvRrNBgNyJbV+OeHsenTUL9zC9IPa39td
	MS8aIZ9Y2VfVR4nJ6d7YHRXsxFPIHTb2y1VbkbzAmNUN0u+NXPcMDZRJFB2DrP7rKwhG4fArrWx
	nU5/g1gfM7WN9FQ4Z284iKT4Ic6f7eRAzH0p/16zPAUMr/VwDp0LOQXrXMIxbet6hBH+PFVY081
	FL/47SfyzbmAMysvRRmWf3l1iFtvFphv91m4a/9jPwcPZjvO4WudkhTREU5SWWUynX8clYcqz54
	mXBx592/6cecCLqJIVppCpHQhITbxvPIfqHvkTtiaf3WLbWVir01aDhdDrmL6q1xclZRCoYVDc2
	BwvCWK9Is8gWkcC2550uWjRItf7rK5UAsehJL+pjIh1/ZXF1Ld69/B0tN1CBC+46OMI4Mz
X-Received: by 2002:a05:620a:a8cb:10b0:949:6ece:8af9 with SMTP id af79cd13be357-94caea37cbfmr278758585a.34.1797342097481;
        Tue, 15 Dec 2026 05:41:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f22707sm118736485a.30.2026.12.15.05.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:41:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Zeyang Zhuang <zyzhuang@link.cuhk.edu.hk>
Subject: [PATCH] libsepol: print node addresses as text in error messages
Date: Tue, 15 Dec 2026 08:41:08 -0500
Message-ID: <20261215134108.247977-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

sepol_node_key_create() stores the address and mask of a node key as raw
4-byte (IPv4) or 16-byte (IPv6) buffers, with no terminating NUL.  The
error paths of sepol_node_exists(), sepol_node_query() and
sepol_node_modify() print those buffers with "%s", so the message shows
garbage and the formatting reads past the end of the heap buffer unless
one of the address bytes happens to be zero.  For example, a node whose
context names an undefined user gives:

  libsepol.sepol_node_modify: could not load node !,/!, (ipv4)

and AddressSanitizer reports a heap-buffer-overflow read in vfprintf().

Add node_key_to_str(), which converts the key's address and mask back to
text with inet_ntop(), and use it in the three error paths.  It cannot
fail: an address it cannot convert is written as "<unknown>", so an
error path never adds an error of its own.

Add a test that loads a node with an undefined user into an empty policy
and checks the message, for IPv4 and IPv6.

Reported-by: Zeyang Zhuang <zyzhuang@link.cuhk.edu.hk>
Link: https://lore.kernel.org/selinux/4C6B6272-E001-4699-A03D-012AFCB43603@link.cuhk.edu.hk/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/node_internal.h   |  8 +++
 libsepol/src/node_record.c     | 29 +++++++++++
 libsepol/src/nodes.c           | 14 ++++--
 libsepol/tests/test-ocontext.c | 89 ++++++++++++++++++++++++++++++++++
 4 files changed, 136 insertions(+), 4 deletions(-)

diff --git a/libsepol/src/node_internal.h b/libsepol/src/node_internal.h
index 6d3c250543ae..f5ddeafbe135 100644
--- a/libsepol/src/node_internal.h
+++ b/libsepol/src/node_internal.h
@@ -3,5 +3,13 @@
 
 #include <sepol/node_record.h>
 #include <sepol/nodes.h>
+#include <arpa/inet.h>
+
+/* Writes the address and mask of key as text into addr_str and mask_str,
+ * each INET6_ADDRSTRLEN bytes long, for use in messages.  Never fails:
+ * an address that cannot be converted is written as "<unknown>". */
+void node_key_to_str(const sepol_node_key_t *key,
+		     char addr_str[INET6_ADDRSTRLEN],
+		     char mask_str[INET6_ADDRSTRLEN]);
 
 #endif
diff --git a/libsepol/src/node_record.c b/libsepol/src/node_record.c
index e487759ec16a..83e9ce40bdb0 100644
--- a/libsepol/src/node_record.c
+++ b/libsepol/src/node_record.c
@@ -249,6 +249,35 @@ err:
 	return STATUS_ERR;
 }
 
+static void node_bytes_to_str(const char *bytes, int proto, char *str)
+{
+	int af;
+
+	switch (proto) {
+	case SEPOL_PROTO_IP4:
+		af = AF_INET;
+		break;
+	case SEPOL_PROTO_IP6:
+		af = AF_INET6;
+		break;
+	default:
+		af = AF_UNSPEC;
+		break;
+	}
+
+	if (af == AF_UNSPEC || !bytes ||
+	    !inet_ntop(af, bytes, str, INET6_ADDRSTRLEN))
+		strcpy(str, "<unknown>");
+}
+
+void node_key_to_str(const sepol_node_key_t *key,
+		     char addr_str[INET6_ADDRSTRLEN],
+		     char mask_str[INET6_ADDRSTRLEN])
+{
+	node_bytes_to_str(key->addr, key->proto, addr_str);
+	node_bytes_to_str(key->mask, key->proto, mask_str);
+}
+
 void sepol_node_key_unpack(const sepol_node_key_t *key, const char **addr,
 			   const char **mask, int *proto)
 {
diff --git a/libsepol/src/nodes.c b/libsepol/src/nodes.c
index 5471d7014321..b48f8e2f2fb3 100644
--- a/libsepol/src/nodes.c
+++ b/libsepol/src/nodes.c
@@ -184,6 +184,7 @@ int sepol_node_exists(sepol_handle_t *handle, const sepol_policydb_t *p,
 
 	int proto;
 	const char *addr, *mask;
+	char addr_str[INET6_ADDRSTRLEN], mask_str[INET6_ADDRSTRLEN];
 	sepol_node_key_unpack(key, &addr, &mask, &proto);
 
 	switch (proto) {
@@ -224,8 +225,9 @@ int sepol_node_exists(sepol_handle_t *handle, const sepol_policydb_t *p,
 	return STATUS_SUCCESS;
 
 err:
-	ERR(handle, "could not check if node %s/%s (%s) exists", addr, mask,
-	    sepol_node_get_proto_str(proto));
+	node_key_to_str(key, addr_str, mask_str);
+	ERR(handle, "could not check if node %s/%s (%s) exists", addr_str,
+	    mask_str, sepol_node_get_proto_str(proto));
 	return STATUS_ERR;
 }
 
@@ -238,6 +240,7 @@ int sepol_node_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 
 	int proto;
 	const char *addr, *mask;
+	char addr_str[INET6_ADDRSTRLEN], mask_str[INET6_ADDRSTRLEN];
 	sepol_node_key_unpack(key, &addr, &mask, &proto);
 
 	switch (proto) {
@@ -283,7 +286,8 @@ int sepol_node_query(sepol_handle_t *handle, const sepol_policydb_t *p,
 	return STATUS_SUCCESS;
 
 err:
-	ERR(handle, "could not query node %s/%s (%s)", addr, mask,
+	node_key_to_str(key, addr_str, mask_str);
+	ERR(handle, "could not query node %s/%s (%s)", addr_str, mask_str,
 	    sepol_node_get_proto_str(proto));
 	return STATUS_ERR;
 }
@@ -297,6 +301,7 @@ int sepol_node_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 
 	int proto;
 	const char *addr, *mask;
+	char addr_str[INET6_ADDRSTRLEN], mask_str[INET6_ADDRSTRLEN];
 
 	sepol_node_key_unpack(key, &addr, &mask, &proto);
 
@@ -324,7 +329,8 @@ int sepol_node_modify(sepol_handle_t *handle, sepol_policydb_t *p,
 	return STATUS_SUCCESS;
 
 err:
-	ERR(handle, "could not load node %s/%s (%s)", addr, mask,
+	node_key_to_str(key, addr_str, mask_str);
+	ERR(handle, "could not load node %s/%s (%s)", addr_str, mask_str,
 	    sepol_node_get_proto_str(proto));
 	if (node != NULL) {
 		context_destroy(&node->context[0]);
diff --git a/libsepol/tests/test-ocontext.c b/libsepol/tests/test-ocontext.c
index e9c58ed60721..e6ec6d7ee169 100644
--- a/libsepol/tests/test-ocontext.c
+++ b/libsepol/tests/test-ocontext.c
@@ -2,7 +2,17 @@
 
 #include "helpers.h"
 
+#include <sepol/context_record.h>
+#include <sepol/debug.h>
+#include <sepol/node_record.h>
+#include <sepol/nodes.h>
+#include <sepol/policydb.h>
+
 #include <arpa/inet.h>
+#include <stdarg.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
 
 extern int mls;
 
@@ -43,6 +53,80 @@ static void test_ocontext_nodecon_order(void)
 	policydb_destroy(&p);
 }
 
+static char *node_msg;
+
+__attribute__((format(printf, 3, 4))) static void
+node_msg_handler(void *varg __attribute__((unused)),
+		 sepol_handle_t *handle __attribute__((unused)),
+		 const char *fmt, ...)
+{
+	va_list ap;
+
+	/* Keep only the last message: the one naming the node. */
+	free(node_msg);
+	node_msg = NULL;
+	va_start(ap, fmt);
+	if (vasprintf(&node_msg, fmt, ap) < 0)
+		node_msg = NULL;
+	va_end(ap);
+}
+
+static void node_modify_bad_context(int proto, const char *addr,
+				    const char *mask, const char *expected)
+{
+	sepol_handle_t *handle;
+	sepol_policydb_t *p = NULL;
+	sepol_node_key_t *key = NULL;
+	sepol_node_t *node = NULL;
+	sepol_context_t *con = NULL;
+
+	handle = sepol_handle_create();
+	CU_ASSERT_PTR_NOT_NULL_FATAL(handle);
+	sepol_msg_set_callback(handle, node_msg_handler, NULL);
+
+	CU_ASSERT_FATAL(sepol_policydb_create(&p) == 0);
+	CU_ASSERT_FATAL(
+		sepol_node_key_create(handle, addr, mask, proto, &key) == 0);
+	CU_ASSERT_FATAL(sepol_node_create(handle, &node) == 0);
+	CU_ASSERT_FATAL(sepol_node_set_addr(handle, node, proto, addr) == 0);
+	CU_ASSERT_FATAL(sepol_node_set_mask(handle, node, proto, mask) == 0);
+	sepol_node_set_proto(node, proto);
+
+	/* An empty policy defines no user, so loading the node fails. */
+	CU_ASSERT_FATAL(sepol_context_create(handle, &con) == 0);
+	CU_ASSERT_FATAL(sepol_context_set_user(handle, con, "nouser_u") == 0);
+	CU_ASSERT_FATAL(sepol_context_set_role(handle, con, "object_r") == 0);
+	CU_ASSERT_FATAL(sepol_context_set_type(handle, con, "node_t") == 0);
+	CU_ASSERT_FATAL(sepol_node_set_con(handle, node, con) == 0);
+
+	CU_ASSERT(sepol_node_modify(handle, p, key, node) < 0);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(node_msg);
+	CU_ASSERT_STRING_EQUAL(node_msg, expected);
+
+	free(node_msg);
+	node_msg = NULL;
+	sepol_context_free(con);
+	sepol_node_free(node);
+	sepol_node_key_free(key);
+	sepol_policydb_free(p);
+	sepol_handle_destroy(handle);
+}
+
+/*
+ * The node key holds the address and mask as raw bytes, without a
+ * terminating NUL.  The error message must print them as text, not
+ * read the raw bytes as a string (and past the end of the buffer).
+ */
+static void test_ocontext_node_modify_error_msg(void)
+{
+	node_modify_bad_context(
+		SEPOL_PROTO_IP4, "10.20.30.40", "255.255.255.255",
+		"could not load node 10.20.30.40/255.255.255.255 (ipv4)");
+	node_modify_bad_context(
+		SEPOL_PROTO_IP6, "2001:db8::1", "ffff:ffff:ffff:ffff::",
+		"could not load node 2001:db8::1/ffff:ffff:ffff:ffff:: (ipv6)");
+}
+
 int ocontext_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "ocontext_nodecon_order",
@@ -50,5 +134,10 @@ int ocontext_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "ocontext_node_modify_error_msg",
+				test_ocontext_node_modify_error_msg)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

