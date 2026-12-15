Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363806;
	b=pLMP3yeO400qj4xraJ1uS9vp9bCp8SE2K2wxDkautL/b5K5Lj+bjXVBpamXNTpS7bJEI
	 zGVQ64ebd6n0xWkQc0OISgILnT+NGo7McrwKRpCTg/gj1aRpY/OBKDLM+rlNf4Bhulqvk
	 6QS91adbYkI81+RGEomuf3b2ueSJeR9V9t/NLWV71Gy1ZXSmONFLpHc0SeJwaqegTAd2e
	 TEbCWOzpsPamiUmMlgS7qEyPcOvbX5rImAZMmZyfb6z4YmmvuQsf9GPoubDse1SWVCv6A
	 2Q0zP5tLBOAiCHITej4ggKIaXmEupKN47y5rnaVBb5Q3HaGWdn0wAWnqs4R5NseT9TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1HrqLmrCE4H5P/Jl3WC8MJiSNAtoTvSFDNedXF8D0lU=;
	b=DSNkhmBUwRdY0ftUyJ+GkPbbq5+HN3EsM++SVXGGIU5C9ei5HIeVV9azUfFa/EWwIChH
	 GMicYQhwyBUhjDr8mJc00u1g4zPVIPS/RX3cepOV2ADcau63JZ6fsLHNM6ml8J1HkHJTu
	 DktC7wtUxeHD/3xQA09kgH+IBrj8O0rBx4reFH8yUon4eULtcZ9HZt6VaCj9ftW93H1Aj
	 idncM8tKoEfgMcJC1xKrkaIVJQPul08EgF0xy381rBX7uZaAsL6RIw2RRLdig6W7l6FOG
	 l3MPMJXLsmFN5yYa1nyS9srUdQTT6H8J+8wIxNp86Mou0Ro8qUu4Ne+8Xnj17N8AN6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFaff1xg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A87606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 19:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88A87606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IFaff1xg
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4fb5d96b3so14536627b3.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 11:43:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363804; cv=none;
        d=google.com; s=arc-20260327;
        b=czn6KKSJQCkF/gSUwDvmMl0GuZr7WEULl85DQMPceY0x0DXXP2mrHm770qxzhlcfro
         1EAb3WqIqtNRHfxf71+wBC8SFvdTywIEsxajkJP0HejIw6UixT3IYTEkjFVkR4z77gq7
         H72x+MYEnNYmvPiEGgJXOAz3m5ZwdAIebagFkOl+lORY4n9VAsrLQlMI2IFyfyH89dd4
         yWKGV5XfoMUeqrMQZ4gDONBU2guEcf8DJUNlJRYbFIch/qw4b3Rp8UTeMXaF5K4c0iT1
         XnrbH4szUnfjlxeoG6enCv+lM3yByfcAI0HOOYz60ogXuAYEnK53DEyro9Rny9Nk3Ykp
         247g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1HrqLmrCE4H5P/Jl3WC8MJiSNAtoTvSFDNedXF8D0lU=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=bfX1gcA4HhXEmy/8niIfhhPgqDzNfM2g5hAkUzPWoS/uR4+L7XiQtz6sjwkSvDi+hi
         zXfWhm81MKROW1ppHzTMwCgjAoe0666VIusreWO2FKgmYrZ7NvEJd8acxSoi6vd00YzT
         CoL2rE3xZz6oMy3zZYoZ97/ti7EIYmvasXp2z6jVpQ296mX5tvQy90aGtgv+6F6kAdlo
         Wsj2GFwCSxD/n4xA+syngBUhl279cYLbvWhwVfiFW8vlDDn8iDy4o3Bk26KZ9Lh58h7q
         wO3UwFwZ6rInzu3kFuS7ETlksQ3CdlASR6WYl1Sz3RLOP7AGK1xXkvm6W70JhtmKY8c7
         CENA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363804; x=1797968604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1HrqLmrCE4H5P/Jl3WC8MJiSNAtoTvSFDNedXF8D0lU=;
        b=IFaff1xgmXAguy7KToQq9fzEdwPoBXlQhy0KN5PtYqMpbxzYs9hH9MZYtjIdJBuPWL
         161efdNAQstgufAZE52ExtoXZwOx3l+GGNq0Tk3Y0tbBbJA/2MiAFRMBC+o6pmUlJpQV
         q0Pl05oAyqgQSNt1dnDiAV8TeR0abeWekaXNwXH5LZlfMBC0PI0AJvhyqJfclwzEjE//
         eXim9NWAmeVtt31jVzSHgDH5zKFMIOIRCaPLhsGf7H9cm90Nfpd0ASj/NmoeGg26Rwaa
         d75VNs3HPHrcXjO0KLVP+BEqectXiaPrA8kQEvRBtbLb8E1DHRk6gzcQ0eFd3kTk9fOP
         Kh7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363804; x=1797968604;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1HrqLmrCE4H5P/Jl3WC8MJiSNAtoTvSFDNedXF8D0lU=;
        b=df+w8nm8EsJapClpL8XHy0vTr9IxnLbrQbzYwvgmuSYt5sKZM7NUOFZvyfTdzrtLwX
         1BeBjsPTISpTKlmcRMhT04fxFZgXe++4+m4ouCFa82MwHBopl2QXQzN/J8Ln2D3aWMpy
         9ywHG5GX0mFbhKxgknDuZ29JWslD4M4RQyqE83SnJo1tkI7mY1jq/itcpI6wrNkt7Cva
         Mf6YivZ5vMjUt+xMdkE5nsC9xaFU0DbHvbvIuV91N2KHkNFP1NnMr96kHETTWhoIeVu8
         JDiP8mOdGhMZK6eApEK+xAK2olT0lPUMuHxJV8nJFqvrgKJJuVPAwa2sjKYUO1hTWz4f
         VBSQ==
X-Gm-Message-State: AB4q+uE3u6GIc5p4sV9y5Ngui9XGTx+KWrjuZO7qUlHn/Rpz7YFypor6
	MaTA+GM8k3zQaORrv16WgJUTC63ZKbf4agw9wv+HPgRsRyJeoeTyoydlrLzOAwShUxzfv5DGzFr
	FkeTLCAbmANN/uVrfY5wLYZpRd7GzwgUPO91O47M=
X-Gm-Gg: AZFdTZdr+C/yrpQz1KJU/kLdH4P1UcSzlwkSrgECmqyqZuuRWqBwTCP0Y0+95fxhz7I
	WTkSn8Q+H77ni1mZANyJXEsmQ2iOZRMclB1GjRGZInsp0ThYMzmUjKQVI/LOGg5ZL5fXK3ahzr3
	AE3WTprCK+8MCCRPlGo4B4bOwr356nyzwmfbIidoZ95Rqt+Ve0ARvW8B/NHF3UXal1mBGSYJ2QP
	kQ9+x/UyrL838zv2NX9KNf5LMBvsU4K4S3QnAv3NEtAv4DvFofCRb3RQhQiti4wK/Ro5T5vt6Qq
	zlDmAtsYmOexCx+UDwaIlUp6SXsfUGJhZMP2SEC4gHodEb8CkTD7P6fLvC6mndRqkXvR1KHGD2i
	wtJddu48+tiqBXfJwmpwD0gCPa2LcBzpW+JdjEAS+957lU92MVSWnrYYqkjYyn48ykOz5SNUTfw
	xKseo3uMw4917SVlNBVfn389RO7RxcG/AafQhVg1R0GXyq4/zZTVyfvTT1lIEJa/dtoEHVeExvZ
	uOjPu8SeSXryw/I9XC8TL9N+kQRTg==
X-Received: by 2002:a05:690c:3503:b0:8b4:c891:69b with SMTP id
 00721157ae682-8b7a5696287mr15167927b3.22.1797363804269; Tue, 15 Dec 2026
 11:43:24 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-6-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-6-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 14:43:12 -0500
X-Gm-Features: Aa3M54qNruAP5eGCYv3IqWTx36ut1Cj7UIC4nkcpeG2Dj3fybNW5Tp4qShzvCxA
Message-ID: <CAEjxPJ5Wap074SpsU972Y00jxxiGOzo0HkDNU4MzH2_dPG8Stg@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 05/17] libsepol: add public user iterator
 and accessors
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:06=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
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
>
> Restructure sepol_user_modify() rather than only hardening it. It used
> to destroy the live user_datum and then repopulate it in place, so a
> failure partway through left an existing user half-rebuilt - roles
> cleared with the MLS fields not yet replaced. It now resolves every
> role name, builds the expanded role bitmap and the MLS level/range
> into locals, and only transfers ownership to the user_datum once
> everything that can fail has succeeded. Also guard the user count
> against UINT32_MAX before growing the array.
>
> user_to_record() checks the role name index at the point of use
> rather than up front. sepol_user_modify() builds the user indexes as
> a side effect, but nothing builds the role ones - there is no
> sepol_role_modify() - so refusing up front would make
> sepol_user_count() and sepol_user_exists() report a user that
> sepol_user_query() then could not return, for any user whose role set
> is empty. A user with roles on a policydb with no role name index is
> still refused, which is the case the check is actually for.
>
> This also changes the function's success-path behaviour, which is
> worth stating plainly for an entry point exported since LIBSEPOL_1.0.
> role_set_expand() used to sit inside the "is this a new user" branch,
> so the expanded role cache that context_is_valid() consults was only
> built when adding a user; modifying an existing one left the cache
> zeroed by user_datum_init() and never recomputed, which silently
> rejected contexts using that user's roles until something else
> rebuilt it. The expansion now happens before the branch and applies
> to both paths. That is a fix, not a deliberate behaviour change, but
> it is a behaviour change.

This patch fixes real bugs in existing code that have nothing to do
with introspection; please factor those out as separate patches in
advance of this series. Move the sepol_user_modify() changes either to
the separate sepol_user_modify() patch or another separate patch along
with it, whichever makes sense.

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..323e7c2d 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -36,13 +64,27 @@ static int user_to_record(sepol_handle_t *handle, con=
st policydb_t *policydb,
>
>         /* Extract roles */
>         ebitmap_for_each_positive_bit(roles, rnode, bit) {
> +               if (bit >=3D policydb->p_roles.nprim ||
> +                   !policydb->p_role_val_to_name) {
> +                       ERR(handle, "policy role name index is not built"=
);
> +                       goto err;
> +               }
>                 char *role =3D policydb->p_role_val_to_name[bit];
>                 if (sepol_user_add_role(handle, tmp_record, role) < 0)
>                         goto err;
>         }
>
> -       /* Extract MLS info */
> -       if (policydb->mls) {
> +       /*
> +        * Extract MLS info. policydb_user_cache() expands a user's defau=
lt
> +        * level and range for every policy type except POLICY_KERN and
> +        * POLICY_MOD. In a module policydb they stay in the semantic
> +        * (unexpanded) form and exp_dfltlevel/exp_range are zero, so the=
re is
> +        * nothing to report: the record is returned without them. In any=
 other
> +        * policydb a level or category the policy does not define is rep=
orted
> +        * as an error by mls_to_string().
> +        */
> +       if (policydb->mls && !(policydb->policy_type =3D=3D POLICY_MOD &&
> +                              usrdatum->exp_dfltlevel.sens =3D=3D 0)) {

A valid base policy can also have a user without a level: one that is
only required, not declared. With

  optional {
        require { user wanted_u; type wanted_t; class CLASS1 PERM1; }
        allow wanted_t self : CLASS1 PERM1;
  }

added to the MLS version of your iter.conf, built as a base policy,
sepol_user_iter_next() returns an error for wanted_u, and
sepol_user_iterate() fails as a whole:

  libsepol.mls_to_string: MLS level or categories are not defined in this p=
olicy
  libsepol.sepol_user_iterate: could not iterate over users

The result is the same after writing the policy and reading it back.
Before this patch, sepol_user_iterate() crashed here, so this is already
better, but such a user should be returned without MLS fields, as in a
module. Testing for policy_type !=3D POLICY_KERN instead of =3D=3D POLICY_M=
OD
fixes it for me. policydb_validate() already rejects a declared user with
no level in a base policy, so that does not hide corruption on read.

test_iter_users_unexpanded_mls() asserts the current behavior for
POLICY_BASE, so it needs to change as well. Please also add a test with
a required user.

More generally, on a base or module policy the count, exists, query and
iterate functions include symbols that are only required, with no way to
tell them from declared ones. Please document that, at least.
