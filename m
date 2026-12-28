Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492055;
	b=W7JRZllTOMb/+3kbwBwa1hLsb4suuCZ6EnPEir1+3B79+gYYh/d4M5cncK2F7cwdFa3u
	 r562pzqJSXqhStrQ1SwOLrcU8LVI6JobtWiD4iQwf3reVXgS6GJPXxDX1CmmP/op9LBCO
	 LDCcXwK9e/Tl14SS8p6JDhWYTlOh7RhfWhkJnBAf3IX8ieSHizp84pOgMCUOYXqQGA9M3
	 QE43Wrz+FgFQM0Ln9oBYefnpVAz7N+0cHJb3KU92PraItkw4U23SeQ86EyJb8gRuxlxyB
	 YnmWYGTPw0tRBstiI4wR+85hlzBprCYDGdsOJZyo28UU5Mo6r7kC/oPwDhoJdcAl3bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zOoFGNuDsxS5diWLwv7BI/iMvxSg9mdXDXgKz/lp7Cg=;
	b=xYduQ2qwx20VCh7fZ09enT5+PR23gJNIFYP3rM3C9d2S8nabIJreX87pdpR3Yk/dRyFk
	 3gKFLGLHT5/Dg4InGyuEbN7xzCjiyhqwg9biL4FdlQKLdLdsZoxJrnIZCoH7Z8NWqHLvA
	 oLgwFRvVtSZH1z9aA/CsIrv/Zu2WrmrDfji3RrHRcHTBdmlK1tbNf8dQxYWtxzrDUP3B9
	 3lgC7eXwXZ9xDb7Fn92gtYG15cUwZyKmD9Bvfu/0N1ZzzjrRfynXiSd2WLnKr1u6UCquN
	 m06bo9iuuqa2aOwzW+b1waSKNGyDyIMidNcuBqTya9dTjUF9tW57X0wbDN7RxMCwJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjtBQYuu;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56627606A68B
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56627606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HjtBQYuu
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-952c36154ceso565312285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492054; x=1799096854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zOoFGNuDsxS5diWLwv7BI/iMvxSg9mdXDXgKz/lp7Cg=;
        b=HjtBQYuuK1ilgFoJk9DeB4/vN2jTGZ2xnTC5efUTgRWlMXnPh7jhP3I9k2//UZ817Y
         NnyINCLYfOCuEux4eFiOTN7fgSrh0hDH3MFjP/9NBvLL9NYoYp1z5p85SjSQUhPR7jMQ
         dfUr5e23oiPjP06EVlxgbH8uTrLBLO+ALfGUDpWzUg6wq9OGzVKntAL3/ui6jc3GsADk
         +DROGkn51qONcYXGgVGlI7A6mBgLcg/YbTB0sSD7Z2fIIVeeDj8KvTvEqpbwHL95zywv
         sxChuhYvly65z9Vl+o+9R9RGakX2IX5rtQ9P8SboaKNKMA1BYCCEfuhpodHjdUnEryvE
         MzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492054; x=1799096854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zOoFGNuDsxS5diWLwv7BI/iMvxSg9mdXDXgKz/lp7Cg=;
        b=hVurHcfqHkkOKwgfYXCMEdHL05tgpX/8MjwrRbOx1aLspemEP8Jd05VAHrXiPG2fuR
         HorYf8JPihqQr9ln4/MZiHnCEt+5ZWYeyfQU4IJoTR+ot4UjI7D1urdcKrKsDfmS2o1J
         QeHoAEqzV7a3pZyhj0cDsHIIm+mosGlG4nqIfvjOrpJYG1A9oJbdNPDtrlDv5SCt65ST
         3qWHISiXojAf+aDOZHO96V0rL1rCIo2kVzIIFKT8qxDUnqmdFzkiViiL8jDIbXDwrjQ2
         BVLt5LxFec9nnmRmumoh47RKAjozXjwd5trHcW4JR8z4U3k3cFgNvewV91E1wd1ueYKN
         xN+Q==
X-Gm-Message-State: AB4q+uG4NGzD1Oaq2FdHiFOwT3PfvnBGmidrqDNr4wmF3ibOK8C7ZuIp
	HeIFzJkCyMKN4aCbrl16Nd+HiJAW7jKU4blnTe77nndu2mqUr3wlhqbJ9BtjElZW
X-Gm-Gg: AZFdTZdylfzy08+7/8D3Iv485dFxgICqLOycCtwjvwzibmPISTQQF6+7IWvGlFJ2wWs
	mRpVOyJKLhbNlAg+8b7nNHgiQD9sPSJjJZXUnca7nTGmPcFd2a78/8lseudf64sT1Ud/cUkNuTE
	rpnRbBtrs+49qywQo6+PQcPxoaCpr5e14cQWaW/AfPranJYkV5seqn3N0+taH99BvcE5HAx/dhx
	rn4LCa3x4D/h1ILboidVboc7PsBuxWALAxh8v6rQU4lz/n61/RmhPAifaKRsmUiOtkODu/Op/ls
	ixH1IIr5oW2kYxHr5Hkp2D0L76moQGMHMxxthlnl1xb+seR8bQpl0IpbbXw35J/ZQHW29Dc1JZ4
	PbCbGWamZrSNpnA4kPyuQVU0FF/DR6Gc+KTSGPvQCsVLSG8Z6CKJMIMV/Yp+GzQOZN2jUrWgofs
	9deZORp6028ko21OHoLHKYNKzw76KJfK44boTyFruFXoLjkxBhILNZPUA2HEsjWfTZnBqx6Xl7b
	HpYv68ckH6G6vFjtcthiH4Kr5rIHb4RLhx3GllvcsTQ8Co/qUXCmv3Y4w+bvAwAt7Xs4GlROD3e
	d6t01bIScqNR3Wf1k5FycaIbM9X5TZsuFkd1y6XZjGYgq090PUkKXAMZwHucvZWZ5PNmgX7RZtG
	7yKa8UW+TzMDnvPkpvkg62oFOvOVJtLaLwV0885PlEa5FWGVHow/bWTdZkEmNYbGuhFn5ymEg5V
	DWv4u8+B/1JMKits2TN69fFu8bPdKLGq5XPZ39LPoSSx7g3QWBePoAgejQsdBlvMxIXGrm
X-Received: by 2002:a05:620a:7107:b0:94b:b2b5:4078 with SMTP id af79cd13be357-95628aacfc4mr4022210985a.4.1798492054072;
        Mon, 28 Dec 2026 13:07:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 041/423] libsepol/cil: do not refuse a policy for the number of its statements
Date: Mon, 28 Dec 2026 15:59:52 -0500
Message-ID: <20261228210648.3758819-41-stephen.smalley.work@gmail.com>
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

Since 3.12, a CIL policy of more than about 524,000 statements does not
compile.  With secilc/test/minimum.cil and a module of 1000 types and
530,000 allow rules:

    $ secilc minimum.cil large.cil
    Exceeded max tree processed nodes (1048576) at large.cil:524266
    Failed to build AST
    Failed to compile cildb: -1

secil2tree -A parse fails in the same way much earlier, after about
131,000 allow rules of one permission each, and leaves an output file
that is cut short, for a policy that secilc compiles.  libsemanage adds
all the modules of a store to one cil_db, so for semodule the count is
that of the whole store.

Commit edab65d399e9 ("libsepol: Cap max depth and processed nodes for
cil_tree_walk()") lets every walk of a tree fail after 2^20 nodes, so
that a few lines of nested macro calls cannot use up the memory
(oss-fuzz issue 471608794).  The count is that of one walk, whichever
it is.  Building the AST visits two nodes of the parse tree for a plain
statement, and writing the parse tree eight for such an allow rule.
These walks add no node to the tree that they go through; how long
they are is set by the policy as it was written.

Take the count out of cil_tree_walk(), which keeps the limit on the
depth, and count where the AST grows.  The resolve passes copy the
statements of a macro for each call, those of a block for each
blockinherit and those of an in statement: count the nodes that each
pass visits.  A deny rule replaces each allow rule that it matches with
several: count the nodes of the AST after each deny rule.  For both,
the limit is 2^20 nodes, as before, or ten times the number of nodes
that the first pass visits, before any call, blockinherit or in is
expanded, if that is more.  cil_check_for_bad_inheritance() has a
bound of the same kind for blockinherit.

The policy above and one of 1,200,000 allow rules compile to the binary
policy that libsepol 3.8.1 writes for them.  What a small policy can
expand to does not change: eight macros of ten calls each, 900 bytes,
are refused after the same 2^20 nodes, now with the message "Exceeded
max AST nodes (1048576)".  A policy that only passes 2^20 nodes when
its deny rules are processed is refused there, with no position in the
message, where the walk that verifies the policy failed before.

Each deny rule now costs one more walk of the AST.  For 200 deny rules
and 200,000 allow rules that is 1.9 s of CPU time for secilc where it
was 1.3 s.

Not changed: a policy that its macros and blocks expand to more than
2^20 nodes, and to more than ten times the nodes that it has as
written, is still refused.  The releases before 3.12 had no limit for
macro calls.

Reference: ANT-2026-KF6JTELU
Fixes: edab65d399e9 ("libsepol: Cap max depth and processed nodes for cil_tree_walk()")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil.c             |   1 +
 libsepol/cil/src/cil_deny.c        |  31 +++++
 libsepol/cil/src/cil_internal.h    |   4 +
 libsepol/cil/src/cil_resolve_ast.c |  21 +++
 libsepol/cil/src/cil_tree.c        |  24 +---
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-ast-size.c | 208 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-ast-size.h |  10 ++
 8 files changed, 283 insertions(+), 18 deletions(-)
 create mode 100644 libsepol/tests/test-cil-ast-size.c
 create mode 100644 libsepol/tests/test-cil-ast-size.h

diff --git a/libsepol/cil/src/cil.c b/libsepol/cil/src/cil.c
index d9a5a8251dad..92a43bdd69a5 100644
--- a/libsepol/cil/src/cil.c
+++ b/libsepol/cil/src/cil.c
@@ -453,6 +453,7 @@ void cil_db_init(struct cil_db **db)
 	(*db)->num_roles = 0;
 	(*db)->num_users = 0;
 	(*db)->num_cats = 0;
+	(*db)->max_ast_nodes = SIZE_MAX;
 	(*db)->val_to_type = NULL;
 	(*db)->val_to_role = NULL;
 	(*db)->val_to_user = NULL;
diff --git a/libsepol/cil/src/cil_deny.c b/libsepol/cil/src/cil_deny.c
index dc0f4ae98ec0..602b4278c210 100644
--- a/libsepol/cil/src/cil_deny.c
+++ b/libsepol/cil/src/cil_deny.c
@@ -1462,6 +1462,23 @@ exit:
 	return rc;
 }
 
+static int __cil_count_nodes(struct cil_tree_node *node, uint32_t *finished,
+			     void *extra_args)
+{
+	size_t *num_nodes = extra_args;
+
+	if (node->flavor == CIL_BLOCK) {
+		struct cil_block *block = node->data;
+		if (block->is_abstract == CIL_TRUE) {
+			*finished = CIL_TREE_SKIP_HEAD;
+		}
+	} else if (node->flavor == CIL_MACRO) {
+		*finished = CIL_TREE_SKIP_HEAD;
+	}
+	(*num_nodes)++;
+	return SEPOL_OK;
+}
+
 static int cil_process_deny_rules(struct cil_db *db,
 				  struct cil_tree_node *start,
 				  struct cil_list *deny_rules)
@@ -1471,11 +1488,25 @@ static int cil_process_deny_rules(struct cil_db *db,
 
 	cil_list_for_each(item, deny_rules) {
 		struct cil_tree_node *deny_node = item->data;
+		size_t num_nodes = 0;
 		rc = cil_process_deny_rule(db, start, deny_node);
 		if (rc != SEPOL_OK) {
 			goto exit;
 		}
 		cil_tree_node_remove(deny_node);
+
+		/* A deny rule may turn each matching allow rule into several */
+		rc = cil_tree_walk(start, __cil_count_nodes, NULL, NULL,
+				   &num_nodes);
+		if (rc != SEPOL_OK) {
+			goto exit;
+		}
+		if (num_nodes > db->max_ast_nodes) {
+			cil_log(CIL_ERR, "Exceeded max AST nodes (%zu)\n",
+				db->max_ast_nodes);
+			rc = SEPOL_ERR;
+			goto exit;
+		}
 	}
 
 exit:
diff --git a/libsepol/cil/src/cil_internal.h b/libsepol/cil/src/cil_internal.h
index cd1f85b4c459..2f3c809deb64 100644
--- a/libsepol/cil/src/cil_internal.h
+++ b/libsepol/cil/src/cil_internal.h
@@ -53,6 +53,9 @@
 	(0x01 << CIL_DEGENERATE_INHERITANCE_DEPTH)
 #define CIL_DEGENERATE_INHERITANCE_GROWTH 10UL
 
+#define CIL_DEGENERATE_AST_MINIMUM (0x01UL << 20)
+#define CIL_DEGENERATE_AST_GROWTH 10UL
+
 enum cil_pass {
 	CIL_PASS_INIT = 0,
 
@@ -322,6 +325,7 @@ struct cil_db {
 	int num_types;
 	int num_roles;
 	int num_users;
+	size_t max_ast_nodes;
 	struct cil_type **val_to_type;
 	struct cil_role **val_to_role;
 	struct cil_user **val_to_user;
diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index beb06b0d70aa..5b3e8d7c0e84 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -51,6 +51,7 @@
 struct cil_args_resolve {
 	struct cil_db *db;
 	enum cil_pass pass;
+	size_t num_nodes;
 	uint32_t *changed;
 	struct cil_list *to_destroy;
 	struct cil_tree_node *block;
@@ -4259,6 +4260,13 @@ static int __cil_resolve_ast_node_helper(struct cil_tree_node *node,
 		goto exit;
 	}
 
+	if (args->num_nodes++ >= args->db->max_ast_nodes) {
+		cil_tree_log(node, CIL_ERR, "Exceeded max AST nodes (%zu)",
+			     args->db->max_ast_nodes);
+		rc = SEPOL_ERR;
+		goto exit;
+	}
+
 	if (block != NULL) {
 		if (node->flavor == CIL_CAT || node->flavor == CIL_SENS) {
 			cil_tree_log(node, CIL_ERR,
@@ -4491,6 +4499,7 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 
 	for (pass = CIL_PASS_TIF; pass < CIL_PASS_NUM; pass++) {
 		extra_args.pass = pass;
+		extra_args.num_nodes = 0;
 		rc = cil_tree_walk(current, __cil_resolve_ast_node_helper,
 				   __cil_resolve_ast_first_child_helper,
 				   __cil_resolve_ast_last_child_helper,
@@ -4501,6 +4510,18 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 			goto exit;
 		}
 
+		if (pass == CIL_PASS_TIF) {
+			/* No blockinherit, call or in has been expanded at
+			 * this point, so the count reflects the source as
+			 * written. Later growth is bounded relative to it.
+			 */
+			db->max_ast_nodes = extra_args.num_nodes *
+					    CIL_DEGENERATE_AST_GROWTH;
+			if (db->max_ast_nodes < CIL_DEGENERATE_AST_MINIMUM) {
+				db->max_ast_nodes = CIL_DEGENERATE_AST_MINIMUM;
+			}
+		}
+
 		if (pass == CIL_PASS_IN_BEFORE) {
 			rc = cil_resolve_in_list(extra_args.in_list_before, db);
 			if (rc != SEPOL_OK) {
diff --git a/libsepol/cil/src/cil_tree.c b/libsepol/cil/src/cil_tree.c
index 17f19256fa51..e35699151551 100644
--- a/libsepol/cil/src/cil_tree.c
+++ b/libsepol/cil/src/cil_tree.c
@@ -42,7 +42,6 @@
 #include "cil_strpool.h"
 
 #define MAX_DEPTH (256)
-#define MAX_NODES (1U << 20)
 
 struct cil_tree_node *cil_tree_get_next_path(struct cil_tree_node *node,
 					     char **info_kind,
@@ -320,7 +319,7 @@ static int cil_tree_walk_helper(
 			    void *extra_args),
 	int (*first_child)(struct cil_tree_node *node, void *extra_args),
 	int (*last_child)(struct cil_tree_node *node, void *extra_args),
-	void *extra_args, unsigned depth, unsigned *processed);
+	void *extra_args, unsigned depth);
 
 static int cil_tree_walk_core(
 	struct cil_tree_node *node,
@@ -328,27 +327,19 @@ static int cil_tree_walk_core(
 			    void *extra_args),
 	int (*first_child)(struct cil_tree_node *node, void *extra_args),
 	int (*last_child)(struct cil_tree_node *node, void *extra_args),
-	void *extra_args, unsigned depth, unsigned *processed)
+	void *extra_args, unsigned depth)
 {
 	int rc = SEPOL_ERR;
 
 	while (node) {
 		uint32_t finished = CIL_TREE_SKIP_NOTHING;
 
-		if (*processed >= MAX_NODES) {
-			cil_tree_log(node, CIL_ERR,
-				     "Exceeded max tree processed nodes (%u)",
-				     MAX_NODES);
-			return SEPOL_ERR;
-		}
-
 		if (process_node != NULL) {
 			rc = (*process_node)(node, &finished, extra_args);
 			if (rc != SEPOL_OK) {
 				cil_tree_log(node, CIL_INFO, "Problem");
 				return rc;
 			}
-			(*processed)++;
 		}
 
 		if (finished & CIL_TREE_SKIP_NEXT) {
@@ -358,8 +349,7 @@ static int cil_tree_walk_core(
 		if (node->cl_head != NULL && !(finished & CIL_TREE_SKIP_HEAD)) {
 			rc = cil_tree_walk_helper(node, process_node,
 						  first_child, last_child,
-						  extra_args, depth + 1,
-						  processed);
+						  extra_args, depth + 1);
 			if (rc != SEPOL_OK) {
 				return rc;
 			}
@@ -377,7 +367,7 @@ static int cil_tree_walk_helper(
 			    void *extra_args),
 	int (*first_child)(struct cil_tree_node *node, void *extra_args),
 	int (*last_child)(struct cil_tree_node *node, void *extra_args),
-	void *extra_args, unsigned depth, unsigned *processed)
+	void *extra_args, unsigned depth)
 {
 	int rc = SEPOL_ERR;
 
@@ -400,7 +390,7 @@ static int cil_tree_walk_helper(
 	}
 
 	rc = cil_tree_walk_core(node->cl_head, process_node, first_child,
-				last_child, extra_args, depth, processed);
+				last_child, extra_args, depth);
 	if (rc != SEPOL_OK) {
 		return rc;
 	}
@@ -425,8 +415,6 @@ int cil_tree_walk(struct cil_tree_node *node,
 				    void *extra_args),
 		  void *extra_args)
 {
-	unsigned processed = 0;
-
 	return cil_tree_walk_helper(node, process_node, first_child, last_child,
-				    extra_args, 0, &processed);
+				    extra_args, 0);
 }
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index c996c472ef84..1a7753976497 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -33,6 +33,7 @@
 #include "test-ocontext.h"
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
+#include "test-cil-ast-size.h"
 #include "test-permissive.h"
 #include "test-mls-cats.h"
 
@@ -92,6 +93,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
+	DECLARE_SUITE(cil_ast_size);
 	DECLARE_SUITE(permissive);
 	DECLARE_SUITE(mls_cats);
 
diff --git a/libsepol/tests/test-cil-ast-size.c b/libsepol/tests/test-cil-ast-size.c
new file mode 100644
index 000000000000..f65b42cb3794
--- /dev/null
+++ b/libsepol/tests/test-cil-ast-size.c
@@ -0,0 +1,208 @@
+#include "test-cil-ast-size.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <stdlib.h>
+
+extern int mls;
+
+static const char base_policy[] = "(class file (read write))\n"
+				  "(classorder (file))\n"
+				  "(sid kernel)\n"
+				  "(sidorder (kernel))\n"
+				  "(category c0)\n"
+				  "(categoryorder (c0))\n"
+				  "(sensitivity s0)\n"
+				  "(sensitivityorder (s0))\n"
+				  "(user u)\n"
+				  "(role r)\n"
+				  "(userrole u r)\n"
+				  "(userlevel u (s0))\n"
+				  "(userrange u ((s0) (s0)))\n"
+				  "(type a)\n"
+				  "(type b)\n"
+				  "(typeattribute ab)\n"
+				  "(typeattributeset ab (a b))\n"
+				  "(roletype r a)\n"
+				  "(sidcontext kernel (u r a ((s0) (s0))))\n"
+				  "(allow a self (file (read)))\n";
+
+/* Set while a test compiles a policy that is expected to be rejected. */
+static int expect_error;
+
+static void log_handler(int lvl __attribute__((unused)), const char *msg)
+{
+	if (!expect_error)
+		fprintf(stderr, "%s", msg);
+}
+
+int cil_ast_size_test_init(void)
+{
+	cil_set_log_handler(log_handler);
+	return 0;
+}
+
+int cil_ast_size_test_cleanup(void)
+{
+	return 0;
+}
+
+static void put_repeated(FILE *f, const char *text, unsigned int count)
+{
+	while (count--)
+		fputs(text, f);
+}
+
+/* Write a macro whose body is one statement, repeated. */
+static void put_macro(FILE *f, const char *name, const char *statement,
+		      unsigned int count)
+{
+	fprintf(f, "(macro %s ()", name);
+	put_repeated(f, statement, count);
+	fputs(")\n", f);
+}
+
+/*
+ * Start a policy with macros that expand to much more than their source. A
+ * call of m4 adds 111111 nodes to the AST: itself, 11110 calls of m3 to m0
+ * and 100000 statements that no deny rule touches. A call of n1 adds 10101
+ * nodes, 10000 of which are allow rules.
+ */
+static FILE *start_policy(char **text, size_t *len)
+{
+	FILE *f = open_memstream(text, len);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(f);
+	fputs(base_policy, f);
+	put_macro(f, "m0", " (typepermissive a)", 10);
+	put_macro(f, "m1", " (call m0)", 10);
+	put_macro(f, "m2", " (call m1)", 10);
+	put_macro(f, "m3", " (call m2)", 10);
+	put_macro(f, "m4", " (call m3)", 10);
+	put_macro(f, "n0", " (allow ab ab (file (read write)))", 100);
+	put_macro(f, "n1", " (call n0)", 100);
+	return f;
+}
+
+static cil_db_t *finish_policy(FILE *f, char **text, size_t *len)
+{
+	cil_db_t *db = NULL;
+
+	CU_ASSERT_FATAL(fclose(f) == 0);
+	cil_db_init(&db);
+	cil_set_mls(db, mls);
+	CU_ASSERT_FATAL(cil_add_file(db, "test.cil", *text, *len) == SEPOL_OK);
+	free(*text);
+	return db;
+}
+
+/*
+ * The amount of source alone must never get a policy rejected. Here the
+ * parse tree, the part of it that is walked to build the AST, and the AST
+ * once the called statements are copied in all have more than 2^20 nodes.
+ */
+static void test_cil_ast_size_large(void)
+{
+	sepol_policydb_t *pdb = NULL;
+	cil_db_t *db;
+	char *text;
+	size_t len;
+	FILE *f;
+
+	f = start_policy(&text, &len);
+	fputs("(macro m () (typepermissive a) (typepermissive b))\n", f);
+	put_repeated(f, "(call m)\n", 530000);
+	db = finish_policy(f, &text, &len);
+
+	f = fopen("/dev/null", "w");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(f);
+	CU_ASSERT(cil_write_parse_ast(f, db) == SEPOL_OK);
+	fclose(f);
+
+	CU_ASSERT_FATAL(cil_compile(db) == SEPOL_OK);
+	CU_ASSERT_FATAL(cil_build_policydb(db, &pdb) == SEPOL_OK);
+
+	sepol_policydb_free(pdb);
+	cil_db_destroy(&db);
+}
+
+/*
+ * Compile a policy of a few lines that calls m4 and n1 as often as given
+ * and optionally has a deny rule, which turns each of the allow rules from
+ * n1 into three.
+ */
+static int compile_calls(unsigned int m4_calls, unsigned int n1_calls,
+			 int with_deny)
+{
+	cil_db_t *db;
+	char *text;
+	size_t len;
+	FILE *f;
+	int rc;
+
+	f = start_policy(&text, &len);
+	put_repeated(f, "(call m4)", m4_calls);
+	put_repeated(f, "(call n1)", n1_calls);
+	if (with_deny)
+		fputs("(deny a a (file (read)))", f);
+	db = finish_policy(f, &text, &len);
+
+	rc = cil_compile(db);
+
+	cil_db_destroy(&db);
+	return rc;
+}
+
+static void check_rejected(unsigned int m4_calls, unsigned int n1_calls,
+			   int with_deny)
+{
+	int rc;
+
+	expect_error = 1;
+	rc = compile_calls(m4_calls, n1_calls, with_deny);
+	expect_error = 0;
+
+	CU_ASSERT_NOT_EQUAL(rc, SEPOL_OK);
+}
+
+/* A small source that expands to more than 2^20 nodes must be rejected. */
+static void test_cil_ast_size_calls(void)
+{
+	/* 111111 and 1111110 nodes from the calls */
+	CU_ASSERT_EQUAL(compile_calls(1, 0, 0), SEPOL_OK);
+	check_rejected(10, 0, 0);
+}
+
+/*
+ * So must one that stays below 2^20 nodes when it is resolved and only gets
+ * larger when the deny rule is processed.
+ */
+static void test_cil_ast_size_deny(void)
+{
+	CU_ASSERT_EQUAL(compile_calls(1, 1, 1), SEPOL_OK);
+	/* 959595 nodes from the calls, 1099595 after the deny rule */
+	CU_ASSERT_EQUAL(compile_calls(8, 7, 0), SEPOL_OK);
+	check_rejected(8, 7, 1);
+}
+
+int cil_ast_size_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "cil_ast_size_large", test_cil_ast_size_large)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_ast_size_calls", test_cil_ast_size_calls)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_ast_size_deny", test_cil_ast_size_deny)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-ast-size.h b/libsepol/tests/test-cil-ast-size.h
new file mode 100644
index 000000000000..ed5057fab72c
--- /dev/null
+++ b/libsepol/tests/test-cil-ast-size.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_AST_SIZE_H__
+#define TEST_CIL_AST_SIZE_H__
+
+#include <CUnit/Basic.h>
+
+int cil_ast_size_test_init(void);
+int cil_ast_size_test_cleanup(void);
+int cil_ast_size_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

