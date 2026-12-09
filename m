Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826390;
	b=RKggwRCdKdBXPIY+LS4XhTtjP476jsrsKJSf+th+u7tZiktfekzAStzA57yeQ1LAbCYJ
	 aySq5No3uNb3Vzoj7PhyUy7FvSYlbD6Ifntg27V69cHFiU8r2vu7rdqe88a0BIRtM5tmE
	 H9+vWq8P2t5D3usO1M7WZmOPsCLDknoaOwaulYlrmBtYy92VBb/Xij495llApRk5XsDHr
	 +zDCHWeVuPWWG80hV6+PW4XDrSJ6dHx3k3hrjpkhc/RPXoDdpIxTz/aIKLFvFS4TifFim
	 RJr9Z326Mot3bUBG49ndZAOscoaaOvcB3wv3PwNYCY5uPSVJ0BcT3w+3xjQEkjEh9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oRLG6z0RlwKWUGfrEnSyHgRykb3NoJhoFSEsATm/nf4=;
	b=Ej0tR+UY6woe2lKrt678QstfGh6uvfEXn5jTslRly5yQrRw7VPUzAuL9a97+ZUDVL+AB
	 LNG6nAa0teXf1ZjlqRRmNUTTLnVZOa3dnciZ7Rf/qfr5cs4dEOMnXtor6jPcjcXX+ZcTV
	 NzncmJr4Ia1m42Agz4/emkwS6LtTs3disF4XwfLXax6Jbyyit2WMYRbB1prFou8fhDtM7
	 wIFtrVf8lVliP3ysEXtltw4bG7O2L6hvVD/cWZ3jCNmD2FlfwM7HDSh9dRG7BUWiZrKcu
	 udH+4KyxUgCoMPUyGWaX983a45yqDU31tFp/mqDIaZ3rPt6uxASq4tluRZ3pSJtPMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4vaR2Yl;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 696A9606A335
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 696A9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z4vaR2Yl
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c1f548f87so10698246d6.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826389; x=1797431189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oRLG6z0RlwKWUGfrEnSyHgRykb3NoJhoFSEsATm/nf4=;
        b=z4vaR2YljAz1JcXJKDY/OdXqEUtYxsIxWCU+oGDmNvOZrUlS4Uqjt4kGdXTLSvYcvM
         ff0lx9s8IzB+qNPnANVCwBdXgT0nPKA9wad/jRlk1bEx1ENXu8k7dkB+HuOs17YroK2v
         PzyqHg7bNTSKQUQj4G5iRjiRj3e4OHucMxhuOgeUkQMNTE9PZKJNLcNYwYlZupWpAIRC
         QsEhFpu6mvceDFyjy/drM/CbpG/M+c2l3K0UMHTXMRnGVMtoIh/p0cl4HYM8ujiUB+Vc
         7u5c2/OT5DzeUAKEWKP+2YBssOqzkPp6Bcd7TQ4s3ePB0C5qfRoHc0OSXQIvVmM0euPA
         fIug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826389; x=1797431189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oRLG6z0RlwKWUGfrEnSyHgRykb3NoJhoFSEsATm/nf4=;
        b=psPwmbPblOUMVaQhQBllOMkSfscwwqvjPNsQ1KfFhrwAO/T7kHRTAyS0IzqYo7TCik
         OtBwjv7pGFwdS3I5YbicalAhxB8Xw/Y2v/OoNGrwKRkIUAsvkuhm6gv1WwhYgUAb3cQp
         DudUWdaOhnUSTSHmuW4MFDZTAmuns+NJZfW3kXICsPwZTmt1KcM5DUbDaO+e4yvMW75U
         PfxN0Z2s2FnHwyXQfHOqbdBukfVOn//XJLSor7EEPR4louAzrMXH1qeM0FbYNDRnpdZe
         CWNaeSCb2OsD5RMQ8ch1BP19hs7/iyNZr/JV9Qv6WnNOpep+UAoB/lGhNLmK7LPmilFY
         IczA==
X-Gm-Message-State: APuU4Z9H5+YA7kFC4laLyXQUqAX+z1MDYq9rkE/08gaQqFlNTYerfplk
	qUmZDAbAAiQEc5jvbFTKI6Xg2EaEEpHiYx9obhE0WN/n5j8xbwcAjFOeopkii5ZY
X-Gm-Gg: AZFdTZdNunrxRtEzb+8SLLEss2ja1pkX9sZ3IA3jFyZVMLw0b8UYv5/liuJgRuqD6eB
	8GyP4YAWjEWQ/VzvQlesvY4WD72NmRiaHD9588vrs3Cz/RplGreVffUGeryix1UyOl7K/ua0V75
	r7dKwEUOfGKU2cYywUkcDph/A7CqdyeA5//d/2jboUvSP8+7sVrKilDtCn7uX7w27acTb5uV4zq
	GJ2Dq7bJ9vCEiS88/GzvqjOCVxyJ1XIRrSUiGvMu8cLUPSrMauLP4VpnJFc0Dqr1Q7A6yccGWWY
	iRrqtw6ehrn/4yCLHaSyGZoCWPMWn4TL8rsVg4mXDGgrNPDtGK7x/y7pkBeDUVDwavciGMP0iwm
	nawRVFHnFj9+d0MNmO5usRIjbw0l6/83hvk/an+Y2o8ZG9VhrDoZKXYr5AhQGPFdToDzlMz4cZy
	iPLXNGaTsNUyn7TCE/ek9kUVjOAXppriIWnGi9x0DAxbbbXaChJhNH5dwF13+EroBXrH/oYnJZk
	jvFcf5Lj73p1y1B80Rk2vDJs3vaN3vIaNetIx4FQCRDS2KDScP7c2kTy5Q6n79BPXm6v7pdsT3H
	YOUFJS3mIry5qiO2TDsmTq2L0h7150kHjl+1oPr619T9PMM2tCEZoWgH0pW8gdqHTblhaduf6bs
	23ZucqpHsb0HeUzjF244lSoikIyLuKsG0riaMMnOKP2tdQ7dfTgE/tJhwuLYgVatuZjKKdjjzfW
	PC2D2zrU91Hg1bL2FoJxkCpW1SGae3ACqXAMUIhSKDF87hvA==
X-Received: by 2002:a05:620a:8001:b0:93f:11ee:ba5f with SMTP id af79cd13be357-94ac2e8ff32mr532925385a.79.1796826389329;
        Wed, 09 Dec 2026 06:26:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 06/13] libselinux: keep later exclusions when one exclude path is missing in selinux_restorecon_set_exclude_list()
Date: Wed,  9 Dec 2026 09:26:04 -0500
Message-ID: <20261209142611.127630-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-IXRZK83R
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index b3725132..bdc4d2a4 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -2032,7 +2032,7 @@ void selinux_restorecon_set_exclude_list(const char **exclude_list)
 				SELINUX_ERROR,
 				"lstat error on exclude path \"%s\", %m - ignoring.\n",
 				exclude_list[i]);
-			break;
+			continue;
 		}
 		if (add_exclude(exclude_list[i], CALLER_EXCLUDED) &&
 		    errno == ENOMEM)
-- 
2.56.1

