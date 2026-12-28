Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492094;
	b=OpqtUbRD9FGTOiKB6nKTgEOx0yjKdlu2zT9pPc/n7F+5QmZC24Z7E3nDDq2R2tIQ5iN9
	 e6wydvFsxQ5FBEI/++eoB2HaaMrCLFk6pTtoE5CKr7UInDPGx/ZmZc8XUHPp1gXSyoEOf
	 QuCx0NhvheKx9i3la9ECxkUbwheHNAwBF5k0C8bNfbBS2Qed/5nZbWNKDdO8ss8sD/Ekv
	 U8kUlgVE0iIPNdYgZVWnj1mIxX0mfjUUcHBTUOXxyqEisbE6Jg+s1mZWevLcjFSLg47bf
	 i/sHGGwis3C0ikHoeLD4sMSgYWdyMfLY6cFbnImX974z2hKVEiPY8l0YhooxGaYis+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3eXEAjT7OvqrItIrQG/YhZpoIG5h8Tk56UTnV/+V3s=;
	b=MX1VgkYxnmrMsAArIbOBfS6gE5y1LWxS/HIxoQmkHy6JlSuGk81UJazyVrIkgBr6N+0z
	 caISrVBS2eR34D/7H2IrKwrr9QDFbHvlAZaqPmexe3NpR+iM2hMYWL2C6to12sknjCROR
	 0xlxFodqGsPUXFXYFYjsCWK47MlBb9jfEPk6K0QdT4aI9EDt0llV8mZawGue/rpRjul2g
	 +yY0JJY+Iwmw0+JqbcRf1AxaCJG1FqG8wbLLQRzNnFbQQaHMb0Zrn5LIJ+amKj+Y/yVR/
	 IK5wlHjMkTuRwE+0g9kf1K4CHJzDrcb++Xdo7qlmWjBjdlfGFV2/2Y7MHHJliMgmk2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds42E4HX;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC57606A335
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CC57606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ds42E4HX
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0361b7cfso551616285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492092; x=1799096892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3eXEAjT7OvqrItIrQG/YhZpoIG5h8Tk56UTnV/+V3s=;
        b=ds42E4HXka8I7tKn4ryWXW6AO8f4CCKkO12UTS3zf55fPeT4mYjXLB6+UHTHqWuY7v
         KwVgRatSbdGkhloJno6azfjZ4i1Up87UZ1LcvPSlBbkJZ1rKOuTQ9/Eb4Yj8pEIAZPbd
         lmAuKfS54kbQk5UWfEhtsA5srXxnl8ZDPeeDOfIC/iqczfWNWyT2UJTF32iuLyC02hPc
         VQDhOklRLG6bzqcjAVEiG7VjmuEhpIc9rtsuPcogNmjb/uw7hiDZqx3FRKlkn82/e1FU
         0u9j2L8+SaZLoEEON5qZEIdyN95Eln5Nq17rUQj/0x/X27b9WX5hsXEVpLVNMXd14e8L
         rjcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492092; x=1799096892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3eXEAjT7OvqrItIrQG/YhZpoIG5h8Tk56UTnV/+V3s=;
        b=gVX5d/59lUA0k2/xLlnUToZUx+FsHOSD5LunUxuH52SKFDoTXuBeNQKujnqvgojHqF
         rWKG5qhicgqH0+5EFRvdBGawbWldD5TWJ6k1ZXM5un6O0AO+3ixdTqxK6zwB3HXfgcrx
         eBwbylbMaKBLhEcOKs46cUMA9tW2CrB3vXYHPMTzJ8xuCuT5wRzysVYO0VvC3gdCw1gp
         NHVzZhfNyEkv1S1P81h3IUMrXofiiZ4R+tNu+TDzNVelJNe9yOcBGB1DPR4BS4mYnKUb
         W4IPXa1Vj3PLILS9yCudoD5D7m5cNqpIol+1mN48H7iC3N2cPUBeyidsioYOc2ahSrvT
         Ivqw==
X-Gm-Message-State: AB4q+uG/KONwDGJO70tk2D7fiBfXA2yp2a0erk/TIt7jgLs8ZLXYYpv8
	tnhaB/Wi7xOfwCsfoapW6dRaGEieq1JNvu+EsTQ/NunXIawengpHO6WlvlbY4oox
X-Gm-Gg: AZFdTZdf0XVYwCYE3ALL1ieE0Thm+M3nHI2UA2dyoqlgQguFvmPgn5IXok+Eun1y4LZ
	x/Rm3uXkJUeVYBGs0gEysxinoY4NUs3J31sL75+OJzlb6qabPD1VUii50IdbSos/7GQWa7jYon0
	mZwEpaDgak7+vmTFQgwL/t5yUDtObXErCIt6saNZjubgHAZ8a3Z3PYmHxUuRWIGWfgYW9OaDJEG
	0rkN7AH5dnMVf7u0ZKroZ+4Ane6s1/VE9V+siAsJqg9tZ0cFszLvjmpv3Xs+V7U8pcSVZ7wE7mJ
	v8ZVK/Ynmhvuw18+UJ7mcs9seYSac53KBBRhqiZNxz1e0tZFa889puCoKtPJq5mUFbron1VYUje
	0kWKV9L7pZWQvUkojFHyo8KTiY0CrQk4zaMfhEVYndw3XcCjtoYX54pde3Xf7z1iGIypteX7k7a
	IwzAAuwuYqrHhdTWoqtcfrGedmFgdT4txugVS/f7+pQ3owhUOq3Sb+jrQG7d6k5vqDpEomeeYdM
	HKRtiY9BKDZKeAcX72KrU+atE8j+Nwk04s7jE2bv8iKUqi6AvdpFpmmX2DVRgcVVj49AjCm9K02
	BSXPFovDXfuh9pDnq4jbIK1PIJOrtJ7QnXfLcLjRzCQs9Rj09Va5RXZv0AdMp3xh9zRaCpX6CFl
	TIOPuFisWHIAzL6U/VcROPAzg/65+Gf3Pi4uzZ+MuBx5h+wYdCmKyNzQ3UivWAlkJHgChBISGBp
	WJMbPGs4pbme1c3S3a46NU5+vcfI/dtymMEBlOYyk1xr1hOtTrEWIPQZMPiIoWxd2NkWPfXw==
X-Received: by 2002:a05:620a:2903:b0:949:7c8c:54c7 with SMTP id af79cd13be357-9562b93e26bmr3823063185a.72.1798492092434;
        Mon, 28 Dec 2026 13:08:12 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 105/423] libsepol/cil: merge order statements whatever sequence they come in
Date: Mon, 28 Dec 2026 16:00:56 -0500
Message-ID: <20261228210648.3758819-105-stephen.smalley.work@gmail.com>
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

Whether a set of sensitivityorder, categoryorder, classorder or
sidorder statements can be merged depends on the sequence in which
they are read.  The three statements

    (sensitivityorder (s1 s2))
    (sensitivityorder (s0 s2))
    (sensitivityorder (s0 s1))

allow one order, s0 s1 s2, and are refused with

    Unable to merge ordered list at s0-s1.cil:1

while the same statements in any of the other five sequences
compile.

The statements are merged into one list one at a time, and the items
of a statement that the list does not have yet are put right in
front of its first item that the list has.  For (s0 s2) that places
s0 between s1 and s2, where no later statement can move it.

Build the list item by item instead: take an item that directly
follows the last item of the list in one of the statements and that
has no item still missing from the list directly in front of it in
any statement, and report the statements whose last item was not
reached.  Statements that allow exactly one order now give it in
every sequence.

Fixes: 557cda5974a9 ("libsepol/cil: Refactor and improve handling of order rules")
Reference: ANT-2026-4AUEK3KF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/cil/src/cil_resolve_ast.c | 171 +++++++++----------------
 libsepol/tests/libsepol-tests.c    |   2 +
 libsepol/tests/test-cil-order.c    | 195 +++++++++++++++++++++++++++++
 libsepol/tests/test-cil-order.h    |  10 ++
 4 files changed, 267 insertions(+), 111 deletions(-)
 create mode 100644 libsepol/tests/test-cil-order.c
 create mode 100644 libsepol/tests/test-cil-order.h

diff --git a/libsepol/cil/src/cil_resolve_ast.c b/libsepol/cil/src/cil_resolve_ast.c
index 1c9602db77af..136ce64026b4 100644
--- a/libsepol/cil/src/cil_resolve_ast.c
+++ b/libsepol/cil/src/cil_resolve_ast.c
@@ -1386,100 +1386,59 @@ __cil_ordered_item_insert(struct cil_list *old, struct cil_list_item *curr,
 	return cil_list_insert(old, curr, item->flavor, item->data);
 }
 
-static int __cil_ordered_list_insert(struct cil_list *old,
-				     struct cil_list_item *ocurr,
-				     struct cil_list_item *nstart,
-				     struct cil_list_item *nstop)
+static int __cil_ordered_item_is_ready(struct cil_list *ordered_lists,
+				       struct cil_list *merged, void *data)
 {
-	struct cil_list_item *ncurr = NULL;
-
-	for (ncurr = nstart; ncurr != nstop; ncurr = ncurr->next) {
-		ocurr = __cil_ordered_item_insert(old, ocurr, ncurr);
-		if (ocurr == NULL) {
-			return SEPOL_ERR;
-		}
-	}
-	return SEPOL_OK;
-}
+	struct cil_tree_node *node;
+	struct cil_ordered *ordered;
+	struct cil_list_item *curr, *item;
+	void *prev;
 
-static void __cil_ordered_find_next_match(struct cil_list_item **i,
-					  struct cil_list_item **j,
-					  struct cil_list_item **p)
-{
-	struct cil_list_item *pstart = *p;
-	struct cil_list_item *jstart = *j;
-
-	while (*i) {
-		*p = pstart;
-		*j = jstart;
-		while (*j) {
-			if ((*i)->data == (*j)->data) {
-				return;
+	cil_list_for_each(curr, ordered_lists) {
+		node = curr->data;
+		ordered = node->data;
+		prev = NULL;
+		cil_list_for_each(item, ordered->datums) {
+			if (item->data == data && prev != NULL &&
+			    !cil_list_contains(merged, prev)) {
+				return CIL_FALSE;
 			}
-			*p = *j;
-			*j = (*j)->next;
+			prev = item->data;
 		}
-		*i = (*i)->next;
 	}
+
+	return CIL_TRUE;
 }
 
-static int __cil_ordered_lists_merge(struct cil_list *old, struct cil_list *new)
+/* Pick the item to merge next: it comes right after the last merged item in
+ * one of the lists (or is the head of a list while nothing is merged), and no
+ * list has an unmerged item right in front of it. Lists that describe exactly
+ * one order offer exactly one such item at every step; whenever they offer
+ * more than one, the items not picked can never be merged afterwards. */
+static struct cil_list_item *
+__cil_ordered_find_next(struct cil_list *ordered_lists, struct cil_list *merged)
 {
-	struct cil_list_item *ofirst = old->head;
-	struct cil_list_item *ocurr = NULL;
-	struct cil_list_item *oprev = NULL;
-	struct cil_list_item *nfirst = new->head;
-	struct cil_list_item *ncurr = NULL;
-	int rc = SEPOL_ERR;
-
-	if (nfirst == NULL) {
-		return SEPOL_OK;
-	}
-
-	if (ofirst == NULL) {
-		/* First list added */
-		return __cil_ordered_list_insert(old, NULL, nfirst, NULL);
-	}
+	struct cil_tree_node *node;
+	struct cil_ordered *ordered;
+	struct cil_list_item *curr, *item;
+	void *last = merged->tail ? merged->tail->data : NULL;
+	void *prev;
 
-	ncurr = nfirst;
-	ocurr = ofirst;
-	oprev = NULL;
-	while (ncurr && ocurr) {
-		__cil_ordered_find_next_match(&ncurr, &ocurr, &oprev);
-		if (!ncurr || !ocurr) {
-			break;
-		}
-		if (ncurr != nfirst) {
-			rc = __cil_ordered_list_insert(old, oprev, nfirst,
-						       ncurr);
-			if (rc != SEPOL_OK) {
-				return rc;
+	cil_list_for_each(curr, ordered_lists) {
+		node = curr->data;
+		ordered = node->data;
+		prev = NULL;
+		cil_list_for_each(item, ordered->datums) {
+			if (prev == last &&
+			    __cil_ordered_item_is_ready(ordered_lists, merged,
+							item->data)) {
+				return item;
 			}
-		}
-		ncurr = ncurr->next;
-		nfirst = ncurr;
-		oprev = ocurr;
-		ocurr = ocurr->next;
-	}
-
-	if (!ncurr) {
-		if (!nfirst) {
-			/* Done */
-			return SEPOL_OK;
-		} else {
-			/* Can't merge yet */
-			return SEPOL_ERR;
-		}
-	}
-
-	if (ncurr && !ocurr) { /* some remaining */
-		rc = __cil_ordered_list_insert(old, oprev, ncurr, NULL);
-		if (rc != SEPOL_OK) {
-			return rc;
+			prev = item->data;
 		}
 	}
 
-	return SEPOL_OK;
+	return NULL;
 }
 
 static int insert_unordered(struct cil_list *merged,
@@ -1532,44 +1491,34 @@ __cil_ordered_lists_merge_all(struct cil_list **ordered_lists,
 	struct cil_tree_node *node;
 	struct cil_ordered *ordered;
 	struct cil_list_item *curr = NULL;
-	int changed = CIL_TRUE;
-	int waiting = 1;
+	struct cil_list_item *item = NULL;
+	int waiting = 0;
 	int rc = SEPOL_ERR;
 
 	cil_list_init(&composite, (*ordered_lists)->flavor);
 
-	while (waiting && changed == CIL_TRUE) {
-		changed = CIL_FALSE;
-		waiting = 0;
-		cil_list_for_each(curr, *ordered_lists) {
-			node = curr->data;
-			ordered = node->data;
-			if (ordered->merged == CIL_FALSE) {
-				rc = __cil_ordered_lists_merge(composite,
-							       ordered->datums);
-				if (rc != SEPOL_OK) {
-					/* Can't merge yet */
-					waiting++;
-				} else {
-					ordered->merged = CIL_TRUE;
-					changed = CIL_TRUE;
-				}
-			}
-		}
-		if (waiting > 0 && changed == CIL_FALSE) {
-			cil_list_for_each(curr, *ordered_lists) {
-				node = curr->data;
-				ordered = node->data;
-				if (ordered->merged == CIL_FALSE) {
-					cil_tree_log(
-						node, CIL_ERR,
-						"Unable to merge ordered list");
-				}
-			}
+	while ((item = __cil_ordered_find_next(*ordered_lists, composite))) {
+		if (!__cil_ordered_item_insert(composite, composite->tail,
+					       item)) {
 			goto exit;
 		}
 	}
 
+	/* A list is merged completely once its last item has been merged */
+	cil_list_for_each(curr, *ordered_lists) {
+		node = curr->data;
+		ordered = node->data;
+		item = ordered->datums->tail;
+		if (item != NULL && !cil_list_contains(composite, item->data)) {
+			cil_tree_log(node, CIL_ERR,
+				     "Unable to merge ordered list");
+			waiting++;
+		}
+	}
+	if (waiting > 0) {
+		goto exit;
+	}
+
 	rc = cil_verify_completed_ordered_list(composite, *ordered_lists);
 	if (rc != SEPOL_OK) {
 		cil_log(CIL_ERR, "Unable to validate ordering\n");
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 0defe5a5a00b..b6f3c1eef58c 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -24,6 +24,7 @@
 #include "test-linker.h"
 #include "test-cil-netifcon.h"
 #include "test-cil-policy-conf.h"
+#include "test-cil-order.h"
 #include "test-expander.h"
 #include "test-expander-xperms.h"
 #include "test-deps.h"
@@ -92,6 +93,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(linker);
 	DECLARE_SUITE(cil_netifcon);
 	DECLARE_SUITE(cil_policy_conf);
+	DECLARE_SUITE(cil_order);
 	DECLARE_SUITE(expander);
 	DECLARE_SUITE(expander_xperms);
 	DECLARE_SUITE(deps);
diff --git a/libsepol/tests/test-cil-order.c b/libsepol/tests/test-cil-order.c
new file mode 100644
index 000000000000..be40d708427d
--- /dev/null
+++ b/libsepol/tests/test-cil-order.c
@@ -0,0 +1,195 @@
+#include "test-cil-order.h"
+
+#include "helpers.h"
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb.h>
+
+#include <stdio.h>
+#include <string.h>
+
+#define ARRAY_SIZE(a) (sizeof(a) / sizeof(*a))
+
+/* Each of a, b, c and d names a class, a SID, a category and a sensitivity. */
+static const char base[] = "(class a (read))\n"
+			   "(class b (read))\n"
+			   "(class c (read))\n"
+			   "(class d (read))\n"
+			   "(sid a)\n"
+			   "(sid b)\n"
+			   "(sid c)\n"
+			   "(sid d)\n"
+			   "(category a)\n"
+			   "(category b)\n"
+			   "(category c)\n"
+			   "(category d)\n"
+			   "(sensitivity a)\n"
+			   "(sensitivity b)\n"
+			   "(sensitivity c)\n"
+			   "(sensitivity d)\n"
+			   "(user u)\n"
+			   "(role r)\n"
+			   "(type t)\n"
+			   "(userrole u r)\n"
+			   "(roletype r t)\n"
+			   "(userlevel u (a))\n"
+			   "(userrange u ((a) (a)))\n"
+			   "(sidcontext a (u r t ((a) (a))))\n"
+			   "(sidcontext b (u r t ((a) (a))))\n"
+			   "(sidcontext c (u r t ((a) (a))))\n"
+			   "(sidcontext d (u r t ((a) (a))))\n"
+			   "(allow t self (a (read)))\n"
+			   "(allow t self (b (read)))\n"
+			   "(allow t self (c (read)))\n"
+			   "(allow t self (d (read)))\n";
+
+static const char *const names[] = { "a", "b", "c", "d" };
+
+static const char *const keywords[] = { "classorder", "sidorder",
+					"categoryorder", "sensitivityorder" };
+
+/* The only order that satisfies each of these sets is a b c d. */
+static const char *const complete[][3] = {
+	{ "a b", "b c d", "a c" },
+	{ "a b", "b c d", "a d" },
+	{ "a b d", "b c", "c d" },
+	{ "a b c d", "a d", "c" },
+};
+
+static const char *const invalid[][3] = {
+	{ "a c", "b c", "c d" }, /* a or b first */
+	{ "a b", "b c", "b d" }, /* c or d last */
+	{ "a b d", "a c d", "a d" }, /* b or c second */
+	{ "a b", "c d", "a" }, /* not connected */
+	{ "a b c d", "c a", "d" }, /* conflict */
+	{ "a b", "b c d", "d b" }, /* conflict */
+	{ "a b c d", "b b", "c d" }, /* duplicate */
+};
+
+int cil_order_test_init(void)
+{
+	return 0;
+}
+
+int cil_order_test_cleanup(void)
+{
+	return 0;
+}
+
+static void add_order(cil_db_t *db, const char *keyword, const char *list)
+{
+	char cil[64];
+	int rc;
+
+	snprintf(cil, sizeof(cil), "(%s (%s))\n", keyword, list);
+	rc = cil_add_file(db, "order.cil", cil, strlen(cil));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+}
+
+static void check_order(const policydb_t *p)
+{
+	const ocontext_t *isid;
+	unsigned int i;
+
+	CU_ASSERT_EQUAL_FATAL(p->p_classes.nprim, ARRAY_SIZE(names));
+	CU_ASSERT_EQUAL_FATAL(p->p_cats.nprim, ARRAY_SIZE(names));
+	CU_ASSERT_EQUAL_FATAL(p->p_levels.nprim, ARRAY_SIZE(names));
+
+	isid = p->ocontexts[OCON_ISID];
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		CU_ASSERT_STRING_EQUAL(p->p_class_val_to_name[i], names[i]);
+		CU_ASSERT_STRING_EQUAL(p->p_cat_val_to_name[i], names[i]);
+		CU_ASSERT_STRING_EQUAL(p->p_sens_val_to_name[i], names[i]);
+		CU_ASSERT_PTR_NOT_NULL_FATAL(isid);
+		CU_ASSERT_EQUAL(isid->sid[0], i + 1);
+		CU_ASSERT_STRING_EQUAL(isid->u.name, names[i]);
+		isid = isid->next;
+	}
+	CU_ASSERT_PTR_NULL(isid);
+}
+
+/*
+ * Compile a policy in which the given keyword has the three lists as separate
+ * statements, in this sequence, and every other keyword has one full statement.
+ */
+static void test_sequence(unsigned int keyword, const char *first,
+			  const char *second, const char *third, int valid)
+{
+	cil_db_t *db = NULL;
+	sepol_policydb_t *sepol_db = NULL;
+	unsigned int i;
+	int rc;
+
+	cil_db_init(&db);
+	cil_set_mls(db, 1);
+
+	rc = cil_add_file(db, "base.cil", base, strlen(base));
+	CU_ASSERT_FATAL(rc == SEPOL_OK);
+	for (i = 0; i < ARRAY_SIZE(keywords); i++) {
+		if (i != keyword)
+			add_order(db, keywords[i], "a b c d");
+	}
+	add_order(db, keywords[keyword], first);
+	add_order(db, keywords[keyword], second);
+	add_order(db, keywords[keyword], third);
+
+	rc = cil_compile(db);
+	CU_ASSERT_EQUAL(rc == SEPOL_OK, valid);
+	if (rc == SEPOL_OK && valid) {
+		rc = cil_build_policydb(db, &sepol_db);
+		CU_ASSERT_FATAL(rc == SEPOL_OK);
+		check_order(&sepol_db->p);
+		sepol_policydb_free(sepol_db);
+	}
+
+	cil_db_destroy(&db);
+}
+
+/* Whichever way the statements are sequenced, the outcome must be the same. */
+static void test_all_sequences(const char *const lists[3], int valid)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(keywords); i++) {
+		test_sequence(i, lists[0], lists[1], lists[2], valid);
+		test_sequence(i, lists[0], lists[2], lists[1], valid);
+		test_sequence(i, lists[1], lists[0], lists[2], valid);
+		test_sequence(i, lists[1], lists[2], lists[0], valid);
+		test_sequence(i, lists[2], lists[0], lists[1], valid);
+		test_sequence(i, lists[2], lists[1], lists[0], valid);
+	}
+}
+
+static void test_cil_order_complete(void)
+{
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(complete); i++)
+		test_all_sequences(complete[i], 1);
+}
+
+static void test_cil_order_invalid(void)
+{
+	unsigned int i;
+
+	/* Keep the errors that are expected here out of the output */
+	cil_set_log_level(0);
+	for (i = 0; i < ARRAY_SIZE(invalid); i++)
+		test_all_sequences(invalid[i], 0);
+	cil_set_log_level(CIL_ERR);
+}
+
+int cil_order_add_tests(CU_pSuite suite)
+{
+	if (NULL ==
+	    CU_add_test(suite, "cil_order_complete", test_cil_order_complete)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	if (NULL ==
+	    CU_add_test(suite, "cil_order_invalid", test_cil_order_invalid)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-cil-order.h b/libsepol/tests/test-cil-order.h
new file mode 100644
index 000000000000..e9e47976ab58
--- /dev/null
+++ b/libsepol/tests/test-cil-order.h
@@ -0,0 +1,10 @@
+#ifndef TEST_CIL_ORDER_H__
+#define TEST_CIL_ORDER_H__
+
+#include <CUnit/Basic.h>
+
+int cil_order_test_init(void);
+int cil_order_test_cleanup(void);
+int cil_order_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

