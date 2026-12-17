Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535166;
	b=Ox6yGRb0ywKF4yUUNQKFXXMcB1EFPhEhSW97uO3Um8uA0ntMtzmS3nT4yuqOR/XbdE1K
	 b1/Hn1l9kRQmV5Njm+VMYiMrVMSbxFqIkfRRxqF+OUrCInZY7lVWNmLWa4Mt4vk0C1BAW
	 BZ/v+lMRQ4pXebJ8N/sSVnzm2vtNl4Jcnor4NVxLEvKSCEEXjo0TNq+8a1KIfkNMEOTr9
	 L+V2GHdtDdXcfhqT90LxgFQhYXTZwx7WU4G+GN7ZDtGec8kR+5SV7OS910yb6yKBSRL7D
	 K42vGmtYhSqj3Pd2mvSdGa8gbhYQAUFLzVTijqb7B6+Z5wcISt5N0nPWdt3unnvl5kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cL6QZQ8Hq2Gh3hi290Y8EjsWgwyrtDHF+Lfx89cTVpw=;
	b=4vv+4UaLUVH+DMVg9pO1ZaZ9ZaBUfhvzFORlj9gXe0ViLBPwz0TwEraC3t0YAxLIoev1
	 Cjqf3eSZgB3j/5XnNYeoHJwsf3R8qVacBTg4iBkTyBHBgy6BOZ4L6fe+yA6AIk/rEZ+La
	 2pfHiX7JuE/b9W3RFXRMCKjij38R1h7NmqjqjNFsu2+xAOlGD4ySjXWcXZ5KAK1PhtbnR
	 fo1H/9DcVVoAJhP1dPoMN/GycurDwwipNiA+LaIVA69rB9SeBDVJ9FWPH6bnWBAMZujen
	 5gG+eRCHT3RFsFhf6SRgX1e64hqJhs1AfNoqkPHKgkaBZSyP9BPpaKqnsvmCZx8rS4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XJRz/wNX";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3FF606A33F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XJRz/wNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2F31F000D9
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535166;
	bh=cL6QZQ8Hq2Gh3hi290Y8EjsWgwyrtDHF+Lfx89cTVpw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XJRz/wNXOL9o3FhzpEZe26UY88Mk9kzWhuHLwUUlh9oXmSrHfkMpCrpHypJrqY1Ud
	 tng+wi+VdvVVKnna0MzUJCMfgPRD638513bmd0DqGHEULQA9aY/+fMpJJrf8ajWTbb
	 mzGNVlXFk1ZE9KVkrgcW5saumlaE9TzBzYCMZ058DUt1In6ZYCA+IUIGLjGOi3f0wi
	 8lBoeyoNJayWLyunoie8nvTNSw4+blNE9UOcx+F80L/hoQu8mkbsFcSRRcOLAPNbv9
	 8X8xNZ+SnlS078aC8V5VSf2Q0bvCjC7BYZY4bOGyiQVUyS2mNqN+S/2G7pAojsxMMl
	 0vv8CC3XMzZkw==
Message-ID: <sashiko-outbox-276034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selinuxfs: Fix 32-bit truncation of mmap policy offset
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261217191112.52-1-ndokutovich@gmail.com>
References: <20261217191112.52-1-ndokutovich@gmail.com>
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
Date: Thu, 17 Dec 2026 19:19:25 +0000

> sel_mmap_policy_fault() computes the policy file offset as:
>=20
>     offset =3D vmf->pgoff << PAGE_SHIFT;
>=20
> On 32-bit kernels this shift is evaluated in 32-bit unsigned long before
> the comparison with roundup(plm->len, PAGE_SIZE).  A mapping at a file
> offset at or above 4 GiB therefore wraps to a low offset, passes the
> bounds check and maps an unrelated (low) page of the policy image instead
> of returning SIGBUS.
>=20
> Use a u64 offset and cast vmf->pgoff before shifting.
>=20
> Fixes: 845ca30fe969 ("selinux: implement mmap on /selinux/policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217191112.52-1=
-ndokutovich@gmail.com?part=3D1
