Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322988;
	b=nJc81CB9lvVfiRhjvwsmalGxZxt6i13BkEgvkX3opmYnqG77IOIxG2IEp30OOhIJw0hs
	 rSllbek4D+QD+LX4TvrRwrSUynS7OHryNCVyTIrHB0pKAAgx+xud48cAkIuq+MvQreJHe
	 KCr6TqZHCFKbVJokgJD58zbvLNs1TaXAm2PScPRNHlFOACoIL/FrRC5+YkXYYMam3yEh3
	 Wyo3+Nd/PC04uZ5BlS2sLNeWbRpkwr1b45L7+tO1DXB8kUbNms7mNuB1ZUqsotd2slxd4
	 iiV4biz5i/FADSEFiesRFP5aEDUssxrMwxw1Ekjiaz4JhU7Oq2niHrNP4czN4PHCDlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FO5LpcOJuJRSygKymcae7QaCoAYvYzhSoYazwkxxbEA=;
	b=xOeHaJ8f0BB79wX0cOUu9Vd2t4Zk5qvSmHTmB7ZCdodAn6lSyQUZCCwYaXOTJhvi7RJp
	 NyWnjW/HZzUSbj0oNpy9l634QwxyUKXmn0jsCPXM5q/OBiakN+zFOl3nRnA+ZX2Tx6o6W
	 +v7um417ZfDjS8iZG3dAC5RN//5L1hQwxK5eb8iWim9sxREAkwS3qNPPc4K+7Bu724dfp
	 TFy7zSK352unktz4mz+Bc2pvW9mq8fJM0oC8P/nmzmQmbipndB/Vvu4afVh+TPJY7VBXA
	 nwo85slmbW0CoQqbxRl08XJEgCw0jXqWMItbJKVzoRx6CU+QEKyhs1ab46qyw3sTJ1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ualOcAft;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CA2606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30CA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ualOcAft
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67be1e468a8so108245d50.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:36:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322987; cv=none;
        d=google.com; s=arc-20260327;
        b=X7QT8ze6WzDPPPHwvPB0LsUOrYHz2aUtb/gm3/556rBqYH4FVev/anQUFq1mXbroXE
         Qh9i9r2RG/TalNnq3Nd+p5H0/KGCE7FO/c63r2Qj/0VvhdymWXIuX2COEoO9ISqULCgL
         dh3IlIo6z744Z2ZP389bW9SWyi/rhdyEdX10v+4Tsmbna3XqvVyYBxPCONH4UKwIjhtW
         tP+WpkyvCO4NzC2n5xpJ6Er8coJHE4kqhXfDsZqP4VbtyNNxFOypCdC0k6MdWln8SVYU
         NoHgTGeTJ6fE1DM6MHyPLV6jUsPPxG4pSHdiHSDCL5uAopfsx7S2xeY0AOmWBm/gG70h
         f0Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FO5LpcOJuJRSygKymcae7QaCoAYvYzhSoYazwkxxbEA=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=KCaVxxalbG3yAKyLwIZm6h1dyEc8+tjcQUXrJdRlwHK51QAMf8GPCIzdNgSouIKn1U
         b8FAZySJMU2gmp6fSTM5rMFvSoX1D84n72YlCDMtVsSAChylWJ1E4wSw89vec3vatyAP
         4vx3b4Q+ZZJWxPDSyTts1LJI6LplbMAvtdvmAz2PuuIDiDvkscCAW0RDdzsKUO96wztc
         q+44dxW9U8RblkiLZCvXrWgOeLr3QONniLmE5ZBlkL8I1H0+uqWZtJAduAaN5Q5wC3vB
         f3cBbjUp5jVpV0cyeMHNvReuYN6ibu7TDJEcmxKzX8wlWMngC72erVGn//833uRS0SbF
         Kg1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322987; x=1796927787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FO5LpcOJuJRSygKymcae7QaCoAYvYzhSoYazwkxxbEA=;
        b=ualOcAft+I5nHx/nk8UDiNYUASUOSK36GT7V4k4vDGKEfK7rlzicfQPBZIyVuNIDaG
         LOd1ajiKZ9h06m57oPyxyGKr1enFj4r9vSB9Nr3gaLOdxlHxILG1HBnrhQ2E9WPrWypg
         mC7s77KNVaL3Hjmp4oqcu3VLrJzvQ6YBI1wXb/783JBEqhGRi2QVVkMJnMTdvdQCKXTw
         +ox2rRCsF7osfyb/TWLSgl5Lsyetg/KsTWGVvuOOg71pahDUEC90Nmb4SFF8DLwB0xql
         SznffYBJZHcLW/JJO9oKCNN+Pr1icUcNQy75Eqnub8XeGZQD/gNFFNfwGAGXOo3XUTy2
         rbCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322987; x=1796927787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO5LpcOJuJRSygKymcae7QaCoAYvYzhSoYazwkxxbEA=;
        b=wSGIsrXbNSCcxx5g/LnY4vHmMkZj+DfprcJcqatmoOxvfKcGEpZMSzQzQ/upPZslWK
         dMcDbVg0CpE3k6GHEZ/JH3nHFrpbmX6HSs/071ejdGcbs8toviog9A5RKwfw3FnMaE2t
         IGJLHQvbTA20WbSG/z1TQolhdNY/+P24rl3KfVQBvE7RAMwz/BFu+lRSDXcEX4Nv6axb
         P5KzcDIs+Z3Qe49JSJwxnukeYntG9vVyjzuZjrRGYNCCOUOMoDdxRd91J4SVKjCJJMD2
         /3H01Q/Tpjd38/w0ulWKCkG7e5htWiZbmTeOd5pWacHl4GB43PyiGDnggezCR1Gt63yI
         yLYw==
X-Gm-Message-State: APuU4Z9Nd4gngMjdZtNdFeQHCMDt0dNI/XRAhGqUEyqMy6jzzn+mr0UZ
	5g57G4BwV0xy6qdxPsftPeZkWi5Jhi5u/BcodgL0FcwOL8b0q94sVrwDTaNfSiiMgnF4vzXCKTE
	pjDdGyy3VI1qTsDvWU7VAJ/7PKrvI2Ho=
X-Gm-Gg: AZFdTZe99cMeoJWnNeJQicRvDAGO4M/AcoTAuAglK6qTF6TwLiWQ3lIVNbWnTN1/Xkl
	meKyl3Xo3ydB4XQ8pxmiP2HUyKOLXVdeXWxCW1fBMMF0kPSQAH3rn8ilNYvFKqPmuumFX3UeiiC
	HplvXO2ZJQDOfMOUSKEaOdPObc+jkPOIjdmxMWNsPVEC+NlTj8SqzFJ3f/RzaAjakoPtT4E+iYi
	VfvcGQIMbVMKQ+Dp7yeoNBq51cAIHmt+Rx2Ll9eraS5trt0vQF4ZDxO2BzLC1kuFs1gfQooAztz
	1rTXrbT5W9KafcDzUTWtYOyABcac/RRXDxRsGVh2r7mYCO6s4chG7yXh4V0OF0eQoFqi6ytT51L
	EbVF0n0SUqB2Ogui5Q9gKp2TDXX23VSPiZgYrq/7nzWc3S2ToorJrGC2zsqOSbE500mkBMDgwhA
	s1j36PxHDkcqFNhbngsyiCsN4EC284w4ZssiqLBny7vv6o9xELhzLLSSxOO1g=
X-Received: by 2002:a05:690e:1446:b0:67c:8a0:db52 with SMTP id
 956f58d0204a3-67ea360cef2mr6397265d50.67.1796322987172; Thu, 03 Dec 2026
 10:36:27 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201090354.86511-1-jjanasek@redhat.com> <20261201090354.86511-7-jjanasek@redhat.com>
In-Reply-To: <20261201090354.86511-7-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:36:16 -0500
X-Gm-Features: Aa3M54qYn1z1FSj10G21gr7qA3TzooasCNtQAyw3MMmc52r4lr_v-kmRVt3khiU
Message-ID: <CAEjxPJ5nFv1q8RNEyzv8JtXTTOAafY9XhRJUWLHZzi3C3z_Umw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 06/17] libsepol: add public role record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:04=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> wr=
ote:
>
> Introduce sepol_role_t with getter/setter API for role name, value,
> type membership, dominance, bounds, and flavor. Add sepol_role_iter,
> sepol_role_value_to_name(), and sepol_role_query_by_value().
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/roles.c b/libsepol/src/roles.c
> new file mode 100644
> index 00000000..7c520425
> --- /dev/null
> +++ b/libsepol/src/roles.c
> +int sepol_role_query_by_value(sepol_handle_t *handle, const sepol_policy=
db_t *p,
> +                             uint32_t value, sepol_role_t **response)
> +{
> +       if (!response)
> +               return STATUS_ERR;
> +       if (!p) {
> +               *response =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (value < 1 || value > p->p.p_roles.nprim) {
> +               *response =3D NULL;
> +               return STATUS_SUCCESS;
> +       }
> +
> +       role_datum_t *role_datum =3D p->p.role_val_to_struct[value - 1];

The array itself can be NULL. Immediately after
sepol_policydb_create(), sepol_role_count(NULL, p, &n) succeeds with n
=3D=3D 1 (object_r), but querying role value 1 segfaults before the
element check. Resolving value 1 to a name also segfaults; the name
index is absent too.

> +int sepol_role_iter_create(sepol_handle_t *handle, const sepol_policydb_=
t *p,
> +                          sepol_role_iter_t **iter)
> +{
> +       if (!iter)
> +               return STATUS_ERR;
> +       if (!p) {
> +               ERR(handle, "invalid argument to sepol_role_iter_create")=
;
> +               *iter =3D NULL;
> +               return STATUS_ERR;
> +       }
> +       sepol_role_iter_t *tmp =3D malloc(sizeof(sepol_role_iter_t));
> +       if (!tmp) {
> +               ERR(handle, "out of memory");
> +               *iter =3D NULL;
> +               return STATUS_ERR;
> +       }
> +       tmp->policydb =3D &p->p;
> +       tmp->idx =3D 0;
> +       tmp->count =3D 0;
> +       for (uint32_t i =3D 0; i < tmp->policydb->p_roles.nprim; i++) {
> +               if (tmp->policydb->role_val_to_struct[i])
> +                       tmp->count++;
> +       }

Creating a role iterator on that same database crashes in this loop,
before the caller asks for the first item.
Please handle unindexed state consistently and test all three calls on
a freshly created database.
