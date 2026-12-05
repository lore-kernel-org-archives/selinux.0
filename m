Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441304;
	b=lzhAyeunbNglg+kWnI1XQIhd0ANk8f+98tQXzT2UulmVCNsrYbD90KB2NdiPB4lnZJYz
	 rnMMeFCY7gGgnLTeSItJ5jRRbe/vG5qyD+95E9bo8aAnh2gqRXf1dkfeGiHfuPoY2BfTE
	 rdMK8T9mpmqW7tvppxlP3C2J13IpRcsZVbWI8qCs9jOeuiXhyloJi1zHyuXrnXHJmdLMy
	 3UT9kAR4ZTvIwIroNQOrpwVHkI4A2x2YsKkjgziJ698uCvnsDE55XgHL/38T3oRpho72U
	 CG28l1watkb+k7mLnOFCAifuPYKHkSPkm3SENOpmmC9437o/VrbmBho6KEQajiGK5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=t4I+R3KJdEvgbY8IkFDq84kh/RJUsissszHdo+eF8d8=;
	b=gdMqZVjnVkGflwsPzNobMUOvM9JSXoOKMYD3xMorqH2OjibOcjvc2IkKLtq/ZGHSU89c
	 Op7Oaov6Q65qgcKE2MaRsFrB/TnsV3IxMWaHSp5FAzzUeEcA1FxKoZHuQpGk+U9APBl2a
	 x2JF29Emn/rnaly+Odj3gGCGmO0pWESnoMJEXZsIMb1QhdHe7yfAp9MGHRLMgzhPpxS+P
	 ZQQxpesbJt1rbVWcDccX5FFuq4MKE4mK823l+oSmlRHNRcj/gGQTyBYcNV8tfNsiyMqp6
	 kd6ONNECJdJbxV6Vs9mqsbbTrCaiVTbDpgtIsXPV+lEy5zvEesX0lbk/QYKJGmcwIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XKKTHiQT;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959F660A3808
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959F660A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XKKTHiQT
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949dcf80821so136874485a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441303; x=1797046103; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4I+R3KJdEvgbY8IkFDq84kh/RJUsissszHdo+eF8d8=;
        b=XKKTHiQTMn38XAgzTMzCDfhfUSvSHTYdI4K+OL919EQ/ovvtdYUgYbgEJ5iH+W0NCt
         HDANJebFIJAOVZImkH9RJi4bTGB9VVK1m8K+8fVsUoVbrFWtsYW7vcykJBeRM/bxRISa
         GN65Yyjx+Mwv9YxuPMgXKrKeigNhlY4yrwyfdwh9mlo81RW4wotKYZdBg7LG09kM688i
         jkGwwKfpqU6xMc5UOz1T1tjSFx0G5O4t+cfIhS8AzJbaPv3wREWNmWfj49v9fttnTWq1
         VckWQzhVkNwvdX6eCaOcx8pPFnmrw1c/VRzh43EMotg7nJjBdGNUmCLdA1oVnEw7E9Pm
         cHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441303; x=1797046103;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4I+R3KJdEvgbY8IkFDq84kh/RJUsissszHdo+eF8d8=;
        b=IVJvgx9rB3REOkwonqDb8+Gw6MfY8yvOCgd/YNEwAS24228/zZN65zh3gzu44rMg8T
         Eo0hyZ9ktm25+YNBntzs7OhY6+JWDfUk+UHMzgCNrnIzvWAdhj3ETGinDg6PJHoR2jji
         lZ2ByiirtZ0nZzJ+YCye2nFo37g6CcUSdlwrXUmdx5TTbJXfrtjmsygUE42h7JYbaovB
         KzbLSwnUm0T7vCChEMiE7kC9cH7+PmbPpee4QTXASL4OKiAIOwJryXGsPxCwOyxvtlEa
         YGGryobpmoh4/Ble8YXIQQTRE344vQQzod7CxPIqZy7iFM9gk7ntzE0RoA46Wa3yEGP3
         Gpog==
X-Forwarded-Encrypted: i=1; AL+hErEWMDM6ZirOtCkHnLnka5GKQLVR4mCQSTLzoKCWtyn1FxEQSCy9a8fIZ2Bspax7aRhIIjJeyRI4@vger.kernel.org
X-Gm-Message-State: APuU4Z/ckiiQMOyyD0tY57n+jQS5MpnOXqG9LFenS8UgV4OaY+9b0ZfG
	bLDin9aWU5isAnDKRcYHn5rzq08i36Dz7BbaLfDWJhTEsoKJIFCo1IudzpBQEx4hNA==
X-Gm-Gg: AZFdTZcZrzeT8zm+CySzM7ZbmSJQYu0MqYICiDOtsE0G/ypDquu3Qv2cEPgHo2Yfie8
	dL3/4L7RshexSFzCKaqo3Shn3TcP4ytxwBtNTDtpDzTiMfX/tfUEaXAXGx8skfxm83+Nao04yFU
	XI1C8mH/4CCS22lFabfZIA6nt+8iAu3LLGIQQhVaEVcjLzB4thR+IvoVdsogah35EUIWKhG7No1
	0OYasxBbo+XjztLgyF+5dD2bML+83ydKWPzdXnm43PfFi2LZgfiENY7DOCDTUwyUMjv+Mvrf4I5
	ORPAhw53uA3ixXv1MKvx8qmvOooYdxDsV0X47oSDyrw4U/Xhb7xX6550HfDlBFeRypdYmjSt/AR
	HNwlVAs+hzGhTES+iQn23qPxvhaLxB7ZsH6+KOVZJACYrRPzn3oUV823vSV0aTpbgfZssbvjm33
	zt5+fIBUCAPOwAxncdl3WlSdbe5QECOqD6fs/2U+mRDw432QmCQcWS3i/1fAbECV4qHRGIY0D+U
	nac/mMuVize9tKDIqdZpC+gFp6jrFP+WQUC+T+Jv71GC37R1Zfk0tLDVYNnOp7KR8bAPf/jJaoC
	FiCimY7TywFExlWW6UwW9zNyDq4Rbdpc1hb+Vc2q48rkUbGBWoZsb7v9gPlvC8mlp0kZaO50liG
	hjHcmDm3SMdQ4hdfm+em1Bb3W3VpuLA==
X-Received: by 2002:a05:620a:2790:b0:949:8bd1:15d with SMTP id af79cd13be357-94a827f0dcamr636711685a.26.1796441303614;
        Fri, 04 Dec 2026 19:28:23 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f51b655sm383908885a.40.2026.12.04.19.28.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:22 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:21 -0500
Message-ID: <2921a56c2a9a9468a8f89111b74b9d8e@paul-moore.com>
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
Subject: Re: [PATCH RFC 2/32] selinux: drop event filtering from AVC callbacks
References: <20260928174643.2458710-1-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-1-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> All AVC callbacks are registered for AVC_CALLBACK_RESET only, and it is
> the only event ever dispatched.  Drop the events mask, the event
> argument and the redundant event checks in the callbacks.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/avc.c           | 23 +++++++++--------------
>  security/selinux/hooks.c         | 28 +++++++++++-----------------
>  security/selinux/include/audit.h |  7 +++----
>  security/selinux/include/avc.h   |  4 +---
>  security/selinux/ss/services.c   |  6 ++----
>  5 files changed, 26 insertions(+), 42 deletions(-)

The cost to continuing to support multiple AVC events is minimal so I'd
prefer to keep that ability for the time being in case we need to add
any additional events in the future.  Perhaps someday we will come to
the conclusion that this functionality is not needed, but I'm not there
just yet.

--
paul-moore.com
