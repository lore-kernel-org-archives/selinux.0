Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447705;
	b=QI7NUnzs3mYDLb6DIUVoiTSTCrBWgL3P0Zx8ANDfde7iKwsHfW4x8erzNfLmnZbkKgJS
	 BWl81rIpCNtsz5kWhqNu9O44qg4/Z340ouomNFBYtNwiKyzM1mt6jT178U0aSvgrJh1uq
	 4F9zJgDF1l83YTZh4OF08tJ0x8jXrOLZN7ujRDFNVn1rbqK9EQGUXSOoHRSYZLW1jJlq/
	 rVA9ouax6lawZPAPaLcj8fq0RNc5eI72q1XxjNGRqRFmnsMJmdaxHYe6QYJFI+Lsm4aBt
	 98dz+NG0NtHiH34GcqGhwsXUVc145IMOqjTmN0SoMasQ77YvRRHEapGTKC3/tuJiyQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LSSZJUTnZVER5uPeGoQHKGQm2XrEsNjk/DtMac1Tc4w=;
	b=Hvi2nidyGeaMuZLt2t4wLl8x3P+RopsdJv6CKlJnZh5lQcaN25zKdzxEj2wiE4xt5U4u
	 vWYgoFbH9bMqZpwRDdA41R+eyoaAvWEU/LXbLXx0DMdJk1rQYfqLp69J1A2C0e9KVomew
	 c7f3clIdZut+O4p7HS4wgfWIyKWKUadXafGUmhW2jjqBSbrHl4DFi+bAmBMB30Yp+5iWO
	 e3o7FNf6dDKysQFvppLfkVeKdZm6C+SPHdoQCsT7b1Q20LmPUgBeHfRR3WvBNCOAsbzbJ
	 DG6xIUnB+Wk4QJf1qY4SIddPrJ3kNoaGQre6OJw0zcPltQB/v1LUzO9EzltY7RALNUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA7w80Y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C7B606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C7B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA7w80Y4
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e04eda5aso19892807b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:01:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447701; cv=none;
        d=google.com; s=arc-20260327;
        b=L2nmt6dS2Q+sQQLwXi3GgR7nc99k1oCWdfNiwz+nvsj1jobVBgioCoFQIpA7io3oUW
         UBZSuk4qQ5gKB7sf4S0SyCCALctYWRWSvOTr1yWcyqLK79ktmjN668Qwi9ByYDU94ejw
         Z9KqMph5XKv2c9IOORaNLDWrsNr5JLYgZuQ2AdvGhCgDIPyJBDrsb+eFuzhdHJqDawYM
         0ROrQkVMpyBD5vWVcUADP/+KwJr3ZN2pV7hzqgSXvLwg6PVhIp+Bhty/w1V2vwQ7xHCh
         uwGnDEyN/ttkq3P9EK7U3rIXFMo+o0BCxbxTreCxZitno6mYs8dDCgiV1e5mNI98RJhH
         OCjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LSSZJUTnZVER5uPeGoQHKGQm2XrEsNjk/DtMac1Tc4w=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=JMYlUFtyt7s0kk9O6DUPzhFjps5KlS7AVfneVQIitTPWIzIew0ERGk/yJjBU9ZSecx
         RYAdxTcEvUWBqRHmG9FLpMstd9VSF4FeN2onl2p0YrJdfHUe/Z+kZjs33lkYhKyVygFu
         7UCs7D1m/GXfQEBho5m16YFr7490UUOpQOzLkq34AXVbCVLfcDKFbcrGAxoJusOzkzSF
         yTYsN6J2MMs2b8tL0ysZ1ssh+GFrjgYdsIr2vhGGcYyU6Ssk1xGOLrSs2fohDqg/VXpR
         0m++eO3HrLBDmR+jW7JP3J/BgXP/1Nj6cDpVhWPcRwMDCjjImfjNOhHiMLqYs4kqSpFk
         P94Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447701; x=1798052501; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LSSZJUTnZVER5uPeGoQHKGQm2XrEsNjk/DtMac1Tc4w=;
        b=DA7w80Y4cq62hiAKzEGR5ZPDXKLwTxiQHN6D0/DU1UoSxjUprrLOP+YGXqCFByIjLm
         2WYtZfSFrk2akEfkRlUcJM90ARuE8yExPXFciZ2BL7+FeYrjgIz4xTDxPcnbFDL8IEDC
         10XmsJ5K6rahtqbFp+m5gzJtqCy3qa5vvYDvD+OkdwLo1lkK66+HEY0gAyJVIimAvWXr
         VJwFAn3LEqNa+mNOO5IZL3Uq10XY8hRJd7MlYzOpiPV3dX/KBpu62a8N2CBO1r3SlXVW
         1XuEQ4COPUU0CfYhFFM2cBz+dzK8VxJRSwl2Z8rpvJ/NSHfz5guXYsmmjej8p1h3TZH6
         NHGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447701; x=1798052501;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LSSZJUTnZVER5uPeGoQHKGQm2XrEsNjk/DtMac1Tc4w=;
        b=DidUtBATFFXPc6upuRoZlO0hqffmBr4Jv0yMCdmdznEo4/44EbvF4JAHBRAFYCEJyx
         Q2dWsDZc+SgsU5ISKgcQ6nMcWlvXk+Sp1g+ySAKZ9J4wYfNBrfuaTdV+D+tZ6MYTmGmx
         6QLqEJNnDEOiXQxcGKjAbIj8cWDhPaxqnO9CaBEQWNeRmp0m33lassLglxAmJMKdSPjj
         HmHY2m405NjKi8yiLYIfMB/3dxblKZonFTRsx/DEzLzm69EUfMzkmm3fuHyS4QzgQEzT
         uAhj4wNRQsqAK+u+DMz7as9auVxoGMXp9MLaEOijxFrvEQVd/Qqd+dT9vpc5V+2TP5a0
         EAWQ==
X-Gm-Message-State: AB4q+uGw8cNuJTZTaUrD7fqcQrbb3EnlayXylI3HKEuZ1sOmV2Oim9yr
	gqNNEOOF8OozsmArFn739RL6uAvmkT1CPOfHIC1/3FvzpxJv2prR6/dxvQMjaiN1PHcOHW6t6T7
	O8zqVxImfAgJ0Pa76kfpZa0q2KLkVbYMEts4a
X-Gm-Gg: AZFdTZedScsJB+e5D2LKV3NOsWSVn6Rk9Sd11m8QPyidwYxShLNo/2JJqEz01OyFP5P
	j7Z8+oztcBVdNdAOQZ7c1UWWhPeO8S5xCnVGtNf1gj/fVzbNL6rtwIFSjBNxAgwTZwzd4gUSXnp
	pso/qoEzWV6N4w3453Q9HKanrKl6DIfYUOoJ8xdM7o1fi3LKO07Nas5UjKR0rmH9M4KNvRl7SIJ
	fVVLH3MY0auEVmPR0Mq2rvhpHN17jufRjCFQyCwIMUHsoBpBxrXA1OhU0cf7sbGTKCqftMqGfqU
	H5GcmaQD4UW9phhx9ddK3TJmbPRQRQq/brxLF7XLGwkof/TE6H0s9PKxcnJHjIfFmgoGfmQltNx
	eBpwDbY2S+Mn3lGuxpy0Vl8PurEvKcxw0gFMW2UdTHzargNBpHyQFZXmB+ot+IfcnHoGoSADNNr
	gR2XgzXDUD3DIkPEZ6pbg6Wqe6A0NKaNGybFMw1Dsm3gciLdNGFuPKNrG5uRXz66z9O53Yh1Ujv
	OVdqqGK
X-Received: by 2002:a05:690c:9301:20b0:8b3:47fd:a020 with SMTP id
 00721157ae682-8b7bb125c6cmr14916977b3.35.1797447700651; Wed, 16 Dec 2026
 11:01:40 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-11-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-11-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 14:01:25 -0500
X-Gm-Features: Aa3M54qZU0Up7q11jVJSlLoIlovNb-e-6oskVTAV4oTnAgz12Zbwf6RUJ36RVgQ
Message-ID: <CAEjxPJ6zaVqy5QkZmMaHW=FPhtu1RWf4JcxXdW+eOY92tgfHUQ@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 10/17] libsepol: add context resolution
 from policy values and SIDs
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_values_to_context_string()/sepol_values_to_context_record()
> to build a security context string or sepol_context_t from raw
> user/role/type values plus an optional MLS range string, without the
> caller ever touching context_struct_t.
>
> Add sepol_policydb_sid_to_context_string()/_record() to resolve an
> initial SID to its context in a given sepol_policydb_t, by walking the
> policy's initial-SID list. They use no process-global state and,
> unlike the kernel and sepol_sid_to_context(), fail for a SID the
> policy does not define instead of reporting the unlabeled context.
>
> Add index and bounds checks to context_to_record() and range checks
> to context_to_string(): both indexed p_user_val_to_name[]
> unconditionally, so resolving against a policydb whose reverse-lookup
> arrays were never built segfaulted rather than failing.
> context_to_string() now also sets *result to NULL first, because
> several callers in services.c print and free it without checking the
> return value.
>
> Move the basic Flask types and constants from
> <sepol/policydb/flask_types.h> into a new <sepol/flask.h>, which
> flask_types.h now re-exports so existing includes keep working. This
> lets the public context API be used without including anything from
> the policydb/ subdirectory.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/context.c b/libsepol/src/context.c
> index 23be7139..413e1f75 100644
> --- a/libsepol/src/context.c
> +++ b/libsepol/src/context.c
> @@ -88,6 +89,23 @@ int context_to_string(sepol_handle_t *handle, const po=
licydb_t *policydb,
>         size_t scontext_len =3D 0;
>         char *ptr;
>
> +       /* Some callers in services.c print and free *result on failure. =
*/
> +       *result =3D NULL;
> +
> +       if (!context->user || context->user > policydb->p_users.nprim ||
> +           !context->role || context->role > policydb->p_roles.nprim ||
> +           !context->type || context->type > policydb->p_types.nprim) {
> +               ERR(handle, "invalid context values u:%u r:%u t:%u",
> +                   context->user, context->role, context->type);
> +               return STATUS_ERR;
> +       }

An in-range value doesn't guarantee the corresponding string is there.
I used the missing name condition exercised in patch 16: clear the
single user-name slot used by initial SID 1 in an otherwise indexed
policydb, then call the two new SID-to-context APIs separately. Both
segfault. This is a partial-index test.


> +
> +       if (policydb->mls && !mls_context_in_policy(policydb, context)) {
> +               ERR(handle,
> +                   "MLS level or categories are not defined in this poli=
cy");
> +               return STATUS_ERR;
> +       }
> +
>         /* Compute the size of the context. */
>         scontext_len +=3D
>                 strlen(policydb->p_user_val_to_name[context->user - 1]) +=
 1;
> @@ -234,6 +252,21 @@ int context_to_record(sepol_handle_t *handle, const =
policydb_t *policydb,
>         sepol_context_t *tmp_record =3D NULL;
>         char *mls =3D NULL;
>
> +       if (policydb_sym_unindexed(policydb, SYM_USERS) ||
> +           policydb_sym_unindexed(policydb, SYM_ROLES) ||
> +           policydb_sym_unindexed(policydb, SYM_TYPES)) {
> +               ERR(handle, "policy symbol name indexes are not built");
> +               goto err;
> +       }
> +
> +       if (context->user < 1 || context->user > policydb->p_users.nprim =
||
> +           context->role < 1 || context->role > policydb->p_roles.nprim =
||
> +           context->type < 1 || context->type > policydb->p_types.nprim)=
 {
> +               ERR(handle, "invalid context values u:%u r:%u t:%u",
> +                   context->user, context->role, context->type);
> +               goto err;
> +       }
> +
>         if (sepol_context_create(handle, &tmp_record) < 0)
>                 goto err;
>
> @@ -324,3 +357,195 @@ int sepol_context_check(sepol_handle_t *handle,
>         free(con);
>         return ret;
>  }
> +
> +/*
> + * Populate ctx from policy-internal values (1-based) and optional MLS r=
ange text.
> + */
> +static int values_prepare_context(sepol_handle_t *handle, const policydb=
_t *p,
> +                                 uint32_t user_val, uint32_t role_val,
> +                                 uint32_t type_val, const char *mls_rang=
e,
> +                                 context_struct_t *ctx)
> +{
> +       type_datum_t *typdatum;
> +
> +       if (policydb_sym_unindexed(p, SYM_USERS) ||
> +           policydb_sym_unindexed(p, SYM_ROLES) ||
> +           policydb_sym_unindexed(p, SYM_TYPES)) {
> +               ERR(handle, "policy symbol indexes are not built");
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (user_val < 1 || user_val > p->p_users.nprim ||
> +           !p->p_user_val_to_name[user_val - 1]) {
> +               ERR(handle, "invalid user value %u", user_val);
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (role_val < 1 || role_val > p->p_roles.nprim ||
> +           !p->p_role_val_to_name[role_val - 1]) {
> +               ERR(handle, "invalid role value %u", role_val);
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (type_val < 1 || type_val > p->p_types.nprim ||
> +           !p->p_type_val_to_name[type_val - 1]) {
> +               ERR(handle, "invalid type value %u", type_val);
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       typdatum =3D p->type_val_to_struct[type_val - 1];
> +       if (!typdatum || typdatum->flavor =3D=3D TYPE_ATTRIB) {
> +               ERR(handle, "invalid type value %u", type_val);
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       ctx->user =3D user_val;
> +       ctx->role =3D role_val;
> +       ctx->type =3D type_val;
> +
> +       if (p->mls) {
> +               if (!mls_range || !*mls_range) {
> +                       ERR(handle, "MLS is enabled but MLS range is miss=
ing");
> +                       errno =3D EINVAL;
> +                       return STATUS_ERR;
> +               }
> +               if (mls_from_string(handle, p, mls_range, ctx) < 0)
> +                       return STATUS_ERR;
> +       } else {
> +               if (mls_range && *mls_range) {
> +                       ERR(handle,
> +                           "MLS is disabled, but MLS range \"%s\" was su=
pplied",
> +                           mls_range);
> +                       errno =3D EINVAL;
> +                       return STATUS_ERR;
> +               }
> +       }
> +
> +       if (!context_is_valid(p, ctx)) {
> +               ERR(handle, "invalid security context from values");
> +               errno =3D EINVAL;
> +               return STATUS_ERR;
> +       }
> +
> +       return STATUS_SUCCESS;
> +}
> +
> +int sepol_values_to_context_string(sepol_handle_t *handle,
> +                                  const sepol_policydb_t *policydb,
> +                                  uint32_t user_val, uint32_t role_val,
> +                                  uint32_t type_val, const char *mls_ran=
ge,
> +                                  char **out, size_t *out_len)
> +{
> +       const policydb_t *p;
> +       context_struct_t ctx;
> +       int rc;
> +
> +       if (!policydb || !out || !out_len)
> +               return STATUS_ERR;
> +
> +       *out =3D NULL;
> +       *out_len =3D 0;
> +
> +       p =3D &policydb->p;
> +       context_init(&ctx);
> +
> +       rc =3D values_prepare_context(handle, p, user_val, role_val, type=
_val,
> +                                   mls_range, &ctx);
> +       if (rc < 0)
> +               goto out;
> +
> +       rc =3D context_to_string(handle, p, &ctx, out, out_len);
> +out:
> +       context_destroy(&ctx);
> +       return rc;
> +}
> +
> +int sepol_values_to_context_record(sepol_handle_t *handle,
> +                                  const sepol_policydb_t *policydb,
> +                                  uint32_t user_val, uint32_t role_val,
> +                                  uint32_t type_val, const char *mls_ran=
ge,
> +                                  sepol_context_t **record)
> +{
> +       const policydb_t *p;
> +       context_struct_t ctx;
> +       int rc;
> +
> +       if (!policydb || !record)
> +               return STATUS_ERR;
> +
> +       *record =3D NULL;
> +
> +       p =3D &policydb->p;
> +       context_init(&ctx);
> +
> +       rc =3D values_prepare_context(handle, p, user_val, role_val, type=
_val,
> +                                   mls_range, &ctx);
> +       if (rc < 0)
> +               goto out;
> +
> +       rc =3D context_to_record(handle, p, &ctx, record);
> +out:
> +       context_destroy(&ctx);
> +       return rc;
> +}
> +
> +/*
> + * Find the context of initial SID `sid` in the policy. Unlike a sidtab
> + * lookup, an unknown SID is not mapped to the unlabeled SID. The contex=
t
> + * is borrowed from the policydb.
> + */
> +static const context_struct_t *
> +policydb_isid_context(sepol_handle_t *handle, const policydb_t *p, uint3=
2_t sid)
> +{
> +       const ocontext_t *c;
> +
> +       for (c =3D p->ocontexts[OCON_ISID]; c; c =3D c->next) {
> +               if (c->sid[0] =3D=3D sid)
> +                       return &c->context[0];
> +       }
> +       ERR(handle, "SID %u not found in policy", sid);
> +       return NULL;
> +}
> +
> +int sepol_policydb_sid_to_context_string(sepol_handle_t *handle,
> +                                        const sepol_policydb_t *policydb=
,
> +                                        uint32_t sid, char **out,
> +                                        size_t *out_len)
> +{
> +       const context_struct_t *ctx;
> +
> +       if (!policydb || !out || !out_len)
> +               return STATUS_ERR;
> +
> +       *out =3D NULL;
> +       *out_len =3D 0;
> +
> +       ctx =3D policydb_isid_context(handle, &policydb->p, sid);
> +       if (!ctx)
> +               return STATUS_ERR;
> +
> +       return context_to_string(handle, &policydb->p, ctx, out, out_len)=
;
> +}
> +
> +int sepol_policydb_sid_to_context_record(sepol_handle_t *handle,
> +                                        const sepol_policydb_t *policydb=
,
> +                                        uint32_t sid, sepol_context_t **=
record)
> +{
> +       const context_struct_t *ctx;
> +
> +       if (!policydb || !record)
> +               return STATUS_ERR;
> +
> +       *record =3D NULL;
> +
> +       ctx =3D policydb_isid_context(handle, &policydb->p, sid);
> +       if (!ctx)
> +               return STATUS_ERR;
> +
> +       return context_to_record(handle, &policydb->p, ctx, record);
> +}
> diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-te=
sts.c
> index 4198c76e..6b92bd9d 100644
> --- a/libsepol/tests/libsepol-tests.c
> +++ b/libsepol/tests/libsepol-tests.c
> @@ -29,6 +29,7 @@
>  #include "test-ocontext.h"
>  #include "test-mls-cats.h"
>  #include "test-iter.h"
> +#include "test-context-api.h"
>
>  #include <CUnit/Basic.h>
>  #include <CUnit/Console.h>
> @@ -82,6 +83,7 @@ static bool do_tests(int interactive, int verbose)
>         DECLARE_SUITE(ocontext);
>         DECLARE_SUITE(mls_cats);
>         DECLARE_SUITE(iter);
> +       DECLARE_SUITE(context_api);
>
>         if (verbose)
>                 CU_basic_set_mode(CU_BRM_VERBOSE);
> diff --git a/libsepol/tests/policies/test-iter/iter.conf b/libsepol/tests=
/policies/test-iter/iter.conf
> index 752b9d9a..de32f8d7 100644
> --- a/libsepol/tests/policies/test-iter/iter.conf
> +++ b/libsepol/tests/policies/test-iter/iter.conf
> @@ -7,6 +7,15 @@ class CLASS05
>  class CLASS06
>
>  sid kernel
> +#
> +# A second initial SID whose context carries an actual (non-empty)
> +# category set under MLS, so tests can verify MLS category handling
> +# (e.g. the ebitmap deep-copy in policydb_sid_lookup_context()) without
> +# having to fabricate an ad hoc SID at runtime. Under non-MLS builds
> +# gen_context() below drops the category argument entirely, so this
> +# just gets the same context as "kernel".
> +#
> +sid isid_mls_cat
>
>  common COMMON1 { COMMONPERM1 }
>
> @@ -108,6 +117,7 @@ constrain CLASS1 { PERM1 } (
>  );
>
>  sid kernel     gen_context(USER1:ROLE1:TYPE1, s0)
> +sid isid_mls_cat       gen_context(USER1:ROLE1:TYPE1, `s0:c0,c1')
>
>  fs_use_xattr ext3 gen_context(USER1:ROLE1:TYPE1, s0);
>  fs_use_trans devpts gen_context(USER1:ROLE1:TYPE1, s0);
> diff --git a/libsepol/tests/test-context-api.c b/libsepol/tests/test-cont=
ext-api.c
> new file mode 100644
> index 00000000..e01729b1
> --- /dev/null
> +++ b/libsepol/tests/test-context-api.c
> @@ -0,0 +1,329 @@
> +#include "test-context-api.h"
> +
> +#include <limits.h>
> +#include <stdint.h>
> +#include <stdlib.h>
> +#include <string.h>
> +
> +#include <CUnit/CUnit.h>
> +
> +#include <sepol/context.h>
> +#include <sepol/handle.h>
> +#include <sepol/policydb.h>
> +#include <sepol/policydb/hashtab.h>
> +#include <sepol/policydb/policydb.h>
> +#include <sepol/policydb/services.h>
> +
> +#include "parse_util.h"
> +
> +extern int mls;
> +
> +static sepol_handle_t *handle;
> +static sepol_policydb_t *policy;
> +
> +int context_api_test_init(void)
> +{
> +       char filename[PATH_MAX];
> +
> +       handle =3D sepol_handle_create();
> +       if (!handle)
> +               return -1;
> +
> +       if (sepol_policydb_create(&policy)) {
> +               sepol_handle_destroy(handle);
> +               handle =3D NULL;
> +               return -1;
> +       }
> +
> +       policydb_t *p =3D &policy->p;
> +       p->policy_type =3D POLICY_BASE;
> +       p->policyvers =3D MOD_POLICYDB_VERSION_MAX;
> +       p->mls =3D mls;
> +
> +       if (snprintf(filename, PATH_MAX, "policies/test-iter/%s%s", "iter=
.conf",
> +                    mls ? ".mls" : ".std") < 0)
> +               goto err;
> +
> +       if (read_source_policy(p, filename, "test-context-api"))
> +               goto err;
> +
> +       return 0;
> +
> +err:
> +       sepol_policydb_free(policy);
> +       policy =3D NULL;
> +       sepol_handle_destroy(handle);
> +       handle =3D NULL;
> +       return -1;
> +}
> +
> +int context_api_test_cleanup(void)
> +{
> +       /*
> +        * Tests in this suite install `policy` as the process-global act=
ive
> +        * policydb via sepol_set_policydb(). Reset it before freeing the
> +        * policydb so no dangling global pointer is left behind for othe=
r
> +        * test suites (or later runs) to dereference.
> +        */
> +       sepol_set_policydb(NULL);
> +       sepol_policydb_free(policy);
> +       sepol_handle_destroy(handle);
> +       return 0;
> +}
> +
> +static void test_values_to_context_string(void)
> +{
> +       policydb_t *p =3D &policy->p;
> +       user_datum_t *u =3D
> +               hashtab_search(p->p_users.table, (hashtab_key_t) "USER1")=
;
> +       role_datum_t *r =3D
> +               hashtab_search(p->p_roles.table, (hashtab_key_t) "ROLE1")=
;
> +       type_datum_t *t =3D
> +               hashtab_search(p->p_types.table, (hashtab_key_t) "TYPE1")=
;
> +
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(u);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(r);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(t);
> +
> +       char *str =3D NULL;
> +       size_t len =3D 0;
> +       const char *mls_part =3D mls ? "s0" : NULL;
> +
> +       CU_ASSERT_EQUAL(sepol_values_to_context_string(
> +                               handle, policy, u->s.value, r->s.value,
> +                               t->s.value, mls_part, &str, &len),
> +                       0);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(str);
> +
> +       if (!mls) {
> +               CU_ASSERT_STRING_EQUAL(str, "USER1:ROLE1:TYPE1");
> +       } else {
> +               CU_ASSERT(strncmp(str, "USER1:ROLE1:TYPE1:", 18) =3D=3D 0=
);
> +               CU_ASSERT(strlen(str) > 18);
> +       }
> +
> +       free(str);
> +}
> +
> +static void test_values_to_context_record(void)
> +{
> +       policydb_t *p =3D &policy->p;
> +       user_datum_t *u =3D
> +               hashtab_search(p->p_users.table, (hashtab_key_t) "USER1")=
;
> +       role_datum_t *r =3D
> +               hashtab_search(p->p_roles.table, (hashtab_key_t) "ROLE1")=
;
> +       type_datum_t *t =3D
> +               hashtab_search(p->p_types.table, (hashtab_key_t) "TYPE1")=
;
> +
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(u);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(r);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(t);
> +
> +       sepol_context_t *rec =3D NULL;
> +       const char *mls_part =3D mls ? "s0" : NULL;
> +
> +       CU_ASSERT_EQUAL(sepol_values_to_context_record(
> +                               handle, policy, u->s.value, r->s.value,
> +                               t->s.value, mls_part, &rec),
> +                       0);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(rec);
> +
> +       CU_ASSERT_STRING_EQUAL(sepol_context_get_user(rec), "USER1");
> +       CU_ASSERT_STRING_EQUAL(sepol_context_get_role(rec), "ROLE1");
> +       CU_ASSERT_STRING_EQUAL(sepol_context_get_type(rec), "TYPE1");
> +       if (mls) {
> +               CU_ASSERT_PTR_NOT_NULL(sepol_context_get_mls(rec));
> +               CU_ASSERT(strlen(sepol_context_get_mls(rec)) > 0);
> +       }
> +
> +       sepol_context_free(rec);
> +}
> +
> +/*
> + * Read the SID of a declared initial SID from the policy itself;
> + * sepol_context_to_sid() would mint a new dynamic SID instead.
> + */
> +static sepol_security_id_t find_isid(const char *name)
> +{
> +       const ocontext_t *c;
> +
> +       for (c =3D policy->p.ocontexts[OCON_ISID]; c; c =3D c->next) {
> +               if (!strcmp(c->u.name, name))
> +                       return c->sid[0];
> +       }
> +       CU_FAIL_FATAL("initial SID not found in test policy");
> +       return 0;
> +}
> +
> +static void test_policydb_sid_to_context_without_globals(void)
> +{
> +       /*
> +        * Under MLS, resolve "isid_mls_cat", whose context has a non-emp=
ty
> +        * category set, so the MLS part of the conversion is exercised.
> +        */
> +       const char *ctxstr =3D mls ? "USER1:ROLE1:TYPE1:s0:c0,c1" :
> +                                  "USER1:ROLE1:TYPE1";
> +       sepol_security_id_t sid =3D find_isid(mls ? "isid_mls_cat" : "ker=
nel");
> +       char *str =3D NULL;
> +       size_t len =3D 0;
> +       sepol_context_t *rec =3D NULL;
> +
> +       CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(handle, poli=
cy,
> +                                                            sid, &str, &=
len),
> +                       0);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(str);
> +       CU_ASSERT_STRING_EQUAL(str, ctxstr);
> +       free(str);
> +
> +       CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_record(handle, poli=
cy,
> +                                                            sid, &rec),
> +                       0);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(rec);
> +       CU_ASSERT_STRING_EQUAL(sepol_context_get_user(rec), "USER1");
> +       if (mls) {
> +               CU_ASSERT_PTR_NOT_NULL(sepol_context_get_mls(rec));
> +               CU_ASSERT_STRING_EQUAL(sepol_context_get_mls(rec), "s0:c0=
,c1");
> +       }
> +       sepol_context_free(rec);
> +}
> +
> +/*
> + * The policydb-only resolvers must fail for a SID the policy does not
> + * define, even when the policy defines the "unlabeled" initial SID, whi=
ch the
> + * kernel (and sepol_sidtab_search()) substitutes for an unknown SID. Th=
e
> + * shared fixture defines no such initial SID, so one is added to the lo=
aded
> + * policy for the duration of this test.
> + */
> +/* Kernel-fixed value of the unlabeled initial SID (src/flask.h is priva=
te). */
> +#define TEST_SECINITSID_UNLABELED 3
> +
> +static void test_policydb_sid_to_context_unknown_sid(void)
> +{
> +       const sepol_security_id_t unknown[] =3D { 0, 100, 0xffffffffU };
> +       ocontext_t *unl;
> +       ocontext_t *first =3D policy->p.ocontexts[OCON_ISID];
> +       size_t i;
> +
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(first);
> +       unl =3D calloc(1, sizeof(*unl));
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(unl);
> +       unl->u.name =3D strdup("unlabeled");
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(unl->u.name);
> +       unl->sid[0] =3D TEST_SECINITSID_UNLABELED;
> +       CU_ASSERT_EQUAL_FATAL(context_cpy(&unl->context[0], &first->conte=
xt[0]),
> +                             0);
> +       unl->next =3D first;
> +       policy->p.ocontexts[OCON_ISID] =3D unl;
> +
> +       /* The defined unlabeled SID itself still resolves. */
> +       {
> +               char *str =3D NULL;
> +               size_t len =3D 0;
> +
> +               CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(
> +                                       NULL, policy, TEST_SECINITSID_UNL=
ABELED,
> +                                       &str, &len),
> +                               0);
> +               free(str);
> +       }
> +
> +       for (i =3D 0; i < sizeof(unknown) / sizeof(unknown[0]); i++) {
> +               char *str =3D NULL;
> +               size_t len =3D 0;
> +               sepol_context_t *rec =3D NULL;
> +
> +               CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_string(
> +                                           NULL, policy, unknown[i], &st=
r,
> +                                           &len),
> +                                   0);
> +               CU_ASSERT_PTR_NULL(str);
> +               CU_ASSERT_NOT_EQUAL(sepol_policydb_sid_to_context_record(
> +                                           NULL, policy, unknown[i], &re=
c),
> +                                   0);
> +               CU_ASSERT_PTR_NULL(rec);
> +       }
> +
> +       policy->p.ocontexts[OCON_ISID] =3D first;
> +       context_destroy(&unl->context[0]);
> +       free(unl->u.name);
> +       free(unl);
> +}
> +
> +/*
> + * A context whose MLS level names a sensitivity the policy does not def=
ine
> + * must be refused, not formatted: the name lookup indexes
> + * p_sens_val_to_name[sens - 1] unchecked, so sensitivity 0 (a SID table
> + * loaded from a non-MLS policy, resolved against an MLS one) read befor=
e the
> + * array and any value past the end read out of bounds.
> + */
> +static void test_policydb_sid_to_context_bad_mls_level(void)
> +{
> +       const sepol_security_id_t sid =3D find_isid("isid_mls_cat");
> +       ocontext_t *c;
> +       const uint32_t bad[] =3D { 0, 1000000 };
> +       size_t i;
> +       int l;
> +
> +       if (!mls)
> +               return;
> +
> +       for (c =3D policy->p.ocontexts[OCON_ISID]; c; c =3D c->next) {
> +               if (c->sid[0] =3D=3D sid)
> +                       break;
> +       }
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(c);
> +
> +       for (l =3D 0; l < 2; l++) {
> +               for (i =3D 0; i < sizeof(bad) / sizeof(bad[0]); i++) {
> +                       const uint32_t saved =3D
> +                               c->context[0].range.level[l].sens;
> +                       char *str =3D NULL;
> +                       size_t len =3D 0;
> +                       sepol_context_t *rec =3D NULL;
> +
> +                       c->context[0].range.level[l].sens =3D bad[i];
> +                       CU_ASSERT_NOT_EQUAL(
> +                               sepol_policydb_sid_to_context_string(
> +                                       NULL, policy, sid, &str, &len),
> +                               0);
> +                       CU_ASSERT_PTR_NULL(str);
> +                       CU_ASSERT_NOT_EQUAL(
> +                               sepol_policydb_sid_to_context_record(
> +                                       NULL, policy, sid, &rec),
> +                               0);
> +                       CU_ASSERT_PTR_NULL(rec);
> +                       c->context[0].range.level[l].sens =3D saved;
> +               }
> +       }
> +
> +       /* Restored: the context resolves again. */
> +       {
> +               char *str =3D NULL;
> +               size_t len =3D 0;
> +
> +               CU_ASSERT_EQUAL(sepol_policydb_sid_to_context_string(
> +                                       NULL, policy, sid, &str, &len),
> +                               0);
> +               free(str);
> +       }
> +}
> +
> +int context_api_add_tests(CU_pSuite suite)
> +{
> +       if (CU_add_test(suite, "values_to_context_string",
> +                       test_values_to_context_string) =3D=3D NULL)
> +               return CU_get_error();
> +       if (CU_add_test(suite, "values_to_context_record",
> +                       test_values_to_context_record) =3D=3D NULL)
> +               return CU_get_error();
> +       if (CU_add_test(suite, "policydb_sid_to_context_without_globals",
> +                       test_policydb_sid_to_context_without_globals) =3D=
=3D NULL)
> +               return CU_get_error();
> +       if (CU_add_test(suite, "policydb_sid_to_context_unknown_sid",
> +                       test_policydb_sid_to_context_unknown_sid) =3D=3D =
NULL)
> +               return CU_get_error();
> +       if (CU_add_test(suite, "policydb_sid_to_context_bad_mls_level",
> +                       test_policydb_sid_to_context_bad_mls_level) =3D=
=3D NULL)
> +               return CU_get_error();
> +       return 0;
> +}
> diff --git a/libsepol/tests/test-context-api.h b/libsepol/tests/test-cont=
ext-api.h
> new file mode 100644
> index 00000000..fb5ec841
> --- /dev/null
> +++ b/libsepol/tests/test-context-api.h
> @@ -0,0 +1,10 @@
> +#ifndef TEST_CONTEXT_API_H
> +#define TEST_CONTEXT_API_H
> +
> +#include <CUnit/Basic.h>
> +
> +int context_api_test_init(void);
> +int context_api_test_cleanup(void);
> +int context_api_add_tests(CU_pSuite suite);
> +
> +#endif
> --
> 2.56.1
>
>
