Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273773;
	b=NcnS4at2DFwuhYxFvAsIDnIYJG0HGzqaKuMgbP55p1Hty/RKXeZQhf3icWVIZGzoqhES
	 JVbZWEQxx/qQQrdSAKh9cCuhmFeUKUj/XIpPnMObUnvT+G1JBlpGa/WRNnvyH/1MU1Gwr
	 nHKMNDFuWetzKWqBtxA9oIBgSVQpNMFtI8Lq98ZYP8z20wrNqrd6vN1arL4SWgqUfHunL
	 EO0JnTwkQ7UgWU8jOhkdKJt8DAHPOdVUPpej0LuvN3LV19AWVnVyy5mpfei9oO/UYLcDE
	 kPkT+JqUWtV6ClvkAJIZe77lUQIUBOipu/zMnKOWOm9yLuCeGXx0PVjtzTT0NQqQ4Eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eDKZosSSKwOc+LRtnMW59kHb5G5oMFbjigUgYs53X+s=;
	b=jbF5tCOdlDtgVoSYshiBkfujzsUozDqxMbrCjwu/2rvEOFz+h4UIVxkTrx01wz9+zENd
	 XALtNFoi1HREKZUzJwJUyioEcWUBLaWvLj+rEpqvs8pIoLPE4uA0EMBMfkPW4MbB8OTNV
	 GYI13dCK00cBWVaAl0qlHFGjZQZcmeyn267v5GXK77ojVb+U1OUAVzKCyHU+WJ4RxY6pi
	 r+1+AOIE0Lc7ZMB3CGRnji46U+6dPjVWHRN/gxeqwIdUi6JiVus9EmRO+l6nKBfwuJpte
	 VLc0Uj16zoayElLxya+FINC4v81LAN0kwGcDoGtBrCJjNWmQzHLMzMpJ18pDyPSKXTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9P060q5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D6606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9P060q5
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4efdc8c20so23003877b3.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273772; cv=none;
        d=google.com; s=arc-20260327;
        b=XG2lW3RNBlE+VIe50Q5yMWgu6U4xB0or1grjPWKX66Af/tOwITb4355tjGYucIycKU
         27zYxoVh0RLgulwhvAr5vdKIYVLmmGNkd0HKTqW8iH/bOzzCMliAMrXE3V+Rck3wEgW+
         3r1+WPr7cqfyFuLZgWxtQFLO4PL/Pdwl63z8JgedOSFGbAc89Nqn/Zm427MLV7TNaBuo
         jJ77QRNIVHO6ODxfY9XennXx3pSqXVjQKt2GUIYQHVxYmMzicbezxlPClTaDBcVEPxVS
         66gVQ1tOL4MqnxlsA1eqs0JwW1HFARL1CGtWLkTIdFifIRzuirmFHWtXFNGqhBH6pJWE
         nwtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eDKZosSSKwOc+LRtnMW59kHb5G5oMFbjigUgYs53X+s=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=bA6IX+f3YhBVQw5EGSkQydkXPLpNeXMNkXyH3JA44rASPqhGBcowDjPlox/bsMHt1r
         L8pPToXS5Pllk4DulJ39R54a82O9pfseDe1kMOQYjzqqIT1cunbUAw0wVDYSDCxyjsOQ
         NPIZWCwEcQq+1fqYhNB9o71yhGLOO0eXBZknMUIwMU2Bz6WKXzP3xd+7jJqbQRLUpHg6
         xkHB+I8dB3lTv22Z3V6dxfM9fr/MpKC9RSmbLmOuqoHo78VxUkzOeROoRybbY+pZ+ZsI
         lMheJaNYZcR9NdZFDeQGb24jS9frcIyVzI5dk2fuZl+O/YtQGuJQIrAX/NnkfhcDkMmM
         msZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273772; x=1797878572; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eDKZosSSKwOc+LRtnMW59kHb5G5oMFbjigUgYs53X+s=;
        b=X9P060q5j/Z6J2jKV3VWal/1pXsiIZ/KPRTAdquKOL9GDwYzfL7nCqpZkDcekRew8d
         yNXVDPv982D9B5VUC+d06K1Hxw5Px8Ds1tI4KK3WrP43SA7/tOzVsgcmZ3ysj7ShEYLJ
         aGIGqApQJb4lXmpqmW8/J7vFVzXiPA70vib0Jd2J0jA6xhQ8kK0IY7TSfwMgn8HWP5Vi
         +f2wt9WD2AHBGZwc7trfq5NlDVgYoms/c6+tvuFZ5V1j02m+AVG/7Ha7FOexqIpk15HS
         LtGVY5/WGXK1gau1kYDrs3T0vWUc2vMN1zbGSgg86V9VsPClS/KK+K74WAU4sPs8149E
         CiDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273772; x=1797878572;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eDKZosSSKwOc+LRtnMW59kHb5G5oMFbjigUgYs53X+s=;
        b=EBSa+iEP9I0zaTkXSDGhq5XY+mtzJ9kWdfBvJPyFR02ikywhxEK0aQDmlgnE/pLEQ9
         VAjMa6H2CmHJtO6cjzDPlIgeGggner9J4PDESTF8FWoR5ed7nocfSG/Yyo3bceWfoR+b
         FuFPpnm3nqbf1KTY5XvuHaTiwov5wFdGeE9B86JRZ1BVmhyrPNrA3gSfYRxabaQepSBp
         J/H63x0p2vapsVe/s5ouxS6Eu0yhmB/RYe9fHO/GyblLN4TNSq94ptAegQtUojxWhbsq
         Eet5am3fjuY8x9UHDJWq4kGZk4MUx/HQgAyUv+c8YqmK8tursK6Rtq0xNWX2X5QgIQuh
         e3cg==
X-Gm-Message-State: AB4q+uGIuj6Yp5FQk03Db84QA+M3e5m2ky1kjw68Rhza05oP92fILgRA
	yZSVyiX80g5YnNt+BmdnFPKZnruTBd2IhaYXOPZFb4dSW1bxHQ/YUDuwGlLXCb0rBWzPeGmmpo8
	n4UBKK7cBnAUTgVc3pdq/RezoMPIAGqf/Y+VP
X-Gm-Gg: AZFdTZegM1FbyJBDTy5KrjttllZpSHCfX6XJn6/Nvs4Do51bY9hzZDBKsZbRrZQQGKy
	R+VNs2c+jgk5z+0InBmaReCT7ILI64yisrIeKRL9UEssLZjoxGN8LKR+Btw6vsAJVFMcaivqcC8
	7eHvc4uKykbA0oT8wCdwjsJfIX9iHv77zXz6CEBFHONcsdT/sP+7pqmi3JAZI+wS0pQUigGUkJx
	8zy7oWhs6Gmd/B+kUP/ywItxCHsT/xApElbhC8N1EPoos6WmUd73NswEiI31vQ0E7y/TyYyZJ/K
	mxibLSQtqkirGEc0reux6thnXEdP/NOloARL7bPOYEvUp2nRVNqcw5hU114C7w2NhD9gjSYcG/u
	Fyepmvi9FURa9TbRBWt8oETufX+w/ZhzMAg83FjnJdxyLmjAZA+cnxx9DnuKT2Lmuc0shd1JfbP
	wDYcj5SPtUxFBOEfoMRfHN7eUgc7n/WaLIvdTyPWiVKBReAmaqyuCDb48rFdN2jL/FsAs8WzVqA
	1pVKUhL
X-Received: by 2002:a05:690c:6610:b0:8b4:e36f:4d55 with SMTP id
 00721157ae682-8b7774c76ccmr36362407b3.4.1797273771364; Mon, 14 Dec 2026
 10:42:51 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163354.688-1-bsloane_git@owlcyberdefense.com> <CAEjxPJ5VYZ6M0ukCKD397-YTg1F902HKBcm-hBZcDjJSscdFKg@mail.gmail.com>
In-Reply-To: <CAEjxPJ5VYZ6M0ukCKD397-YTg1F902HKBcm-hBZcDjJSscdFKg@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:42:40 -0500
X-Gm-Features: Aa3M54o-1jwxmr62xd4oPrPrl9z9KNzpC-BurbNKZ_BYWQv-2GY-1_6QVtWFF-o
Message-ID: <CAEjxPJ5mS5iOF2=ruTPOHXkfNMw8AL-Ugduh-Lxh86Gp=vJg=A@mail.gmail.com>
Subject: Re: [PATCH v3] libselinux: Allow unknown permissions in permissive mode
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:47=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 11:36=E2=80=AFAM <bsloane_git@owlcyberdefense.com=
> wrote:
> >
> > From: Brandon Sloane <bsloane@owlcyberdefense.com>
> >
> > In selinux_check_access, we first check security_deny_unknown, and allo=
w
> > unknown permissions if that is not set. If the permission is known, we
> > proceed to invoke avc_has_perm, which handles permissive mode.
> >
> > The above leaves a gap when security_deny_unknown is set and the system
> > is in permissive mode. Under such a configuration, selinux_check_access
> > would fail on unknown permissions prior to invoking avc_has_perm. This
> > commit updates that behaviour so that selinux_check_access treats
> > security_deny_unknown as unset when in permissive mode.
> >
> > This new behaviour is consistent with the Linux kernel's behaviour,
> > which allows access in permissive mode for unknown permissions, even
> > when deny_unknown is set.
> >
> > Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> With my fix on top,
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged with my fix on top.
