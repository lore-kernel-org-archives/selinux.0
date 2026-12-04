Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796392448;
	b=rJ1UonSygQ2UiohWe1TrZvLHHtBxJZY2HpPSoE95J/tmPuT2s5d74J5AE98XHurwTIYm
	 u4BGQCHyW7KZVADxSfXwliDwhKS+B4ABhnEN/rnP8xxWoXHVJ2I0eYyAoFnCHh4RilOJW
	 b4sWb8H7bAD/Y3s5n0nO5KjfullmIIIBoXK50T5K+l/MkiX4wOAtAdD2Swl9OWz+7ZgTa
	 RXM4nwyAlhbIbsAjkrJE7xnkxg47FHseUUKnb0WS/TEj04FZc5dA9IJtdB8YOK0S6EX3J
	 ETNBTMVY4TZcpzOn2TiV4Pnz03cPV3VQu2ubeJxF+oea79jL6OpHBwBN9UlFQ6bQvZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
	b=sNfvGlNJcv88zUNC/9DLYDiWzQXmXj/sU0+F/0nWtkd8wtB2lJCuK58YKFY4OhvzrAwg
	 M1jBHdK8H/vjDYP0t0jOcsofZ+QBXyPJAaC1uXrXUKZ6SeN2Pjpctf80z//tIBTJYNGAe
	 XEbCNzjeBHnjI5WDoBZhEA65m+OA9KyhkS5QbF6A3LO3m49DNvQm6XXZpWuu91Szys7ae
	 NeEpOLZG/t/qEF5FL97pFLlDvNaCJ3MRZIWSCr+WwBwKKPiKtXMlAHoJz16KogoScylSE
	 zbB9Jw4tYXVj31ccdgrLaPJoVZ7upqJZtzhdk2WxUGe9jQAfgyi0s+KTcNKY3leuVdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8f2OPNH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12D0606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D12D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8f2OPNH
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db35e7953so878244d50.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 05:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796392447; cv=none;
        d=google.com; s=arc-20260327;
        b=kDB6xfhpl6HJiaahsN3MNZAoI4TeBGbiEh+up5EY5hjF26XhrriKTicBXHRMKSGDrJ
         mZ7kiEXrpCl3mNO5rhNZnIgdpCxDa/bh1ZzU/1ip1u2L1xMyKOY4ncsxC6Eu9WDzIzZl
         G5+UwdBp0Up1CSNXCq0cg/fTqsqqoGeTCULBgP/MV6ZJxajBVvs0PpNOTO4n6Gf1/jfA
         KY1gBjjq2TYxWBEu3bUdxEpusveKtJdnjlJMbcyfuVOj3RHlw2y+TeNEx6Y78uhhqFW0
         7HW40d4YJRnPJZbMOn3oYIMJSUHTSjl+8DhZrJqnRekfLloXCn8dbrv1AZuUodAAv6zJ
         yDgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        fh=LqHHDoFpvoG0F5llPYK++Y4p6EW+/RswDH6YoFcQwEg=;
        b=ixzEpQjobnDp5JOxBxU+7aP4G7P7ouKv+Ln+/4ulm4nc4mRWQVjEIr5s5LZz3ByFmG
         RnygIkU0T9YMn5BmJPrQAhJdsGbhsn7gkapAT/LAS2rRxpxDk1MmQaer1RgirmRLnkTc
         b0UgT4LEPpGvpk87xv3Xx5vrAGHKil+6Hz2iAN+WxLZMxf52yYy+MChqhjuN60kLz/MS
         lquXB0myRwQz8ZzarDb/uIP4LO0gGB4b6dgsdt+tkEJr7nV+PSqWO27xHg06cOuNYbDA
         spWv0eRewJz3yC0Ppci6NuE2CyoS1pqg6yWWTjPFCuWUiuN9cNYol14gc44tD4FXnI+J
         hlhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392447; x=1796997247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        b=Q8f2OPNHj6+C3lDcdWk/tiGzYfbEl6MEdbe0qxGW1I8x1RXgO9ZYw0zH0FNyPs8266
         fxoUdsRYADvHgru5cqR5Li6gzagxN4JUxfSFuCogRZLD7X4u430edYUQWVXisb5JwZ/0
         +kszNd3pb/3qmhMfr9LrrSjG9hQfUn3lTqMimlKpm7jFV7SYSZpvR2L7YFju1y8VQsvB
         UjLtIaNZFGGlhDL7cJupvXg7o3lmhTfGV7Cg/ychSMusQgES0pIRv5zwmt/mXj1rrGj3
         uhLpGqNntUhhzHbGT6WHQa8WHdoFz7T/MMS87X3o2cYwE/2IpvZdWzhDfsRTD+Q+R/hx
         zA6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392447; x=1796997247;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyTMs+GLDJfiKQlwF+gnPFUuiN0MAn4hQY1+8RnrzQM=;
        b=aUEh+4PpTKzcYLNRESEfuOfESJ2a4I7ztqcIGN7nVv/mu0hvd8ZwGxuiaTj79lWYDg
         eng8yRricaOwp9JPTvmAiWD1hgI1VB3QoXrADOxPFIxxRaK35Nnp/2FxmtO4Wt3TNlSn
         DYEAQ4ONSM6r5s2pGToB4jjTbjwc/7+t+79VGoRyQu637yswK2PyDyiQr+ACr47YID61
         LTNfL8sctJsecm3b5jAS6pxICDo2+OPIKNnkUaaDRoRTbRVvQVXfat53pD1Rrm/TOLii
         fXnzvUttIv3K4fs/+rAb6keTF16/RFrNg9tkOe8o/A/XvYeuCMo1PXM74ciQK+Dh6O7j
         LSEg==
X-Forwarded-Encrypted: i=1; AL+hErEYceIP8vY6ejlPEUZCbT6ENn/H4LSmhdR0txoE/pOFhQ4iJrJuzRrkMAbQ0rUMRM5rCais+cs2@vger.kernel.org
X-Gm-Message-State: AB4q+uHGvnhVUzY9rt2LXhFzRwBlxS4LUOv8Gz7EMtWKSWzNNpG3wma2
	uX13LVmE5g5H3Hs4+UNO6sPJKTr1GBxeXyW00Dcpt+5LJhpbXi47PGPMeVB+6ZOu5mjH8IoGn/3
	buPoslIXI86ArQbJDCrRB/UNMHhzbItA=
X-Gm-Gg: AZFdTZf2hX0+xazNjayYFYorzBC0pZdSyPjgy4Kx5etqnvk1pb2clnIW8F2AQATxr4S
	XvfupfZlcgMXK4gcsd/zkc+YZq/n17zE+T6o9l1ilVSGi44RsNXq4M0d89AUvthRuWX+aPGQ+mv
	hK3aWfSe7/BZXOFh7Ox20Wc1GoFZoCAptYwbMLqlXQ8tEGqSR1kSFH6vvNklpeVau5hUG7DCDgH
	/0ZA0s25dKCAO066KFYim3vfabVwkLP+6RRNOb6N7KTAwE8HATdjp+RR4DnVP/itqRluk/kAYuw
	7qk6i+8YHClVfSF0EPmEAu+PoglqkAh6WIFg83E22bzZ8BfVQTzzNcAnZ2we3QpfDnCaXRQvd2J
	wvhycZj+E4ALevuFO9aWOsJJvG9ArHpx1a2F2/Drq2HVhoYS86gg7hBvyRlQzGjmL2P1tHXmBUA
	z0xw9WDYEvbcFuYytoy751EXLHdvVYV3luud0zooGsYiO2mBTWuxKS2yK9xko=
X-Received: by 2002:a05:690c:693:b0:8b3:58d3:b114 with SMTP id
 00721157ae682-8b660dbd8d3mr8744267b3.101.1796392446969; Fri, 04 Dec 2026
 05:54:06 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179633283854.20472.2166041983398323812@skku.edu> <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
In-Reply-To: <CAEjxPJ6SKyQOdVFPsDYE83aV3w=zEJnyfOxpXZ4OttAwS66Phw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:53:55 -0500
X-Gm-Features: Aa3M54rxLBYFT1PQSX9N5s5NN1188D7A_noUpVAbygxNwm8oWLN9Vqy7sUtFAXs
Message-ID: <CAEjxPJ5FhksspkepKkaOj1wNf7fV7nKJMKxq-ds=U6y+gxHyDg@mail.gmail.com>
Subject: Re: [PATCH v3] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	sashiko-reviews@lists.linux.dev, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:48=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 12:06=E2=80=AFAM Kyuwon Cho <kyuwon.cho@skku.edu> =
wrote:
> >
> > policydb_read() trusts each symbol table's primary count independently
> > of its serialized entries.  A malformed policy can therefore request
> > oversized policy index arrays and trigger allocator warnings.
> >
> > Bound each count by the remaining policy size where every primary value
> > requires serialized data.  Exclude the type table on policy versions
> > before AVTAB because type attributes contribute to its primary count bu=
t
> > are not serialized in those versions.
> >
> > The input-size bound still permits large arrays when the policy contain=
s
> > padding.  Allocate all policy index arrays with kvzalloc and
> > __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> > requiring physically contiguous memory.
> >
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> > ---
>
> > diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/polic=
ydb.c
> > index fe0c0792583f..54d2a227aa7a 100644
> > --- a/security/selinux/ss/policydb.c
> > +++ b/security/selinux/ss/policydb.c
> > @@ -3015,6 +3020,14 @@ int policydb_read(struct policydb *p, struct pol=
icy_file *fp)
> >                         goto bad;
> >                 nprim =3D le32_to_cpu(buf[0]);
> >                 nel =3D le32_to_cpu(buf[1]);
> > +               if (i !=3D SYM_TYPES || p->policyvers >=3D POLICYDB_VER=
SION_AVTAB) {
>
> This is gated on the wrong policyvers; kernel policy formats do not
> include attributes in the type table until POLICYDB_VERSION_BOUNDARY
> (24).
> Please fix here and in the commit message.
> Also note that role attributes are counted in nprim but never
> serialized in kernel policies at any version; the check nonetheless
> passes because the bound is deliberately loose.

See also sashiko's review at
https://lore.kernel.org/selinux/CAEjxPJ6SKyQOdVFPsDYE83aV3w=3DzEJnyfOxpXZ4O=
ttAwS66Phw@mail.gmail.com/T/#m9a17bcf2eee55695f44fc4b2cea7fc02e993be25
