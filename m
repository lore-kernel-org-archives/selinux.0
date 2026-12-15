Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359239;
	b=XzagOYvyd4Bxg565meZLVNjfQuH5pWc6T9ldG8avb9gXRI4IJfJgD7xRsizU3P/OU9nn
	 fUs5IJzNC2CIhGWFxanSBhI1n9JCq8GisOvhLdJ8R7Vwe+10VVe9DjrpfdtZl0jsjgpzK
	 86IknfjwVvUK0S1TywQL7WstGMfWUTbFs2lhNBHVGJ89D0ys49RoCNu/5PXUD8hv37wUS
	 Xcao3ALNfgnU/pX+l9cOklXs6r412ZdxstvsdSkGcyQ96Rst42WJgnDmm8RqMi3P/bHd7
	 zsoj1wm5ft+Xgj0/PUieDF7HS8tEvqraZLj0WkL2vYZyanhXqXunHzlDwc6xPSzX9EA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6MKJaPppe9mrOz2AIE1/HMQrjQGkr02I/r9oK6FNxoQ=;
	b=v/hiBAHL7UQxbqMGbOth75GcPnkLwFa3Tcnfb+zqbEonnKgzR/o9MtKyfHJXw6HYsoKw
	 M/brkY102uVC2P/XU8sI+8AkpIGuh2tVldVVm9vjGykvg7+hkQu2TmBnIsX9mOCNsX+27
	 QRzqQBvXVzDbX8DMrZUCI7nyUANCDoUcZ4Jc6Em4PAa8iGaAjrggCk0/xcpgG08SNggrI
	 3GHAKUlll1KlwaL6qsqyUs8J6sOMWhqVefhcIMj4DKZVhkqzCuyz2ErbvHcNdFxGAAMdG
	 SKyGqc3uwM8pHeqotJtOoKORHbEdGyLx6y1CmDzKdkOvX7vtTit9ax5bbAUA2L1FgKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABzooRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD75E606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 18:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD75E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GABzooRQ
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b3402105b9so9686967b3.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 10:27:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797359238; cv=none;
        d=google.com; s=arc-20260327;
        b=XxvUULAt0TufYBLTH+YV5n0tLsDKJO8NuCVdjJWLNbU4SmF7VxhTtUOy2WXltMmDHo
         lX5vQupgYVhUiflceui5hIp0p2wGWw2uR6X5UyIMVfcVHxX+h7PKpIl+3SNFAjv6T249
         GxZgjSkAyEHbg3AskCktP2iVUQCky2RuqWQoY7b4a5VvfR0n2c3BTgtchPrcKq+jpLve
         jF1DnnYINv7oI13LAQMzAQONYuZx3EtZLalDFTGc7wxsm5vmjuTm+8gLCB+aMT19Z8kX
         72qJTUhGj6FuNpqf08ya7hmCXdhF0nCazwHM+lzd3wodqPvcogTHJ4YLwct7gD4ki0im
         0suw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6MKJaPppe9mrOz2AIE1/HMQrjQGkr02I/r9oK6FNxoQ=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=dDkwMXdquO7f5tMjaLLpow/aQs5cCeIfeS4vMjFcOEZ7VreJY1z5VAHySAGoU8p1p/
         XA3ZqM7ejPbSuFDrsNpub9Gxk9w1tHp2QbBz5EPQ3DNzdeglNTNe7nz3plE9WFNsW5NP
         wNevM5YhKpdnt6YlZA9k50D3z5KrJesw28IY+TXDnvG4ojcLtHRg3YGEiHZ33mvuMnep
         d3P6EThuY2NuG6563i0MQHM8Xx6btsudwpnRU/CuRfJUqQQSOrN15l94baVpoyWZJ3wk
         wLd0jeNyJTfQAsQPcZzwen/fxl5FhgJvrGBZLzszfVyaT8dj+zCS8K5idTatBweW/7Gf
         4qdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359238; x=1797964038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6MKJaPppe9mrOz2AIE1/HMQrjQGkr02I/r9oK6FNxoQ=;
        b=GABzooRQYyBFaUdIICFKaU9F3U7Hfs6sRFmX+4jN6qxXSP+3ZOsjKRpgmeQzw0vzmH
         OPGundcIkJ1fRSiTibVmHqhKBJwu9fBsyV3O+U6eJRASYW8GdfgcZHRfUpE4+OwglPbq
         33wHk5PD7fqTBi8Ww3OBeWUrZ4NFUjmT6iz54ZTbWVj5CC51Ne+oshV//DTUqG8Zbotw
         jlE0p3ug9/ZGIDyn276BEOlkBXn0EmQc2WvRiEwjKb49UvV3PVEhnC9gTXXnStOMj48L
         ZWeyogoWV0TOWy1tErCvmrKpqxyEV+jzWyuharfAO71TloOu7Y++xBh708gG9f/zXj/U
         EbaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359238; x=1797964038;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6MKJaPppe9mrOz2AIE1/HMQrjQGkr02I/r9oK6FNxoQ=;
        b=OV1Ryu+U2+OeoClnqr8EWBQ7ErGLHVJ1zSSHY/OxWLW8uHyEhSxbKbmhYjdhElcrwC
         8AWbMu3UxHGIuZMp0hZjepuieU7PHq7Y5TNr/mZFspeyGnpUh+VdQ1zOZlyghfGeGaVq
         ntuqM1Lvkgj5IVkalNzFfPfq5IDO/oDwGBsZyMWNI3UQ6mETwvD7l1u9p59jJYGztHQm
         iW+4i9+4StzrCUdQz4N1iawUiYkB15zTBqfTGMadgbH6R9b5FvBJInAMDza5aX2byCE4
         IbfM1Y2b0YduC5hBJ5aX3/6GNlAt0vB2HgCNN571Lg4HXCTjw7u88+Vf/lIHULqSU1Kg
         vBpg==
X-Gm-Message-State: AB4q+uEFvjahmzQiPU6HHzHLgK9O+z5Iwih0K51cwWWjI3VW2B/Yajdo
	FNqDAmfrsfGbJ9o8miyp4ddZm7hJG+Lms/rBEF+2U4/3E+qyIFacfR/yBl/85oZ/3Swx5R8F+L3
	K37vUY9JBFFAt+/WHktJZYutYjSWavSw=
X-Gm-Gg: AZFdTZfoeMh8JWSBeCAX+IECehiq+lim63QHOV4llJohv+oT+AzOUx1iCEm7aj5jhIu
	ma/cjA4vcpuc9Tq2XV+oN9y/5A5fSClQ1treWBekfXgZaviBhKpRW7LQTbmBrq25d7nZoeOKQIL
	iuDsWvcqtRTILZrPdtYQjYikX8OR9rwOjIb/A7uaruVj6Tc1Itsz1qbqdgKHJ0XtjHsp+wH+qaH
	hqDTq8tUKrNLgJ/OmjnIVOMv9XAuHmCw5KHFqBtbefaO4OhC48zpzau+77OJdiyDWhZDSz0YhA7
	y3jAuE2N4eqPY1Jc8NaHgSFMQYLq8XNYkbtiDQ+55kPNIkSa1btOV0fDi+XTFOEkdNpqJN7oeoz
	47UjUCf70G7CaYRZuCrlLoqJPWphAy+A+6EWTA8igMkalP+goqApzKVOcV8pgj/OnDstdle4TE6
	V4ccesPzGT/qV0ObsWrnIzTzmmGTjeJWNaYUYf4AnH91MFsogszgKCoI5FhcS3YgABugi1kTlhV
	QcAsRZu
X-Received: by 2002:a05:690c:998d:b0:8b4:f326:c4de with SMTP id
 00721157ae682-8b777632884mr39909467b3.87.1797359237880; Tue, 15 Dec 2026
 10:27:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090541.173854-1-jjanasek@redhat.com>
In-Reply-To: <20261215090541.173854-1-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 13:27:06 -0500
X-Gm-Features: Aa3M54r74ZtUuhO65PNMHP85fCITxXHaz_vpXjFiOrDbTa2K-dTyOX2lQEPCQbM
Message-ID: <CAEjxPJ5LvwNt_As_wWKCF4tkipzUjq-fL8F4_C649jWUfr1t7g@mail.gmail.com>
Subject: Re: [PATCH userspace v2] libsepol: declare users added by
 sepol_user_modify() in module scope
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org, "Christopher J . PeBenito" <pebenito@ieee.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:05=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> On a base or module policydb, sepol_user_modify() inserted a new user
> into p_users but did not declare it. A user from a user statement has
> a SCOPE_DECL entry in scope[SYM_USERS] for its declaring block, and its
> bit set in that block's declared.scope[SYM_USERS]. Without the scope
> entry, is_id_enabled() treats the user as undeclared, so
> link_modules()/expand_module() silently drop it. Without the declared
> bit, sepol_module_policydb_to_cil() leaves it out of the module's CIL.
>
> Declare a new user in the global block, which policydb_init() creates
> as global->branch_list: prepare the scope entry before committing the
> user, insert it and set the declared bit right after. An existing user
> is not touched, so updating a user never changes where it is declared.
>
> On an MLS policy, a declared user also needs its level and range in
> semantic form, which is what a base or module policy stores and what
> validation, expand and the CIL writer read. sepol_user_modify() only
> filled the expanded form, so for a base or module policy it now also
> fills the semantic form, for new and updated users alike. Without
> that, a written MLS module with the user failed validation, and expand
> and the CIL output lost its level and range. mls_level_to_semantic()
> and mls_range_to_semantic() in policydb.c, which do the same conversion
> when reading a kernel-format user, are made internal non-static
> functions for this.
>
> Also free a new user with user_datum_destroy() on the error path, so
> its MLS data is not leaked; log cname rather than the already-consumed
> name pointer; and document on sepol_user_modify() that a failure while
> adding a user can leave it partly added.
>
> Add a regression test that adds a user to a base policy, updates it,
> checks the scope entry and declared bit, writes and re-reads the
> policy, converts it to CIL, links and expands it, and checks that the
> user and, on MLS, its level and range are present each time.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..e4d646be 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -259,6 +304,22 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
policydb_t *p,
>                 policydb->p_user_val_to_name[usrdatum->s.value - 1] =3D n=
ame;
>                 policydb->user_val_to_struct[usrdatum->s.value - 1] =3D u=
srdatum;
>                 name =3D NULL;
> +               /* policydb now owns usrdatum; prevent error path from fr=
eeing */
> +               new =3D 0;
> +
> +               /*
> +                * The user is committed; declare it. OOM here leaves the=
 user
> +                * in p_users without its scope entry or declared bit
> +                * (memory-safe but inconsistent); see users.h.
> +                */
> +               if (hashtab_insert(policydb->scope[SYM_USERS].table, scop=
e_key,
> +                                  scope_datum) < 0)
> +                       goto omem;
> +               scope_key =3D NULL;
> +               scope_datum =3D NULL;
> +               if (decl && ebitmap_set_bit(&decl->declared.scope[SYM_USE=
RS],
> +                                           usrdatum->s.value - 1, 1))
> +                       goto omem;

I forced the scope table insertion to fail once. The first call
returned -1 but left the user in p_users. The retry took the existing
user path and returned 0 without declaring the user.
sepol_policydb_to_image() then failed with "Invalid scope".

Please make adding a new user all-or-nothing. A regression test can
fail the scope insertion, check that sepol_user_exists reports the
user absent, then retry the add and verify that the resulting policy
can be written and reread.
