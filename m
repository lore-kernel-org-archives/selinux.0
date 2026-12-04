Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392096;
	b=eZk7HI9ezlf5vMzwB0FZVR5Cwlu9cbrYHfoWVtBptaZESPSdyKuiSPLztH9p5EX1eKwD
	 aLPz5kZR8yoa42gjxhYJxb/imwykx9eFjquCGl4CHzk7OUwD6RfAYIIidmuTraJSwxQpt
	 378Z9zIXXUv7ZUMUoJu1NlVimLji78Zp81T6nPiXXlilKGGGFYElFBwbH6dtnGRSBzf32
	 MHIW0kI740yiu0aEiuEw1+QNRJlcX5iaafYwMKB8tSi2TYVxVDOzS9THTNP+AJH2aWk54
	 r2JIpUBPKkqkMZ37mk8xDrfyzP+CM+SWdQqW/6iGr0hHhXnuwUFBxi2pYxogdvumCvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
	b=ebKQ0tIMTkSReskA1I2vaKWsYA88pyJ+cam6bF0ltcmC8YHuHbP+Ejza7+AssBW/T+cE
	 8PxS3+EaNRER9UrOoDA9ySep/t09aeJDFwIKMQcHKcWOQPQprvYBgZlgyWAKsLz+HGw5w
	 hVkVccvoDW5CEuM+EYgpmvIJNpzGwybXmCsrb7/wTk3+gixqDvn9eOK0P6GQucMRZO8Se
	 RfwAm5S65Nd94Y6hh1eukD4rosSPPBQKYGJvt5HSDLzo6UhI8Z6btdYo/bP0QG44F1+ma
	 Xi1lqXXtZaKJ9ul2jJZrRDNXy+kG+aTdXKBQpg3GMF9+G6SHUDflYx0gF5/GdcBqLuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLStIaUx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1562606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1562606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLStIaUx
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67c24619b19so840767d50.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 05:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392095; cv=none;
        d=google.com; s=arc-20260327;
        b=GSzK7j8o1LtYtGBJjQnRsALW//sp+UjNEf14qbLiBfW2feX4rJM6UN8X/jIhwZXqRy
         m3DhTMepf/XnoGchPcTDqWyXWmk2lkuqNRROL7zvFRIdlWELkyBYk22bAi+vRdrMKMeh
         0osjda1iiQ2js6OPnnpWVuXWvj2jjR10fGwxmhVi37K14AtSNWM7fYS+DghTg3oK6mw7
         t//Bd6ihnh2iL1UXxDTN7647QLj3E9LV22F8ELSlqw5WTFBfq4wbMeSklfkgMGqH4eUI
         DRc8fjTYkFAjbKc/BTvvuB46CBUHq/DomalWD9KC4poYePGSERyUIlkNVPsRlfod8RJm
         TQUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        fh=GL/7BoTknYbB1ORTXQDC9236llv7HROnTBqeQScJMgQ=;
        b=afpItw6vv+vjweLcID5U8Tt7HXLSFzUDe79YC0dLlxGq1VPARfEoVBvjNJOY7MYoFO
         NVT2YvKAtgCjJ870xBljVNA+KDfmhOWPGe+G/7/cLmq8pXx+Sm1qjw27YRptGCr4jNp9
         kBEl14FIIf8b3AJCqqu9H4UmB/WLbeHHUBrcgoCRXMTi4LpyczRsV7bIrPC7BUV59bb3
         VpOsEEyWPNY3fj4IRcGgaMhU+HvnV0bmM6jH7cYkGgxWl9DKIdDR4RgxvnqnSP//Hhs3
         ewohr2v3PbYvzH9k1adHKym8Gm5+CgZt/piyvnCzZKaQegj0pe9NqsRfxUWQU2QyshxA
         yndQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392095; x=1796996895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        b=VLStIaUxVhA3M+e62En5wwIl7HJ2k2KuXyxrNYr0Ff5+h8b51CUarGfHHQOXXkPOEq
         4HpF1IzIAJUF3U2zeiWeQTq9DWqCJ4ZsdfsMf6YvMOnMEcASlxGddImvW81bi71wkPjN
         HmkxmajbWBiKyya29vqDZm7aEcHAvjyVC0hGUPQtFHthCs32+2X6sqnValyE4SxX6zin
         sqDjXjdWUXZxmqXbXsMY3denopUIhDu3evRgahrwvH6DhtQCdkLJ0HnB2pzwgE/BajNY
         lqjByoc6yvvuoLVVANHurme2wYFG8u7FL2lIbUMEeLlI3qyCe7SpMOiPd9NFu5NnhmjK
         EYUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392095; x=1796996895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gs/R7ziQK/fx5n/8kisL5QrFiex0JmERWgKYAuQXY/M=;
        b=txdJidHWTj9DogiwFyvpFry0y941bwVa3tF+JjTHTTmBzedw8x/bepbiGtoEztqQt3
         RQ5bEf10Bntkuaow88NM6oCWdzG0QIEMrNFZZoAQan495TbDiflMpQcdLBIzQKSc+F+O
         z/DOhgoqIqoeBwnVqe1e/M3m0zwAk74qWHhUWGFvrKbikQFFsZf/a/bcV+ACV3xhlmdp
         17uwjGoW1hHg1NX7g7SCfJ4jLw2OPH61ldPcXyYWxL6a0P0TqBrpWW3K6UNoKmvWp4zQ
         PVshuLSvK2H1ccOGyPPGwBLtbYbpQyxUVfqxy3XU0iuHKVyk65x/ET7sYw+lmfTGsYDO
         QNIg==
X-Forwarded-Encrypted: i=1; AL+hErFTIx3pQo+j87wJHgXlfDaiEqsbAq1IR+fisRUFfvica9sEiwsEzqTwJPNZHRD+Yhb8eW8k56he@vger.kernel.org
X-Gm-Message-State: AB4q+uEJYpSyf0pAVyiZuON+dhz557m3Et8nvNRVglJT5+65pfvqPCHH
	CzLjWE87eBkazxylQ+AMtPDXRZo2WmODWSPGVGv9gsutX8QYSLHt+zftso+FVWPIh0Sezcy9O6P
	0Oa//Lqjo52nJGl7O7A1pDa4tCDL2bF4=
X-Gm-Gg: AZFdTZfFvzf+uf4Eakr/f/f9SggDX7bhQI6w7vMK878ychft/HlQSab9TLvBwLVTtLF
	qMtM74Dmzo86dwVymEiOQI1dJf588cylt++wCDfh04WlCT4BuklkKWAR7fhc3SY/sNliPk1w7k5
	C9dYkl54pV6zjJHQ/ZRU6kiiLb/DKZQo46x9PueKovdhAHuN3f2mTvDzZD2miZT8Xsb7CXhOrdH
	j2yST29MsGxA6UxlGklJKIDHdTgQ8dMnhfpF+cpM2/DrNbDseIgNOYP0b4v+SooO7voHWt1nVPA
	WZcP5ULoh6Nw4bD12O9sW6tE8xDPWrsdjd3ON39HyknAzXVNoQ/cLLsiaTI4Ck88ZkavoyR/a5N
	XwWbRW9zFrStbHKxQ4MHX0NcwXPFE4A00/0ojilHxNqymo/luWcL5kaktYORgIZFpgov5S2x5Dl
	Dsfslj837Zut3U25LIAKl8NutXQi/7L8eK+MN3CCu2IAKeTd5UKYwS2sYV2twqWGoII0OwFm5xN
	GWAeWA=
X-Received: by 2002:a05:690e:118f:b0:67d:a798:40b9 with SMTP id
 956f58d0204a3-67f7242ce80mr1061651d50.16.1796392094998; Fri, 04 Dec 2026
 05:48:14 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179633283854.20472.2166041983398323812@skku.edu>
In-Reply-To: <179633283854.20472.2166041983398323812@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:48:04 -0500
X-Gm-Features: Aa3M54rb7RSiz5zmEfoL0EkavI7neUoebpZx58BOPIBLoD0mlFr1Piu-M3gCTTQ
Message-ID: <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
Subject: Re: [PATCH v3] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:06=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> wr=
ote:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries.  A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where every primary value
> requires serialized data.  Exclude the type table on policy versions
> before AVTAB because type attributes contribute to its primary count but
> are not serialized in those versions.
>
> The input-size bound still permits large arrays when the policy contains
> padding.  Allocate all policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---

> diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policyd=
b.c
> index fe0c0792583f..54d2a227aa7a 100644
> --- a/security/selinux/ss/policydb.c
> +++ b/security/selinux/ss/policydb.c
> @@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct polic=
y_file *fp)
>                         goto bad;
>                 nprim =3D le32_to_cpu(buf[0]);
>                 nel =3D le32_to_cpu(buf[1]);
> +               if (i !=3D SYM_TYPES || p->policyvers >=3D POLICYDB_VERSI=
ON_AVTAB) {

This is gated on the wrong policyvers; kernel policy formats do not
include attributes in the type table until POLICYDB_VERSION_BOUNDARY
(24).
Please fix here and in the commit message.
Also note that role attributes are counted in nprim but never
serialized in kernel policies at any version; the check nonetheless
passes because the bound is deliberately loose.
