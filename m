Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441357;
	b=v6YTqg+6MlfuBFqjixDca1/Ztw551b2lI+D339I9POh9xaQ7GNyRHKdoXaUTuNu7G63b
	 OYlLz74hgbiAdHQzrFUGYG6IkCc5D6I6ilohtS5yjGxVDrf0Xw42iB+E1UmpcJ5yrPZck
	 EeH3U+dJm01hKx3YWvZHtwJqAfEoPbyv1MIwpK3dhXnYe0Anwwm/lc8eAcKXyZFp4w6+T
	 Zic+WpGkmKVcY03U/jQ6rXNIW+/qH/V9WXjZp4WQiw9fkwigwKK/yv4+R/2dCR4hOy8gM
	 dGUdaD3WD6KhrzNhWSVZ0OHfvlQTxLDRNMlIX2M0DSEw9+V6A7hl8WRWZyVNOUonBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=BFLIxiLQl8HEliJ3qY1DGeiI2LzxutBmQKwwVOONs4s=;
	b=mhWDORdtpC2HQ7Af8L2WmOg1EOsx+/aFEyAQ7246C/cH1QWkhSNzvLX3z7ElY8LIlBj/
	 QRQE8KCj6GS2OXGdEcedRqit4dI91s+gZrtyfOwwf/foqHK5sjth0h4uBFQbJke5fUyfm
	 5HYw35m4dAQUDSbncElAs7srt73VpvOXpGcTJQbYZ+DaXcuuUF6GDR6GfIpovCCL3fYgb
	 OlONJLifJj+Y6EywN4HBtko7BZk1dCsR9/+ZVdpGHvhHsHFHEzoG49l+Ol7XAgGta/Ja5
	 HPkNKNADltOZxNWhL5r+cFs0WlXtxG0PjW/V3iAmNje+WSQE9R6fo11tRqCue3VAhnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=e1lyZlhM;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125C7606A33D
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125C7606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=e1lyZlhM
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-943e8d35f74so133275185a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441356; x=1797046156; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFLIxiLQl8HEliJ3qY1DGeiI2LzxutBmQKwwVOONs4s=;
        b=e1lyZlhMl/Vo08tS+dMQ6qxG4TekdkAXKIt6EW+Mmp3TkN1aKa2SznZ+Wn9pdT9v3M
         z3435fIwTxLkOxc4tmap8krsyFVfAdM25dt9vu7hZDlvLCDWP582wJT97y6ai/KUA72J
         bUW3UYA5eJJTgB3RZaLEMCOE5bblmIdI3vUOILkUXMS9Hjvj3W4HyvQuYcyZW5LrMS5E
         UzIOouJ4NXUvrI6hLrASTaoZo5tgmXOPXCpGTkJAprC9betdaTMHS7LfwO5Df3O7lcLO
         /HjHWVolLUFIa8j075/MoOcJ5OsRyPh4x/BCRnGPo+6CvXuMMLCc3Jbz9ao9e+IC5lOw
         2ZTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441356; x=1797046156;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFLIxiLQl8HEliJ3qY1DGeiI2LzxutBmQKwwVOONs4s=;
        b=iNhXkhUH3yNIbr14wpdZ+yUYU1u1w0pWf5U+pQDrenV4jJ92lFR6vK93OAvOo0fPCv
         TNHDxyVk+J39RJrRmPDrJ7fEFIXNw/590DzsURipV7NwO7KBSaTArbUzXm8UOEuCypZU
         pEwoGBtMOw1AmjXEpeMqIw/Gi1zdJlIeNXPRveK/vjCfPfFQXCjA4+svLExvqwc9dMV5
         m0rPN3DJQvU7GSgBzzZGsTzU3stlBbX68VBhVfXPxo5OGFVF+Qha5uJyr0BEQwwj1EqG
         cmE6X50OiHXobpEelB3E8S8QQI1O8WV6jSY8vgfJtUvIUfe5+neIhBf0mYnEQ+UE1Qjq
         eMJw==
X-Forwarded-Encrypted: i=1; AL+hErHFtFwkXNJiIANUtyrc89auZmdnqA+JNEALVg5QUjqrHKymh8VcDhcA2rXipY5YKgMvJE6Q1NBE@vger.kernel.org
X-Gm-Message-State: APuU4Z+B3h15LJMNa1AVOj7dYWGwbEC88dZ9iEcPz5cfKmFzWCzWtCX5
	j324JJhYPC7ZaC8DOX+z4xlAOp5xeh8Z9mB7+ogYdF1kADRLivOECYgMh/3f4vNo3A==
X-Gm-Gg: AZFdTZccYDYyMW4URYjBmF1hhXSZK3n93JrazhNnEbApBTDiElr3oBfIEP4bN+Lkkdp
	K/gQ3vnun3sBV7rEQMAPB9KwrNjU5alj+L/XYc3y/lxcxpv1q+VYWhuEtT1Zu8amX3xzbbCEUHw
	I9wTo1XBk8WCesytF4PGDkggET/jAPdE5HaWN/5+S6GAvRnLPdX3QHssvuw1Lcl3Q2Qnm6GZneO
	UdK+SGzWuoJESNGCNWb9A01A1bmkyV6zvXY6tBdM4mQydh0iWNg07THTsdwvw7ER3bIldnqsaxh
	0OA9ciU+IPgUOg4nXdbM7eW0GVd4KJfwegsmVPSS5zF1kJSx5YyJlDZc6rW5GBEqmSDRFfBr0Hq
	w56ltDmj79AwOd9U7bXcX72SCKIteMSpZhHgFJhLr3raqSu1+bgw1uBCrxh9vRkW6bZ/Hwe544i
	WXUBeEQmBLlmt9YJbBpHEYSNTJk+KXdzR0dO/i11JRPnyu9hSKnUWFAs+u1XEFnliTTSCMYKIwb
	y50a4XArCdRXa/sfYmxn3o2daSvHDwbxRljf9Bc9SsMBlXJ+uCSOv5eOJ65J0J2qpqYwTMWY0Pg
	BdQYIR8NkxZ/gEVHz5ukfD3IoNJC0dzftdoYggRv8VxlU0rLV/aT2ht8NbqbTjoCTnN/Y3gGZn4
	xwq4MriIRZbrtDwg2hiiCj/NJ5IS11A==
X-Received: by 2002:a05:620a:1309:b0:949:7502:697 with SMTP id af79cd13be357-94a82e19a9amr601280285a.63.1796441356156;
        Fri, 04 Dec 2026 19:29:16 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38c388sm385124185a.3.2026.12.04.19.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:15 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:14 -0500
Message-ID: <8b78f5f1ec6864a805abc42efa7006b1@paul-moore.com>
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
Subject: Re: [PATCH RFC 27/32] selinux: fail mount if status or policy cannot  be marked immutable
References: <20260928174643.2458710-26-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-26-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> sel_mark_immutable() silently ignores a failed lookup of the file to
> mark. Since the status and policy files rely on S_IMMUTABLE to prevent
> writable opens and thereby writable shared mappings, fail the mount
> instead of continuing without the protection.
> 
> The lookup cannot fail in practice, as the dentries have just been
> created by simple_fill_super() and are pinned in the dcache, so this
> does not change behavior.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> ---
>  security/selinux/selinuxfs.c | 23 ++++++++++++++++-------
>  1 file changed, 16 insertions(+), 7 deletions(-)

Agree with Stephen about these changes.  A number of the patches in this
patchset have been about removing dead code, let's not add any more.

Normally we try to avoid adding BUG_ON() calls, but in this case if you
commented it well I think it would be okay to add a BUG_ON() assertion
in sel_mark_immutable().

--
paul-moore.com
