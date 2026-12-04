Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360991;
	b=K7SECGZ5/55+qNB8C2w4g5PABr5WMrHW9fbx2gufF3Qwu13n7biHTGgbwdJdKWwOkJsS
	 k0S4bKW3o+xY7AEf/suFtt+grrlHq55qKHwKUnGdIFeYLIFppUz0e+oqaa628S0UdqEzf
	 bSA13T2vvjetOf9fgsrDNKi5+Xn7DMKGWevVCTfRKYcpHl/3fP6WV8BchSquY5RXSzdej
	 6gedvLcaeAZYo//rBNiU1eohKYpVgALIVnUte3DZcValehYRlgQF0hii2uzoVhxHmGtzc
	 YKG1D7zn1ob81lBg5bdkA0Kspzejq82NBPCNa4+hIaPnG74OACRk3w/vvSoTMJr1xxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0xIwlVDAq/Ji4h/EJLXzBnxhSGTKgzK5LkW/XRc77Bg=;
	b=vRjnaxigrRwGbrkDImiu6EH21RYmL9+mKTcwERI0Ti4u0KYI3ahq7ANMCV/TgzkPdpmZ
	 OtzoySYA8oxzNmwTXKpcvXO2l8WMzchSOItydcvz+3IfGsYUXbmrnZmParswWf2JDgJ4u
	 +ADY1iR3I0K8K1Fr7QOTTTbFs5S/JNld61XBF+W0zBEV2SGTljbjrDMegxYmWU5jrY4oq
	 Ny0IU+u1w/YdNM0u7RleXCrHtWrkw3EPj8+MUJFZDjE+XCpuldUSWq0M8UUHo8b0+dX7A
	 U00ubXYPd62azvh2lAauQTawJhjoJ6pzWRNiQgVefTcaU6SXhKMN9PxFg6zL3D5Ftow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQOje6d6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A80606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 05:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQOje6d6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE481F00933
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 05:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796360991;
	bh=0xIwlVDAq/Ji4h/EJLXzBnxhSGTKgzK5LkW/XRc77Bg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=YQOje6d68SBKBoIJ2Uw9wZsHy9ONZBlc0qg/OwwdfEBTI/+yxGrfl1JBzmneJ5SdL
	 ZCT6JGOClwOddel4Cm5HWihWlKBzmBK0VgMFKn4EtE3+xFavNXOQVt1H2VGsQ4QKOZ
	 4tlNbplMpqp/x4Eb/kiBvcpRh5xhNop0nDvH+H9lCHlUrrfHK5FVKxVZVgLdinFIUG
	 WRu4fYErHhdSo+H7j5aSPfpSulRlLFSXmPNXsHWJUfBJyLyycTJpKc7wdr2Wsx9zg0
	 Nn/fMBWEVPy2QkztHUy1KgUQGpe9KQ/ikdaLDxGtIHmGUjaEFiXZW5HtZwCKdbyZ6D
	 4uNrDsFL0f9Yw==
Message-ID: <sashiko-outbox-249113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selinux: Free MLS range category bitmaps on load
 failure
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261204050408.1459808-1-haoxiang_li2024@163.com>
References: <20261204050408.1459808-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 05:09:51 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

> After mls_read_range_helper() successfully initializes an MLS range,
> range validation or hash table insertion may fail. The error paths
> free the range structure without destroying its category bitmaps,
> leaking the allocated bitmap nodes.
>=20
> Destroy both category bitmaps before freeing the range if validation
> or insertion fails.
>=20
> Fixes: 2f3e82d694d3 ("selinux: convert range transition list to a hashtab=
")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204050408.1459=
808-1-haoxiang_li2024@163.com?part=3D1
