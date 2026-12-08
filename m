Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748201;
	b=wMO50Tf1bgXrATlDsJECfqGSsoo+jRsBUg6v+57CkvrDX98sFWjUtartVX5LlLi+1ZCA
	 gSTJcVBZILOa+TW45Fzm+oc3k938WtBKOF5D+jd0hqkZwcbUsSEqu3C3F32c9n7y/v6/b
	 bHZ557xviCcOtv8sV/73U0wdYqvg/KAli9KXAJfXJry5CmuX458lC4wjAg4WuOMEB4lE5
	 ldEHfQZp7d9gAEuhJ6fMozfgdGXwgTYnySBi8MNTUueCgi3lXib2Shj7FwirQ/HulCvRz
	 Khl0drLpyDHpfRDEhfC6B7t6IwieNWlf6qjWiOjDQLYb9Xe9RLiXXDMGY2wu5CNwc6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IACjNHCt+U/B1lIGlpl68of3CKlYWj6MJqr3+l/yQTg=;
	b=TjZPQJ0Tj5A7tLi/7Cu2Zx5Ll/VsVN6Di/tSxY0APQy/RoDziel+2+pLTQTnPDMPPz6a
	 MFT8NoTPmIvsjX5OP19uIE5stUgj9VPxe1iH33tA04LCQAioX+0r32fojypnuaCk3JBxd
	 m5Rw5g5Da5nUGU3w+vUCkVvfigiIc8aVQtX9ly2oUJMszHynPGVxJfgofDgiJ6z9FhoQu
	 Ew64TiO336FbRtx8f8c6FrV6i4pflJNYGsR+yP989UFiAu/cuBVz5trLPYZN64XfObILy
	 2DeZ5+Hu36W5KJ+d+QDJ2JcezBgDmE2Qs/0c64VzJ0YCaTmNU8wE+ND5twZnKrlBfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2iKCCc;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C6A606A333
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 16:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uJ2iKCCc
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f22a8515eso3539185a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 08:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796748200; x=1797353000; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IACjNHCt+U/B1lIGlpl68of3CKlYWj6MJqr3+l/yQTg=;
        b=uJ2iKCCcw8bcl8A8L0fdJMlWBulBZzVjw8/HCsOUjPmoo9hLlXqk0HYG6b8fP3pl4R
         P/e4Vqq8FGcU1Qq5eftMu9WW18FLR3qyg3OwDpMPconhZl7aWYiwARsVr0CEX3gEkQXA
         N8YvDScDHOYDaXAKwi9MGofw4lShiIi4Q1GucQYKn+5WA5HL3nPdwwaJkFbxF+1kLoTX
         piFi/AWiFs5o0qIVvy1KElifLljuvUmLc5eVc+2++KlzC0DWHygkVpu5yeQUFURnks7Q
         7b0jTYgE/1WS6/qyjiMsJ1Ek6bp7VRlBpL/Jgb0VqCYrzIUaUEIxqCD2PVrC4TlYKY4Q
         tyJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748200; x=1797353000;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IACjNHCt+U/B1lIGlpl68of3CKlYWj6MJqr3+l/yQTg=;
        b=MbTmiGfNgDk34ccABDqZvnvYUJhekeOeDlUwl+WQzZ2gTlJ3hzQ72xtqEwVHEhpEkw
         7b675yovlbccPOkfK7XdjD4MTRRMaFe4vuqazX9Kbuy9HS7UfonwW03xOqY/IRbCgPFF
         byO6ocehsT7OzJLxWf+6Muum47Ef529lKhF/MV38mFTs6YxaUbifJZk4ND1YoqvSdtVU
         mVoemaN/oUA1Ezhnx5laCLxtpcmUVkQOUHhKKpBXArtPCvQB8t9dulloXkm5T2jlIhf5
         7VHuyUDVKepJuGQMb6eeDXXSVFK0UgaKhWj28JZWsfT8231ag3tJHjsGr6C/UJJRCMud
         mweQ==
X-Gm-Message-State: APuU4Z+qVAAxjtJWG6VEzTj65fMHd+ZQwfH6tDM6GLqV1NF4MavrbCYs
	8rxqAtQeJJRhV0k68HNAiHZrIWBwwjTFnCAw38PWlnDbPPOEucO+VSvB5EYcEtVW
X-Gm-Gg: AZFdTZdBXWaHJh5mK6uWM6KWtRsgFnm0CmY7+Zj9vDB2lM9bxu/bDN3m8WPfZrS6PQd
	lX9YlQc8VlHlzXDo3nT3OZzCccg2JfwT2louGDC5uPBJ/SMCS17OWuWJHPfuV0TSItJ7IIfwTeP
	YUVwJCcivYuv5q1FN6DpeWGxw9GRgFhI8pkkV5HpBVnn9V4C3QbT7ptNfvSOcxKBdl9wWesTSsR
	uG5qoLkcEzWZ/kAXHx+7jxNMtqHsNErvLH11RsarvzAbUSCB621qIXn6GO6hADQIRjvXbZzqfUs
	z2hVqv3j2+ojvjhCEzoNsMREBlPnwPMUiMjcnijz3OxBGS8S2NDLeqQCsJ6DFQa+GCuPiz9iDt0
	nyS6iqHiFQnU/kH8Wfc/Ia0+e5rceRKAnvr3W+UnoRdyJxSwwMJa0rvPMVR509jHqZa7lxxv/4k
	Tf+aBsjVzXJaa5tdjIqre61lSpKG4ALYxhQeLVgcMiQxPOqKU2Bq2QU4CPiM4XDAGnoP5m4x/uN
	uJmvYweurHcq3JB2ZNeE8v0ErJWqEu8DZlYEfgxly3H6RSeI8VuHSn9e+aL42SD1nOc7O4WYKhO
	P1Lq50vJIpsyaJ38Sobs1HN9zMtwFYYSoBwSafQLInaRbGj8scoYrAdO5rLjG//T/2tbenQWfBr
	50X/dUizcZ/SQYoXg2GI54udtutQ5g7M+JEBQjbWKtK42Zl7EHm2pl1z+8MY6nBqIPxcPN08DUU
	u/THFJzV9tFT4luAK/bLp0NbjP0Edbkx/DA0KqrpI/DTZC6g==
X-Received: by 2002:a05:620a:6c88:b0:93e:8c7a:bbf7 with SMTP id af79cd13be357-94ac2ea7744mr19406785a.10.1796748199774;
        Tue, 08 Dec 2026 08:43:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f517550sm1216506285a.39.2026.12.08.08.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:43:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2] libsepol: preserve base alias identity in module requirements
Date: Tue,  8 Dec 2026 11:42:53 -0500
Message-ID: <20261208164252.26358-2-stephen.smalley.work@gmail.com>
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

A base type alias can share the numeric value of its primary type.
Using that value in a module requirement loses the identity of the
alias.

Copy requirements after all rule operands have been mapped. Give a
required shared-value alias its own value and keep its primary type in
the existing modular alias representation. The normal reindex then
makes the alias available for dependency checking.

Populate the module map even for an existing alias with the same
primary. Leave duplicate declaration checking to the scope copy.

Reference: ANT-2026-LNFBDO9W
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
v2 fixes the code formatting.

 libsepol/src/link.c | 74 ++++++++++++++++++++++++++++++---------------
 1 file changed, 50 insertions(+), 24 deletions(-)

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index b63c883f..6124a51b 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -29,6 +29,7 @@
 
 #include <stdlib.h>
 #include <stdarg.h>
+#include <stdbool.h>
 #include <stdio.h>
 #include <string.h>
 #include <assert.h>
@@ -950,23 +951,15 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 				    state->cur_mod_name, id, target_id);
 				return -1;
 			}
-			/* error checking */
-			assert(base_type->primary ==
-			       mod->map[SYM_TYPES][primval - 1]);
-			assert(mod->map[SYM_TYPES][type->s.value - 1] ==
-			       base_type->primary);
-			return 0;
-		}
-
-		if (base_type->flavor == TYPE_ATTRIB) {
+		} else if (base_type->flavor == TYPE_ATTRIB) {
 			ERR(state->handle,
 			    "%s is an alias of an attribute, not allowed", id);
 			return -1;
+		} else {
+			base_type->flavor = TYPE_ALIAS;
+			base_type->primary = target_type->s.value;
+			base_type->flags |= target_type->flags;
 		}
-
-		base_type->flavor = TYPE_ALIAS;
-		base_type->primary = target_type->s.value;
-		base_type->flags |= target_type->flags;
 	}
 	/* the aliases map points from its value to its primary so when this module 
 	 * references this type the value it gets back from the map is the primary */
@@ -1650,7 +1643,8 @@ static int copy_identifiers(link_state_t *state, symtab_t *src_symtab,
 }
 
 static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
-			    policy_module_t *module, link_state_t *state)
+			    policy_module_t *module, link_state_t *state,
+			    bool required)
 {
 	unsigned int i, j;
 	uint32_t largest_mapped_class_value = 0;
@@ -1671,10 +1665,21 @@ static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
 				/* The map leads from an alias to its primary
 				 * type, but a block that requires an alias
 				 * depends on the declaration of the alias. */
-				const type_datum_t *type = hashtab_search(
+				type_datum_t *type = hashtab_search(
 					state->base->p_types.table,
 					module->policy->p_type_val_to_name[j]);
 
+				if (required && type &&
+				    type->flavor == TYPE_TYPE &&
+				    !type->primary) {
+					if (state->base->p_types.nprim ==
+					    UINT32_MAX)
+						goto cleanup;
+					type->primary = type->s.value;
+					type->s.value =
+						++state->base->p_types.nprim;
+					type->flavor = TYPE_ALIAS;
+				}
 				if (type != NULL && type->flavor == TYPE_ALIAS)
 					value = type->s.value;
 			}
@@ -1757,15 +1762,8 @@ static int copy_avrule_decl(link_state_t *state, policy_module_t *module,
 		return ret;
 	}
 
-	/* then copy required and declared scope indices here */
-	if (copy_scope_index(&src_decl->required, &dest_decl->required, module,
-			     state) == -1 ||
-	    copy_scope_index(&src_decl->declared, &dest_decl->declared, module,
-			     state) == -1) {
-		return -1;
-	}
-
-	return 0;
+	return copy_scope_index(&src_decl->declared, &dest_decl->declared,
+				module, state, false);
 }
 
 static int copy_avrule_block(link_state_t *state, policy_module_t *module,
@@ -1959,6 +1957,26 @@ static int copy_module(link_state_t *state, policy_module_t *module)
 	return 0;
 }
 
+static int copy_module_requirements(link_state_t *state,
+				    policy_module_t *module)
+{
+	avrule_block_t *block;
+	avrule_decl_t *src;
+
+	for (block = module->policy->global; block; block = block->next) {
+		for (src = block->branch_list; src; src = src->next) {
+			uint32_t id = module->avdecl_map[src->decl_id];
+			avrule_decl_t *dest =
+				state->base->decl_val_to_struct[id - 1];
+
+			if (copy_scope_index(&src->required, &dest->required,
+					     module, state, true))
+				return -1;
+		}
+	}
+	return 0;
+}
+
 /***** functions that check requirements and enable blocks in a module ******/
 
 /* borrowed from checkpolicy.c */
@@ -2508,6 +2526,14 @@ int link_modules(sepol_handle_t *handle, policydb_t *b, policydb_t **mods,
 		}
 	}
 
+	/*
+	 * Assign separate values to required base aliases only after all
+	 *  modules have finished mapping their rule operands.
+	 */
+	for (i = 0; i < len; i++)
+		if (copy_module_requirements(&state, modules[i]))
+			goto cleanup;
+
 	/* re-index base, for symbols were added to symbol tables  */
 	if (policydb_index_classes(state.base)) {
 		ERR(state.handle, "Error while indexing classes");
-- 
2.56.1

