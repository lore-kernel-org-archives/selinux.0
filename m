Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747612;
	b=Cx4U6w3JOFXKM0AZSt8kAmnSjE5c+vTUcpxLEGSk6YHEJg//638Q/1R/0wK4N1z5ygNj
	 AyLkSv7UuGIbjI4Y59r2fzRbAhEPBMHcO6/+2bFdJBp1pZsa8VmJFyakZiN6TSX6sPJ+J
	 hqr90RGA9suKf1wmij++bftMqn38mA+wG2Ad7gz183V9dSYjBcczNdjcoaJFbbcZkuBrs
	 qKVOM6R1bsUINuz3FpE+KUD9pS0DiKMN4KRBKlvkWBqYY3pA0z843Q23+kpVdFTHwkzzj
	 uujyy1iw98XI0DJtPQzHOZRV21YCpO8Gn1wJJUpxA1hyjClI7Cgfpi4gtTRgPTsgGZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=po57ULXxyAqGbesAfPVmGqqOOrw9bAJy3ll0+zyPFoY=;
	b=5b0yDhvka3cUmXnydgTY4QZ2sXhPOlq+XiNAGuFpvuy0IGTHzEjjxOMJPMi7wKB8tIs4
	 fSAwyLmnjJvHfhwUs9o4LwLQMydBddyrbNrHEmc/Usptp/nLJw0wfiKveFapL8HHH7ANv
	 0xj3NYpEZrSrYBmy+dwhAkWAV38kl1aClSDwRYwUldQkEZG1qPt4m5e420yhmYofWpGPy
	 Ff5pOkttGhpE6U7zbQre9mSFhi9y50v2pJrkq93LUXSsXxX3kmXdTtK+MuqcnQh3yMw+D
	 MJ5XLUSp9YYiKK7ShoWp0+wus1CjjiM1+B9g/8gNHuSMYWce27HWcNmRGj+6Ely5s1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfUgvgVM;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B87606A330
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 16:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B87606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfUgvgVM
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949680e6d82so3438585a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 08:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747611; x=1797352411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=po57ULXxyAqGbesAfPVmGqqOOrw9bAJy3ll0+zyPFoY=;
        b=ZfUgvgVM1WavdKA57I9gnN6WE/23lUM/bL4LJennPC900Nk1sEVsaxMdwW6Z0ZoCg0
         RoEoaBgIcYEi8XnVZbcn/AdJduAjsiHd2LSgoYQjYhXXk5XzlShR+FspwpmW9FoB4ygF
         oG5V2K07UftQ1spdAdgckRBqKo3hDG7FgEkP4Dvz4EAyhyU8fq5TO9KFTdMd2aSdXW6Y
         3TuOqLK/FUliTKL88vhBN+uVeiAn3mvI9p+nDd44je+R6LVBUzRC6BTG5k61BZuG69bm
         zbqa8x4TZSzVnqQUCy27kZLEjbyLW9gamO7e2U1R5UUSDrD36CiRjpcFz2Ou0FEie81h
         f3sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747611; x=1797352411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=po57ULXxyAqGbesAfPVmGqqOOrw9bAJy3ll0+zyPFoY=;
        b=l8FCMWVYHc2qh+/PdVmt3b8I1essbkUsx24j0+aP9rIXLwck53Tgd1wI55Bt9C8ZBg
         kVF5yoM52vpNMhpCiTSZMQaBRMUzY7PpYeddJkBSmFmWUDwiuZBQLQFjyg1YtIDcwisH
         X77KmyqcfnM2JvY+BdyHaCsX4WcfY8Pq3A89sMMlRQiPuMKceH9jhkCAQHCxbVkVXacZ
         N3EslCvrkGhLFTMUb2dC/JvmEcAcFgFETmdqo225FhMOjvloyExcc2mTB9cJ5Ml0/Uky
         4KWDBa8DsuIiDfzo1BtzBej52LGs3A/NcfpE8vYIT3V9H9+UPM2Va7XBvWvC8axLBoey
         wE1Q==
X-Gm-Message-State: APuU4Z85USzoj/TFkjsitX1mE5/pP1BUoO0OUeBZVENlzDHhP0HJr04G
	g6rC4bokdu7QQSx1y/Bnt6JfqdnouvibdaICiNFNhUhXdJgkqRiow8w3BM765cg/
X-Gm-Gg: AZFdTZc7aoyHycdAXuDGpP8cZqjn1HqM5JJRMsWza0owl8uLMWYQ2BmBKPUFQFR9M5y
	/jQfftz6oooQuSh0ILRj+woEbDguWSK5EenZbJ7qRWyrksHmhdC7mgux0BCAY3Oqr91NSV8iYCF
	zdwF/2tYoNMOsymllNkcr+yt9o1SMMXkEZvTbDpC29U5ZUxz1ME4UgMS9zyvraUl5QQrHr2+7Gw
	9mQkulot+UyWBmPHTCBaSCFjWT8jypv2WAmwzd2wJ4sHC7Bw4qC9f6SIAzoFK/Ce7GXi0HwjaEF
	81qIw6imlQ8/5b3s1lCLtVosA807HDhG8VquBJ7oFKz+JOwKhS4SsfE7c3vyORje8wW5bf46q0P
	Jfy3ZIX5tFXchHNN9kz/rECD9ni4KYDePJK5DIFCqhV/xuMK6QZ0lZXM6YSR2eHKykXm5mA7OWQ
	zYeTb6wsxwBHKG48Jzk2ViD2BfQT1zywZwRF9gagjzHwhi9Kpjmfkv31jjXVoXGhCd3ubzprkCy
	/9itkrrjyCGT13QxjO946fT4wTebJmHN27G9Ufox0X+mabUyJu6T0W4kYCgSacKU3dKu+FxNU76
	FVSHS71aNxR+ETwYQTknuoZ1SGQ2X0W0HUG3mASMBV97ecEiiKY6ZG0PRB69ckMzzBhO60oIJ3X
	rhox8FjC+OvN/RW/3xAHJVAg8ssSbuJ7PmWJd8Gqi9fJ7ff30PDL+76lwAiOAVHBnxKheGKT7JN
	6btKyVnHlX/5Vv0GPq6huLrQNwT1FijrSfl0CX0kIZwRGJh4BACFTA0rsnZj0eGmSoer4=
X-Received: by 2002:a05:620a:4495:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94ac2e71818mr17389285a.34.1796747611328;
        Tue, 08 Dec 2026 08:33:31 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94abb11b3basm124549585a.5.2026.12.08.08.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:33:31 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] libsepol: preserve base alias identity in module requirements
Date: Tue,  8 Dec 2026 11:32:57 -0500
Message-ID: <20261208163256.26191-2-stephen.smalley.work@gmail.com>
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
This patch is relative to the earlier 7-patch series.

 libsepol/src/link.c | 69 +++++++++++++++++++++++++++++----------------
 1 file changed, 45 insertions(+), 24 deletions(-)

diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index b63c883f..2ce027ee 100644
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
@@ -1671,10 +1665,18 @@ static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
 				/* The map leads from an alias to its primary
 				 * type, but a block that requires an alias
 				 * depends on the declaration of the alias. */
-				const type_datum_t *type = hashtab_search(
+				type_datum_t *type = hashtab_search(
 					state->base->p_types.table,
 					module->policy->p_type_val_to_name[j]);
 
+				if (required && type && type->flavor == TYPE_TYPE &&
+					!type->primary) {
+					if (state->base->p_types.nprim == UINT32_MAX)
+						goto cleanup;
+					type->primary = type->s.value;
+					type->s.value = ++state->base->p_types.nprim;
+					type->flavor = TYPE_ALIAS;
+				}
 				if (type != NULL && type->flavor == TYPE_ALIAS)
 					value = type->s.value;
 			}
@@ -1757,15 +1759,8 @@ static int copy_avrule_decl(link_state_t *state, policy_module_t *module,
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
+	return copy_scope_index(&src_decl->declared, &dest_decl->declared, module,
+				state, false);
 }
 
 static int copy_avrule_block(link_state_t *state, policy_module_t *module,
@@ -1959,6 +1954,24 @@ static int copy_module(link_state_t *state, policy_module_t *module)
 	return 0;
 }
 
+static int copy_module_requirements(link_state_t *state, policy_module_t *module)
+{
+	avrule_block_t *block;
+	avrule_decl_t *src;
+
+	for (block = module->policy->global; block; block = block->next) {
+		for (src = block->branch_list; src; src = src->next) {
+			uint32_t id = module->avdecl_map[src->decl_id];
+			avrule_decl_t *dest = state->base->decl_val_to_struct[id - 1];
+
+			if (copy_scope_index(&src->required, &dest->required, module,
+						state, true))
+				return -1;
+		}
+	}
+	return 0;
+}
+
 /***** functions that check requirements and enable blocks in a module ******/
 
 /* borrowed from checkpolicy.c */
@@ -2508,6 +2521,14 @@ int link_modules(sepol_handle_t *handle, policydb_t *b, policydb_t **mods,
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

