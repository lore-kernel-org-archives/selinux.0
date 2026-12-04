Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408378;
	b=xt7LHBTAnSVYpfzpto1PeyXChT5ais76EzJt+gbMH/mFjdZI3w0aISG/9Jir/FW5SNZg
	 7Kl+W1pF+3Y7so53YhmYtvixU2zQOwRhRwxPvd7sk1OvKbii9Wwplb7nh/AzkJzD+o/Yz
	 j6DxFzN154q7S+8PF/L4MRuDwsUYdm+mWjMlllMIfDBdi/muV3FDYrkstH27Lnk0IKaXA
	 +57XHKqaGrFXGll3kjs/iD/8ZrhDxDeVzTM4VuYbjo/kqp7pKYp9r7g98Pm4wu0aaXoQl
	 GGG0D1nXjjegCjKMpFAwZqiyOe3UT+/nsOfelM3K1U6U8MhtllHfdqGrqFs1BYg2r+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
	b=5rMEVDv5I+BIkIFhKOE5S1MPNdl2zMC9d/eVefjCJ0bFAjfLAg85BsHiaP7Q4hfgPTo7
	 PUPyNOzzrlZrABFHlRk6p3veP8SynPamtl6ZFXeOKK/pxx4GWXVVY2PkWIaqVlSEOFC5z
	 +wIxhsybdkHxHBqkELwHQ9sXjlOpGRlN6EVasGC+Z9OK4Xt3AHmh9VWr6sdUuUmD7yvPS
	 XhIGPCVHDA/zABxzFO7UYzV4yvL0kPedcPCeTqIyZAVbjBnosPHatbmYSmPgyNKDzN32Y
	 V5jrwrZgP6141rp+6A4w71VrEwWFIHJ3M62vaFDk2bMasK07jNJg91a0O0BVuUTPNVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdAYssVh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05192606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 18:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05192606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdAYssVh
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-677bc4704cbso1345889d50.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 10:19:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408377; cv=none;
        d=google.com; s=arc-20260327;
        b=Jdc9wpC22UjiqxlLj+SAUyGC3+uXYKdZ5ro9NC8aIzfoa+Zo35xuZ/zWcXufIV/oSp
         D/6nm1Ls4hbC1b2JC27HrMJytKy4viIYJeZ1BJ+QGxK1iWFIdF3zeMKGyp2Ze/4tjGGE
         0MktD/vIlgQprOa2EzaBMX7bOF4l4j7HsKZdyEqrJtLrTM6OBhttUhItgohKDqwodKD7
         otiBO1q2/aV/RUm2nFiOVztcZCUBdB2KJabcKPxKh7lcQVaIJOxgCkigBULLNzFquScq
         /olDC0Nh6a13UKLzdiaXY/zQiVNPozm4glAu+24BrPtS8dcqqMRoKon5hPYy82k3PAmX
         JdWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        fh=BvQbm3mj9CqIn/VHIz8tXzsG76OLQ/69meUlxwn59X8=;
        b=ijGgnXamfNTDr1i3Ypxs4+mYWcRRGzPz3mOafMA2JoqvzuoDY2f2LjWbN4Raaz5NnY
         F/RuT7QzUWrHJ6qe1r78heRAubaGcESXfDQRg8DCg3sdRUlBa0vW1iH1oul4Cv2+PSsr
         xe/0h3315VPh+IwJNhCY1d5NJP+j5wItQNuMlD50caPPBfBg5jNEoqLHT0W88fF8P3xK
         4Pkp1dXcaS/98ONM8/wtR/LigKFnMHyiiCqzUlUw2/4hJwV8B27dEjt07Gxid5mC4jgN
         HaGX1R7LnN4Y+mT/f7MMBgfCluOMpii1nY0etjW2cZPMiKNMsnmPju/ReDr9xHZbtwd5
         SzSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408377; x=1797013177; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        b=TdAYssVhx+sIX4/Vs1rhW4/9HeG9EH5XX/pWw4v0dWbM/7N3Rb5Z0c+RkiJULShXQq
         AHZmW22C/mxw+T3L/lOo/nM+1YDZBcJogyLqUnSDRJxKYPK7jtKWWFIpwFtXCKU/twjY
         jHUNoQThYkJrTh3IfVvfZWBqeBhEqsP5jyW86JG2Ss0QozV7k4WR8gOWFVJdFmtkjt4d
         9eYCk/j8tYxOfiQY7oqJOLE6rjE+dNVRJXHTQoPaPnyt/vMvYvW3OIbAQAi8bpUTevSo
         eCrKRbhZNvRrRrgROLthv5QGsbWVRbSA0hMKvO/K8YXmrii/H0pnSwZ2iYNGr/VeF2tF
         bMzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408377; x=1797013177;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1EDxYOm/TmNI/FrpuJc/R1M4LWTNl1RqFO9FhviLsM=;
        b=ib5+wpcNmsIhBCzhVSloO1S65HGqYy6+XPz2nvwRmkRjEBX3U0R97UIOjpfPYr6PPm
         YnMoNu3eO9A/+7+C86HEPKvx8c8fel0xYf2ppHQXuAThe7MJAbTTU7/P/wWQ/fjgUoDU
         wSXmzAOQ8XI9iD4rpinVGL3MkHZMiNceZ9SIMcy5l0YZjToJJnoKqXwQm0T441ZC6A9y
         Z+Xa2L11OhLrlXYRAeAm8Ht+dXbarnMrDRj5sPCG4lr51tLdI0pprp1lFwURx+wVPzkT
         5RZemcHtpF0O5to/eEjcnkEu/MvBHF8/CEJ+opZJ1cB77qQQzoIR0uTGMjw19DeFgSKd
         AeYA==
X-Forwarded-Encrypted: i=1; AL+hErFuMbbzneWef9Z7BYo5wSclvB1rBW6wRZWq3zuZDwIFBYXGSCSfm9gQ2kRZrE49tgcTISwMIdln@vger.kernel.org
X-Gm-Message-State: AB4q+uHMtemKzrRkbbKZ3hWSAKCiYcGVQK0MWawKFO4byTX9jVLh1kAn
	s9jSH1+zYMWgED3NwkHJB0fmfJd41cnrJqxoJeiHpjVZzyyQUFCyAj2IwYTJeTUrTB/yr9kJwBk
	9XqUJ56e48n6WbnwQ/0zZfiiLWR0PnLA=
X-Gm-Gg: AZFdTZd+jjwmhNdM6EFTUD58Wl6L+b26XZaq6QMqG+7eqoj9bS8JOP5GO5qcaRwINkR
	9Q9bYwmSUbrF3iGuKGwy0WTZg2gCVJ3j/eg36FLTexj4f57xt5KKkJGyd7781g/qLtimhDgWqiK
	BJ4YH8o4xG+kNLKrYac8zDmJOtHT8mCFqbzrFKxrAVjf6xypU4Q/B6o6ERVZMZ3Pwlve/ae/5rr
	FtEgu6IrkBcPyINWR0LDlImlIDEH69KsyjHNuV1PBl9ST670Y9O3hookb6CzIecmQHyu99wFBYW
	+PiL4jnanjR+Ni4kWGBYV02SCEg4UqzVo9gEf13Bmzy5Jc8OT3ECht7LZCjKiap/6wL0LvCsfQ9
	faW/YV/UhzpnW+n7apXTjaTQkYHIl8HlOpduPRpTFmMDdbREUoFIp2ziv9kKUW2muzD2ohyvd7r
	YvQ8eqXt94puMaVksMk2VnLsI8XcR7d2bMB3iYhAjViRT4Bjh3E6WD5+v2qA==
X-Received: by 2002:a05:690e:43c3:b0:67d:c045:d0cb with SMTP id
 956f58d0204a3-67f7248e187mr758711d50.153.1796408376963; Fri, 04 Dec 2026
 10:19:36 -0800 (PST)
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
Date: Fri, 4 Dec 2026 13:19:24 -0500
X-Gm-Features: Aa3M54oPmt6z92AixD77qAOEotRu2Ukk0-cqVST5undCZCKESiRwcui5IZA8-CA
Message-ID: <CAEjxPJ7m4bFz3rFzixntHU2ZXMLApU3rYrUbPebFu9jQc5sR7w@mail.gmail.com>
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

Correction to my earlier reply: please keep POLICYDB_VERSION_AVTAB as
is; my error.
Also, for roles, you need to modify the check: consider a small v35
policy with two concrete roles and 1024 attribute_role declarations as
a test case.
