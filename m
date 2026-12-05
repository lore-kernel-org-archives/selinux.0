Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441309;
	b=fz53UipI2pmONEQl2D7Lzv4Uoxe809F5/z9DPiYwQSkyiBr7Wf0oHZqbUO51o0m17tAj
	 tLT9qh9foqEfwKgzrTON6bOFYDWOaiAQjlqagjgOmgkUqaafFvYeSqmtntvrNgPDTI1nr
	 m4YvCw35gmwQpua42Qt2lZqgzL7OSv3PC2v+BJoD6RiQyV/XVkl8QtT2U+dk8ggyBknlp
	 kw3qnQPOKFITdnics/wVOw9wlgdUo21zR7ZE0rMZENASbRZT5TMQ35mJYnyBjPD0DsRkY
	 Nw0i/xezU8kEA6c0CbLEh+gbQfazFMtE6sT4XwLcShiNd5TdR1Z77RI8IGIZgyA2DxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=eHi11xxbWwAFFn9OYq3oMvGikGZ0zPXaFsQZ8ncBfOA=;
	b=Ou45ZIW8dZZQ5pVvg45gEgI98AbA2KJL2jW8aej0+HB8nq0nKaTl3SOkW1ABnPmPLOwU
	 ILlixQRYdtAm3JgYRO3DSFa8CMrpRa4c2o+R0m/BKcDdjSSpHA/Y+a4xvyAnVUHPHUyXe
	 4SXS0/erSAiO1PVOwNE2jWmFgQnuJRvdI1rclulobWToc/QWFutZXuPd5nV93hjjKG7Gx
	 fsmPU9IT0/SLikkGuAtc4Wpvtgy00G4KtfA+yo3yhbYLmH49Uf9iS3LNrwSESoOKUwSdH
	 jKGoCZuIZYTN+qiZd80513Dab7mVo+qCkdjFSwVnNk+X1Wbw4zq5czArGL0uaDmZ8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C6Z3jMIv;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BE5606C294
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BE5606C294
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C6Z3jMIv
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94961b68685so135703985a.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441308; x=1797046108; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHi11xxbWwAFFn9OYq3oMvGikGZ0zPXaFsQZ8ncBfOA=;
        b=C6Z3jMIvIonUMoy6UeTQeruxNWTj77sqnzlYzpF5X5T9ncrqEiPJz+IG9uZqVLPJPO
         NzcxYSM1iD5V/3FFYpPgYWS3MmQ8vK7OMlaB5V6j+CgiSCazEAwxSBt1XCsMc28EMA1m
         ChBYC9ubzx55EsiaUFDD6k/C4pcfuJHGN29hdl8P93al8DNzDsi1K9z8mz+fQHhxeDqd
         tHfcYCLRDj7x+HXOWlDm/Wk9PbBqLV87W/DdWvSk6pVEo1GCWldXbFm64h6mk73Svn22
         Id4nNZzv0ffCBmY2fqlfj9VWUQa2yBd8+f4zxJe7f3hmmSOPo/n/I9R03rVa4AjVD9+q
         TzZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441308; x=1797046108;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHi11xxbWwAFFn9OYq3oMvGikGZ0zPXaFsQZ8ncBfOA=;
        b=QPojew1MX6eW+HiiB2oIRG1YxDKkwpwRtnjHZeeTv7dXP8NPGJ90pt/elvuDqJ4EnT
         0WQYbYpzDOQE7JA8ZFyD/MInAyexPr5KQr8R1HHoo+9L0FNEmvC/qHAmZvEsH/zx+hb8
         sQPsN3MPN3UNsvx0XtmfPst792XJMUa7Ep6XNmii9jMXmEbmkLZ6kwXC3M97N2/744rh
         XB7pYU/KtufaVLtXjoePpv6SjwazJBPMscgURWbV5iNmHhspdf2RUR3sCy2O57xC0wNu
         WBQbrfV+yrGokAeOgjFnMVfh0lofmSLnvE1uZzUXFLZhK8d0JbWmT85NkQHYcA/Tbrtp
         UHlA==
X-Forwarded-Encrypted: i=1; AL+hErHbRZIE72wJKgTVWCCYbbNdtpGyR0sBGqenR9UGkxNXTgEVrwdWRaSxvLiKRLzIqtcMOq5TZf6f@vger.kernel.org
X-Gm-Message-State: APuU4Z939j8CtxfzQesZMO4SjLDln+0jz0UsXDhpLCZcgfms5L7OvOgJ
	iJAMz5K/y8ZtFn2/0s1xkviOLBW0+MOC/DbajANs26Xic3kaVtoSVI5E8rVoGdfqPw==
X-Gm-Gg: AZFdTZemVxsm/4J2gPiZbbUc8qNt2TrDLX3uubZIyT1AvrOS3Qn2l3W0AAtjksKcxvT
	yu7rlCUUxIpud4pQkfLrOloDqWv+taBvo8CnNOpvIquFinw1lNpS+ZVWHpjl4x6f4chCNC1AdcF
	08AJ8KNfBf53VMVPyFhQTxNUjiQalauntXqKsF72yOsatRPNmdGZWlpNeeU2BXejm+HdY+9CCWd
	v4T4hyayiLulpk6puG5RPeYy0AgFmeeClwBuyPzkmcyX4j2RJYHLNG/Ll287H2zCjaY3HbN9uEv
	HEM4kXAM+Yt5uKLU+ym+KfIk23toNEuPjJ8RDR1oyJZj4ltJnzfig6ePOGiYgsQj+z8NfoG/iGm
	I6iK9tT+ylWrz+w6AIAz5bFO4tMAGeMmfZZ4nzzhCCOy32Am5vs7vIRHJIqDh++KDFuPjGQMAPv
	DYl6DyhO9qqgE5CjkP+y58uZDkAbLlZzJ48Sm9y681SCfuyk3R5JSiAIqYp/fQPGqiUz5VPICxu
	fDTOyf0xH6GYycARFy+ItoI7SGre6ueqtOO+r2Gf0fLBz/86hjXJSo/Mm+BhulUdFMMh0SceNDn
	+vxbnxHfF8W3qPCuDkt9jZe4WyYCzpTgVI2jaTPA9B575/9Wz3GDg9hdzGj4lg5k8jSrW/u7t57
	e1NkiX6sSbf0NHz9efN4D6rAwTyKSOIs=
X-Received: by 2002:a05:620a:472b:b0:94a:5dbf:ce63 with SMTP id af79cd13be357-94a827e33d6mr637293685a.19.1796441307788;
        Fri, 04 Dec 2026 19:28:27 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm386191185a.33.2026.12.04.19.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:27 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:26 -0500
Message-ID: <329ec4a7de3e6daa897c56dc63d0c7e3@paul-moore.com>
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
Subject: Re: [PATCH RFC 5/32] selinux: use kmemdup_array() for conditional  expressions
References: <20260928174643.2458710-4-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-4-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Use kmemdup_array() instead of an open-coded, unchecked size
> multiplication when duplicating conditional expression nodes.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/conditional.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
