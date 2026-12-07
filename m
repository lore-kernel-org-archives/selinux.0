Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669768;
	b=uLz5yVaP2HFqEYUKGFKzn956mRhNz2srvImDXGY8iKldeAoHVwzXuL83ojqlKvTE4qj6
	 VeVlIXi9qX1rVygRmSzYjgI3uwfXWnvLEb34xZO0S1XgbGj7lLYqtqB83xD1EPIdmAW1C
	 /3AYX+ygVufu0DUTEfZlRwW0GnwBmY0m6hxxhYSJQTGw1CjEcgklfiBy+wCd7MWkaFWg5
	 DZg1ClPFNpToDGanBKZICqVuxPmg3CuJg4A7Zz9yJ60vclDNELJ7AESTu4RgZSksDXX/X
	 dzhEcgDuUYMmIz3+qEfrbLKrltwKcjDngmTMdFBMoQZGraG18v44bdNNyNCLjGRZd4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
	b=JJeB9HVwd6wMYTH8msM9zAA735bdXVTs3cCpNOHew460ipbVWPeutr60M118LicQeSKt
	 HbtDzkeR8sI//WeG2o4WhOJoHAiufdeXyiIzSBcE27PY/DNn4fA3NWzJ0g7YKY2rewEWi
	 TVvgI0NuJeSfoqh0jXlo/P+oL3TN61f5AhK1TLJDHRa362wRKAglYRbG6S4pZMiV9U4jC
	 /Cyl20xG5UxrMEBn3CKNbFYsr5kNhov+8qPevpjAAeJKvuCtG55D6uzZTucitBRo01m2f
	 6shb2nyxtTKDsmwiiISvV1cv6kZkT5cJB41OH4gU9v/r2wn+/mjPOhUD752j940FuHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFZU1K3i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E25606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFZU1K3i
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c0bd676eeso2530487d50.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 10:56:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669767; cv=none;
        d=google.com; s=arc-20260327;
        b=Vs092X4DUZ9TKe1UzHtQuXaTRZJXV48HPXsu11wpkZPeCuYV9d6s7DxpU7gItGrmEX
         Epmk76EJbyhGBeidUdb1OCSggbulmMC6xwoOLhG6/1tuBznUprRePMtdNSIcboEa2azL
         kk1K+My0i8fumCXFS2aS7CKjgo2qVpUI+Dt60gBJb4QlLAuedhUj2M3kn+o3JSLqJ+pI
         jyMrwd26xBchB5duKQRnJJSbkhJ8dnuaiP3rM9bdMrTXNzfmBj4ngnLBQfZh/m0o0ehT
         +s77uVxTDVWsv0T0CRwWLMrQdVUtvnj/ZerEfx1/eKFG2l2t6KxjyG6tQEObVoXRtis4
         4mjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        fh=/3ooqHDDbn8jRTGh7TTlRgUyLyZDF0VzXeC41VFLSvA=;
        b=UvYcxLXWQ+CdH8XYkbV+c9rZJRlyRDnjClzdifLE+cRQ0dCP+MyLaRplDtcUVJYbMs
         948Hye9s7Yi4qbmQOEDge3SOPJawgFh2irQyWFO97IMWodk6F7nEmJ1fG76yBt8Sq3Ky
         ghIAHhZSHXtBfZVAQQEtmNAF5ZD8EZCe/8QJEkNGIeWPS2WDfAEqy2vnrGcbbzv7sKLf
         OlypJwbrljflKZaUtUXXDvz56aSSPzoN1Zahemk6C4ApK6FQDLIqkvz9w217VXCkC6ei
         bSWcM1zFR6LoUcvCFf/oqKReolgxoLL/iaRiy5lJiz+PHCH1WXoiKEKW/AGTYYaTg7bF
         7TPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669767; x=1797274567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=pFZU1K3iZGIN/++sUTy3RlFWIHdMeaowAOOthi7A3XK25bzoKQCsraf1ksHg2ykPMJ
         8TvE8iJfcOhfrQFGK66ULJzrrxXemrwes5IL9YD1WNjFH+fka0CCKkrSFuW/OncxI/uZ
         l77qNaN/3b/LQJtq7DJnPHVTMFElg2NmUmpIR8fSumup1zxLvO2nGxUZz4mCVRn1UlrR
         trdeCx3zB0lYPfl1FTZDOKt+NX+LF+t3DHYNrKNVFBNyHgvrT9ersMkNvwib/+HP/iMO
         5DXccq8Hidrc7xNrkTzmdulDkiYg5qKYQfHynmqmglSnrx+c0zwTJSWjfsUHnJTRbpsa
         eE1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669767; x=1797274567;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uj5czMNl3JAkfuUpW3sczpLG1htcCM+k/KdHOxBJ9cc=;
        b=UV4XH2GdqW6b6ekXUi+HNcfdrQPtPdgZxdJLQVYnVhCXotyPrryd/1ZheVXe6k/MFj
         j4gpcifHO8Q9AY22+9OYFcSlcOcGBMlBybuPEIFp3e2h6/xRfOUm2NCGHUl93JBcmjEE
         Ov5gTo5oMncgCM2vnfojBIG/mFXKoRb+1pEYbJpUY55g9qwwh/JZaV9eNdjbxyhlNnYB
         IjV7LMagylNS9bZChKSaS+utHkxPd/9A6N5mlcVTvC06AtRre1pYfqgbKpXor4WCuFq1
         9ioWHwt3z945+mpqMbRT7YLFfPFKdPjqZJu2LYyXfinpWJY+34JoUbfCqhe+YeMLv1uv
         pEiw==
X-Forwarded-Encrypted: i=1; AL+hErE2q7gilzgVzIgR9xBl+ZQCDhgGACAV2wS6dHyiU4jj8tl8t0UfJIjcNrvQsk2EqXU5MqE8ry6w@vger.kernel.org
X-Gm-Message-State: AB4q+uEcDJ7eGiJrcIJT1/kzF67wGmaf7g9OlvRtkA22/B/3QFqAjAYZ
	huuBWnORWcx2hjps3Ui4m9cpNOBvKHGduHpDkCqqTxgnCLcBXpszSAMhIe7szvTWZMh/ZmEHFJm
	m/2+tIX89pVt4vvpwoVzEhG+YbyZO7Hs=
X-Gm-Gg: AZFdTZdX23sT0ubVPoLUk7oPOf9hr2EUEdEPrDzPX+Fy0NUTEcmI0LXJCQkQUvX+lQS
	mhYVt7D8898sA1kNkvHgpicfgjdARU8S0aQEwhN+dGPA4UZVMXAQB1bOGo7+w23BS6fv5QS+zYb
	dJ8TGASCGHILauwyn2OubdJKCcf3pOomvlLCPBJMc/gvPz3xlaktYQrD/C+ai+WMVOP0+qGJ1GX
	DQUKLA9Yung0cJAPGygAO/yzucE7693I6MkJGJgz34C3hVuBKNk/Pg1+ZxdgCOzXTPpENxhuh0T
	fKmMbqgTk0CP1Re3tte40PBVdSDOq9ihOIzUW3BACLxQPzQXbYMyi8/Oxb7hE65qD5N9E9QKP3p
	7B5ajlNQ0iKrR5g7r2EZ5QbdG5rXU7EO31GNFOylW/SBlA+v5cX91iU9IbKm1jJoxgShGXvcB/u
	3fsvZehRQ6UU0x9vRyW0UiEdrPTVQVyS4g0XpjfQ9l7TffPvk0DVL3+PJc37RZtBaMEOKFIRjj0
	kiL0nQ=
X-Received: by 2002:a05:690e:1242:b0:67d:b898:4b38 with SMTP id
 956f58d0204a3-67f6a3a63bfmr5229229d50.9.1796669767457; Mon, 07 Dec 2026
 10:56:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179658091337.2387411.9246076824763501981@skku.edu>
In-Reply-To: <179658091337.2387411.9246076824763501981@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 13:55:55 -0500
X-Gm-Features: Aa3M54rijFyT0sq5ByKSwVdqmx20T-_9f1XZmoS9WA8C2BRtbj6iIkAoqhFuk4E
Message-ID: <CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com>
Subject: Re: [PATCH v6] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:34=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the typ=
e
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzallo=
c
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---

> diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policyd=
b.c
> index 1849505e97f8..66c0040059ad 100644
> --- a/security/selinux/ss/policydb.c
> +++ b/security/selinux/ss/policydb.c
> @@ -831,23 +831,27 @@ static int policydb_index(struct policydb *p)
>
>         symtab_hash_eval(p->symtab);
>
> -       p->class_val_to_struct =3D kzalloc_objs(*p->class_val_to_struct,
> -                                             p->p_classes.nprim);
> +       p->class_val_to_struct =3D kvzalloc_objs(*p->class_val_to_struct,
> +                                              p->p_classes.nprim,
> +                                              GFP_KERNEL | __GFP_NOWARN)=
;
>         if (!p->class_val_to_struct)
>                 return -ENOMEM;
>
>         p->role_val_to_struct =3D kzalloc_objs(*p->role_val_to_struct,
> -                                            p->p_roles.nprim);
> +                                            p->p_roles.nprim,
> +                                            GFP_KERNEL | __GFP_NOWARN);
>         if (!p->role_val_to_struct)
>                 return -ENOMEM;
>
> -       p->user_val_to_struct =3D kzalloc_objs(*p->user_val_to_struct,
> -                                            p->p_users.nprim);
> +       p->user_val_to_struct =3D kvzalloc_objs(*p->user_val_to_struct,
> +                                             p->p_users.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->user_val_to_struct)
>                 return -ENOMEM;
>
>         p->type_val_to_struct =3D kvzalloc_objs(*p->type_val_to_struct,
> -                                             p->p_types.nprim);
> +                                             p->p_types.nprim,
> +                                             GFP_KERNEL | __GFP_NOWARN);
>         if (!p->type_val_to_struct)
>                 return -ENOMEM;
>

Is there a reason you didn't update the level_val_to_struct allocation
in the same manner?
