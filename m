Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446747;
	b=OhJPOZH//TsFaubOlm3gGyCJ8Z2ihAl0bfjaCHejK0t8TC7JLFSCJX/DF15Un94xn+lU
	 7giENh1hY/sz/It/dgRN4UIQPtcBIHk0NwwR7Y8u5/AaBiV1smSasGyJk7tlD5unp1xCq
	 2ivhWHaPn/YYATn1oIVD81tM2sq7m8QD/zvGlc7WesI9VxHtWmW+HUYwhqCVQ9/tRc4vj
	 26MFyaES7+B7ZJYpLN6v8bfxGiUiqyrZz197QQfVYNkQYHPJlvWvGAkfGFi9VkR1INgIz
	 rHETrvAj6xJ7lJPHzbB8XVEmIEfumws5roO4lUkEIMKFT7ZMIBWj0MutwUYvOUI5L9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=es/cr1Is6lnksJ8K2BJndEZQMo7/3fp5BkcOC2/f82o=;
	b=NHGuH/6lNgLFH4Ob8aV1YS+tAVJFdVO4gyA2NtGxFV066iKLGu4ICh4ud84gWriHlp99
	 DUpTvgCSvbZkANaIBcqU0gTs7pC70IMW2tqcV723bosENqalg2eYq7H3m87WCTqrS4x1b
	 JG0mDJk2gSYd6NrKt05+ykvOBpw1j/V8GiJxIBcVoo46EggDIVhH61UCMixLjB2+YbGfI
	 e7MowcxGa0WO9DbSMKdTZvElSQjBgmKORcBYJ95tSvKOWqovremzb/Z3uH6LceLVaMBTf
	 fl413W6AxaumdE95Wk/h6+0kdkb5gf1F9M1dT1Tkh6IvslQ6OCTYqzogkcu1lPMb7+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0uKmoLc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E618606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E618606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q0uKmoLc
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so20700727b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 10:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446746; cv=none;
        d=google.com; s=arc-20260327;
        b=EikGHFjCB5mcv3JGl8c/Su9HBshWKKtLEy02Ta61Malc4JxqZ6pVDUlplklTKCcQRu
         iMgM7DOYXF5zSDnmPLxJrJWeO70vjyPMF+27pUziJoZ/roV6x5ub/XjHKOCvqK4B4rDj
         AnZ20ICQ06oMUDSV/5vkMdAYGsoRCPSYGS2ne6Jf3yBz6RhgDp40eTz5a28aUYfSSuEM
         Dbd+5ZA+wRgad4sbE4Y7iWNHSVuM7QUW+Hwx3gPmF0QjAqn3IEXtjAcvVbI4OQjZYS7j
         IW7m1vPUQI5E+ZF9msCF8h63c4QXJeP2fJEa+L6ZbcI9AQfufiWeB0aA6R+iuujblFXk
         VjVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=es/cr1Is6lnksJ8K2BJndEZQMo7/3fp5BkcOC2/f82o=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=afHGsGVojWXdFc15oZzclEbG+S58LFKIr5ZT/0nO1EHgolTMU4NLsdjlxTRxAcrnn2
         ruf7fCnk22VN/i99j7fh9wY+JbUKmu9Ja0Xop4gQUjQUu4Fv7cXttxy8CEGHqSlzS9SY
         s7SX7+xwj9adAnMnYfeDwoR8Dz52ebLxTQ7Ny0jENU1+6xkeFFtSyKUCY8HffvjAMt9p
         sd4+VJqatvF9O5VFus0YQM1e6YTaOKASDoogMwSr6VG6ad4+gLLekMXdPtmDHNeqO7Fs
         CheNc4236jq6r4H8FT27htwsrfvGv9EExqldVn7o716KwdZURe0CGUM4kEpKojnOckL7
         SCbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446746; x=1798051546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=es/cr1Is6lnksJ8K2BJndEZQMo7/3fp5BkcOC2/f82o=;
        b=Q0uKmoLcJYkZzBMNSRHp+B+HhAk8lfAqLFdvAEKtkFYpY5PFz6BgCTKIR4pEMF4lZe
         Io8bQAtZdMGNKLFMvSDC6Ul5SWaGgEZlIHrgJ33p27t2W8pWxQACLa8oxhXL8RcfA+Wd
         yQIv3KavpExxVXdZrKGF/BTazqrE+tq296HV+fV+dDijxAZ4/A+MiDMH90fBMsKuiy3e
         6f0yIrNymG1TGlpTug9H13Ia7jvsWtzTMo6Znjtp4RQlkIZcFAQM26ENsOmL87Usdc1m
         YIMHXhjHSukkxOenvYHxR6Dgnc7MTXKv52jt5q/1X4ge1qfnDgOoG3jq53V8p+zAbFRG
         YwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446746; x=1798051546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=es/cr1Is6lnksJ8K2BJndEZQMo7/3fp5BkcOC2/f82o=;
        b=oFT+99925ABa1zIDonvuAy2CrIcZyxWfRZiQdSIZm5HSn5/B0dsZKB+GUN8fkUdWjq
         ucUKKePjVJTzppBcIwZhRfH0oS/VVEtNejFPUuqBVkrEFWlY0l0iE06bWtMupQyl0dof
         mNEyoUFAQnU2JIznhQpqEp3t+ES7OMhImlg+uWlJx1HHeV5sfDrPppZThTMVScqcvl+o
         j5WFa6VBQdeAEWIl8X1wHO981VWFH1sZRSmaYpPtE2vzq9Dmf/+nyEZuYAwuWECO+csS
         ehd+kGCSBPmC8rkQChjjya9QOT2WaVfUTeZ0pqwJtfahZnGsxs6RER18UZlo/mOvjqB9
         f9Fw==
X-Gm-Message-State: AB4q+uFbHuk34fAagSNGablaCaL/7f+kFZn/Yi490Z6EpOkIoOmHYJwc
	E2qy4/JyIEQk3Zp9eE/ve1bfKuAqwLX2zByECwppkTxtWQtzOqYRsK/2J3cYaQSgMzsfdSfzKca
	DYBnxQQpCuU21Fhi9Xtjyd93RVj+OB30=
X-Gm-Gg: AZFdTZdG/zHD0JIdkaRorlpmUMIJ15ef+7kkTb1Flcw2aqyNsvv0mGCmwsI/CwKyFPs
	M8I742PcMDJuoWmzzmFHq5E5B46R1E4bZCtIVa/qFsubZ6VaX2N4CHTZgU2IijcBmGTM0TRML2T
	fJhw4Xzo+31qqDVvlb9uuz4WT5JWoKJGrFdBdROfsCHfGtnGuxZTmYRILsFnbQcAaOm6NkRMhUG
	zbCdyKcHfgKBipnYN1BwxZWjs5Rhi07jQm3lJmOQPjiH1RZPr3UGnlhKwabf5XOSGJTcwV88KDr
	SAegEgMDf3hGUEaPmv1WLW7+yP6TJ5LHA92xtd71EoqL9I4I6gymxRDz0GG2OztdwnQoP2MM/uO
	QWl8U8DxIlCD57r1nHKVwcwiyGQ66nxvfmLkP0C4ZpRiSJeJDIU9kLX+JyntqjxPzExJ0EOrcel
	SV/pN/uC3n+FEtypCNswkI/umk9wgzWujjAVpI1DzLBVNR8DD1yaM2afGC9CINUIRgoTzXHAw7a
	1wytHsQzQ==
X-Received: by 2002:a05:690c:e1dc:20b0:8b4:d6de:975a with SMTP id
 00721157ae682-8b7bb22c7famr11706787b3.17.1797446746362; Wed, 16 Dec 2026
 10:45:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-6-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-6-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 13:45:34 -0500
X-Gm-Features: Aa3M54pJejcD4jIcPLsSSLGczpPXfdC1PuOtaslXFL_I9TDfnfl1AzUk5en1pzk
Message-ID: <CAEjxPJ5b3iQ=dg48ERdGCdR3zunM27PDJ3Wt1bCtuUcV_mo06g@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 05/17] libsepol: add public user iterator
 and accessors
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_user_iter for iterating users, sepol_user_count(), and
> sepol_user_value_to_name()/sepol_user_query_by_value() for resolving a
> 1-based user value.
>
> Add six accessors for a user's MLS level and range, keyed by user
> value because the sensitivity and category data lives on the policydb
> rather than on the user record:
>
>   sepol_user_get_dflt_level_sens()   sepol_user_get_dflt_level_cat()
>   sepol_user_get_range_low_sens()    sepol_user_get_range_low_cat()
>   sepol_user_get_range_high_sens()   sepol_user_get_range_high_cat()
>
> The _cat() ones hand back a sepol_cat_set_iter. A sensitivity getter
> returns 0 both for an invalid user value and for a real user in a
> non-MLS policydb; the two are not distinguishable from the return
> value alone, which the header now says.

The header does not say it; see below.

> diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/user=
s.h
> index 1582f104..a51b086a 100644
> --- a/libsepol/include/sepol/users.h
> +++ b/libsepol/include/sepol/users.h
> @@ -33,11 +38,29 @@ extern int sepol_user_exists(sepol_handle_t *handle,
>                              const sepol_policydb_t *policydb,
>                              const sepol_user_key_t *key, int *response);
>
> -/* Query a user - returns the user or NULL if not found */
> +/* Query a user - returns the user or NULL if not found.

On a base or module policy, roles that an optional block gives to an
existing user are missing from the record: with "user USER1 roles
{ ROLE2 };" in an optional block, the base policy reports only ROLE1, the
kernel policy ROLE1 and ROLE2. sepol_user_query() already did this before
the series, so I am only asking for it to be documented, together with
the same limitation for types and roles (see my replies to patches 03
and 09).

> +extern uint32_t sepol_user_get_dflt_level_sens(const sepol_policydb_t *p=
,
> +                                              uint32_t user_value);
> +
<snip>
> +extern uint32_t sepol_user_get_range_low_sens(const sepol_policydb_t *p,
> +                                             uint32_t user_value);
> +
> +extern uint32_t sepol_user_get_range_high_sens(const sepol_policydb_t *p=
,
> +                                              uint32_t user_value);
> +

These three have no comment. Please add the note that the description
mentions. It should also cover users in a module: they have no expanded
level, so the getters return 0 for them too, even for a user declared
with a level and range in an MLS module.
