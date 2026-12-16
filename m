Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439787;
	b=2drJwa+epGnry8fVx6nYXdgFGvyLjqkIKgq7XqVF7ZjJ3bXGjR+d3xlRKd9mzsqkUNgJ
	 3vl7qcZuX94i20V4eB6W0B6CyGsiESGtOiOLYUaRURXSwK5gDMgFDBuX+QiNU6qA6Zygs
	 VeGY8bWTFTF1lgUcHYLr7gQ6rcn8aSJfw9UAFGQp6ZyElH7f+fPfnMGs4KceRe9mIl/ii
	 73YNb5ZAIZWFOLQHs7yPj7VDt77mRI86ST7UCQPYETq41gTSLTW3uLzA48Jr07Sq5DRqg
	 CU6ykIXkt1zuOcfacBVC2+DGD+la/pQfEUaiQO3H4G9dZ7MAZpvue+AZINf8XkK9TEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pY82/+pziZ25P2R5T5MYz3VBWZkZqe35e2WmLi9zSLQ=;
	b=3aaRMd0dlruGc7qV8tpd/A0nAWF+RheQCqkXvr/4TtvYpBeI5OAtWL873CwTLkcEmHSc
	 NEYmG/e2e9TF2lo/n7rY0Ln34aAob7AnePws2EKB2+tgqq49AgHSAABnCslxWxWWiRvD5
	 h2w5LeS5qg//pNfjmNkz54tF0FuAepgobViQua9NMllpeqlBkBhBevRki9UqyNmdBWg5W
	 xX+ZKqONLsEUM3TSh6JwHGbEgFpE8ahcqCfX/RaVatdTY4b1jgU+p9s3IePj3lO5SdTCq
	 gdT09nEG8pCn/9s+E4LmaFz5VUhEuBWVysHGggWxwAzdLsiw9zy8NruNzS7zYOkA5pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNKWrnCJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C2E606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNKWrnCJ
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d26094beso23189597b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:49:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439786; cv=none;
        d=google.com; s=arc-20260327;
        b=NHXd2AbCPg2N/8VbPi9wnSfYvIy5yMijFEIhXAujNtcHqoStaNCFVR/8lXvs2SuDvS
         NxkXcqEMJmlAbj++hA+5vwD+ZGpQE56B15s/xTV48Bu163P3vrg+aCheWSa7iBeoK1eo
         IImDIHOzmVg7rPaKt0JATZT9oYaOoB4K6D+CNgPdzwd3J35jMPdQW3TKLD4fcw0X06Nu
         9a3Ivjb5jBuvibjHE8M59zpKATiKx9lmcaNynZh2srE4CbpB1Q8Oe1jPt1A9DY+rVC3p
         r1yFVngA6NXK6WdnHtBjHBGR9dqKyPbQedkSlENeV1Ch0ZOroTSSknlJHMxQiMoQny4i
         6dqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pY82/+pziZ25P2R5T5MYz3VBWZkZqe35e2WmLi9zSLQ=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=HI8bPfYMRCUulQgAAL0qcVrfJBOeD/ht+c4I9ITDt81QJRMxzgO3x24qINbIrt+wVp
         Ykeg4KSmd060pV2pFyvSuQVR6avQ+BAvyc9jFLA1P7MZI5po6bfBHjUvQ7BSRJG9xnrF
         swCQzVjkrAl3DrFJUNrVf3JHqIgGb/78Dxqfj2NTtd1VRohALWNdQuUz+QFlApBpS/zL
         PbhEvXPCqEvCTBt2TgsOHovMU59Yq649yOoYny5S6VsgMy27ze//ObdTiV+GpFztEFOY
         g851mLdbPxSL7o2lPj7esEfhQe/W85P2n9KUJxDWqFOeubIDlsRruiEfPb1Wpd/G2qWm
         ZmaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439786; x=1798044586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pY82/+pziZ25P2R5T5MYz3VBWZkZqe35e2WmLi9zSLQ=;
        b=zNKWrnCJgiq2lwUMUwPmOkMU+quSg9nzr5396pZNuEXgiYCOCNqGYRCnZDSmz57VMC
         wyLeta3tLWjtBOqVEGRYSHT+nX8sfiqt8ximmu0DxbdxVYCnBht1rqGUMugeJGQh/eeX
         h14MY9zEbD45Kxs6xdOZ2nzPQhceCSqDiyeY2KQ0ElkTWUrCAHBl2EWnI+WYlRGVg2Pm
         j50apZzToItY3hqyUo+amoTe34NSSIzNZztrXk25voNp9Nl2ivxc76ATuazHWlLS3C1d
         GVmtKCTusILN6VSEJw7jO/j3wp4rCiw+mhaC9sP+jTgeg+6fWPbbQ7aaA3GZuAxFksiy
         cglw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439786; x=1798044586;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pY82/+pziZ25P2R5T5MYz3VBWZkZqe35e2WmLi9zSLQ=;
        b=xkaJ7zqPx15I5jjgjPdDebcXUUhV3NgdJS/9/5/edxsFgN3anSOqXiZv5kNOYg60O5
         7ilDyfJvsJGLEMfjsB/7idS+0/YyaGRnKqs7DVo0HFOR1ka4ARVZRtjMxESzE+4OerKO
         Dh9P+e1uYWgSjK2N6N1XJTPfhgVW2BXhb6FGAM+HRLGcuqwWHdX+6Z0WpCV2LMzAlPeC
         f70RrkVRGc0Emu4HROSMBH21xDahcKxcvoSJ+Elp0Pg4wXcJc/J2en9RinCjhUqoJdPX
         66ZelpjRST2hkxdHKf7MVqPAyPDuNu+VUD/qvotz1NG31TL+wwLoHtYhpWQWCYBAPyPO
         /m7g==
X-Gm-Message-State: AB4q+uGnVUxWFTs7Ge4e5K0B+avdxr0yQB5GaFfSqXLQemcX+QJ99TLV
	p7KJa46K3FsNwLlL9G0tl4nLTpHXuhx86EFn9+Cp6I+Q9sHGtZeK+t72wPhD1quAJXBu3J6tJxJ
	cVAFmfsCQL2+ykP2qPbWnDoXKDKgl45I=
X-Gm-Gg: AZFdTZfTYzZAbZm3avMfMN73TQLFUmugqidGgwfyMh8lwCVRWqXmiRwkA0qTF2Gn5+S
	tFRr2zpv6yOfxtovqM0WvoAlvpheuBPBXafxZjxLzyQMgdXooXkjr6PIRsuCWD67ibQJeJrxoq2
	CWRpoeyay82qX+INN9VmSDYhAseAXvKNQ4/pyu1T4bl2dZImKXyhv+KZXWIAR9MkjmImbNh71Jf
	rxdaPg0ezF7PNyuEx8flQoqSBA4gC1BOGM3zGcRv88tO4cNEpYy5P+FptI8jcdAbOGyQ9a3YG/0
	Ti5FT9oUFiM8dfZcCBY2i7JllDRnjiEDPtRMGjcN3jU6DNVNU3BOEHhPtM/QE5uNvR3VE9a1iiG
	8/42mYNmZ6qevAdIG+tk8zD6zbxKu7hFHSDxBbDw0VBBI1ZawXgqjT6v/UWzSVy1EgaOwNWs5/q
	7Eh5tSAT0Ltjh2d4z9b6oLN+08uYZxA0zq5Rctxn8nukAJc6a4xO7ND6Hvohm8ifIDN/lGVQtUx
	FbWw1Y7
X-Received: by 2002:a05:690c:e1db:20b0:8b4:f326:c4ba with SMTP id
 00721157ae682-8b7baf52962mr10462307b3.9.1797439786281; Wed, 16 Dec 2026
 08:49:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224940.306300-1-jjanasek@redhat.com> <20261215224940.306300-4-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-4-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 11:49:35 -0500
X-Gm-Features: Aa3M54pwmDEpM4BQ115uzycS9zG2p1gapZxJw3UR6Ygl4_2FI4dqX2mmUv11sxw
Message-ID: <CAEjxPJ7aMcW0oxfRdjU_Fw4dXr6eFBmBoH-KyyHykb0+bKbnNA@mail.gmail.com>
Subject: Re: [PATCH userspace v3 3/5] libsepol: validate a user before
 changing it in sepol_user_modify()
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:49=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> From: jan janasek <jjanasek@redhat.com>
>
> sepol_user_modify() destroyed an existing user's data before looking at
> the new data. A modification that then failed, for example on an
> undefined role or a malformed MLS level, returned an error but left the
> user with no roles and an empty role cache, so contexts using the user
> were no longer valid.
>
> It also built the user's expanded role cache, which context_is_valid()
> uses, only when adding a user. Modifying an existing user left the
> cache empty, so after a successful modification no context using that
> user was valid until something else rebuilt the cache.
>
> Resolve and validate the roles and the MLS level and range, and build
> the role cache, before touching the user; then replace the user's data
> in one step. Also reject a NULL policydb, key or record, and the
> addition of a user when the user count is already at its maximum.
>
> Add tests on a kernel policy: a failed modification leaves the user's
> roles and contexts as they were, and after changing a user's roles the
> contexts with the new role are valid and those with the old one are not.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..cfad5b09 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -209,12 +218,14 @@ int sepol_user_modify(sepol_handle_t *handle, sepol=
_policydb_t *p,
>                         context_destroy(&context);
>                         goto err;
>                 }
> -               if (mls_range_cpy(&usrdatum->exp_range, &context.range) <=
 0) {
> +               if (mls_range_cpy(&new_range, &context.range) < 0) {
>                         ERR(handle, "could not copy MLS range %s", cmls_r=
ange);
>                         context_destroy(&context);
>                         goto err;
>                 }
>                 context_destroy(&context);
> +
> +               have_mls =3D 1;
>         } else if (cmls_level !=3D NULL || cmls_range !=3D NULL) {

The level and the range are each validated, but not against each other.
On a base policy, a default level of s0:c5 with a range of s0-s0:c1 is
accepted here, and once patch 4 declares the user, expand_module() fails
for the whole policy with "default level not within user range". An
mls_level_between() check here, for policy_type !=3D POLICY_KERN, turns
that into an error from sepol_user_modify() in my testing.

A kernel policy has always accepted such a user, so rejecting it there
too could break an existing configuration. If you want to do that,
please mention it in the description.

> @@ -223,10 +234,68 @@ int sepol_user_modify(sepol_handle_t *handle, sepol=
_policydb_t *p,
>                 goto err;
>         }
>
> +       /*
> +        * Pre-compute the expanded role cache from the validated,
> +        * already-fully-expanded new_roles bitmap (flags=3D0, so this is
> +        * just an OOM-checked deep copy -- see role_set_expand()). Doing
> +        * this before touching the live user_datum means a failure here
> +        * (the only way role_set_expand can fail with flags=3D0 and no
> +        * rolemap) never leaves an existing, previously-valid user with
> +        * its roles/MLS replaced but its cache blanked.
> +        */
> +       {
> +               role_set_t tmp_role_set =3D { .roles =3D new_roles, .flag=
s =3D 0 };
> +               if (role_set_expand(&tmp_role_set, &new_cache, policydb, =
NULL,
> +                                   NULL)) {
> +                       ERR(handle, "unable to expand role set for user %=
s",
> +                           cname);
> +                       goto omem;
> +               }
> +       }
> +
> +       /*
> +        * All names and MLS strings are validated; only now do we look u=
p
> +        * (and possibly destroy/reinitialize) the target user_datum.
> +        */
> +       usrdatum =3D hashtab_search(policydb->p_users.table, cname);
> +
> +       /* If it does, we will modify it */
> +       if (usrdatum) {
> +               uint32_t value_cp =3D usrdatum->s.value;
> +               user_datum_destroy(usrdatum);
> +               user_datum_init(usrdatum);
> +               usrdatum->s.value =3D value_cp;

This also drops the user's bounds: user_datum_init() clears them and only
s.value is restored, so modifying the child of a userbounds statement
removes the bound. That bug is older than this patch, but since you are
rewriting this block, could you save and restore bounds as well? Doing
that fixes it for me.
