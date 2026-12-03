Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796323334;
	b=aPDFLyqApL1E4ZzZo8+9zc30IF1swmZXttyawarPCy+m1LQydd2EPJNIKaWiGU4gIzxN
	 jYrY56mMbW8DWV2wXGg844MTz1y2gLhe2yKB+FCo79gLcpT0/FN+4UnRiKQnyMZ7Dns/U
	 3uuEtPbZHDh3Z72vEgoeUANrKv7xnTT05s2VbgigPg1V9OBbkberIJnaXK47v2qC3I9s0
	 v1VqTdsR+ecCwQuaNJHunE6PEn0qb12fHVqd4tSMecawfK7n+mrqmc6heZiEmcfSgdO8F
	 EoB6r+0c6AkYGl/6+eTlUUcZsKfYSEFM2C+5tZA/9aHvrxkOV5Kw8CeCOcGxRmvAOCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5BJnswLdhdwl9kna7mSu6wcXgCA/rBlzWMzC7Jwyic4=;
	b=RZEV5eJm47nS19T3zwiiZZPwavP2cArDw1/pzrVAb4mDaddPlVIUxUEgyyk9PoNvpMwF
	 AsFC599K84p1sdN72hXxRtM12zwnAyEU+/rPyscKVQO/LKJ2XSTeEaWXGHgmrtsQfeHG0
	 DL3bKKVAhlLh0S5FYoG/CbC73GiTD+PaYPoo0cEp+VSmoqOZ97OpcyeXwsxADQWXVPfq3
	 H+2SaTEAs7Awr8Rp3RKQG/bp5SdPCIRoros8ZVGTdXo8dlAFU67I/6T8/Gj5yzZj7X6du
	 wXooB8uD3MKkQlP9HTaAH7wrrgwMz9nf0AfSMNIsU7+jd8mUUorQm1odj+DxiXR8Shw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdGXZerV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93FC606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93FC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdGXZerV
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so105023d50.2
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:42:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796323333; cv=none;
        d=google.com; s=arc-20260327;
        b=ku5mWWN/sQ/kQOMOWCXeQLIXVyncPkLj0sG5cB+Tt3MM/Ns35rsnz3PjDRymhDEHbi
         2amioDGcjnIQnnHmOrm9k6X4LCJt7sFUfJUhl3Wjx1H3kn//TzCkr7jPsPnN2QM5s3yJ
         qcID6dBH4aIBv6MG5x75a2AbySzLLJbpzYinUrFX+p85YFXAK4R8KeUe2dYGRgAxbNoz
         fybBVu36rmtFOI9NOTU/ay1VxiYX1bw1Of1/mk+dVMmi84NeRh0h/TJe3Lkx2KTz0IU3
         +GOwP/J1IZnKLwW2e73e/9q6t439Rfz/xWf7OPEKNjV/QZjLpco9g/zCVoJ/eAoHMsgN
         9VDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5BJnswLdhdwl9kna7mSu6wcXgCA/rBlzWMzC7Jwyic4=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=flLVFK/U8yCJYlID4oDmlt92YmUJGSAQiXr2AiiT8QYBVeYsOUWkLqw9vtb+/SoceB
         tFiKINtoQjpOruCu7mVdg75pemrnuAh1uoAcTWuQIwT0OylaJSfKq2L+dYmNpdaEGm7g
         8xQaBxK5uXyd2AGSAUgGywCZQbS9VbOjwVH9kTzN4+oWajmZxOKwwdIbcxrB9G7l+Sc1
         CjC7j+Ka6OCum+SncvVMhnRRjEnkSS434ZgkGiNWYLtaBrtDzQh08lptzLhnOQJ697lr
         a2326uUXUj4+NU1QhHxe/AOZhKUX2xK0WOY1PThnr9dbCXaMfNqnXX46EhTiTqKOKxOV
         jBPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796323333; x=1796928133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5BJnswLdhdwl9kna7mSu6wcXgCA/rBlzWMzC7Jwyic4=;
        b=CdGXZerVp9gzLsxhxlmZaPdUo2qTmvxGkuQN5oxt3pJOSbInbneqJHua3U1zvVj4WB
         I4v6o/xvsirH4aNI8sPjWxkVeWTNP9JcuInmx5YiqNY/21xXnm9juk89MNNWDT2A3a7d
         BYLYj2O+zue9P2B3AduCWFGf9x8le8D79ulWDUSzg+LUvZUejEl7XfVzRSYpIfnXqKxb
         F5I3hGy0wxSzLlC6b0XNCLm/xmKo+H4oIug5k+IETKL6Osoj5l3C7aBVpdf/xUBjg6Me
         gqsPjC9FZrORAd2NzvFPS9lGOeE5pOcv5e9KEGgrqj0AZtTItrQkFtP0oV1JeEC25epS
         6g5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323333; x=1796928133;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5BJnswLdhdwl9kna7mSu6wcXgCA/rBlzWMzC7Jwyic4=;
        b=ghtGbZqeXFNVUhImS6VCFP2ONfNrqYAjfJD68zd0WqViyX0cfjg6JSR8MrS4Dk9RnQ
         G3PLU5QFc4fT0+jYVHmy1jESxjQlYadfnya/EKcpULVqhIQst1KuEJs8dXKlb4V2Lz/5
         NAJqKBS2QasBdYL4hTn30mLLe7rdq8ePoBjAIuFgG3Ip7UzrsRAQuBkTqfBUPsD925cz
         zXq7FL3lkHA8OnJ6OtU5Vtzt92nX5lFpKTjqlqieZLaiZGktsxVaMy5Cl2CPYSOzYaRh
         Qp6wsGZt8yTMC2KKWLGKnFCBNse8Rqy66LiixWbAyDQJMc2+qQYuSUha4hVehAbd4SWu
         rPcw==
X-Gm-Message-State: APuU4Z/uTk07l8HggKaMgIcco04u3+Oo2+NNn4DDYakPpibF+hwsUWnB
	SMDUZJcZHqx6P+zy7Ba7ZUwHSQCI0R+QLUCYNABKJfW8YtdVxuIQn0oe8jbwRF9oXqEd56UJpiZ
	wzZKKT/KTey7JSPXfnXXWF3MxMHrisftN1JBu
X-Gm-Gg: AZFdTZdospjmffv+gn46UyZfcWqcPkthXm+omvrIJvQ25Ia8GJjybP6AtF3jCgy0DBl
	iOxejaAkCviAKSd7n2sgy6XxyQVh9q5XF71PWNFkFkNOmoWVjm/bKjaOvr0i2lkEhMNoaJcQC/A
	ATXQ4Yo5DS9dic3GcjIxSA1juSe2FHKEjdVGknp/MMYWue8AmjyH4kftIgZUk0kKXFI88jrLhXY
	edk7XL4RTnvRij8ZCbPkt0qeQWj3i4foaeWZRdCZW+BheECC5zczTVvJ+oUNt/GMWgh0GV+yVfe
	RdFHjq9SMk/fDU97AAMEuOLnV10J2/aenoV7zybyLGk4wI2c4clxL+goi6jW8mdt8oVKqbI4ggj
	07EmFU9gbqLNlNWvS/imQJlepA7sAAGWnnBRXm+w09MiJAcBtfq6Of0IyCpaRulLeHWOuA9mrkv
	LVEyjCU9ggxfdWVvZD7hkh2w1SWJLiOoxJJ1MJp1Ql9OFqVt/NA6JfBGPoPw==
X-Received: by 2002:a05:690e:190e:b0:67e:9d74:7fdd with SMTP id
 956f58d0204a3-67e9d748e99mr5351942d50.1.1796323332608; Thu, 03 Dec 2026
 10:42:12 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201090354.86511-1-jjanasek@redhat.com> <20261201090354.86511-11-jjanasek@redhat.com>
In-Reply-To: <20261201090354.86511-11-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:42:01 -0500
X-Gm-Features: Aa3M54ohkaE3qnIKHvl4GGeD7WW6D_cOQ1HEFw8zPPHXJ5WWriKlMko--uPtHpg
Message-ID: <CAEjxPJ6Hh8LQwpzx_Drw5WbHs1i-DM=QQGg-c_ajgOb7kZoEXg@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 10/17] libsepol: add context resolution
 from policy values and SIDs
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:04=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> wr=
ote:
>
> Add sepol_values_to_context_string()/sepol_values_to_context_record()
> to build a security context string or sepol_context_t from raw
> user/role/type values plus an optional MLS range string, without the
> caller ever touching context_struct_t.
>
> Add sepol_sid_table_t, an opaque wrapper around sidtab_t
> (sepol_sid_table_new/load_isids/activate/free), so callers can load
> and install a policy's initial-SID table without including
> policydb/sidtab.h directly. Declare sepol_get_sidtab() in private.h.
>
> Add sepol_policydb_sid_to_context_string()/_record() to resolve a SID
> to a context using only a given sepol_policydb_t, without requiring a
> process-global active policydb/sidtab via sepol_set_policydb()/
> sepol_set_sidtab().
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/sidtab.c b/libsepol/src/sidtab.c
> index b301c7cd..e5b38b64 100644
> --- a/libsepol/src/sidtab.c
> +++ b/libsepol/src/sidtab.c
> @@ -288,4 +297,72 @@ void sepol_sidtab_shutdown(sidtab_t *s)
>         SIDTAB_UNLOCK(s);
>  }
>
> +sepol_sid_table_t *sepol_sid_table_new(void)
> +{
> +       sepol_sid_table_t *st;
> +
> +       st =3D calloc(1, sizeof(*st));
> +       if (!st)
> +               return NULL;
> +       if (sepol_sidtab_init(&st->tab) < 0) {
> +               free(st);
> +               return NULL;
> +       }
> +       return st;
> +}
> +
> +void sepol_sid_table_free(sepol_sid_table_t *tab)
> +{
> +       if (!tab)
> +               return;
> +       /*
> +        * Compare against the actual, currently-installed sidtab rather
> +        * than tracking "did we last install this via
> +        * sepol_sid_table_activate()" in a separate variable: the latter
> +        * can desynchronize from reality if sepol_set_sidtab() is later
> +        * called directly (it is a separate public API), which would
> +        * otherwise cause this function to incorrectly clear an unrelate=
d,
> +        * still-active global sidtab.
> +        */
> +       if (sepol_get_sidtab() =3D=3D &tab->tab)
> +               sepol_set_sidtab(NULL);
> +       sepol_sidtab_destroy(&tab->tab);

Dropping the dangling pointer is necessary, but the existing loader
expects a usable table. After sepol_sid_table_new(), activate(), and
free(), sepol_set_policydb_from_file(fp) calls sepol_sidtab_init(NULL)
and segfaults. The same valid policy loads in a fresh process. Please
restore a usable default or make the loader handle deactivation, and
cover the reload in the lifecycle test.
