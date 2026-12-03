Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265633;
	b=l0h9TTE/x37DIeZbMSYe43TWl/DjAIgWB6JRtDUrDcxzuT02/ErIXqn4C+OKKoquANr4
	 4K0VeT7foJTQ99r4XAiVFKVkBL9eGdCDycoDYewK09tymB/9V6wqOkV+ZyMvdLK2ShVR0
	 XMvh69N3s5PKuD8/7zxZ2XGfGUa1IdQ/N0PRhe+GVk0hAmlt5X/m3Xk7a30u/50O/LdPS
	 pVVoIqfVgd+H9O+F0LUNnMGqObw+sJkE8LDN/SFKuFiy6C3BWjP4it6aAQINFLcP2k5/+
	 3IBZ1sja6nju3BgBm5QXbCMZhDmg8E1NZWzq1bym6jZELbrql+DlkglaahilB3hnhhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=ex+74XWw2bHDIv84USJX5VDJmqXfdFTEgcNMmyQvEAE=;
	b=Zao1Q/r/PyeoT8XjDwovuN4dWHKEIbYPfjKJl0GyRfJFUS0qy1HuWrpSu/Q/VRjx2k7u
	 Jf+poDuET8KZ2LU5+pPGAc49Y4Bk/qF1FzoQdB6v22Kr7xwve3ibF/MRCVmvArldKfSRZ
	 HklH7iDBftqeGR4aNm2URIOf/zfcSf+Z4xNZgqRCpJq3XPAb7RRTquf7nsENMG/iC9F5O
	 HU0F9wbNIaJO0XdQmGaDld5vKAqPyI2Nf0wHNpnBdp1EwNJ7VYLuLTyiype060UxXU5VL
	 bUVwhVlq+QpDgs3PsO/929lU160Bkq/P300YYmRM6yVAvDqhIYkboxqI8TllkoSXUQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CCKaaiTv;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9C7606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 02:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE9C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CCKaaiTv
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92106d5371dso5768086d6.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 18:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796265632; x=1796870432; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ex+74XWw2bHDIv84USJX5VDJmqXfdFTEgcNMmyQvEAE=;
        b=CCKaaiTvL2jcdGY90y8g/pDkFxRdMFZPHShZWqycgbEiQFDm5E3BGjuVV/Rkg5MtX8
         54ubiQEQ9H2lbW4xSMrrZlNTUR11JwMwUyLa1537jw8qvJ7RSiQxKZ9w4Ba2u8G6qaLp
         S0XbIRtIdCDsLeQatZmqhTnIipqkQ7UwottYpzhaqlPMQb0oex4mcxduMfi3OgfFrRKC
         Z5OCGblCIxV2yvMHlRX/cIdUuUffw3zwKOBAlahwBen2lHWC/Onsz2i4bAQyW4HRxEX3
         F8wvhltIGW9QaBS5LckK+D7uEG6UAzRCbf0xO2gwRJhuReHpJ5f/B7BLHKgHun6gmwMG
         tgRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265632; x=1796870432;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ex+74XWw2bHDIv84USJX5VDJmqXfdFTEgcNMmyQvEAE=;
        b=ErbEzlvgVz1c9fmvK8pIVZ4x9m9ly47PvIXwvwKNPUKOIvMRWDWc6mNAAC6CqbqqdY
         X9wYLPRU3xV++YIHwtSJ2Z+HaHhnYGfDiYAOy2EFIx8oFkZmiKHMlqJPKHVkP4XIkMvL
         IUqsQypQGmXoD90OSBPkg5MHBPVb4cYfLM1AqGwTuPR0ft9C7svG7O2gj0UD7D2+wwgo
         jTJI3wzgl6tr+YN8q7mn79dFdzyccPWGtdebXH3Ljbc9zJYRPlZ/d/JBhzuXgB6rnO9Q
         vsZ19ObIorvR/QDKDGRcDs32P8ozoN7ojS33EYRtsUcr3rszhxdnQvDfcuVK1pvWjprj
         OcZw==
X-Forwarded-Encrypted: i=1; AL+hErGhQloB7GQnn+8X2ft/0l+rpoWCBFvKg07avH4u48qaSCAFLqsojoePr6u6r3x0sBSJf+X1I4ZD@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZTB2JVttFxEbEZkmm6Ey2W4swWQ/lhgVbbhNy88FM/UriOAGO
	Tg2VW0oCmcgXbWYf+NbQMBHJaiqAtX/Vk9MkF1gM6W/w+J/zD6Sg3E4OZF/E6VEh/w==
X-Gm-Gg: AZFdTZc6r6vuWRa0M/JDrTxd+TbupzUctEeYIPn20LQGnwhHG+DOU+YttGFlG1a69ia
	dmvm+DnRTzwG1jFohvb8hd9O8aP21IzxzB75TELRWlu5pQP2kM5wrmXLEopBa2HvrdG73xThRJo
	NKWfQYpKYVX8yDZ5ppTB2UmTK1olFz6EeHPFUPGZaqpgNOQemfur0c7EjXQweXmB8kc0a4HSvNz
	IXLrV6wwyWld07CxkHzC0V8araApqDUCujsUs9JJoTi6jYIAajh47BLH4/9RixCA4LYoUvH4QGa
	70E20Gswcmql3xi3nGyMd0Lmkvcs5ZnmD6PA85mI+wWc5SkT78mOXZ7hFaMgbU7MVpYUGaeBXR9
	9r+jmM1sRyVeMOceAwEtbVePq7eI1PTL+ZM3p2ACy2CE/166tsmm9uMOWomDYES++AL/8l/f+ji
	E9CWGTEif/sxBj2ZdxVJ9F0iDSjVYPTTtnl1nF8ylZmx1fVOKUJQR0wKX34taD/oTZseog2rJHF
	/IyQS2TFpJocPntqSzqtw+PQamZbfipRl9IocLOJmquPhqMBGz/SdOMIKcG6khjsf/gtj1+N/mP
	F9gg6//KH0Erx2VGL0kG5XO264fVY/pL2Wm+JVQu3JapyKVdu5jxWR0BFV90QqiPQmGJlZD5IC1
	Za4RCK6Av5m8iJt/IxOEbd6r0sFes5g==
X-Received: by 2002:a05:6214:1d2d:b0:91e:85d8:f3ee with SMTP id 6a1803df08f44-921d4d69cf5mr12501896d6.3.1796265631747;
        Wed, 02 Dec 2026 18:40:31 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349eae11sm367906606d6.25.2026.12.02.18.40.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:40:31 -0800 (PST)
Date: Wed, 02 Dec 2026 21:40:30 -0500
Message-ID: <d3c064f09c1ee28fc6ca3c1e33bb07f2@paul-moore.com>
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
X-Mailer: pstg-pwork:20261202_1348/pstg-lib:20261202_1348/pstg-pwork:20261202_1348
From: Paul Moore <paul@paul-moore.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, Daniel Durning <danieldurning.work@gmail.com>, Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: Re: [PATCH v5] selinux: implement namespace_init and namespace_install  hooks
References: <20260921133145.17768-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20260921133145.17768-2-stephen.smalley.work@gmail.com>

On Sep 21, 2026 Stephen Smalley <stephen.smalley.work@gmail.com> wrote:
> 
> Add implementations of the namespace_init and namespace_install
> hooks for SELinux. Corresponding permissions are defined for each
> hook (create and setns, respectively). Additionally, mount
> namespaces have a create_anon permission to control anonymous
> mount namespace creation separately. New security classes are
> defined for each individual namespace type to allow granularity.
> 
> In namespace_init we check the caller's SID against itself. When
> a namespace is created the SID of the caller is saved in the
> namespace security blob. This SID is checked against the caller
> in namespace_install.
> 
> Depends on
> https://lore.kernel.org/linux-security-module/20260918143142.19435-2-stephen.smalley.work@gmail.com/
> to ensure that the security blob is initialized for the initial namespaces.
> 
> Signed-off-by: Daniel Durning <danieldurning.work@gmail.com>
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> v5 drops the no-longer-necessary statement about falling back to
> SECINITSID_KERNEL if ns_common is pointing to an initial namespace.
> v4 dropped the corresponding code from the hook function that was
> performing that fallback logic. Both depend on the patch linked
> above to ensure that the security blob is initialized for the
> initial namespaces. I re-ran the corresponding testsuite tests
> added by
> https://lore.kernel.org/selinux/20260501125634.7700-1-danieldurning.work@gmail.com/
> and they all passed.
> 
>  security/selinux/hooks.c            | 65 +++++++++++++++++++++++++++++
>  security/selinux/include/classmap.h | 12 +++++-
>  security/selinux/include/objsec.h   | 10 +++++
>  3 files changed, 86 insertions(+), 1 deletion(-)

Merged into selinux/dev, thanks everyone!

--
paul-moore.com
