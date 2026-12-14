Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268502;
	b=Yag9q8tHlPbYU83Eb0xdwBiMRPe21MHk7tFLKn/4KE9NuLEr+afJwXTqcoHpIqp+sMMN
	 Vpamk8jpgdMuQzA3Nflxl07Z4mJD6Af8h++dSRZ4c4bOH38eMSo++G4dFG7qpbjLTLg2+
	 E0IO/ZRXkzHknApqrBGT5mYZLOk734Iy4S0abk2/2Ftb5M+sYieLJ9ogVZoKKT89RK6lp
	 EfAHKMPGMWW+oruww5dIG+OMwOMoyXLMx3FynF+EeOjyopt21MtW4UeEqiznIh+LAHO+s
	 u0CpIpllbuP65W339ubPl3T9TMpopLVDEJZpA0OfArQn4CDtPRvmU2pxzVGejba/Ijg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=7Du9F8afMN7bQjh2wHnIudKLizCr7OPXy5x2AYSsZ1A=;
	b=wj+O5SRpbEmhz3EnPGuAScVrUOdL/i1zfZn0QQxKJ3cBPaYWCNZ4IUtqgVM1ZYkDBnVH
	 5EbNlazGw2+QTLECzxWG1o6PNeuw2gnGFOdmBNyM+bKQ1KmJlCyCHipllAKzjXbEA0kDO
	 kD+sYGiB2TD2tDmV1HRJwnvM/ehHjfFh/fZmlEQQShzhnY4kIPVBL2L+5yka7RdmcpbrU
	 vqb7aFt/l64huYdYgTV8KcO+5pomWJrOdYDYRYgDJGAjylxFggeCOy6vg0WwZv3Zp+jpJ
	 3G+vTTihTPOEMWLC97WvhOygvMKeik5V4xmG1l8fZmuEC9TdrShKq02CeD6/on2sYzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1Gw0es5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A34606A329
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A34606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1Gw0es5
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4e04eda5aso22828497b3.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268501; cv=none;
        d=google.com; s=arc-20260327;
        b=mYDKUOFj1n8kN19n0C+eh2qWKaRsw7guRl2XKqS1Xe5kqJKkSJWNm4L2GM0rDNNBh9
         ugkBU/1GQ1wUwYn0906Hw7l/0QUxZq6Y9H03JCxNCFX26vLWQT1njTf1htQ0ZBIKIGTU
         w0cl4LP4UAVzSwXPBZkZZAU2D2TW98RARdVbZ/OP+Xy+ICwgfIthny2ek+ywHOZEdsqw
         Qpx+IimEx/cC08gEu1OQT65vw9seyCJfccoRmOE7HewvJ4WdLFUxvXekr4RwS6lMVF9z
         GF/FwV4+EY1vW5HbZjv1l9m2UsBoY55cVReVM+VvSHTOR/eqnntxHfZeWDpEyrjxoqkI
         rVzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7Du9F8afMN7bQjh2wHnIudKLizCr7OPXy5x2AYSsZ1A=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=fRXIkc5DUrxfpzHjJgYbzKMRaE1pri9Pzi+QREVPc1WseXlSXMJs+k9KggfnH+n9zZ
         PzVeiYPgO4cOEd7z73fM02kjhWXO/X2eFN9lqmlc/VrzAjcTq/QbDcupaoIEwGpXm+UN
         ApoqKZv6+T3WBXAPrcLL/+h4w0Xf3L60KhVbXvmPurfGr0FFwPvXAYjmefFTLpjWSePI
         gnUcs1yCOI1UESQDSOxdZ/BoemhJkoSALKuu9DfH8do/Fb7CqQ+E5wsGmsZoG6vFvn7g
         1/94iyFpkp2Jju5DiNJLdp28E9aawlKxiJN4EOT6R/j/tEcPs+Hl14zpIVv5+jle2x51
         4dVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268501; x=1797873301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Du9F8afMN7bQjh2wHnIudKLizCr7OPXy5x2AYSsZ1A=;
        b=v1Gw0es55ZAvIDVxfHtymUZKQoJc1I0eDVjkzlzm/rjbx4KX8ySuJMVJcaIEec5km7
         0rz2LXbBe5rfFhxRtptcLuQXE0IHto5CWKGqjfOUnywK1jx8RQdCOKoX5iubr9XDu7gc
         2rcOr7CMC83AtZ7kmN5/CjvfhJDANl8Orq2k9o2jO2q23NJnHlFR+tMnPYb33Ez/WvuY
         d54feBcBNi/fY5hNuQUVZ8AmDROTpmfqUU9O1VXMGzn3rzcnc+y1mwCWUJ+n9nEalNRv
         nsu2cNhMUo9ew0WxQba7b9p6Q3y9m0EI49hk+Lb7HObtdrtzLjCTmZjpDg9ecuACZNqk
         tGYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268501; x=1797873301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Du9F8afMN7bQjh2wHnIudKLizCr7OPXy5x2AYSsZ1A=;
        b=zrdNxn6wOGRoWjDDp1Zj2GJ6I3bHMcsBXq5nEdnVSp4xVBQu7zmvYe0aVDjIInzxIQ
         t9h43KzazSbcC++H4a5OFLrJZTHIc4PcjL0A+Klhkxd8piZPIOH7GxZNMjsH1IuZC8/5
         1a6JLlViER6cNKdHg35o7P/mnsRyepe4arNUeAdhN+YcKkJKjaEWggoiRQyQcgd0bFgq
         H7cISm6HHixYNWrc6mDVOkxg8syaxsSFRolPV/Iam/04Zrn+9gQsevu1brwX7wGypqIT
         79wALh9yrHycoe6DU68F9euA4Nh5f/vTvh3AyEmqnhU0uvhDohE2ieCctIu/Es22V3my
         r+dg==
X-Gm-Message-State: AB4q+uFXYxN9ODrZnMh8GaBFoyjTALNmeBPhmn+aoiUH7EubuGBIDB1k
	Pd2Sz/e7yjc64Cnca8NF/MhY3+fwFIfgZ6Yv9zJt+/z2Q5aiS5u4ZpcBuK+fdxgcooI/8WI6d3V
	UHseOulE8V8trov1U9LrawS4tK3Hp2Z8=
X-Gm-Gg: AZFdTZeHc9L1/obtpjK6OKcEM61KG/r9cR7l+feFoAwcyOdqDxscD8Kh6/mAMFeoP+O
	CpjD45d+GhzHtLUkEDI5K7Fvcg3AYRoTtjhUwzfZWuVbWGal+AG++PxylGVoflCXQ6+t7ByIap7
	NdwGABOdkRMHuvOqfppTmjhfFlqXsziafI1xYcjVGbTqrQHUUizXinnljOtBPVqOED6rgjiCHsF
	1oBe/N3HlnZIAJ5/zUNXxy3RLuMCuDEQYm4jZEqJgGXwgKpH9wiV6xAo3HK3J2rn4vprihIm26H
	3CDwAsro9m7Bn4h39Dt51zMqqUdxuj5YUyF0gQDv/QVdykEXv9AthbDfElQKDnMM12+v+ZQHoIp
	bGLEXg+MvUI8Sxu0wd/KbbukIoJlQQiji87m9hSd2v3dMW9OxT+6ZJObEOX8kxy2uVxzDapk/3G
	cF/7g0nkuHppa+Sa31i6FFLMkj05RPPkO8iJ0cIVVqcTE0IA7YU0qcPIUtxvOr9qRr4WgoRuxY8
	DnOIUO9
X-Received: by 2002:a05:690c:6e84:b0:8b4:deb1:4aef with SMTP id
 00721157ae682-8b7721bc7f7mr45336067b3.0.1797268501385; Mon, 14 Dec 2026
 09:15:01 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214025941.767479-1-tweek@google.com> <20261214025941.767479-2-tweek@google.com>
In-Reply-To: <20261214025941.767479-2-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 12:14:49 -0500
X-Gm-Features: Aa3M54rZdUL_DmL8I1Dv-jTM8TlBuqKaAA-rNGNw-xXgp9dN-rwe5WbdmtAAefo
Message-ID: <CAEjxPJ5wg98rGp6zLJSGBwkiRJHPk6hHLoVdPjs74Q7qemS0JQ@mail.gmail.com>
Subject: Re: [PATCH userspace v3 1/2] libsepol: align module_to_cil type/role
 set handling with expand.c
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:59=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@googl=
e.com> wrote:
>
> cil_print_attr_strs() converts module type_set and role_set structures
> into CIL attributesets, but diverges from type_set_expand() and
> role_set_expand() in libsepol/src/expand.c in several edge cases:
>
> 1. Negative-only type set ({ -t1 }, flags =3D=3D 0, empty positive set,
>    non-empty negset): type_set_expand() evaluates (empty \ negset) as
>    the empty set, whereas cil_print_attr_strs() omitted the "(and ...)"
>    wrapper and emitted "(not (t1 ))", matching all types except t1.
>    Notably, checkpolicy rejects "allow ~t1 ..." yet accepts
>    "allow { -t1 } ...", causing monolithic checkpolicy to grant nothing
>    while checkpolicy -C / semodule grants access to every type except
>    t1.
>
> 2. Complemented negative-only or empty set (~{ -t1 } or flags =3D=3D
>    TYPE_COMP / ROLE_COMP with an empty positive set): expand.c evaluates
>    ~empty as all types/roles, whereas cil_print_attr_strs() emitted
>    "(not (not (t1 )))" (matching only t1) or invalid "(not )".
>
> 3. TYPE_STAR with a non-empty negset (or extra flags/positive set):
>    type_set_expand() selects all types not in negset and ignores the
>    positive set and TYPE_COMP, whereas cil_print_attr_strs() emitted
>    invalid CIL such as "(all)(not (t1 ))".
>
> Update cil_print_attr_strs() to match expand.c semantics for all
> combinations of STAR, COMP, positive, and negative sets, leaving the
> attribute empty (no attributeset statement) when the resulting set is
> empty so rules referencing it remain valid CIL (including inside
> booleanif blocks) while expanding to no entries.
>
> Add unit tests covering negative-only, complemented negative-only, and
> star-with-negset conversion in libsepol/tests/test-module-to-cil.c.
>
> Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
