Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440157;
	b=yt6zgsa+MukGKGMtnuq36EMuWcEi7B24poJVoWqfFLtx97DB0MMI5mXBj8fVBvoInbY4
	 LKkhVeBsVfr0TYmfWnDj9vMvDE9eivNNmxc6FCqrxQ5Jny31D4cMOxGYJ2f5oeidoELkk
	 Jzey98P2iVary8eRqU3S9cheuGZV8ZSf01Dcs1TFTiM8NSiwlXtMQBmgltwyzQVL4aBCD
	 sgj7NelthCvjmF+GIWcQ/v4hI/l2BFxtMkzs53w1bzXHTrCVE9fDfcE6vtb28ZTtLw2jy
	 qW50wIqH2i9JavW7LsYMBR8QSz7YvxrUO3/okBXiBLMvvGNgJq1ELsm1wCa3RMgEhyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=g4EmhNaOxH2x3ENkGw6hBxnUcJEdL5wuMg2b7MC/kxg=;
	b=TRA+WYWl0Yo/s+2IZ/oCaYfOiSILOCeD+qswRtiAqpkkKjR79uXuAee144oV1pjv5B6K
	 5hJlVur9arHLAJUL3aR4e+eyVZBXCkkeMkhRWDpfIy8kWwBXqSj3RajzuVRuRaBMwXbmp
	 bWVnN31qgfd/M2RPjvVFMrwZ4UN/OUogkZNgSAMrPPb5PGkQOFkCHdYesZsLmwMf0qP5c
	 KskEd96dqTlTWEUwHjYkJ3VRzei1lyLmwYxHSgnBi4MxukttaxGO2J4H/x7yYfTH/ABBI
	 bNA/rNjzXwvI57Lv+mELYG6MOfFQZ8ju6MQpUyL7yx62lE0+32OKThuX5/LRIBbRt+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlBT25DZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79639606A680
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79639606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BlBT25DZ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7a47e4595so3352357b3.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:55:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440156; cv=none;
        d=google.com; s=arc-20260327;
        b=Cq8Z5bAkXPDDRao84o9zPz+yrQ4560h8SyYOUGBDgTwMmvuH/18cDsK2YgpGIAUlqD
         bsIi6vVxCuIpG4WQlk2t9FyaV8sh0iDTK1/J7LRR8cTrVdfDmcopJiRZ1rM1puPbD/cJ
         csejr2oN3pBn3zudNX1g6NTJEU2LW4+KhdlXtdCtmZv8FU6p8Jdd/8apxkgwrycjeUok
         WZ/GOl36Qkw4ZqA4t3HKBjj8zL6KHWOMLZ3peFJXIYaAVhANzlOSzDFhhLZgzAFBtRxq
         jOJG3PKrw/uiWTDTctiyFLt1umBaMQzw7rz/5Fz1HPDhbXkCYCM+zvWN6yBrd2DigwOv
         dNdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g4EmhNaOxH2x3ENkGw6hBxnUcJEdL5wuMg2b7MC/kxg=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=KY1iLw+M4TNAsPMxSFAyodEArHr5HeSwtNunFjNUea9bG8XoyclaKb0jFniLAOUzGd
         MW84ouSRYAPBOyBEyii5quybT1EIW/kzNCHsFbztJzEy3p2tH9LfPSrYEWij6ovhJeZ0
         /0pZu8X8m6RJRfOXy4V4EGviX5ok1qvcMJZKp8eb5Ah8At61+XAPjYBmVjmM1xlzUDXQ
         nvAwQZKpv4crhW48+y/JUKhucY4hI8BUfEKPds4ycvRfkGuz8Da0fPsTXMaUboCdAxYH
         rRIMcrC1/kdNeLzIkyUfvSDkzkaiUFlZILiOWasTbcvebgV6vaugNjFN4SXm+K5xHBJn
         Z2ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440156; x=1798044956; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g4EmhNaOxH2x3ENkGw6hBxnUcJEdL5wuMg2b7MC/kxg=;
        b=BlBT25DZlKZNyrhyFGNBc4V3OQL2AjtpLjmQOlJS8Qjhe1VOgkCvrOsX5zYjeLfNBq
         b/B0ijHYt+x2PAQKHGuvv0pxCAdmVt1SVafGFV39GfH0DxQfln4wQajBF33tVApZKzCu
         eTMUllFKF6PNdKbybQcPE2yKYEb+mP9vciOiB5WQN6F7LrpwhFrMf5WPBbJhn9M2BrZ+
         XBG3ESY4r6pTa/REi8KPAZFE4s6FuTh6h4VU60Owy8qTYBYIFNuvZM0ywwQplN+pOkss
         xi+VuZheH7+CmHBHwsXH7MViH2TonEMUT/TGuDp+T+cxkKgazeCan6eqwoqH9xuLkFm8
         jLqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440156; x=1798044956;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4EmhNaOxH2x3ENkGw6hBxnUcJEdL5wuMg2b7MC/kxg=;
        b=AFs6VP9Zgz/BWLSZhmLLX7IIcHOwy4oPqMhuzkTstLU3y4JgVYmQ5bNq4HB4x5JUBq
         3zj+x8vYFeWYfpyQmCjMya3HbaKjgGyiY2fFrH7GUkWOoj6AVU7szRNYTlEVYxZTD55I
         8ldfL5d4JbgSrVNDvuMGQLNYKLvVq80ACCwfAipkNrpQ2FTcZQBq+MQI90K/Y9EFJ86W
         arB4KdvORgomjbRLY2fdw3opxCdnm2tfm7CtxZfT7dO2ox91SmwX8mKN9i6UY6/QFG0n
         7+tCV6E6SpW3KiRZ1DYxM9/eOl1J9eOwbaVaxdqXv2yhUYFaTOx0ASL7AxE4bUdw0hbz
         JGYA==
X-Gm-Message-State: AB4q+uFwkYFPionrPZ8wvbU5UWluNOf8k1j4yThpFnrGPfaxh3YVlag1
	maLd74qzDba+Y/16sjBcvXBIrnQPHGjr6dN+36938bh+u+bsIMzxVh00bNGFbnlRipvjQuoM61d
	nEoJOLnpebzXW5xqrZVKbO78A/VtIM78=
X-Gm-Gg: AZFdTZeAN44EniFe/x/2tKdCtKxyg69GLATK8hJBcdr/vCafNhF+AuO82YHzkGtumUU
	6Rvt040gfPx/U3xW+Kd+HMuos5Ww4jaB4XvZba07DuTe9xG/V7/ngLjSSr40Px0p+qf9Ck31anx
	JtQq8Z06Uy/g1L7uTa/99ljnP/d/bbbPWHFZYJVtYKnlhzQIJfXcjjNCGiTRv8YRNVzKC+3BS21
	8V004oR/Ki9MIDQoikdPhhCxsNYKGHt0YlB07NRY5NGIE1X7Bab1MOEhbzZB/f+Xmm+veloJCv/
	obLsK8pWwbYRSHolrCD6lcqbVUODiqu6aVfrWTgDb7TN6Ab6jM/U25DgxsPBK5OrxApWrRcO2cG
	Xqc/ShXPRiT9ZfYTOTUupVcSmV7Yin4sj5vDVwA3ihpbN9WuLn2sDHq0kO5QZRTBOFV9W06dFVD
	l4lcVYaZX6ESsPvB8i0LycVOjYrTyHuT59Ctu1KsQ7CNrZV9K9oC3iZywhYJQ9G/jnZHRywVWMw
	IXg/ygr
X-Received: by 2002:a05:690c:c61a:b0:8b0:a30a:7f31 with SMTP id
 00721157ae682-8b7ce76c3eamr1920357b3.29.1797440156136; Wed, 16 Dec 2026
 08:55:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224940.306300-1-jjanasek@redhat.com> <20261215224940.306300-5-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-5-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 11:55:45 -0500
X-Gm-Features: Aa3M54of3STJr5oFi14ESrjJZ923TFl4blI6qayCSA3yobn3IyXMfVOBPxmCXIg
Message-ID: <CAEjxPJ7H1ebqBfuG0bjdiyXYFQdu-7z_TFWkG4FM6D0opcz2jA@mail.gmail.com>
Subject: Re: [PATCH userspace v3 4/5] libsepol: declare users added by
 sepol_user_modify() in module scope
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:49=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> From: jan janasek <jjanasek@redhat.com>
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
> as global->branch_list. Set the declared bit and insert the scope entry
> before storing the user, and undo both if a later step fails, so that a
> failed call leaves no trace of the user. A kernel policydb, which is
> what libsemanage passes in, has no use for either and is not changed.
>
> On an MLS base or module policydb, a declared user also needs its level
> and range in semantic form, which validation, expand and the CIL writer
> read. Fill it in, for new and updated users, alongside the expanded
> form that was already set.

This works on a base policy, but on a module it can still grant
categories that were not requested, so it needs another version.

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index cfad5b09..544353f0 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -253,6 +281,15 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
policydb_t *p,
>                 }
>         }
>
> +       /*
> +        * A base or module policy keeps a user's level and range in sema=
ntic
> +        * form, which is what validation, expand and the CIL writer read=
.
> +        */
> +       if (have_mls && policydb->policy_type !=3D POLICY_KERN &&
> +           (mls_level_to_semantic(&new_dfltlevel, &new_sem_dfltlevel) ||
> +            mls_range_to_semantic(&new_range, &new_sem_range)))
> +               goto omem;
> +

A module numbers only the categories that it requires. If it requires
just c63 and c128, they get the values 1 and 2, so they look adjacent in
the bitmap and become a single semantic range. Linking then maps only
the two endpoints to the base values.

With such a module, adding a user with s0-s0:c63,c128 and then linking
and expanding gives the user c63.c128, i.e. 66 categories instead of 2.
The module's CIL has the same range:

  (userrange apiu ((s0 ) (s0 (range c63 c128))))

A user statement in the same module with the same range is correct.

If the module requires c128 before c63, the range comes out reversed and
the module no longer links:

  libsepol.mls_semantic_level_expand: Category range "c128.c63" is not vali=
d

Never merging adjacent values in a module would not fix this, because a
requested c63.c128 would then lose the categories in between. The bitmap
is the same for both requests, so it cannot be the source of the
semantic form. policydb_user_cache() does not expand the MLS fields of
users in a module for a related reason: the module does not have all of
the MLS information.

So please either build the semantic level and range directly from the
level and range strings, or return an error for a POLICY_MOD policydb
with MLS enabled. The latter is fine with me if you have no need for it.
Either way, please add a test with a module that requires only c63 and
c128; test_user_modify_category_gap() uses only a base policy, so it
does not catch this.

One existing limitation, which does not need to be fixed here: for a user
declared inside an optional block, only the global datum is updated. If
the new range differs from the one in the optional, expand_module()
fails. Before this patch it failed even with the same range.
