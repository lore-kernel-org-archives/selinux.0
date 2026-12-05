Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441335;
	b=xGsIdKaAvuWXx7AyzEgL8uXepCnMMgfAf/1+qyao5UCv8NnKJq1aVnRcinkes6y5B1aK
	 jRh+Ijo5b942TkEEKk8jxbFQdW8/g1045UVJ/G4GjJl02fHnSLxCHRyVsP0IxMDUi4jA0
	 o7t7DIqueXoFnStAU3P4XOzE5N2VTcpQ55zjwgypUzA7LGIcQQD59Wlxcv+kLVyb2NWqs
	 4RXcUWG+SVUAO6eVkmtDWB2wRf2A4sOr4sen7hFcxL96tWrXAx4g+N8SaveRiAP1ckThj
	 9Qpe0GKJYklT3dVvt6N7xcLnfi++1m3aYhrGlFkAmjdjd3k3gMyVhZSiiCRWcRwyLCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=NbAEa26/eqPY/a210yjCYpch4fdifsG/bzfcLeYpUnk=;
	b=FSkZBwvWZJoSaSOr3dLi++Y1/A73n0T5nnXImppM5+mDO7LvkyLsYMtbBVQBlMXJqbWL
	 JY/IrpVTy4SuOb7HrpAiQAHZk7ffAYK3fwPzKNTJW4dCUr6sETB0Hq40xyD8q/JK1qcTI
	 ojmyn1dv4N0nsqEEwPUtp87arTpwSgbj+5Kinbo8Z6YmE9hau7yt22TYXPwfN2WAyR0ch
	 ORYeYHfJoRc2zQaA7gvYxLYRl54k47BBlDXOYCR9W4Fg0L2wKm2M9b2B9eRRFE+Kxr4T2
	 +i0GQRUEDrmaf57zxjW17SQO/OxNAkr+oP5u6ik9V+5RmMC3S4RfLekYEpq1oSzNX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=DXc03Oik;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51625606A698
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51625606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=DXc03Oik
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961ed97bcso171239085a.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441334; x=1797046134; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NbAEa26/eqPY/a210yjCYpch4fdifsG/bzfcLeYpUnk=;
        b=DXc03OikIYdHnBLzoQjAUfHA0nWClkg/WizHFsM1coxEoyNZHLje+TuzX5kON/7r2Y
         RfBuN5OyAXxrOj8pUxzC4Vm9KRxiBJt4bbGkuERR4ivTIknf3t5LI2Gp0NflvLZiOzTA
         aCOKg3fxchHnoL74/0RyFuJu8vpDnq1b6Aa3G0aFOeiIdP8AEh3biW8u1OqE+unG5vil
         vtjJyGbKKyjanyn1fBkVkiHIv8JkjETasn2SRqMsoBeV4qqMMxdxSPLJu+J1N4M1dmhs
         efrYcULhI82NxDt7HD67b+oJrJSxARaCcDzWrB5240rY1UKrnfojHUYT/Ru/mWgxZgue
         U/8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441334; x=1797046134;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbAEa26/eqPY/a210yjCYpch4fdifsG/bzfcLeYpUnk=;
        b=BsssOUHHo1BNh+YNML2hmrivAB91TywNId9PBqb42a/riz5n7I9sxFYR/yH6fc3Fqk
         LDtDGfDH2ZmO0gIePMUVMR8MqP2QJ98KO/sorzawdjq8HssibpTSlkD9NulrN/NSoTTM
         dUKL7/D4tZat0+IH68Z5PXkEwuLkw1y7no487u5umKlEBYg/2EEvWOKj3X2KaPkMnhMb
         TE0+PeeWVLAWfTsyG8WRvWUQqr1WDWZulELhokm1nKEkT2j9vNH6R7ZumfQJDHoTuqYb
         vaTuPi3gjBFYBBWZ8mj/krytMOQWQVxMGIx7cjAVM7lhuPOgxsZY22q8Du/QKXVDOba2
         boUg==
X-Forwarded-Encrypted: i=1; AL+hErGtGR6SoX24EA22domU+2FAo8EHR5aXsxB5G7PcPtvD9ZpabuKrlTXX5pyLPLRNJbXtEX7sM1+s@vger.kernel.org
X-Gm-Message-State: APuU4Z8LAyvCHfn7+NYtquyyNO/gISKyZUr1yK3EzfFH5MnwlZRkO1qz
	8g+XSrkN6odYqSk64ABp0qlHOr8eEiAnvQ2FYPHlgruCMRVEhat2AHzSKwAzxmE8EQ==
X-Gm-Gg: AZFdTZf8eJtRu6PtJNVsrbJrgDBLvxyoSTLYnwiHu4RI7q6qGY1uoB1xGxBKM1WGf9V
	CgnQv58b+Is7Y1OQIR7auco8u8wvFId0h8a95wRXrgD2fYjouCsru3ygaBnb0FLddIdYytWP9Ok
	3FaFXqavqALNE9pLUjhBDC8/VkLwAegmb/appsc+JPc0hHeWK9XGV7c0becP2wghW/xBfR78DnY
	oz7MPoegNtJCqjicjU/AI4dC251FpNo7ptmO3yuYgPKFGCdOefulzXCn5qWzx2oCs8pYKCFtUli
	QUYCxuZKh9hxdR6zPPZTVG/xm5S3WsXTQ2XZmUN5hR1qvs8UvNVXbZKtyycnULVBziudE3Hc/t9
	DnkVYDBpjAy3V4glCkPOrKKESAxSxL28T+vhVcav9C7Jg7nas8TaEVrbnv0P2s2DEJ/L9OFw578
	4WzOim0iJm5Xchbdrea7Gsb0QH2H8v6zE/+qJ4SeGbhhztc2FDDIux+q7jqZAxS0hAqaUjmZR4/
	1QY8x7OW2LPFoyVGi6dwu3qBVWX8R1DkqA8kuuCkL96/Tr5hBTLgHtkAGmKlEcX56yALoC1YIRi
	HUheJxrdhkauzjxPyVgMgcH0FuMoXdW8RhNPUwNalQQCYFNgVDmoVi5Rg+Ze738nLn132hfVH7O
	sHIHYFfOMMM4t/eVYIUKTl15MAb7XyMg=
X-Received: by 2002:a05:620a:4008:b0:949:66eb:77eb with SMTP id af79cd13be357-94a82698ea3mr698045885a.10.1796441334255;
        Fri, 04 Dec 2026 19:28:54 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c0492sm385054985a.22.2026.12.04.19.28.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:53 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:53 -0500
Message-ID: <b7ad5d3fde883b0b2ece77914f72eca7@paul-moore.com>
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
X-Mailer: pstg-pwork:20261204_1745/pstg-lib:20261204_2121/pstg-pwork:20261204_1745
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH RFC 16/32] selinux: drop unused policydb parameter of  perm_read()
References: <20260928174643.2458710-15-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-15-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> perm_read() never uses its policydb argument.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/policydb.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
