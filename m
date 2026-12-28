Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492167;
	b=cCJ4SQpeLba7lLb8dktI6IT0f+YkteDCeODf+zh/tN0ygvQ2V+Mofi5W0FG5cnkLW5Mm
	 p65bWtuGVFL59eqIairr4i8721J8qDQQLRgFum3oA3QWHfP7pNU2MvcOTMOfdf5tJnIWd
	 oahRE4W1fc3GqvzWA9/otojkDkwdCK2INHBi29pz4vGfnqy04Ejjf9jnNC/mPt9vQLyYw
	 sTZWoVEj1wgLjIyFmaKL5GtMbykqyCqzVTvxcw/bIFICNeBWJt4QiVHOEza361wj1n8we
	 o9Nt+xmLED9VswFtWp8GA1byhbUW3HLzrzNV6TPoDbvAtxwMZJkkhtaPDM6O0XBFp2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eELbudJSKzP+a6Rc2db6QK97H+pXKP/S2Euz/bSemm8=;
	b=uQxRouJ90mD7p+Q8FbVvJr7s05L6xfOhp/z1dVo6Uj3tVRIJLM+p3gd5WJrBgEYZ7B/S
	 JWwpTJjBMOBuoo1p+THXBDlB8+oKQW0GaS2ua6VO+wTpcIv04wBFz6b9XdfzOmSr0+zwm
	 Y2ZG/NCn9vwjxoY9GKm7+JrlKbcCRXhLm+LMG8d6q91YXtww6KgdsMlZQhyVt0cRLqMVh
	 aF+cIcNYQVbsgJqwFuaA/nOxZckr8D1Pr41ufzN802RKqJMfPCEXjc3rz/bYutakaog5u
	 yprKMwlPdWcnxE97QM5gFZDUKBj1PAOtNFrzesnQ+cCxlqCFxa7PJzMQHxPZT0nhMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNq0PCrz;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEE8606A695
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEE8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VNq0PCrz
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-952968a0784so615005385a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492165; x=1799096965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eELbudJSKzP+a6Rc2db6QK97H+pXKP/S2Euz/bSemm8=;
        b=VNq0PCrzngZ3axW9vZV1lKLSP5GqNxknq8X6PFTNRt7+fcuQmvGX9HL+Kr9aNyXTXc
         PMJAqweKLdNhuObogV6IP2BaIMpcfhwZ7TZgvns9FJzeCdeTi99i7iiPCoBv9V2UcoBc
         aQGyFSsfqpRL9FvEZGZuSYdgLWIAgrwkQU9Z4fAs40C+WUa9B5P6SRHHJs5kDuWp5gWa
         nbJBZKio03h1O5j1UEiU3Wl5OSrDFKZ1kJ2W72P3AX5v6JJuMtwn1+QFXmBdcfM0JDuL
         75FYFnGkIdCdV1ic4U0nVwb2596yaeKcON+S8uyZ4rIQUnxFCxYwCxQLodtnl2Tfvz4s
         y+5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492165; x=1799096965;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eELbudJSKzP+a6Rc2db6QK97H+pXKP/S2Euz/bSemm8=;
        b=h/5oJRtKAiobSSWO+jtn01y9o+yqJf1ixDlHgd/tbK3e7IaOuAD1P+I+/azY8aFbjr
         KRI9/0NhdqabrPnq0E7BCu86k8WakVHBkLVRnqvThYexNvgtMaREBxzlCe2s8lbk8HdZ
         jwybZoIzdUXpgPqDEvgBSwMCiHAZKor4Wcp+bbsRQ+X9qoZRR+CXKGElCwrmBz20eb/K
         HQDgsHY9Arc0Jc+u5D3AwiiEaXpom94jjW+/Dsa/zRoIKOGSqJ/Xc7cqv1qwZz0NZOC5
         sUTxpSUBSlk5MfQkh5aor2SblBIlGBsoCcq/ZvsRay5N2YZc/fhHfWpeDJTLRElBkUyW
         DbJw==
X-Gm-Message-State: AB4q+uHOhET8xl9YohPzMmqroDtmWda45lqgqhrRyTETtTR5oVYKVYFq
	xys1s9txUPEylj2jekTKsJge8u2euEPHksL36zEMMMw0s0O7yKgpp9FLMSYbvG7m
X-Gm-Gg: AZFdTZfLk7GEsObv5aX7xq7BEdvdWEq8Nn22g2u1W2aQ9Et741VpydVAsXjNXr2qOW2
	S+DkHdqnL6YO+QG7uIw6KM6wY2ASn+zD2qnQV3KFyvwjE4c8wiYaCpPszCp5E6cr+rYi1K6a29z
	w4Bf+xvtxhqT09iLIrWFb9Vg5hZP+2I8adDPtNXyVLWr9L5P8ug9Xjga8wI3UPqwdQ0pTiE1pcc
	9wvT1eC9MaPlNgA/gM/IQp0s4i7wkxm+gYowmfBL5ko703UhPn1pcNIcIgZwEHOcde6ccJHVzdp
	l1aZvPNtK9maM/+TWTTo3XEj3zAv2q1oNRwiwL95cU9drJeM9KYZvM8r0Ez+XyJup6yXTYlEhSR
	FbHo3CEcMJKqqGO3QVdU4Ad/qvDxHf4rcqM2g0UWiGSCUZpZvBUlWVpxALHIDv5N8rU0M6o44GC
	v0n7y903rtc6PycZwvbSyLckPZNtx16Cv850v/gUec8xjYn0msfC6xipKbev0QWB4OkOajSsmjO
	XXAKRx0DfA0xWIHqn0eiAuo/DKaai795U4szEpQ/gK2WbZHZHchlhjrGha/ZNNUOuuyJtkqlZrY
	H8nI02syyO0UWyuNuF8CXIGYdipB5pXzfu/lldt3nuVXPsFy9oXaPu77J6A82OdlOvLYwyXDXGJ
	JUBvYSP+6ayvp4+MdywX1EgvyDr6Oy2Z4JzIGp0NMTjGmB95dz4mtZp7lGCbpKh363lDSsInSO5
	f52EdYxayqh4gCM3nNNZgAr8c6LOq8X0kt6sWx96wYjWz+URpZSSGuPcBBrldD41FrNNCh
X-Received: by 2002:a05:620a:2946:b0:94b:37b:1b63 with SMTP id af79cd13be357-9562c2ecae1mr3664113585a.15.1798492165352;
        Mon, 28 Dec 2026 13:09:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 228/423] libsepol/cil: look up the tunables of a tunableif in an in-statement in its container
Date: Mon, 28 Dec 2026 16:02:59 -0500
Message-ID: <20261228210648.3758819-228-stephen.smalley.work@gmail.com>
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

A tunableif in an in-statement is resolved before the statements of
the in-statement are put into their container, and the name of its
tunable is looked up from the place where the in-statement is written.
A tunable of that name in the container is not found:

    (tunable hardened false)
    (block app
        (tunable hardened true)
        (type t))
    (in app
        (tunableif hardened
            (true (allow t data_t (file (read))))
            (false (allow t data_t (file (read write))))))

gives app.t read and write, where the same tunableif written in the
block gives it read, and so does secilc -P, which keeps the tunables
as booleans and resolves them after the statements are in the block.
All the other names in an in-statement are looked up in the container.

Resolve the tunableifs of an in-statement when its container is known,
with the container as the place to start from.  This changes the
policy that is built from an in-statement with a tunableif whose
tunable is declared both in the container and outside of it; the
documentation says which one is used.

Not changed: a tunableif in a macro that is called in a block, or in a
block that is inherited.

Reference: ANT-2026-P821QOD0
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c            |  75 ++++++++++-
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-cil-resolve/in-tunableif.cil         |  91 +++++++++++++
 libsepol/tests/test-cil-resolve.c             | 120 ++++++++++++++++++
 libsepol/tests/test-cil-resolve.h             |  10 ++
 secilc/docs/cil_container_statements.md       |   2 +
 6 files changed, 296 insertions(+), 4 deletions(-)
 create mode 100644 libsepol/tests/policies/test-cil-resolve/in-tunableif.cil
 create mode 100644 libsepol/tests/test-cil-resolve.c
 create mode 100644 libsepol/tests/test-cil-resolve.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 63047ce8e96a..6fc94dab3986 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -2669,8 +2669,13 @@ exit:
 	return rc;
 }
 
-static int cil_resolve_in_list(struct cil_list *in_list, struct cil_db *db)
+static int cil_resolve_in_tunifs(struct cil_tree_node *in_node,
+				 struct cil_args_resolve *args);
+
+static int cil_resolve_in_list(struct cil_list *in_list,
+			       struct cil_args_resolve *args)
 {
+	struct cil_db *db = args->db;
 	struct cil_list_item *curr = NULL;
 	struct cil_tree_node *node = NULL;
 	struct cil_tree_node *last_failed_node = NULL;
@@ -2698,6 +2703,14 @@ static int cil_resolve_in_list(struct cil_list *in_list, struct cil_db *db)
 				unresolved++;
 				last_failed_node = node;
 			} else {
+				/* The container is needed to resolve the names
+				 * in the tunableifs of the in-statement */
+				in->block = (struct cil_block *)block_datum;
+				rc = cil_resolve_in_tunifs(node, args);
+				if (rc != SEPOL_OK) {
+					goto exit;
+				}
+
 				rc = cil_resolve_in(node, db);
 				if (rc != SEPOL_OK) {
 					goto exit;
@@ -4436,6 +4449,14 @@ static int __cil_resolve_ast_node_helper(struct cil_tree_node *node,
 		goto exit;
 	}
 
+	if (node->flavor == CIL_IN && pass == CIL_PASS_TIF) {
+		/* The tunableifs in an in-statement are resolved in the
+		 * namespace of its container by cil_resolve_in_tunifs() */
+		*finished = CIL_TREE_SKIP_HEAD;
+		rc = SEPOL_OK;
+		goto exit;
+	}
+
 	rc = __cil_resolve_ast_node(node, args);
 	if (rc == SEPOL_ENOENT) {
 		if (optional == NULL) {
@@ -4546,6 +4567,43 @@ exit:
 	return rc;
 }
 
+/* Resolve the tunableifs in an in-statement. This is what CIL_PASS_TIF does
+ * for the rest of the AST, but here it has to wait until the container is
+ * known, so that the tunables are looked up in the namespace of the container
+ * like all the other names in the statements being inserted.
+ */
+static int cil_resolve_in_tunifs(struct cil_tree_node *in_node,
+				 struct cil_args_resolve *args)
+{
+	enum cil_pass pass = args->pass;
+	struct cil_tree_node *block = args->block;
+	struct cil_list_item *item;
+	int rc = SEPOL_ERR;
+
+	args->pass = CIL_PASS_TIF;
+	rc = cil_tree_walk(in_node, __cil_resolve_ast_node_helper,
+			   __cil_resolve_ast_first_child_helper,
+			   __cil_resolve_ast_last_child_helper, args);
+	args->pass = pass;
+	args->block = block;
+	if (rc != SEPOL_OK) {
+		return rc;
+	}
+
+	if (*(args->changed)) {
+		/* Empty the disabled optionals before they are copied. Nothing
+		 * has to be reset, because this is before CIL_PASS_CALL1. */
+		cil_list_for_each(item, args->to_destroy) {
+			cil_tree_children_destroy(item->data);
+		}
+		cil_list_destroy(&args->to_destroy, CIL_FALSE);
+		cil_list_init(&args->to_destroy, CIL_NODE);
+		*(args->changed) = CIL_FALSE;
+	}
+
+	return SEPOL_OK;
+}
+
 int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 {
 	int rc = SEPOL_ERR;
@@ -4612,13 +4670,15 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 		}
 
 		if (pass == CIL_PASS_IN_BEFORE) {
-			rc = cil_resolve_in_list(extra_args.in_list_before, db);
+			rc = cil_resolve_in_list(extra_args.in_list_before,
+						 &extra_args);
 			if (rc != SEPOL_OK) {
 				goto exit;
 			}
 			cil_list_destroy(&extra_args.in_list_before, CIL_FALSE);
 		} else if (pass == CIL_PASS_IN_AFTER) {
-			rc = cil_resolve_in_list(extra_args.in_list_after, db);
+			rc = cil_resolve_in_list(extra_args.in_list_after,
+						 &extra_args);
 			if (rc != SEPOL_OK) {
 				goto exit;
 			}
@@ -4881,8 +4941,15 @@ static int __cil_resolve_name_with_parents(struct cil_tree_node *node,
 				}
 			}
 		} break;
-		case CIL_IN:
+		case CIL_IN: {
 			/* In block symtabs only exist before resolving the AST */
+			struct cil_in *in = node->data;
+			if (in->block != NULL) {
+				/* Continue search in the container */
+				node = NODE(in->block);
+				continue;
+			}
+		} break;
 		case CIL_CONDBLOCK:
 			/* Cond block symtabs only exist before resolving the AST */
 		default:
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 75cdd95a2da4..621e28343487 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -29,6 +29,7 @@
 #include "test-cil-fsuse.h"
 #include "test-cil-filecon.h"
 #include "test-cil-userlevel.h"
+#include "test-cil-resolve.h"
 #include "test-bounds.h"
 #include "test-cil-ibpkeycon.h"
 #include "test-cil-netifcon.h"
@@ -138,6 +139,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(cil_fsuse);
 	DECLARE_SUITE(cil_filecon);
 	DECLARE_SUITE(cil_userlevel);
+	DECLARE_SUITE(cil_resolve);
 	DECLARE_SUITE(bounds);
 	DECLARE_SUITE(cil_ibpkeycon);
 	DECLARE_SUITE(cil_netifcon);
diff --git a/libsepol/tests/policies/test-cil-resolve/in-tunableif.cil b/libsepol/tests/policies/test-cil-resolve/in-tunableif.cil
new file mode 100644
index 000000000000..138ac0589fdb
--- /dev/null
+++ b/libsepol/tests/policies/test-cil-resolve/in-tunableif.cil
@@ -0,0 +1,91 @@
+;; A tunableif in an in-statement has to look up its tunables in the namespace
+;; of the container of the in-statement, like the same tunableif written in the
+;; container and like all the other names in the in-statement.
+;;
+;; Each type below gets (file (read)) on data_t if its tunableif uses the
+;; expected tunable and (file (read write)) if it uses another one.
+
+(class file (read write))
+(classorder (file))
+(sid kernel)
+(sidorder (kernel))
+(category c0)
+(categoryorder (c0))
+(sensitivity s0)
+(sensitivityorder (s0))
+(sensitivitycategory s0 (c0))
+(user u)
+(role r)
+(userrole u r)
+(userlevel u (s0))
+(userrange u ((s0) (s0)))
+(type kernel_t)
+(roletype r kernel_t)
+(sidcontext kernel (u r kernel_t ((s0) (s0))))
+(type data_t)
+(allow kernel_t data_t (file (read)))
+
+(tunable hardened false)
+(tunable global true)
+
+(block app
+	(tunable hardened true)
+	(type inplace_t)
+	(type before_t)
+	(type after_t)
+	(type optional_t)
+	(type global_t)
+	(type other_t)
+	(type kept_t)
+
+	(block sub
+		(type nested_t))
+
+	(tunableif hardened
+		(true (allow inplace_t data_t (file (read))))
+		(false (allow inplace_t data_t (file (read write))))))
+
+(in app
+	(tunableif hardened
+		(true (allow before_t data_t (file (read))))
+		(false (allow before_t data_t (file (read write))))))
+
+(in after app
+	(tunableif hardened
+		(true (allow after_t data_t (file (read))))
+		(false (allow after_t data_t (file (read write))))))
+
+(in app
+	(optional in_optional
+		(tunableif hardened
+			(true (allow optional_t data_t (file (read))))
+			(false (allow optional_t data_t (file (read write)))))))
+
+;; The tunable is declared in the parent of the container.
+(in app.sub
+	(tunableif hardened
+		(true (allow nested_t data_t (file (read))))
+		(false (allow nested_t data_t (file (read write))))))
+
+;; The tunable is only declared in the global namespace.
+(in app
+	(tunableif global
+		(true (allow global_t data_t (file (read))))
+		(false (allow global_t data_t (file (read write))))))
+
+;; The tunables of the block that the in-statement is written in are not used.
+(block other
+	(tunable global false)
+
+	(in .app
+		(tunableif global
+			(true (allow other_t data_t (file (read))))
+			(false (allow other_t data_t (file (read write)))))))
+
+;; An unknown tunable only disables the optional that it is used in.
+(in app
+	(optional in_disabled
+		(type disabled_t)
+		(tunableif unknown
+			(true (allow disabled_t data_t (file (read))))))
+	(allow kept_t data_t (file (read))))
diff --git a/libsepol/tests/test-cil-resolve.c b/libsepol/tests/test-cil-resolve.c
new file mode 100644
index 000000000000..cea9308f5184
--- /dev/null
+++ b/libsepol/tests/test-cil-resolve.c
@@ -0,0 +1,120 @@
+#include "test-cil-resolve.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+
+extern int mls;
+
+int cil_resolve_test_init(void)
+{
+	return 0;
+}
+
+int cil_resolve_test_cleanup(void)
+{
+	return 0;
+}
+
+static sepol_policydb_t *test_compile_cil(const char *filename)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db = NULL;
+	char *data = NULL;
+	size_t size = 0;
+	FILE *in, *mem;
+	int c, rc;
+
+	in = fopen(filename, "r");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(in);
+	mem = open_memstream(&data, &size);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(mem);
+	while ((c = fgetc(in)) != EOF)
+		fputc(c, mem);
+	fclose(in);
+	CU_ASSERT_FATAL(fclose(mem) == 0);
+
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	rc = cil_add_file(db, filename, data, size);
+	if (rc == SEPOL_OK)
+		rc = cil_compile(db);
+	if (rc == SEPOL_OK)
+		rc = cil_build_policydb(db, &pdb);
+	cil_db_destroy(&db);
+	free(data);
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+	return pdb;
+}
+
+/* The permissions that source is allowed on files of type data_t. */
+static uint32_t test_data_file_perms(policydb_t *p, const char *source)
+{
+	type_datum_t *stype = hashtab_search(p->p_types.table, source);
+	type_datum_t *ttype = hashtab_search(p->p_types.table, "data_t");
+	class_datum_t *cladatum = hashtab_search(p->p_classes.table, "file");
+	avtab_key_t key;
+	avtab_datum_t *avdatum;
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(stype);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(ttype);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cladatum);
+
+	key.source_type = stype->s.value;
+	key.target_type = ttype->s.value;
+	key.target_class = cladatum->s.value;
+	key.specified = AVTAB_ALLOWED;
+	avdatum = avtab_search(&p->te_avtab, &key);
+
+	return avdatum ? avdatum->data : 0;
+}
+
+/*
+ * A tunableif in an in-statement uses the tunables that the same tunableif
+ * written in the container of the in-statement uses. In the policy, each type
+ * is allowed to read files of type data_t if that is the case, and also to
+ * write them if another tunable was used.
+ */
+static void test_cil_resolve_in_tunableif(void)
+{
+	sepol_policydb_t *pdb;
+	policydb_t *p;
+	class_datum_t *cladatum;
+	perm_datum_t *perdatum;
+	uint32_t read_perm;
+
+	pdb = test_compile_cil("policies/test-cil-resolve/in-tunableif.cil");
+	p = &pdb->p;
+
+	cladatum = hashtab_search(p->p_classes.table, "file");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cladatum);
+	perdatum = hashtab_search(cladatum->permissions.table, "read");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(perdatum);
+	read_perm = UINT32_C(1) << (perdatum->s.value - 1);
+
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.inplace_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.before_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.after_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.optional_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.sub.nested_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.global_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.other_t"), read_perm);
+	CU_ASSERT_EQUAL(test_data_file_perms(p, "app.kept_t"), read_perm);
+	CU_ASSERT_PTR_NULL(hashtab_search(p->p_types.table, "app.disabled_t"));
+
+	sepol_policydb_free(pdb);
+}
+
+int cil_resolve_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "cil_resolve_in_tunableif",
+				test_cil_resolve_in_tunableif)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-resolve.h b/libsepol/tests/test-cil-resolve.h
new file mode 100644
index 000000000000..644a702368f9
--- /dev/null
+++ b/libsepol/tests/test-cil-resolve.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_RESOLVE_H__
+#define TEST_CIL_RESOLVE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_resolve_test_init(void);
+int cil_resolve_test_cleanup(void);
+int cil_resolve_add_tests(CU_pSuite suite);
+
+#endif
diff --git a/secilc/docs/cil_container_statements.md b/secilc/docs/cil_container_statements.md
index ff789027f286..54a11bd4d414 100644
--- a/secilc/docs/cil_container_statements.md
+++ b/secilc/docs/cil_container_statements.md
@@ -288,6 +288,8 @@ Not allowed in [`macro`](cil_call_macro_statements.md#macro), [`booleanif`](cil_
 
 [`tunable`](cil_conditional_statements.md#tunable) and [`in`](cil_container_statements.md#in) statements are not allowed in [`in`](cil_container_statements.md#in) blocks.
 
+[`tunableif`](cil_conditional_statements.md#tunableif) statements in an [`in`](cil_container_statements.md#in) block are resolved when the [`in`](cil_container_statements.md#in) block is inserted into its container. Their tunables are looked up in the namespace of the container, like all the other names in an [`in`](cil_container_statements.md#in) block.
+
 **Statement definition:**
 
 ```secil
-- 
2.56.1

