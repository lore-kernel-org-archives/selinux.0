Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796077759;
	b=wy9Hs0dhCFRTP9KGxUuDPqubCVGSM7gc9cQACAHBQIQFEkNSPacKnpU2q1BNB0voEE63
	 tfH4NBHNIdasVxh48mTdjSl26n8n7tf2FwuqE8P7iFVlCmThzshvELPDHDPqTtWpFU6Qi
	 dL+sC7mb3pxWQvOoPVTtDAu3fLaKa+G37tllkcsdqzfl5/q0XUd8FRu09TMcgz4QRDa2Z
	 NDUocRnWD7uXO+qP4k7BqdS9IxVRdNMyT0Uap3Ois779sLNODFJq+YkqX9FKhgnZmt23f
	 ZgvYxdgRk6by3lCAEYVrjC9Wv6+Z0/2TqpABifdXDdiQhpZZB45evfNCIYD6NewkMlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=laQGgeLtbXJmVWMlRW8UyFcBS7r7IdLbTUdoYsJEhXs=;
	b=FSvzOT/XcD642bYFccISU2HeXgEpL6PJK8MxyZtlaB809h+vMQU6RYJsL795K+HKfUPc
	 BS1hQ+7EUAbxzZE/kWv2PD88rMi0u0QSD67h2tFAxr4IhOULCYXqclLp3kWzgnJvZJuU8
	 mE4zckqHm3irzqSe+8zhEuVTPFM3p7/arQ/scBDBBvrbIpPa22sYh/MsVbHAwQNF1ru2w
	 0qD5rVDfitAtzIkQs/CiqkzFnVmSu3IxgGm9Mg1bmLPdDB295L2uW+2ndS/8/fnc/Bjny
	 P+H7owRj6Q5d32K0KuIMofcdDcNPGZuVpReZgShhqIIPYxtNku1O3eDu5B2oAIg5kCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KDFA/mWQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 817A8606A31A
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 22:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 817A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KDFA/mWQ
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0afdb97abso485155ad.1
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 14:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796077759; cv=none;
        d=google.com; s=arc-20260327;
        b=Yik0E0HnfbN5450ncGvScAA3Lcdj8Ru7mZj9bf+kFWCgrSVGjXUMRmWQkxj40gOYJL
         C4jnZp1yKXuQYW0eJvTGMFsaU25G5j9OAqOEtzz0k5l5y+bZlobfZujBYd87jyh+24XL
         0tl3tiBv74J+gqAfeUE1y42tKwledMVMPcaF9AbO5TBYEjuB7Hpkw3DBl65XoanHMt7m
         bE70O73kUqgCZ0mQ9Qsxo87aHc0xvuCsGBQoTzndB+K6o4hT5M+ML+mJ/DIdLX4XccdC
         QC41V+1NvpVOuQ6vJ3tDDxZBVPnhrD03XjxvlR/HPhQLo2V91qn03qWwE0gEsS4KivNe
         ePtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=laQGgeLtbXJmVWMlRW8UyFcBS7r7IdLbTUdoYsJEhXs=;
        fh=x2tyrs3aZAjux19iovG7IfTCh4V+/DsZhV+IyDCzIH4=;
        b=g13l/owU6PBAh4IhoDSveGM4ZZXx0TCuefzshA2kNaumr5spbzSm76aLtKyNtxhgRk
         CDodU4HqGtkCIGAhp65pMf7Q3elUaBxstKqXOeSg/h/IckPrQlxBQYfU3YgI+c932H+/
         1X2U6mJNCvwnrXr3SdWB/dB0tkv/u3gbGBEY/6RQ1GTnhg2sXoxQvluIHURcq2qGqtar
         ISHLczz2VOaSIN61FkMInQiqyJZXMlSFOstaMs0S/DOMZAkIeI3K1cr5WHsRg/XxNRbM
         dWgPLAM5rarLRG2e436NF3R6zPq/Sb2GhmggdFogD2QtMZugJ82c061nF0WsyR/UN1o7
         7vgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796077759; x=1796682559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=laQGgeLtbXJmVWMlRW8UyFcBS7r7IdLbTUdoYsJEhXs=;
        b=KDFA/mWQz7X6XTxa99wFVBAXUNFoBaIetZkrsed1P2ahWl3SHwvYJxlezMWGXGRhGl
         1UyU+Xe44oCRw4ZnCw5obTyG/5i/R1Ob6TZIQdTk8pAe2FtDANKbongqsR+zVQC3c3Mp
         eNZ4RGQMrZYj6LVFtI1vzQis/I3yXAxOrYv1DyQAu2KdH7ukhgCF8HFIp3qo2UQBY4nj
         w8gEIeZFVZgeB5a7bZRsLrFBFFjDHIUIIT7Aa5pARGhhU3A5pJy9LSg/KZvhuftmMQFC
         ZaFg7x1KrPcQwNSn5k1wugH1M6EpYDrOEoHExq/MUWseTBBeM2BMi1oLVj0GyqgwOXww
         LBuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077759; x=1796682559;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=laQGgeLtbXJmVWMlRW8UyFcBS7r7IdLbTUdoYsJEhXs=;
        b=UKhhmjLCFb/uu4MpdvW7OHfOZb7BEHMqqe/cYfWNc3nvRbuVDw5D1wsbB/t14qQOcK
         fA6mAC5VBBU289cDOdomX/r6fxCotr54nPR+F9eRmrDzLKGA7w45PKPiuptv46I3zzpD
         0TjwN7yuefRcLhu+b6mPaOsRtwGVIj+P/SAq8wr3rUj8IK5nd4tpd0BkgLdmwI4JH7wH
         GhGPiJGeJrLo3ogqp6LTYCvq1DzUAEsxjyoSL7eyaPBOlHG90om//MlScVphIHcW6TXy
         PLBgiIu4YitT/PXYDCp9fOh56arXIce4WmHWLQEtpLFK8fuMANaE+CDFGAnYDd3AVMX3
         Zz+Q==
X-Gm-Message-State: APuU4Z8p+P5QWa+k9pJIsNFSL2Dv6FXurz9kkIVwv/vliSAyvnPUNGUP
	md88wS7UAJkwkD1EQmsAz4zTGi5cgQdX/Be5oK5HvkaPoS09yhC9WPtsvwrRWwZOkb7+LoZjW1n
	pkkz48NGHPe3yoAGHOBE0tmtm1BDLQSi4QkZWQaADAm0AmNXYvkot9A==
X-Gm-Gg: AZFdTZff3qK4MkvINKNOaZzKYTi00NHKD20IjQab1aK79bm5fVBKjpHvC4q1OLjlD+/
	YxR1R8RTWbV9LU5DyRoD6ervvBM7IsErmiSoVfOe2QLIyzwXtlYU4bbsWt27rxqOuqtXXwkH+cc
	Z+T4N1S3anfvUO6stlsT/LEJzjF73Yf8wicRHB7QxKmvFgdH4pBYcDnTpqGS+X1ck5hGjzbjZ8H
	FizVqQ6gdC1G2t4O2YRp1RIuqyQVwY0nLT/sXLK/Xq08I0Wj3VKdc82AyW1mn/+vcxWzRinuOsL
	CRkY6NICbKsEKdT29WMlqYacyoPUcA0eQiJhHCYSxUPf2uyrukbGsYEjTIYwFKcw5mp9eoSJEqC
	hMgrbdn1drTrpcMLdf43BrX98hL1o1qGFt0zpDiq2QxMQiWzCFKwMXqdPGXsmRXDZTnRS7T6Zdm
	K3mhFrS3To4755iLt9t/f3
X-Received: by 2002:a17:903:3c6b:b0:2ca:4bb4:4bd with SMTP id
 d9443c01a7336-2f062bd72b9mr33595555ad.5.1796077758176; Mon, 30 Nov 2026
 14:29:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032924.1868720-1-tweek@google.com> <CAEjxPJ7Qp95NBNPLdpOT77Ku1oYTZYH46yHbW1-arqC3c5RQ5A@mail.gmail.com>
In-Reply-To: <CAEjxPJ7Qp95NBNPLdpOT77Ku1oYTZYH46yHbW1-arqC3c5RQ5A@mail.gmail.com>
From: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Date: Tue, 1 Dec 2026 09:29:00 +1100
X-Gm-Features: Aa3M54qEWcsyZfk3wCDJyN-TBc2rhfOH17W0lXp9xo7cPlNsv7qPxf_TNEmQ4hE
Message-ID: <CA+zpnLc+NsDBvK5grNiY=gAv3JCDJoBuRYkzp+G1N2+ysFQMDg@mail.gmail.com>
Subject: Re: [PATCH userspace 0/2] Fix and warn on negative-only type sets
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:47=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Wed, Nov 25, 2026 at 10:29=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@go=
ogle.com> wrote:
> >
> > This series addresses two related issues with negative-only type sets
> > such as "{ -TYPE1 }" (and "~{ -TYPE1 }"): a semantic divergence between
> > libsepol's expansion and CIL conversion paths, and a silent pitfall for
> > policy authors.
> >
>
> Thanks for the report and patches, but selinux/main is currently
> frozen for the 3.12 release and only taking medium or higher severity
> security fixes and medium or higher bug fixes for bugs introduced
> since 3.10.
> I don't believe this qualifies; if you feel differently, let me know.
> Otherwise, I will hold off on merging these until after 3.12 is
> released later this week.

That sounds reasonable to me. Thanks Stephen.
