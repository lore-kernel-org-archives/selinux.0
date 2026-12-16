Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447130;
	b=NQeA19hJaUYT/gNeXMVPzKrxYM5/5mqCVXbeT7YaFPXp6T7AsHIXG+YHSU3+zMQprkWJ
	 thIWZ08lZgfh0lDM7p5BXS8wU7ItdGgSz6o9l5Tb+pc9fUrnwePLYVdEn2xt8vCgMKxvD
	 yS6wiDLfvNbbstx/DT9trS+E2uZ2BbVau/yRtHErv9FBW69E3iTeP1fmuJxsLwVYtTi4q
	 UuuZiu5O+s+Qkbpq8+dJNjWzjs/bhwAIxN2j4LFbCa7mhImMUteYbrKPokm354Q+DUDp1
	 a5L7bC16WJ5LYHHVoKP0kpE+ifW/vwuhedHSiEw3DRD3+23bg4Fh52YjEgx9latULxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=W2dvDwSyCv/uL8E3bcvrl3P3myuZcaO8Itf/tZ6e6kc=;
	b=SGQDjPm1pRUMBY3J0gsbezNN10XyM1INkD1pdAi69HxmMjlvVMYvSv3UKiQb4A7LO1Tf
	 xIEIj6gMMEB7TsBKuB5WrKM4qIa+bcDgLxTT/7KbtKQm3kf31FEwxOC2oW5LWGcTloSt7
	 A5CLLz7JdbMZb+lZKrHv75alPWO2nEW2XpcNPC1McOtFV1B4MlBqbCKruQLHdTCLGU4eT
	 aq3r7NQxL4l4x8/LuYoRG2PU6aSKVNSP6AucOVTI5eUWolAvo+RsVC+TGVT+1UFK3kxWw
	 myOf2Z6U6L7nCePxKXCaYu+L8znqf0iSZVLIuY8YGjYtFjZUfWunaz1XQmQQl06bYIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFWB8brJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA91D606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA91D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YFWB8brJ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b51871c5c4so3779917b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 10:52:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447129; cv=none;
        d=google.com; s=arc-20260327;
        b=mPPsOaBgF1WfN15ASm51JNUGgJIxtvgglwlSvX/E7oFFiBcW2P31G4JV1dNM21LwmY
         CF0s9ylA7jDTmqGpUfESJCsSHCnLTx2adLenbmqdYXtm2h8aAKTL+/JVad0tOohFsceP
         yMceNGvJORaxVht0ty50ia5xbVNgQ/II8MRwa5kj86TgO+NX+j+6zA2UFShz7ZkjzOmb
         LRjU7rHnaTRzMQrZnU8hLfBceRXLrPjXgBP8sLclubmFlcaX8jQeSqMAQIn4yW6LaWgQ
         1IgLM561FsRO6u2K1qRI8Nl2aGNrnPaqqp05DJn50HB1aDYBu4eTFm6KkakniTJyu+Cn
         Fy8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W2dvDwSyCv/uL8E3bcvrl3P3myuZcaO8Itf/tZ6e6kc=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=knRdZW8q7QlQ79HV2Kybe9KbYTHNqnCx67I51OoRMT0mBRcppMLF+CZq9vP6HbX5td
         6poWqmz6vhX0p4kPbjye+/QamDsbxYGj+FBScIU+necdY/0Dw/dDrybwR5uckLQa4+zS
         /5I5+5m84kt6duHe37OAW/fdgQ85YBw0e0N/ogJzFEhaPlGF/XfOGXJzGrewDqUYw5Pt
         vAM8XcutoMAHRg5CJybYNYuAQKugQVnTJ7YTMKAWtKIjS5kanuYQKt9rnAX/1wm6d48P
         5p7ommj2YgKYrpoOx3i7qNp5cMqc7DPyX/Qbbe+faD4nO4pmGip+zVFEfNrQQyzduxXZ
         VJjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447129; x=1798051929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W2dvDwSyCv/uL8E3bcvrl3P3myuZcaO8Itf/tZ6e6kc=;
        b=YFWB8brJPeIuXqqyXgoVL0maEXVAIrEeKDQux7N2dmhGwSUmWkERnlXsGDKLGHfsPx
         3zEjLAmNb5TfJYNjVgyCRkNnENvJVnHvwdWs2ejwLdTtHtFqIR7TqAnk0W9hcci3OMGF
         xCIKDiszZlH0lsQDAvz7ChGbo0NPEMaYTxgCmjIR8QSKfCvHE/4X3iCAHI1fE6NXq0pp
         3KDkxoBbAwKT5yg8EhRtjcIf/y/2oQlc3Kh80w3Y7h82/F6Zzirxs6Zi4Sby/v7zDnIB
         cD5ByrK9S0FGyj6j9WIElK6Gl2Fz5O0JgO83SzvApg8P7kUO1zS7oVdXs71SCaXiCnl2
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447129; x=1798051929;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2dvDwSyCv/uL8E3bcvrl3P3myuZcaO8Itf/tZ6e6kc=;
        b=n7qOcv3xiZ2OoT6wKjOYvmueUzIv1FOFn9V6uhOv4YDOm/X/0ArXWJnbhqd4Bfp+hP
         9nCwWHqMhGiu13wo3mVWOIz4WetjH0DPInQPzw8EYCChPkFiuYEqJP9khUdeaiYiTXpM
         JScQrdKafkYVztWsFi8Dd73LR6VkVUYpq4k5Jj3Dh/ZkbZExFZGB6exCBhqPvtwunW7h
         se5jbGennxcwI1SvCKHelxf/ts8LBu2upldzd4mL6rrQ6eSyaXN318InXye0m0ivkAfx
         QUzzuU7aTE8A0b4sp9aKRuItd3M3Mpe8LP5WJutQpxA4gCt0bPrsD22E08xj1nsRgSYi
         fE7Q==
X-Gm-Message-State: AB4q+uG+iYY344+qiIgXiA7mqe4htaPMvT524I19XIdYVOP94eiek3+E
	wDrOtF14jxTA2B2oH804F5Y1Fr+P5jSm09X5rijsaO48EIFnF2G5V9Hj3XN4lM8RA8IbWUsPjzM
	RvvKp5zTvvpJMVhXKpoffHHbEezHouRiyhKV53co=
X-Gm-Gg: AZFdTZeg/ZkCP4HqLZq9cXzQxGOm8TncR7okAGGj//ZTH4IDfnKZ6ELdiAA4r4qWsuT
	4kPZHhFDgzkxPEDaGTWJVgaZBW+0qFnHiSvxh8xpaLmvr4LXhT06PkzstTLAUVqZJfC1KSidw2Z
	W20rURzepc8AaF4cChnCqnW2ujRiab0yOvarjbpK0s1e1vPDH34BQfvfoqugHDtbQu+A96Ot87a
	CoFvl4i73ThDOe+ztLWvsXiChKDzwr9vRT1pya+/d+H6H++1EEJzbv9Vk8tVw3ymeFnNTg+u2eV
	ZDF/ybhz8lyEig6j7Nd0DxGORkgfQzIFpMk/UvXeJGKq6OFj5yj7ZyGcrRhJ4ZIMbeWnX/J4kM4
	Nhsff82XqWNHzcxqMqwzpd6+8BxGA69OL5xxWO7yTA/bU7o8fgBzZIs5YquYPUUzykKCPbScDyI
	BkdlsoXUlgvuSW6Hdj+67pgxt13DGbYjMMVD/rSkr7KqtvaUR4BWWzrttkGwRjyF1dZsKhAG+YV
	iRFU5hV
X-Received: by 2002:a05:690c:dc1:b0:8b4:f6be:d2b7 with SMTP id
 00721157ae682-8b7ce7e5bffmr4007547b3.6.1797447128706; Wed, 16 Dec 2026
 10:52:08 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-7-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-7-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 13:51:56 -0500
X-Gm-Features: Aa3M54q89RaXFTIdmr8YHOrDxJSTNDzbbkNRHhezp3opCBfvZtFjtCn13_ghcKA
Message-ID: <CAEjxPJ4HACwLn2qDACGN6eUkbHSd-ahz9FC3E7JeCxmgQgf_dw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 06/17] libsepol: add public role record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Introduce sepol_role_t with a getter API for a role's name,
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
> A role record reports the role's resolved set of concrete types, not
> its type set as written. On a base or module policy an attribute can
> still contain other attributes, which only expand_module() flattens,
> so the record code flattens nested attributes itself before
> subtracting the negative set. It does not use type_set_expand() for
> this: that only expands one level, which is enough for kernel
> policies, so { OUTER -TYPE3 } with ATTR1 nested in OUTER would yield
> the unexpanded ATTR1. The flattening is iterative, so a deeply nested
> chain in an untrusted module cannot exhaust the stack, and it expands
> each attribute once, so a cycle terminates. A test checks that the
> base and the expanded policy give the same answer, and another that a
> cycle (which only a base policy can hold) resolves.

That only holds if the policy has no optional blocks, and neither test
policy has one.

> diff --git a/libsepol/src/roles.c b/libsepol/src/roles.c
> new file mode 100644
> index 00000000..eb6a7b94
> --- /dev/null
> +++ b/libsepol/src/roles.c
> @@ -0,0 +1,410 @@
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
> +        * The type names are checked where they are used below, as in
> +        * user_to_record(): a role without types must stay retrievable.
> +        */
> +       if (policydb_sym_unindexed(policydb, SYM_ROLES)) {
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
> +        * role_datum->types is the type set as written in the policy:
> +        * positive and negative members, "*"/"~" flags and, on a base or
> +        * module policy, attributes that may themselves contain attribut=
es.
> +        * Report the resolved set of concrete types instead.
> +        */
> +       ebitmap_t expanded_types;
> +       if (role_types_resolve(policydb, &role_datum->types, &expanded_ty=
pes)) {
> +               ebitmap_destroy(&expanded_types);
> +               goto err;
> +       }

As in patch 03, this only reads the global symbol table, so on a base or
module policy the types that an optional block adds to a role are
missing. With "role ROLE1 types OPT_T;" in an optional block, the base
policy reports TYPE1 for ROLE1 and the kernel policy OPT_T and TYPE1.
The same goes for the subroles: a "roleattribute ROLE3 ATTR_ROLE1;" in an
optional block is not reported.

Please correct the description, and document the limitation as
discussed in my reply to patch 09.
