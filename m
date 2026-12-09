Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826971;
	b=KGLLfdKugoZBXrtPD6861Id6vXkCqqzW6ziQMZBPe4M0/0UOOWBm8yOhR67EEQyv4+Qa
	 m6syWYDmPplFsTUNgHFFS9zo9XTfjg2e33fOLCg8gVJDopBl6fejDp2aijHeMGonduTXv
	 w8QLPI1x3T2gwpZM4swkincrjZynAUvDOQQwwPyuxKUM8sZE/hgLBAYtHWaOFrNwU5ZPY
	 pjlSo+8E2BYO1HBKg+y5sumG3DmQ8cc4oECNa4mHQbMDqs+TIiakmWJShq3fzpzZP0XOI
	 8728Bl6ESeSGzGhAwbsVQUw5Rs6m7/6CsbODDs0+kqKvhMotY17/ZfCuv3+B+5HBidQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nO1VYIFlCBa8ddv47b8jSH9+8MZ0zBNmsHM9YhPVU9k=;
	b=r3cuUlWIaxG5TCVWrxdLHNsIJreVwNDl8mC5AaPysb5qJcHB2zvzNPtvTGI/UF3WyUsA
	 7ndyJmSv4ZWiEGxZLvT4K2CjDSBiOvzasQDHKBRKspMEjMIpK2JdPT7Ey/dEyxSmgmzgy
	 qGZpBGqPmVy986El8ktAXzKJ+Mm7cFMFsviWn5hP0/fl3B4FIg48tjx8xu/wF508N8bC8
	 kj0ztc1mqMzOGxpMZ3NMtdaAlKKAPxhV7dq6C1V4qHBe5LfAngaOcE//25W8wBSD4is46
	 2Luf6HjRvUloalJTkkV9Vwh8ojkHLus4tE5o7dWaPlF7D2brK5iGXqO7SgWVpd0Q8NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCl6Skrh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6EE606A32F
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCl6Skrh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBBAC1F0092B
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826970;
	bh=nO1VYIFlCBa8ddv47b8jSH9+8MZ0zBNmsHM9YhPVU9k=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=oCl6SkrhfcLc1Q11uGP45z7bjKudyWKYeIYd81sBs9Acny2NpyPx+ZbeKPG2PsxO8
	 0p9GNhDHzqjqMDazPZTbc9YHu58ImTWypRoa20R8fxLonVRMzPQU4WAJaJlOTY2HUb
	 9z70K7irLo5zKbDO6iBR7O/j9ckCLBCg3RezTUVGyVDUgabw4SwHYov3JGBrOomzeb
	 /I2dwdqekMCzaoyckkpLM9DhAdRXvMYrUFwDyzO5rm/3qNwISJlgJLdu0LDge6Nvw7
	 ZNyIeZrMcCmR+b8IlfH8Pfi6iG4Z06NlIYURjA7U8IC1mZWuCs5xodzVI72LmzhmPV
	 viiQPhzkhrCmg==
Message-ID: <sashiko-outbox-258927@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: take the inode reference before unlisting
 it in sb_finish_set_opts()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
References: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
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
Date: Wed, 09 Dec 2026 14:36:10 +0000

> From: James Sawyer <james@jamessawyer.co.uk>
>=20
> sb_finish_set_opts() walks the superblock's list of inodes whose labelling
> was deferred. For each one it removes the isec from the list, drops
> isec_lock and only then calls igrab() on the inode, which it holds no
> reference to.
>=20
> inode_free_security() only takes isec_lock when the isec is still on the
> list. Once the loop has unlisted it, a concurrent eviction skips the lock
> and the inode can be freed before igrab() runs, so igrab() reads freed
> memory.
>=20
> Call igrab() before list_del_init(), while isec_lock is held and the isec
> is still listed. An eviction that has reached inode_free_security() then
> waits for isec_lock, so the inode stays allocated, and igrab() returns
> [ ... ]
>=20
> This issue was found and the fix written with AI assistance.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: James Sawyer <james@jamessawyer.co.uk>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-selinux-is=
ec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk?part=3D1
