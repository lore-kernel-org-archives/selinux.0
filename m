Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056129;
	b=nQIOA/othug8SFiBoF96JqnJV+Mj2OBTOzKOzE5cUYI4Pwm4jNWGHhZXAT5TItitXxgY
	 VsJko2N0mYsq9X22rzZ9tgwmW+Wt14rNTPjjEFZ+8hGBaFdb63D9req+kGFoVBTC3XolP
	 10ukSTxjhiYIY8SWmLfgYhq7wCu2jdILnPnLJZs0P1FtDUiH/E5bXnX7xJP7QbzViuqWd
	 gf78k7v1BwRVOv9Z4WrYcIGoTDqdKmmpsM0buwKgKXz3aO/5CgFqM9O7t0TuqyIaRn6l4
	 PbA37n7tIWWem4vHj+M2YUB53eeioBbXQZBRH1Gi2kSnyJlI3pCnTx4mTCShQV1wnLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GCZFHHef6lBqA/vlFLbzalMoz6l3TMA9lI/afVl2Dzw=;
	b=fxD+8kRbQ0mCiAuZPIdybb2EE+eV8ZW6FVLlAnrrLyXBfGUtHLgtanYJpfJ2CgasEOma
	 /+1h6vHxBEhlvh1hRY05AIrrdAdZ1AxuXT7KsggVuB3p0LhUIKp9N45haCKIc9hQZKfyg
	 XiXvLLAYQVTOgnu/kepqE1kU2LYnY2huck1MbERzf02vzTQdx5w5bgAPFupwqnyqYNddW
	 Bu7y9x+7uKG4mI7jy20crLm/TkoEWQ7nowUota6kBSPjyp6clOWgMsA+2vRetBbH4iPmD
	 bo0S195nbq9x9944ULoV/9jLRVZ+UIbKKdXqrteAIbJAIuulGGuW3oV1BaQuVFHd23A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb20CVyO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CE9606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb20CVyO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F301F000D9
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056129;
	bh=GCZFHHef6lBqA/vlFLbzalMoz6l3TMA9lI/afVl2Dzw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gb20CVyOQQdvsjQ5sNE9GsTrr3SxO4pcdMB1jGBffhbRftYj3OTjm+HZBzbKJHQN0
	 TKSukfsf0yLRpObVejQBddU87bP9Hyg1d5U/PRkfExmHdRtLw4dMgJCjtjFemXnrka
	 f6aDJVEzjlchJ7RQsbkhhnbb6mkp4GSYsKsJPtd+1KCbrGrOBEwgy/P7dpZ3sK7UFr
	 1KrSVF9iNuOecUwd2/4Yy8DjXFJ11XeKAxS065us0Ecnp5tEkWA892p+jH5/HZfvQs
	 DANjFATSs6pd1/a7/hY3UW56Qr/xxcX9/5pakAdotY/k38hO/HMRAQzavbMHzzRkbx
	 sYIG26XYuCCRw==
Message-ID: <sashiko-outbox-286561@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 4/6] sock_diag: add opt-in host-wide TCP
 dumps
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261222200147.131735-5-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
 <20261222200147.131735-5-dave.seddon.ca@gmail.com>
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
Date: Wed, 23 Dec 2026 20:02:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] tcp_diag: O(N log N) ns_tree_lock walk in
  tcp_diag_dump_all_netns()
--

commit 24ceffae3be5ce8303af20095b5af595035ec22e
Author: Dave Seddon <dave.seddon.ca@gmail.com>

sock_diag: add opt-in host-wide TCP dumps

This patch adds SOCK_DIAG_BY_FAMILY_ALL_NETNS so a host administrator on an
init_net socket can dump IPv4 or IPv6 TCP sockets across all network
namespaces, walking shared tables once and then iterating per-netns ehash
tables.

[ ... ]

> diff --git a/net/ipv4/tcp_diag.c b/net/ipv4/tcp_diag.c
> index a9317eded2e07..2863ce402d7b7 100644
> --- a/net/ipv4/tcp_diag.c
> +++ b/net/ipv4/tcp_diag.c

[ ... ]

> @@ -573,12 +613,69 @@ static bool tcp_diag_dump_table(struct sk_buff *skb=
, struct netlink_callback *cb

[ ... ]

> +	/* lhash2 and bhash2 are never per-netns; cb->args[0] stays past them. =
*/
> +	while (cb_data->net_cursor < cb_data->net_limit &&
> +	       (net =3D get_net_ns_after(cb_data->net_cursor, cb_data->net_limi=
t))) {
> +		struct inet_hashinfo *hashinfo =3D net->ipv4.tcp_death_row.hashinfo;
> +		u64 cookie =3D net->net_cookie;
> +		bool done =3D true;
> +
> +		if (hashinfo->ehash !=3D shared->ehash) {
> +			/* First visit, or the netns we stopped in is gone. */
> +			if (cb_data->net_partial !=3D cookie) {
> +				cb->args[1] =3D 0;
> +				cb->args[2] =3D 0;
> +			}
> +			cb_data->net_partial =3D cookie;
> +			done =3D tcp_diag_dump_table(skb, cb, r, hashinfo);
> +		}
> +		put_net(net);

[Severity: Medium]
Can this loop cause O(N log N) global ns_tree_lock contention on hosts with
many network namespaces, even when no private TCP ehash tables exist?

inet_diag_dump_start() sets cb_data->net_limit whenever any state outside
TCPF_LISTEN | TCPF_BOUND_INACTIVE is requested.  With the default
sysctl_tcp_child_ehash_entries =3D=3D 0, every child shares init_net's ehas=
h,
yet this loop still visits every netns and bounces its refcount twice.

Each step calls get_net_ns_after() -> ns_tree_lookup_after_rcu(), taking
the global exclusive ns_tree_lock via read_seqlock_excl() and descending
the rbtree from the root (repeating inside rcu_read_lock() for dying
namespaces), contending with namespace creation and teardown host-wide.

Tracking whether any per-netns TCP hashinfo is allocated would skip this
walk in the common case, and walking ns_list_head under RCU instead of
re-descending the rbtree per step would avoid repeated ns_tree_lock
acquisitions when private tables are in use.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200147.1317=
35-1-dave.seddon.ca@gmail.com?part=3D4
