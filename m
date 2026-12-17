Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530306;
	b=X/gl7v78ES6vm56xcyVDeBPxcwV6kTlBzK0u5d2ZYcgzy1xNI3RtJcmUCBSShk1akq8f
	 H6449U/Bz21N56NFqdmm88lBvjbdpJLCV6HZKAef1Fngr287KAaXF2veSLhVLS8q/Mb8r
	 NJY3HAM7Gdq36bC5jlrvmgzxb5oOe6T5/PN404bS/U8XK9vVzLQM8rlo/jmYZPeoBsgtE
	 2xGzkEyP0YD6yRKy6KdwwsMS0Ky9/T6IbzxboiMRJ29BNyuyItfIo9vsXiaJNUbrjjCin
	 nqCszQHqfE0AalCsAD5zSjL0MFQ4+d2K0ZI49MUJffJLC/cxMX1mHoqDm7ypjkHCKFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ya2Vltw1SPEkJFTI1gXz/IgZaKBkERdaQCyCf9Skvcc=;
	b=LwAwM6oggC/xFjIhuvzhZk0TxpQH7sIY0xpajheOAR2mjAjmQ/enk51Mzz4dLpEGFMy3
	 oRYQ1uW7kXiDi84CQtRAFZNl1X99Zb6zTC79RBiR8JSvVEPV6++6sA/b4f6SoqbjXgMeW
	 WUg6b+MZ8zRavcvaWJ8SqJ+434CLXXrYU92hxJbHgTTnuYbMpBRUvknsy1bzSuWUK7jJK
	 UwQQnD8LcGbm4wDRXN0BJG6mhUqyg1bph+SuS+fFiP8V57ooK7PIkmk5PPzK8qhEPexZJ
	 meYFdyYr9Ztjlomu0HKZE9MQR7YQjFvm6ZaHG4B3FuAK9plDmBoJaGVwU6109PFw9ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjigQBT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F15606A32F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 17:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F15606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zjigQBT9
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680c0245f7eso711037d50.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 09:58:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530305; cv=none;
        d=google.com; s=arc-20260327;
        b=agjfO89NXwJG+PuXJdGEdT5qvXHnWCHlQhzqcfVdtcp3CFShwS96g3uC86hassR3+j
         FGhU9ntYad0pQXx3jH49ldUAgbL8UWn1m6SSn3/rO1MGgYrNkyX4DzX5C1bi/bw+TAwQ
         rhlZFOFrqkBXeNL0r7puQowU9tkRCKnvihc3qVLpiobW/0m/JkfjhwLt6FLFnm05OnEU
         GCDNBJBQy13n+jUaZNVI4z0bbY0OC+GrunsGocB+bwcNbvCGHP43oeKFkuNipyCfSsVX
         Q70/Zx0464oKgT3NYbAECgJVzPwDQ4/ZsVIj53xp5Tm2XLBwfPXI67GrXEAdRkKtHHZm
         dhew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ya2Vltw1SPEkJFTI1gXz/IgZaKBkERdaQCyCf9Skvcc=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=KF6sn7K3oWWUHx06ybIEJ+z3t//5K7PAE+7JjoARysd49zyZ6aEQIJ1HVgMBX6RZIU
         Nl4pSGkClV+O6zzS6XMbVESL3dnJ3F5CGw0wazW299MtQ+w2KpJlIZqrkoY6YsguVPA7
         9MpMQHtEHh3GtnuJUTVmIAJTbf4dBUiktnyEoevd0PeegaKfzchNavCMlGcrkX9DFR4Z
         44o0HHS+JlIhK3x1iTMoiRhZyc9JJ+3SGb2aI3HnvSE76GPnGLS2hGbTvg93ZcThVH0y
         DRAMiXZTa7cG6bxr5YFEsxTz4f4wv3Pfc8pYcZWvuEIX8ynqlM9KUJZOgyxvDBdBowYB
         M0SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530305; x=1798135105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ya2Vltw1SPEkJFTI1gXz/IgZaKBkERdaQCyCf9Skvcc=;
        b=zjigQBT9+fO2KfxpX3ID5I1yw4KMt5LhIT8bmg0l8V5VgO1sjtUapOBlIqVNi4jClc
         8/geDtLk3pV5/tu1/IQSgkQin0KrzEh+8RFL+6wdAjim6VF32/feKQLQ8v7L6ZUx4GxK
         0vbMJvVy5HGNL+voNJ0EgD61aFlOQkMBKGcnm0cUK7DpN+N2W3wPNel/Q4BSc7rpc2c6
         2Zhf+2J/O8x0m5iDEe3Jy+IUJ50irBFAPwc1gUO6JuGLkkULy/IBq/E5MiMmZYAEScFu
         Fzi5qCf9TOMD3TwL5bRGDCR2N/KwG7Pz3UcpcMIkfqMttNeK3yshY/WnyUiTKPyBBlsj
         bJPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530305; x=1798135105;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ya2Vltw1SPEkJFTI1gXz/IgZaKBkERdaQCyCf9Skvcc=;
        b=vlZ5pTuMjPVr6yRxKrSoczAjUbLlb37Sy83cf1L3AfcbE6LaymdhQ7BW3Nog6bOyh2
         EL460YtJxRU9Abym+QMUaL6RWhFpcAYOHQgIRcwbcij1VEhU6fU+RMt8wBKVEZFDu0JG
         BdBlQ4ewsExTyNgFl7z7jwK0J45rienkt0PTs465XLEQeZ+XqWqFfYRWHLwgqQ4nRRJy
         JSnQBhYR1MFZLrWIGfJ5GlCf9mpP+KZJ99wuuoV8b8z4T+uqAdPUmdjnFmS7opNHsoCf
         MMocp45tWYsTo71rlRjrLfZ3eOV6T8Azwbu/hSGSYSUTVfvodbQi6tLUVyylICC4qc/k
         QrJA==
X-Gm-Message-State: AB4q+uG3rhlvgAcHfs9p/A+zdcK/kQeFy42I8y6nshuOKhVhOAJcZacP
	Zl4Aoms74LoxydtJy6WRFcge3TvH7jm/p728ok8sAkWP0//83RZ2u5/PW/PLvWj53Lz68JvRm1u
	5YuRV9vEOCH0D8xJFJckXA7FkOkQ4e+7rUi2i
X-Gm-Gg: AZFdTZc66DOKq8alh4REb74j7eQIATctAJX9kbG+iBn7K8gp4tIbNHljJ+dQPxaBYRi
	t2usdrMrj4X1iXraIZDz/sOFK5nRXQ819D0YNSp4CLKPDQFOGLiTyo7lLtxvWPZTD5s59K54MDb
	QIEff8gdVZShtORPg/JgrRVBVcbA5KS71GzEEAR99fk2uy6Xi8m1w1eWKoihSftGuQ+3SZNuB2o
	DtcIGPVECbx0BU9CndV+IcUyk+DkjVL5NU/330qobduGehUrzATEcf6NyVWscHQdmI5T7auCzEJ
	uPMBhVK07yrD9gax1QQsLoLrb8BCefql7tD/E4G7POZDvlfHbLGaOI1eGyHcVmftQvvVm34SRLC
	Vsn7rAj8xoX00FsBX/Vlrd0tFeleoKQeJgzcB1JB++I5/p0oIhpemWgT2jzJIsFY7kfPZPpUAPS
	Bf7JtW5z/w8PsWSFPvLeVMPr6RISCw5hsZyBGvr6BkAAyKcuWyY7LZPMntbT9L/9lReo9/vO9yw
	Y4Ch56ah718NdQ1+WlbLyzBCideoQ==
X-Received: by 2002:a05:690e:474f:b0:680:b70d:3535 with SMTP id
 956f58d0204a3-680bd5adbebmr823102d50.51.1797530305052; Thu, 17 Dec 2026
 09:58:25 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225515.837661-1-jjanasek@redhat.com> <20261216225515.837661-11-jjanasek@redhat.com>
In-Reply-To: <20261216225515.837661-11-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 12:58:13 -0500
X-Gm-Features: Aa3M54q6L1jVm9OsipGavsuVqZ6jmfskMvVyarZPkep_5I7kST7nNx14wqN0ZXk
Message-ID: <CAEjxPJ54=pX4YvcaFMiq=+MFancv6F-h7Ztt5-adZC8sfEQFJQ@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v6 10/17] libsepol: add context resolution
 from policy values and SIDs
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_values_to_context_string()/sepol_values_to_context_record()
> to build a security context string or sepol_context_t from raw
> user/role/type values plus an MLS range string (required on an MLS
> policy, absent otherwise), without the caller ever touching
> context_struct_t.
>
> Add sepol_policydb_sid_to_context_string()/_record() to resolve an
> initial SID to its context in a given sepol_policydb_t, by walking the
> policy's initial-SID list. They use no process-global state and,
> unlike the kernel and sepol_sid_to_context(), fail for a SID the
> policy does not define instead of reporting the unlabeled context.
>
> Both resolve through context_to_string() and context_to_record(), which
> check the indexes, the values and the names before formatting since
> "libsepol: fail instead of crashing on a missing name in a context". A
> test clears, one at a time, a name of each kind that an initial SID's
> context uses (user, role, type and, with MLS, a sensitivity and a
> category) and checks that both SID-to-context functions fail.
>
> Move the basic Flask types and constants from
> <sepol/policydb/flask_types.h> into a new <sepol/flask.h>, which
> flask_types.h now re-exports so existing includes keep working. This
> lets the public context API be used without including anything from
> the policydb/ subdirectory. The policy file magic numbers,
> SELINUX_MAGIC and SELINUX_MOD_MAGIC, and the include of <sys/types.h>
> stay in flask_types.h, so that <sepol/sepol.h> adds no unprefixed
> names.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/context.c b/libsepol/src/context.c
> index 45448683..a70bff35 100644
> --- a/libsepol/src/context.c
> +++ b/libsepol/src/context.c
> @@ -369,3 +370,203 @@ int sepol_context_check(sepol_handle_t *handle,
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

On a fully loaded MLS policy, both sepol_values_context_to_string()
and sepol_values_to_context_record() accept "s0-s0:c0-not_a_level" and
return the range "s0-s0:c0". The value prefix alone gives the same
result; "s0-not_a_level" is correctly rejected. The existing parser
handles a '-' after the high category as another range separator, then
exits its two-level loop without validating that tail. Please reject
unconsumed MLS input and test both conversions with an extra separator
after the high category. This is silent normalization of invalid input
by the new public calls, not widening of the valid prefix.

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

The MLS name guard in the formatter runs too late for this call path.
I failed just the sensitivity-name-array calloc during a real
sepol_policydb_read(). It returned -1 with the user, role and type
indexes built, and the sensitivity hash populated but its name array
NULL. With USER1, object_r, TYPE1, and "s0", both new value converters
segfault in separate runs; parsing resolves s0 by hash, then
mls_context_isvalid() indexes the absent array. Both calls succeed
without the injected fault. Please check mls_context_in_policy()
before this validity check on MLS policies, or guard the array in the
validity checker itself. Exercise this case independently of the SID
renderers.
