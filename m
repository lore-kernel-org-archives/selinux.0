Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422941;
	b=rPrPTRQOJCWHggZgnBoWLrTt8bAV80BxF0vgjNIaZls5RFLphMJoh2fMDKu2e7DyAn7l
	 jsxIJbw2ZeW6FAFHj52ObOn9lWVWXhfVzYFHoBuhBbfTBxv0s18lzO6ph49zmHmUShItI
	 lLMxJJopdV1IysbLtIX4Q9SnBmTCuS/gGeks6bOdLOWpusQZQulDppQ9kTCGXwvUNEeWG
	 gDtEOqXqD5ghrwXUVZcpq4nw4vsToEWTLTQ7pgDSGM+/1cPXLwi3cqp3sNb2lZ/8MUlO4
	 T7nGAMtJr+aiY0vF1VIeCFr+j4XW8w/OkBfD8JQmQsBCfFQnFtY6yZEST0dNVcln9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422941;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Fnike0oQ4xR/DdHpdhfMknR5bE3AHKu/fmbgLy516p0=;
	b=EFHwu5zYTk4Rk6pkEn1ea1u5oA4di8H/n9Kl2vAYm2g+L4iVYuAfQDO6moJZ95FGQ6DL
	 3gPG14PLnPiauLrTJ+6Fhgo1PSq+irbTSeV0FHQrmeRNsu0LXozkxA6F1Z/rEIRkY1r9E
	 W2njrcYRGortfOC5lR1c3T6h4FJClTCuyA50kJLM67pCrFgLZoJ5t4ReopQcCZI+bp3RY
	 b0ISqJwapqag10zrjMJ1vECGangwVc5SmmW1//MKf6g8TTN6c8DoLfeSq2Q3fBsBkEbwP
	 t2LduJxZRJ9GPCYG0wSe2UcHC3nFcaAWFfBToY0xdXluFMu00BAiVIWk1aSIJ5rq4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sa8FkKGJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18171606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 22:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18171606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sa8FkKGJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796422941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Fnike0oQ4xR/DdHpdhfMknR5bE3AHKu/fmbgLy516p0=;
	b=Sa8FkKGJEooXvzml0jSZuEeddHa9nDouv2GtxoQ7+LLK2n7gySEVW4outSewvRma+Exl3m
	GviR2YItTu86isOkhJqQYvA/uDLZpTzCsY+YMdW63vmBGCXj2qrGvbXpg1v0sR5eJTP6/x
	WCiskUUXw0P8Z7+DlSqNRV2vXIVYWWU=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-615-aRElSXMNPvKvXmCWh1QcEA-1; Fri,
 4 Dec 2026 22:22:18 +0000
X-MC-Unique: aRElSXMNPvKvXmCWh1QcEA-1
X-Mimecast-MFC-AGG-ID: aRElSXMNPvKvXmCWh1QcEA_1796422937
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2BD0618BC7F2;
	Fri,  4 Dec 2026 22:22:17 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3F5931955E90;
	Fri,  4 Dec 2026 22:22:16 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: [PATCH 1/3] libsepol: resolve type aliases by their last declaring block
Date: Fri,  4 Dec 2026 22:56:42 +0100
Message-ID: <20261204222139.1488541-2-vmojzis@redhat.com>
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

is_id_enabled() checks the enabled block's declared bitmap to decide
whether a type is available.  That works for types and attributes, which
may be declared more than once and are made available by any enabled
declaring block.

An alias is different: it cannot be declared more than once, not even
with --multiple-decls, and its declaring block is kept at the end of the
scope list.  The only bit the current alias lookup finds in the declared
bitmap belongs to the primary type, set by add_aliases_to_type() when it
passes the primary's value to declare_symbol().  That records the
typealias statement as a declaration of its primary, which is wrong: it
lets a block satisfy its own requirement on the primary type even though
no enabled block declares it.

Resolve aliases by checking the last block in the scope list, the
pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
and categories.  Also stop recording aliases in the declared bitmap in
declare_symbol(), so a typealias statement no longer masquerades as a
declaration of the aliased symbol.  symtab_insert() keeps the declaring
block behind the blocks that require it, so the last-block rule holds for
the required-before-declared case.

Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
Co-authored-by: DeepSeek V4.1 Flash
---
 checkpolicy/module_compiler.c |  5 ++++-
 libsepol/src/avrule_block.c   | 11 +++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/checkpolicy/module_compiler.c b/checkpolicy/module_compiler.c
index 07f2b3bd..a11ebd15 100644
--- a/checkpolicy/module_compiler.c
+++ b/checkpolicy/module_compiler.c
@@ -193,7 +193,10 @@ int declare_symbol(uint32_t symbol_type, hashtab_key_t key,
 		return ret;
 	}
 
-	if (ebitmap_set_bit(decl->declared.scope + symbol_type,
+	/* Aliases (dest_value == NULL) are not declarations of the symbol
+	 * they alias, so they must not be recorded in the declared bitmap. */
+	if (dest_value != NULL &&
+	    ebitmap_set_bit(decl->declared.scope + symbol_type,
 			    *datum_value - 1, 1)) {
 		return -3;
 	}
diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
index 7293b6fc..b0ba08c7 100644
--- a/libsepol/src/avrule_block.c
+++ b/libsepol/src/avrule_block.c
@@ -170,6 +170,17 @@ int is_id_enabled(const char *id, const policydb_t *p, int symbol_table)
 
 		if (!type)
 			return 0;
+		/* An alias cannot be declared more than once, and its declaring
+		 * block is kept at the end of the scope list.  The declared
+		 * bitmap does not record alias declarations, so only that last
+		 * block matters. */
+		if (type->flavor == TYPE_ALIAS ||
+		    (type->flavor == TYPE_TYPE && !type->primary)) {
+			decl = p->decl_val_to_struct[scope->decl_ids[len - 1] - 1];
+			if (decl != NULL && decl->enabled)
+				return 1;
+			return 0;
+		}
 		/* The scope list can also contain requirements. Only an enabled
 		 * declaration can make a multiply declared type available. */
 		for (i = 0; i < len; i++) {
-- 
2.56.1

