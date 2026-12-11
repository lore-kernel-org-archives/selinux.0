Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998222;
	b=nq1HGrfoTWzVZzLm/8V2Pp1lnZq5H+Dyf0Jqif1lbSaZkMEGMnPlgAqND90L1WZRR4zm
	 cXUru0LZ23GIuGMYA8oHlzmyqX5FwkuoL9y0e/ZKJ9RxYP40MfREmUmnLYw9smewfcDyO
	 +ZvE4/WRyo2sd5VHA0+F55TEp8BM1E7FU5V6HW7myGehZwrZ7x15/6u1ujle13pMIykoh
	 7No/OHrJLkPe8V5/S2pv9u7gVgzrbCJrdbK6W7NosiHV7dIt2fIhdgvdf4kH9WrfhNpIe
	 VQ+Jke3idwE17GyCf9FN1iItHAQdJudamfAK3JLnGlB5Z6De0DUxSFjPciZVjt7WGLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zseGEat7qT8p9Vt6sr74T/KU4+mbzYJ8uZfkatBcGfM=;
	b=MHlohDDUxxzyn1TuyRlWGjh4pkUNSU0W6wxnVUoodAHAh1WVk5k0OuSbj7sjx5W91hKd
	 koVXnx1aNemCpHLEN8FTd9oINRGPvLC7mSr1lZDgUCWaGuK+/InPP2sqK4LUXK8oilDRv
	 mMoRGS6AgoOq2r9RGlF4ETEnuMQ5Rap4Xo6/EDpFOW3/1Fi3hrF+cW4gVyyboGjVj2eqT
	 vy/xKDwyhyVVjTxXeuh2QSFwasjAZqKGBqb7VJelXEy96MlZTquA9rDO5wUvTCeNBfPU8
	 8iR2iPJASNinaSfjrpEu0Cgee5gZDspUM2EheIA2Cl5xwfnynkwDc4TT3AtuqDRpjxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKiqkPVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8771C606A338
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8771C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKiqkPVQ
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso494019d50.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:10:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998221; cv=none;
        d=google.com; s=arc-20260327;
        b=NdKYzkZseK3Q4VONbCGc9+YAz7n6idGlJNe/gd4YCYpfnUFhmoDWRZ6CB1P7fWvgC0
         DNNZX7kRuTMLABLsT0AzsMbMrCPun3adPtMyZrfhVDZGlwx8mID+fat79qogLlawxah5
         iUjIUtsRvtIO7jDlBE7e3d0u3+a2HO7spDPY35QFWmG255ZrSN44ijso4h9E0kS9tqwh
         B4Y+eBqVjRQNN3/2TekgW+4dO1037pcxO6mxLzYwJNkelmn5tKfiejXFpxgRPLC+3RPj
         HecfiqEbY8JQulZibQsVhCnUMkXLrH0J/3+uov2SOcgLM0F4StvjpEbxe/ZF2TBZtmNF
         s93g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zseGEat7qT8p9Vt6sr74T/KU4+mbzYJ8uZfkatBcGfM=;
        fh=v8fnho7KiY4Y8stiXjsEueDf3I8pFFRZY8SPl/FTMII=;
        b=NNa1+lWPW9mA+ShqpjOlBvjwxGjRDTnISRlxFkUWcOdHdllYF2Qq7J1RiCwEx5Usyt
         LNVWj+2lEMw8bicbDYVIU+9RDwRNEFKemcUJrkAEXf01Qo1ox1GGC9o1jNI8u+fI/6l5
         XReQgpgA3f/sPKl9xVJWfvV1IUVwjBiuvE1kcxs4W4yqrcb0ZpCC38xoyL/K0NjKYzT2
         bg549/QdLCYIq6bk/Y2WylDqPI3svhDLajSAxUOv/PhYRP4i8VtASNLJK9pZyGT0vJvH
         ggk48SzDsX6HEarplEuVamChTXeummAC3/4JpfghmknnP889k5NNQ/ibiqHUiDZQeZTO
         fdIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998221; x=1797603021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zseGEat7qT8p9Vt6sr74T/KU4+mbzYJ8uZfkatBcGfM=;
        b=fKiqkPVQiXYNssEUkPTtF3I6yam93sQly9BtJJzg78+SdP0rY+BIPdG09CJyyw8va7
         IWHitJThypkeD9+0LJTdMUHoKEFThV2Y5u2vbb6kJ3DSlcZNwqerrqW+5tgBcy0kUpKQ
         GZGG9BuwW273kOwdYBcijj57nefpfH9pMevFdZlPF13WSodlmSjW1agHAL53nZGI3rNF
         u4ymLflfNESF7f+FwlQNbXA2yLbKjiELFcJa/BCB/ALSj27sQgnPiPjCkqe2UdYMpgs4
         wi0N9cIuJyiCnzC1KgtqI4zrxVUGT2uschQSE7ayHVq5z1XkMECB+1kjfgk/hjE/2pzB
         WDcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998221; x=1797603021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zseGEat7qT8p9Vt6sr74T/KU4+mbzYJ8uZfkatBcGfM=;
        b=zUQDcAPUp/hDf3AGJw4z6BB1IUfLwYPolVD7vtIkj9leTY1s7k1Ro7/bxjk1UD5p2b
         muDh5qc3khdnJzeaXT5OGw2AK43qoAEMp19KP2VYO4LtFRbAoI34sf7T6OrtYAN9SKov
         MNe6A1bJjUgpZqCYUYPRwgwElTI65eXm0dK10u7EtzlTtHbWcz8QiV4Z2O/oGkHrCkCv
         BPtKSipSKws4xhlVDVigcDxf6ChTiR3YkqVIzPemJaXUdh8RG/DajlZFX3elTdslQqJb
         6wzV8RzPd1O2aorGFrOqJYVkbX5CBELLRNRyX8b0MjriVBzlWnDuq7hnTnJYEef8gP6r
         u5Cw==
X-Gm-Message-State: AB4q+uFMNxodQ/7+n6cVxrdEH/wFKMg5kC79ci2TmT9vEvI4qBMX4otE
	adhO5BEQDYudN4pAsnt2M/Jp5IgHivwYQhVq6v5p1RA81Db2yOk8xVJG4Ol27IugC/blBZ8D7F0
	wkxRFVj1K9mPCS8DbTMYR8aAyj5olABKLdi3O
X-Gm-Gg: AZFdTZeUOjASk8KTOvHEavbysP5+cC09/VFawT8l1LIq83FPb5Xp9cQPRgdRhBwzIMk
	yGPl2CG4nmRNxaPzawxb+gnLa/V2XHXxAEPF2ReIyRF9WDDgSFiCN35RxCl4FR64QEZxHfxIa8m
	RVLMwmPwfeaG6+ba+4VBbt32jTlIrfne6gYrzGaahGzlIRbgIwSULqHot/tn+l/CF6NtT05xZ/q
	H4/91O24fwtLaBB9oi9YzmBFqL4aZeLbtYqAKnHE/8L3vQMORp6XTeslvEfMH/64nqyPf5WxQrR
	ZF+GdN+bzfZC4laD1yCB/ki3xNVDJVuDcKRGtrgdY3LjoDd9yCYl/WTn3bqq5dwGAb4S1XosaxE
	PjtUZ0dOOvfjtW9sky+i7SxUesa4O2b1L2Lu7ln1Osyz9UTNFn1SvA+2N7nC04L1GnKHcpf88nD
	Wd3s2cKx9RxHvATJsC47iqrJJF61lVZU8MN1wraEK2rgzqF4eLMGnGmNqM1HFYEQUp3Ms8u3d9C
	zA8mGCm
X-Received: by 2002:a05:690e:1c1c:b0:67d:bac1:cfef with SMTP id
 956f58d0204a3-6804febf2aamr1839880d50.9.1796998221383; Fri, 11 Dec 2026
 06:10:21 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210201139.28215-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:10:10 -0500
X-Gm-Features: Aa3M54q3X-kC-8afXIrEvb6UrXWvTz2HV_EWXuXzLyOPA4ynrWkyiHknEKarIpo
Message-ID: <CAEjxPJ7eF_zGiKtsTE2w8OPM-72bB_MaJ0zUT48Teb-uujFrFw@mail.gmail.com>
Subject: Re: [PATCH 1/3] libselinux/tests: model digest removal in existing
 xattr fixtures
To: selinux@vger.kernel.org, =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:11=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> The substitution and match-limit fixtures simulate digest reads and
> writes. Wrap fremovexattr() as well so removal updates the simulated
> store instead of reaching the filesystem.
>
> Reference: ANT-2026-H5JTK74F
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

I am deferring this series because it has some issues, the
digest/sehash support is unused in Linux as far as I know, and Android
is still using its own custom implementation in its libselinux fork if
I understand correctly.
Can revisit this when/if Android migrates to libselinux's selinux_restoreco=
n(3).
