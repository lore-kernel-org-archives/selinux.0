Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752628;
	b=A2xmavsODblEJk+rUT6tyIiQNy01Xt/TZg8m+ZiPfKF8ATSUOXpfG85Zw+/oKBryu1rf
	 R1Oj0dpy4Tq/s1kJ9NMgGKRMBvkdg/urka0OMEynYL8g2TNKxl2K9yD/hhZNETIbMoIq9
	 JGMhES/VZ6YnxF1Mi0yR6jvAE0jxNv/XGXY/UohuMe4UuoaUz2onXuycx1HwIUfJz3b6j
	 jzwH0LzzM2s0moOWcLhNZggFcNFEh7xM/Ez/gRWGGspC6sZ086sHXX9gQ064QI2E+OT0R
	 z4gaYZ/BXc+z+cmMnhqhg+83enD+gnUCRZ9w5RG93eYp4rToNvq2sTeKAVtomo7N+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jnYBrgpGaRJEU1lI5zdHvKS4+LjWeH2UYBcabbtLfYw=;
	b=NoSzTx1SQvKiKiaqHZkhNpAreLPH7qF8FrWxsIvermXJqeVYsaNu5uBvhmGpON7wsLdJ
	 hX1JyL2vJ7mSkEMNt15DXhGCsTicocd5TZFSsB08hlhhj1stdQenNLOVj3zWOyC/yDNeC
	 RFCW31WdjWLnQgibu5pMyiRFCjAz+jQkOTFAmqLhBnCJIHokGyesYfq4GTz7nnYsdlvTU
	 kKDu9vtpfrqpaiA4AZRta/ei5R0uQDvMFc9nOrd1seN47ILYlyaIKYzpkVUqm4okfmkzO
	 2oOQwC0tpePCEIxBAOFrSagXnHetj2FpgPKKlHTGsZi6HgafZ4giez6lN9JPtq0eZPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7eEygWB;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D49606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 17:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7eEygWB
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5364042eecfso256271cf.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 09:57:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752627; x=1797357427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jnYBrgpGaRJEU1lI5zdHvKS4+LjWeH2UYBcabbtLfYw=;
        b=m7eEygWBl71thD3tWGXjpccMkFWJETJdI1d08qCARLoGBJVoclXNELSwdPaNaj7smk
         4QpReW2ZUiwFcPqhkrJH2TIGqHxvZ4BUGHHFw49dvw7g4SkF/isAl6wm7XKPTIapFbjY
         eUXP5Wo9nltjx8YQCSbssQXJjEHj9+TmOJlopal5CkyEtlp5KDoiDW/SNE0hQA2twOJE
         qBKBqjnT8T1jToIJX4FkssbDVhC2DlPK9kd1Je5kX2iYUa/meYtoB4QfvvvDBjyZyR4Z
         X/0dZxLd7UqzyzbCeXpoCY7oPohBGfPPc22uuwcTWB8ebNhsvkClD4IIxT2sZIIJXyIn
         dprQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752627; x=1797357427;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jnYBrgpGaRJEU1lI5zdHvKS4+LjWeH2UYBcabbtLfYw=;
        b=TNnh76lFNp3rZiyBB5sQg0867GhpvUeYmIitPWIXfi7QdP1Vt9r2/P/jkfWU4CdyGx
         cdQH4yZ7iqM9UwCAUAv7/R7ljOTXvVOkDDYae8uNgC2DJ4BwL5vUNA7KQbm7znf/OUkh
         oZcy8clci/o3gEQ5Eyi/Cx7Q22AHwUAZHY/ky77wONL3KPYkQUEYxUDLd71z8tQfU6oF
         FfOA3cGb9MPIrs5FxqOFLves2pTqSGqe6wazKN+ZF9Nfz0ADvcAEv0nNUekK1W3NMJMp
         DH5pv9mIT1o3hXlCziIzWEGuEAFMLfmGM9/JRJQbTe+kg0JUXkk+x46nxk7ZP8u5MYFr
         scYQ==
X-Gm-Message-State: APuU4Z9tMoKyNlxXBJcFQXiXZUxUWseUd3cfR/iyGVOiwuMYgtH78Yzl
	Jyj3bQEa8AzkuU+hqn1iLvaebDSa1weXDLZP4hV4engGvKZWwM/FxSlXGERK8gOe
X-Gm-Gg: AZFdTZcrCkAA2UfgJEDfrb87qxbM9FCMZ2/KGxCDtNzOdJjqhEIJ6M7cbxJnqdZpDpQ
	ADhMRj/tCSheq/j0Bm8Bv2Bx37V3VH9C5/f9xWVIU7ZhxF+gCCG3RyAGutPZRBWinKgaTRRCZ3v
	cRz2FjWnb7gjf1F9fGJOcBuY/IjOgJhOCVJmCWV+PWEtci6Bg1mBSKJWCaTp63l/xMbSbyR54Ab
	USb2fSdIOOTvABCptiB83ARgMYr6R6de6QX3nQOu6FyybIcHUN8ub7+GS/jgOz0+MZaQQJhjLCA
	aPiyGByHLz6VlAqD8yDhw82B2Sk88KLlRwHax4DGB5oHmtcFyrttRRI82uhEYPu2Zhujj2ehyve
	HcjKXQ7jvz7jUbfck/6hSSbpgyv/Y6s/ThDbkZ7heUiwWU1VxNl1avBTK9dyHkVCS92ckEhjVgA
	MmLz3Z+kWTje6SoBwoxzb9GTKU/2kjL/wqn7/WzYl4Weh/z4roNzKg1o35dkMhg6QaM4SQ66HVb
	HOyCfXyL7LfRaIJroRZFvRPlP0he3yHC6VmpCq/GEOOuQk5SQIndwD/TIse78ko7KOXHZhNcGiQ
	g+CadwEQBcoj7Xf2mAug+BBcxGQh65hwqwllRFNFxYQ0rXNg897WYdARVdD5Oe8E6KUy6SnPYUz
	TfAAR2HVIlwZ/HY8mmnC5VgFDoC/GjkjCSqNsxUkfGXSJdN87YPXxlNlG69EeddNHB1pRlsDpSN
	4aq2Lg1zV1X5YfNVBvr3q5w74QyTYEFnInPDKWP9Z+IeHpwnpSIONcV/c8aNIJDAYj0cU=
X-Received: by 2002:a05:620a:4554:b0:93e:7944:b869 with SMTP id af79cd13be357-94ac2d3ea10mr60584285a.42.1796752627532;
        Tue, 08 Dec 2026 09:57:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4dba49sm1220677885a.27.2026.12.08.09.57.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:57:07 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH] selinux: do not include the creator sid as part of the superblock context comparison
Date: Tue,  8 Dec 2026 12:56:45 -0500
Message-ID: <20261208175644.29969-2-stephen.smalley.work@gmail.com>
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

commit 5473a722f782 ("selinux: add support for BPF token access
control") introduced a superblock creator_sid field for use in BPF
token access controls based on the mounter of bpffs. The same commit
added a comparison of the creator_sid to selinux_cmp_sb_context() when
comparing the security options for two superblocks. However, this
breaks mount(2) with EBUSY when mounters in differing security
contexts mount the same superblock, as is the case for NFS submounts
and exercised in the selinux-testsuite. Remove this comparison; the
superblocks need not be identical in creator_sid, only in their
security options.

Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 security/selinux/hooks.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 7b1a0d9f8257..dd381cd7ab22 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -923,8 +923,6 @@ static int selinux_cmp_sb_context(const struct super_block *oldsb,
 		if (oldroot->sid != newroot->sid)
 			goto mismatch;
 	}
-	if (old->creator_sid != new->creator_sid)
-		goto mismatch;
 	return 0;
 mismatch:
 	pr_warn("SELinux: mount invalid.  Same superblock, "
-- 
2.56.1

