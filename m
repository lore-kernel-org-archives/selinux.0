Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441360;
	b=D7MuDLyI74ZoVcg7F55BRPUy0UmCyvU+p1M37/gv4mpIKfK+YIGJfPJ7jzrYr5GiR+lr
	 2mOQc13q0SpiiP5aBpi5bYndcTaj2XlMes5+9KrigEG7ECIUYNODd7w43G244iNbANRd2
	 OWk/qbY4pZyCdJ+c2+EL6v4TVZfQU9zlnAChXjEJk9PmM8XZqlWuBMudFerfjDI4M20kY
	 0p+rB8itxVu97KAW6oOt+bG7S9AswudyiSX88b4qPww05wcErBbDz5sPqzIjGRHeSj0Gw
	 NQoFwOST6LoyGU7UbPTu3WfRsd9OiAU6kNC1dJv6JZNGsUOq0d2n124mvOMmbmFEghQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=eUPXZgovHocgZG2KiG5k0/hK4xCdDypupRMOej8VCeU=;
	b=yVmUMpr/Sc7wceQESQEPmWni+8sGOKiYsJPe+b4PPdsA+ne6dLcJoCJy8HE6LBH2MJVz
	 sL3L1uJr4steZYU109IMvmp9qepYFOCEFYFpnLMrEIOpqTHK0KFc4CdyNkKQtgmaDFXVw
	 04GnDD+YPcin0LjiR9x5VyzNMEVONlDrujw/86PgnE+7N41ORJexEwKsvFXnCRFHwxziz
	 WFy1s774+6qMaNS/jcM8KsC5Oeica0Xvksdq/AdjW6eaDEWutWDUWxLQk40OKjVmdBHzc
	 ZPMsFvMlRZkSQXD9vlzt7ePk9r3jfVmvZEcKvebO8Mqb2/QiU50WPm6yt/LM2xb4wYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IDirYwT3;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6A0606A687
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6A0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IDirYwT3
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fed989b2so16904016d6.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441359; x=1797046159; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUPXZgovHocgZG2KiG5k0/hK4xCdDypupRMOej8VCeU=;
        b=IDirYwT3A4YfEvnzxeMPyfTVxs+DYBihvXYW9SvgkmLie9r8xaitcic2C7cxXG7CwV
         ZACj7xjf1itEM0U4R1/YPe+K+vtBwAae+lTN51Y0WXMGgcAnMW77PfQ8oSds8JNCwApZ
         +ut4dWjMWDvqZuwEXTPL6RnBibgY11/q0bDgh6RRYjU2tVfEvBZVvzvxgy93ifa7V+le
         KAHU+JNJlfN6cVrTaTw0oixwPpfKbOxY6q81LkgwI3PapQktGrNeyLSLtTvKOvnTVdXM
         FXhJyJoRm4icHtn1r2L1GE2jGJbWVlrNP05M0sGbN0IHad6Uo1bQR+TWJLVyicnx24OZ
         K8vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441359; x=1797046159;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eUPXZgovHocgZG2KiG5k0/hK4xCdDypupRMOej8VCeU=;
        b=WCBrYrMTKVYDKt6phZIslt+CaYiuDEIoE8jnB9eFy6O/Qxuk4YrQg38DQe/7bEPuGI
         cGE67N2W+vEyTfjK0GcpDljU1a6nTBiM4+X/Mk4TRbSba7UFYBgkwOfqLsegwYEeziqN
         fSVbjLqkoBbwxNIRF3lS8Sl8kRTLK0zQspZ7nssxpW2MTnanPVI3aQrxQTA5FGWuQ+pk
         V1rYIbG3euHNPOSP6bRwJrQeCAr5N9GzS+WXs8f2UzvMoc+fy8Zv9kFSEH9dVxZkqRoD
         yVIQ1bUrn3UbO8elDxi7XYFWCzwsJYLDJ1WS6rcA9F9tOW8fNycfbgvcPUrqTy3GFfjV
         sGXQ==
X-Forwarded-Encrypted: i=1; AL+hErEdSQ3U717qgiAgN1aOKXf4sX9sxqbaP4jt2z0tgCysFLshxVsGPjbVQyyPnvt+SxGs2BFImI2v@vger.kernel.org
X-Gm-Message-State: AB4q+uHIP5YIEdMiippBAk0v+Sb8z5Idupr5HoBuoalECJa2Z/QT756u
	tEETtdYb/n5L1eOUvYaFHLwhA5YAyg60F2xjZi0qE4Rnxk59cCUh1S8EZtKWjcu87A==
X-Gm-Gg: AZFdTZc5tlctOOrHGPLvH5f8tAlwA3OjrBZSW252LbQR4qvAsI1IChT6/AEGkSf9Lzf
	CpQECdowszxU9zjLvZr2xvMyKhkPGQGhdKUeqdSjxF//KsH0DxN3tY9VhYlxtzf0lKttMILgXhI
	qqpN4XG6ICBptjqadclEjMxoB8KpdK3hSCWi+3aFN2kpsrI+vnS21lr9FYZRBrESSaEkxFzpvK+
	dgM7nEllp97KAZ9LfpBMUoH4secKGi9GJXTZoEOdiFrXwUK1leUxigOzO7w8F6G0mMQwURihe/5
	Gt0btiaDLAovG/fO4cCEmN9UDFde5Qdpk3+OON8/Jups2HJ5rP4QOAqlbE0fo1a/nSMlkmXRgiS
	u9VF5qpcN/qp3T+RwQnojmA5Pu2s7UpbCdFNkO7ESReDjXbDWcYAm2tj9nC/m6AdjGG0whYEKjG
	a8mlzwZaryXJsbLaWjVpBHLSETnE7ZBpTyCrNPNxS9AVyFwfUF6is4kypSjYDwZyYbSa9zfyk2b
	hS3A4Wf+9K1ZvrQzNgplS80c2Ek4RMtSfcKbxH7POUMdLQz5oBYjnvcLWRzVXyGE2gWrPrbOsir
	oqTEALWEL5cS19Mv55uZ8f8C0Zf1vkJLj+E6WMd9SCJbGWFX5brrKVEqK4ogSKX0cyz9FnGs6KN
	Y67O5rkvy64rIC32rgqQCN5yvMrMhXA==
X-Received: by 2002:a05:6214:8628:b0:921:de34:d730 with SMTP id 6a1803df08f44-921e23b9edcmr64506186d6.5.1796441359612;
        Fri, 04 Dec 2026 19:29:19 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b3d22sm36722826d6.40.2026.12.04.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:18 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:18 -0500
Message-ID: <b4837baedd3903d7c7e641dd5f6fbefd@paul-moore.com>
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
Subject: Re: [PATCH RFC 29/32] selinux: drop sb member of struct  selinux_fs_info
References: <20260928174643.2458710-28-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-28-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> The back pointer to the super block is only used by
> sel_make_policy_nodes(), whose sole caller has the super block at hand
> via the written file's inode. Pass the super block instead and look up
> the selinuxfs info from it.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
