Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058402;
	b=2zcS/2u+iEU9V+NqDqrrknkLoM07XlFEjtv67JHiJMnLTlzMO9ZTtqvxLuAIl34TQfGS
	 4oxTL/+m7rpysb36yNnRqaQbXCQAIfQFMopSJq4MZRQm5uXAIqoZqoUmU1GJS3k843g3u
	 AMWVpRbAqKIZFVbH/7IFtwaUGjyvy078IkcNYymAi4ClByTYcZL6eUZpunqc+81JOq/4F
	 /enUijdSIqdOjzg+F9JLngMTGsUVXi0MR/jERKnQMINltsGO3x4S+vI3QxvQJsB5n09Nh
	 WhRGGLpqMO1kuMTQvMcnXqMHpSiZPkeAshb+tWcn7lulWlBcKj61C8ub06OeatOLfbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058402;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RxTwF1LArBKMTd6sY+Mg+oa6ydI7ah+Su+uLBrcVf24=;
	b=0KFOUKFFwqfJ2KmPIyd7hweMRVqbiITQFDR8DnE7BPhW2DaNs2vlSFCZ3OevxCoeEUOM
	 wdQ0b1l2MoFhObXK9buT5wLaYhQV8+06IE36GY2qv+kzh6FXmUv1Bnwqjk9BWjmfTqmbm
	 KyJ8e93SRpbUH1fGebV/genCByVSNbb8ZY5s9FAEm+akD/gDaECaz+MoDovc25xYK9UOh
	 DqUppaa4rFjjV4VyyNYb4eTj9Mzol6eO4dngksNLlHndnBt/EeV3kiWTHLecclbfT3Z7R
	 dLU5aHXPDxwjLSueY7iCJip2Tn//H4FO/DTlG5Gq7c3OVy08ukTuYsAugtWo318sFtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgV9n+gA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92799606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgV9n+gA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518421F00898
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796058402;
	bh=RxTwF1LArBKMTd6sY+Mg+oa6ydI7ah+Su+uLBrcVf24=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=fgV9n+gANh+b3H2t5o8J9VyXIwOpzZ1fY0iYqg2xgNPjRpA92METusYWE6DaRNn2L
	 D0M70OJsLMm9JEDQLcMPFP1wd1WYkooAc5JBVbfHGr9/P1e8v3jKyT0NXlYSqjpd9r
	 Xnyv/71iBM6HtbKEqxcFH0rC7mrgrhnCEHDkujRK/vlg0MSOPzUlmHIrUcdG6Fa0DN
	 ZN8fDF2DDsIk1nWZWY6+5Epm7WUU7ELiXFurtFv/Zo3ognj/Zntw46G6EsVCW4dW2+
	 x6Wf9NCcpRPZ9jBWQCFhg9i5hxSOkLnPsUyDwTwW3BSJR1kauQy7qZc4jCTO1W+XZQ
	 0IopcJjytRm5Q==
Message-ID: <sashiko-outbox-241660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selinux: fix uninit-value in
 selinux_socket_connect_helper()
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261130165425.79011-1-petrvaganoff@gmail.com>
References: <20261130165425.79011-1-petrvaganoff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:06:41 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selinux: redundant addrlen checks left in
  selinux_socket_connect_helper()
--

commit 63970c8ae1c49270fad79b5cf3317b0f3db75e72
Author: Petr Vaganov <petrvaganoff@gmail.com>

selinux: fix uninit-value in selinux_socket_connect_helper()

This commit adds address length checks for AF_INET and AF_INET6 in
selinux_socket_connect_helper() before the TCP/SCTP check so that
netlbl_conn_setattr() does not read uninitialized memory on short UDP or
RAW socket connect() calls.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 30776b0107f29..add34952116c0 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -5281,6 +5281,17 @@ static int selinux_socket_connect_helper(struct so=
ck *sk,
>  	if (address->sa_family =3D=3D AF_UNSPEC)
>  		return 0;
> =20
> +	switch (address->sa_family) {
> +	case AF_INET:
> +		if (addrlen < sizeof(struct sockaddr_in))
> +			return -EINVAL;
> +		break;
> +	case AF_INET6:
> +		if (addrlen < SIN6_LEN_RFC2133)
> +			return -EINVAL;
> +		break;
> +	}
> +
>  	/*
>  	 * If a TCP or SCTP socket, check name_connect permission
>  	 * for the port.

[Severity: Low]
Can the duplicate addrlen checks for AF_INET and AF_INET6 inside the
SECCLASS_TCP_SOCKET / SECCLASS_SCTP_SOCKET block right below be removed
now that they are checked unconditionally here?

security/selinux/hooks.c:selinux_socket_connect_helper() {
    ...
		switch (address->sa_family) {
		case AF_INET:
			addr4 =3D (struct sockaddr_in *)address;
			if (addrlen < sizeof(struct sockaddr_in))
				return -EINVAL;
			snum =3D ntohs(addr4->sin_port);
			break;
		case AF_INET6:
			addr6 =3D (struct sockaddr_in6 *)address;
			if (addrlen < SIN6_LEN_RFC2133)
				return -EINVAL;
			snum =3D ntohs(addr6->sin6_port);
			break;
    ...
}

Those inner branches are now unreachable dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130165425.7901=
1-1-petrvaganoff@gmail.com?part=3D1
