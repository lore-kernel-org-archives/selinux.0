Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425349;
	b=5o0um8mxQ13OotLdMVJoshhvSkLiwhbJNB9MenHmUm1rag8QqkVtoIEHuA2meGQlGqYc
	 dmsu0IgYyCgQWtj7ZY+htF1RCF+QwKXWxEKWsgulArsmlNgzCHOj+C0ETi4HLQRPHGgEd
	 BPVCeY+l2hh6vJPbbZHyMTL6GK7S5RiDNGv266xjtQiqrbCctiK3ajZT1M6AQ+5lmgnZz
	 EjSE8DH9CamkbmpSQO36rD5I6Y9IeoFBECovQ+scgU2kWKElo5vasA/20MLBObmywic42
	 WkBUgQAQ3y70h2qKMybOcqXuuyub0mos5fcrYQqWb6TYh3G6YXOPqzm8aCkfpUnR3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z32mkfT6p/QZmA20p+7e1hqa4E+gtG18wF7oy0yeuy8=;
	b=1tKwb0QhQrDlc/jdbust5lpuJVpO9bqtY5ZcyzSViMr0O/nGmTlJEmVFlOXY0Kd6nMWA
	 P65nnf6VPyuGXc7fKjBZVs8nIcl2XdbO0WA4DlYaO95kp+ZMTYuNyasdwWkqjEgXlpUW2
	 ECiGzvaLWhpea177lOLvcxypxTFD3KSLmFwFOwcg7+WkTiUI6pW+6SH6ivPlb7XO8wWGQ
	 BxeKwt157kdjp17aJ/zwiJxpt22Oej6S3eyY25O0rJAH/Uoi61x5CDHV6j4dvilg0l44O
	 r91SXyhMfnYajX3pTGKByapxSlMg+tMxLGCYfNksuYz9yLhcIWbAzXXci02pWm+9YPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QA7OYdMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA49606A322
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QA7OYdMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C98D1F00936
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:49:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425349;
	bh=Z32mkfT6p/QZmA20p+7e1hqa4E+gtG18wF7oy0yeuy8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QA7OYdMd/AbitKHE+4TIWN299iBNG/VnoJW0uJuVOffmdufC2Y1MfwyTqctCZoKlq
	 GNl5P/drPrYu2fL87Idpe1AzaWYU56zVyZPZawtoE7WyYAorAbPsiTzYAsO0qxk7ta
	 Depv9QxIaGXZZfF+hLXcYReQvSDlLXrTjmBofcGe0SwBsMT0udZj+jxhjcOvaQXyri
	 esVgw3fRgwaq9PHor+Zk82Qvnh6oMXeLZDIi9JsIM/hjZyz7cylu+PAWeIfj1qlWHI
	 PyM0hPe5uSp4dJ9BuN5ckpICleLxVIHj3bS54k3wnB3Vm1s3aYJbN7C/TYTUmrgqQT
	 VjZSyzOYgtFOg==
Message-ID: <sashiko-outbox-273036@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: remove unused AVC update events
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261216124046.2312567-1-cgoettsche@seltendoof.de>
References: <20261216124046.2312567-1-cgoettsche@seltendoof.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 12:49:08 +0000

> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>=20
> avc_update_node() is only ever called with AVC_CALLBACK_GRANT or
> AVC_CALLBACK_ADD_XPERMS.  Drop the unreachable revoke and audit toggle
> cases and their now unused event macros.
>=20
> Keep the remaining AVC_CALLBACK_* values together in an enum in avc.h.
> Retain their original values to preserve the existing event masks.
>=20
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216124046.2312=
567-1-cgoettsche@seltendoof.de?part=3D1
