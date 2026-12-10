Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907709;
	b=kL+M+qeBn3ol7xWEW/G32EMw5zaoha/zSFsKsfyNsdHg5kYLn9Bw4zE1nfpnmkQZrBUW
	 2F/J83w0kKrHY4mIIp5+J19xO8vXZ2tBs/HnMtfWGh3S4M/1XBWGo2JUnq/xiIF6lO9mr
	 jRceKZQAnAP9YGjrweADSYroJD/+hIgfah0udvRd1ifcQWjqjNGbb2Z90BhlH39MLDzol
	 i5lP7esV9kVOsiHVG1FT3wLA2zpyGp9BYjZ2lApklYUtpWLUYm8jTSqj4F3YEja/bDKzL
	 ERjYDqA5ryKRouF2xfXMt08nbHkgQ2S3/ROL8Vt78A5ifNT6RzSn79peteHibEAHZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMELy1Iu/+1fultGqAcNYjO+Sre4X261apLD3s7GUnc=;
	b=vMsue2+XDS3ZzIvwmGKtXqAG6L8SUJwEBn4iWU7TYtsR3v+0jnvAkSO461hBb6VCFsjh
	 jGovk7IuAxZOuWTzV8dN4x5UdB9Tv0OhtvajGQJf+BkFdeOLtTipZvMu88BdGo3Evm+Cs
	 EUMv87xq3SngVs3TsS+WgfId9W0oSDdQ5TC+E7gMnrl0cDvmd0ia5DZPneYP1sZi2q6CD
	 Xdvf+MC3rW1Vk+LsO0bSaUiU4iUROE0XQczhBPi2lBrgS+3svwzhNYhOhswrd4dMrf9lE
	 kMYGHy00L4iSstiaCwoCyrs1OU92hcGehACBGQ1p+rwCdyheb8PWYmHP569/rn0oCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8HnRCQH;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D4F606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 13:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D4F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8HnRCQH
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92123971d1bso18905786d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 05:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907708; x=1797512508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMELy1Iu/+1fultGqAcNYjO+Sre4X261apLD3s7GUnc=;
        b=N8HnRCQH4e/SrAnKmUS9RdpNtOQDfROWzB+sOgewfzJN2EcJWPnu22XqxWb9wYnaMp
         /vkPtJTnqXuOZLwOBkceilTwr9caBPkwW/EUbTnGj/ppv32DyGGErEVlzoSpRNmrpiRu
         Lu0QxIQXfaJQH1zB1w9CC936qntzsODDlr+U3GGCaDvIRKQ3iSeZjt7cqK43HIW4N7ui
         OKWZ48ar0QK8ClJCnz+Eo/d142ivOSzV9fmjH/hjK7Ab6XmlqkJjvnQxSfa+quveFLEj
         7eIWIGwFycJBydsPFmuiOnU4y3fxIdfkXp+zO8qCeMJY+4tRlDwbp8RIM9bLkrcRl7Cr
         6NAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907708; x=1797512508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMELy1Iu/+1fultGqAcNYjO+Sre4X261apLD3s7GUnc=;
        b=CRRWdF1x1NBbSlifbgNh19TkslhQ9oKaXtQ3mMd0CogpVjDAaFktQVbN2SYIkOevi7
         KIAreRwmPpDr3fHqFeszbGPz7Z2etyC4Isns56cjkXLQmUgQ/klB3AS5tTpg5huD5kyf
         iCZuRxYrSDEZTp0q+29D1lQjBVuFr/hnZydUp9uiy/EeOpkxqQAPllR7lFpLDlmFNcR8
         4FpJ2HEEUSpXzvBysdvBNA4IrlFhxCSP+oMeJFWv+/H9QwLkJyAS38NsSWqQ4dyXrN/8
         uADWPbz05CyaqKU5jbMBARunmEktvnHt9qlkpdstWx50uUIwWfcPWA88PviMUrc27K1Z
         wj/g==
X-Gm-Message-State: AB4q+uGE378WSOJdGOxdDq88TQfWMSxrmzpQ1mJrVV1BMMO2LopUB18L
	bLmlfO8kMrZzrC9Msv/PPflwZTyHsJVtxnE7Y739KOic8cLHPrO1D7kAtcRrm2HA
X-Gm-Gg: AZFdTZcFd+oxqrbVZ/jbU4SN0KQoORaKNJV9It/s4i42MrMVqUGK1ewGKE28uFbTjQg
	ZCA80Xqkk+qg4GmCedTJ0bFUxsZuoBMQYfauAUAQGv0uUCuxTjSM8ACv8Zqf+n64QG/+xzfUdIF
	ANCUSoVRYxWEd5ZYxC0I8j6RgpV5JlL/h95ftd5yVeyiv/+VkIsHC2ZlKBNo94tNU3nCVFwkLuF
	CMi1XPZtqilq14QrUBBdUPeE/x+RCqrKErn2vFZv6FZ3yaHhsjVwmLyIK0aV4Fn8ixPimzNQQn2
	6Mx4vqwET4dPyqFvSezGpJ26vkTeUQID1mG3IQPXf3ej1TSiwq2gwlpcTJi4DbZCF1tpQcCWflA
	5cVugqyUOG43myVm3NrJgMhJkljIelBP8wQNsGpNYU9NvdFTwIsH9VEFOkJTs6Cx3lhSySqiB+d
	pLSOc52guIi9GppPi+cq3jgdCvDQmb9rADl0zkR93GMsx+8HtvIHvNeh6gjWJxIQ0B1SzxInKHD
	bIMctNjuimE+Sygf/Xea5dUMyUh8rzXiTv5BrpyxgWXL6xxAavBuv7lkYtJMI5IMe8DoQgucd8S
	MAvB0R/zQikCRD716sqDt7ZOj451pP718TdzOfipSN0VmkwSO0uF2os9KxuRs3fS20GSBdZsLsn
	D4shtqbBqt6LCpBFeXR1VWmsNmoTu6yoVg61cEsb+LuatRcYEmgJYSrc/qqfIGUPC/sw3XFZuJ4
	tjs0da7hoOZe2Ay/Y2+CEPCh5tLFOB7g71Pz5CP5RcH50NBzE=
X-Received: by 2002:a05:6214:20c7:b0:919:557c:f0a1 with SMTP id 6a1803df08f44-923c36bb204mr95202506d6.24.1796907708351;
        Thu, 10 Dec 2026 05:01:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c313fd54sm40778716d6.16.2026.12.10.05.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:01:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/2] Revert "libselinux: avc_audit() passes scontext/tcontext/tclass/permissive to the log callback directly instead of appending them to the full 1024-byte buffer"
Date: Thu, 10 Dec 2026 08:01:32 -0500
Message-ID: <20261210130132.23189-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210130132.23189-1-stephen.smalley.work@gmail.com>
References: <20261210130132.23189-1-stephen.smalley.work@gmail.com>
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

This reverts commit 270d89ed7f752cb6f318efd7ff5a9e21050b9349. On
further review, this could break external users of libselinux that
hardcode assumptions about the overall buffer size based on the
longstanding libselinux internal limit. This change also altered the
locking discipline around accessing sid->ctx in a manner that could
break some users. Apologies - I should have caught this before merging
it originally.

Reference: ANT-2026-DE4NVEP7
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c | 34 ++++++++++++++++++++++++----------
 1 file changed, 24 insertions(+), 10 deletions(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index bfb1282f..e9def111 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -685,12 +685,30 @@ static void avc_dump_av(security_class_t tclass, access_vector_t av)
 	log_append(avc_audit_buf, " }");
 }
 
+/**
+ * avc_dump_query - Display a SID pair and a class in human-readable form.
+ * @ssid: source security identifier
+ * @tsid: target security identifier
+ * @tclass: target security class
+ */
+static void avc_dump_query(security_id_t ssid, security_id_t tsid,
+			   security_class_t tclass)
+{
+	avc_get_lock(avc_lock);
+
+	log_append(avc_audit_buf, "scontext=%s tcontext=%s", ssid->ctx,
+		   tsid->ctx);
+
+	avc_release_lock(avc_lock);
+	log_append(avc_audit_buf, " tclass=%s",
+		   security_class_to_string(tclass));
+}
+
 void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	       access_vector_t requested, struct av_decision *avd, int result,
 	       void *a)
 {
 	access_vector_t denied, audited;
-	const char *permissive = "";
 
 	denied = requested & ~avd->allowed;
 	if (denied)
@@ -716,17 +734,13 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 	avc_suppl_audit(a, tclass, avc_audit_buf + strlen(avc_audit_buf),
 			AVC_AUDIT_BUFSIZE - strlen(avc_audit_buf));
 
+	log_append(avc_audit_buf, " ");
+	avc_dump_query(ssid, tsid, tclass);
+
 	if (denied)
-		permissive = result ? " permissive=0" : " permissive=1";
+		log_append(avc_audit_buf, " permissive=%u", result ? 0 : 1);
 
-	/*
-	 * The callback may have used all of the space left in the buffer,
-	 * so do not append the query and the result there, where they
-	 * would be truncated.
-	 */
-	avc_log(SELINUX_AVC, "%s scontext=%s tcontext=%s tclass=%s%s",
-		avc_audit_buf, ssid->ctx, tsid->ctx,
-		security_class_to_string(tclass), permissive);
+	avc_log(SELINUX_AVC, "%s", avc_audit_buf);
 
 	avc_release_lock(avc_log_lock);
 }
-- 
2.56.1

