Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450473;
	b=2OfoqlrrnOBUGbTaRrO7Tr4slo4v9On8dkFhiK2v+/RII5rrhwCOejkoPKVNEFwmfD3G
	 AosMnOrKMfk+Vy5aqtYg+Peihxl1ra2Eky76D9ZsleTjQgkYB5Wu0EYkDtpNO2AEyInoj
	 zhCHrQOjDcO7rQOIPLD7vcErqJj7KE8cJK9F4kVAaM8BZFJdi1WAYl/yfOhjVZ9KjimMe
	 IR10ZkAcPKB0/ZVeqvTrB9PEJYsSnna/w83tZv/HTu35gTXyOYsXjiWXfUx9ZruYUZcNr
	 4AINmQCkjWBz2/b5S5oYt+tGoZzU0BeSDn5Q5atyuODtqpQqH4aGQ/bCE0+ae36HbrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+LV9rrYWs25RB/ft+ljEciCi6ekqmpJs3TI2Mmij5Wk=;
	b=4lXSLCej8wTxTJKpoYRM+g7pXyY1MsCEyyGyXWeguZuYwgCpAXYCmnEf/9h1hLiIvkeM
	 rWOhZCK3yxC1fvhS2kv527IHoIx34he5UsN2ETqeA53w6a9chGkJPJxTTBdk42Ulv9Kol
	 yb8xI7rzUGQmWTrdUEYKbb+beqjZInn80vtpBx3IS5lDROxA/Kp7GKF8mHfI7pbKKucl/
	 yGDqZ8CClsX80hLNpIy4VH8WYFYjQJMVtb3vgeLClXNYws0Ypbd+8YtwUyLbqJlkMssDg
	 8SBjbQNGv98GKhojALPFvxbtGRTJDvSudPYH/Kt1TjZLbghKpF4TOpLYUp8sstphgCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5onSy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDD4606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDD4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5onSy
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b51871c5c4so4330187b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:47:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450472; cv=none;
        d=google.com; s=arc-20260327;
        b=sosxCD60a3a//W65+u5sWaQ+oL6JXqnGl1+FDXCVfVTaOiu2+jfNGWNn0z+fBZFdaO
         y31AdXNbVi2CWU7RXBlMMjMgJceCOdk0JuqgS9fw81ur5GFVjk+5r+7HGJyQoFmpD/9W
         bYucLt2/OAV3BmZjqFuGDdeC1BvbnaCJn5swb5Ih16X7GTyuaZ+briaxcs5+A0/tgHM/
         M31XZitMv1UGRciHnIggBtEjzNWHilQg8p/Gmz7JWm6KUQOM4S4Mw3BxkBxH/G9NNn7j
         w0RmdSLUyWepSgCAo5LmCgahYcSzQJDRF8xLTX2o4C75Hm59RowJzp0ZURC8LknfgJ7Y
         LbWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+LV9rrYWs25RB/ft+ljEciCi6ekqmpJs3TI2Mmij5Wk=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=CTGS9q4Rf0igPmwKs9plycrmCER1fOz22UcMqIWwp1EKUJwscTFkrvxjZJYX40mG7q
         ytoLfKHcjIg5fuH0ANXrYDuAW8xNe+i6lfNa9vfjR3AIWRkig/jxeGl4iL5ZgM37zVq9
         tUS2OtQ9+mYtR4mukN/T2RVMUyvuAAst/qEeugzjvBHlOFu+jEuBwggwOGWscJRsqNui
         m/wg1dcUEktmyvMSmggN3ray3chacx1NQqR7fXvO31abmvGytss6Sd6YxnnfZSTrQADZ
         xiHGhilD9+fbPH3p0qAjIrhfEmEpcum008NQewHVtysrMOBaU4FOf+hLwBD790xA0N/w
         6mMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450472; x=1798055272; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+LV9rrYWs25RB/ft+ljEciCi6ekqmpJs3TI2Mmij5Wk=;
        b=ChM5onSyRUMTfBDXKM/x0ncTPqpevSEMbGPHRqI+Pgve1Mz4hrswOvSsRU9Pdihvcn
         OCfP5TdoZcKgWKvjyBKTkU4XpC1yBDRcpw6nA0pyqu4UJCnVfq/FusZ2e5TEvUKtzdQl
         FaBHF6d5J2C765abR6GgQ3kMfxCVe3xMNIbrFlqzXOsd/9x54KeoZsaUijWa70s5DZie
         tM5yPShET9faHnZtq5TC4xbzFJ7qevvVfFM9MdIFennqQUtetDVq7XpIPPN6vKQSot7T
         iqcJMC27nn8/q7LFxV9VqnL4EdHX9EzfXzEWSYp0m7XzfeipXDT+76EXfT/xzFjG/Q27
         NWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450472; x=1798055272;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+LV9rrYWs25RB/ft+ljEciCi6ekqmpJs3TI2Mmij5Wk=;
        b=1Md8BIVMsja31g/2EPMVFsn5LxS59k6Xm1xRQpetSkj91CwGJBOEZcC02MtlHjZ9/m
         B47WCYF6z0kuczS4HNhX+MIC11tHSc3Ia0250l/8Ee7ck5DoQiLbDI2qy+OfNhKHjXHT
         H/KwcmI+A1x4wK5UCxau6YHhh3S3/v8DwUTY+si7ea6OBGGwB4qRmLdCgDScx2ErVK7s
         7KpS9CgCKCC1yEStDwgigGHvLt6EXucTz08aFFsRUqIP1jwuhJzUurM+Qri25o/EUV6O
         RJpu0iwwORAiXHZL+zwySFKq0zHPz99Rv5O8vClX+NGC2iLRRyD1cwq+W1ed3PZm0KOo
         mpYA==
X-Gm-Message-State: AB4q+uErXKHSMN6+E4PYoKHbw8Cp0bdxvFQcPyY3Cl1p9JeanuJt2ezv
	pH4wLQ/x+4L7NeRwSNdTEwLn2V1vBFf703neEewUym0pr7Zh8Shkx4I2BKEUNOAdSfYod+agYAs
	jEKvnYvOh1qSDxkHacJmQrpZ0JHOcxXc=
X-Gm-Gg: AZFdTZfdCmn5rc+eYShVKrujVAno9BcZQu0GyUuoXmSic9Cd0r6RsIk0INL1bij64m9
	vsiY5NLzn6db3VtRxXSTsZXHFNm9+yYim1OB1ooYEAS+KAt3EajKqC0NMWuJ0KoFkZrAt3epGzZ
	xy/P70uJjtf1sgHtS6q6AfT1Dj0UDFeo3uHOp6IuymbGzlrvcMrMTnTlvhELLxOQWXID1GpxuNM
	zLV9O8aLrrMVOou2k1au/4LVcsGmKrI4ZobQS46DcxJx8LWbTH+sjagTqd36VPE4QnkK+TPsNPw
	jAmOLKbdCDZ8N2mWmjAhx1SzZrpyhKbNpYFaxu8kbOwXykHMoEn6YObyAuINH9lVGeNvReChgVQ
	3YctoFLzu9xYvo00nwPNIYiZe4LFi4hteNau0450E0WlirOXrfHMsgKT4quKEoG8Cwm6Qiit7Ma
	Qgu8R1sTHMJjlgFi+tZ1FArIp7fyek+BRFxlxF+ZcdcAKm18MYKeLDBJ76PPtGogyvoT38yOiCK
	GNE1XHWwq3TuGWXw/sIwHarORWU3w==
X-Received: by 2002:a05:690c:13:b0:8ae:98ce:5497 with SMTP id
 00721157ae682-8b7cdfe2f13mr5146617b3.0.1797450472308; Wed, 16 Dec 2026
 11:47:52 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216184153.403089-1-jjanasek@redhat.com> <20261216184153.403089-2-jjanasek@redhat.com>
In-Reply-To: <20261216184153.403089-2-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 14:47:41 -0500
X-Gm-Features: Aa3M54ognL4_SghdV2sg0mZ6jh0ld6CM8Az-g1fK6j7IH5d-W-GpZeH_0taEReA
Message-ID: <CAEjxPJ7V0LbKcEDtZ5KikKg41i+kQ5egoNFytB41AETh=JkpDQ@mail.gmail.com>
Subject: Re: [PATCH userspace v4 1/3] libsepol: validate a user before
 changing it in sepol_user_modify()
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:42=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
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
> On a base or module policy, also refuse a default level outside the
> user's range, and a level or range with a category that its sensitivity
> does not allow: expand_module() rejects the whole policy for such a
> user. A kernel policy has always accepted both and still does.
>
> Keep the user's bounds when modifying it. user_datum_init() cleared
> them and only the value was restored, so modifying the child of a
> userbounds statement dropped the bound. That predates this change.
> Since the bound now stays, refuse on a kernel policy a role that the
> bounding user does not have: the kernel would not load the policy. A
> base or module policy checks bounds when it is expanded.
>
> Add tests on a kernel policy: a failed modification leaves the user's
> roles and contexts as they were, and after changing a user's roles the
> contexts with the new role are valid and those with the old one are not;
> that a base policy refuses a default level outside the range while a
> kernel policy accepts it; that a base policy refuses a category that the
> sensitivity does not allow, in the level or the range; and that a
> modified user keeps its bounds and cannot get a role that its bounding
> user does not have.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..0fa0c6e8 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -223,10 +281,97 @@ int sepol_user_modify(sepol_handle_t *handle, sepol=
_policydb_t *p,
>                 goto err;
>         }
>
> +       /*
> +        * A modified user keeps its bounds, so on a kernel policy refuse=
 roles
> +        * that the bounding user does not have: the kernel rejects a pol=
icy
> +        * whose user bounds are violated. A base or module policy checks
> +        * bounds when it is expanded.
> +        */
> +       if (policydb->policy_type =3D=3D POLICY_KERN) {
> +               const user_datum_t *cur =3D
> +                       hashtab_search(policydb->p_users.table, cname);
> +
> +               if (cur && cur->bounds) {
> +                       const user_datum_t *upper =3D
> +                               policydb->user_val_to_struct[cur->bounds =
- 1];
> +
> +                       if (upper && !ebitmap_contains(&upper->roles.role=
s,
> +                                                      &new_roles)) {

libsemanage applies the local users one by one, in
semanage_base_merge_components(), so the result depends on their order.
If a single semanage transaction gives a new role to both a bounding user
and the user that it bounds, the commit works if the bounding user comes
first, but fails if the bounded user does:

  libsepol.sepol_user_modify: roles of user bchild_u exceed those of its
  bounding user aparent_u

The resulting policy would be valid in both cases. On main, both commits
succeed (although the bound is lost).

The check also misses the opposite case: removing a role from the
bounding user is accepted even if the bounded user still has it, which
gives the same kind of invalid policy.

This can only be checked once all users have been modified. Please keep
the bounds but drop the check from this function, along with the part of
test_user_modify_keeps_bounds() that expects the role to be refused.
If you want to catch such a policy, bounds_check_users() already does it
for the whole policy, and could be called after libsemanage has merged
the local users, but that can be a separate patch.
