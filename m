Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763725;
	b=A9ATPQX6Xfr3tm4qf2gGciZyTHGgrs5/f1BZ4Rd3wVb8RTZeBkOXynap+5kmLNnl30m2
	 VNz3g3Gp3PZ9uEp/ZrjL//VnfVmcY7n1+aRqcX66zqf5K1MXNk8dg1oaG2bGeXNYwbsDJ
	 DMsCW56MZCpISNEVarz2YUSvLXvJx/lUoFnI2bPyYpWg1iUpGNxRIzU66DN1kHN+ctVDS
	 oEf+uFovF2qQ2gtgNkselNikDRaYHHhQKNEtLtYKpeIbHnFLZ48Qr23nq0A1bMXHOuOTx
	 UBhHjxRzEtOzrx47N2e6tQhH52FKCfDW17wjDd0uG2yFBzWzC8gvLr4vDfxaXeuZelg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QkiMI0xzasPj1mRVjMIvRhrUEjWR8JhOaKzMQx3s7ZE=;
	b=eXRmfwurFPlt0fAYl80744aJkXr5PLqSyAMgDrZN01vMgbPQ740JzOLZu3SNcLksEhHa
	 P/ZRiNEd+hhTgyHASdLhDIiSnQwCdFTmX4chv5Gf3JP8aLCmnbuRzbSJQJuc1u0Gwttau
	 2vDgiWFmGasGOYsyjiLbxEaY6y39F/Cq55liKZxLk+D+luIHcUsk5LBEe4SPAKUKS5Eu5
	 /xEXcS6Ap+8S38sKrji5Kv2TIWQscD56fWtCVTsXG0iEGbm+EjddrRzxWzQ6qF+ulW8BI
	 ng/UUWSzLsxbbMXBYpXSXUKUWOPvJb/vAmi33rCOeZSFdWbnskrxbOx1Akb0xEOcYrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXPg15+T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02816606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 21:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02816606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXPg15+T
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b6fc6923f7so3948527b3.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 13:02:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763724; cv=none;
        d=google.com; s=arc-20260327;
        b=QVuaBfUukLTbBe5PUD9VvB3jmbLJKYpXv2YZJ2zVTev+0kvHkaq9HJJSJrYypaJGxR
         /0rUOTmgRsYeSq9Oyj5BXqMPrpwt2F/UkfACuvZeH/qbjhC60bhNU8QmFKQEHkeIt29O
         EZ44+gEVquCPc3qP1251Qpp+v3wTm/f5Kb+J0QZk3Ya0Cw0KBGK5RrPgWZIzvFocw2nX
         HIYH9psGbrct7qWnvpncd9j6itPh0n+VHH3TgSTY0FInpNzwIkLkyNTArqDuR2S2Dkw7
         w5U3YQimi7+dGce9p0eXywxX1ciSZ1Evnzoqw0beWxBrkiAQOleYDk3c95VXk8XF+NKG
         KTSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QkiMI0xzasPj1mRVjMIvRhrUEjWR8JhOaKzMQx3s7ZE=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=h+Poj3kmHxhF3M6N+f5JQEyHNDFA2VkiHP83yf59BhyC2lOhl4fq0c6cFWhQRSIKqB
         i28NATsAuneRWy5Y0H4yUMACh/p+NDbq2z7MtqqBvXayhSCE4fzDzHo6t83hiWEfQSmN
         bGOcpcDeMkodaGpbRNykf2Wj12vchX0papblCVKAztjbW0jwn31JmBZr9+uCJR1xFO6s
         QziXdzijHf0kJzRUWzIAsS6WVsixEvKm4pHJKsFFXs9YHwGtQ09v2SH8xxShrIpbfe0M
         /SMPONKmWcMIPhkDAEJORycb+CCekEzcr4r7oSGnrI7VUY2eoj39rBtwEndeLpBRA139
         ObsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763724; x=1797368524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QkiMI0xzasPj1mRVjMIvRhrUEjWR8JhOaKzMQx3s7ZE=;
        b=NXPg15+Tie9CRLeQ2l36oBLZObMw5AE0R/+gw+XTDtzahc6p4SU9tpPuamddyZ04F8
         N7xxVlfOz4LZ1UjlDdcki1x21JgjUkhlbQQqqeJQFMYMy3r8T+3y4bDUsIaS3Fg9+56g
         Hyf8LPSeCoOjET/Cu9NiZYzB5z30I00/lx+eerGoHEgslgSoI1N5P5T/NFEeMyaQAuoS
         Gtnop/g+Ze5XkY4qJCubqS4/7R4FqEA42QS2J6r4ZyxXnIQz0MyoVzgxqfNy+pQwq6MD
         m+KKgGtlLJNoUxNyFp9OWWwAN0O0wWrHfjzeJy9d/fHCua+w3lvEr1l5m2n6Pz8fadZQ
         F70w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763724; x=1797368524;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QkiMI0xzasPj1mRVjMIvRhrUEjWR8JhOaKzMQx3s7ZE=;
        b=oEpmyXOMxrknaYaURdQXtpYoymhe/zehTUA/UL8q435e9NxaC/HEoKmZ6Spk/hS0o5
         1ueOEp0ywKo2PYSlKUuWgBt9MgSwzJNkayDU2L8AdZH9V2k0u5yGuvpEZmQTXoAcYDQz
         Nlvd9f8uNTaZQ6jDO4/7usquCxyEdyAzHsLk91xcOgSfuGGxGxB8dPiaAg0iOzcEhN6z
         pGZPNmgPkkO3j5ysGlxH1gFdyzvzlLLP68y95WN3mGUdz++V8FQF/Cyb9hPJfMOmgHaG
         0tp4vA910qmm4nehWaLIiSl+BlKTb0XcOgpIZl+JRUqe7waLC1hcjlKvHz61Ks5bpc1f
         Nt+Q==
X-Gm-Message-State: AB4q+uE/TvfYo6ga7JoyQCc0/V/+DCuexGP8c8dM9vW5pyk5G77pSlmu
	WInGeTH46UNa3lXea2DVih8mLCQSS3lfMLyhl5m5S3H9Pzg5NSAle88pqkctsF9u0eNeUI5PGdI
	bp+xI6Znc1bY3xeRBGOsSOTfX7sZMstnWBjBa
X-Gm-Gg: AZFdTZeUmLQmYI8KsqIlKzFnu05sjcMOlbk/A8gNSjeoQ/Qmx8wLNuDxNKXf2p/Ae+R
	+sF2/dl3unI0Wu6ZUtoAWGXZ+zBJ3j8CfjOvfCBdIvHQzYvWMzQH7In7AMOslyEwXJdsasvcPRY
	wujppF0IbLkRxgR0uqegMTK876oDk7W1Vk904daJPW9CS8LB8fcaM4RbQsDqJ6cDMSiKRe95Qae
	vz94CDB0iG/ksvLLq2TCjRF89MtV66Zfo5s4ZYeDQ2+v6X5HHgWEVFnjtFusbsRKgYBPwHQFXhH
	+Am51DtKf/ZS7uG8fyVaRatLHZIiEjcNQEtgJ/WZJ11acXcsJ+A2vwHPgHoybAeGdhAscFkSpIX
	VumNlB6s1rxwoyKxAacxwWhx8effAbVYAZrOkcQTYUK3Ay2E2Cz6udtwN8yVZFpPEOqnhQymD9L
	L/opl1KRe/jLFaldNwB2cZGB4trJomeJFXv/hegH5W1xJ5pnNR8GNorK0WGw==
X-Received: by 2002:a05:690e:168e:b0:67d:a096:d8b7 with SMTP id
 956f58d0204a3-6802d926b16mr213571d50.3.1796763724001; Tue, 08 Dec 2026
 13:02:04 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208193930.31603-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208193930.31603-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 16:01:51 -0500
X-Gm-Features: Aa3M54rLkZpOZ19pSfIXqreAp_e-EksWwcZ-R2jLPEGbbyS8S2ZhGgu-LTC57uI
Message-ID: <CAEjxPJ4fjW6fm+WVY=5no50g0Nntc2mcTxYeuPJgh77xksd6AA@mail.gmail.com>
Subject: Re: [PATCH 1/4] sepolicy: print audit records to audit2allow without expansion
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:39=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Use printf to preserve audit records in generated update scripts.
>
> Reference: ANT-2026-22DGMGV5
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
