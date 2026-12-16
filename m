Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.48.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427050;
	b=NxkkrjEKTbv1m2EUGjJ/9rDCORWSgypMfAUhUoq7IgAPDH0D5itBGHmkzF+KvzVNKLjU
	 ydoFRAq1ZFJqUFYhMhuyMA1gcP5iq+wg1wLQcVSUlht3xtsX+UptOOsrf4AlF7pSwK6Qo
	 Ww50YuqWiSa5E/1lKHKpIYmNKVjSFhtLNrqrN2PGqqpuAE0gsd1yh6Ydy/7ixst2Mel6T
	 aApAZ1f3IsKzFDF5RIVpJfNrpE+NSfj6EAAch0PFVH2crlbgtc4sKh3E7/gDFFrCpohZ/
	 fwLWR+fszQ2j3I1fE4z6+HPC6tC8cvB8Q3/KRanKZH2RxQE2BNozYYqhdoKS9fWp7hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427050;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Reply-To:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=r1CW4UgcjcrFKPBWq6i29CK5hZ8Rm1LboYPZ160zGKU=;
	b=my6MsokFf4VZj5ZuD+BzAMqM6Ptd1XPHA8TMlNSUT2v7fyjwzR7pX/k2AKA8XcM/zn0g
	 FGVvfEHKQSnWguyyAAuaD9fdWQr9oRP1Zl2d5W4GF0i1an6zojha6NYNQsMst+1P072C8
	 PS9jUAAVwI7ShMPD9yxcLgYEHlMHddJSroJbuk3NthKELkMxT9UQFrRYQr2Io3yYhHrBn
	 tCRFoSEg1YcxJ3NGMHh1F0Adnh3ugniy2LtfZ03d7OjUpRse/9V9JGQM9yAhAqnWKSM6Y
	 yOtLIuiemUR1cSBqiazkMkR0MrbTHQYo5rSIdZnKgFXB06k3uN4Jerla2zZ/VyT71mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seltendoof.de;
	spf=pass smtp.mailfrom=seltendoof.de;
	dkim=pass header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=kiXBMbXx;
	arc=none smtp.remote-ip=168.119.48.163
Received: from server02.seltendoof.de (server02.seltendoof.de [168.119.48.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C77606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 13:17:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=kiXBMbXx
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seltendoof.de;
	s=2023072701; t=1797427048;
	h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r1CW4UgcjcrFKPBWq6i29CK5hZ8Rm1LboYPZ160zGKU=;
	b=kiXBMbXxsN1xOieTZqfJkP830vIS9oRuBa1pjV6duOPXjkcEEO1pBEhYfASE3iTNjlYqsv
	Cs5dVzdC/v7CdhAzfTy3SuX2uO3BjvAqUYwoTTfy4iafbZlvytQ7T3f2f3wIHtsKsOzXIu
	iZg4LNEyHDVDd5xdyB4coHxHuGQRc2jq0e0H/SJzf2iQ9GGnIayO6R+gCwECCm9o+Rmhg5
	dophW0s1eA+8uSThK6KIIwM/Jj2K9r5k9eW3CzArBfV/kcpXK0W1I4KceGhAdv8hezLpum
	E9Mx/kksf+EmXC2m8RwCd1nPW5DgxDYkRGs+dpq2jITzXhVd++3xbiNZvPFaYQ==
To: selinux@vger.kernel.org
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: [PATCH 1/2] selinux: free InfiniBand end port device names on policy teardown
Date: Wed, 16 Dec 2026 14:17:19 +0100
Message-ID: <20261216131719.2364304-2-cgoettsche@seltendoof.de>
In-Reply-To: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
References: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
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

ocontext_read() allocates a device name for each OCON_IBENDPORT
entry. Free the name in ocontext_destroy() both on policy teardown
and when loading fails after reading the name.

Fixes: a806f7a1616f ("selinux: Create policydb version for Infiniband support")
Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
---
 security/selinux/ss/policydb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.c
index 1849505e97f8..aa84cbc99073 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -372,6 +372,8 @@ static void ocontext_destroy(struct ocontext *c, unsigned int i)
 	if (i == OCON_ISID || i == OCON_FS || i == OCON_NETIF ||
 	    i == OCON_FSUSE)
 		kfree(c->u.name);
+	else if (i == OCON_IBENDPORT)
+		kfree(c->u.ibendport.dev_name);
 	kfree(c);
 }
 
-- 
2.55.0

