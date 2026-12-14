Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274118;
	b=dz+5kIvWxtvI0lKQrdaFaTwhCaA/d/f1vdUgUpU50oO3Ru5kpYZpu4J1CMJPjEsXAA34
	 GAOjlS2s7tP2BBdvvnrl6cjVb5W6aAGbsKtH2qHrN3evabZmBDRN/rbrmYGCtEt8O1gD3
	 07+tyP+ErPWvMB+eZHb2WJ5vrMEWR2VRqSybk0+4SUFpwBfXxpBd4lgBy1BxuEISwF8AQ
	 j9AF49xvNDFvYltgoUAJ69MzhyfMWVkpWqWj+cyrp4tCiN3td4YTmN6+JRrDFj0YhzKpR
	 sVXagCkF51O11TLWOZK25qd/8H3mWBVB1WendKUEx3Uqoh2wDctz7nCABDNG5wfz5kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ED8l+S2ovtT8CVqFuqs2WcsPmmtQmg5jAr7m0rKIXB8=;
	b=nyaTZKSpp+R8UI4p19gVy5tUwu/lUaSGjPTb2GdEZGOQ6l9sWEtmJUgJHmDBA7j53Ml5
	 uc+rLvmqc5NFt5nqwCUCFhBJ+3xJqzgmXqt113Uxd/8TX2EMvvUh5bXWD0aXV0W52ioOe
	 XNwE7h0uW/zPjfYLf82lLBoNXOHQewjrT8lJZFuuAOfjmJ+R9eXhNy0B+RAuUGT7/NRea
	 JARjZdPHSRcyk2wRpTO3D8474+4VNov0XMVGR6YAM+kc2Wh5Hoo2cWe0/g3JdfRUpO4uc
	 fDEdNnL3yFqKKluQ2flKXqetwhl9EOeVPZRVX78VxcdQ/ohlnX6Ec8Zvtau/gDLAqlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlRYk0C8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06429606A32C
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06429606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlRYk0C8
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b503e2a87bso36816587b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:48:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274117; cv=none;
        d=google.com; s=arc-20260327;
        b=lggjtNSOaofa37VBc6azycO83mpzcrTBfCZooeh038bb0FR7xztKhYR9bfCBWtNqOr
         D0D1w5N+MJqj6ddH09vIoaw7sf2/ux91LYN6vVkUj5VTqCA4nSDY/5QyzBY5pmhB2xQF
         acIqXm22T0odkBGEmXGzDUQVG7wh8hIunzKmApSEKTpVGc1IXJf/2E8wv5l4lQiZY0nE
         4dvcrD0glHvCjJ6DVoQ3NFTqoLYqeZITuNLXS8BRuC53f5FFPM9s7qreHz9Olq4OcKaF
         dnatHi63ImeZhhqGM7Vjtb8uVJzCQIFaRdqQIRAeLjsWJgAebXCJd9K/KfXyW5VAtR9o
         SHPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ED8l+S2ovtT8CVqFuqs2WcsPmmtQmg5jAr7m0rKIXB8=;
        fh=NXmhBvFjgRJB7KjRrxfl1gtLPQytpbjjRUqs3Ak0BHw=;
        b=FaCMJEb9pZJCKQw1oviovD6cX0/5YGf5xxbP7Ww7QB7SWRRONLEhkvA/Hd11wCtPDd
         ed60W0oVRV/GP95s3Jp5W/cKTE3ZeuTWdmx93FpzptjJfmYHXcT7g8yLMAX3yK7Kiiz7
         1/6xEXbIcNl5LKbFGYwf+q5hEHnMzMbceToU6TNB2Nm11Zj1FuuDfmfi1cbL4ciuy3Gu
         kQ/BiT+teiGbWSBWRtFk+DAEMGmpPjoG1gmFqWihB5xgtBQKhToMp+vqk+Tg4xnXeJhe
         HV4BcLtZ3VNjGJk4xl3fghxFrrfk/i9QKOstb3NoAwKGbJxcdFOUDkzUjOMCLUqNhkwk
         eOzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274117; x=1797878917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ED8l+S2ovtT8CVqFuqs2WcsPmmtQmg5jAr7m0rKIXB8=;
        b=nlRYk0C88hu2axiJKKMAytMH0ZRbtfDq3Eoj2GBSG7gOweuznRXZZEB670qfHZqeyf
         ALQKNkKRIESjEaO/ofRPl3V+62X0xomg0FzciylIVEoK+iGsU4MZIcHMKjD5t322tGT2
         1exlP0bNV8Jde+Yf2PVpTyYChIf9s9Yg2tEi5BAl6+us+pY1Gyh8SLEg4TsJlTXbjypo
         zvmpD2NUUH2liOkfRQPCrwlwk9MLdhvXunVtXvts5ygcSBj148zFZTtkQlyAOiE72SVs
         8pRgRhJBFWPGkgEpyBFz0fAal2l87kCi8cKeDsiy9YoJ7IeDMn1SFfCFRXUdSMcmrYdO
         5q/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274117; x=1797878917;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED8l+S2ovtT8CVqFuqs2WcsPmmtQmg5jAr7m0rKIXB8=;
        b=SjxF3tBPIKBMLbrVx9GvAvh6kUf216JsDWt8FSpzV0sIAbdm9yZ+1qlanxKFY0XGqd
         cIaIt29nUlyCfVGIU1Zx3TayCjMqK+ckdcr0h6YlJ1PKDoj5W2DhY/t4TAQ34PZV52P3
         oTzgEP0Nlvy34EUA3rYQvJ4Jkzr8CVFggugCpngvBVjtRPpdPyh4IahYyIYURsaOmN/z
         IUvekFp9ax6P2gZ/CHnfbcknhYW6dA9o6O9ZOJr1nURRe8nmARr+22diea/tJuUYEn4U
         ySZqxFZucjMLMdM0sNhz9gWHPSBGkWqQnWaxaBkmQhj0JRBUwh9FNaE0MnT7VM9mJM4g
         py+g==
X-Gm-Message-State: AB4q+uHWVIsl6vbC/2gUtFx5pngWAYBROV+x9MaxyjFZ/8HIGC5SCqYU
	yDcc+NhEiurhO06lVcXVsdhdEwNRlyJo8Vv/w6g1YStCCP09MxsHF+I1eoMYxAcRvlaPtHQIgz/
	CRksNKsqRFoHL9V7noih8UDSGmGEYft1ZuNlP
X-Gm-Gg: AZFdTZcyo6eExa3OuJKkd0lRaJZyWRz5yqhbePcFZ+YgPNuU2Poo8rY17W0l/4v12yR
	5hXIqh724cZqy4UYQ3N+cbBIm/MWmkgj0189kOyoJrCOCHiGcGsL5CLs3mksclL9zXZHA2IzAzF
	x+r1Vj+UXlPmcZcPcF3GniOiD+tv0n/Y1ykn7JVKqpyoiMKs5uCQg7IDKSlMj4kF8RHslST4dyg
	bBUZ0BErq5q0ROOWJ5KENJjLOPWuMpJspyvQYgF6CsHtSuIBxpGHgnW5Aa2plw2jMNPaJLytCep
	mx++3HrXmNNNQMDjvgcT3k5mMDy8r1Ogcz7qOChScb3/gtJD61gmLe+vm29bScuyALj9t8sI884
	R5utwnDTKumC9M5lQHhWTLLKi5Sk+WyGrOLNDug4Mt3lNsq/lsHwyddIrBU/zAy94CD4nLveKS6
	S2nBp6rASeXlQI4f/awerCj58hfW/ZkVzzswEvxrR35cdDLQpMOLQYBvDYKFI9vpLQxav4Db5BY
	m0TeknKiii4SHy4/5OKWkDfpwF6oQ==
X-Received: by 2002:a05:690c:84:b0:8b4:c1ef:a806 with SMTP id
 00721157ae682-8b77270d1a2mr34780827b3.38.1797274117038; Mon, 14 Dec 2026
 10:48:37 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214175951.190153-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261214175951.190153-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:48:26 -0500
X-Gm-Features: Aa3M54r_8V97iBUIGsdgwo9sRyeNxaHo_T_ak6vo65xOw6nyiYscJM9DD-lVWuU
Message-ID: <CAEjxPJ6c0DXxZLzJv6SJqKao1oDEeUE=eKzgmw5BL0Yg2gObHA@mail.gmail.com>
Subject: Re: [PATCH] libselinux: tests: pass CPPFLAGS to every test build
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, w.paszajew@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:00=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Eleven rules in tests/Makefile compile with $(CC) $(CFLAGS) and leave
> out $(CPPFLAGS), while src/ is built with it. A build that sets
> -D_TIME_BITS=3D64 in CPPFLAGS, as dpkg-buildflags does for abi=3D+time64 =
on
> 32-bit targets, therefore builds libselinux.a with the time64 redirects
> and these tests without them.
>
> Since "libselinux: wrap glibc IEEE128 asprintf and time64 fstat
> redirects in tests", --wrap=3D__fstat64_time64 is always passed for
> test-restorecon-xdev and test-restorecon-errno, but the wrapper is only
> compiled when the test itself sees the redirects. In such a build the
> link fails with an undefined reference to __wrap___fstat64_time64.
>
> Pass $(CPPFLAGS) in those rules, as the later rules in the file already
> do, and add a comment on the time64 condition in the two tests.
>
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
