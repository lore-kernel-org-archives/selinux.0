Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796324072;
	b=gcMOYqiPxsdXJ8DAmszFk/YD6H7TIQgwYt2boOubsPvUTeBzwHmkio5MMrBPlq4ebQao
	 T4Z3d0FUXNYQaVhQATfAeHQMyv0dmpEGc230/03G3zc/xMR47QQ3CVguM2llelcQ6cY+L
	 hHGgM6ESeR41iTlhNQ7ud7P2jPBd2uVjauOiTCpacQIvX3wuqF8CUa9wMpc6J7X5QFZbs
	 3PAEPSGWPFc8yaV495ENxFd+lWIZ1s6y8WUt0h3MIYOPUlQsexokurSzX6aguu66MzUbA
	 /RKtTCDXTNPc7jG+kwWEMl8yz00bSXibn2+qp6od4pKnUeqKoxOhLOaYk69kW6oz+XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9xIWwi+cdX/6GodSQ1kL1SJnkJek8+yd+7zM55WXg3k=;
	b=DM13w88Jz24NFDLQvWYjohzJNFV3w7pu18iwCak0wf2MT+sH1kSNUB5GXDEaZQrr8Fm4
	 Xi55j7GTTMUWP3Gzwf7mXPo4kSuNmi4E4wzgnF/PKAXq5plznRZLWP8L8vuPkFBZRGYH6
	 I6st4oDE2wuOxrXLm7NPavOY4Cq4yF7gD8uhqw7JgNHRYZZVvGikcfa0DLo4cr+JMLc1y
	 EA9FUaveTpI2ZmcneMc03zmigqw2i5sgWtoEmJ0i/NSX4hz5fAT5KO9RCZiL6MMgCpuF3
	 WtRr+jZV2A9YuxpWftf6xldVO39nxY9RSJEQhkkTWpCmaFJfd1I+wM+aNIWTzkQ1bRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAMrX3MI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A91C606A32D
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A91C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fAMrX3MI
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da7d18f2fso213985d50.0
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796324071; cv=none;
        d=google.com; s=arc-20260327;
        b=cLg+vpJUywZeXP/PXgF8874wdCRdoUtetF+qjK2ULhQMHwNHBENcn0swPsfYpcK7rl
         ShbKSOEg42DjpGHu3cxbUapocssDXa5oXr7rm1BJh9P8GmzR0EoQCrR+6gFOBxoVkM+c
         l5I7Fw9z5ItiUwxCjuVXdQkGG//M7lXKnOaRGf4Ug2FbBpfI/REcp6/rtnyuli6Gp83X
         2wZwYBhjDEvZw6czrS0kcgZDYJ0fbemTkjG/vt/MjRQ4lkd6+fvlmBWyCXxe+YO59f53
         qj896IBWLhooeXQ0bQcthslRXmbNIY747WWwgz4yBWNuQeQZmrsLQRyWFnl61g6xRMVr
         qyZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9xIWwi+cdX/6GodSQ1kL1SJnkJek8+yd+7zM55WXg3k=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=jqTQdovx8EkqCKz/is6QuezjdDmVYanMvaNLAHmziDEhUMJ2tCN9x05qPcOoraBUGI
         LAwXZMi7nqoqV01tx1OZOQ8PaBcsE3LyhirSrlW1e4Tu1v77Q+qMkcUd5b8XXDKx0fiM
         CkXlRb4XM+Fv+KcteVZTBbf9MS4DReGccrfJtPBso3QV3ebUBRO/wa1VygfSgtG6Yeay
         4lPkLCUypCFC+RKHmWypY05IWIy7rk7GVBB+lMANG9NvnLa/alQGwsD9Rb82RdFqc7sF
         pDdDeGhRlYXdNARBNK+87/aEDSkyUrMRWgIF+nk0Yi6j3LYU5fVKA4/6lITs7NSF5d5Y
         gQxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796324071; x=1796928871; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9xIWwi+cdX/6GodSQ1kL1SJnkJek8+yd+7zM55WXg3k=;
        b=fAMrX3MIpPbeeXatjl1Tyz9NFew4Z4feMko8+cxuykoVubgrURD7Fc/Yiu0P/74YYj
         J9aCwoHuDQ00qKbH/J85WBDeZmCim7si9MUABiLa/63iOxs0hqTuuG3IsrTadcuO1jmF
         GTr7cJyBJpb6xRWYh94+tdIuORFuPCY39ID2NLa9CinmxFAA+/sSo3OgYSIRRCyqHe6Z
         j/JYCookkZz/8K2gKuP9kdAjiUozxuscGX1xDpqttPPW1h+u4Xl56bUrpUcl+Tab3ivj
         NP0TpH+g9g3aQOUB4YQj7eeTeuGzj92VhpSo6d0hd7RI20HhF8pPGmAdsT38hBtvHoo3
         0t6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324071; x=1796928871;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9xIWwi+cdX/6GodSQ1kL1SJnkJek8+yd+7zM55WXg3k=;
        b=IGgcCgpHr5IjRCR5+W/uPh6ghj/UWkPHWCfboyLinl53TaH0tw51b01CNdKByrlqFO
         lrWdAwt/yWw5X1A+WaDDlYAjdzQQ92r8qw1yDsLJpytBNG1vwfhSTgliiZrWHPuaF5rt
         uVX/0/HxeRkef+yThPG9J1eHUk3M+XbVQ/+lPPmU6zSYEyIl9rzw13ylzgdDLLYXxy6l
         uFiNDRRsFeQ4GWdnuBFdo+acC4MCp9IuUwbEEU1ngJbZGdZnkZp519D1y40MaZBS6WpG
         d5HWlFXLIeIhYuHleErjnqbqd8FE9xc3ml02aYpj+15LszJ+xftfPmw8CQFlUAvrv0xX
         nH5g==
X-Gm-Message-State: APuU4Z99eHnQtGjaRMOamHfHNUDP/0bz9i9A1tWxdM0uO8a0CFPkaBmX
	X01oLouW7oCO+fqXYwdciXpE5vQ0ONCyOENqH/AoNAwbSXMMUecrUFhJCm0bjBzrjApns1WJF73
	j3mhayilpKRnJ9mBgdshkAgGiFN17O3I=
X-Gm-Gg: AZFdTZe2LZB/htuIrPKPLKfDK1brvIBH+Oa/8H6sKW3XOQSbzw8TmfE0JVrce7kGqFR
	Ti9VReBReYrROUnAAazxg9n9NS/vO2uxzZZk9kg9UB5cUrFPcJM2QK+7DzOu3wUX9qM4tL5lyDV
	piQo65sG2ov0jSb7EaxqSImNK9e5WKWlT9RrngTpNzCmaEELyEgQQtSlQkYMC1c4xj5bSYtV0Uw
	uioba3Khefq3IpAomTli49XiHHl/RLAdBUDRtwet9OJJsECZ8sNniXVfsR31ZLNPiNSgrj3OVfD
	G4MNdb/Go743DglzTrNKrfOEYn9cWnp2kHWQmnVYZJEtLk/n5U40YLpSuj7ggX6ES730QBiHNxD
	ZFJC0gl9/JTlYjkmU4gsBSc/3+cmUP7or7uY9mJp4q4Atigl/oc/nOoooBqHgoQ0asOKxp+rKQe
	eh/tGXkj7JVTPlu6x2+/zJZVzu99zF1Ya5WL/KsDHucKbkND61VcO83dIl0A==
X-Received: by 2002:a05:690e:144b:b0:67d:d7ec:578 with SMTP id
 956f58d0204a3-67ecdf77c8cmr1652748d50.15.1796324070977; Thu, 03 Dec 2026
 10:54:30 -0800 (PST)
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
 <CAEjxPJ5nFv1q8RNEyzv8JtXTTOAafY9XhRJUWLHZzi3C3z_Umw@mail.gmail.com>
In-Reply-To: <CAEjxPJ5nFv1q8RNEyzv8JtXTTOAafY9XhRJUWLHZzi3C3z_Umw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:54:20 -0500
X-Gm-Features: Aa3M54rtDmQt3p4QpDAa4KXVme-gV1AfzgYp0kVsDkrMEzOWd7-IbV7YwlIORj4
Message-ID: <CAEjxPJ5pso5RvLJn0AjDxq9p3kio6aenJzHiJBXMeP6c+Y3F=w@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 06/17] libsepol: add public role record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:36=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Dec 1, 2026 at 4:04=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> =
wrote:
> >
> > Introduce sepol_role_t with getter/setter API for role name, value,
> > type membership, dominance, bounds, and flavor. Add sepol_role_iter,
> > sepol_role_value_to_name(), and sepol_role_query_by_value().
> >
> > Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> > Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> > Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> > ---
>
> > diff --git a/libsepol/src/roles.c b/libsepol/src/roles.c
> > new file mode 100644
> > index 00000000..7c520425
> > --- /dev/null
> > +++ b/libsepol/src/roles.c
> > +int sepol_role_query_by_value(sepol_handle_t *handle, const sepol_poli=
cydb_t *p,
> > +                             uint32_t value, sepol_role_t **response)
> > +{
> > +       if (!response)
> > +               return STATUS_ERR;
> > +       if (!p) {
> > +               *response =3D NULL;
> > +               return STATUS_ERR;
> > +       }
> > +
> > +       if (value < 1 || value > p->p.p_roles.nprim) {
> > +               *response =3D NULL;
> > +               return STATUS_SUCCESS;
> > +       }
> > +
> > +       role_datum_t *role_datum =3D p->p.role_val_to_struct[value - 1]=
;
>
> The array itself can be NULL. Immediately after
> sepol_policydb_create(), sepol_role_count(NULL, p, &n) succeeds with n
> =3D=3D 1 (object_r), but querying role value 1 segfaults before the
> element check. Resolving value 1 to a name also segfaults; the name
> index is absent too.
>
> > +int sepol_role_iter_create(sepol_handle_t *handle, const sepol_policyd=
b_t *p,
> > +                          sepol_role_iter_t **iter)
> > +{
> > +       if (!iter)
> > +               return STATUS_ERR;
> > +       if (!p) {
> > +               ERR(handle, "invalid argument to sepol_role_iter_create=
");
> > +               *iter =3D NULL;
> > +               return STATUS_ERR;
> > +       }
> > +       sepol_role_iter_t *tmp =3D malloc(sizeof(sepol_role_iter_t));
> > +       if (!tmp) {
> > +               ERR(handle, "out of memory");
> > +               *iter =3D NULL;
> > +               return STATUS_ERR;
> > +       }
> > +       tmp->policydb =3D &p->p;
> > +       tmp->idx =3D 0;
> > +       tmp->count =3D 0;
> > +       for (uint32_t i =3D 0; i < tmp->policydb->p_roles.nprim; i++) {
> > +               if (tmp->policydb->role_val_to_struct[i])
> > +                       tmp->count++;
> > +       }
>
> Creating a role iterator on that same database crashes in this loop,
> before the caller asks for the first item.
> Please handle unindexed state consistently and test all three calls on
> a freshly created database.

One other addendum: The series currently mixes has_next out-params
(numeric ocontext, avtab), NULL outputs with STATUS_SUCCESS
(fuse/genfscon), and NULL keys (symbol iterators) for
end-of-iteration. Recommend picking one model and using it throughout.
