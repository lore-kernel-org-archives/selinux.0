Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.48.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427050;
	b=TGr/ydOQpF7v4ObmkCpM3yIdKt06/rpypz0kKC5Ucph2uImHTBkuLp36TK83l2Om4WBk
	 y91nd+6fXff0GbEnXuuqtAvR4GgORWBRsYOdIUWVqwviyHdelfMtS4ExIcLUYI3AEgXjV
	 5m+PjqmzVr9U6iLCx4YIGT5gOusd30zcSCL9GgeDNCodTQe5FVlY86PUi15OM/igKSSuu
	 mQNCCEQX9Z6h9oS8zJRrJwWqcHeogOb2UFj/f1fgDlgex1lIWu5UezO0CKNS22Zw9T3DK
	 3y4sPYf+hZTrFgk/6yRm1NlbiEB/xevkrlqQ8M4yMPDaXCRJEELf3e6UoiGk7vH9GtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427050;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zr+UqzEI00cHh0rARYtmn/2cLEHWQYfTqMDcM7TMg8Y=;
	b=poH2+4Prq1sL2pt96QYSpH2r9mlrFEzhptrCxhcuc8qkerAtO9qnMWqXDcYiIvOUn++b
	 wxgaBXBLVtztEmEQ7YTxUWKYuD7HKfrumr323TW14luDq0rCWM+/5PoXqmaDfl9mU+uqZ
	 gn8FS6nB5MIVl2Rhwjc7h97TdUEfz6QiEdlZvq7m650KVKgbrUYP5pnarAdOfEtIlFPc9
	 KJCwmhfq0+ebdbun8cR550ZvtyjGGMuHH+7UHEtZHV76AC1aZqbWmVi6rbeGZpLRKsutJ
	 LhHo8+yw0OvgPJ/vsRMpBz8I/rFo0Z2eTSvnA3ZWhS63oOnDRI3bP8ZocB01GEfrsjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seltendoof.de;
	spf=pass smtp.mailfrom=seltendoof.de;
	dkim=pass header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=XjJyKQhn;
	arc=none smtp.remote-ip=168.119.48.163
Received: from server02.seltendoof.de (server02.seltendoof.de [168.119.48.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D2D606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 13:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D2D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=XjJyKQhn
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seltendoof.de;
	s=2023072701; t=1797427047;
	h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=zr+UqzEI00cHh0rARYtmn/2cLEHWQYfTqMDcM7TMg8Y=;
	b=XjJyKQhnz+dYbcBpfTBLCgXHvNVUv0n0//St66ICSmRquOXB3vyAVosH5qFvLNoW3BhKb5
	SSpfzP40iRkcWXs52tnvk4KlqrVd2ZymTUnlo87NBVdbN3vxgn2UxEraNkLQiVNan05LZy
	IYf709LUW9zuSxr8DSS18wHreIa73mLLsA/phL1IU6Rdvb9QQbV9AAvy0DifteXaG5XUgQ
	N/cGuUVkcW1eIx5JJ+iJbg+WniEL01vK3e/k+1WpmQy2wwA+/QdGFcOsPoVqXiLSuXDnz4
	yJxACH6F84Z6x7bP1Qw+Jkk/Ug43MPEllcaCP5MS5cEOKPtJ+4uTmfSTd70K9A==
To: selinux@vger.kernel.org
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: [PATCH 2/2] selinux: free the converted context when mapping it to a string fails
Date: Wed, 16 Dec 2026 14:17:18 +0100
Message-ID: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
Reply-To: cgzones@googlemail.com
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Christian Göttsche <cgzones@googlemail.com>

On a conversion error services_convert_context() keeps the target
context only after context_struct_to_string() succeeds. If that
allocation fails, the MLS categories already copied into the target
stay behind. During a live sidtab conversion the failed slot is reused
by the next insert, whose context_init() drops them.

Destroy the target context before mapping the old one to a string.

Fixes: ee1a84fdfeed ("selinux: overhaul sidtab to fix bug and improve performance")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
---
 security/selinux/ss/services.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/security/selinux/ss/services.c b/security/selinux/ss/services.c
index e06233e40e97..cacca4ac8ded 100644
--- a/security/selinux/ss/services.c
+++ b/security/selinux/ss/services.c
@@ -2154,11 +2154,11 @@ int services_convert_context(struct convert_context_args *args,
 
 	return 0;
 bad:
+	context_destroy(newc);
 	/* Map old representation to string and save it. */
 	rc = context_struct_to_string(args->oldp, oldc, &s, &len);
 	if (rc)
 		return rc;
-	context_destroy(newc);
 	newc->str = s;
 	newc->len = len;
 	pr_info("SELinux:  Context %s became invalid (unmapped).\n",
-- 
2.55.0

