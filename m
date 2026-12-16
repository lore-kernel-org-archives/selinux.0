Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427439;
	b=Cn6famPiR21UshlXuigpCIlR7mgpWn1uGHU404P0FGLSGx8eJ9ZpeuEq/NMNo4wZUH7d
	 spmS52SmG6sqPuxm0cFVaw0lA99+h3ia7mrd47LRwwwTRNvHj+iEkiU6HuK14Nimoi+hC
	 Q2+LwYVs+cXoxtG8QKSE8f+iSoZGQVFA+a/fDDIjxZZ6+Fq3w7lI8dlT9oW0iWBi4CUVe
	 AzLN93muLXdvYJEfgPrvq098jcl5+GW1QHCmoD31La/ijdvr65BWBN/YZU68IqnnQSihc
	 ANYi3cCmCBcc7lImJf0eyhw1OIAMmtKVTBKVuAOXyiigMu2J819sYu4eqYerd5QDLeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5TsEXeKS70WlrSx1Y2wCSiHF4daw4yJOkC6NSFbsDEM=;
	b=ocbhCmZgHfC9wcV3KnXTyWgV482GBC5BCT/l6nDMN1fgi13JPX1YZKPZHvF9elQ/6Chx
	 IGM1eR3NDxNYNiafak8p18TF2+rnV8Rvd7bMM29hmpLFO/G048SUvMbKAoaFKeRLY3f6l
	 S6aWtHscKETROqQT4St3ajNt7THexWI8FzQdiSJwH8+CNp5YsekHXWS9v6IqGW1WGKQO3
	 iTQzzBR81k/KZTExeNlp+6D30XLN3qCqawlAlRQapQF4w4hVUXnjd5DsOWEJS3JorSkZz
	 aiQNWRLytRpar103vyJrjn01+CjByBXn5y5ANywKaLPZJaJqcU6ZDmBy5ospbC+FgCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZzbn6MF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F6606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 13:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AZzbn6MF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0B71F00936
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 13:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427439;
	bh=5TsEXeKS70WlrSx1Y2wCSiHF4daw4yJOkC6NSFbsDEM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AZzbn6MFnokMtuW6j3fqFH+GA3PhMagkVMsib5xUt379caC4cY69Rb2w9KZm1NWQH
	 tooFWPvzpZ2nR13kKH4nHahN1XTyfbimgm+pIwP7LPJdPMt7T1nHDGe0ElpL5e9DuR
	 Cf/Qkpvtc6LNapJpypQZ2OEM8U6w22zSSY7Rw/HOy7umM7oejoNB7tZBQE5L91LTcp
	 T3sNvDTnS+3FUPo0rZiaB/Lv2c0+UB81tYmhZ08EWDuVog1hei1a496hOJLzjoF7cl
	 cseqyt5tLp57umx5fmC91NFbnWr3EoP9zduC6ZDaIwvqsYJAFw6Uztq/iQ21QAofkL
	 oOVR1ME/E1eKg==
Message-ID: <sashiko-outbox-273067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selinux: free InfiniBand end port device names on
 policy teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261216131719.2364304-2-cgoettsche@seltendoof.de>
References: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
 <20261216131719.2364304-2-cgoettsche@seltendoof.de>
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
Date: Wed, 16 Dec 2026 13:23:59 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216131719.2364=
304-2-cgoettsche@seltendoof.de
