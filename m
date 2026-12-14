Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280561;
	b=LzgliPCwud9G91q/8olkcVej4sWprY/M6glJKF1TsPHHoC/attQOmjRaoc9wzJUyJLoB
	 Ah2vAqKkGn8R+EjDQBUsiwxDU/v3B+ruPfq260NtWybaYmwxhiylI/qup80eb9gpHf5gf
	 wSKfClXZAPoOCzM6C2NgmqsOL330QcL248cAotj5GbfwMEKUt0U7cPg3TVHk3O9VkLap7
	 8tznVOV1h8l+IzIpU9dQogefWrFrShZaV6y30hCFRsLYVqVgzF52t6F6mYsK2XHJHC6nx
	 sOo7ibYYHwnVDaYY5Ud+yvmRhSQGjTlzE06V/nCMxvCAKscLI0PiZY2Hwr4my3z9jnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=o5a6ylkJ8Yf8mFIRmaYrDaGbu1kjyF+srm0jnD7rqy0=;
	b=iTHO0xYWva+2eGcQScpkwmQaS6umhOo2+9udTb2NyAz/FWsP/04xfU43F3JKjINyCdwa
	 xnYOjrHvweblinSfrobhYv1grmgFHzk7Sb3KSMsyoEORFNXLQ0xs7k3PbT6ZEqzBP/ank
	 2nFdo8bhZHmPTjwAEg9ded9gaHCQ4R5miSkFXJWEe9nV4Ur0xb60/+rxpfQA2ElLXFXCq
	 NmC8WIk4n01humWfVXfG+48x4kejbPJjiwwiBObI41m72sV+BOS4PYZmhRoejpF+mXRFT
	 GTeO5PkiaB671Nw0RoqZXDqJn5DOy8zerMfkgahLF4uXT0cnAxK+dCtjGxG0cF/erEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj9XTHFH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE452606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 20:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE452606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yj9XTHFH
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5e346b658so62267b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 12:36:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280560; cv=none;
        d=google.com; s=arc-20260327;
        b=WVzQZdzGqQBz2I1/laaUZYeAPjhHKvahAcPT5qVpzIKLEDZYCB1dvNgqbhVtcwo+hQ
         F1XmP8MCOLtFEDmSyke+0QYlDhBInbMB/3U839j7pOCQoE0xkLVeCkj0+6+jZNhcnMYB
         582in271lWe/v85OJa1htUP/T2Lm2cO/20TTe1gbErNrO5S8wTMXEFj64nlAIno08AFj
         ZlIY6TDBs0Hq8dNvHCH1S12IR/uc+4CXBSmLD9DAotJAJk73iyg+XCzLEk5/4LHhfcFe
         Vu+bDdQ8CyIYhVBlK4p6+TNqQuKyRDjDkgKS6Y3mxgQITcvhIrR2Bs59FYLX4myobmo9
         /iRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o5a6ylkJ8Yf8mFIRmaYrDaGbu1kjyF+srm0jnD7rqy0=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=mLe2Gybm+g599O94jJmCEpw9IaOT/qf1ie25j6lbQ2yfoeD1ARSrl8HXplcUda9/D5
         5dtO+ruQnnvM1vmTNNE7B8m9ltYwgl5UCR4X7NSHNKf6f5i43RDymOEqwEXMGN74669q
         wUukZGZawPSQo9Rz2Qb58p1RpLM7Pd27scfvHHWSEEiOJWOVfBIRbrV9vBdM0an/gOuu
         k1jU4MLspt98AR3iHiE3VUm3hpZ4zieMsDVyjXzLwqhYzBZVMNoidj5WZgCJqrcygtvJ
         BK4tgVH8/wS3jcnuXEUnWwjKzde5BfiZrXVwTrRjuOBTin46P9KxN97LfDQ1+fFpLo8Z
         fFug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280560; x=1797885360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o5a6ylkJ8Yf8mFIRmaYrDaGbu1kjyF+srm0jnD7rqy0=;
        b=yj9XTHFHfPJhBz9vNm3GDhFAM5QXSQ+K6xE2wfZ9660Ua6gwAq4Sa4rOXAbj3Zf7pJ
         /jgX/roo3Kqk8phoInMXOxGlZdrT89iYRRjDXVyGAYwjF4VYtK8oBAWMZ/XNQRE2YJn1
         eDMugoztuZW6tS9mlVWSUbySGEbow2qrWEHrxC39+OvhGetwlw1B4s8wUFspQ+pPgWkA
         jr8ODi1EGi9btm1OGj1I8ycYuqtBxG0Sf4m31iFmUM/B0G8WBYfFdF8rGHIRNvL0Xh9l
         o+x8xswGMV6HGBvd8pIzMuBAk6RR9STbxPKepIa2SsqeiAV43KX6Md99XhdkIyVlSYI9
         fKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280560; x=1797885360;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5a6ylkJ8Yf8mFIRmaYrDaGbu1kjyF+srm0jnD7rqy0=;
        b=N5+p7PsLVKLBFIu2ZUmE49fnz+Iy3AvBoCJab4duoolDeLCkXf99KrKxuLHUzh3X8D
         5DzEKq8rtz0tVXQioPazre3Qb8BO8DOWl0FJ6yESj2CLISTBwnxsNV7yV1CuS+qQD2KV
         ZtKT5/JTkVSOGMHubhXomD+UTw49AKi3PC4jJ5jx5u4Q5uA1JM36JQNkjBy7bV1uXxPS
         8nVKP8Uj3UhPIE8ZH5csEbhFW80jZi0e32OTJjx61Mc7GTdx71prPew66D+DFz2g3LXk
         zL7BpYFzDnCdTH0Sari3Wq0IGXLMgOETRGH6bbsW/EgC2fj0uQFEm4y9tfE/H3rTvXPl
         XBjg==
X-Gm-Message-State: AB4q+uFJ+J/yKrM3x2/4QVkdcVWfTNTJoDDvyLfkAyr67L5Jn/UDwleE
	tYgtf42VUIy+l0FhjASUukD6uOJnVV+e+ub+11iz9wFLlOZvNKCYgFriecJvpsb3T4vLgBZbZ/A
	erKBeL9BE6yJ6TSRCWDxJvO3FOGj9E7E=
X-Gm-Gg: AZFdTZcUbInxnvps46dV5oAbThpJAh9ZCZTMQb/tDSnIFwSndhZk6QDj2R0tO6E7XxD
	LsByizqMvDRQ6+/AG2bz8sbEyEmJSVR7rtFtmh9d9OcmELq2A/kRqza1ASYMiGDzUSeqV6Quszf
	LOmzNlCL24NxwJWrOZ0vRfo3UwUyhYhAmO8U8dzvUQqAIdnkh49ZbaYoG6JB4VCn3qTj4fs+z/0
	Dh172NkShRy65jy/Dh+UD1U/50TAklyRK6KiwYHO5Q243RNCJEVRSc85IO4KT6hehWrNlqW48EK
	OP1bxOb8dFlllQxxeDbQVxiQlwwjLcZbBrP6Z9z+y6nE3UXAIy6mI1pbd30k1t1wmaDG3VbjAbt
	gdjrnrTjGC9B90pZhbYlmt7QHzMxkxZvRMBJfrIHFgjWnqGfD4hDBJ+rurJ4ys66XnJ7rtsArSC
	ayna2mykkLiJ+tNB0Blsyd1J7spC1qpzsR1TnIOWAwtnX+SBgUGHuzU0k3l1jOhDWhmO6vu2apI
	PftzXUr
X-Received: by 2002:a05:690c:e155:b0:8b4:dd2b:10da with SMTP id
 00721157ae682-8b7a5c8d64emr305827b3.20.1797280558755; Mon, 14 Dec 2026
 12:35:58 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com> <20261211212714.1174-5-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261211212714.1174-5-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 15:35:46 -0500
X-Gm-Features: Aa3M54p6AxqiNJdJI627B2QSrM8zJs964VMc6qUn6v-8ITv5gvhrh4dcQRdV9hs
Message-ID: <CAEjxPJ4CUNqw-jWJ=LVjybTZfCkEn6=nJrH0sG0b9Wm9xe3xcg@mail.gmail.com>
Subject: Re: [PATCH userspace 4/5] mcstrans: Error reporting for glob failures
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> The setrans config files supports Include statements, which might
> contain globs. If the glob fails, we now emit a diagnostic message
> prior to exiting.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> ---
>  mcstrans/src/mcstrans.c | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index adef0b1a..3ed616b0 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -794,6 +794,7 @@ static int read_translations(const char *filename, pr=
ocess_trans_state *state);
> @@ -875,9 +876,21 @@ static int process_trans(char *buffer, process_trans=
_state *state)
>
>         if (!strcmp(raw, "Include")) {
>                 unsigned int n;
> -               glob_t g;
> +               glob_t g =3D { 0 };
>                 g.gl_offs =3D 0;

gl.gl_offs =3D 0 is redundant after your addition above it, so drop it.

> -               if (glob(tok, GLOB_ERR, NULL, &g) !=3D 0) {
> +               rc =3D glob(tok, GLOB_ERR, NULL, &g);

If rc is only used on this branch, we can move the declaration here.

> +               if (rc !=3D 0) {
> +                       if (rc =3D=3D GLOB_NOMATCH) {
> +                               syslog(LOG_ERR,
> +                                      "%s:%d Could not find included fil=
e %s",
> +                                      state->filename, state->lineno, to=
k);
> +                       } else if (rc =3D=3D GLOB_NOSPACE) {
> +                               syslog(LOG_ERR, "%s:%d Out of Memory Erro=
r",
> +                                      state->filename, state->lineno);

In other similar messages we just say "out of memory".

> +                       } else {
> +                               syslog(LOG_ERR, "%s:%d Error searching fo=
r %s",
> +                                      state->filename, state->lineno, to=
k);

Could report errno if we pass an errfunc to glob().
