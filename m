Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447418;
	b=wsov5n32csweHUE4jOD/i7bBObAb264u+jlGZBeSx9GLCoUfnL0vdqkRG8o8cYBpSw7D
	 J0xK7q+PjuEwT+xA5sqckQTfmo7egEO0DecvaT5jIDePuwdnGeu1Lm6RThkDsnA2I91/P
	 qC0bjmVk4md/nmnanCmlzSXemG/tdjZQa2rlqlbA76RD0X6d+NsuYWN6gkSfPAwc37urX
	 GOLG0+ZaagBPOlZO4rabNvuqQYDoMM6jjhLa7woXNmHm5VeuE9asdRd7Pp8MHx24nYHbM
	 uVL5AryGapWA+ld/2A5ADTfN+P08T2XPt01w9VY+4KO2NQ3Dk5/TduSKnQrvHtrQoGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9i9qi8SWO5m9TI92GIa04QSiRC3gBDZEIPcUCUYquoU=;
	b=g8xAkPYh3MJ3dwpbD5PppTqOH36SM2hWVgQquAGtpxnmzz8qTP4AVcRdtpwiKY1XvjqU
	 PSYo8lKFyA2XgtwXpYTggRddJMP8U51NYrj/XTzvDfVAwEzpUvqkYRqE2eJNVYTgEAdBl
	 FQrgqymLy5RxkDtHZzgC6S4/bFtrYKKugUXHV3nBhsDACrc0H2BqaZlwAMnxB36Y45VSv
	 fX3GhI6Npm667OfasfDXWjDY9wXIuaqnrs5jb33AuxmciFp4+ZL1vFWC7e0uJKjv650IZ
	 E/KGYpNQ57v/jayuWoiu3sd4pekZ1rHyy8s/MDJU28xf8wcxdCXQtQDMtUfoJsx/y6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmquK9tK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA02606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:56:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA02606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmquK9tK
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5981c4834so24992047b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 10:56:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447415; cv=none;
        d=google.com; s=arc-20260327;
        b=R3RtlxNc1nh+7Kx2Mu0rdDjDmyFRCuxtsfYU0mlJptuoGNXaTNEOSUifdQyeAlm/I3
         sIMTF/wOw4okBQg+FTPU/PK5WOFuC/YgevPTvAszB2wmN8DkMItEeM0MlZnMMNiPGwlB
         EKP9Xggqgb6qprbrBkYb6C2YeHfzfTI/Uw+e52c9rlKUnSfjOe6AVREmLi4j4JqWdvQp
         osG0fZDQLFpz7MV1/I3UTdjptl7uVaEwFsn0aOHuxVoRFjYpMgiGz49vk6lyBxmiAPSE
         lL5x8uoCQcjEVmZeHuLUPwwC+7xMPll5QY3bMQPCpvH9d/y8nkhjCeHCkUkfle4XGgb3
         zKTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9i9qi8SWO5m9TI92GIa04QSiRC3gBDZEIPcUCUYquoU=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=M1jfnZRzhCvxWxjmgZyCLoX9vJBAPDC4AO1OwAJRk5XWyxE0AMDP3Tm1xt6L1PRH1H
         +XijM0eiU3/4Ux99zfruLScw56JW5pPVsyKtNiJ20xn/sG1kziUzJk+638qfKXPcNfoi
         HWJrZpFYFHzO8KgbIWK97qUGdRi5qGG+IZQVf9NJXYaszQLf+krg70rf1GVGZHbqme+p
         Lcdt244+XQyKrdLXflFNrJW2jtp7qikZbLxG29veyVkYYu2O3rQZXdeaHFHGRNn3jhzD
         heiGNTNLV/0CUbYORHGu9xgH1XWS4BycEjnm196mG1ywkMffriIE00BBBH3gUxIXCIbG
         DsFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447415; x=1798052215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9i9qi8SWO5m9TI92GIa04QSiRC3gBDZEIPcUCUYquoU=;
        b=tmquK9tKDEvuFY+En90iRlRl+RuzuUJ9JepwHVPcOCDJedaDYXLFzhOo5HROaPncGE
         fW0rBAEPS8MaGAL0rL1xdf5DsfClfzetzJChHAYOf6nndbvd4Gwl85vsZ6awXTTNr9dr
         mWJRz75pxQ4PHmgSy/R/WYxq/5C1g8wPtwusnEZNaTJLMSkAB9KFkuB4wOiyWTm8eWX5
         NXPrz8rQsg/ELfVYTR4zytCDNDG81GWQKl6jz7szeteqO8tgg+MKAlt8Jm5xjwTAUCvv
         RZuXs/PwLcBnIWsYaL73CO1dflIXiOt2rJejjCJfnZH78KfyuKSF/PB2QOD+kUSb9YW0
         rFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447415; x=1798052215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9i9qi8SWO5m9TI92GIa04QSiRC3gBDZEIPcUCUYquoU=;
        b=k3Ro9q9DhgikRnzVO4qcxAoH28+xxyGf801YYVMj5qdBDIGFeMsv7X//QGErGSeO7G
         F7hAB4vkX9Z+coXNizgbCLOWxPctwxUwM/7FIwGyLRths1haKtw8x7EDnZpVIVXA2iXq
         CFU916CBkvOU4J0Ye6j9wF+RLE9kCtcycwMiTG9QJXLSWYMw+uSPAxXTsWRwezvnCBLW
         LXz4pmZZ0mtyihtIyOwjjJyrkDNFDbzG3KzNaNUyLLTlABgm6UkV1y8OTBIe+Y7PDlKK
         dAhys5vWOklKPY0p9Gcy8WBc8vHUz05+h5akkjLxwC/zl2wJVGhJkqtDnLMJ7tZ9Vkce
         4mKA==
X-Gm-Message-State: AB4q+uFl3M3fEme4MIWsYc9zmv2cBO1wzgYDFgilXrXYikfAfmhM45w9
	owCN1r1GaLjNuznBTCFzTDV0h5ECAz6al1A6mU4VJ8zFUBggzzw5lXSxP7LWM2iSJVKfclq69OJ
	tlQP6J9kMmAH3pX9e21kLsR/gnSRDtjmG/BeKKss=
X-Gm-Gg: AZFdTZcZF7HQumL7LW6Eenqr+VWMDcR/HN6KYyFnmVZladScfmRIMK5FC1yWriZgHbM
	TWFAk4Wsve6YlcRVYjE3DAxUWB7B6YXSgtGVcSxRnuAdmBCnI2sQFnp+itHEgEsNpPKpGeHNaRN
	iqY83w+PfQrz1TpqSQL+2JliaNMm/pGTtPwrjnt0CDCOWwPjWA8SlccEflDwMVLsq3AEd8hzI9k
	sBDBF+fo5BrtUx2Nhi+LRb7C6jHF22KI0XQa1xJjmLcRBKkW5LpRKRLsfmOJrpDRj66BxZOqbjF
	S7hz4lq5Yt/TC8ibdRNNTiWHloyXQC10FiY3gcpoOrhAr/v6kW8SsV4KF5U56gMqj3P7SjGodOD
	URclvylfmzeVHKyzORxdNgvsvYkRViudAHKGLmSWze6o8aZ6Rf4oNpcgAwTaw266Lf3KSIJVKH4
	E+ddCHTXgookWwgMMy//ZMFFgGjLoM8QfWJltjF3ra3VU/cY5pKmzJisuT1oLuKcWO4K5ySQDom
	5XvyqNY
X-Received: by 2002:a05:690c:448:b0:8b7:6ac8:5b73 with SMTP id
 00721157ae682-8b7bf29efb3mr12585507b3.58.1797447414833; Wed, 16 Dec 2026
 10:56:54 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-10-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-10-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 13:56:43 -0500
X-Gm-Features: Aa3M54rCxIcju9ufod5sw3W5ZvTQVud9szEjvIKPl7p4WHakIWl7op08qrHyOgI
Message-ID: <CAEjxPJ7npoPF3oBLj+eWn96__gMaj0Os1_TVD_UykjxJ8-Etjw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 09/17] libsepol: add public policy
 constants and policydb property getters
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol/constants.h, which exports the AVTAB_*, OCON_*,
> SECURITY_FS_USE_* and related policydb constants under an SEPOL_
> namespace, so that a caller can interpret the values the introspection
> API returns without pulling in sepol/policydb/*.h.
>
> The internal headers that define the unprefixed names are not changed.
> Instead, policydb_public.c has a static_assert() for each of the 79
> pairs, so the build fails if a SEPOL_ value ever differs from its
> internal counterpart.

There are 23 now. The first paragraph also still lists OCON_*, which is
gone.

> diff --git a/libsepol/include/sepol/constants.h b/libsepol/include/sepol/=
constants.h
> new file mode 100644
> index 00000000..aac6a43a
> --- /dev/null
> +++ b/libsepol/include/sepol/constants.h
> @@ -0,0 +1,55 @@
> +#ifndef _SEPOL_CONSTANTS_H_
> +#define _SEPOL_CONSTANTS_H_
> +
> +/*
> + * Policy interpretation constants for public API consumers (e.g. SETool=
s)
> + * that need stable numeric tokens without pulling in full policydb, avt=
ab,
> + * or service API headers.
> + *
> + * Each SEPOL_X has the value of the internal X (AVTAB_*, OCON_*, ...)

Same here.

> +#define SEPOL_AVTAB_NEVERALLOW 0x0080
<snip>
> +#define SEPOL_AVTAB_XPERMS_NEVERALLOW 0x0800

Can the API return these? I did not find a way: neverallow rules are only
put in the avtab if a caller of expand_module_avrules() asks for them,
and that function works on the internal policydb_t. If nothing returns
them, please drop these two as well.

> diff --git a/libsepol/include/sepol/policydb.h b/libsepol/include/sepol/p=
olicydb.h
> index 98357ee4..5140aaa3 100644
> --- a/libsepol/include/sepol/policydb.h
> +++ b/libsepol/include/sepol/policydb.h
> @@ -56,6 +56,72 @@ extern void sepol_policy_file_set_handle(sepol_policy_=
file_t *pf,
<snip>
> +/*
> + * Required symbols
> + * ----------------
> + * On a base or module policydb, the count, exists, query and iterate
> + * functions also report symbols that the policy only requires (in a
> + * require block) without declaring them, and do not tell them apart fro=
m
> + * declared ones. A kernel policydb has only declared symbols.

This would be a good place to document what is missing from the records
for optional blocks (see my replies to patches 03, 05 and 06). Something
like:

 * Optional blocks
 * ---------------
 * On a base or module policydb, symbols declared in an optional block are
 * reported, but what the block adds to other symbols is not: attribute
 * members, role types and subroles, user roles, type bounds, and the
 * permissive and neveraudit flags. Whether an optional block is enabled
 * is only known after linking. Link and expand the policy first to get
 * complete records.

A short pointer to it from types.h, roles.h and users.h would help too.
