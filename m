Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448419;
	b=cuzv+mQmomhA5Z8pW5+GOVgJ638xF9NV02xIOgxIMPHJ2yCLCM7jfm7kZqynTFf1hq7p
	 O0Xb18X0GfRN9ItQbRsWS7CtzgHqjGTlLEikKqIepXAYalp4ZwJNqzySre1ygyPQzXJBk
	 kO8YMgRPaapY2AUpCtTQAyRs8mMi1GpcoPPgdqFRdzZdB0hJkEg0Vw7R04sWGp159RmUn
	 Fn76QrKKuCnqismn0cK7uoIB3+vpp/cE+D0Lu6tb+T3doNsfMwDnEhhl+MKjEkBsMqoNO
	 vUrbhnsZ8CslcRm5gZ5EqP96aN1itjibW8+yC9xZZsUjzg5E9DoKI/TKzNEOhaBEMJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8hwCyzdR5jDN81N27vakQEeBvZTU+b2kz1nFG0vYEkM=;
	b=t+y1R9VLLvdAU/smk9DwT6rzpADD1N9iXItX7fvoMc83ZFl46O8QH0fdbSCCrh/9zbPq
	 mX0YvwsuD3KK/bzIZJM08vDuni5vAiQUNQim/4pZJHOksP8dphQ/mlq0NqaWGwU5hJZc7
	 3Gg8KYPs+vIMazhgGQiOeVg5k8f6yAmUq2DzoVgEirf3ROOdyy80Hzh2ALFo+BDPYWcLh
	 1T0xkARcKELQjEDaUQaF7j+swO9HdH0U41AlPH/8rtrhzyeuBpye8qySsRZ/mB8MZYx0O
	 Is4ltxXojSIAxr3EJm7sLhUPwk3DqDzWM7Em4i7TpBpbdm8cVnqXyDpmbr/tJGknpVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zS+lxknu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BEC606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zS+lxknu
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5f67966adso24491747b3.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:13:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797448418; cv=none;
        d=google.com; s=arc-20260327;
        b=iU49QUYhhleNdOPayf2tkxz/GT8LcZZ7xRYvJko9CN/upRgBqTeoRs3WVhke8MwoFr
         yXcGEMS9YPrGPz3DtdYzigYTR45hPSFTXBl/qovW5EZSQxt8PQgFynN1Pz2QV7sC+7VR
         wdiuOCho4Axw0q0S5Hq+jFG0BrnnMytNNIQwCJ73/OpRWXVjzZGjABMo5Ks/iVbmPR41
         IDMYs3+ktb2WJsE71ayUxklnkHDbxkOgF/Z/txIj1WlksMA+fIEbgy+cdIQesFSEbgdl
         UVIGNZWM+CdPDGnWW5qVd927XZt8UL91AeC1u719WbLNMuhn72MMiPWloAX9/bnkWKIh
         jaBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8hwCyzdR5jDN81N27vakQEeBvZTU+b2kz1nFG0vYEkM=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=iQwlKy9sk8tznyjM0uap7o4kIJdZAEzRjO69y52W5cYk27uSbz7tJYpYigNdGt1qKl
         yb2sDqTkr+8m0K3HCSolMOnP6L91EJxkevnN3nNLoBd9RY5XsDwdBNBWnjufisUWiOs/
         1ZaphCdstHhjf26U/Ag028aSN0IyHACvvJykFOaaPCuHufWybf+JV1IYJgoZBVkdxaan
         ctNwmey83cbu1zGtZ5+e6sNuIk/ye+hFkRzRfm3NOjtmkE40eKTB8o5Q17yow9iRHyx5
         VdQSlh2d9UrUBoJZfadSpSRuRF9gzvcodRT+E340/dqyk7Ac2VzVqZHx8O2ZfzDcQhGN
         k8oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448418; x=1798053218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8hwCyzdR5jDN81N27vakQEeBvZTU+b2kz1nFG0vYEkM=;
        b=zS+lxknudfKczzEs32TSP+eqkMHlO3vUl20/LuZsk2mEHkrrY1gT7qzModySUJ4+Vt
         fphRn1Zcg386gHMuTejyuKbOUv0qol1M57AxCAwUBiVPKxxjVoR113T0WCFNIRdDvRGm
         GNvlaN9LHhlXhKOJbw3nvS1tfl4SfDsykacFbk7A5bYJqsHHSHC5gWAa5RPyL+4tr36A
         ZY+HcATIcxDpdfREsEafavC8bkwXmPKcyOaBbC1TlzJBh5hn/C21J/donVoP0deNcjdQ
         IAm8JMBqQFScbwGAx/067eKRcnxmtEG+1sEwwORD8sKktLMHwRFmYaj1649BVICO4NC6
         M7Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448418; x=1798053218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8hwCyzdR5jDN81N27vakQEeBvZTU+b2kz1nFG0vYEkM=;
        b=dlLnjG1aQSr1rg+OSjyWdXrBI1uIb1K77chb2zvymwQXU3rLV15OOwRJuaeLCVuioV
         41y58oBFPTCSeoE6HG+g3oerfa+MMDEt1lytnNS7luJZZrISelkU+WOD1zgeq1z8D2i1
         32Orgd8fpLz9nVps5x0jVOqYi6xSJJqeHJayTJjM/TPM7UZmANPyRnyXeDroKodVd5E/
         yBYtV4/5Z4Olji65shzKMQ/N5kIZi18R1Xws4Rhib9iaRP1bszJWAxb8FFMCESJMBTqL
         tIpUDhiFCZVGEaa9QsCybaUa1kAcKEop7DVueVg9S6IJVgwUArNAX3BDaG373f1W7ucI
         OUhw==
X-Gm-Message-State: AB4q+uE0o2qeW8RiwxXcUzUuuaggOKHtvt2ntcT7ulwDSxPYOsfh36WV
	HuWTzLVprHiLWNzkAOn/JGLfQBlmBdwjLMlez5Kt90UE0+rRoyJwLMgGRU+XJ8VDFUlEAGGFuJp
	T6c56dt+3EyogeWawm/VdAbN+aOMM0XQ=
X-Gm-Gg: AZFdTZdwXzcjxgK1glZEBLI3Vq00ZbK376JRnGGx52GyeBgQqzNYC9pIinIpChberz4
	mIbN4qbMmUgqjZT/lWUWQX2ySaHFSxre6zDahY3bwhbvTW0JTsHfldObiOB4rW52Qv0P5lodUK/
	YW7rM6Fkmi/LGxJSCkrgtxkNRSja2OwDJGLyf34x0maxthG+euVD/zG6idvB1kuMf3OR2iIY0QN
	uOccBrzN8M+wvy4yKuyG46S4T6lHCxgat2N3fXvGiFOAH+bWZ0lITNgPyOERV8nUlSuxPHAOvhu
	inSyUqyd/KBFt1xV4sR14NRUoVubCeGUch7445t68Rou46RYcrfK4IU3rC7+NCSYkA6kxuwDQsm
	YO03gc+LA15jemu4AtCre1S2ugNOzsQZOexs+1ABr8PSiwPqkqe/lbnBXqKLpJVtPNem0suhIDX
	wYNlOttKYAtuuArmyRBSCPtQKtzUbOK0j62CvothJlzZ5j5g73FtxfGrNxVYNNpZQYKgD7PYFpO
	hQzKtpWYQ==
X-Received: by 2002:a05:690c:e1c9:10b0:8ac:6e11:3dde with SMTP id
 00721157ae682-8b7bf2b8c3bmr10786067b3.60.1797448418143; Wed, 16 Dec 2026
 11:13:38 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <20261215224949.306324-15-jjanasek@redhat.com>
In-Reply-To: <20261215224949.306324-15-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 14:13:27 -0500
X-Gm-Features: Aa3M54qQvGtIW-if42RHFA6gZrJ6SiDGF2WS6Lc1aHgZHbul137jt1x59bmGDpE
Message-ID: <CAEjxPJ4WTdc3mFY6ckjiW8uaJR0iapGpKxS7EaNFSQDGvhD-Qg@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 14/17] libsepol: add filename transition,
 permissive, polcap, range transition, and role rule iterators
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:50=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol_filename_trans_iter for filename_trans rules,
> sepol_permissive_iter for permissive types, sepol_polcap_iter for
> policy capabilities, and sepol_range_trans_iter for MLS range
> transition rules, with sepol_range_trans_iter_get_low_sens()/
> _high_sens() and _get_low_cat()/_get_high_cat() to reach the level
> endpoints; the category accessors hand back a sepol_cat_set_iter.
>
> sepol_polcap_getname() and sepol_polcap_getnum() are not new here.
> They have been exported since LIBSEPOL_1.1 and are unchanged; a caller
> that needs them includes <sepol/policydb/polcaps.h>. The new
> <sepol/polcap.h> does not include it, so that <sepol/sepol.h> does not
> pull the internal POLICYDB_CAP_* names into the public namespace.
>
> Add two separate role-rule iterators: sepol_role_allow_iter for
> role-allow rules and sepol_role_trans_iter for role-transition rules.
> They are kept apart because the two rule kinds carry different
> operands - a role-transition additionally has a target type and a
> target class - so a single iterator would have to leave fields
> unset for half its items.
>
> sepol_filename_trans_iter_get_count() walks the table rather than
> reading policydb_t::filename_trans_count, so the snapshot is
> guaranteed to match what the iterator yields: the iterator emits one
> item per set bit of each datum's stypes ebitmap, which is the same
> walk. The policydb field is maintained separately by the insert and
> read paths.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/permissive.h b/libsepol/include/sepol=
/permissive.h
> new file mode 100644
> index 00000000..1ece0c43
> --- /dev/null
> +++ b/libsepol/include/sepol/permissive.h
> @@ -0,0 +1,47 @@
<snip>
> +/*
> + * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 whe=
n
> + * a permissive type was produced (*type_value is the 1-based type value=
,
> + * matching sepol_type_query()/type_datum_t.s.value), or 0 when the

Nit: type_datum_t is internal, and sepol_type_query() does not return a
value. Please refer to sepol_type_value_to_name() and
sepol_type_query_by_value() instead.

> diff --git a/libsepol/include/sepol/polcap.h b/libsepol/include/sepol/pol=
cap.h
> new file mode 100644
> index 00000000..b379a949
> --- /dev/null
> +++ b/libsepol/include/sepol/polcap.h
<snip>
> +/*
> + * Exhaustion: on success, *_next() returns 0. *has_next is set to 1 whe=
n
> + * a capability was produced (*cap_num is a 0-based POLICYDB_CAP_*
> + * number), or 0 when the iterator is exhausted, in which case *cap_num
> + * is set to 0 and *cap_name to NULL. Returns non-zero on error. Note
> + * that 0 is a valid capability number, so exhaustion must be detected
> + * via *has_next, not via *cap_num.
> + *
> + * *cap_name may be NULL even when *has_next is 1: a policy built agains=
t
> + * a newer libsepol can set a capability bit this build has no name for
> + * (sepol_polcap_getname() returns NULL above POLICYDB_CAP_MAX). The

Nit: this header no longer provides the POLICYDB_CAP_* names, so please
describe the number without them, for example "0-based policy capability
number, see sepol_polcap_getname()".
