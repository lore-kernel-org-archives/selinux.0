Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530505;
	b=qp7xWT7VdCFiucC5EYezNSNIOsaMo7pHEGA6S9mxU6+h1ArqDU1wjqn1LxU1N5njaEBe
	 UQ0U3KVac5WNXTe4STawl7ntLVxtnvzmZUSyDyWMR8WuX9zqvaSXMNOUfiQi1wvdbikDV
	 iN7aV5uKS1R8MkHqkZXneB2LMrtJwtgmGbEC8WFzCFeb65KvBtZcKRoPztY7FxDbN40PF
	 D7fLeLVLyfCg61TzWI4eg4d03OCbx9l/g4ZwjrDC8PoCryYJPTh51lTqnPSPHFFkRRjZY
	 PptTqcUncoz8WKz4EH3HdiMzW0o36SqkGshIMyzUMJon5uSD3kdfyzYYW1LidkWUDmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=026zdLLEcgoHU3P+WArq+mbX5zghMc2tI31tgq1Y5Qg=;
	b=3L87QAmBNdnh/sMSXdByA+uFzhmtd1l51xk+QA89FNN8/8esNdBna8x45eS1+qEXV5p4
	 8jxUvi1qEWEb6kVOTpIgZtm56uvB0mh5DnRsQgEC4lmEf1RZMVSp8PbvZ19ah7D+xYoyn
	 E0zvUAzHrUSxhKTyeqkAxbWFSADRzBQZSTVDYd4xvvjxYuJDWGAhqM/pxZ/DsgiwmeE72
	 dJs6tmRDi5UxdtrtwakeLqIruxDlghepyIu6DZGOTSDbUd9Z3kZlAi4a+cMl05CRR4r99
	 KkqywSrqHDlgdJ6FLoAjl859dguUBnXnLDeVLlAEQOUKdDGCiXrrPTXrhaOzWiwfD+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPAiTJ7o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A755606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A755606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPAiTJ7o
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4e2fcc300so9048707b3.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:01:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530504; cv=none;
        d=google.com; s=arc-20260327;
        b=D1Aj0SiwFeBznpa/JW7NZWdeUBLuUsnRyUBiu9L/BCMA1hbvfj+3mYWdjjTpiPtCcL
         gyJ2CWWiMlWtBd8m2Ds4J2FBfmTQMzlEVmKBWlrgDCIM2KcGpdYcZo43+MciMK0k2w7v
         TSSPLwFNCSQNTjyLvmE7bFOzdWhXVF7uVkY/+/8mqjPN9lbeEvqH9AXQ/dwMO/eQGrKh
         o6EkVPPtnz0yPS7Q+D0VgCrsVOYP60NIVOasOW3x+/eS8PUMzw8/MGlRh9UL8s+DVcYe
         4NMOkCrSTEW6b7XwT02WRNZaMyTny0t1ZxPVbsX96ZYIy+nWkb/XPctAQN5+FxocSoVo
         Dz2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=026zdLLEcgoHU3P+WArq+mbX5zghMc2tI31tgq1Y5Qg=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=K0ILyOVa2qwh4DeeAKii7+o0nVl6svuPPvqzDAcjCicE5ttp104HYHltNar9PCbeGE
         uCt4zojvG4gOZpVwmRIUou7ItL9epJe1FN9Chvg8yzK7o+9/CCGWoPYs5Cu0zHd2Skxh
         hAhXoKLiSRYzGkmIxORguqVBGbK/ryTBN7WLNQgqv+j6gJ6U3Hn9rfDijNpnpJVteF3B
         yb03G+2EyZVpbXmpcy/HWHsLx0jIDaZG1w4tABUYhS+UaRp58+ODT+o6EYmwgrnIYzyY
         HBwjHHu6TuS7VWYR7C7NR9n+lQfkTlkLXqgm5QLPeXs7UT6157wWQVBYyimrjXNtSAhg
         gNtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530504; x=1798135304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=026zdLLEcgoHU3P+WArq+mbX5zghMc2tI31tgq1Y5Qg=;
        b=WPAiTJ7oHuT0Fx0LjnYE9wLYgBdCHAay4yW+9qGcbODrgdrWqF1Synd2YskulLBSTc
         BAjVkS6yCFuCdUD6yVvzsgKl8dJngYmADBoIDpjZmANqt6d6w3UnlKb6Jh7BMj+URjOA
         TCVK2PlQ86dQjsMm70VAjD2uCK0x/44fZXAkxO41KHmcUFeV8FtU7X88E7bGhwY0I3dH
         cCtfXJ0X9vd179WtjCLthlIGbBUG8Snoi1hJvjvrm2R1ctPYCg3kMWXn5JRZLA63xZ7L
         SZdE+s1K9C9EnQuPqkOrIunSF3pg/vUY6EQNl61jFJ+9rxxlaBBIqA7LTxXf+dg1PTII
         soIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530504; x=1798135304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=026zdLLEcgoHU3P+WArq+mbX5zghMc2tI31tgq1Y5Qg=;
        b=WS/BKGUV7GoXipWdM0h0Vrp9PL1jbBLU1EbkH0tEfzzixf/Vkpjpe/GHrCmFs7329b
         Lzh9F/H519axJIULrKsN//GuPJA7/HH5etCLosMJSYQhhuilJwU1KMdf0DyiFsALu1YE
         FnOxENW+6r6euSf2oREmbICTtSvtCqosCdPlVsAHonHfBdtfYTTNIC9/I2Jl7QLzjnpy
         l9DbQke3ccg1TehoYyGCD3lb2CRTCWrSi5IVItpDTkduJvAgcmnCzIsfZtNt+BFMOsAP
         6tB1lDFrP71jWfMQzkC5185re1dLFoRIV+oIePGb83unSeIIo3XudEyIg/c8X7+b8DdX
         cySA==
X-Gm-Message-State: AB4q+uFDZ5gxAD61kIywaSDzjlGhWanRJAZc/4UG3jE1BQfh/G/FLOLX
	8ND+zwdfHvnfxe/LQpKMEdLd7BB1f7Kzwgxs8iBNP0VMsHFzwkKHAhdry2qnh5oc87hMDmHIcKk
	9nNsXnwgyHBdLxZwlWj6N3QXZP8BkcXZpPuCoHWI=
X-Gm-Gg: AZFdTZe/+oMXVDtP0hdWnH0NF1Z4FW1NPQ65+EYO/VZuGNq55KbfpFqNHOG/aZRQ7/+
	I0AzWcWoGBxUurKe8bnMZ6bnMoIU8qnD8FC3ixIFqroDVdjyXyZnq4Xi07bGpqGTz7/20Xazv79
	rw4Nkfqh9HmZkDfYHZ4O3o6gGE+f/KWWc3pRi4hKrXXZaKCpK3iiwWVTJJeucQ553ImQHcAnLz2
	cYsz33Gc9P8XaeLXqSCB+Vn7Drn4+fb1gCphSyoVE6plrIlzjzDK/qy6Ghg86KzhOEJK6WK7PfC
	l2+86l3Sydz8pmlRd0gVbFdZckFZXONZ1nUmNw2nSPlrqtGMrKmEGP78AuBthEewz8Pp04UhHNh
	yfrCj3DZvQZwvc0jggwkAbuTt3Vhzf6JHkes5WmWrpe3YSvgCdT2nRfzPDal/e5w0OMVQ8MKMk2
	Fl3Cim9VBlsLbpiKrJO7h7AX4i0n5sqFbnf22GTNe6dytfKv/u8XW9LQtO5k5XcOp30MaBRamYX
	642PPmY
X-Received: by 2002:a05:690c:c14f:b0:8ab:41a5:63c with SMTP id
 00721157ae682-8b7d8a415bamr7421367b3.108.1797530504314; Thu, 17 Dec 2026
 10:01:44 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225515.837661-1-jjanasek@redhat.com> <20261216225515.837661-12-jjanasek@redhat.com>
In-Reply-To: <20261216225515.837661-12-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 13:01:32 -0500
X-Gm-Features: Aa3M54qn0YtKjnPQAo_mCDhgD5Mx08pIwZ_uKWtXxQX_aRyag8GTziYgXkJxaXc
Message-ID: <CAEjxPJ5iCEagPLF3Mxh3mmBfK1d0gqP8arK6V=fPkgzqSLoZOw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v6 11/17] libsepol: add AV rule,
 conditional, and boolean iterators
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_avtab_iter for iterating AV/type/xperm rules with
> source/target type, class, and permission accessors, plus
> sepol_perm_iter and sepol_xperm_iter sub-iterators for decoding a
> permission bitmask or xperm bitmap into names/values.
>
> Add sepol_cond_iter, sepol_cond_expr_iter, and sepol_cond_rule_iter
> for inspecting conditional expressions and their true/false rule
> lists, sharing accessor helpers with sepol_avtab_iter via
> av_rule_internal.h.
>
> Add sepol_bool_iter, sepol_bool_value_to_name(), and
> sepol_bool_query_by_value() for boolean definitions. They build records
> with bool_to_record(), which checks the value, the indexes and the name.
>
> This changes three existing functions, exported since LIBSEPOL_1.0, so
> that they agree with the new iterator on a policydb that has booleans
> but whose boolean index is not built, as a failed read can leave:
> sepol_bool_count() returns 0 there, sepol_bool_exists() reports 0, and
> sepol_bool_query() returns NULL with success. On a policy that was read
> or expanded, nothing changes.
>
> Add sepol_policydb_av_to_string(), which formats a permission bitmask
> for a class of a sepol_policydb_t, and
> sepol_policydb_extended_perms_to_string(), which formats extended
> permissions from their kind, driver and bitmap, as public wrappers
> around the existing internal helpers.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/booleans.c b/libsepol/src/booleans.c
> index 8e801e9f..3c67414a 100644
> --- a/libsepol/src/booleans.c
> +++ b/libsepol/src/booleans.c
> @@ -1,4 +1,5 @@
>  #include <string.h>
> +#include <stddef.h>
>  #include <stdlib.h>
>
>  #include "handle.h"
> @@ -116,6 +117,11 @@ int sepol_bool_count(sepol_handle_t *handle __attrib=
ute__((unused)),
>                      const sepol_policydb_t *p, unsigned int *response)
>  {
>         const policydb_t *policydb =3D &p->p;
> +       if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
> +               *response =3D 0;
> +               return STATUS_SUCCESS;
> +       }

Same comment as for the three user functions in patch 05: please drop
these. They report a damaged policydb as one without booleans, and turn
the error that bool_to_record() now gives sepol_bool_query() into
success, while sepol_bool_iterate() still fails.

> @@ -130,6 +136,12 @@ int sepol_bool_exists(sepol_handle_t *handle, const =
sepol_policydb_t *p,
>         const char *cname;
>         char *name =3D NULL;
>         sepol_bool_key_unpack(key, &cname);
> +
> +       if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
> +               *response =3D 0;
> +               return STATUS_SUCCESS;
> +       }

Ditto

> @@ -154,6 +166,12 @@ int sepol_bool_query(sepol_handle_t *handle, const s=
epol_policydb_t *p,
>         const char *cname;
>         char *name =3D NULL;
>         sepol_bool_key_unpack(key, &cname);
> +
> +       if (policydb_sym_unindexed(policydb, SYM_BOOLS)) {
> +               *response =3D NULL;
> +               return STATUS_SUCCESS;
> +       }

Ditto
