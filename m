Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441341;
	b=ohxFVr99cd05eOH7uThQWZPwh+ef5U+rYYKSvqyCS5EC6YXgihoYFS1wMuVlFySL6Gsx
	 x6whDBMBVivBolEwZUUTnavPdBAhrA1Sk/0LslSnCSwWlroMmvA7Wf7r5QvHgz/K3Favo
	 68o3c5JxSXOLTN8L3Rg7NAwxnUJHMMgFZtU6+TrhBv8Eq/d0Bsq5Qq21D3lGYsfnc9j89
	 cCrFFEtgzSwX5jRHjsYPy1eo1wcyK4brdjVFzi8Zk3eSk4g12bdJ6nK4/woR7i6gqy8Mv
	 gRi5BghLGSqPkCxlHG8ouS+lqmkI89n0fMHxSpITdWPA2IgOxeB4AcsBoekbHgRIHsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=YQEYgE6w44bJ6u77HbNz8JwknZF2puED2fp+6UyCEyE=;
	b=wWE4eNFnnRgUlIIRYg+KKGZ8KqoAvnWL0ucCuscWlNn4/T8bDaeW/dOU3CwnwwqaKFNh
	 nXyt0ILrvSTPwwf1o0bFHda/0qlIcbwkA2PAVzs6Sxw7mPgl9kzVbSZsOYPvEZ9ad+Soy
	 GxMM5opgWiIai2RTOvr2HUJObDn1vKrpB2mfrpX1vDMcr+4Hiz/iAFUZpeqdWYAspTxis
	 BWqdnN7mZUzv5UxMxxKX6L7qCN7zeY9p0jQYsbsiZaoBuSWNJqLCNq+4batIche4GY6iv
	 UamlwH6XYvsGu/q9PmA2HrGASDI7HZ6pKfzDLYAnG/303TsypoRNjgtJw5jM4Q8bB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QjvslbaI;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E18860A260A
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E18860A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QjvslbaI
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-949657a20d7so142550985a.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441340; x=1797046140; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQEYgE6w44bJ6u77HbNz8JwknZF2puED2fp+6UyCEyE=;
        b=QjvslbaIhaW6PUYNebISpfT9ltdUp8UywvdACS5krptTcc5NLaIIYOUgW1vC2610Vk
         724M48qqDkZ/jS56WIyN11KnaqaOWHRkq0fOYhJau3C9hrMScow7G0JyA3A6zGO7ATtx
         J6pfiy86SrF4B24Srp9jHrX+sG6prX5kGvNwlUe6wizJsxnwTNLXe1OC0eU7CADX2Wzk
         E3TFE9OXDinF85/YlWb2/7WgZYlhrLWV4k7WmtPbcoQFSOQFW42zaVVRgRG8lgFCcYRA
         a/Bq8uf42If7colnvIA812yW7iBeNf1U1vUxjciKirEfJ+5Y6u69UurQvL9R1Xdftmzn
         au6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441340; x=1797046140;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQEYgE6w44bJ6u77HbNz8JwknZF2puED2fp+6UyCEyE=;
        b=rqOyrXfLtz6ITYMHGSgCLIY4hEv54GpD2mV9Yx1HxoWvoc3l3uoZ4uHGY32jO56X1v
         F64klsr5QTsOYlJbAOPy2rACfbuGkAFjqgZOZiQh2Z/hBgVmelvUXJBdjfJfZPF+M+X9
         jvDcpmVo1CgSUwa6qcn15W964I0FvP63H5P9fMXEfnM7M6QA8bz8TJ4sgR/ytZrXereR
         j8j3EzM2cwhaPi63yDR9DznwtleYParNM1wnOEHjlWIk8ccf5MqeMqX/lbmIbUi1IDIQ
         yrfJlmCEET+ESJ7bDpymYgLcQGpNjRTKEfJboyPlN3OPLvvqHQPcUl5rxZqy6y2tXn8u
         4OvQ==
X-Forwarded-Encrypted: i=1; AL+hErHTdbbQIqB6fqNS9kqM/YNYgoxbJRoS5E8Fb8+z9q8PW/+ETay7YdVO/q8Qk5+rxwU6cp3cOZNf@vger.kernel.org
X-Gm-Message-State: APuU4Z92OtzQmuuAb/Z9gS0Dfnq9qAaTr7DIzujwcoIs/JVykZ3GJ1dl
	LylzmNWPZbX3C4s1pxo/dUqPN7VFLZ+BkimYdNHB+o/JXMJAnQFSqYqT+m6m+2vkpQ==
X-Gm-Gg: AZFdTZdz8uVZTd50K7rJ+keVQ8lfLPSHT19Wbkt79TXYFrWFEoR8IA5912U8oO0B4ft
	phwaHX7wYxLKykAEPMp0wE/Extf5PQ2kDR37ABIMajb12IVcwnViKR/DLtKpopbr8hWIt8CHT5V
	p7l9rVBSm6Z0E0Gxv09xN2Lp1SpflQNONzi6QrYXQeZLum/JSuTE5QqeCDP+hSfECG4zUx4+GTZ
	lwdJCupkmPT9iL+AlNqfAjxkjq/LBsdf+/8OIPHqbYn2KpreHv9ofOUykhpv+64kv2H0JiIs9mx
	OVHI64qdTNUndURtIG+7JJL6WeOi9b7sn2lqrvi9ebJi4ad0NsOqgE+1kbw34HLqU8DNckLlreZ
	ILslE0nS1QWZyXcF2ECCFVvvdcw5uY1Y9TJ7k7gbkD2uu9tB1C44HBBZ8iFsPk+u2YwQSvNXArT
	4FYCVsBhnnA+GBjrym1ftTF7PdRauE+CsMBDg6nHvmSlpfPdb8DOdoZLJN9gE97Gx+QP6+L3lDP
	K5cu7+0hvg2ePnfK+WNYYXukKzMvVZlb1VO9Tre8emn42+1OE0mBWcvOM11qaopD8yU41OiGELS
	ejRW5RXhyq71ANvBy/qLnixDaiy4TDvZ/LC5YkUjwKAp79kVWUMacsnm7c2EOhwZss/DwTMhjQd
	TjHT4S3DAjOso6YOJqlL8WM3/j5ZP1Q==
X-Received: by 2002:a05:620a:4722:b0:947:7f5e:2b62 with SMTP id af79cd13be357-94a82ddfa7emr679243285a.37.1796441340484;
        Fri, 04 Dec 2026 19:29:00 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm384450585a.10.2026.12.04.19.28.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:59 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:58 -0500
Message-ID: <08ca47ee084e99112d32e954f492283b@paul-moore.com>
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
Subject: Re: [PATCH RFC 20/32] selinux: consolidate MLS context copy helpers
References: <20260928174643.2458710-19-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-19-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> mls_context_cpy(), mls_context_cpy_low() and mls_context_cpy_high()
> only differ in the source levels.  Implement them via a common helper.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/context.h | 56 ++++++++++++++---------------------
>  1 file changed, 22 insertions(+), 34 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
