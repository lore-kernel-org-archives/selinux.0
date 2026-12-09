Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832481;
	b=ce1AVpsltI45H5QRvpTmDFose0olFVlilF9dXZ8r03YnJS4etCGPCHJP/zmvEof5unn2
	 Ra3zl/HLwRTn0DV2FzRERisEqZJu1TME5dJhjRXwajo8s1NejWh1RvNu5zR3t5ixh4qBr
	 QkykPq401sR+7+hAd7nw4GF7L6+B5X3lU9tdFgIGzqyiOp4RbxVeIQvsb1AdpxzwT6rXe
	 GGALBIATpl2XsrZ4Dv7XusnIaF8R0UHnb6yyPvucS+muJ7ORj2Q1baXfg/SelTNrLw/cu
	 RQZcUOUhNyLjz7nKSYoVygEGP9qxubbDykRGpOp2dl4H156lflPOaoyOo1A81gFnVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6VQycDF14R8Tan/LJHQVTtofu0B62WQow5gdcvTenoU=;
	b=l6mLL+6Q5kdsCrYY+0UaxR3LLHBZn2EQDEBCswUZ47NTVQN2g4rTrfSVB2/SQ3+vRg+p
	 5gFgmuCAUY/Dkjdalvq4uQ8eQELyJ5s7QCfMSmv5MUmzT/mM4H4T3LYVxRy40kY9Fydwn
	 hU79jwGaEHY5jAX9hZ3xjgGYyTslce9tRYseNRM91N83ylZfPODs86vlxL1Dys/WLWJLX
	 ZDstTIqYkG236QgI4Gr2WN2DTE9tjNPTTmxLuz0yXAhwSJA+dR7KsSCO17vwhh834bS6c
	 1SU3jZTbZSywjKm4rJWyPcKh83mjX3k+Jne1vyp8Zlh5ebaMrOTvbQQnXMRJ3YyTRBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STbScB24;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E19A0606A32D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 16:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E19A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STbScB24
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f3c616c84so93468685a.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 08:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832480; x=1797437280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VQycDF14R8Tan/LJHQVTtofu0B62WQow5gdcvTenoU=;
        b=STbScB24rDPyO3Zy4u24U66ikSHO21b3v1qtI6/x5UX9NBEoLYkNZihi3XqMN6Zhbh
         8QFRjQnpTv7aLaRTxSdxICCHUDHolyu7op1Af91sITGuh7b4NU2qOVoUYaRGJgDKI3FJ
         iAiH18sFozUZ5MoEJjKI4kXZLB1VydwBJlFjVGCQqTTHTzz3WdrqTSXY5yIbdajFcNef
         9/TVXxngtf6vG4T6bq8O1dCoNl6ybSU7zvGa4egHu79+JzOLKc0GgOEmgcAh9C4fhNWK
         LFO5g/Tz2KO0gLeX9x4+JbV4G6GzKfKybbedbY4fvGrUQSuqxBJGVZzqGvQpBmFiUW/X
         T2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832480; x=1797437280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6VQycDF14R8Tan/LJHQVTtofu0B62WQow5gdcvTenoU=;
        b=yyThYdZLSDwoAhj3S9kTmSyUdzQOKNHk1WJp2qwnww9sNWCCsOKq9nEh/9s2Zz3gWH
         Fwb751nwAMNkLtUP4VbHS4kLndbBhOEdHP90nV/Gddyw60Eo84cHX6WfNk9TFfQXH9ob
         ThXTR5GTKfkFqKKu70qAr0YnZdULtOrLX9xDC42z5cAH7c7y57IUl/oB9fbQeCkBcWsx
         bOu1po1vn9gk6Ow9NdaDZklr6h2wmwSfQ1mLHZUXu8asVZXRvdCBGqf77YxfTdSwEOc7
         bWi9Am+PEagW3/nLspfuUdde3q4r4ttxOd99oydJ3aiO86/F4Hex2kyKhEjWAl+EZvKr
         UTwQ==
X-Gm-Message-State: APuU4Z/kKTiFevOccBOkEswftLly8EJK13aFZd5cr6kqGM9weZlGpYm0
	aPxfjQ+CX+cVWRaBxpfsQVDG+/X5jPHaxEvSvLzDqtVYoXhrjd6leUmqvE6FGwk8
X-Gm-Gg: AZFdTZcvQs4pk6oBd9hEUbaWrAP1h5apSJSgmErNXo/0AK7ASqxI9if0f5eti1qWz1O
	wU+PMbKKRiOj9q5KxXJpzDPlJSOUcS6P81BNox315EZcAE5b2j6uUDO5Fc/X7/S06Tz3FdW3Mo9
	tj7xQ6fCODCBsHkkUzNkNE/rLpRRHQ0WHXD2jQtPGn1BuMX8QU8K0JsfH6RBBCrD1w5N9HWbj2e
	5hg92cQmbG4Kai0tbihqDmHVD+JgTvKciHT3ntyUALWVyR2eyZv/bS8bndqmcZfvo7w8RfmkIjW
	W3KVur2buXXg6TQRpVc1Dgyh4yWmC2uvJoEMPWEppWsYbVUEQ4+Nnt0g+Ydx8jC0jx/nfAm3s0q
	O2nB8vrfKkp4BSSSPJNpIpGzxNpFYP2E+dveM3rS4BcFvCKMzXRCLCtOpa38w8zfbd9UUjZCqG9
	5Ej4R+q+wuZ4cZz7bxDojkVh/SbpQRmvoVop0UpSECZ3EUYXbOmOcrOFHDnrSBideQrMGwVz2kF
	iAHkrDDUEvz9DbzUV5yAj4ctWZuEryhbZaKrn3QpW859pmI8SyyKanrrITVmeu1Ghi/hnXgDwlJ
	n6LkAIh4camjzhgnzFcmUbVg3HlOBkGqXmEtSgXIWNBzv3xC36Dbe5nOQVmfIDp+e+hGowr/3Lk
	pR4IBmGxabTKnxk1ALmq8U4NndmrHVJ0kzRckS5hN7WmHdNAhO3aVGJRCUDMjujvBrcRGslB5R8
	zYv80cKU1Bu5GqXaUgV6g9LsctpxzuQvJTGUKDQ1KnTWGTUw==
X-Received: by 2002:a05:620a:489a:b0:94a:552a:bccf with SMTP id af79cd13be357-94ac2fa5433mr553245785a.78.1796832479731;
        Wed, 09 Dec 2026 08:07:59 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4426df4sm210008185a.18.2026.12.09.08.07.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:07:59 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/2] libselinux: avc_audit() passes scontext/tcontext/tclass/permissive to the log callback directly instead of appending them to the full 1024-byte buffer
Date: Wed,  9 Dec 2026 11:07:43 -0500
Message-ID: <20261209160745.18110-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-DE4NVEP7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c | 34 ++++++++++------------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index e9def111..bfb1282f 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -685,30 +685,12 @@ static void avc_dump_av(security_class_t tclass, access_vector_t av)
 	log_append(avc_audit_buf, " }");
 }
 
-/**
- * avc_dump_query - Display a SID pair and a class in human-readable form.
- * @ssid: source security identifier
- * @tsid: target security identifier
- * @tclass: target security class
- */
-static void avc_dump_query(security_id_t ssid, security_id_t tsid,
-			   security_class_t tclass)
-{
-	avc_get_lock(avc_lock);
-
-	log_append(avc_audit_buf, "scontext=%s tcontext=%s", ssid->ctx,
-		   tsid->ctx);
-
-	avc_release_lock(avc_lock);
-	log_append(avc_audit_buf, " tclass=%s",
-		   security_class_to_string(tclass));
-}
-
 void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	       access_vector_t requested, struct av_decision *avd, int result,
 	       void *a)
 {
 	access_vector_t denied, audited;
+	const char *permissive = "";
 
 	denied = requested & ~avd->allowed;
 	if (denied)
@@ -734,13 +716,17 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	avc_suppl_audit(a, tclass, avc_audit_buf + strlen(avc_audit_buf),
 			AVC_AUDIT_BUFSIZE - strlen(avc_audit_buf));
 
-	log_append(avc_audit_buf, " ");
-	avc_dump_query(ssid, tsid, tclass);
-
 	if (denied)
-		log_append(avc_audit_buf, " permissive=%u", result ? 0 : 1);
+		permissive = result ? " permissive=0" : " permissive=1";
 
-	avc_log(SELINUX_AVC, "%s", avc_audit_buf);
+	/*
+	 * The callback may have used all of the space left in the buffer,
+	 * so do not append the query and the result there, where they
+	 * would be truncated.
+	 */
+	avc_log(SELINUX_AVC, "%s scontext=%s tcontext=%s tclass=%s%s",
+		avc_audit_buf, ssid->ctx, tsid->ctx,
+		security_class_to_string(tclass), permissive);
 
 	avc_release_lock(avc_log_lock);
 }
-- 
2.56.1

