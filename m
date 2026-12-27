Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346156;
	b=4IEBAjz1s2VhF3AeFRb+42lK79uCDrp54N73qGcjW3MVgFTR078RGpPoio5EeR2MMkSn
	 bkr9Jr9u/AZ51C1OFLuEbKBB6sfz58kG+jTw+zzVZopdRbs3RtndINjMYlMqhN3LKXhWU
	 GQ/cI6t+orAvMUG3WE3sl5wZdZKusfDFX7C7W99QdPTPMKrRVR3kIkyICxQB1Q+HkwbVw
	 mRxcO9vYgwl6gLPnmJSvVtQOF2lv1kU1e9c+Eo+SQBOb0ZhySmPx6fwRhuGjmEMEUoaUq
	 Su29GLEj1CbNeQk3HjeFzohwUbZq1N3dp8cwJIyNcWy5ZzdQ990C1LpXPq8lqDvEIsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346156;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AC2WUBj1aVZ3TTyq+/iR6nzrVkXAgqIRNMQKyI+5hbI=;
	b=ESC/94egqjh4450J7gz7UzLKkxChpZbpBRpkF6X4/0/3/ApGoIqLyZl+BhgUN5f8Y55k
	 9Vr4e/DI1o9BXoLes5gT412Lx5D/EEZ2NsgE7A2HrxFt+caSj4W41RSjwbGHl9V5gaIgp
	 +KUf4phBrCkd14SnxNckHVsjcNWbZEYwOfv/WBllbyxKMbkWYwNvGHIEwrPmMcb8L64De
	 OQ/k9VjEcHPDQ5dxje1WNJWR5Rw3fEAYClYdDV7KmYJtGdH5ij4uAfum2mjEUU9R5lC3e
	 W6w3IhA1bmXluUMEgjCMTMv+dxmFOWpm75HpGkhy+ZwZ70aM2+OpwrRy1Ev3V9mOIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn+u8Dom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DA6E606A31A
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 04:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qn+u8Dom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E241F000DA
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 04:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798346156;
	bh=AC2WUBj1aVZ3TTyq+/iR6nzrVkXAgqIRNMQKyI+5hbI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Qn+u8Dom5JFPYhVZLs4wK5PeXXYw8y4wN7PU8B+jHpjk/LAAMvUN+6PM0yLH2dDIX
	 PO7QIDCme/Ui+wIVAyK3iXfV5DucARPwO709TLM3cuuwQUC5zZPM+vR1hbhsWc2OM2
	 qtFebQK0NBFGEjwecCyFEpSn5HlkkDFfTP0jHYdC1IwGp0lIWIZNkTYdOBtwuZK5eW
	 b3auRUdkOXEfQdp/lVz0YldN9WJYYvuXC52OpsMWndtZNvzWmYomGpj2Ag81WVrHY9
	 jUCxESv1l0lUPvKkQOjCJJUByhShop/kdnv2BUr2kWHfoFaQ4E+cPOuW+al2djJPea
	 LYhRINl0jbNYA==
Message-ID: <sashiko-outbox-289402@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261227042032.1055-1-gofursp@gmail.com>
References: <20261227042032.1055-1-gofursp@gmail.com>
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
Date: Sun, 27 Dec 2026 04:35:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selinux: enforcing_bumps permanently demotes open files off
  I/O fast path
--

commit 6ebd74749169f1dd7ee8ad2399a1ecfc5ba15544
Author: gofur triad <gofursp@gmail.com>

selinux: revalidate permissive-opened files after enabling enforcing mode

This commit adds an enforcing_bumps counter that is incremented on
permissive-to-enforcing transitions and folds it into avc_policy_seqno()
so file pseqno and task AVD cache entries recorded before the transition
are revalidated.

> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index b91f914d292e5..1a92e6a6c2b52 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c

[ ... ]

> @@ -1206,6 +1219,14 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
> =20
>  u32 avc_policy_seqno(void)
>  {
> -	/* Writers hold notif_lock; readers only sample the sequence number. */
> -	return READ_ONCE(selinux_avc.avc_cache.latest_notif);
> +	/*
> +	 * Opaque cache generation for equality checks only (file
> +	 * pseqno, task AVD cache): policy loads raise latest_notif
> +	 * and permissive->enforcing transitions raise
> +	 * enforcing_bumps, so either event invalidates state
> +	 * recorded before it.  The AVC itself keeps using the raw
> +	 * latest_notif, so decision seqnos are unaffected.
> +	 */
> +	return READ_ONCE(selinux_avc.avc_cache.latest_notif) +
> +	       READ_ONCE(selinux_avc.avc_cache.enforcing_bumps);
>  }

[Severity: Medium]
Does folding enforcing_bumps into avc_policy_seqno() permanently demote
all previously opened files off the selinux_file_permission() fast path?

After a setenforce 0 to 1 cycle (or a late-boot switch to enforcing),
enforcing_bumps increments even though the policy did not change.  That
breaks the fsec->pseqno =3D=3D avc_policy_seqno() check for every open file,
including long-lived descriptors already opened under enforcing mode.

Unlike the task AVD cache, selinux_revalidate_file_permission() never
updates fsec->pseqno, which is only written in selinux_file_open().
Every later read or write on those descriptors (via rw_verify_area())
takes the slow file_has_perm() -> avc_has_perm() path until reopened.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227042032.1055=
-1-gofursp@gmail.com?part=3D1
