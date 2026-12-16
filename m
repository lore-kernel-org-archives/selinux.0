Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440710;
	b=Kqkj5PTL167mtChiV2r0O1hbF1EFDcRO0cEUFZ2Ybf/YALfa+MTW47Eh8qI7gjSZo6Jb
	 maHX7mZmVBc/qpKwft5ubyll+ktxYJrpGAggvv83iniGxXMFgBvrVGFJ6CH7C7r3NPDu0
	 1kSjYq5oQrT7hBgW1KwkuU7ob/oXNj38AONgFq4f0JSSS68lX1rJ39WTfCSLgyQGrVvGS
	 alOg8PSqbQJAp+g6toSZRaYdPYJAb3GqHy5UXuoF2gOF49KbJ/Wg1t1MJXIHzGUsEcGWK
	 w/7umvbfWCSp65iN4zHV28hEawxnu9Edw7V5i+JSa1o0FRTJNmSXqgGktJUbbFSch0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=q3j3sOkdAumvhqowj1Jx7olumqAhdh2iLmN9hHNJx7E=;
	b=1GpysGGmzhZYlU/vfFyfzFZ9a0JNa4DwSx3NqlJQ6ooRlIttxuA0TFQatdtA0608J1Em
	 Ovtvco6sI0XH4En9KzHUIiVcvdPhfegKxEOzAiinNeQ672Lwyw651YOuC/M/AYXg18+ZI
	 zLqT/5f9XwGF7IenyzZvMvdsC35naJ/HtDb3VngbjrtyLBbKpdpWjbIJpbte7qt1larXF
	 zD4r16U+mbUgJaLHNnflKY6I7Bal/woRukuzgpiBkKPk4FmQyY6MjUIqxBJnzaq5BWcYT
	 19/LG/mhC/UINg1+wnc5ANk7kLqTiLceGdQnQKipeJ+tbOK3k5eDcX3ZJMS0FXPrX2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2KnfpxF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84AD8606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84AD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2KnfpxF
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b335eeb340so23424907b3.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:05:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440709; cv=none;
        d=google.com; s=arc-20260327;
        b=aakWzY48SviIa5QwJQ/Sc8Zz1h8FJY69mpijnChSybguNMBL7J4ZfNgDSKmGsmoMVX
         bykI3LShBplRvCyB3RPWBy/8iscQqwP8icyaz4c51Tkh1Lds7ggOyvr5GOw2ochL/EUl
         QxwDsLMoh1rSFvrGXQ5jqyCnUlxG1s1H1WIEvgj7fTbROud30FkyMxWNFvwY1Ifpw7ji
         ILHt+TejAyagj63w9JZoM3SXJ4QVRFn/rsSNpvCddWMr11rDVuROmYCC+aGLf9VyGeI7
         fr+cASEdnU7/5ociUqp4QA2wXpMQGh4NUqVPm0tpQKw1dVsb7lnBL7WvED4XdoQeAkeB
         QVjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=q3j3sOkdAumvhqowj1Jx7olumqAhdh2iLmN9hHNJx7E=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=k9ZMbfPdk82jV/nQndlJMtk3/MneXnrtnxJ4U+NFRUmueMzalGABcHFNa4BE0unRoG
         dDaBEeE+f4ZWJq/5MByndeLh3rwGqtEU7rNF2lVh2cIENbg5p4Z3UAu5XAVDvuhnd5VF
         ZkxxmCTbrlsgHb2S4G4+5HUR9ri64wkGTrCTGsDS1TBO8TtwULLuyk/NnMZJj4RrsmZR
         icB5zGu5OBPfib3rwQzlECG5Iik5E7xaQ4ymkIAGTrqUPgo+UykUmQHLDG0kSt1xISmw
         8ik9Vy3zjJexCY0V5VGpNbXOkb3s2zRAwyAKyqZ+JgH6i1BBFSPQDhg0I8/ycF6YKCNi
         Tiqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440709; x=1798045509; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q3j3sOkdAumvhqowj1Jx7olumqAhdh2iLmN9hHNJx7E=;
        b=E2KnfpxFb843Dgx6CJuS7Dlbos2gsuBWQzWrD87S5aaBTPhwoiQUGOmTrSzOmNKJrb
         XgolByMMYYY8ky9V7rQaF4ZCWGMxWl/UNwNUg+9FMu6rbOGgxPtXPJMyU20ovuOIXkcU
         pC27V2+Z1K2w5pQu4AMVmf3GKGU9tq1dYjoY1S+urz1iQ1icGGLDhLDGulVGS3cDcEYj
         Ipr0jreh6/ILncyBxM8BpDZRQncVY+YdqZPWOcW72oCZ7BEEYm50PklrDOoRl3Z/DpYG
         f6tKjQiXI8UUvdbu4esg4xTemKMPc2WXLv0ZeQNcoXeTeM0K5EylK1ZPGaMj0ZoNOzUk
         xbgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440709; x=1798045509;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3j3sOkdAumvhqowj1Jx7olumqAhdh2iLmN9hHNJx7E=;
        b=s3XW9STLieJyO23jQYWVNvQzh8Al7+fYF7vL9leAxEtq0RAelleOjpNUJKgh6mhD2q
         HFcvUmqU8oSXVugUPq7BaucKdXK8FGkbqPVBtF7M4Z+gHkf7wrvmIy3dj9d1XMjQeGiu
         Wkm5N28CLQBBeTwajkwmzyr1T8YRjqDg+OoutWHH/iPRKRavBy1qMGF+DkuwWy+2HG8T
         Y+qPAtNBt3dYJyKxzkG3kcYyga2hSLHiKWhbktdnIa344sDQEupQovDLd1Ryy27NHIpq
         fdnkUhxFIYIyV7qNmnwrEClW4xURJUhYmsFSdRZsTN56sWWVIDAq0Mm0eXI47arZSb3k
         NmWA==
X-Gm-Message-State: AB4q+uFFZXQNwhAHXflyWI46s6e93mKOGMiqvlAUP0N723B0UBAR/8aE
	ug0TUdaHQ21xcfXrXBp+huag4WxgWNbV/p2WwqlUJMJpd9UwgNX+wdEi5hzsmIFfIaFUUaNlyhm
	uHKAlx4gbkMCKQMo7LcTZudOXuZ/F8kcI1YfqGzE=
X-Gm-Gg: AZFdTZcPzoPwNOQIKZHl/KW4rXNFh1HpmpZgfPqb3aRYCDq3kPbU7eaGxZGqG1KVu73
	yp8i5/Gn+ikf/rTKsz12Gy06wNP5e4k2MXMI/3MIQfinOprr10q4pwy6nJNY5M7raeDoT/CVE+U
	fTmonhi2Ak/zCM7IhEP/qygq4na6LEZIMWdyv4jnwShAKzAGylEt/qXOJ7AyzMFRKEaaBtSFXEb
	R9xTerEQVoYB0MZt0qAkST0NCYLeH7EjR/rUi4kMGkwhYMoiQHMIOL9E+LCRqwk2PLv2YxrJdI6
	Ck9GsM2Enn3ISJx8uNsf8W/8uIaWiocTdlDUerBgF6YQJLSRiQFF0FeZ5W0ee6fczV1ottfWKN0
	aC37lh29qn0DyEk767HYl4nNiSC+S/lyypLu9cCfmtrFUiHNamXNm8TuxDlCrzEY4+c3reTZESP
	kZ/B5FE9daaR5FIVc32j6r3BB5piHwL6enRDHgeOsw122rUlalJkPT/A1VOyu03Cp6MfvqF+NcQ
	MbkneWs
X-Received: by 2002:a05:690c:4f08:b0:8b4:b5e4:e76d with SMTP id
 00721157ae682-8b7bf2270b5mr8101917b3.59.1797440709103; Wed, 16 Dec 2026
 09:05:09 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224940.306300-1-jjanasek@redhat.com> <20261215224940.306300-6-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-6-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:04:58 -0500
X-Gm-Features: Aa3M54orjf1AJTpsa03FizWCYV-xXzwis2mho0JoqiXbAb6CBldPkHofvvM7FbM
Message-ID: <CAEjxPJ7bR6gKY5_2_7h9CFNX+M1AxXWzOKqmFfHOi4zvR3+_nQ@mail.gmail.com>
Subject: Re: [PATCH userspace v3 5/5] libsepol: return users without an MLS
 level instead of crashing
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:49=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> From: jan janasek <jjanasek@redhat.com>
>
> user_to_record(), which sepol_user_query(), sepol_user_iterate() and
> sepol_user_query_by_value() use, formats a user's expanded default
> level and range. In a module every user, and in a base a user that the
> policy only requires without declaring it, has no expanded level: its
> sensitivity is 0. mls_to_string() then indexed the sensitivity name
> array with -1, so for example sepol_user_iterate() crashed on an MLS
> base policy with
>     optional { require { user wanted_u; ... } ... }
> and also after writing that policy and reading it back.
>
> Return such a user without MLS fields, as there is nothing to report.

The fix works for me, but "nothing to report" is only right for a user
that is required and not declared. A user declared in a module does have
a level and range, in semantic form; only the expanded form is missing.

The caller cannot tell the two apart, and it cannot pass the returned
record back to sepol_user_modify(), which fails with "no MLS default
level was defined". Also, a user added to a module with
sepol_user_modify() is returned with its level at first, but without it
once the module has been written and read back.

Not crashing is clearly better, so I am fine with the behavior, but
please say in the description that the level is not available in this
case, rather than that there is none.

> diff --git a/libsepol/src/mls.h b/libsepol/src/mls.h
> index f529701b..d5c13f86 100644
> --- a/libsepol/src/mls.h
> +++ b/libsepol/src/mls.h
> @@ -31,6 +31,15 @@
>  extern int mls_from_string(sepol_handle_t *handle, const policydb_t *pol=
icydb,
>                            const char *str, context_struct_t *mls);
>
> +/*
> + * True if both levels of the context name a sensitivity and categories =
that
> + * the policydb defines and has a name index for. Callers that format a
> + * context with mls_compute_context_len()/mls_sid_to_context() must chec=
k this
> + * first on an MLS policydb: those index the name arrays unchecked.
> + */
> +extern int mls_context_in_policy(const policydb_t *policydb,
> +                                const context_struct_t *context);
> +

Nothing outside mls.c calls this, so it can be static until something
does. The comment is also not accurate: context_to_string() calls both
functions without this check.

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index 544353f0..9b055f51 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -43,8 +43,14 @@ static int user_to_record(sepol_handle_t *handle, cons=
t policydb_t *policydb,
>                         goto err;
>         }
>
> -       /* Extract MLS info */
> -       if (policydb->mls) {
> +       /*
> +        * Extract MLS info. A base or module policy can hold a user with=
out
> +        * an expanded level: in a module every user, and in a base a use=
r
> +        * that the policy only requires, not declares. Such a user is
> +        * returned without MLS fields.
> +        */
> +       if (policydb->mls && !(policydb->policy_type !=3D POLICY_KERN &&
> +                              usrdatum->exp_dfltlevel.sens =3D=3D 0)) {

The same applies to this comment: please say that the level of a user
declared in a module is omitted because it is only available in semantic
form. A note in users.h that the MLS fields can be missing for a base or
module policy would help callers too.

Patches 1 and 2 are now merged, with a trivial conflict in
libsepol/tests/libsepol-tests.c resolved in patch 1. Please rebase on
main and resend only patches 3-5.
