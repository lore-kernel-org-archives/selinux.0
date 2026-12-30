Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636174;
	b=eSEV1QVr7QNEXTuXvizySKnDX4kbZSUMvoZoSA/cIPtMwx4sllWe1rChK6/d9pWGza92
	 Ve1/4/GLljtNRbiSMtKlUkjnzem4GI3yTRIjLievNedn7UgA41+KB8IgG++n8PUMY3CDy
	 WYbKaQkf7vYLcsB+sJWPN8l+4VEUtglAeqUmWdtd8kl3F0AFBwmLyhZ3V8ris5KmiilYY
	 4Wacd4hTMg5+za1toqK1oafDmDNfS+ehfVm0w6jpdu7PM6e0nM1jMCl4oEgxxw1Aw760e
	 60GuEJ6k+hKclewwCYo/hNBakk7xw8ietA5QxftpngxGpPgXMdP4RldVPoCuVmF6EFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X3aVn4TxiD6KTLcoyjsAu61z+/Xzi+vEQkeXDOTorJE=;
	b=nk/M4SS4Lyoaly726Vkv8JpznJvEr/CHqKbtyy+Qox7jKALp0kdyxeLzwLzB9tqokL0Z
	 xMXGY4IETGGkzu/wpGuL9Yy4XqGjuBplfZn1CgfQK+xxY4JwMnAP3ISlJhm8MUnRlxcte
	 6eaXOuGEjVNg4Iz++XTv1lN0P4oQd1bYT88Pd2/GE6kv+IKpLTheXHjTY8SvQH6c5OqV6
	 FF2TXwnIXKeAYBlx0uSpBq8aZfuK1iVw6ntuR9uVjHDH0EGBNKEfYNCiIgeWtsC1qh6ww
	 xsKdb2Rdc+bLE7Q/3jFrOJTlpdsWqHa+nC5gkxFafdMywmBz65W+ixTBrfe4nxUMeiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aidNP7xr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F42606A31F;
	Wed, 30 Dec 2026 13:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aidNP7xr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F661F000DA;
	Wed, 30 Dec 2026 13:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798636173;
	bh=X3aVn4TxiD6KTLcoyjsAu61z+/Xzi+vEQkeXDOTorJE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=aidNP7xrc/mNEffFQcquUSgQ1qJ1iU31wPCpR+VKGPYVjg9Yk8cO4rU2A/lEMOBRk
	 8Z8TYbxkaZUeIgJ/6WrKUdEojF4s6eIyFbxMePsZdmgHHguFPJzUqWQIr/bIPws2NY
	 8bI8B3GijJFwGd0UnjdyctFFBG/CFCChkehTzceGhj6EqkhwrX6WT/oBql/nk8gzo8
	 gwHYEQQ+2Oeid97iGjtvE/qmBXlNGzXf5HGDbaF/ym2z1/OPQwpghL5e15A1qQc9de
	 rvlWucebF/+rJYo3mbVNtrSL4Ad9ZofUo/+FsW1fODu/sh0fNDggG3AFfrMLVi4Zk6
	 T85YV9EF/Nw6Q==
Message-ID: <sashiko-outbox-292847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] selinux: don't check setfcap when creating a
 nested user namespace
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261230130025.11225-1-danishkhateeb03@gmail.com>
References: <20261230130025.11225-1-danishkhateeb03@gmail.com>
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
Date: Wed, 30 Dec 2026 13:09:33 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230130025.1122=
5-1-danishkhateeb03@gmail.com
