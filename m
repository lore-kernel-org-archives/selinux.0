Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527714;
	b=LsFq30MgZjSUvs2aWrIbBSX/OdUOBoTwxDc3apceLQJN7tdqu2S6iJEoMpPl7gcN3UnH
	 o3stxZ8A70HO8NdQH7iQeE5Tu7fWINSrmSQ7tPGAp5MMpposZXNQYSR8y+YocyPsxT0ek
	 D78pPQQ/8AS5J4nrJAPCqrEqiJu/dUgR5ZPmRHXUo1FThG+GkTmjYVg/KtBUHFKml6KH+
	 ZFIip0823OyGXIwiFmsXMKFJ6ed2C0OfbHyFR4AtSmSoFhKD+T1Oqibc+1tDTKAbQBDmW
	 u+8z0XSxIuAnfsS0SrqksDoMljG9wq5ND1+lW5Zp5LeGnR4kgUuVSeE3UD8lfCMH5MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=axoI9Uj7X4HPdC7AVolGkaE44Ts5PTtShyIEbYn7AME=;
	b=y0qHtpAyjSzrBld9xS44bEXf+MvNk4libkKDzXpoTF5bdK/9h63xNCpcEsn476ZExXsc
	 lSMUyobNXhLB/GV3gZqiD9Pme/eqU/+JpHV8I0zjByqCbcxLlUNk3puCAbx5dP4ddTF1m
	 oBe56d+sf5gU/3NqCLfpYjXaUDtLtKNFOBln5ti+MngOzFhABoRaFXvki8yyP5StwpEgB
	 vZJVWSe+Cfi683/e6X3id/M1Op0ItluMm26akiyLVpCFgsHZicJmGkFAtppsLWL1J/BeN
	 oawblWPCRdcOZy2VCC0qj8OkjN9rNqeyzatZsIlKO8qrsTvdzzi6Fm3AnEgd6bWbueg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmTxqlwG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407CF606A68C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 17:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407CF606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmTxqlwG
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7bf894fecso14845517b3.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 09:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527713; cv=none;
        d=google.com; s=arc-20260327;
        b=KtqdW2BhxGHNCn6nvQZEG5eS8QMPMJiaPM7WCEOdMtTEW/gKDNkVi+Nv8rRX4/saRC
         ezULmrvEu4yLvBiLj7sEjMS62WLE61G0holNoQXgNm9I/aguhUhKQ4Hi6jP1lhSZNhfc
         yakBoEaYnqoB8+Y9zDYgY+JLQqNDdaTMkNbCAGsyRjOYSNWHpKF8GAUMg5KVMkH7LQzj
         S3n/7zGdafPFh1taQQ6gUnhDgpYNpIYl6d5e+9yRBKhGBlQVch9EbqOV51aQToqxMvaQ
         A8L8oDnFC13A+SOzaULffdi9w0TqwO90+uQc+XshdNRbuZJzGWpnMnQ/6yq+qL1O9ZwI
         U1EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=axoI9Uj7X4HPdC7AVolGkaE44Ts5PTtShyIEbYn7AME=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=kpSuVO9+acHvCwkC5HlL+e0cf16xzDsh4z9BOukPY8vbgA2CDcrbY+/GRXzRtDdYup
         OPFr5YwoUJVctq1wXBlbXsfTPZv5KTTZvmqFfuNwC5VgUTNyVId3k+D8u/rYpPLDqOZI
         vj7Ieet0AR+BS0CR+jrC8wujDR2E2cMMA9WNrPLuGMmVRDSQ0IjGmyiPxkyTXTjMen+q
         cDpV6BvWdQ7PyvKtaa2dEO6xwufxRIfWVRUlwU7SAu67xUd+j3fyND6T9zD6s1qSEqPL
         yqHuBTq0DHLFyRHDF9l37cMwfn3WcDCfdBb5UgYUbqJA0zMKYv5F+BrqQ+P6qEHm47oh
         PxEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527713; x=1798132513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=axoI9Uj7X4HPdC7AVolGkaE44Ts5PTtShyIEbYn7AME=;
        b=qmTxqlwG8gvMJBCwfIuMVfoetMbvJyRrJV50PF7cOIASZpvXB9hikVfD9xGxB1gFJC
         uJkQCkgIlQbr15qRaKqhi5vmGmZ+Wk8kJ76LJ8//EuvVmK94/2PBeNcE4rvgF10ph/3t
         AqktcumRMvqXD5sVWs+Ax8LS8p51FJ5hd9dXUfmetrSENUqPsUM47J1lGsrRgvq3vWD1
         Z55PC5bY0G/oCnugJzXVyjaasxYKUd5IRqNXmW3DOpHVNfsCDmKz9LVHi0Gk/qv7qpQr
         kIt10OTa3Fd2NZWSYOjaMERZ+LqJPuTZPNppZDM7H/eX9TalA6ltVPnP0aIUsKjlS+u4
         z4BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527713; x=1798132513;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=axoI9Uj7X4HPdC7AVolGkaE44Ts5PTtShyIEbYn7AME=;
        b=BMqVY7ihvoodwr2D4ssdbFtc7+MiWEbBd7LvT1AtvSxB6k9H82GozFh90aEV2cJ/4Z
         gGIPgDxItzmbrEarV/kWV8/yjRRRON2VMz3d+dzvb+6QH+8uXokYoV+dYkmdKQV4V4L0
         SJ+rXLzV1Eh+1Ns9yCBsK4eqPu7yjnrVQC+d3L3T3IG9IL9aI4vxH+SBQnvTyCxofTtW
         EP6RRLIbdIZ94FcyUVpdWwDEBdjPp7nP7jk5dVAFPmQR+tbD6YpjGae54KGkMhvdcacw
         2tIXYyaMr4Bb6yZPaOuOCFMxHVOdgkJ9VWte9dAv+5SwX2n3ZDHjb+bAHkIUjdzyw5KN
         WI8g==
X-Gm-Message-State: AB4q+uGJLVm7AmOLpBjsGAkXANoaq1T0GpemKBWhIpafolvzmkvZG7h2
	dM+17UcW+M4ji2/jgpIy/MnH/ISL/54Ud/I2kp+axKq0vOHnW49BJW8nUa5JysdNYdSHNf88Uxf
	6B25PsMgHaZ8o0JQvylTvlYXapcrBy8wE5KhE
X-Gm-Gg: AZFdTZfI8YQe7HUePRetbv298J82OHAr03ELOddMIM5ZLtNZo5Wy+UUhBHx7F0XmBvL
	j9Iph1NqqfNkv8iiemHrL1dUVHmB9kUZHc2Vhyqi5G1i2Xm1NUn9GtIbsGsACv0zIxPYonpoVCQ
	GEo0VQpn3NEd4wLVovhKFTQkl/CMZ64CtDuNXbglXhX92qWJ9fDdLeL7tBN6nIlKTAdMbC8CAEp
	uiR07xSbgKs2Vo3m+vHjsarGrt1QzyGor4RDOGrvYPljAmRx3goHI9+Ww4pr8I0csq32BjjidDz
	6KNRYW9oK0NtVefYUChjlz95j1juUdx/jPTWoVLBZIcLrdJdYh1L1YntBCWuyK7j2TO74wsgRrJ
	JHGSt4wU2/vDSOqNYFV9PqGm3Jwhaf4nJ+kml+PRnX7DUM4mnmoGaki4xamL4fB6l65YwcEi+zm
	p88UTp3ZqwsvV62qwot4GVKDDqeG9EjN9D05S4C8rMRJqEttBhcQhkKSHzWwoKJDhnOjY7lfy7I
	gC7BR7E
X-Received: by 2002:a05:690c:368e:b0:8b7:f009:2560 with SMTP id
 00721157ae682-8b7f0092e20mr40767b3.24.1797527713226; Thu, 17 Dec 2026
 09:15:13 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225507.837605-1-jjanasek@redhat.com> <20261216225507.837605-4-jjanasek@redhat.com>
In-Reply-To: <20261216225507.837605-4-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 12:15:02 -0500
X-Gm-Features: Aa3M54rj8hM3iR6v6ZlkHDgBuRpZisJHowjgZohvwFC62H7n6bCXwgOFlK5B9yw
Message-ID: <CAEjxPJ4Fsk8WE9dRr3ytQaGeJyaEzoJWz5HddA=AVdFmZHNtdA@mail.gmail.com>
Subject: Re: [PATCH userspace 3/5] libsepol: skip unused values when iterating
 users and booleans
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> policydb_validate() accepts a user or boolean value that no user or
> boolean uses. sepol_user_iterate() and sepol_bool_iterate() walked every
> value and failed on such a one, so a policy that loads could not be
> iterated. Skip it. sepol_user_count() and sepol_bool_count() counted
> every value, unused ones included; count the users and booleans in the
> table instead, so that they agree with the iteration.
>
> Add a test: with one user value and one boolean value made unused as in
> a policy read with a gap, both functions iterate over the remaining
> user and boolean, and the counts match.
>
> Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/booleans.c b/libsepol/src/booleans.c
> index 9b592c40..8e801e9f 100644
> --- a/libsepol/src/booleans.c
> +++ b/libsepol/src/booleans.c
> @@ -194,6 +195,15 @@ int sepol_bool_iterate(sepol_handle_t *handle, const=
 sepol_policydb_t *p,
>         for (i =3D 0; i < nbools; i++) {
>                 int status;
>
> +               /*
> +                * A value that no boolean uses is skipped rather than fa=
iling
> +                * the whole iteration; policydb_validate() accepts such =
a
> +                * value.
> +                */
> +               if (!policydb_sym_unindexed(policydb, SYM_BOOLS) &&
> +                   !policydb->bool_val_to_struct[i])
> +                       continue;
> +

A missing datum is not necessarily an unused value. With the posted
two-user, two-boolean fixture I cleared only the BOOL2 and USER2 datum
slots in memory, leaving their names and hash entries intact. On 2/5
both iterators return -1; on 3/5 both return 0 after delivering just
one record, although both counts return two. In contrast, with actual
unused values written to a binary and read back, both counts and
callbacks give one. Please skip only slots with neither name nor
datum, and return an error for a half-populated slot. Test the
datum-only removal as well as the genuine gap.

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index 8f460137..026a849a 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -635,6 +636,15 @@ int sepol_user_iterate(sepol_handle_t *handle, const=
 sepol_policydb_t *p,
>         for (i =3D 0; i < nusers; i++) {
>                 int status;
>
> +               /*
> +                * A value that no user uses is skipped rather than faili=
ng
> +                * the whole iteration; policydb_validate() accepts such =
a
> +                * value.
> +                */
> +               if (!policydb_sym_unindexed(policydb, SYM_USERS) &&
> +                   !policydb->user_val_to_struct[i])
> +                       continue;
> +

Same point as above.
