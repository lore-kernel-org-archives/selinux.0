Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797529688;
	b=5ZokO3b4FqA4baB97fiPISA/gXXSyAD/T0yyDuZX9dDoySXvhlFvdlFNRK+4a3t5v1YN
	 0uKkZEvw2x4WhOU+E+MrKOHshpk0lQ9RvyHaekBuedQZTqp7iLv2wHkdWSQCmAN4oA1r4
	 /sMyQnIErK0a5hIG+zFkl8xDIDjdkt0C8bW+bznB2bnp5Sh8N0JwMj8XnhWsWA47g2CWy
	 3dytLuy1mmn+PC+onRoHjcg/kYfGwFUtctOvc79WzXYeB1CZR31koovBpWxQVfwkXbCvr
	 crmO2QZAHRZPTfmJ52iyb87lZTwI0L0ty87OyeSNokqkjWaozI2Y9mxqAfGt/HKZqtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oXQXVjrQlyNJ0Mlp/6vSFPCBtnSXZcgplacFw47BH2I=;
	b=xohwOQWycIhGzRsYybZOuuxKkKsKdNWI5WzY8cokM7WRgW1YMafFJLV0Bx0NB5zAldwa
	 +o0bPyPmwU9kZ5NFyUJgbY0bMUxoNdNxx3kgFs0qvFDji8FhwxOLEvlnoyxMtXwv4cjZf
	 yezpn/qC1hTaPPX63IhFYy3ir7x5DYOOUGolK1XWZf4HGS9u5ry+05nihgMLHNsBKvcVZ
	 PW0GpuJlxzYgfWFdE4vUHqyMU2cORBV9OKmddwLQwim4ecaRlcO89OXJFYUlRxafd0oq1
	 mG8mdF2QOB0cG9X6yKh09F23UunVk2zHBrx2yI+vqPFuTZ4TaTkNyNZByvezx3sEKmg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umStxEdZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01888606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 17:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01888606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=umStxEdZ
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7c4178744so11954827b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 09:48:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797529687; cv=none;
        d=google.com; s=arc-20260327;
        b=lMVKjOyBiJMap4KkkMEpcAJY51X5mKH2tyfiUl5u7eloXCqGHWUu1iromKE6IpvUii
         kEgiePTDUEey1NmHbMLaPg7QKePbewJDrJb3atUdvt/hWCweX1lZxngg1wuT06NyCVmn
         nHeHArgLD4/x9ZrKgH2ijHxzmtlskKf6eDgB5JB93+8+d4/po2ASRcX1sUSCpu8w+Xxq
         Nc0KHuMp6/SxNtTgr21MHBrmNCFtBHTkyQZBSJ93F7o+XDpP51ed3EvwrnZtD3uLI7AM
         2AeaZ1EOZ4RqxBySJBippt+DoaKXq2DJJ/igl1dJxbaMtZr5CGfW+JEXkH8YLGO/DVdn
         A1sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oXQXVjrQlyNJ0Mlp/6vSFPCBtnSXZcgplacFw47BH2I=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=L15n3sfun2sQqsbOUmYKBxR1+mQZb9tQVLuPUnh+m54m5b9YWpDI8OtiDdsoCaj6h5
         IhqXd1NxqNu1iLMIefFBi5kn1xAj7qbwMcYldMvB0he2EwvJKq1olp/dtXHNaiQdYrQK
         ools+332qSWFX1h86Pp/j0PtqpA4SKQk45a4LCrfzmOWGPHchseMC92KHgDXw2wCuKAT
         d82HfT9XTeoZy/Ity05T4tEQ3yGrsW/g7IRqY+EzzZvT66qXvfw1uU8B07M5JmQKJ4WG
         BzyW6LwyBzZC+spiT3ramvzCVh4t8zceQDU07UAxFxKs0N7KxnSWb61F8bS4CBl4UUPI
         n3+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529687; x=1798134487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXQXVjrQlyNJ0Mlp/6vSFPCBtnSXZcgplacFw47BH2I=;
        b=umStxEdZFKKEQmSJ0mLRG5ORiqQ2cej27xlPiwcKx5e+eZv106sZ5Xj9H7iZSxYWTW
         7ylJPXDKWYmIac8/wd6EBoTU1kxWCKr1y2SWHOeErtcrQ+KWoIGkri0+9b8EQhC+k8my
         deZDb7HYrSSsmhWbXw3wZGcNpoTNQa3n/rhuX7481Ha52+xMFCfKf/HMGxDHqM2eY2+k
         9OTrJ+JfR3QapzT6vWAnsf3Db6ryQtkD6O9uzZLdnD7UOyi2IdDM10xe9osThpCYShJC
         aqHn4eZuc6TsuhmvWzr24OUbyYzDQeE0wk+PU/AoAVaKwMflHNhiYiLI/doWeVJCLMBP
         DdPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529687; x=1798134487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXQXVjrQlyNJ0Mlp/6vSFPCBtnSXZcgplacFw47BH2I=;
        b=kaV3kTlae656yGl1fGxftky+ZAmUzc/el9R7b9r1gZmUAqgPaidoxYjraeY/y34Dk8
         21lg1aNoTXeecAHmO25e7C0STVpRp4/0WDqa1D5xa8+G/JyDE1OCUCyZHW9QyzQC9nqS
         btz85TvqQGsRVx74mhzNzElXNbUkcnz0aJIz5DSi+KkZfaxs3W/b6Rwjcbm9dhnANbOq
         ha75PO+BMhljwvuZcZMIzz8C1v2XrQigN6GAeKTLqFKPhbH4a/LaRyZI8BRyC9v1lulU
         uXoGysE7B9g0IMlUlU5TtgfQxDpjcYkkeMKI7+MGlghiEegZsDEPXxXG0KjfvFoB62oL
         tuwA==
X-Gm-Message-State: AB4q+uHJueUq3kU+MgezuSD/w2QOkWPQr/iwBfmIILAAWRQ8x015c1ru
	hhrfXVJncfUbT7ufwY6cu/ENBNzY9nDzn4+M2Z1Ws1jrhSnPPYgbiXzNNyrCOF8nN1uSeDzJTQh
	8xH0UEt59i4wI0EjvI009xhUrpL//L6ahGrZIlmU=
X-Gm-Gg: AZFdTZcl/IB8qQ+pwG/R/xYEpk46627RFlIuawgWZdyuVNUVKi6h1jNnLqtTTwnDrMA
	UVlt4o9/atOnO1lkRPe1enGisKkN2gIEcXW3ZmdG1sEvFGZj6a7/5HELuriQWkm5rBbUKIB4t5Q
	ArsmabAWtujpshcZfJnjCjtEytFdPrM+zeUwfJnn94E9uBaUWMdh+9nltOVihdkSq75v42oDD2e
	2kg+aEdz88HwoAOelzzdlKtd4++hDdsWMOhndxOAMuyONFyYVvzxLvs8xOGFSmWIzffU1Q0JpgR
	7yQoSK9QBNPVXcoRLd3UqVix01zTshV2vn1haGooIaSOqIFw6d/gGDKIxTY1AfWZq88RV8AdJGb
	LUsbH9UyGf6xFc8Wm/NdCFatg+QVJhIweIxxDOOszLeNO8jV6LUPUzl/wgREw7vM2VywPFSBotC
	cDDMv+qvOkTZum2ASBHE9naq+kydoFUaNHT1349PGb0MGBG+7cOq4uVZs9PJ0wYkSsZR+JT+1U3
	AVwt8uh
X-Received: by 2002:a05:690c:e299:10b0:8b7:eb6a:4b53 with SMTP id
 00721157ae682-8b7eb6a4c99mr5247737b3.51.1797529686871; Thu, 17 Dec 2026
 09:48:06 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225515.837661-1-jjanasek@redhat.com> <20261216225515.837661-6-jjanasek@redhat.com>
In-Reply-To: <20261216225515.837661-6-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 12:47:55 -0500
X-Gm-Features: Aa3M54qCtsxbKjmsWbTvuG-P9w7uVOcLlj35a3ArndrrDSgiiz-Y2KJ7Egg6vo4
Message-ID: <CAEjxPJ6Sk48XN-1smO2QQUMHFjUPUVKsjLpNQVYFa-eomEbAmw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v6 05/17] libsepol: add public user iterator
 and accessors
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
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
> The new by-value and iterator functions build records with
> user_to_record(), which checks the value, the indexes and the names
> since "libsepol: fail instead of crashing on a missing user, role or
> boolean name".
>
> This changes three existing functions, exported since LIBSEPOL_1.0, so
> that they agree with the new iterator on a policydb that has users but
> whose user index is not built, as a failed read can leave:
> sepol_user_count() returns 0 there, sepol_user_exists() reports 0, and
> sepol_user_query() returns NULL with success instead of crashing.

The last part is out of date since "libsepol: fail instead of crashing
on a missing user, role or boolean name" fixed the crash already.

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index 026a849a..13722c02 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -581,6 +619,11 @@ int sepol_user_exists(sepol_handle_t *handle __attri=
bute__((unused)),
>         const char *cname;
>         sepol_user_key_unpack(key, &cname);
>
> +       if (policydb_sym_unindexed(policydb, SYM_USERS)) {
> +               *response =3D 0;
> +               return STATUS_SUCCESS;
> +       }
> +

Please drop this check and the two other ones further down. They tell
the caller that the users do not exist, when in fact the policydb is damage=
d.
They also disagree with sepol_user_iterate(), which fails in the same state=
.
I loaded a policy with 8 users and cleared user_val_to_struct:

                         without this patch    with it
  sepol_user_count()     0, 8 users            0, 0 users
  sepol_user_exists()    0, found              0, not found
  sepol_user_query()     error                 0, NULL
  sepol_user_iterate()   error                 error

sepol_user_count() and sepol_user_exists() only use the hash table, so
they need no check, and user_to_record() already makes
sepol_user_query() fail.

That would also leave no changes to existing functions in this patch. If
you want the new functions to agree with the existing ones, I would
rather have sepol_user_iter_create() and sepol_user_query_by_value()
fail for an unindexed policydb than report no users. A policydb fresh
from sepol_policydb_create() has no users, so policydb_sym_unindexed() is
false for it and it would still give an empty iterator.

> @@ -590,6 +633,11 @@ int sepol_user_count(sepol_handle_t *handle __attrib=
ute__((unused)),
>                      const sepol_policydb_t *p, unsigned int *response)
>  {
>         const policydb_t *policydb =3D &p->p;
> +       if (policydb_sym_unindexed(policydb, SYM_USERS)) {
> +               *response =3D 0;
> +               return STATUS_SUCCESS;
> +       }
> +

Ditto.

> @@ -605,6 +653,11 @@ int sepol_user_query(sepol_handle_t *handle, const s=
epol_policydb_t *p,
>         const char *cname;
>         sepol_user_key_unpack(key, &cname);
>
> +       if (policydb_sym_unindexed(policydb, SYM_USERS)) {
> +               *response =3D NULL;
> +               return STATUS_SUCCESS;
> +       }
> +

Ditto
