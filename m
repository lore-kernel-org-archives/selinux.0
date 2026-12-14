Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273704;
	b=E0Aqq8PSAVRJL5OdrFMYF1o6URLTdYvjg9hzNFJP1XWVgh/rGAH2RrdR60UCmIs8WvMZ
	 qqadrXNxE2B7M9zeJX8BaGDBxrQ48YhU7XdwHMAm8xvaqVAEiCP8yB1bqu626ig1XQnSF
	 F0Ac23FRhpvXXYnKwQp7s8hgYMzzrCP2ydRZ2eaRQLiV64zssah2pbsQGmdMYOOu2A+7a
	 aYr0il2ULFWenlOYCleuCZSmKzSQHlJYIH31vNYmWcpf9rUh341gzvk32K0bD8WH0i401
	 RrC+KF3iPk1eJFTIqhpYRggZMgx4JgJzYqjYBPAUEeJ/XiwZXpyUE2KF4igPVhvQe8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lPihObIWB5GUrNrWVFOqQuofsIVitGpwTB732ADv+vY=;
	b=dRb6TKCcKU9eYvclr3EiB+hMwMfJ0BFq1AEBTYKzCS3phK0ESknG8Xxfb71sVC9BiEfX
	 xYMIGx0V/ui/7+1rO+Ry0tH9aQDbYu3RT4f+baDm4bBwEjmbEob70QhOTGsBMMWLgcseH
	 IeM9DotYSVT3MOefrUwgR17cUgHAdRWtqM8XYBzqshgXvID+rSsXOyJjZFftvFtboEVd5
	 3xSVlv1NbkITky1u7IuQ/yChixO8L80v+YE0FfoiI+f9rDSmboQbKJkgQSjbebum8vlgT
	 ERqBk+DYYakovNdCBpDARPi61hXa14uR55m1aXT0G2CJo13HqHQqKazdYyU63rkuPUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN3KXKmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92217606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EN3KXKmJ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b10d24345dso32914987b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:41:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273703; cv=none;
        d=google.com; s=arc-20260327;
        b=iZbO5sGY+/nhUT7x+4cnI+KnI+XJIVjnvHOJwBRQyZEJoE26jH6P8jax4HJ8qfWC4b
         BsmBipQNESB2lo7aCTlGko8psmUEM2dF1GDaWvFcVPCRTZzS1Yw12XJe/je1kzoRstpb
         3cbhAlhfp/QqRLvTiQp7kTrE2Yw7/9+P6PrbYkdnZFkfLaRj0yBTOfy6b5e35RvjJUkQ
         ge3LXXge9TSLnFBbsvJAk/SmILf8r9DzFnnDAHBOyY/xnDe5//xp+1fVP92cLGnVWgSC
         ZYwICXXQ2BtjDIToDL8SQcefhxOQ82uBaQnmBfDloM7hiNzy9yfKPjHAXHLAaSsV7WLx
         pD+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lPihObIWB5GUrNrWVFOqQuofsIVitGpwTB732ADv+vY=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=kClVcosvQ5EZ1+cXdrrDSfls8e64kDnpJIHYnDfK2How67DAnz1fp5rLa+7rqqCgCp
         VQC946aR5V0NKTDF1rO7/fMaZrXM/Pv7pSl2Gmj3Qhnaig+cX11Ll5V/6Pf2PUCqwc9K
         6LtWBwY5fosqk48mPRaWJFuSZMQJtSLaQIsOg33TiGybWkTmiJ/CoVutmZCoG2rhiDHt
         lLovt+GCfi54Pt0zj8Cr2XVkrJm+DFXkDV47HhX+UGGeztg9e42cw0O9ZpZXoMHUhPMQ
         rJl84uX3swmfFtd0xswpAEcl25GpUFVovcU0eqDqHZV1jqOZLYH8PIG4Y3DqjgUv+9wT
         j42A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273703; x=1797878503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lPihObIWB5GUrNrWVFOqQuofsIVitGpwTB732ADv+vY=;
        b=EN3KXKmJoX+hqHr13NFvmjQwbo+WLrhT1BAueLt4Dd1N8nXC+zDaJSty9PPCpLlnKP
         Hh7PcfP1CYFJ6HCt72XZ8gR0b5iQjHDWPlvqcw80jPjywWGY1PDzDrGWlGJ/Ia1OVNXW
         mSFKilzEQVIB0Fhi4dTJ2UaFHv7gHZfy9gS5Q/tR2wHTynnH63KZrkLe6h4xQDwUqxIt
         D/D3BKnH6s6gd+VzSv//9Hd7QJz36Re0PDi++1VewtnvLGoZZsNzfuZdfsgyyIO4j5ZM
         muB8uhhJYSqElmMr0h/V/fa1I4P9l2smrW+DNRiVdMu/IASmqZ6KS+3c4g7F+eZstCY9
         AmZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273703; x=1797878503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPihObIWB5GUrNrWVFOqQuofsIVitGpwTB732ADv+vY=;
        b=Ev7a0X+kheysHSd9VDitlmrGidkZgeHWjL6KvDuWUQPazAmTUn5GImVqQmPBJQ+/0k
         b6lkuFgx/iqf0Mta9M1t7QLDjn/LJCWPRiR79zsWDnof8Q6T4THkM/El02x+keDpCXTR
         XAqQO9XBwY/8b9E+OVIfikcApdemh76/lbv8Ys8dY8XmYUFI7SF6U7gRWgJj1iaMDjdy
         Spe0ljTKB9ONe7KbgWR2VM+qdmHWnjen/UxRtsxmsAVc+oZOhj/XdcYu+c2Sl82vSBfU
         z00mA05yaAPGr+G6HmWuS7QrxSKtp7IxspHdGA3INsfXx4e9K8lcK2eBBdsd4xiwPH7I
         AduQ==
X-Gm-Message-State: AB4q+uHE7NDdaEDEfbIbC1qMHFlV7hQI90fmpT2WiwMXWAfP8NehmmHo
	hf8aINEFqEKHdeXtIiquFuigk195/79XeGg8cMEpFDeCrlJ92qjR2dRdU8Y/vXL2IX7k0e2IuWL
	eQeHUpKI3rrZmuTT+CAU4LIgyq4p0HUqlpy32
X-Gm-Gg: AZFdTZfaR1VPkx2BvJc12M10cmD4aKLNihP3BtTYXJP+6QPx2LRJkpQbAN/UHEqtKqe
	QvglE2oSHbKHTQxGzQedesF70aX9UOkJXzkYhPAnjDycsXsrNe6UT1Zgzc6wuGL08aYZR9rg+t9
	7KGo2DoRQtxaNDdKXCzV+OGIbZlh7Ucb+Q1P1zd1oKXEL0n/h1LmGxfNzEeUkKuQPN1UWv4jqQ3
	qysgKvbsGyjBoUTCI0J8BHPabYhQ9+Q4kWvFqiabWyJFmfA2MAKxc3gvZhR3P1CfSUmpiqD8J8O
	WqnPNcV/NFhYK46wAW+LkE19PIGYtGJUNuR13rPTbHr8zV17uuy810AbgHad9Cu3EeuuLYw7upy
	JllpUxXZqHfmlxJ8aAIKLm+CcQMZ2hlLW6wcrZqD0cUIjOg4IGDn2otmOIYnOUj+pbrty6h7GOq
	G3jLqTno60+rwCSrPLs4Q+A6SDqNI+5pIRntaihj7XOeJDEg4ewrlYGJWg1lwYPIXg3IZEEEDy5
	fNXVwb5
X-Received: by 2002:a05:690c:dc7:b0:8b3:500a:99e4 with SMTP id
 00721157ae682-8b77746da9emr45235727b3.16.1797273702729; Mon, 14 Dec 2026
 10:41:42 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214025941.767479-1-tweek@google.com>
In-Reply-To: <20261214025941.767479-1-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:41:31 -0500
X-Gm-Features: Aa3M54rksfyeD8JAKWbI95gB2TKTIr_0N01rsOL-rpx7H7OVrsf2L-3iD0frRDU
Message-ID: <CAEjxPJ5tNZyQggtF5jRdOZGVNOKw1K1rke8wj1_nog9W7HNCiQ@mail.gmail.com>
Subject: Re: [PATCH userspace v3 0/2] Fix and warn on negative-only type sets
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:59=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@googl=
e.com> wrote:
>
> This series addresses two related issues with negative-only type sets
> such as "{ -TYPE1 }" (and "~{ -TYPE1 }"): a semantic divergence between
> libsepol's expansion and CIL conversion paths, and a silent pitfall for
> policy authors.
>
> Changes since v2
> ----------------
>
> - Rebased onto main (b0e245aa).
> - Patch 1: unchanged.
> - Patch 2: remove the check_type_set() call from define_role_types() to
>   leave accumulated role-types declarations out of the warning.  Because
>   role->types merges across statements in the same scope (and across
>   modules' global tables when linked via link_modules()), checking after
>   each statement produced order-dependent false positives (and failed
>   under -E) when a negative-only statement preceded positive types, and
>   "*" and "~" are already disallowed in role-types statements.  Updated
>   checkpolicy/tests/test_negative_typeset.sh to expect clean builds for
>   role-types declarations and added both positive-first and
>   negative-first orders alongside the existing positive-first test.

This series is merged.
