Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441303;
	b=5DjweBcSobSvgDM9WBB7p0zJrk7qIuAhltvE/0ZoHyDsB1775heShlcx36VVHhsnPVvv
	 MzXIpjvSTc2mW1BT3ZWlsPBD+PX+obOqo+f3ET19VXg9A/9lW5gAjRF7ImeFOTqXrMhwb
	 Iajwei7I1kBgtJg98WPrhkVoVJFeBrxIbJ8EMdRInkuce7fJhRHhWJAfeUiG2r5lM4edy
	 meQijcD+RZClr6Wxbb5J4bG3eFhPusEKFxp8Yp5SntFJg1MFsLv3dEheJFUyQS4O+ytiO
	 zavyN1l9CvKp3ln+oTdDVZWgeRVUsc72o7dtKb2KvdWKIUJDHKnr2AZYGkqmI4z7mMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=wV6AgxzhtCywY8ncJGPL/gEV3NFZsYHUH7qQlcL4g+A=;
	b=2/Qfe5NV3TlDLp1HekkmkSBKBEqo46yfnak71wKSMqe4In4XgmiymHaEs14NvKoxaGXp
	 +WIy74fAWcjWfxJmU66z2aG3Kmfa1a2IUS305nbma4JbMUl7p/zQ/aBy0KCnr7v0wGkT2
	 FiVyfMatJq0daV0YkfRLQVahyF7hVyu/saUa+/6lpOWAsvrL5cz6tDUDJPFG6af1ID6hx
	 3WnNz4B17HsfS3iKkNlWPm9vIkgth8Wl+jMCV4UrUm4ok0rYdhpQh9YQOQ8IYTI0Cxsze
	 9R2rvYcO4gbCgIsErb8+LKnmz04GenlpStL/r1WoRVR8o35Y6rqiL/5rfaSR5FRk5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PIlYdQKl;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C876E606BA65
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C876E606BA65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=PIlYdQKl
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f2f2edb19so140917585a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441302; x=1797046102; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wV6AgxzhtCywY8ncJGPL/gEV3NFZsYHUH7qQlcL4g+A=;
        b=PIlYdQKlRqhwqXsHAMXJUdtHDxNQ+N++WvTdwo0w2WzE3dBzrJifYsBDGJuhanJdZl
         5g4oBtkMBTE8+82wTznYVFd/fYW942Ckz793IlRAGXsGaV9J3rQkgdDdUNGKyvVsDMVr
         okoXZmFI8EVjNZs8S36Ln5ooQq38yv71oQ9WMh8eURllJLHhWZBU/aiPfAJ+QyAGtb57
         4Z/4EiG5/lx2ZYZDTgLNnqQLm+m76RyH4w4PvL+5wMqGd4vLNbG+Xmy7uNcf0ZEXeHbe
         IYwGNG1GwIMoSKiJCuNMsrKW9tY21mScm9CsD3jhbVY9EzpupqCYpWe6UnbtbLMwfzC4
         /ATg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441302; x=1797046102;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wV6AgxzhtCywY8ncJGPL/gEV3NFZsYHUH7qQlcL4g+A=;
        b=k1/9MXgicRoUG0a74cch2zSQw2UZiO3MUBh16oXTc+JlWL+XgicIB2a+jibMNQ/usx
         LtBRposz4bnN5K3Q+IAkO0OoyoZlvDhy9UJuDHncsjCVnCn+0roO9X8uVL4drG9sVCbp
         FHAw2GeBE6vdCUXvYJbWC7Dm9B+xql2ylr/UbJOQcS2FIC1MVN/uL2b7693tXQDKaJ3X
         NC93lrSIniHDQQGu7OnfLJpYXqWEvt/FbBL+PZQdVYiFIOwZxW1Zf4mJIA4U2VkZHlpG
         wc3ZAq4YV087oMH4NXsL1rKSFkDmh/NI0Cl6B7EhAr2SEzvwh4tqBQYvsYnJbBiYCAQH
         agEg==
X-Forwarded-Encrypted: i=1; AL+hErHu5qOml6QFd0l64LI10CNchJh4B/1X1Smzmw1NjebOfbB8yewGewry47lR0tLDPguVoAOM4o1c@vger.kernel.org
X-Gm-Message-State: APuU4Z8EocOON1aV/5lmz5TnAfIzPv/4C8wclkbqIy9fht/68NYyp6hs
	iPG+uzOXyT8Bdfoo/I9DkZPbwZO3cYnXqqCwrqCExkJf/Y/2ptF8cPnV8WI7nCLixA==
X-Gm-Gg: AZFdTZfdeV3GoZw+o77V4jd02ZVQ6uCocmJP9Dm0k5j2JNN0Q08FTLI/UlCFqR4MHub
	6huN6gTCBqTECCapGQuyI9kyavZ31dsO5JeCl63qb+BLMmTTsjPChrE4bZDuBfHbxPgYabf5PBb
	KFSrkYFDl2lQrdICBxAiBkHWmJ3GuXE5aKvtUpiesOOEp4h6L6Co4XPMV9FVELSNlkZwEKqvMNu
	0gdSewlk1xkIe9ap6Jd7mq8EJQP6maQC7Eo+NXUtmfn7PqrSij+pKJ2PK3a8akicJhhRVkSjHmB
	i4gVgTNCwdqMpDLGwLmaXpvSOvFQL0GpocT6MHUbodpsGEPDJQIq5rIByTl+I/UuV4ntZ+6OrWp
	/oXi8ikSIRSaj0wnXVL97FQEQUl+KsBus33n6Csvm9OTljOwxKSQMGYrruPGtbgNI87N1usIKO/
	mEDOe7UkAbdEQucBhSNsuqS1tQgsnH0RKRzQUuNcA185M0Vae4FdKBtw86oi+hhxh74Dv5zwRu+
	Jof0MUxvJ8O3Pq7dl+9F8s2HNSanPCXpdzucKXb17syQ5BR1jZBxW+fL9Ti8B0xY9L6vlqWS5AA
	Rcw1g3tTiKxpZ3M31Nw8WvGnM8XL9VD5j/ugH5TMUWF/V3h9Kx6pFYredsq5JLGRWI9Yk19/rpy
	8bd1ysqB5L6bHROc9I6SKU9lTNmwpqw==
X-Received: by 2002:a05:620a:4155:b0:943:faab:aabd with SMTP id af79cd13be357-94a82e15653mr584198385a.52.1796441301708;
        Fri, 04 Dec 2026 19:28:21 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f3adsm394226085a.18.2026.12.04.19.28.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:21 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:20 -0500
Message-ID: <2a5d98fd538cd6033290fe804c395c3d@paul-moore.com>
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
Subject: Re: [PATCH RFC 1/32] selinux: remove unused AVC update events
References: <20260928174643.2458710-32-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-32-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> avc_update_node() is only ever called with AVC_CALLBACK_GRANT or
> AVC_CALLBACK_ADD_XPERMS.  Drop the unreachable revoke and audit toggle
> cases and their now unused event macros.
> 
> Convert the remaining update events, which are only used within avc.c,
> into a local enum.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/avc.c         | 26 ++++++++------------------
>  security/selinux/include/avc.h |  8 --------
>  2 files changed, 8 insertions(+), 26 deletions(-)
> 
> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index dd8905648b6a..936e116b01fb 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c
> @@ -812,6 +812,11 @@ int __init avc_add_callback(int (*callback)(u32 event), u32 events)
>  	return rc;
>  }
>  
> +enum avc_update_event {
> +	AVC_CALLBACK_GRANT,
> +	AVC_CALLBACK_ADD_XPERMS,
> +};
> +

...

> diff --git a/security/selinux/include/avc.h b/security/selinux/include/avc.h
> index 87027a934a11..0f788dfc66e9 100644
> --- a/security/selinux/include/avc.h
> +++ b/security/selinux/include/avc.h
> @@ -149,15 +149,7 @@ int avc_has_extended_perms(u32 ssid, u32 tsid, u16 tclass, u32 requested,
>  
>  u32 avc_policy_seqno(void);
>  
> -#define AVC_CALLBACK_GRANT		1
> -#define AVC_CALLBACK_TRY_REVOKE		2
> -#define AVC_CALLBACK_REVOKE		4
>  #define AVC_CALLBACK_RESET		8
> -#define AVC_CALLBACK_AUDITALLOW_ENABLE	16
> -#define AVC_CALLBACK_AUDITALLOW_DISABLE 32
> -#define AVC_CALLBACK_AUDITDENY_ENABLE	64
> -#define AVC_CALLBACK_AUDITDENY_DISABLE	128
> -#define AVC_CALLBACK_ADD_XPERMS		256

Let's keep all of the AVC_CALLBACK_* values in the same place.  Splitting
up the values like this makes the code much harder to read and with the
values being split between an implicitly numbered enum and an explicitly
numbered #define there is also a risk of overlapping values.

I would suggest moving moving the avc_update_event enum to avc.h and
including AVC_CALLBACK_RESET.

--
paul-moore.com
