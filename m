Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933667;
	b=h3VR3aooURSgqGKKXLGY/JGmZChxviTIa0FPUs9brSETNlMVBM89BUvyVrDgm0jMkx3C
	 if7YVwRREMV5fNAS6cbUJ0MNTO3HmBPR521Qe/+D42dYjRNYouIV8kXzkcY/V2ztbhJYT
	 d1YcCQMfSnFWRAGkzJ+8HDbqeYO9esTgAN21Nx75f0ccRt/r59yAVdM3UT2jnaFf+YBLj
	 NkITiL0UtNJq3j3/igANCKgiQeW5mD8cKEBNkNBQbqVNOgZsOZj7jj9sa88d84P5DSGK1
	 uaoMa64UE9tOimZtu+8oQ0cJB0hccH5/vt29FSCrsW8c8v9tFTu/Oq6J/7k/hlp4ejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xSVzMH/K37jVGveFUSQv7BOJA54cNIm85Svg6n9oi6I=;
	b=SvY0PnBt59ODsRzEN1FNIJaAvcS315987iPLzNpeSKLg2ovtQlIT4w84pOGFkjSSHYMK
	 0lqk0+uMMKKNGNdqyPdMqmPnTb4BA23ieO1a2EdJ77P60EyQiGPP/3PT0dqXT1Yo9Co69
	 0qjcZiBekvSqCvIbsBJ95k/I2ycrStu59+3tHNEFZ37+WMaH/uQwmv3rmnSRXXufXxAMu
	 jZbHAE1y+3rf9FdsbyLMy9RfnxemO/fZl9X24Zs0+DJ+etlhgDlkEUp+wSp3Ok8hLYWdx
	 A1Hspr02wcPRGF3UZhT0wzMRPapXq0u3oOVA2xaigbL7Hue8rZHOyfKWjFQ22GFw/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjWT5cXZ;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEF9606A32E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEF9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjWT5cXZ
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5361e313e63so1212791cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933666; x=1797538466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xSVzMH/K37jVGveFUSQv7BOJA54cNIm85Svg6n9oi6I=;
        b=QjWT5cXZop5vIEfcq+2sRQa+qHxQEWDlZTI8HjeyWNMQ6KNR5ToAAQq75gGijhg5Dw
         vQMcU/Z1muxO9AyFt0N8rbDDkEaj7VTJmkiHC6Pb48cW5VaqzKNpoiKWqlisVfI8ye1X
         Oh1howNI21gR1WDB4/wD3EEHkxYK3wGyGp6Hr9syDZdGdSrnUqf/DZJCPX7IG8K82reD
         F51YDRMwtBEpAzFJvrV8J4jhg5iRX076rTmgshbsDzhIESouKZRwNO+Tqm832bG4rVlQ
         mnVv+A4pwAm1Ilv9nXUxsbo0PePm09ruu5/W7GqHNlL2mGRkrLj9mO1ILI6vOr9nZeTc
         raxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933666; x=1797538466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xSVzMH/K37jVGveFUSQv7BOJA54cNIm85Svg6n9oi6I=;
        b=EzplUxZDGlh83rJoMMefextt/duILPio6Lauvwu7JR6G+bNTh87RWKjm6Zzt4YZcMF
         Cwpf/w3ogAW2LpdcmT7nzKkrDxqIhDuGy7OeL4aprEfZYg8u2W4HwzcQWrDu8rPXqrGD
         PiHJ86j07fgd2D2RHovMk28jCBX9syaFI7cP5ZFtLrZovsvMUXdB0XElMsoPXeM7NvRd
         BwfXzXAYozJe8TnQHq1Kqi0A8Id2kdORUVq7BDLKjvI0adCdKlfY+xWjsApDuu2iJJ94
         Ep8yky/fXqM41NxjFETYAqFEp6jS+Ptzuutjnofz0p4yWU51ejvKC/7DQTxmO7MFLHvd
         vTSg==
X-Gm-Message-State: APuU4Z83hSKqM3JYUT3rWBGA6OGaFXT9YuaxD/F5pdbfDvSWBDaHJ2CQ
	gUMorY22jgi5IELSPV2MO9axPMWSD7akzgYd8HQlw/AnVYYjNWZ2fCDs7S91qHsq
X-Gm-Gg: AZFdTZcU2Qq87E/B0nPmmFqhoreFvYrALdsTRAYeEeHVlHppws2NAuoVsbY9lNS8GHY
	kh2K3cI/vX5b+PAkx71821UbrgNeh2d1ZKhEG7SKjyHecM5sordRRvtNSY7iKK8PvfNzsscT2HA
	FCmo3qBgDsHjCWaz06uzshuu5wrKr7CSovxOj4QxvfQ74sC0nNZjKyuA2+nsSzN/CR8UQj86LhV
	9fcmyxAOKU77AMVLaeo9VulRFj+XQRMIyQfO7NHiEsHyIrWp8xHs8Z4I9Bpyqtyi0gHqJQkr7w2
	/K1AUHDbDaYBQbLw8gjnFK9jgU/xnX/zWT7TcfoH5wlWXhgs/TnXb9LOoIvFZ5Pi91zoNVkybdx
	Rx+SVYI06uKGUOfZoBbAQaQSTQKc5TlAkkjYlI7XVWEZ5fvw3PZVKbS4GnjCk33tun4QUrAK48s
	IzGWLHFwduRHTgdJqPj10F0omUrFx0IAVluy+/PXRl/pf7ouSOjPbDHdfwb2+C8HR2U5rORT410
	nJnTtC4cGVxbGhsH2gus+JzQd+fDl59zcpQQK65iu5YoATmuwuDNqI+dhUFfwZ+aq/NTq/g/miF
	ClY5yoJ242Clfh/OP0Hjg7Xgkyi0RwQVdUUqjGqOpzXxjpvC6Q/LOL3G+uPnzarJeTOlB6lO1um
	S6ZqJDBFU7iXXHeMiCys/7gDiCZmRa8ck0WwPAX84XZR3cHJTIBM191Z89D1oytKGUzh02ZW9MG
	TsD2WWi4WniJIlipF6TcoIxlXFdc4IvQYwZ4TnZQRfwr1RPSk=
X-Received: by 2002:a05:622a:1910:b0:55d:3201:3084 with SMTP id d75a77b69052e-55e990eebd2mr13491941cf.14.1796933665323;
        Thu, 10 Dec 2026 12:14:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm3120206d6.32.2026.12.10.12.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:14:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/4] libsepol: keep tunable rules on their conditional when expanding
Date: Thu, 10 Dec 2026 15:14:09 -0500
Message-ID: <20261210201411.28389-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
References: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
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

expand_module() calls discard_tunables() on its input, which unlinks
the effective branch of every tunable conditional from its cond_node
and appends it to the avrules of the enclosing decl. The rules are then
expanded into te_avtab with the unconditional rules of the decl, and
cond_node_copy() skips the node.

The input belongs to the caller, though, and it is left changed: the
rules of the effective branch have become unconditional and only the
unused branch remains under the tunable. checkmodule expands every base
module to verify it and then writes that same policydb, so a base with

    tunable daemons_read_user_home true;
    if (daemons_read_user_home) {
        allow httpd_t user_home_t:file read;
    }

is written, and converted to CIL by pp, as

    (tunable daemons_read_user_home true)
    (allow httpd_t user_home_t (file (read)))

while the same rule in a non-base module stays inside a tunableif. When
the policy is built with preserved tunables (semodule -P, secilc -P)
the tunable becomes a boolean, and switching it off removes the access
granted under it by modules but not the access granted by the base. If
the conditional has an else branch, that branch alone is still
conditional in the base, so that the non-default value of the boolean
grants both branches. Expanding one base twice, the second time with a
handle that preserves tunables, gives the same result.

Leave the rules where they were declared. discard_tunables() now only
flags the cond_node, and cond_node_copy(), instead of skipping a
flagged node, adds the rules of its effective branch to te_avtab.
Tunables are handled before recursing to the next node, so the rules
are inserted in the order they used to be: after the unconditional
rules of the decl and before its boolean conditionals. The kernel
policies written by checkpolicy and semodule_expand for policies with
tunables do not change.

The rules of a tunable now go through cond_avrule_list_copy() like
those of every other conditional, which ignores neverallow rules; the
policy language does not accept them in conditionals anyway.

Base modules already written by checkmodule have to be rebuilt from
source to get their tunable rules back under the tunable.

Add a regression test which expands a base, checks that the base still
has both branches under its tunables, and expands it again with
tunables preserved.

Fixes: ad5951fcb142 ("libsepol: Permanently discard disabled branches of tunables in expansion.")
Reference: ANT-2026-NANC8E68
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/expand.c                         |  87 ++++-----
 .../policies/test-expander/tunable-base.conf  |  44 +++++
 libsepol/tests/test-expander-tunables.c       | 167 ++++++++++++++++++
 libsepol/tests/test-expander-tunables.h       |  22 +++
 libsepol/tests/test-expander.c                |   6 +
 5 files changed, 275 insertions(+), 51 deletions(-)
 create mode 100644 libsepol/tests/policies/test-expander/tunable-base.conf
 create mode 100644 libsepol/tests/test-expander-tunables.c
 create mode 100644 libsepol/tests/test-expander-tunables.h

diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index d2130e72b530..878e9e0580e7 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -2326,20 +2326,40 @@ static int cond_node_map_bools(expand_state_t *state, cond_node_t *cn)
 static int cond_node_copy(expand_state_t *state, cond_node_t *cn)
 {
 	cond_node_t *new_cond, *tmp;
+	avrule_t *rules;
+	int cur_state;
 
 	if (cn == NULL) {
 		return 0;
 	}
+
+	/* If current cond_node_t is of tunable, add the rules of its
+	 * effective branch to te_avtab permanently and skip it, the
+	 * unused branch is discarded. The rules stay on the cond_node_t
+	 * since the base may still be written or expanded again. Unlike
+	 * booleans, tunables are handled in the order they are given. */
+	if (cn->flags & COND_NODE_FLAGS_TUNABLE) {
+		cur_state = cond_evaluate_expr(state->base, cn->expr);
+		if (cur_state == -1) {
+			printf("Expression result was "
+			       "undefined, skipping all"
+			       "rules\n");
+			return cond_node_copy(state, cn->next);
+		}
+
+		rules = (cur_state == 1) ? cn->avtrue_list : cn->avfalse_list;
+		if (cond_avrule_list_copy(state->out, rules,
+					  &state->out->te_avtab, NULL, NULL,
+					  state->typemap, 0, state))
+			return -1;
+
+		return cond_node_copy(state, cn->next);
+	}
+
 	if (cond_node_copy(state, cn->next)) {
 		return -1;
 	}
 
-	/* If current cond_node_t is of tunable, its effective branch
-	 * has been appended to its home decl->avrules list during link
-	 * and now we should just skip it. */
-	if (cn->flags & COND_NODE_FLAGS_TUNABLE)
-		return 0;
-
 	if (cond_normalize_expr(state->base, cn)) {
 		ERR(state->handle, "Error while normalizing conditional");
 		return -1;
@@ -3176,20 +3196,18 @@ static void discard_tunables(sepol_handle_t *sh, policydb_t *pol)
 	avrule_decl_t *decl;
 	cond_node_t *cur_node;
 	cond_expr_t *cur_expr;
-	int cur_state, preserve_tunables = 0;
-	avrule_t *tail, *to_be_appended;
+	int preserve_tunables = 0;
 
 	if (sh && sh->preserve_tunables)
 		preserve_tunables = 1;
 
 	/* Iterate through all cond_node of all enabled decls, if a cond_node
-	 * is about tunable, calculate its state value and concatenate one of
-	 * its avrule list to the current decl->avrules list. On the other
-	 * hand, the disabled unused branch of a tunable would be discarded.
+	 * is about tunable, flag it so that cond_node_copy() would add its
+	 * effective branch to te_avtab and discard the unused branch.
 	 *
-	 * Note, such tunable cond_node would be skipped over in expansion,
-	 * so we won't have to worry about removing it from decl->cond_list
-	 * here :-)
+	 * Note, the avrule lists of a tunable cond_node must be left alone:
+	 * the policy is the caller's, who may go on to write it or to
+	 * expand it again, e.g. with tunables preserved.
 	 *
 	 * If tunables are requested to be preserved then they would be
 	 * "transformed" as booleans by having their TUNABLE flag cleared.
@@ -3199,10 +3217,6 @@ static void discard_tunables(sepol_handle_t *sh, policydb_t *pol)
 		if (decl == NULL || decl->enabled == 0)
 			continue;
 
-		tail = decl->avrules;
-		while (tail && tail->next)
-			tail = tail->next;
-
 		for (cur_node = decl->cond_list; cur_node != NULL;
 		     cur_node = cur_node->next) {
 			int booleans = 0;
@@ -3228,35 +3242,6 @@ static void discard_tunables(sepol_handle_t *sh, policydb_t *pol)
 				cur_node->flags &= ~COND_NODE_FLAGS_TUNABLE;
 			} else {
 				cur_node->flags |= COND_NODE_FLAGS_TUNABLE;
-				cur_state =
-					cond_evaluate_expr(pol, cur_node->expr);
-				if (cur_state == -1) {
-					printf("Expression result was "
-					       "undefined, skipping all"
-					       "rules\n");
-					continue;
-				}
-
-				to_be_appended = (cur_state == 1) ?
-							 cur_node->avtrue_list :
-							 cur_node->avfalse_list;
-
-				if (tail)
-					tail->next = to_be_appended;
-				else
-					tail = decl->avrules = to_be_appended;
-
-				/* Now that the effective branch has been
-				 * appended, neutralize its original pointer */
-				if (cur_state == 1)
-					cur_node->avtrue_list = NULL;
-				else
-					cur_node->avfalse_list = NULL;
-
-				/* Update the tail of decl->avrules for
-				 * further concatenation */
-				while (tail && tail->next)
-					tail = tail->next;
 			}
 		}
 	}
@@ -3276,10 +3261,10 @@ int expand_module(sepol_handle_t *handle, policydb_t *base, policydb_t *out,
 	avrule_block_t *curblock;
 	int repeats = 0;
 
-	/* Append tunable's avtrue_list or avfalse_list to the avrules list
-	 * of its home decl depending on its state value, so that the effect
-	 * rules of a tunable would be added to te_avtab permanently. Whereas
-	 * the disabled unused branch would be discarded.
+	/* Flag the cond_node of tunables, so that the rules of avtrue_list
+	 * or avfalse_list of a tunable, depending on its state value, would
+	 * be added to te_avtab permanently. Whereas the disabled unused
+	 * branch would be discarded.
 	 *
 	 * Originally this function is called at the very end of link phase,
 	 * however, we need to keep the linked policy intact for analysis
diff --git a/libsepol/tests/policies/test-expander/tunable-base.conf b/libsepol/tests/policies/test-expander/tunable-base.conf
new file mode 100644
index 000000000000..dd0f123fc852
--- /dev/null
+++ b/libsepol/tests/policies/test-expander/tunable-base.conf
@@ -0,0 +1,44 @@
+class file
+class dir
+
+sid kernel
+
+class file { read write }
+class dir { read write }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( h1 dom h2 );
+')
+
+tunable tun_on true;
+tunable tun_off false;
+
+type tun_src_t;
+type tun_tgt_t;
+
+allow tun_tgt_t tun_src_t : file read;
+
+# Only the branch selected by the default value of a tunable is effective,
+# unless tunables are preserved. Both branches must remain in the base.
+if (tun_on) {
+	allow tun_src_t tun_tgt_t : file read;
+} else {
+	allow tun_src_t tun_tgt_t : file write;
+}
+
+if (tun_off) {
+	allow tun_src_t tun_tgt_t : dir read;
+} else {
+	allow tun_src_t tun_tgt_t : dir write;
+}
+
+type sys_isid;
+role sys_role;
+role sys_role types { sys_isid tun_src_t tun_tgt_t };
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/test-expander-tunables.c b/libsepol/tests/test-expander-tunables.c
new file mode 100644
index 000000000000..4684dda27784
--- /dev/null
+++ b/libsepol/tests/test-expander-tunables.c
@@ -0,0 +1,167 @@
+/*
+ *  This library is free software; you can redistribute it and/or
+ *  modify it under the terms of the GNU Lesser General Public
+ *  License as published by the Free Software Foundation; either
+ *  version 2.1 of the License, or (at your option) any later version.
+ *
+ *  This library is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ *  Lesser General Public License for more details.
+ *
+ *  You should have received a copy of the GNU Lesser General Public
+ *  License along with this library; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ */
+
+#include "test-expander-tunables.h"
+#include "helpers.h"
+
+#include <sepol/handle.h>
+#include <sepol/policydb/policydb.h>
+#include <sepol/policydb/conditional.h>
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+#include <CUnit/Basic.h>
+
+extern int mls;
+
+static unsigned int tunables_count_avrules(const avrule_t *rule)
+{
+	unsigned int count = 0;
+
+	for (; rule; rule = rule->next)
+		count++;
+
+	return count;
+}
+
+static int tunables_has_bool(const policydb_t *p, const char *name)
+{
+	return hashtab_search(p->p_bools.table, name) != NULL;
+}
+
+static uint32_t tunables_perm(const policydb_t *p, const char *tclass,
+			      const char *perm)
+{
+	const class_datum_t *cladatum;
+	const perm_datum_t *perdatum;
+
+	cladatum = hashtab_search(p->p_classes.table, tclass);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cladatum);
+	perdatum = hashtab_search(cladatum->permissions.table, perm);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(perdatum);
+
+	return UINT32_C(1) << (perdatum->s.value - 1);
+}
+
+/* The permissions that avtab allows tun_src_t on tun_tgt_t for tclass. */
+static uint32_t tunables_allowed(const policydb_t *p, avtab_t *avtab,
+				 const char *tclass)
+{
+	const type_datum_t *src, *tgt;
+	const class_datum_t *cladatum;
+	avtab_key_t key;
+	avtab_ptr_t node;
+	uint32_t perms = 0;
+
+	src = hashtab_search(p->p_types.table, "tun_src_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(src);
+	tgt = hashtab_search(p->p_types.table, "tun_tgt_t");
+	CU_ASSERT_PTR_NOT_NULL_FATAL(tgt);
+	cladatum = hashtab_search(p->p_classes.table, tclass);
+	CU_ASSERT_PTR_NOT_NULL_FATAL(cladatum);
+
+	key.source_type = src->s.value;
+	key.target_type = tgt->s.value;
+	key.target_class = cladatum->s.value;
+	key.specified = AVTAB_ALLOWED;
+
+	for (node = avtab_search_node(avtab, &key); node;
+	     node = avtab_search_node_next(node, key.specified))
+		perms |= node->datum.data;
+
+	return perms;
+}
+
+/*
+ * Expanding a base must add the effective branch of its tunables to the
+ * unconditional rules of the expanded policy only. The base itself has to
+ * keep both branches under the tunable, so that it can still be written,
+ * or expanded once more with tunables preserved.
+ */
+void test_expander_tunables_base_intact(void)
+{
+	policydb_t tun_basemod, expanded, preserved;
+	sepol_handle_t *handle;
+	avrule_decl_t *decl;
+	cond_node_t *cond;
+	unsigned int num_avrules, num_conds = 0;
+	uint32_t file_read, file_write, dir_read, dir_write, perms;
+
+	if (test_load_policy(&tun_basemod, POLICY_BASE, mls, "test-expander",
+			     "tunable-base.conf"))
+		CU_FAIL_FATAL("Failed to load policy");
+
+	if (link_modules(NULL, &tun_basemod, NULL, 0, 0))
+		CU_FAIL_FATAL("Failed to link base module");
+
+	decl = tun_basemod.global->branch_list;
+	num_avrules = tunables_count_avrules(decl->avrules);
+
+	/* tunables discarded: only the effective branches, unconditionally */
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(NULL, &tun_basemod, &expanded, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	file_read = tunables_perm(&expanded, "file", "read");
+	file_write = tunables_perm(&expanded, "file", "write");
+	dir_read = tunables_perm(&expanded, "dir", "read");
+	dir_write = tunables_perm(&expanded, "dir", "write");
+
+	CU_ASSERT_FALSE(tunables_has_bool(&expanded, "tun_on"));
+	CU_ASSERT_FALSE(tunables_has_bool(&expanded, "tun_off"));
+	perms = tunables_allowed(&expanded, &expanded.te_avtab, "file");
+	CU_ASSERT_EQUAL(perms, file_read);
+	perms = tunables_allowed(&expanded, &expanded.te_avtab, "dir");
+	CU_ASSERT_EQUAL(perms, dir_write);
+	CU_ASSERT_EQUAL(expanded.te_cond_avtab.nel, 0);
+
+	/* the base still has every rule where it was declared */
+	CU_ASSERT_EQUAL(tunables_count_avrules(decl->avrules), num_avrules);
+	for (cond = decl->cond_list; cond; cond = cond->next) {
+		CU_ASSERT_EQUAL(tunables_count_avrules(cond->avtrue_list), 1);
+		CU_ASSERT_EQUAL(tunables_count_avrules(cond->avfalse_list), 1);
+		num_conds++;
+	}
+	CU_ASSERT_EQUAL(num_conds, 2);
+
+	/* tunables preserved: both branches, under the booleans only */
+	handle = sepol_handle_create();
+	CU_ASSERT_PTR_NOT_NULL_FATAL(handle);
+	sepol_set_preserve_tunables(handle, 1);
+
+	if (policydb_init(&preserved))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	if (expand_module(handle, &tun_basemod, &preserved, 0, 0))
+		CU_FAIL_FATAL("Failed to expand policy");
+
+	CU_ASSERT_TRUE(tunables_has_bool(&preserved, "tun_on"));
+	CU_ASSERT_TRUE(tunables_has_bool(&preserved, "tun_off"));
+	perms = tunables_allowed(&preserved, &preserved.te_avtab, "file");
+	CU_ASSERT_EQUAL(perms, 0);
+	perms = tunables_allowed(&preserved, &preserved.te_avtab, "dir");
+	CU_ASSERT_EQUAL(perms, 0);
+	perms = tunables_allowed(&preserved, &preserved.te_cond_avtab, "file");
+	CU_ASSERT_EQUAL(perms, file_read | file_write);
+	perms = tunables_allowed(&preserved, &preserved.te_cond_avtab, "dir");
+	CU_ASSERT_EQUAL(perms, dir_read | dir_write);
+
+	sepol_handle_destroy(handle);
+	policydb_destroy(&tun_basemod);
+	policydb_destroy(&expanded);
+	policydb_destroy(&preserved);
+}
diff --git a/libsepol/tests/test-expander-tunables.h b/libsepol/tests/test-expander-tunables.h
new file mode 100644
index 000000000000..8f4e861a171c
--- /dev/null
+++ b/libsepol/tests/test-expander-tunables.h
@@ -0,0 +1,22 @@
+/*
+ *  This library is free software; you can redistribute it and/or
+ *  modify it under the terms of the GNU Lesser General Public
+ *  License as published by the Free Software Foundation; either
+ *  version 2.1 of the License, or (at your option) any later version.
+ *
+ *  This library is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
+ *  Lesser General Public License for more details.
+ *
+ *  You should have received a copy of the GNU Lesser General Public
+ *  License along with this library; if not, write to the Free Software
+ *  Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA  02110-1301  USA
+ */
+
+#ifndef __TEST_EXPANDER_TUNABLES_H__
+#define __TEST_EXPANDER_TUNABLES_H__
+
+void test_expander_tunables_base_intact(void);
+
+#endif
diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expander.c
index 21463acb7b57..eb2a381fe10a 100644
--- a/libsepol/tests/test-expander.c
+++ b/libsepol/tests/test-expander.c
@@ -38,6 +38,7 @@
 #include "test-expander-roles.h"
 #include "test-expander-attr-map.h"
 #include "test-expander-alias.h"
+#include "test-expander-tunables.h"
 
 #include <sepol/policydb/policydb.h>
 #include <sepol/policydb/expand.h>
@@ -361,5 +362,10 @@ int expander_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "expander_tunables_base_intact",
+				test_expander_tunables_base_intact)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

