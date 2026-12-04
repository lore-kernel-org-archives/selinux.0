Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422953;
	b=Pe3F9L9Ff+ANMhgNGp9r7id66NMZoa7aHp8EZIcC4X5o+cq2QvH7F0u+IlFTmzTKboBO
	 w5qkVfvFAJt/EO51fqlVXemGNmo0QZP6tLFFl6UIbP7uzY6ufrfGMdYBcWbpOq7Z7n2ar
	 6LhhVmo6idZhZWD6AivslqLVBxk0875PIoUxkQQNwJ88g4+fYK3jcaZgjgC91oENMQw+Y
	 TOLuIboEs4C6zsz6SFZxdlq4kkd5jWy+vl5XuNS/Ph4WwOscMqsrMJ48NzgvPLNSiq0CC
	 FcmI4gDerZSiGD5TxYPjPkqtJCU59e7p43gluwnc/VBXqCl09PO2x+mBFd5iY+k1qtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422953;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=xlvwSIOYOE6mXoIRJea5eDq+8MQpW+fvaMx0fBQYgNM=;
	b=LdxxqJeemWtSYloukTx+Q3H+gpi4nkdERvtjuDjSdSN2Jcj9Wpq5aQ2Wqy2VIpxbeA+u
	 L01jK++h2MsLRstQbLvooZUuPMVuEuv7/GJ04P8tnW9u1WQW7H4gfnp4aDh0yz586twxo
	 T+pp07U4eRheMLV60apDHrvW2oFrlT8FjjboUd9WNUgj5gUfSEuAtwe+7DZwoBcXlb1J0
	 9ALoIqb77cMcjkoZeJbXxp/mOUSrn4PtPdwbQtMO9yfzu3LUnyee5v5ubISE+87bJi4jE
	 p3JiZknldkdLsnxk2fXIc5tyuTai5zufQCxzr+jzyiJTCmB8d/DYVTL1umEBiSUzj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fdn2rILG;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC12606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 22:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC12606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Fdn2rILG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796422952;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xlvwSIOYOE6mXoIRJea5eDq+8MQpW+fvaMx0fBQYgNM=;
	b=Fdn2rILGhjOLFsT20wTSTR4Uyakfx9lnCXNFQutP1bX2B0ObVxV0W9QNBBIWvvSxMlPKXS
	2QFkfzvJZM5sLC5ReWwUiVZPPVDAyTt7HwzfejgjcCHADZ9jd7nXnk2wFWXkt/p5Bz1u78
	ehqxwXUoAM/68qdP0kzkTRDD7NczxOI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-360-Lxye_la4PHm9XFw_8QLKpg-1; Fri,
 4 Dec 2026 22:22:29 +0000
X-MC-Unique: Lxye_la4PHm9XFw_8QLKpg-1
X-Mimecast-MFC-AGG-ID: Lxye_la4PHm9XFw_8QLKpg_1796422948
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5F10F195C59F;
	Fri,  4 Dec 2026 22:22:28 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 708571955E90;
	Fri,  4 Dec 2026 22:22:27 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [PATCH 3/3] libsepol: keep alias identity in module requirements
Date: Fri,  4 Dec 2026 22:56:44 +0100
Message-ID: <20261204222139.1488541-4-vmojzis@redhat.com>
In-Reply-To: <20261204222139.1488541-1-vmojzis@redhat.com>
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

When linking a binary policy module, copy_scope_index() translated the
required scope bitmap through module->map.  alias_copy_callback() maps an
alias to the type it aliases so that rule operands use the primary type,
so a require { type alias_t; } was turned into a requirement on the
primary type.  A block that declared the primary type could then satisfy
its own requirement on the alias and stay enabled, unlike the monolithic
compiler and the CIL path.

Add a separate required_map that is populated alongside map.  Types and
all other symbols are mapped the same way in both, but an alias keeps its
own value in required_map so that is_id_enabled() sees the alias name.
Aliases of the TYPE_TYPE form share their primary's value and cannot be
told apart from it, so they keep the primary mapping.

copy_scope_index() now uses required_map for required scopes and map for
declared scopes.

The typealias-link suite covers this case: the only alias declaration
lives in a disabled optional block, so the optional block that requires
the alias and declares its primary must be dropped along with its allow
rule.

Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
Co-authored-by: DeepSeek V4.1 Flash
---
 libsepol/src/link.c | 47 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 7 deletions(-)

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index 270258d4..5af78aea 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -43,6 +43,10 @@ typedef struct policy_module {
 	policydb_t *policy;
 	uint32_t num_decls;
 	uint32_t *map[SYM_NUM];
+	/* Requirements keep a type alias's own value while map maps it to the
+	 * alias target, so that a requirement on an alias is not mistaken for a
+	 * requirement on the type it aliases. */
+	uint32_t *required_map[SYM_NUM];
 	uint32_t *avdecl_map;
 	uint32_t **perm_map;
 	uint32_t *perm_map_len;
@@ -94,6 +98,7 @@ static void policy_module_destroy(policy_module_t *mod)
 	}
 	for (i = 0; i < SYM_NUM; i++) {
 		free(mod->map[i]);
+		free(mod->required_map[i]);
 	}
 	for (i = 0; mod->perm_map != NULL && i < mod->policy->p_classes.nprim;
 	     i++) {
@@ -327,6 +332,8 @@ static int class_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 
 	state->cur->map[SYM_CLASSES][cladatum->s.value - 1] =
 		new_class->s.value;
+	state->cur->required_map[SYM_CLASSES][cladatum->s.value - 1] =
+		new_class->s.value;
 
 	/* copy permissions */
 	state->src_class = cladatum;
@@ -428,6 +435,8 @@ static int role_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	}
 
 	state->cur->map[SYM_ROLES][role->s.value - 1] = base_role->s.value;
+	state->cur->required_map[SYM_ROLES][role->s.value - 1] =
+		base_role->s.value;
 	return 0;
 
 cleanup:
@@ -527,6 +536,8 @@ static int type_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	}
 
 	state->cur->map[SYM_TYPES][type->s.value - 1] = base_type->s.value;
+	state->cur->required_map[SYM_TYPES][type->s.value - 1] =
+		base_type->s.value;
 	return 0;
 
 cleanup:
@@ -593,6 +604,8 @@ static int user_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	}
 
 	state->cur->map[SYM_USERS][user->s.value - 1] = base_user->s.value;
+	state->cur->required_map[SYM_USERS][user->s.value - 1] =
+		base_user->s.value;
 	return 0;
 
 cleanup:
@@ -665,6 +678,8 @@ static int bool_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 		base_bool->flags = booldatum->flags;
 	}
 	state->cur->map[SYM_BOOLS][booldatum->s.value - 1] = base_bool->s.value;
+	state->cur->required_map[SYM_BOOLS][booldatum->s.value - 1] =
+		base_bool->s.value;
 	return 0;
 
 cleanup:
@@ -710,6 +725,8 @@ static int sens_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 
 	state->cur->map[SYM_LEVELS][level->level->sens - 1] =
 		base_level->level->sens;
+	state->cur->required_map[SYM_LEVELS][level->level->sens - 1] =
+		base_level->level->sens;
 
 	return 0;
 }
@@ -751,6 +768,8 @@ static int cat_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	}
 
 	state->cur->map[SYM_CATS][cat->s.value - 1] = base_cat->s.value;
+	state->cur->required_map[SYM_CATS][cat->s.value - 1] =
+		base_cat->s.value;
 
 	return 0;
 }
@@ -971,6 +990,13 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	/* the aliases map points from its value to its primary so when this module 
 	 * references this type the value it gets back from the map is the primary */
 	mod->map[SYM_TYPES][type->s.value - 1] = base_type->primary;
+	/* A requirement has to keep the alias's own value so that requiring an
+	 * alias is not confused with requiring the type it aliases.  Aliases of
+	 * the TYPE_TYPE form share the primary's value and cannot be told apart
+	 * from it, so they keep the primary mapping. */
+	if (type->flavor == TYPE_ALIAS)
+		mod->required_map[SYM_TYPES][type->s.value - 1] =
+			base_type->s.value;
 
 	return 0;
 
@@ -1650,11 +1676,13 @@ static int copy_identifiers(link_state_t *state, symtab_t *src_symtab,
 }
 
 static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
-			    policy_module_t *module, link_state_t *state)
+			    policy_module_t *module, link_state_t *state,
+			    int required)
 {
 	unsigned int i, j;
 	uint32_t largest_mapped_class_value = 0;
 	ebitmap_node_t *node;
+	uint32_t **symbol_map = required ? module->required_map : module->map;
 	/* copy the scoping information for this avrule decl block */
 	for (i = 0; i < SYM_NUM; i++) {
 		ebitmap_t *srcmap = &src->scope[i];
@@ -1664,16 +1692,16 @@ static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
 			continue;
 		}
 		ebitmap_for_each_positive_bit(srcmap, node, j) {
-			assert(module->map[i][j] != 0);
-			if (ebitmap_set_bit(destmap, module->map[i][j] - 1,
+			assert(symbol_map[i][j] != 0);
+			if (ebitmap_set_bit(destmap, symbol_map[i][j] - 1,
 					    1) != 0) {
 				goto cleanup;
 			}
 			if (i == SYM_CLASSES &&
 			    largest_mapped_class_value <
-				    module->map[SYM_CLASSES][j]) {
+				    symbol_map[SYM_CLASSES][j]) {
 				largest_mapped_class_value =
-					module->map[SYM_CLASSES][j];
+					symbol_map[SYM_CLASSES][j];
 			}
 		}
 	}
@@ -1747,9 +1775,9 @@ static int copy_avrule_decl(link_state_t *state, policy_module_t *module,
 
 	/* then copy required and declared scope indices here */
 	if (copy_scope_index(&src_decl->required, &dest_decl->required, module,
-			     state) == -1 ||
+			     state, 1) == -1 ||
 	    copy_scope_index(&src_decl->declared, &dest_decl->declared, module,
-			     state) == -1) {
+			     state, 0) == -1) {
 		return -1;
 	}
 
@@ -2316,6 +2344,11 @@ static int prepare_module(link_state_t *state, policy_module_t *module)
 			ERR(state->handle, "Out of memory!");
 			return -1;
 		}
+		if ((module->required_map[i] = (uint32_t *)calloc(
+			     items, sizeof(uint32_t))) == NULL) {
+			ERR(state->handle, "Out of memory!");
+			return -1;
+		}
 	}
 
 	/* allocate the permissions remap here */
-- 
2.56.1

