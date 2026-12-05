Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441332;
	b=wd1UOFXlymPOs3lgAmCqIRmpJD9XytHQmtE6F6rjASCrVLa8WGWrl9rrT7bGOXRfyfkQ
	 ZIO5q2LUBbqPlaLDHVKFawIYCnSTNgXQf2NRZ0iRTzHg5J20gYA5V/6hLbwzwXwLT+hSU
	 bYesFTPc6Dd+RBEWiYKJ57LJ3W1YwvLjpg1KfSpuU3418qgKlx+5yZdPPCTJl3wfE6JBz
	 96bjT7BhYmwIYCU2GS0wAUtKhx4qaz6sR37Dsjfyc+W33yxAf9AEFw2CbdeaUNCJLP0MW
	 iG08979Ls+u20yy6YTaqodT5MGg7QkXSXonYKUCaPK43Tnelz2Mat6Ki9G8jJ61v/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=ZESGjd+y++79GVLDyhreXxeRDHqMb2pUZ0K6lvRZZtM=;
	b=Vli9cX+eWwm4CTsNCsgsKztkbjX9lDadgX9Hlmo50xWFDaaSNuZ0xbo0yweRuAz8iLRI
	 RZmO+Oiz1QRqHCLE9fbYdkwew9LzPUpgBzeJvKrNNVAcH/OZ0vmQePiwGwwWv7fcLyMUa
	 dbmLoA3wFjggiquFvPGZBq3CiwXUTM1BoERCsCknTHt2n6SXGUwQb8yPNn/IpbGP03U6r
	 bZjWwND2smVs3WDd3zVXJpFM81K2bcSp16JwL6q3nuNkwgZs0Q4dzjVEN4xxZTEDMcY2T
	 uoSm+KZOzveksTefKz+/q/6HgcoB5YP7BsBxtk7FQQzbHGeNWV7np+jyMg/9s+YXDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OKJqYmTr;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421FD606A698
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421FD606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=OKJqYmTr
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921cf98f9e4so8896936d6.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441331; x=1797046131; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZESGjd+y++79GVLDyhreXxeRDHqMb2pUZ0K6lvRZZtM=;
        b=OKJqYmTrf+DYXq2sRYM6l7S3ncqkeeKtsO8I38qWYGa7CIA0hhML7qt4bSfc02N+B1
         j11CAefpPIsvdvrSiKiJJ5aBLI/yAwGhcWgG+YaeLZFZfRwsa337CZPep+htq4p4lxCl
         ZplD0xXuxWBbukFbiixe/nguOYZF2Y6g1eMnyR+CYp93+yRYhZDFNS2glyhuJUiZArJO
         oo0g2UuC8+C4bPQK5PaZb7JmUlL8MghMCnSj2xqWpXVhlo1rwaJMlDoMzZnJeOm7rWTX
         S9eR532ZWOTGtqnbOkyLHdcwe33h3KXTa75Y+eN1Kj9/yHMJvW8j9gordLAhXWdRLe7s
         XmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441331; x=1797046131;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZESGjd+y++79GVLDyhreXxeRDHqMb2pUZ0K6lvRZZtM=;
        b=eDh+i+gxdTpozkKPDvppGzVBTZ3IwfBghYex6sfz4FC9Wi8SI+3Or6DZaFVOCkWCcR
         eI3+S2FRh3rUsHoOk/ZlnxJWe9U5SuRBjeZ9l/A84msvG8Klohg/TUVeDYnDAsmY/XZR
         Ls1JXMrcpnONe4b3LEPyH6LCsboHqHNRLXDOFnUJXT3v49rerCC73nmVdX3eTKlQY2CN
         /JU8U42ZafEjfIVJsHHyntunIY8tZggdVAUcV8DZC/4gQcrAKF/LjLDB90pqJWM/T1Nh
         KTpT9QM/IilD/tBREmWaZD1RfHhNL0DiEiVboKn7PPD7X7QLSA/QipGOgkcfsponNlaL
         qa6Q==
X-Forwarded-Encrypted: i=1; AL+hErHDYXhYBPO5BTF2VXxHr4Z0+x5exIXK/qzACJIuNjqm2u30QZJtLL6TlMaBx03kDZ286r+eU4zn@vger.kernel.org
X-Gm-Message-State: AB4q+uGbCDNkGsoQJoS550QMw6G3ETSAr4hO4g/7at/lV4RXWPn7Sc9C
	kBH+ZKN8Hepl4HwTQYOYR/s/oPOhcUVRwObHEWIQGV5F0Mwicce+7i4gx4L9SulbHw==
X-Gm-Gg: AZFdTZfPT5wFKd+fHguYqrJGrgIGu8T/CwAEYv4bPTrDCiQyN99P5AVd45OdMr3bq9V
	hSEbjIyg0vAjsqYEQAI7gUxXAoia7GrdPkTqE9Q0tY9iK2uiJp5Dx90y9jrmXZ7d+wc7vUES2J6
	L93LAPC0aP2ERQRBKz5RW5PhXTs0Yal26g5r7C6RRSNA2FdgIXbiFjDaBHS+lRJ221ERkTPp9wq
	sbU5vg45++NGpxoTtqiakJRLca8QgjBCN0Q8Qph0Lc3cDVm22RgmijVYxaQBBsT9i9nTpRdIerv
	gvlPMtkSA8ZNCXTima0zG49OqHLDD3WlVq5Jnju6+WmM1do6qSFgNUxG4T1eV3rJP4jX8U584u1
	YKVlUXLevF0QArwOaZRu2KKlW64jo+WUA+7/FqwcLVrBw6ihrS7pxH2hWVJ/QovqaxZ6Djqi3Fw
	3lBwudSSly5AsjEK7q1o8Q1DQrImhGM3aKjYZ4jVBZJwjofXdqPNdXLEw1Wp1/2TGW6W5B+WVXA
	nwzuie9o4JLvPMxrr0n2tFdt6sFj8U6d5tyfrKs7AYBCF2f+82wN1XNsILNxkYdPjBFUqWIXE/4
	oB5ANA9vpeUx1R+UgCyA2br6PbmWTt6mukgP6juwNrcwCnRpa08F1kdQdMS5tvTdOZxzPZQ8JKS
	CHvhmIPopun4wCENkgODJcGd9aj1BR4WTaa/axXmwhXfzzpiX4fU=
X-Received: by 2002:a05:6214:3212:b0:921:26ee:3f4a with SMTP id 6a1803df08f44-921e1ffeb4emr65440216d6.0.1796441331136;
        Fri, 04 Dec 2026 19:28:51 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm37659146d6.6.2026.12.04.19.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:49 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:48 -0500
Message-ID: <27de2969793ced81ee264aa56bfa5f77@paul-moore.com>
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
Subject: Re: [PATCH RFC 14/32] selinux: make sidtab_init() return void
References: <20260928174643.2458710-13-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-13-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> sidtab_init() cannot fail.  Drop its return value and the unreachable
> error handling in its only caller.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/policydb.c | 6 +-----
>  security/selinux/ss/sidtab.c   | 4 +---
>  security/selinux/ss/sidtab.h   | 2 +-
>  3 files changed, 3 insertions(+), 9 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
