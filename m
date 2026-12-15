Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359737;
	b=txTFe9zk7UueCMew1sYkaL0t4Q+l+QspZOnQALUMulC+mPwflGpJFXKAdTmbTubiARnF
	 JVm4U2MdWR6Roox9hUhBstOt7xT2ILqUaXymViP4zNVJVI88OxHeWGnr6/EnpcQr8oZhq
	 cgHtuej8lckLEhe0BNkbzNTr9kmy1wrwVqRc6clgvx3WNuQ+1iKQH1AN4v3HccYYDCg8j
	 svu/YVeh1Cj0oPGVna267oD88An+1eSpxFtXjedzyUxPDVbhhUo9P5ZgxgvzhIS+bEIKb
	 y4utR50RwVjTiNxNf8UOFW0YriylNmU4u8iVFmer2oLBwmuagqoiO9ZMaUdmwaK2t+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BmHuRbXK+TSesdk+5iYTAjsUKrVw10qIuvcvbK4ipec=;
	b=YaV90DoMPW+hVCbHmfVchi0z0Iq+Q9EDSeio1l3+Nf6OxTGpLRliFzwXJbKL7KDHf/Qo
	 My/ylQnJuCDoDgKr6xCi+CI2MM5UQT0yzRdCWznZoJKtFsgFznmZZDkKWE/jtRIDFURgF
	 fT0Gv1QnZ1TiAeOo1iA/z7xXTJgZ1kTeaab4kcdl3jz3tRgzFv/tHCEPpWf3UcwhCojXU
	 aGe5AYUL1RgHj4WG/0PXYU2Qb+sAXBkhHUUFjhsTvMpRInw2xia+ZA40ZgDQoi2uVzCHy
	 O2LYiwnhyjsJZG9DK5M2KqsU4RjDUvScP/VpYAxj5OTofvirgWAk9xCe8L/gvZZBoZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWYLWD1S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60C6606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 18:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NWYLWD1S
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb5d96b3so13618177b3.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 10:35:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797359736; cv=none;
        d=google.com; s=arc-20260327;
        b=nnae7LrWhYA/vl4O8krlcTYcqWHtTSpuDyRGpFP8dnXzKUUZ7M16PDOqOn7BzQtIf0
         Tk3caMeZ0f5doBLMi157DCBDWgm0iKQZGHQsscEqGxPv4id1E1uGAI2qMb/DEI3sWOAz
         eewPUErm7FKxBcD9WXnXbcy+vnYCY1mdNrU3htB+dEUGIxM4acjlXCOeI0urRK1ckv5Q
         v5bGcER2NGM3+p4n+l7wMs81oEMdUwiZK6Bkebod/ajUWLPxsxIWxIf5B1FrejniMs6/
         J5aEuy9hmlLRl6feRTMCu56372gcBrcQsk2mLBon0w3zMMJR4C8rVb0vV95LScAPliVY
         3H0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BmHuRbXK+TSesdk+5iYTAjsUKrVw10qIuvcvbK4ipec=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=fSuxxwcMEy9VIJ+4w7VTSLwsSYODF8Fdl7hmMBk9lzngbNPL5oQVYiZP2TrgcLtmCf
         HJQyrwWXjO5Ce/IlPorqulZJbqs4x4FVGVJLz5QBWhKobMxFakXBEFSt4NdlMdyPiXxi
         tALguXg/DsMj0nsyA998BcuAVv8YummqBtiKNNljnBiWd/dyVbMVGfFyZPJDJfvsVqIU
         lEgftcNh0nN0lg0zqU7HVfaXf14eSe52eTg7rIsix5h4zcbMpqrnoh6wAUAiEshv6lZ3
         hMb95oR+uLunUZ109eKYrpvmCIIuFVjad7FqEqjal4e58UOdkqKkq/fKQFR884p2Kh78
         ssAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359736; x=1797964536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BmHuRbXK+TSesdk+5iYTAjsUKrVw10qIuvcvbK4ipec=;
        b=NWYLWD1SJh5er7LW3ogD09oCd0Z6Gc46z4TVecEeOCroc4SOmU1OWBzzTMr7xO1CGS
         qiyCT7OvDBzfJHC/o16HiMA7/oGCsr8iC9XibOkq38tO0zLdHFVdkeitLkeyudnc7W5w
         /WU9kCGjTktlKmeZ/ntZI+ZeJvU1QvGqpplTJ5U2XF8PmxPjqlFAgppHFbg4XYXs79WB
         ui3qM2cx2hUcbvPehwWjkXX9RtrNtaqrvbLScWx0mP6d4N/H5IAuFW7VlP1wbDtSebuZ
         Y1FUI9GQ92JjRfzhA9tIVoKWxm+w8rGb6iaA/WudXBVsahz/8914B2p9QsErf5iaC2zq
         a65w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359736; x=1797964536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmHuRbXK+TSesdk+5iYTAjsUKrVw10qIuvcvbK4ipec=;
        b=Xnb2a6RTc9BLjwD10XTLpRBgvQYvDO6/xs/9GIX+1XkUlmnm/Wbkin4qQpqljSVPXQ
         o0TfGslp8rWhbLlz8HktfZGwFhZhM+TIb86nnd1XOMRhKf25jnRn0KFHTlaz2V5ydTUN
         AjhhiP2VbuNofB8fYJNULGUwklKz30UfkyJ9FfmeGmaibYBEGXU7dGYUujX3mSxprJqW
         9sUgh62KarfM7Y9/vP+8qkWUZsy1YcfqL6Jd25riw7sUhnh7XeVrQEfZdc29TRPGr0oI
         KqPPsWsufolOXSnnSlegr/vxnZ2hGZy+kBOLBx73MSytvE3NiXsk0spzqEQZiuep8cXA
         4sog==
X-Gm-Message-State: AB4q+uEH/TUsf4SmkejfQeaYtvH7FevC6N/hAH7LekVnDLLwkDWH9rU7
	NEZlo/cNO6meHI9jKWt4zFUfkPpCprwbhEnXmjzTe3GHGaNAI6X7GZLcKjOMg6CFgRqRKR4RFuR
	Ux8l1LqaDKjfs6f6SmQH95A8Ppoy03Cs=
X-Gm-Gg: AZFdTZcTSVUEp1DkQV3eqikoW2VyvJLnVchExj785zz5+ekHXPmKgdhjOqKnfcD2ljL
	umhBI/WreHvB8CjW9qw4UCwu3OWQ6AbqzEEfwdcvxvZ/SldNa3hHIkTfjJEeJiFdWJkk6ko8K0r
	uf9JyRKWUt82eN+dwMkhkGSmKtsdb+5XnI/K/nxqcPy3nx5sdVYCuyJWOSLRhLb0/Wvo+Z4++J/
	suLf7nWhlD+jx2V0Rz4wdVxrrMHypk0AxNZlf1I6mg7tGmuAnVYpL7GTtF8V80/KKyf4Lqd9U/q
	yZryICgwMlb7xOgcXzLitpwvnX3Ps2cafFaFINFhNC3yM698MsG8FuPKGty0MIAp6ia4O13HaJq
	owhjh9eRWfA5YUHt0whuTi45lLG+hq2Oh4qsTPSRzLzBHkmHQvLQqmET5azFeCGHt9F16wQDTcR
	RtiHLBQ9D46RakSh8PVDerH/FDy87+Qo8xE6qJQxkkdgXK7fdAKmDLekOrYDVZv48+Sn6AfobEb
	vTBbnBo
X-Received: by 2002:a05:690c:698b:b0:8b7:8d32:d42a with SMTP id
 00721157ae682-8b7a556ad68mr13131567b3.17.1797359735628; Tue, 15 Dec 2026
 10:35:35 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-11-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-11-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 13:35:24 -0500
X-Gm-Features: Aa3M54pDr5AEi_5OiF_MHy4wA0o9Y8RkA0iwHGGHNchgxvhufb_pHnjnPDgTnTA
Message-ID: <CAEjxPJ5dxMCUrO=3owXQ8t2Vtxz4z8yZB7ah5rJd+3VCVW3KMQ@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 10/17] libsepol: add context resolution
 from policy values and SIDs
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:06=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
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
> While here, harden the pre-existing context_record.c accessors
> against NULL arguments, which they did not check:
> sepol_context_get_user/role/type/mls() now return NULL instead of
> dereferencing a NULL record, the matching setters reject a NULL
> record or value instead of calling strdup(NULL), and
> sepol_context_create()/_clone()/_from_string()/_to_string() gained
> NULL-argument checks. sepol_context_clone() additionally tolerates a
> source whose user/role/type are unset, which the port/node/ibpkey
> set_con helpers rely on.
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
> index 23be7139..d72ed5e8 100644
> --- a/libsepol/src/context.c
> +++ b/libsepol/src/context.c
<snip>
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

On a compiled MLS kernel format policy authorizing root:user_r:user_t
through c130, requesting s0:c62,c63,c128 succeeds and returns
root:user_r:user_t:s0:c62.c128. That describes 67 categories, not the
three in the input. s0:c62,c128 is a passing control.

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

The returned record's MLS string is s0:c62.c128 too. Validation is not
the problem. The existing MLS formatter counts a run across a missing
bitmap node; iteration goes from 63 directly to 128.
