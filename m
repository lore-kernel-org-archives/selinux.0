Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797445696;
	b=YYxqOi+7yQwoim7rVGUxImfLzni9Fq/gq2Xz0fn3WJUCc0AsH0A3+7iYkqDA3Jhv2rSI
	 HZh86RviV6NO721LN8rXawrEA7Pi6+OVm3lly3qA+I5Aa98TDcgf5gvCZAN0ggLvQUjFY
	 UbnuSfXlvtHZjz+24dLgAq/G/jAe9R8SePuAOYeepxVjEsnAMNGE52S0yJ3FW/sw/pmE8
	 H8909zxGxizXiU/9WZMY0kLFgVzGOH4rpIq6Mea/Qj7qhaRPBVjD9MF0ut/37F8n/CyzL
	 onq+tiCJ5d+tIY6ju/UVMnFRnQ9Izz6s+rvWTfSbtfDUitrcAcHTNYwoFKiMTGHJwtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TofwkP/O9d9JF8hv/nGwfrHj/d6XjqO8c01NuWQ89pg=;
	b=Ih3NGUehrQBVhAD2NaJJKTA8O1rRTZiPfMGNPUximQFVpFpqdVE/Vz+OEjclodvRlK9n
	 qTSZn6aUiGTbhM5UZN1OKKyuFS35ST8G+HyF6x3fEkYPu9LCLdesTyln3owfkGgozV4oN
	 NgLqkm4m7K+rjAs0SXHKx1FswjQtr88QX7kmHiHkeg9MUXYQo633xOqGbgfiV42s6dk2I
	 9OA5/5BznPmo50XBdXBxybBvVuwHWDOOfLIrMbMbRn7s1D5+ds5QjrPQsUcQFMgtg1BzG
	 N5SWmgb4d25NaZv8obQTKzZEWpRlkEswJQjPcR0If5TUJSyneUPuCOKsTMIsJpC/tGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hWOhwMl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E377606A32D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:28:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E377606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWOhwMl/
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5981c4834so24638357b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 10:28:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797445695; cv=none;
        d=google.com; s=arc-20260327;
        b=rhyc4rKeWpvJK2Glj0PvOsl0kOb95dUKd1qwgA1JvhnAdOXW08Kxeaw7njPDrVLeD0
         s4hTlrdCAPuHPgU3IMk2uYpnosXLAPRZGpydyrRR89eQpJgBhiMEZO32kgYUyZa2qi3x
         xUrBUD42cDlBWEMWH24sDvGuiO8Ss9109wo1FjzbJOWTy9Hu6z1PRSQAhDBBCR7j7X6y
         NV75/qmzAuae+MK6g8PrnDXYU6rmJgtVJkipIEX49yx91sLN64tQqmmE04zByf/UJvst
         TyLrMn37BPzraxvEwfkwiNcreCZacjHib8wdsKjHB1/NdJcThw9TA/AebUvyxk60KLPQ
         UmjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TofwkP/O9d9JF8hv/nGwfrHj/d6XjqO8c01NuWQ89pg=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=aBMgD3cTfD+XUTrMyPEpGr7+i697yWwUWHARo5a8gdvQV8M6YOP1YYZ2QoCow4naU9
         H7br4STJkbRiqKV9OclbLusamycdB8jb3ZMnTvBwXWlz4vMuoK5RY2q7yYQFUbqqEBCx
         3w7KCbS+gS5tjvO4XlJZYJEdwCVwG+U28tBDQogKXIEP90Zz1qGtXh9CJ+x+oRmER7Gf
         ethHm6gv1lOIe/uz5GdMbHq7nwwzYV8lBCGC1ixv643U3guQWcotN2CV+ZQuzeX6awrl
         NBDRAY9jL+O6Qg0w8CvujZzQGE0509iYd3VjMQIUaYGpJUm1x0p/+dP1S1MAjbjB6/MN
         vW0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445695; x=1798050495; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TofwkP/O9d9JF8hv/nGwfrHj/d6XjqO8c01NuWQ89pg=;
        b=hWOhwMl/Ej024Q0/ELpyPo8T2Pjqug/lv/RGbVSPXmg3baZE4lwMM72wVdKaC1wMXW
         H+zt/62BDqIdNYgBIbbT0WMLp5go8R7X0FQdPLKiyQDXBrPhga/+9lLUbZPBC11VDJN+
         1xCyx6H8HxNYHEtSRGSUjWohyFtaWm8Jgv5WScjrds/wXI7AuuyuymG6qBxgiSLOEKeB
         vZzpDYXZ/+Xt5hGHDnAS1g+7YNC7jzzfFN7QddO75TicB2nTQW3WnUzMv95+TmEsuOoW
         +5gA8ej3WEi9JbNpbLdtw2akPtC0S3eHEu3VbK6oSzlVvgaERM3VyHfmzJH6+gLn6pID
         zSoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445695; x=1798050495;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TofwkP/O9d9JF8hv/nGwfrHj/d6XjqO8c01NuWQ89pg=;
        b=m8LPhFi9lEB8d45yZ+LJJeZiYratJDVbf6f0Pe9xC2ycKeLJxumgNkxZIanXY755Ho
         CNEguZyUraIdfLHDsjjVs5FlC4VTmHW3dsfLOI0CuOh0Ne6U6jX19cgwzyg6WmtJPicm
         KnbeiTGDxt8VwiGgo9q+TSaBjS3zFg+9GgkYAeEFqqX07JdHaSa2h7fh3UJySD6z94uZ
         T84iIxLzoq9kv7IODSJ2ENAm7rsoPE/3KtrD8u5VaBg+AHdfFj7nlFpVsHkihTKcCcnh
         Tos95oSubUBmO3L4TCCc+EehItHdfpWTRmdkfsmWB3nkSN5JcUawqiNhWa57GQzFWwT3
         U5cQ==
X-Gm-Message-State: AB4q+uHj6J8eL04SeSyq8ha0uQgUqR2ig7eCrsjhzLDUYZV9Cl2ffxvZ
	acH0qT1mTgzKokErQGIkZeYV5nNyVA6XOfsfk0NwW60Kj4rfFnSxQCgAM1fVkzpM159F+Kh8q94
	5gICP6vvFWQt/ZFmskn4MXBb4/lZ1UClCXe/xOnc=
X-Gm-Gg: AZFdTZdtermVSYBES5oRXq8viFdl2ZqVwA9g8UoztZzom6tWPXpV5iucvBEwZ2DRcBo
	qt4GsDBA6e3iWRyMe+HMG6govYdJYe9RgiO11SZiIt1Q5QySGXzm9KfBWKBqWPrfcOFsZzY9FGG
	/YA4XCxzSzUdP7quY8KnZ2PLpJdzvsLRODC3EYqpJiVvfGsqxrrIomDBdBNBMuMXZvyCskEHScr
	dDq+Ri7vTYa90Yg2UxMmgifAb2Gdp5eyhYU1rUAG4VqPHh3FHWs5eX/awp02EYUSEtrUCocFc+K
	8cuk0rrmKPwZjmmweT6BAHOdd7p6qY+BwWqsJtjMhl6uLmXsn0IvG/u8MhHh/kDlC4Mxr2/Njrd
	cqB4b4X0P7dne8RJEVXR5BQG3mybPFQ4L6WnL3xLgNvq48UyDrGeh77Fu64CRpug+wYDhx5AoMT
	9CChI3zFBqUbQ50OO+I6FODCHzYDuHoOmskShpuRjwv1r0B8jYaQZNXmqWyaU7QA1sP68L7oEgO
	LHVfaGI
X-Received: by 2002:a05:690c:6893:b0:8b3:2eb4:1429 with SMTP id
 00721157ae682-8b7bf2a8449mr14052557b3.65.1797445695060; Wed, 16 Dec 2026
 10:28:15 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-2-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-2-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 13:28:04 -0500
X-Gm-Features: Aa3M54ovtXEM_05suSV25aQdZfXRAo-j2UzVqpkerSW8fO6BatdeOFCwpxtDbxM
Message-ID: <CAEjxPJ6tFktAMDbVhJmF_GRoRu_DsbgtPe7Wu5k+zox5i23FPw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 01/17] libsepol: add internal hashtab
 iterator and string list helpers
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:05=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> The public introspection API added in the commits that follow needs a
> few pieces of shared plumbing. Add them up front, in one place, so the
> later commits contain API surface and little else:
>
>   - hashtab_iter_init() / hashtab_iter_next(), a generic cursor over any
>     policydb symbol table. This is the backend for the hashtab-backed
>     public iterators (classes, types, commons, categories, sensitivities,
>     filename and range transitions).
>
>   - string_list_contains() / _add() / _add_unique() / _del() / _scopy(),
>     used to accumulate and hand back the name lists that several of the
>     record getters produce. _scopy() is a shallow copy whose borrowed
>     lifetime is documented on the declaration, since public getters are
>     built on it later in the series.
>
>   - ebitmap_find_next_set_bit(), shared by the ebitmap-backed iterators.
>
>   These three are declared in a new, uninstalled src/iter_helpers.h;
>   none of them is public API and no installed header changes.
>
>   - policydb_sym_unindexed() and DEFINE_VALUE_TO_NAME() in private.h.
>     The first is the one test for "this symbol kind has no
>     reverse-lookup index yet", so that count, exists, query and iterate
>     for a kind always agree on such a policydb.
>
> One existing function is also changed, rather than only added to:
> sepol_av_to_string() dereferenced policydbp->class_val_to_struct[tclass
> - 1] before validating anything. It now rejects a NULL policydb, an
> out-of-range class and a policydb whose class index has not been built,
> and tolerates a NULL class_datum. Every in-tree
> caller already passes an in-range class from an indexed policydb, so
> this is not a fix for an observed bug; it is a precondition for the
> public sepol_policydb_av_to_string() wrapper added later in the series,
> which lets a caller supply the class value directly.
>
> Nothing else here has a caller until the commits that follow.
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/private.h b/libsepol/src/private.h
> index 111be23a..8596c2dc 100644
> --- a/libsepol/src/private.h
> +++ b/libsepol/src/private.h
> @@ -112,6 +112,70 @@ extern size_t put_entry(const void *ptr, size_t size=
, size_t n,
>                         struct policy_file *fp);
>  extern int str_read(char **strp, struct policy_file *fp, size_t len);
>
> +/*
> + * Unindexed policydbs
> + * =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> + * The reverse-lookup arrays (sym_val_to_name[] and the *_val_to_struct
> + * arrays) are built by policydb_index_classes() and
> + * policydb_index_others(), from policydb_read() and expand_module(). A
> + * policydb from sepol_policydb_create() has none of them although
> + * policydb_init() already declared object_r, sepol_user_modify() builds
> + * only the user ones, and a failed read can leave some missing. Checkin=
g
> + * a value against nprim is not enough to make indexing them safe.
> + *
> + * The public API reports a symbol kind whose arrays are missing as
> + * empty: *_count() 0, *_exists() "not present", *_iter_create() an empt=
y
> + * iterator, *_query() and *_query_by_value() NULL with success, and
> + * *_value_to_name() an error. policydb_sym_unindexed() is the one test
> + * for this; it checks every array of the kind, so all functions for one
> + * kind agree. Code that needs another kind's names (a user's roles, a
> + * role's types) checks that kind where it uses it.
> + */
> +static inline int policydb_sym_unindexed(const policydb_t *p, unsigned i=
nt sym)
> +{
> +       if (!p->symtab[sym].nprim)
> +               return 0;
> +       if (!p->sym_val_to_name[sym])
> +               return 1;
> +       switch (sym) {
> +       case SYM_CLASSES:
> +               return !p->class_val_to_struct;
> +       case SYM_ROLES:
> +               return !p->role_val_to_struct;
> +       case SYM_TYPES:
> +               return !p->type_val_to_struct;
> +       case SYM_USERS:
> +               return !p->user_val_to_struct;
> +       case SYM_BOOLS:
> +               return !p->bool_val_to_struct;
> +       default:
> +               return 0;
> +       }
> +}
> +
> +/* Generate a sepol_*_value_to_name() for symbol kind `sym`. */
> +#define DEFINE_VALUE_TO_NAME(fn, desc, sym)                             =
 \
> +       int fn(sepol_handle_t *handle, const sepol_policydb_t *p,        =
\
> +              uint32_t value, const char **name)                        =
\
> +       {                                                                =
\
> +               if (!name)                                               =
\
> +                       return STATUS_ERR;                               =
\
> +               *name =3D NULL;                                          =
  \
> +               if (!p)                                                  =
\
> +                       return STATUS_ERR;                               =
\
> +               if (value < 1 || value > p->p.symtab[sym].nprim) {       =
\
> +                       ERR(handle, "invalid " desc " value %u", value); =
\
> +                       return STATUS_ERR;                               =
\
> +               }                                                        =
\
> +               if (policydb_sym_unindexed(&p->p, sym)) {                =
\
> +                       ERR(handle,                                      =
\
> +                           "policy " desc " name index is not built");  =
\
> +                       return STATUS_ERR;                               =
\
> +               }                                                        =
\
> +               *name =3D p->p.sym_val_to_name[sym][value - 1];          =
  \
> +               return STATUS_SUCCESS;                                   =
\
> +       }

This returns success with *name =3D=3D NULL if the value is in range but no
symbol uses it. policydb_validate() accepts such gaps: I edited a kernel
policy so that it has 5 type values but uses only 4 of them. It loads,
and sepol_type_value_to_name() for value 5 returns 0 and a NULL name.
The headers only say "Returns non-zero on invalid value", so callers will
not expect that.

I did not see a compiler produce such a policy, so this takes an unusual
or crafted one, but then the caller dereferences NULL. Please return an
error if the entry is NULL. I tried that: it fixes all eight functions
and the tests still pass. sepol_class_perm_value_to_name() documents its
NULL case and is fine as is.
