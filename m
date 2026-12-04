Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391055;
	b=1kwjJi7ir3o1AcP6sxX28DpSWV0APbtEIf4EQoa19FeCuG5N2nP8a7Je4W5WbI/fUaIu
	 +eIA3okw4oqsQsNy+igH2TsbjV5ChISx7yOwE6V5fSw6X3PyB5t6KWruFqzn0Eh4WtQxQ
	 vaTJktcY21GANHry6XwDclCIQD9ajlc2pPsQRcmYISlZqdufLVBR6I1dECW8gLiT+GEdM
	 PjLBGOu2e0KaKG1NuteRM8/6CgIA9uhl376wSlD+UKMWO/Ajf5Vgf1mB184hOD9FS9/Dn
	 FEyd9s8g/TyYEbKswad0mu8PwWzz3lYA+TskXeMlfJdrEkesVUolWTb0PwSOfqfqm6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391055;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=zcmjh6tOC7HKXb5GbGrEVslhIJ+DTCGplSQhtDVDRcY=;
	b=oZY6B43eqzhO85gloQMBR/h+6mPeUCa5RWnzqqcRSnhcikXf4fjky9MPYErz/rOQByuy
	 m9g+FlOP/zvp/cBkPLYIDj1E35JMFUU7mEnzPmLBMT7wTjcwZZ8r96C9YVD/aj4CPMmCg
	 qtzUMHQmkLPr7/rJGnOVOH7fXT/bhAve/Eixtx05X9MSRoOe4aVlOrajsVdwnCAcV2W7+
	 gMcZ5LyLqPGjK7XMY7XAkcY3lhSmQ4kxntrgqfHqZZhjQEB2ej2Wn1sPX5foDMIa/9xSd
	 ksVZEzzkA7hNkZqEBrc6lKc+MMJLoACoWpv+EO4v1FChb3NkEqDegbgPvm0Lgd+p0JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gB9cm1E4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF66606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EF66606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gB9cm1E4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796391055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=zcmjh6tOC7HKXb5GbGrEVslhIJ+DTCGplSQhtDVDRcY=;
	b=gB9cm1E4qtQAE8NR9Fm+Z/0Cb76xnqMBuDW5sNKj6y/5SGUmHDixhu/6IEWsTIG9gM8Jx6
	tOM4AhFMqky2k8dTbRYsbsl8cn4xrVbaFV7FBceC6711tyA0iMZdGEeUJWef9eLogGhMDv
	UImMRQKU6ijCt+tuYHAb617D6YWw5tQ=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-78-wEcox6IzNOWsuPODoKTeRA-1; Fri,
 4 Dec 2026 13:30:51 +0000
X-MC-Unique: wEcox6IzNOWsuPODoKTeRA-1
X-Mimecast-MFC-AGG-ID: wEcox6IzNOWsuPODoKTeRA_1796391051
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id EF437190E4AA
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:30:50 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 449D518019CB
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:30:50 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Subject: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
Date: Fri,  4 Dec 2026 14:30:17 +0100
Message-ID: <20261204133043.1270852-1-vmojzis@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

is_id_enabled() checks the enabled block's declared bitmap to decide
whether a type is available.  A TYPE_ALIAS datum has its own s.value, but
its declaration is recorded in the bitmap under the primary type's value,
so looking the alias up by its own value always misses and a required
alias is reported as missing at link time.

Use type->primary when the symbol is an alias and keep type->s.value
otherwise.  The all-scope declared bitmap check stays unchanged, so
declarations in disabled optional blocks still do not enable a type.

Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
Co-authored-by: DeepSeek V4.1 Flash
---
 libsepol/src/avrule_block.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
index 7293b6fc..8282a667 100644
--- a/libsepol/src/avrule_block.c
+++ b/libsepol/src/avrule_block.c
@@ -166,17 +166,21 @@ int is_id_enabled(const char *id, const policydb_t *p, int symbol_table)
 
 	if (symbol_table == SYM_TYPES) {
 		const type_datum_t *type = hashtab_search(p->p_types.table, id);
-		uint32_t i;
+		uint32_t i, value;
 
 		if (!type)
 			return 0;
+		/* An alias has its own s.value, but its declaration is recorded
+		 * in the declared bitmap under the primary type's value. */
+		value = (type->flavor == TYPE_ALIAS) ? type->primary :
+						       type->s.value;
 		/* The scope list can also contain requirements. Only an enabled
 		 * declaration can make a multiply declared type available. */
 		for (i = 0; i < len; i++) {
 			decl = p->decl_val_to_struct[scope->decl_ids[i] - 1];
 			if (decl && decl->enabled &&
 			    ebitmap_get_bit(&decl->declared.scope[SYM_TYPES],
-					    type->s.value - 1))
+					    value - 1))
 				return 1;
 		}
 	} else if (symbol_table == SYM_ROLES || symbol_table == SYM_USERS) {
-- 
2.56.1

