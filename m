Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757995;
	b=dJnfRyF1tTFlFIeyL6QmpqlGfL9Ly6Yj2U4NF8Cz+PnbtDy1tfH0ipzq4SO7z5dQaPbD
	 lGS2Efe4oJXIci7BwIJETcZbaoNp72lh5aLIyrThqGjg20zhkNrYQbZgg3G2L7oaWKyTo
	 1NFxn1eMWyjth+eObaCu3rRD/eR0xHcTuv1V9UxHFAc4eQrjjRNMZ4x2qV/5ljX7kZyls
	 gj22+5Gy8M2Haf1YAjnAly5KqVEIJM3ldVfDWPA4l6qC2owfzepcH0sV4lrdLvcKPCuIc
	 3dhYRx476bPwSayGOJ2KUfxAOw98dgeFgkWI0beFtEBRMJVltd4AZHVVkNgbwtcPAfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t3ZKI1YWAH2g8FsZG0tWDkGKm5dfpZxJ2uG56LdHkxQ=;
	b=RwbrcgBJtJoCoOrnl2Utglvb03mMU+G/gjPbI9X599Q1eaf2t65Q5r7RX2pGOu2cRGGN
	 jOYDnlU03wsqzN2T+YNbuW8j/4Ja1w2v2zmouMLo6vXpzianROtIrcsVMo4+TCXDk+9dw
	 qFDBv0H23amXMpTLCFkx5QB4pEcg42FCT2JNyRXWlnbeJ9pRNk971sfeC4CfsKHCszW77
	 6WWwfZaQhTrzPnRHprZsAYmmkVkohyChy1u5WFHrzZgXJyO4jdstcJA2isa7lDZ78Bx8F
	 qcWSb+kaNp2tzL8ANQsn9R61ZGCF1+xs+WvflmYfWJaSjJ8InrO9TYvxNMs5dBvpqtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYNpr1YP;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D57606A333
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0D57606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SYNpr1YP
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94961bfe1a0so15016085a.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:26:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757994; x=1797362794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t3ZKI1YWAH2g8FsZG0tWDkGKm5dfpZxJ2uG56LdHkxQ=;
        b=SYNpr1YPf8YFc8c4jB45O1cJK2gusZ4+wFoDGfSJuwq4U1f+QCcJYvBDiHZWYg3jgc
         Z1upcEGzKSr/00S0wY4p1ISXZ3dpWagX2+ySGyBt4R2h5eYSeJR2lrg2wkhE/x0PkHXa
         GUCs/IRisL+Y4HkTjLDmoYRjiY4/xjt1dMcW5OsbdwfX2rBqTPWeTgNf5onTV0Utlq3G
         OyPrZ+5ujpt8qJQmUk3lZj9S5pTAgmXnSu9ZE0oILgCFyg+H/BTSaDyY2MXfZBeOyXVk
         HKLdmU1OibnIDEz6/grwgoDf1OIU695I7UOLB2xTw2Oz8D58Em44BRK8MJW+nQy2UMAB
         tF6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757994; x=1797362794;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t3ZKI1YWAH2g8FsZG0tWDkGKm5dfpZxJ2uG56LdHkxQ=;
        b=q4Yt30jLU4U2zx695C73GOl5hAwUmS9koLjE3gw5XdiGf9t/u5FT7k6XZwFyUkPteT
         jiBuXINDcFFtxol7hraLlY47iSymL/2MRlNFr/p1W5Tj/krxjcjnMLoepp7xcGgiN2Lp
         r9GXj9HXKo7HL3ARSZiQsvONIKptzPIOJTCRb6ye+cmCoheQzSuvrvqYaxC3A2bjo7hN
         UCKyY1y1nC6NlAh4dFsKy4O0qOF4++VjH8lkZfC+47fSzDeELRl3xx9HOGG3NFrKdiMp
         8Ea5dSkzz8LR8On9pqPZIitwElMjsdHl+Y3rR+2oCGO+vG5kVqoo98Z+cTvDZ6dgNO5n
         a6Yg==
X-Gm-Message-State: APuU4Z9B465MYTlk9N7DQoZcjva95lu4cbOztCi9Nw5BfMyEw/PFL5D/
	75vkh9DBR7K54YifoOXFpfOwkBzZ8gXy5iS7ihaC/nF3OR8aq55kuH0odBIqcCad
X-Gm-Gg: AZFdTZd3LOeqTy+RN2un7Fotzywg4g3dfJNMF9VIKLkmo6rk0/t0v5IwdNd/gVjMcvT
	igy4vFLyNsxaJJkJpsYGioRp88Q6ykzs4DSaKPHe0MINelBDg+/LZyxdUqbbB+8Eig4mvxWUcfM
	5ooAu4lkwbyihdhYPOgZjPo+i2rj2ovGbblLUCVHjfhHIvhUAeZ7gG1jh8iHB4GhYO5O9rX77PZ
	eKIyYKJVL8IlCofBbhDjWJD5c+nYSpCYSA+Ihv/95F3JskkxRNFgIjB5nq8Uv2bN6Z3yZaayX4h
	ZbkzcA4ACtAV1zN2Ze9X16SGQNJwJfA0potZopgg2VkY1iuz/Psu+PQLAtqFhDVFpzT4jV2lIW8
	9sJbgqiUtm5jDaJ4Oo25M/EP7A0+cphvs5zknlepceN7zmab+gFwLn+exv55dFR59PkxOIiT2oe
	hW8HsTIwXm3nMmajQhiaDQY0OHtWWA+aprEhRtl6DAqa60Dgzi3S1dhLEpE6/9UEDwxUlCHLa4g
	gDVbcyOYKLUuvLXiEngkrU7CUwj8XhM52QOpt5ZoNrsPJMEy938oVR0L1LrQ2G0wYpMeQfVf42U
	RUsncl8URkg/OMZYE43CHd5URry2yaLwL8xWLRySzV0/1VBRNjJ0dqS+2SLeAja5bX/m3KCS/vo
	IFep+0b4nDiyIIsDaUiuzOuySg182gocb1rpms7aQg2e+ozrRPLxpHAzzcTh1i2qBRA8hxnvxnp
	0rdNBI28ueQafOpZamooTjDqG/Vu/RRDGMNVj8465N2IanHQ==
X-Received: by 2002:a05:620a:2890:b0:949:c271:8a93 with SMTP id af79cd13be357-94ac2ef87a2mr103826885a.27.1796757993800;
        Tue, 08 Dec 2026 11:26:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm1249035785a.33.2026.12.08.11.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:26:33 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	joe@nall.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/3] mcstrans: account only for categories handled by a modifier word
Date: Tue,  8 Dec 2026 14:26:14 -0500
Message-ID: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-4APNIGAN
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstrans.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 20b074cd..54d7383b 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -1728,6 +1728,15 @@ static char *compute_trans_from_raw(const char *level, domain_t *domain)
 							continue;
 						}
 
+						/* skip words that contradict the level */
+						if (!ebitmap_contains(
+							    &l->cat,
+							    &w->normal) ||
+						    ebitmap_match_any(
+							    &l->cat,
+							    &w->inverse))
+							continue;
+
 						/* if only unhandled bits are different */
 						if (ebitmap_or(&temp,
 							       &w->normal,
@@ -1763,9 +1772,11 @@ static char *compute_trans_from_raw(const char *level, domain_t *domain)
 				ebitmap_destroy(&nothandled);
 
 				if (currentWord) {
-					if (ebitmap_xor(&bit_diff,
-							&currentWord->cat,
-							&bc->level->cat) < 0)
+					/* a word handles only the bits it sets or clears */
+					if (ebitmap_or(&bit_diff,
+						       &currentWord->normal,
+						       &currentWord->inverse) <
+					    0)
 						goto err;
 
 					if (ebitmap_cpy(&temp, &unhandled) < 0)
-- 
2.56.1

