Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753157;
	b=XZKtEcZ5RztXgaVn1MFbCtJo/MVQdiWnQrdwzhCAYW6dJDTxUWav8BdrZAcMGygaYNFP
	 tb4MK4ONP9pmi5nkO1bI2o4TjNT7gTEVAescoVbkBhHXbXqDDjLMHfNs6AVXeivCsg+Mr
	 0B2JenlDpf8YRtnleqXTaFwUxRhAFD7t7qVn9R2eM13kovDrB20dee1Nlsv7EiJcvOL37
	 GEjQzJo8Y2zJrHLDHJpqISQ8W2S/xCnlBencBeysMV4xBZYhwXvbqe8iYhgBanlcYvsq9
	 iPfHErqilBjWHThHlpcUBE0e6djj7ZGmd0upuUJWshNS8oYb5+7RMYHPoVh2Vg/Xr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753157;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/b55dgjfDFV/ZWfjhT5k29LlkIufdYAGf+m9Z6Wxr4I=;
	b=YmyXyXy3YqcMyR+xZr71dsKMY1YSXowD0r8AEu9wClcAtZogqwNpV3hgtGZINoSNuxmS
	 4FvsAZY9DOUKVucgafM6bNtozGWEdeWSfEm18mTpRzna4jmX9Ve8PhRPTgwN11lZ/XG7s
	 HVWzUBoHfUIXA/035b4DJaIsGfRhi2uUfldUne0LXJegKUb+x3ZgnYBzj1ZdkO5BjR17t
	 z9XWTT0xaPdx4iPKxC3N3K10QsTHfc3kcu1F/IraDV4dUxB0+sNMc7+wpyUmcMvUfIILw
	 queoI8K0MSbw0EEEFZWhnm5mL3hdDPULRQ0PLJUV4lTBlLxmlsfCA05YKEv1Pgk9Z7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROvH42HK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A499606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 18:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROvH42HK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EA101F0092B
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 18:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796753157;
	bh=/b55dgjfDFV/ZWfjhT5k29LlkIufdYAGf+m9Z6Wxr4I=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ROvH42HK/qNOB8gQrAQoTnpZEFdg9nkZ8qv1LYwuEpBBbpx6u5SnWUjzLCoB9ph2y
	 59hyp/349ybQGiTHYpOOOaK/Ap0D6jHKOICSqwybhDRjXS1BPGh4nOw1IMX7ivbYxk
	 qcKigExWWANrQeihJr/CUvk53rCRh2SN/4jzp6acKLmdBktjR3TvCjY80ElyhSm8NY
	 mroQZuhsVjCISGhdz73lIDr27FbzbGIzNYeanqQw2hrfqijiFuWHB9UU9xK/VvxaA+
	 QtrAOK23KhAXljvazeuJms9T6aH6soh0CffygqHseT5iJZe3pD7WP+R598Q5yduRZV
	 yCqV4k8anV0Xg==
Message-ID: <sashiko-outbox-257214@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] selinux: do not include the creator sid as part of
 the superblock context comparison
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261208175644.29969-2-stephen.smalley.work@gmail.com>
References: <20261208175644.29969-2-stephen.smalley.work@gmail.com>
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
Date: Tue, 08 Dec 2026 18:05:56 +0000

> commit 5473a722f782 ("selinux: add support for BPF token access
> control") introduced a superblock creator_sid field for use in BPF
> token access controls based on the mounter of bpffs. The same commit
> added a comparison of the creator_sid to selinux_cmp_sb_context() when
> comparing the security options for two superblocks. However, this
> breaks mount(2) with EBUSY when mounters in differing security
> contexts mount the same superblock, as is the case for NFS submounts
> and exercised in the selinux-testsuite. Remove this comparison; the
> superblocks need not be identical in creator_sid, only in their
> security options.
>=20
> Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175644.2996=
9-2-stephen.smalley.work@gmail.com?part=3D1
