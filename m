Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762297;
	b=bnC7YHT33Eec/pkHS/1rMDiZOU6K8qfYU28XRDDkRB+JBwB7sVPcaGiRv/kAZGIKo81b
	 a9Ih9pWsx0vr2BO9eX3cpKge6OGD7R26Ur7vlqXPu6xOLnRUCekwLA++ci/WxIGLEqGSo
	 U38cN2kBmUgv5wpyuJbHn4PRmlS5Qijn9SA3LugjyjGZxLpeFX34gyYfR4pablyGey61Q
	 XFZ4sNrIdG+WY4q3d4EtNzICR67Bgwb/ufYJPmLWfT+6bRN1dL9szYqW3s2x5x6iO+PtO
	 GHlfLr1EbfYwo684TQtWOOE77k6Pz67bY/94EfLXPRde9zX5s2jNIpz+Igpr9E0X7lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762297;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SUmYH+i29agJV/yyl2DashHNp08EtZ1JP/zY6HVu8HA=;
	b=VImtKlpI5HX34Qjy3U/xI2ON8+Erpm0Yd8ADSqcnREx1ccFn4BLD8EON8GBbm1RHMSAh
	 4RZwEJB19aI3HOE4Lpun1UH0rCjru4AxgTRX+34UrQiYeSVsNvLTLMXUUnqQE3TuHyvIc
	 VT0ZV+7Khu88c44WvOxcEwSgv9VZhVFPoy2dFPgzFFvicuW/1+WZOkELx0DhpW+LIJpu6
	 +DCJol2I4JNPFewi9LvZHx0Iszh3fzSg2KcaDpO86ltnCjS+8BZM8abRh2WhU4qjXus//
	 qhZvaXes73t8ODlbhkhvarX0pMH5xpphqCw1p1DVnFGJNLJreSYg4aARo+q7IfiwIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlScb4BU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E1C606A334
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlScb4BU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71BA31F0092B
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762297;
	bh=SUmYH+i29agJV/yyl2DashHNp08EtZ1JP/zY6HVu8HA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RlScb4BU6wG7JFqi+0Z7rvx0d3FWQcx05A6VJg6eToITr2Y5eEP8s6NA35KD5yk/s
	 Cr3pff7QVrYcIqAgv8JfYXN0LHn22Wyyz4d8K8zYT467BSGf9U5+QC7GIbSkBEv5GB
	 NeXYMLErxb8/4X2FZkBCQxKsdJNDaAQ7Z/cqWvulDeWqo6VstGHtcEmLpTpiwRAD7r
	 H4ToTI9YpCSb1qmYFZQ1kBSF9lyl+Uc+2iRKHa7rbCTlwjsgIxhIGexN22rv9R8vq0
	 Yv0WjfFM2vpQB1wSuwuCye1VhjK7bSaJO+aGH2undpR6kpYhVVx7T0juVB0upk/ZB1
	 zWuN0TUFUesaQ==
Message-ID: <sashiko-outbox-257428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: do not include the creator sid as part of
 the superblock context comparison
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261208203307.32374-2-stephen.smalley.work@gmail.com>
References: <20261208203307.32374-2-stephen.smalley.work@gmail.com>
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
Date: Tue, 08 Dec 2026 20:38:17 +0000

> commit 5473a722f782 ("selinux: add support for BPF token access control")
> introduced a superblock creator_sid field for use in BPF token access
> controls based on the mounter of bpffs. This change added a comparison
> of the creator_sid to selinux_cmp_sb_context() when comparing the
> security options for two superblocks. However, this breaks mount(2)
> with EBUSY when mounters in differing security contexts mount the same
> superblock, as is the case for NFS submounts and exercised in the
> selinux-testsuite. Remove this comparison; the superblocks need not be
> identical in creator_sid, only in their security options.
>=20
> Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203307.3237=
4-2-stephen.smalley.work@gmail.com?part=3D1
