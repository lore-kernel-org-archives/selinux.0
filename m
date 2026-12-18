Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577798;
	b=I8QMlFwHqdQ7BY1ne3nqoKLHtFmgiuZDfhmv76yuz7tnvrHOnY59yEfcBDwPuipdkWfg
	 ggzlKPUBCsnH65HwA/S4r3zTsP/kwfrfoXYzCHcIDlARs6Crz/ffdct/683LZsAoJVdi/
	 TQiotC0vYIzeUrH5loaIGJ/znrndzmZX5K4iDs4hVi7KnCAOU27nR0gAF8DcX5s9N72Sk
	 5oFEd0cqpwS14JMlcpTKCeYcteEwaDZ1xPWDvhuxo98M/uma8eWa4Fseudo3CHiWbH1B5
	 MhXA013YDHR69TQN+aDPpif17LXOAVbJHs5bZVcrhBKtGKXyrbRCzojTjKclZj9grCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=J++Yo1WkhShp14ZyN3vHmT3IhCTAVbubxVVxTAmR02c=;
	b=YVUAIwhfFcKFRb1nXpRPMxIkI3LASS9FKiTofdJxRvt16KVv7ZLWkbY9j5vATc5I8sZV
	 WIxTn0Vq/iSUWhMHBJjYj9uEXBEcNojeEPUC8bG+v+wiJ/ZZgchHbtiI/RayJvC2/YxdH
	 u7kyZRpNmo9rRSOr5PIS8sk/hiaBNQr4M+vt7mhU8PwNs3xduNIh114LBpyMGTun0fGzR
	 j8khw+NHAvrKw82ODglDcjJkvn9I8PBB1YMtD2K1E38bRawItQxvsvR9kl/vkIPaUzVo8
	 Qv1cz0VSBuqjZlqqlFsA3tcNnRIyxqedTspGjVxbwP8wmb9Y7is/TUIWMD0VG+pWPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvmbTCGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06DA606A32E
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 07:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvmbTCGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84DCB1F000D9
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 07:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577798;
	bh=J++Yo1WkhShp14ZyN3vHmT3IhCTAVbubxVVxTAmR02c=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=EvmbTCGvdnIym/3Lfym8krlQlX45um73MUKbvwj/SVAKzBJZPj/oYHOX4wquvxKEj
	 r2jm+uspuJ5c4EhoKTGpP9L90kcRIAXFuQTWdaWdMtoL6hlhfcL8vsv+WCfix9N9c2
	 iPl4B3LUkxYS5IYRbPCZxE6Fxc8wSesPjNEWPFwYR58ZLLzY8v4AroOUmMwjAX/5kw
	 +xxcOHPqFaGqIhI8aaA7PXB8QctMoxZw489l77Ik7ssSMgTBdH3AUDZ5w6wsUVcQjT
	 ehT7U3rPUlX81rKXXd0n71gMseOWuynBsows53fQem1PVft6Z1ItJqygAJIITvc2kl
	 tfi/4vaUdq9AQ==
Message-ID: <sashiko-outbox-276874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: fix memory leak on early failures in
  policydb_read()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: =?utf-8?b?c2VsaW51eEB2Z2VyLmtlcm5lbC5vcmc=?= <selinux@vger.kernel.org>
In-Reply-To: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
References: <1mW6X0tPNm96HEZ6fqir_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2MoxKBMzCtjQp4=@proton.me>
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
Date: Fri, 18 Dec 2026 07:09:58 +0000

> From: Vaibhav Agarwal <contectforbusiness@proton.me>
>=20
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>=20
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> [ ... ]
> Harness: https://github.com/thisisforlearn/kproof
>=20
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Fixes: e0ac568de1fa ("selinux: reduce the use of hard-coded hash sizes")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1mW6X0tPNm96HEZ6fqi=
r_qxHi_C1uDySQ3V03u8turnxqzoVITBt7yfZjr9F6Ry5miS2Lxfy2uXIpoJF_mn1DBLYWPSJD2=
MoxKBMzCtjQp4=3D@proton.me?part=3D1
