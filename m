Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492100;
	b=gCK9W1bjQ/6R+swFxOhChRmc/6C5S4alvT28mW2HMoyBUhcrf0bh7ZvdCqkzgHSCaukx
	 1PPk0duOvllhfHEbec8Uw0kBpRMVdRCQMk/LqOq3Gl68Bfmghp/dH3GJOnjceiAqFEmh/
	 Ga3Pd58kMBiCtPXV7PtWlhlWB/aFnHtkFcIdFgNEwzj2wNhehwoJ9P3qMOx6ohwOKw1wF
	 8XMk0GhDRzRyhGCKWK+9BLjhTgjmZpwkHaEB1TtCNv5kDf48OUiSPfEWXwy5ZfBhpFnD+
	 M0Nk7p2C26gDyosw/eWER1lc/ySrEAN+pfIu/PaDJwFlP6eV6Dw+jsNAiKqtYhfcQ1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQ58m4TFRSSPr4qd0GkvHB9sQTSQbVY36ZGZnGCsHag=;
	b=W5Ox3JjM6spFh0/T7b2Tb+oA8ra7O1Jxc1MAPDjpyuF3GHjX3Zx3QHSbMIopcDcF0PsY
	 12a6qiZm3ySFNDX/pwjoPQK9JyJzkWV4FVPWMSWqr6JcuUwnvEl5IzYzNF8J4gGFwaqY8
	 kkZ5wlPNv0BeqHWw1u1O4R4Yw0Uw2CDCRUL8y1btdEZidA1cCjK1h+QDN/rSXkq4ntJEg
	 ZdzznMSXb/uV89wqNZav8KJtfUuF73WJQnGwh2C5Iwz6PgUjOTcYIqgIeo2CvtY7yT7No
	 nYUv0n3dX2IJwVLIkTfJbr3m5XtwqhuIL+MrPwYdyf8rq6Y+1V8qOwnyU+F/I00V9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLRf6tWZ;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41BF5606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41BF5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLRf6tWZ
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b098d8ce5so448388585a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492098; x=1799096898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQ58m4TFRSSPr4qd0GkvHB9sQTSQbVY36ZGZnGCsHag=;
        b=ZLRf6tWZsT8gGw8tRaSZEDj9PipP+XTWSn5/Znf4A8ST+hcqjvT9HsVWVMasmVIy6U
         /kf3+VoF8P3JROHRg2ScrnPSq0BG2ojNPe9WFpTQDEtl0f+VUDvtGOXRoD0JgI6fftol
         NETXLvAmtq5AMQzK4FX5xQQnvYH5mFWGA31kSKJYDrFWe1Yb3s3+QuzwPA4P2rQY+Ie8
         z+hAmB9MBV38HmGG7ighhu4OE5PMqKZSaw/3X5kTaW33mmwop0Q+tqjlbypNZSipUbD5
         pFVb657fv2v7W+9ApO5eKgTXiRVQmyumvD+nPD3L2i3eAf6YXRU2IhqXGf1G7b0eUi8n
         r7ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492098; x=1799096898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQ58m4TFRSSPr4qd0GkvHB9sQTSQbVY36ZGZnGCsHag=;
        b=hNaEI26lrh72m+p6Xm4Phs1qzGWbZKSKUZwbZJISicfqEGjpe7WaDN1M+oTm+ZEi8Y
         Mol0ZMCmitNzF4vTbw7GiPeMx+zWmOUiWrhW4YqIQyPOACgwbIhH6XnGoWX/QRyAB1uG
         biCv0xdC9BMhMOKwe5jvSX40NNbLKqEDTPwTwfOwQOJQo3iu3hrxDrx/ueQAzWNEj4ni
         zkg9N5v0P95gbxe8RQXlK5hnChfHlq3ETAGNZQu0oxQj2KrVkS+kTfqYESx0Y67d5d5L
         /4BpJDu/T5xC4hEMFsGgtX22BZ5eWXpSLuaTDviFo13Zul7+eOp5LXYguC7V8wUyxDF8
         sMyQ==
X-Gm-Message-State: AB4q+uE5RITCi94TLcJvFtQMX8nA46xqw1KdLJ+8lS02B8/FzD4eNGus
	xN3lCONTLde4iWSDW8psBrJdy7nH+Fj4EXtdEmwjH/b1gwGpC8cE6IZeaykhws6B
X-Gm-Gg: AZFdTZemaRM4ASdBQdJOEfoG7kCTZgczR8eTjnXiKNmH5EN6QdJLl5mMyecELH61WyR
	gBawZqT11RxdJhk1Yg+ydEYf7l//nQpAKGTdQQcDEB4CIE8UmsnWDF1U4aowhRwcTcdkJFgTbsI
	TTB6W6YqudJ4cxJzWgOL2bDKo09xo5B5I8KMav5rmRpifwpLDgL+asojckUTjCNjeJWw46HbRYw
	DHMSjHMEFTyGr/lJSPrvqSpUJtYYwx+niiHV9X+s9D/WjJkwMQfdHMwslxnp8d8MLBMXxKlJZHG
	SnhsdNdk/TLW+AtHaHgrp1SFoDZBpnAcN0NVQnUwzq3oF4Za5n02+cKrx9+Qjkz5rVnXjvA5DFH
	mOZr0nGZKn6TCxV/+KKwzDUkzC+Ot9b/intIJf9lyVsx0C67XQcnuQmoql1DY71YP45SejO0xZf
	n57tKDbO1WjsCUF1qFNTl1VyCzragSTwQxnBEtWT+UQJ6SWed6bLm3Q0rraONafRvFBrOrE7VH2
	uyhW/4YgDfnf5YYuqlW6GjyLUQAoqVvYPeBwoEcOrFLT6LsJXqjztaYZLZSYBLtYIsLzG3LytVD
	DQ+GC2LIhEE5s6U4gZaEfHjdCAD5SfSl2o22ihPgXd+FHtm3G0n5PUR9lf0L1Z4/XTkZ/uPEuhz
	lB+Xjq1G04hWgrwSTOP7p4h5pDM4LMZaaZPmHhKZ2jHbgAlCpqJ5nGsyTIhrtu1+gdEEwVj6Lsm
	6C8H8IhO/queOPdreMPR0IOXu8znk5f6r/KXMtsjl+v3ywQBmBz8ER/7ytQrCrtD5/Tn4YqUHKC
	8Mmfm7p0B2za3cinw==
X-Received: by 2002:a05:620a:4712:b0:955:bda3:56cc with SMTP id af79cd13be357-9562ec8f610mr3910777585a.83.1798492098251;
        Mon, 28 Dec 2026 13:08:18 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:17 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 114/423] libsepol/cil: do not instantiate a template inside of an inherited block
Date: Mon, 28 Dec 2026 16:01:05 -0500
Message-ID: <20261228210648.3758819-114-stephen.smalley.work@gmail.com>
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

A blockinherit statement turns the templates inside of the inherited
block into ordinary blocks.  With

    (block service
        (type process)
        (block passwords
            (blockabstract passwords)
            (allow process shadow (file (read write)))))
    (block ftp
        (blockinherit service))

the policy has the rule for ftp.process although nothing inherits
service.passwords, and service.process rightly has no such rule.
Nothing is said about it.

Since commit e6429963eb44 no blockabstract statement is copied with
the contents of an inherited block.  The statement for that block
must not be copied, as its contents are being instantiated, but the
statements for the blocks inside of it are left out with it, and the
copies of these blocks are not abstract.

Copy the blockabstract statements that name a block inside of the
inherited block again.  As before that commit, such a statement names
the copy of the block where it is copied to, and the copy is abstract.

The inheriting block may have a block of the template's name itself;
the two are one block then.  Before that commit the whole block was
abstract and its own rules were lost.  Keep it as it is, and remove
what was copied from the template instead: only a copied statement
finds its block this way, and only the part of the block that was
copied with it is taken.

Not changed: a blockabstract statement in the inherited block that
names that block or a block outside of it is still not copied.  The
copy of a template cannot be inherited, as before: the blockinherit
statements are resolved before the blocks are copied.

Reference: ANT-2026-YYAXMXZJ
Fixes: e6429963eb44 ("libsepol/cil: Do not copy blockabstracts when inheriting a block")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_copy_ast.c         |  42 +++-
 libsepol/cil/src/cil_resolve_ast.c      | 115 +++++++++-
 libsepol/tests/test-cil-blockabstract.c | 287 ++++++++++++++++++++++++
 secilc/docs/cil_container_statements.md |   2 +
 4 files changed, 439 insertions(+), 7 deletions(-)

diff --git a/libsepol/cil/src/cil_copy_ast.c b/libsepol/cil/src/cil_copy_ast.c
index a15dd360c79e..44e1917583f5 100644
--- a/libsepol/cil/src/cil_copy_ast.c
+++ b/libsepol/cil/src/cil_copy_ast.c
@@ -39,6 +39,7 @@
 #include "cil_symtab.h"
 #include "cil_copy_ast.h"
 #include "cil_build_ast.h"
+#include "cil_resolve_ast.h"
 #include "cil_strpool.h"
 #include "cil_verify.h"
 
@@ -1707,6 +1708,35 @@ static int cil_copy_src_info(__attribute__((unused)) struct cil_db *db,
 	return SEPOL_OK;
 }
 
+/*
+ * Tell whether a blockabstract statement in a block that is being inherited
+ * names a block inside of that block.
+ */
+static int cil_blockabstract_names_sub_block(struct cil_db *db,
+					     struct cil_tree_node *orig,
+					     struct cil_tree_node *dest)
+{
+	struct cil_blockabstract *abstract = orig->data;
+	struct cil_blockinherit *inherit = dest->data;
+	struct cil_symtab_datum *datum = NULL;
+	struct cil_tree_node *node;
+	int rc;
+
+	rc = cil_resolve_name(orig, abstract->block_str, CIL_SYM_BLOCKS, db,
+			      &datum);
+	if (rc != SEPOL_OK || NODE(datum)->flavor != CIL_BLOCK) {
+		return CIL_FALSE;
+	}
+
+	for (node = NODE(datum)->parent; node != NULL; node = node->parent) {
+		if (node->flavor == CIL_BLOCK && node->data == inherit->block) {
+			return CIL_TRUE;
+		}
+	}
+
+	return CIL_FALSE;
+}
+
 static int __cil_copy_node_helper(struct cil_tree_node *orig,
 				  uint32_t *finished, void *extra_args)
 {
@@ -1736,10 +1766,14 @@ static int __cil_copy_node_helper(struct cil_tree_node *orig,
 		copy_func = &cil_copy_block;
 		break;
 	case CIL_BLOCKABSTRACT:
-		if (args->orig_dest->flavor == CIL_BLOCKINHERIT) {
-			/* When inheriting a block, don't copy any blockabstract
-			 * statements. Inheriting a block from a block that was
-			 * just inherited never worked. */
+		if (args->orig_dest->flavor == CIL_BLOCKINHERIT &&
+		    !cil_blockabstract_names_sub_block(db, orig,
+						       args->orig_dest)) {
+			/* When inheriting a block, don't copy the blockabstract
+			 * statement for the block itself: its contents are
+			 * being instantiated. The statement for a block inside
+			 * of it is copied, as nothing inherits that block: its
+			 * copy is a template like it. */
 			return SEPOL_OK;
 		}
 		copy_func = &cil_copy_blockabstract;
diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 136ce64026b4..7e7d47796a20 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -67,6 +67,7 @@ struct cil_args_resolve {
 	struct cil_list *in_list_before;
 	struct cil_list *in_list_after;
 	struct cil_list *abstract_blocks;
+	struct cil_list *template_copies;
 };
 
 static int __cil_resolve_perms(symtab_t *class_symtab, symtab_t *common_symtab,
@@ -2525,13 +2526,88 @@ static void cil_mark_subtree_abstract(struct cil_tree_node *node)
 	}
 }
 
+static int cil_node_is_below(const struct cil_tree_node *node,
+			     const struct cil_tree_node *ancestor)
+{
+	for (node = node->parent; node != NULL; node = node->parent) {
+		if (node == ancestor) {
+			return CIL_TRUE;
+		}
+	}
+
+	return CIL_FALSE;
+}
+
+static int cil_node_is_below_any(const struct cil_tree_node *node,
+				 const struct cil_list *ancestors)
+{
+	const struct cil_list_item *item;
+
+	cil_list_for_each(item, ancestors) {
+		if (item->data != NULL && cil_node_is_below(node, item->data)) {
+			return CIL_TRUE;
+		}
+	}
+
+	return CIL_FALSE;
+}
+
+static int __cil_forget_removed_block(struct cil_tree_node *node,
+				      __attribute__((unused))
+				      uint32_t *finished,
+				      void *extra_args)
+{
+	if (node->flavor == CIL_BLOCKABSTRACT) {
+		struct cil_blockabstract *abstract = node->data;
+
+		if (abstract->block != NULL &&
+		    cil_node_is_below_any(NODE(abstract->block), extra_args)) {
+			abstract->block = NULL;
+		}
+	}
+
+	return SEPOL_OK;
+}
+
+/*
+ * The copy of a template that was merged with a block of the inheriting
+ * block cannot be marked: the block is not abstract. Nothing inherits the
+ * copy, so remove what was copied.
+ */
+static void cil_remove_template_copies(struct cil_tree_node *root,
+				       struct cil_list *copies)
+{
+	struct cil_list_item *item;
+
+	if (copies->head == NULL) {
+		return;
+	}
+
+	/* A copy inside of another copy is removed with that one */
+	cil_list_for_each(item, copies) {
+		if (cil_node_is_below_any(item->data, copies)) {
+			item->data = NULL;
+		}
+	}
+
+	/* A blockabstract statement elsewhere may name a block in a copy */
+	cil_tree_walk(root, __cil_forget_removed_block, NULL, NULL, copies);
+
+	cil_list_for_each(item, copies) {
+		cil_tree_children_destroy(item->data);
+	}
+}
+
 static int cil_resolve_blockabstract(struct cil_tree_node *current,
 				     struct cil_db *db,
-				     struct cil_list *abstract_blocks)
+				     struct cil_list *abstract_blocks,
+				     struct cil_list *template_copies)
 {
 	struct cil_blockabstract *abstract = current->data;
 	struct cil_symtab_datum *block_datum = NULL;
 	struct cil_tree_node *block_node = NULL;
+	struct cil_tree_node *inherit;
+	struct cil_list_item *item;
 	int rc = SEPOL_ERR;
 
 	rc = cil_resolve_name(current, abstract->block_str, CIL_SYM_BLOCKS, db,
@@ -2551,7 +2627,34 @@ static int cil_resolve_blockabstract(struct cil_tree_node *current,
 
 	abstract->block = (struct cil_block *)block_datum;
 
-	cil_list_append(abstract_blocks, CIL_NODE, block_node);
+	for (inherit = current->parent; inherit != NULL;
+	     inherit = inherit->parent) {
+		if (inherit->flavor == CIL_BLOCKINHERIT) {
+			break;
+		}
+	}
+
+	if (inherit == NULL) {
+		cil_list_append(abstract_blocks, CIL_NODE, block_node);
+		return SEPOL_OK;
+	}
+
+	/*
+	 * The statement was copied with a block that is inherited, for a
+	 * template inside of that block. Only what was copied with it is a
+	 * template: a block of that name that the inheriting block has itself
+	 * is merged with the copy and keeps its own contents.
+	 */
+	cil_list_for_each(item, block_datum->nodes) {
+		if (!cil_node_is_below(item->data, inherit)) {
+			continue;
+		}
+		if (block_datum->nodes->head == block_datum->nodes->tail) {
+			cil_list_append(abstract_blocks, CIL_NODE, item->data);
+		} else {
+			cil_list_append(template_copies, CIL_NODE, item->data);
+		}
+	}
 
 	return SEPOL_OK;
 
@@ -3920,7 +4023,8 @@ static int __cil_resolve_ast_node(struct cil_tree_node *node,
 	case CIL_PASS_BLKABS:
 		if (node->flavor == CIL_BLOCKABSTRACT) {
 			rc = cil_resolve_blockabstract(node, db,
-						       args->abstract_blocks);
+						       args->abstract_blocks,
+						       args->template_copies);
 		}
 		break;
 	case CIL_PASS_IN_AFTER:
@@ -4435,6 +4539,7 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 	extra_args.in_list_before = NULL;
 	extra_args.in_list_after = NULL;
 	extra_args.abstract_blocks = NULL;
+	extra_args.template_copies = NULL;
 
 	cil_list_init(&extra_args.to_destroy, CIL_NODE);
 	cil_list_init(&extra_args.sidorder_lists, CIL_SIDORDER);
@@ -4445,6 +4550,7 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 	cil_list_init(&extra_args.in_list_before, CIL_IN);
 	cil_list_init(&extra_args.in_list_after, CIL_IN);
 	cil_list_init(&extra_args.abstract_blocks, CIL_NODE);
+	cil_list_init(&extra_args.template_copies, CIL_NODE);
 
 	for (pass = CIL_PASS_TIF; pass < CIL_PASS_NUM; pass++) {
 		extra_args.pass = pass;
@@ -4490,6 +4596,8 @@ int cil_resolve_ast(struct cil_db *db, struct cil_tree_node *current)
 			cil_list_for_each(item, extra_args.abstract_blocks) {
 				cil_mark_subtree_abstract(item->data);
 			}
+			cil_remove_template_copies(current,
+						   extra_args.template_copies);
 		}
 
 		if (pass == CIL_PASS_BLKIN_LINK) {
@@ -4660,6 +4768,7 @@ exit:
 	cil_list_destroy(&extra_args.in_list_before, CIL_FALSE);
 	cil_list_destroy(&extra_args.in_list_after, CIL_FALSE);
 	cil_list_destroy(&extra_args.abstract_blocks, CIL_FALSE);
+	cil_list_destroy(&extra_args.template_copies, CIL_FALSE);
 
 	return rc;
 }
diff --git a/libsepol/tests/test-cil-blockabstract.c b/libsepol/tests/test-cil-blockabstract.c
index 219bb8db842d..18d514931306 100644
--- a/libsepol/tests/test-cil-blockabstract.c
+++ b/libsepol/tests/test-cil-blockabstract.c
@@ -8,6 +8,7 @@
 #include <sepol/policydb/ebitmap.h>
 #include <sepol/policydb/hashtab.h>
 
+#include <stdio.h>
 #include <string.h>
 
 extern int mls;
@@ -173,6 +174,287 @@ static void test_cil_blockabstract_linemark(void)
 	test_sub_block("linemark.cil", linemark);
 }
 
+#define TEMPLATE                                         \
+	"  (block passwords\n"                           \
+	"    (blockabstract passwords)\n"                \
+	"    (type secret)\n"                            \
+	"    (allow process data_t (file (write)))\n"    \
+	"    (block inner\n"                             \
+	"      (blockabstract inner)\n"                  \
+	"      (type deep)\n"                            \
+	"      (allow process data_t (file (write))))\n" \
+	"    (block plain\n"                             \
+	"      (type flat)\n"                            \
+	"      (allow process data_t (file (write)))))\n"
+
+#define PERM_READ 1
+#define PERM_WRITE 2
+
+/*
+ * A template inside of a block that is inherited is copied with it, but
+ * nothing inherits the copy: its rules must not reach the policy. Each
+ * policy gives what its types may do on data_t and which types it must not
+ * have.
+ */
+static const struct {
+	const char *name;
+	const char *cil;
+	struct {
+		const char *type;
+		int perms;
+	} allowed[3];
+	const char *absent[4];
+} nested[] = {
+	{ "template in an ordinary block",
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n"
+	  "(block login\n"
+	  "  (type process)\n"
+	  "  (blockinherit service.passwords))\n",
+	  { { "service.process", 0 },
+	    { "ftp.process", 0 },
+	    { "login.process", PERM_WRITE } },
+	  { "ftp.passwords.secret", "ftp.passwords.plain.flat",
+	    "ftp.passwords.inner.deep", "login.inner.deep" } },
+	{ "template in a template",
+	  "(block service\n"
+	  "  (blockabstract service)\n"
+	  "  (type process)\n"
+	  "  (allow process data_t (file (read)))\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n",
+	  { { "ftp.process", PERM_READ } },
+	  { "ftp.passwords.secret", "service.process" } },
+	{ "statement beside the template",
+	  "(block service\n"
+	  "  (blockabstract service)\n"
+	  "  (blockabstract passwords)\n"
+	  "  (type process)\n"
+	  "  (block passwords\n"
+	  "    (allow process data_t (file (write)))))\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n",
+	  { { "ftp.process", 0 } },
+	  { NULL } },
+	{ "ordinary sub-block is copied",
+	  "(block service\n"
+	  "  (blockabstract service)\n"
+	  "  (type process)\n"
+	  "  (block sub\n"
+	  "    (type flat)\n"
+	  "    (allow process data_t (file (write)))))\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n",
+	  { { "ftp.process", PERM_WRITE }, { "ftp.sub.flat", 0 } },
+	  { NULL } },
+	{ "inherited twice, the last block first",
+	  "(block c\n"
+	  "  (blockinherit ftp))\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n"
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n",
+	  { { "c.process", 0 }, { "ftp.process", 0 } },
+	  { "c.passwords.secret", "ftp.passwords.secret" } },
+	{ "inherited twice, the first block first",
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockinherit service))\n"
+	  "(block c\n"
+	  "  (blockinherit ftp))\n",
+	  { { "c.process", 0 }, { "ftp.process", 0 } },
+	  { "c.passwords.secret", "ftp.passwords.secret" } },
+	/* The inheriting block keeps what its own block of the name has */
+	{ "merged with a block of the inheriting block",
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockinherit service)\n"
+	  "  (block passwords\n"
+	  "    (type own)\n"
+	  "    (allow process data_t (file (read)))\n"
+	  "    (block plain\n"
+	  "      (allow own data_t (file (read))))))\n",
+	  { { "ftp.process", PERM_READ }, { "ftp.passwords.own", PERM_READ } },
+	  { "ftp.passwords.secret", "ftp.passwords.plain.flat",
+	    "ftp.passwords.inner.deep" } },
+	{ "merged, and so is a template inside of the template",
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockinherit service)\n"
+	  "  (block passwords\n"
+	  "    (allow process data_t (file (read)))\n"
+	  "    (block inner\n"
+	  "      (type mine)\n"
+	  "      (allow mine data_t (file (read))))))\n",
+	  { { "ftp.process", PERM_READ },
+	    { "ftp.passwords.inner.mine", PERM_READ } },
+	  { "ftp.passwords.secret", "ftp.passwords.inner.deep" } },
+	{ "merged, the inheriting block first",
+	  "(block ftp\n"
+	  "  (block passwords\n"
+	  "    (allow process data_t (file (read))))\n"
+	  "  (blockinherit service))\n"
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n",
+	  { { "ftp.process", PERM_READ } },
+	  { "ftp.passwords.secret", "ftp.passwords.plain.flat" } },
+	/* A statement of the inheriting block names a block in the copy */
+	{ "merged, and a block of the copy named",
+	  "(block service\n"
+	  "  (type process)\n" TEMPLATE ")\n"
+	  "(block ftp\n"
+	  "  (blockabstract passwords.plain)\n"
+	  "  (blockinherit service)\n"
+	  "  (block passwords\n"
+	  "    (allow process data_t (file (read)))))\n",
+	  { { "ftp.process", PERM_READ } },
+	  { "ftp.passwords.secret", "ftp.passwords.plain.flat" } },
+	{ "merged with an ordinary block of another inherited block",
+	  "(block one\n"
+	  "  (blockabstract one)\n" TEMPLATE ")\n"
+	  "(block two\n"
+	  "  (blockabstract two)\n"
+	  "  (block passwords\n"
+	  "    (type own)\n"
+	  "    (allow process data_t (file (read)))))\n"
+	  "(block ftp\n"
+	  "  (type process)\n"
+	  "  (blockinherit one)\n"
+	  "  (blockinherit two))\n"
+	  "(block www\n"
+	  "  (type process)\n"
+	  "  (blockinherit two)\n"
+	  "  (blockinherit one))\n",
+	  { { "ftp.process", PERM_READ },
+	    { "www.process", PERM_READ },
+	    { "www.passwords.own", 0 } },
+	  { "ftp.passwords.secret", "www.passwords.secret" } },
+	{ "merged with a template of another inherited block",
+	  "(block one\n"
+	  "  (blockabstract one)\n" TEMPLATE ")\n"
+	  "(block two\n"
+	  "  (blockabstract two)\n"
+	  "  (block passwords\n"
+	  "    (blockabstract passwords)\n"
+	  "    (type second)\n"
+	  "    (allow process data_t (file (write)))))\n"
+	  "(block ftp\n"
+	  "  (type process)\n"
+	  "  (blockinherit one)\n"
+	  "  (blockinherit two))\n",
+	  { { "ftp.process", 0 } },
+	  { "ftp.passwords.secret", "ftp.passwords.inner.deep",
+	    "ftp.passwords.second" } },
+	/* As before: a statement of the inheriting block for a copied block */
+	{ "copied block named by the inheriting block",
+	  "(block service\n"
+	  "  (blockabstract service)\n"
+	  "  (type process)\n"
+	  "  (block sub\n"
+	  "    (allow process data_t (file (write)))))\n"
+	  "(block ftp\n"
+	  "  (blockinherit service)\n"
+	  "  (blockabstract sub))\n",
+	  { { "ftp.process", 0 } },
+	  { NULL } },
+};
+
+static void test_cil_blockabstract_nested(void)
+{
+	/* A policy needs a rule */
+	static const char rule[] = "(allow kernel_t self (file (read)))\n";
+	char message[128];
+	size_t i, j;
+
+	for (i = 0; i < sizeof(nested) / sizeof(nested[0]); i++) {
+		cil_db_t *db = NULL;
+		sepol_policydb_t *sepol_db = NULL;
+		const class_datum_t *tclass;
+		const perm_datum_t *perm;
+		uint32_t bits[2], expected, allowed;
+		FILE *out;
+		int rc, pass;
+
+		/* The resolved tree can be written, and the policy built */
+		for (pass = 0; pass < 2; pass++) {
+			cil_db_init(&db);
+			cil_set_mls(db, mls);
+			rc = cil_add_file(db, "base.cil", base, strlen(base));
+			CU_ASSERT_FATAL(rc == SEPOL_OK);
+			rc = cil_add_file(db, "rule.cil", rule, strlen(rule));
+			CU_ASSERT_FATAL(rc == SEPOL_OK);
+			rc = cil_add_file(db, nested[i].name, nested[i].cil,
+					  strlen(nested[i].cil));
+			CU_ASSERT_FATAL(rc == SEPOL_OK);
+			if (pass == 1)
+				break;
+			out = fopen("/dev/null", "w");
+			CU_ASSERT_PTR_NOT_NULL_FATAL(out);
+			rc = cil_write_resolve_ast(out, db);
+			fclose(out);
+			cil_db_destroy(&db);
+			snprintf(message, sizeof(message), "%s: written",
+				 nested[i].name);
+			CU_assertImplementation(rc == SEPOL_OK, __LINE__,
+						message, __FILE__, "",
+						CU_FALSE);
+		}
+
+		rc = cil_compile(db);
+		snprintf(message, sizeof(message), "%s: compiled",
+			 nested[i].name);
+		CU_assertImplementation(rc == SEPOL_OK, __LINE__, message,
+					__FILE__, "", CU_FALSE);
+		if (rc != SEPOL_OK) {
+			cil_db_destroy(&db);
+			continue;
+		}
+		rc = cil_build_policydb(db, &sepol_db);
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+
+		tclass = hashtab_search(sepol_db->p.p_classes.table, "file");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(tclass);
+		perm = hashtab_search(tclass->permissions.table, "read");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(perm);
+		bits[0] = UINT32_C(1) << (perm->s.value - 1);
+		perm = hashtab_search(tclass->permissions.table, "write");
+		CU_ASSERT_PTR_NOT_NULL_FATAL(perm);
+		bits[1] = UINT32_C(1) << (perm->s.value - 1);
+
+		for (j = 0; j < 3 && nested[i].allowed[j].type; j++) {
+			expected = 0;
+			if (nested[i].allowed[j].perms & PERM_READ)
+				expected |= bits[0];
+			if (nested[i].allowed[j].perms & PERM_WRITE)
+				expected |= bits[1];
+			allowed = allowed_on_data(&sepol_db->p,
+						  nested[i].allowed[j].type);
+			snprintf(message, sizeof(message), "%s: %s",
+				 nested[i].name, nested[i].allowed[j].type);
+			CU_assertImplementation(allowed == expected, __LINE__,
+						message, __FILE__, "",
+						CU_FALSE);
+		}
+
+		for (j = 0; j < 4 && nested[i].absent[j]; j++) {
+			snprintf(message, sizeof(message), "%s: no %s",
+				 nested[i].name, nested[i].absent[j]);
+			CU_assertImplementation(
+				hashtab_search(sepol_db->p.p_types.table,
+					       nested[i].absent[j]) == NULL,
+				__LINE__, message, __FILE__, "", CU_FALSE);
+		}
+
+		sepol_policydb_free(sepol_db);
+		cil_db_destroy(&db);
+	}
+}
+
 int cil_blockabstract_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "cil_blockabstract_child",
@@ -190,5 +472,10 @@ int cil_blockabstract_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "cil_blockabstract_nested",
+				test_cil_blockabstract_nested)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
diff --git a/secilc/docs/cil_container_statements.md b/secilc/docs/cil_container_statements.md
index f70160cb60c2..ff789027f286 100644
--- a/secilc/docs/cil_container_statements.md
+++ b/secilc/docs/cil_container_statements.md
@@ -53,6 +53,8 @@ blockabstract
 
 Declares the namespace as a 'template' and does not generate code until instantiated by another namespace that has a [`blockinherit`](cil_container_statements.md#blockinherit) statement.
 
+A template inside of a block that is inherited is copied with that block, and its copy is a template as well: it does not generate code in the inheriting namespace. Where the inheriting namespace has a block of the template's name itself, that block keeps its own contents and nothing of the template is added to it.
+
 Not allowed in [`macro`](cil_call_macro_statements.md#macro) and [`optional`](cil_container_statements.md#optional) blocks.
 
 **Statement definition:**
-- 
2.56.1

