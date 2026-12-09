Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830566;
	b=y3vDsi+D6XWvOirsVhjp74Rl+t2btAa20vljW+2TcKPMA85U7YYkjR0Yrr2PiMBLDY8z
	 bm6ibdcneIGoLf6lBSvk6NuNmnsI49Jk2umYtgcWiRMv6pRCD0CbybK4rLomhstUyXivQ
	 DFySU9aIoFDijJUbNPNo/+3EMXId30z3j7BVIVK22/YDkk8HnxbnRxvgdImnAoBFVQMjZ
	 gYj23VM8EJuMZ4pqmXof6v6/AWoxx4orubM2ZL/F0StcD9bv6hclZ4ps0b9U3rnBPqqGy
	 c5ad0dmTvYChe4/knhPFSPTuzPBTbsFP7zocTvXe+DqGOa/8BYprdysUrY0p834670g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kcrJX300aZeE2ISMD/sZv2RZqysBnj9lG3bxLFkwoZw=;
	b=ztq/c8/HqF6Ba0nSgu+0VyncPqtpP9VcwLOl5n/nsaA62gtyfYmmu9lWWD+qIUbX1V5q
	 5icjlNB9BSPM73CIbqsgzI6nBo7Kz8GCt2ZjQ6DuThsXOi4Cj1dKHyjmA83WJo0r8W9qC
	 QRSZLNhQTFL3wE/fD0H5Gt4gTh+CjGhchBmVB5VV6i/m+15GANStwcpIlmWoaINRqr3PO
	 tRkTYcdF5ozYw1oWwUy6YL5Mj1A/MjOQWq5f9Y4uMpBdLP6cKWeC7HWZfiVibbewMXSEC
	 5SnV49FM28aEuPrdp4tRat2mQbPOy04x32t6AMvX4CXfxEkKTVXd4LobiQSDIs/bR0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSBIZo5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248BB606A31D;
	Wed,  9 Dec 2026 15:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSBIZo5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9561F0092B;
	Wed,  9 Dec 2026 15:36:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830565;
	bh=kcrJX300aZeE2ISMD/sZv2RZqysBnj9lG3bxLFkwoZw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSBIZo5wWHmMiWFUXEsOK1cMpX4BCaJhdPSrWfCUoMmEYAD+ZWBFPar+PamUtiB67
	 7vRqP3HSwt+KQdw9FpSVGaS6UIuDxShWruL33iIJyTNkYZ2X5qIiFN211sKFGdoOZb
	 /AD1631pOKZg0O4q0C9dQOqSwFE9tLC+8JWvZk9JXAd8Xok9E3GyvP6FZEcQbf98B2
	 /6E1FmTPL95ublM+k8SrWrwGkIfEqZ/lO12ojgS2D5BwKIxTHrgr3jBMVzo65uNnqL
	 vc+Tgeo7w3o2Kw4BPooB471I2CP3IghqTZLyFKYqLBBvPPW4if20ZlMLy4EtyuDn4U
	 nApXmKnv3VIeg==
Message-ID: <sashiko-outbox-259062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 00/26] exec: move sleeping work out of
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: linux-perf-users@vger.kernel.org, selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:36:05 +0000

Sashiko has finished reviewing this 26-patch series:

- Patches 1-3, 6-9, 11, 15, 16, and 18-26: no issues found.
- Patch 4 ("perf: look up address filter files without ctx->mute..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("perf: copy ioctl arguments without ctx->mutex held"): 2
  potential issues (2 Low)
- Patch 10 ("lsm: add security_bprm_revalidate_files()"): 1 potential
  issue (1 Low)
- Patch 12 ("selinux: revalidate inherited files before taking ex..."):
  1 potential issue (1 High)
- Patch 13 ("apparmor: revalidate inherited files before taking e..."):
  1 potential issue (1 Medium)
- Patch 14 ("exec: drop exec_update_lock after the credentials ar..."):
  2 potential issues (2 Low)
- Patch 17 ("selinux: detach the controlling terminal without exe..."):
  1 potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 4, 5, 10,
12-14, and 17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org
