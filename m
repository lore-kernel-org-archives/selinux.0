Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443353;
	b=BjGvFjtpp0tFh//HOGozr3xgLwmZ0qhy91ahZ61boXZWJdswep2x3mnk2vzxQOIdCR4E
	 0bAEU2a8uHvZ1U3HZ3u/d+9GbIf0L7rgagO7ePM4809q8MMoRUpd1wiEdddyx7KBiIXPh
	 Vucf1iXaALfEwWIJ+O20czp+yvDsOUZ9HlIDbVVT/xlxgA4ZehbGnbl4kpqMTwbeLt0jG
	 MpCslII36ul79C63btBGVguszuc7l5pLRP2TdmPh8zVAZSRmiBQ9iYbNaSoxV8obCVVq+
	 Lhe6wNMi84eVgFoogaADjQAoutJ9aC+TyHj1V/xcH3NAeO0uSRE3teyrroBQSymiqPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ze7uVjb4QwMaj0xooH0+PyolBrjcugJqW/aNyPOf3Ys=;
	b=YSiWs7GZ3TfzOyG+Z5upZzf1Htsg1+3UaChc3nzJe8uMod9jXqb3E409H2RYT+d/YjLd
	 tyDqzT6xPtV11ZhWQ2YmViRQrsX0YSH/4LViwDn7ypGkNkx4zMpCMpmXaL1T6r8u8U1ni
	 cWSAx8cfO0wuI3LnOM6uARmKQsHjmMqTGNHwN5mfVvJ/Gb66L4ESHMd2+WJxw9gC4PTb/
	 vxVIY2wa6wQopjlbqqjj/yIYbb2NGLojN0xd4cgdlgr/v6IAgD1PBBp7I8mR0X/jiNjWJ
	 6L1IKEeCZdYARrJ99vY0yr3X2XWGv4cZ864J+i5U13o8s0FPxxmoH9Hh1rrA/7VBoNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3cWt3qp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E500606A326
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E500606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3cWt3qp
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4c2da74c0so22299447b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:49:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443352; cv=none;
        d=google.com; s=arc-20260327;
        b=cQy0dtQ4f//t50nbva7ZwKRRCu1QBW71ouwtsmzjSNlIpadaw3uRcOaUWgyw8TquCx
         IDg+JtEfZk7tDRKC5rdqhDlMa/pJls8hcVtP5teKA33RF7GkmW5HIdEWOkwQRXFcZgv0
         Ezubigh6VGVI9LUVp7Ua8S6WGJL0S39Zu9R28Pj1meFp0yLUc4UyiWh8N92ONOKDP2jN
         3yDOqvhuNSg1PMJ253WdHodZrzwyu1ipBh3ZCKJ4y1PdbUZH7R0R35l4IW/Xln9+oGON
         qqwDRO5/MJcEfRL9m3V6ZbJHntA4vsCVMyyGmhgpcmkbWWVKw0IEZ4jgJrBAl3IzE/Rb
         ds6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ze7uVjb4QwMaj0xooH0+PyolBrjcugJqW/aNyPOf3Ys=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=ESAl52/ir3RgCvtyLfZz9qLTeVn5qlAHORLRqPYEKo+ozEAmFx/PGaonFuQsatE+RO
         1brxXEFlrU2yXtXvQ+gnW3QBGe6mNw8DFZzYOhkdjOvLlpt2T1SvQGW5xISxoJoxxbxs
         iRHumE4tXOqw0pLxvji2Pdq+psz7cSdf/QKPiGOvOseOSq9sjoMo07Q3vQB/k2dL/DOy
         K7wzn7e7l4orXOlNvUn+G7YvnLOkGSLm/oNQySnJ815zBt2NDLzTVSruosxxkOagnO61
         ItHlCTCWkTdxFs0I9wL/ANEoJZG4sL6Bw3o0Vf+GNlRZY8HP+8dX/mZjSiprgGgLUeJJ
         A1fQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443352; x=1798048152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ze7uVjb4QwMaj0xooH0+PyolBrjcugJqW/aNyPOf3Ys=;
        b=L3cWt3qpR8hgU5sJfPdZwcP5y6G/UrlOR2vZhBcXVkMYZqdDzFRMRk3R7vFkhkNV2m
         N2BmxnlGwz0Zfm0mWsIqD/1rBkzyEpCk7jZQZxD99YfO0sg83SEJtzOWiGrr2RpAs1mm
         nsIBooL8ij6yStgaISC42xyFAjHL12DRNqfXLaLa/Nv1s7wBVgDfL8KEvHTENkCu9IG/
         lxIuTgd/gdcUAPHlmf5Ed5Wdt1RBVLmiL7M2sCEyLp6L3obXpNeQ/+3uVJR3tUiyZepp
         wtkRK9OJxcjrkHLzm+YNwFuZNA8bYarcZZhSaIWURko3D+jvqLvsYd32cPKug/ola9+1
         uWYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443352; x=1798048152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ze7uVjb4QwMaj0xooH0+PyolBrjcugJqW/aNyPOf3Ys=;
        b=AMCKuTannjftpRmSjHetfuSMV8ka0HTAA6UjDF8dJHpIRIOh8lLypSaXfRNjISQqbB
         UyZDkQLZNnDBAQPTB6ROWAyyY8OQAXi9/8OS9tUD0quN1JMEmEQ6wS7A7VxojQ83mA/P
         Lz1kXIw6zebocMdjUfKpEX7OW+ILAeGmnnpru8h1WnMagk3VQXS+eTez0C7YGLMZFnxa
         JCgWD3FveCF7iIKkfb+IZgyJJ3O+D3r1r8jhskOfSM2NQD9T1A0CfX9LlDvKLKKzgPMu
         kHFvvh3LsbDCN+8Io+GXkTaHt3iiw6GjyrSJgAEjGm58A9BOxXggY465Ylw6oEXA4R8C
         TtEA==
X-Gm-Message-State: AB4q+uG+kHkC8LHTR19GqwOLw3WNoPQZNAnjqNfbC8ujPUC68jCtpFrb
	UheJ2rK5qB7mkPu9W1qHSj/sGsy2HRtDjEcTMJR86lcCX4+DU6pQmmi4njGNRbfxUon+yBUfCu5
	WWBOzxDx/Y1YcOMYO8sGo8VKEDykDcsw=
X-Gm-Gg: AZFdTZdFXTJ76uuWDADNlw5woS9AxT5Y8yx0qXvkS0ZpZeUAtJWT64PV0d530LCDxPT
	PJO5F4VWjtcffqGdLFejzHSxBiaJIzeaOic0Q9sh5bKBcKKd32+k32FLOO5g/Vg8U0MG1NApofP
	mldnjY+/+ad+iKH06wbU3vuhftrt2g39Dl6tsbjmIx0hpfvBih/ne7Y1lFbdslQSLx0uTUjuNrB
	58Lj/1ARNIRUyU8Da/i3RxwqolTAPbwHpDiC20MYRPL6b5nEXqe/Y92iITGIjduFr+Hcfihvukc
	RS2xeyd6n9cggspgXCeujO3+GGGRCfz/WHwoNUQXwMNjPZyWa4cpySmisF/o9KvYKlVZfaU/Vgd
	zbhWW3G8R5D0qEvdgspksoiBSAsx6Rk5whTHm4PADn4HU+izHvTKYP2Zxbukn3tyPAAptegmXaT
	8rYr2v7q4+vZNaLD83sZT8yey21SQiNPMbVmEpCw5j8lrjVkoWG+AaDHYycBc1t11sqWZzzGYAh
	97E+cLJAs6Y/Z8vYLXBWaVjfYjC4w==
X-Received: by 2002:a05:690c:4:b0:8b3:7621:f691 with SMTP id
 00721157ae682-8b7bf2c0c30mr9659537b3.58.1797443351995; Wed, 16 Dec 2026
 09:49:11 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com> <20261215205317.462-4-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261215205317.462-4-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:49:01 -0500
X-Gm-Features: Aa3M54rZq3RBk3M7jykVOB1U8A_kEFM1GI2eCw-VR9FJvTMoEjKT6mMt-SFdhmM
Message-ID: <CAEjxPJ4Ut9vUcvBw9bL+VidKabD+nqB=VtWKTsB4qKjHG+kf1Q@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 4/5] mcstrans: Error reporting for glob failures
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:53=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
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
>  mcstrans/src/mcstrans.c | 24 +++++++++++++++++++++---
>  1 file changed, 21 insertions(+), 3 deletions(-)
>
> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index d9da04ba..f4e5a175 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -764,6 +764,13 @@ err:
>         return -1;
>  }
>
> +static int glob_errfunc(const char *epath, int eerrno)
> +{
> +       syslog(LOG_ERR, "Glob errror on path '%s': %s", epath,

Typo: "errror".
