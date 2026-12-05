Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441338;
	b=baWT1X2ZAcdDy5Zi9qj1qYV0qBHdOh1inWfNUBM7RG7FyZzaW213ovUwI9h5rbCq4dtv
	 ALmxOeeYcKdbmelW20AuUUImXbYaTS/PtGZc3Ji6U+Px0yjsH9T85kysUFIyM1aiy3VzC
	 zoxMuCYIUMrZjVa7qzUfLBOEzd0b3l+dg+qmg1U+JgahoBuISPKAqbX8yWA+8h/Ai8Wqy
	 cgJP2bA22T+w7QBlmKbzF14Ju48bG4fEHCtApFFDhVZ4U/q6mJ6sn60Yr751RMY6twdrf
	 PjcsNxvC3urOynz7VIyz5HOWZtkN5YQt01mBXiZuq2OAPA7reoMrsv9P2BEYvir76nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=/D/wt6XqBbsNTrbPCIV5M5qwU5ecMjnK5UVU8a6xnfE=;
	b=4lQk+ZKXrMMMBS+HlkEsjudFJT6eOa9+nuNb+5DE1+Pi7cvwNQZFgpWuwrUeccz8FGmF
	 T6kzNIGsoyBjUTCyemo7Zb3LNYlygAeBSu20G7HUipkbqWvp81PZTAhDu7d5571H58mZB
	 Aui5B2m2ddwDWmHAxHX7d8g9G604O1hbPF2+6/IPV/pN1nxK5Q9j9kFpnKwYWJSe7pIeL
	 Bs/lA86RKCoULjFM9jlBhw/lcf1njSNeKgwHR+xCK5roOYQoDoWu86DgypbMvpTB2PZb3
	 iH9LwYjv2/rvgZjPfJliSqPvG86MEs4ujsitRqxmTehQBVWRm1+ylVnFdADJWaQ6Vgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Xb06S6nT;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4918760A2606
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4918760A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Xb06S6nT
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55c38cdd5b7so19827641cf.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441337; x=1797046137; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/D/wt6XqBbsNTrbPCIV5M5qwU5ecMjnK5UVU8a6xnfE=;
        b=Xb06S6nT5r8iuG7UaxIFe0wWQS0xlWLoo6lWFo83lEUdPS9PYXUhN7HmOaWNYZoPEA
         JrqlYEHmt93h/mf4U0ruJeSd5p6WAP4AicvlNacQugvZ2cicqtLFjHfcWGVOG3AGC7/p
         9uTxApKwKHL80OTQVHAZ5qt2Isd2K0rq+o6shgiRnIk+hjEZICorUNexykTHD8tBdiMg
         wIqILQm7g+wW+nWLhzOYwmNTfqXRGNKww7g9jn6JH7EuMz9K79r9THErViK0MkXnja1M
         RBJjwExCWGXdIcYifMKyKGMk0lCuAfTdbgyJxS4iASfeyu/FNGeUsEOvErOF3S2GKIG8
         Yw9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441337; x=1797046137;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/D/wt6XqBbsNTrbPCIV5M5qwU5ecMjnK5UVU8a6xnfE=;
        b=dqSaWidHqkoCjHf92+Wt6IVBJHHicVFkgSVaumyKJojh7553vgiuZPw6YhZPJKYpq+
         b7hwxlqql068t5SzpOF6+6OiGU8+V5mG9H0dPi+5u9vqMwBwctjW5ez5gvU/Ru9bRqgk
         Wk9x7t/0YSQ3M+Ou0X06unOYoVIVywrUM1OfchjdWtgNzotP6nMc6tnGiwRc3g9LvIJW
         nKVaGGRkbyjoVKZQBYncVJkp2+U7vMtg55mSGYvtS/b7rXT3EVcashb0E6EqwXkmRFsq
         Tj9sMra0TD4tjHQMUkgjd3f/l46g1D7ZfIpUrXwqF0AXR1VJllQikbpW/N7ctgYJtGxt
         4nsA==
X-Forwarded-Encrypted: i=1; AL+hErENxWFpo51RMVABOybCzTGm9T/Q5ia9M4Bxn9mJD1yG9gyfsgMKG84QdrfBRjcDdmWoNbjcfFxO@vger.kernel.org
X-Gm-Message-State: APuU4Z+Eu0icVHfnR6VHBGyWsS2Rvu9RDffnPWyowc9a1CMeTM3zsPJL
	Oyb96fucLeMWTzO5rqJXuX916uYcmP8mVfmlt1E1M5EuSYw5484Nw8elBTJ99akk6A==
X-Gm-Gg: AZFdTZcNpXAkRK6H2QS+Wrv6X4DuL+bLpu/2/l9rQWzvlAel+d6PNlK9pGPE2Mn8081
	Le7VhLdPt2fCQQrsE6IYFNV5cYlxPWsq0sHYTDrYuGEr/F8w8RdWkEp3EFGzSaQ+epWBr3Nza4Y
	8gYE0199PhBf6qJe5nyfjhLHUV2mot4FuFKfphske6sSYFUuXuQ49DlbM2dCsWsFxiys62d/kI8
	35zYShSJZY/dwXSGdUFelPNcnpQTNnjW+3hib47PHNXrDd2ORhVA7fo7oZl2p4gdmvNusL51lD8
	Jlty7Y3D2Habw3gmQ8iHeFmjrHxO49t2taxh2sIRdjSXMDReRLr4XzIjmEBrMdGGobBld96yKJd
	CsJZ5B1sgK1LZdT9/wnDyuIiV1m4SqMrnqy8N3f+MHIuPdoeWek6gZD35vXNhrd0h5+a7GxNuac
	5g9Ohqbygj3yaXwNyWI6anE2DfWJEcwUcb9Qif0unFaqEwJPNpVvdf8FYYjqtqZTXXaKIBw6NgX
	Eo1uCgaMSX2mWYorkjKuHYcxhnLMbwDc1ruzx79IkuB7Ge/rYhczwMikTaUHxMRKujyq3ocVVJB
	PnTf2NgZHGvGblYr+spNuutduxJMIJ+9C162cf3954nebOmP8a2gewizM6hNLVbbMZEHp+h7V6b
	uvggzj/arSlI1i8+PBntPLoe2xQGFPrk=
X-Received: by 2002:a05:622a:1dc7:b0:536:6013:bea6 with SMTP id d75a77b69052e-55e385b1303mr71647941cf.2.1796441337214;
        Fri, 04 Dec 2026 19:28:57 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36565b4bsm36478831cf.1.2026.12.04.19.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:55 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:55 -0500
Message-ID: <d726370ab91af9a40066ffdf75cd36d9@paul-moore.com>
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
Subject: Re: [PATCH RFC 18/32] selinux: drop dead NULL check in  sel_open_policy()
References: <20260928174643.2458710-17-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-17-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> plm is always non-NULL on the error path.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
