Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677862;
	b=NM2r8igqo/0Ip0qqfT0z405QDhnfTGuxQa2gWJ0u13KSBcnKM5Soy9/lpskOkz5UXRdm
	 RVcXCQ1Y5bC6azhXXfEcp5SnobsHBISLcvVE69kwiI5zJiFI/NuQQ92x8uUukVPOpKH1M
	 JCU0Ql+7N/UpxWJAxQH8WMxD/Jb3GJ/SvWLGWc+xTwq2LWiEwiVlTNLvCgNI8wubE9G/U
	 nUfzWqvRpyV/KXmAZq72YxYhxPV68LJARHo7pC+5riimijSKPhqaNauxV4N3JFtyWu6ZD
	 R0+qBOSQOOIXVrbq5KP01a6TOyU+S0oZFOlWQ9FuIkiZE48fg5wNhJhPSNZ6votLsHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=blHUblLNLaFQgzt9Zo7YemosQTuhS0gJcw22cVa8Ge4=;
	b=FhbS+JJ35ZebIzZ2QiaERgCYmpsx45qu3RLkoxZQx5K05Arb3tptG2CFlPg4RbuLZSXH
	 x8JvW/BaKndhiYpg4vwRZs5CuF3ijNjzJTIP68VfY9T+g/w1cOpqOhET8tAQc+jk5Nshv
	 pQ9LLlg1yom3bAev2CW0HejybeBH+EQHB3TxUag1iRThbXLfAzk2sklUWKOtPriNhoxhj
	 BBDxTYAIhAQx3o0KNEi1ANxQnHviPPQry2gQdMsqKJ2MfuWvigUvQQ/hh9ONxnOoAzOxv
	 pf2/LMQCnQ/6V50zPeHWxVWSQVP4N3AwMhEcq0FjMlByFOPX4VcPgfOh6lS3yiwDCWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BderzZwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8305D606A31C
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 21:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BderzZwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F651F00936
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 21:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677862;
	bh=blHUblLNLaFQgzt9Zo7YemosQTuhS0gJcw22cVa8Ge4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=BderzZweEZvFBNqgxC9ekc3bhbqI2Lr5Uo0wobmpeCjOiX7hP3YbdaTLX1O4nMiYI
	 P52g6VPSni5HrAcPpI1nr7bXwRkroFPX3KfGzuvleVwb4t7HvPeAmUwetNqkDqoDSV
	 2SvSujjP3+p0VEsFIzz8mWeVTgl45W9KMOPfbqP/q9e0deZt2Puhx60um0TMglglPu
	 r8OsGv/YE4g2OJWbY72XUcmqaB04mN4uOPFrDZoxu58wu+3Q+B83tDQDrHoYRaU371
	 V9VUgzHllupZHwhqoWnKncVXyarA7oZfNHmtRuDFY4RxH+DnqYoeUVbb2eSez5/oRl
	 VxWTCd9Xpao+g==
Message-ID: <sashiko-outbox-255120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7] selinux: validate primary symbol count when loading
 policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <179667071635.365795.6134294516477600043@skku.edu>
References: <179667071635.365795.6134294516477600043@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:11:01 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>=20
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the type
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>=20
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>=20
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzalloc
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179667071635.365795=
.6134294516477600043@skku.edu?part=3D1
