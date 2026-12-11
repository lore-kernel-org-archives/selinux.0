Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011284;
	b=Gh4GOTO0WUxsCkua5vckkMu72oHjQEz4wzwnO2y8yHJ6AWklyAvO5px8tappT1zWi/AN
	 L1V+mMm82etCjHbPtpzSaDCvFmVsh1AuweVUqWka4jBkeO3TkkzvQaM1mqflTU9+N06Ro
	 vbw3udiDucX/bHVd+Iqin9m47iJAScgF7UyBOjLZqVcA1d794d/SYonxDvJFfXu06Iq8N
	 bRDobwswpuhSo7bl3FYRUIVd5aImZn3DrPlRhgisNK6wY9Q613nYUQsRr5hzyIESdxUH2
	 HRBJUNiRfUu+Rhg5Ka9DejCli9cnPWNR+nWdx6EcwU1tTtGYv77UMZRGbkLsDND9jUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GekzRbCEjTHi7NpcUlNEk7rMpoo4uaIb+va2dg5E1FU=;
	b=gew5xpM20sSEVtmiiZBVpgOLeKCPYwwvrtCzr/jAZH9Uyp171pKRJcj3Kh6v6O4d1uSD
	 J+wuqAbxRtmWAiXBwvlJ54SFOt6d4wf6qtMDIe3f8gf60kzcWI924Kg6awt+gzb4Cvqhm
	 fN1RuHwQfjZU/PbIedQTEI1r9iFGOig+GX8XIp6VF9yN6ljbedZU6vFYabZl01gKfq0oh
	 5EC7Qkfyb6pZ1MESLV2sArYlCH2w3ARIDN2E71yihOKw/BHeuaYo/rTm72bMeOBEtrVH7
	 lp3HMVPkk1FE4STr0OYBKzXtHZQ7elIPiNXWwq4peHZGMX22/KPcLlF/hKqxpEMJHGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdrNxrqi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8973606A329
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 17:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8973606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zdrNxrqi
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so10208517b3.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 09:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011283; cv=none;
        d=google.com; s=arc-20260327;
        b=RVBMoEQnKUDKfzIvz2DI40H3aLTOdkDNKhD4wTnFIW77ojCy+ufvkuRcRYA2Qac5F0
         FAMqE/Soa3iah9n7yrukJaweR33JLSbTDF88fOx2wbkfuBG54Q6HpNVr+uGgEUfOpJlA
         bCW50YbfCALm2ybzH4PIFHlCZR/dZ6U5Mkt1lgedSPX0dqgr/xDXiVxer0SEwuGrAsNP
         u5SZ+dLrIYoK93U0TgxdZs+f0+8WrwXiBcxKoxw8bWUUhfwsOU8Cs1/kRfsTZRGd9Oms
         hfPsJnfardt/N7ypR4T1ToAfqAkTwuLTGIljvzY+Y4U+rYOOICSMrsNmZGJg+jUUDVQX
         h36g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GekzRbCEjTHi7NpcUlNEk7rMpoo4uaIb+va2dg5E1FU=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=YGof8HD0+SEayBzF8VZFDp6XhvFCMWkMAAM3nfz1Gz9Hevbimx5fHlK8yMtHvkZLO1
         lZjUSrllImfCusmHLk35VDNsO90mBNE9oAlb9qO2/NVgPSfNczzq32Ed65pWfWGMqpZk
         aN3vnwKH4RP44kv55+0IKWXzvELv9CGtRspa48WN6T+vPj7uCkc4LpkNXdemgg4cOWL4
         aDVXQs6rVepSWJtYU06YzQvpn/NJRfLBrb/lhJBDH1LCPqaSlmO3uTcN2ZGV/f0W/Rem
         Bj40UY8bxKaXxq0bmCSistsqbh6qP9IQh0SPYn9OftpC7mjXWwdiod9sO6FSPgBbAzRi
         c+Tw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011283; x=1797616083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GekzRbCEjTHi7NpcUlNEk7rMpoo4uaIb+va2dg5E1FU=;
        b=zdrNxrqizqjXiSjMcm1xj0NX4smx82LbsGfdrIM9BAKC+F75vAguLZA3qM6fs7hyaI
         ESM51kO3/1RD+NBfFWEyTiXb6qfDcQLpVRIvZFzfeGh1v/qdi9xqlDy+tjY4+0xceFze
         k9FSDpNDEuRd9yz9mls/g1yxyI8JEmC1BinWvDWQI3ptgQUKtmahTRL9Y+JT3b3Tlf/R
         tQ0rMAmNN3bVLxqM3fsiBGB7p749EoznzR3hZbrRppuJyGZivUF2XR92wJhup8aWuoYc
         wiANd+oay3sndxP+HTW0uPKkPFfxgLh22tBXHtoiow5d6wjgWaL2BCSdfjcGNHnKqKIS
         ajgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011283; x=1797616083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GekzRbCEjTHi7NpcUlNEk7rMpoo4uaIb+va2dg5E1FU=;
        b=DcLmipx16VpSNRsR6s/VmAI12148PWmuMGMvGptJ6iGQVgTYrQFcACMqoH2qT9Se8P
         u4gaVVyWT5CwKxaZYUO16N8K5k6exwYhbYbgwU+qouLyZJcLGFR2+SWM8ZHX2ob/8/8H
         gB2zPnz3nuSPaH2kFDWTrr7vjKoo64wnWYzo18cdzbKMyYO1W4oyyyGFWEA6EOk86Osh
         8YrLAztntOnAJoDcNcrRqLmxA1inmpevR9k+KkvJBK419nGv7tSZtA2+6LXjt0fOlcFu
         vd8gA/6+RG5InP51pRf3UQUtCCgy4jUzW8CRyJ/l8RZm3vVD2QFsI6SOb7BU80X3e3q0
         ZVCA==
X-Gm-Message-State: AB4q+uEIsmiBjgfBGkJlazoeAUdYk8mqYGwyncCtUyNo1vXlLq7MzY6D
	M5z0BgAzy5ArKi8HEJ0mypAbITvfHTfBVBRH5htE/sXkf/JbM2xp7fdiW2Hgqv21RrcQ0WmY3zW
	cpQ8guSys97cKGeoyQmrLbd8+IS2tFRI=
X-Gm-Gg: AZFdTZe9WFdG9C2I/joBpojFCMw6tW4IYAiC6aiC1k0VhQRRpyuVaCxPTdSTZhCt8DV
	Rph8O+nXO1/7LdQWeL4DtCm/TJdWHnqG/oVK/QKg9AQZr/PnUlFPzqMdwRj1js++NqTf3Q+v6iD
	albeSHUDSVj8lDTzD7tgw1SaBgff+TtRsGs597ToDuDwbayXfDapavelRC/wxVnu2Nh61TkS4Hc
	eyqT0wYH3mumcuG/K5Ixk3LjdzP6Yiv0WY0A8kx6aMcdKCkSR4liqpSGebIQBr975tlGcB2BAeH
	yJBp4cm5rY83Sisl+eYmZJk5l/yg78KHjJPpttxbTB6DTFlKUWdYkLBEtWLMIgGgnX1heKMtyDf
	BAcysHiSACIjJwFL208Nk/5JB+cuTQPTbHfnN6ivR593g9xVthULNvQjIfri6KoDyztiNSllhYz
	8Vvkb9iuoCfpPEGHXH6xTdSAc+Sdr2tCBJ0/pIqIOcG8E5eOkdNyatmeF7AjbrJs7rlZOqTs9Jr
	3fVGa1k
X-Received: by 2002:a05:690e:400d:b0:679:90f4:3227 with SMTP id
 956f58d0204a3-6805e446781mr26301d50.0.1797011282589; Fri, 11 Dec 2026
 09:48:02 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135105.905254-1-jjanasek@redhat.com> <20261211135105.905254-7-jjanasek@redhat.com>
In-Reply-To: <20261211135105.905254-7-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 12:47:51 -0500
X-Gm-Features: Aa3M54qUxW5ntBE8nmPsUZBwSAmlpJS2d0Co5ObHL8PPDJ2pP_mEi9RH5Ncvb7o
Message-ID: <CAEjxPJ65jDwM+6NF_6dcsn7iNuw-r+dFF=yj59RMCKd6HkY3BA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 06/17] libsepol: add public role record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:51=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Introduce sepol_role_t with a getter/setter API for a role's name,
> type membership, subrole (role-attribute membership) list, bounds, and
> flavor, without exposing role_datum_t. As with sepol_type_t there is
> no accessor for the numeric value, and no accessor for the dominance
> set: dominance is unused by the kernel policy format.
>
> Add sepol_role_iter for iterating all roles in a policy, together
> with sepol_role_count(), sepol_role_exists() and sepol_role_query()
> for the usual lookup-by-key operations, and
> sepol_role_value_to_name()/sepol_role_query_by_value() for resolving
> a 1-based role value.
>
> The bounds field is carried through the record and the iterator for
> completeness, but note it is not reachable from a checkpolicy source
> policy: the grammar has no rolebounds production, so only CIL sets
> it. It is therefore exercised by no test in this series.
>
> role_datum_to_record() checks the type name index at the point of
> use rather than up front, for the same reason user_to_record() does:
> a role with an empty type set must stay retrievable on a policydb
> whose type symbol space is unindexed, or count()/exists() could
> report a role that query() refuses to return.
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/roles.c b/libsepol/src/roles.c
> new file mode 100644
> index 00000000..57e29b78
> --- /dev/null
> +++ b/libsepol/src/roles.c
> @@ -0,0 +1,328 @@
<snip>
> +static int role_datum_to_record(sepol_handle_t *handle,
> +                               const policydb_t *policydb,
> +                               const role_datum_t *role_datum,
> +                               sepol_role_t **record)
> +{
> +       sepol_role_t *new_role =3D NULL;
> +
> +       if (role_datum->s.value =3D=3D 0 ||
> +           role_datum->s.value > policydb->p_roles.nprim) {
> +               *record =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       /*
> +        * A role record carries its own name and its bounds role's name
> +        * from the role reverse-lookup index. Refuse rather than
> +        * dereference it on an unindexed policydb. See "Unindexed
> +        * policydbs" in private.h.
> +        *
> +        * The type name index is checked at the point of use below rathe=
r
> +        * than here, for the same reason as in user_to_record(): a role
> +        * with an empty type set must stay retrievable on a policydb who=
se
> +        * p_types is unindexed, or count()/exists() could report a role
> +        * that query() then refuses to return.
> +        */
> +       if (POLICYDB_SYM_UNINDEXED(policydb, p_roles, p_role_val_to_name)=
) {
> +               ERR(handle, "policy symbol indexes are not built");
> +               *record =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (sepol_role_create(handle, &new_role))
> +               goto err;
> +
> +       if (sepol_role_set_name(
> +                   handle, new_role,
> +                   policydb->p_role_val_to_name[role_datum->s.value - 1]=
))
> +               goto err;
> +
> +       /*
> +        * role_datum->types is a type_set_t: its .types ebitmap alone is
> +        * only the *positive* member list as written in policy source an=
d
> +        * is incomplete whenever the role's type set uses "*"/"~" wildca=
rds
> +        * or attribute negation (role_datum->types.flags / .negset). Exp=
and
> +        * it the same way the rest of libsepol does (see policydb_role_c=
ache()
> +        * populating role_datum->cache) to get the actual, fully resolve=
d
> +        * type membership rather than silently reporting a partial set.
> +        */
> +       ebitmap_t expanded_types;
> +       if (type_set_expand((type_set_t *)&role_datum->types, &expanded_t=
ypes,
> +                           (policydb_t *)policydb, 1)) {

On a source-format base the attribute members need not be flattened yet.
In iter.conf, ATTR1 contains TYPE2 and TYPE3. Add "attribute OUTER;"
and "typeattribute ATTR1 OUTER;" and change ROLE3's type set to "{
OUTER -TYPE3 }".
After writing/reading the base, sepol_role_query() and
sepol_role_get_types() give only ATTR1. Linking and expanding that
very same base and querying the result gives only TYPE2. Even
expanding the returned name manually would include the explicitly
excluded TYPE3. The existing direct "{ ATTR1 - TYPE3 }" case correctly
gives TYPE2.

Please flatten nested attributes before subtraction on supported
source formats, or decline to report resolved membership there and
document the limitation.
A paired base/expanded regression would pin down the contract.
