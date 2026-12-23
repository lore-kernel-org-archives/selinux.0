Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056130;
	b=e7XEC4QQQeHCR1ZHTdgCwypcJiartlaa55HLiiMVMcmBp9MZWl7uCrsb0J/nbY7L8ijH
	 abYIZX9A+S6srDAf7FrkFrA+kjr5u2ilPGwX4qyMV24e02aGcwLKLzJ+KJkO2N/XPth0z
	 3xyvKDSYuN0QSXZJuhvtJ0HIGwVnshVU9yYLLX877unjt7MhgIq4cgVCjOiaqptdixLFd
	 4x8chBkbfVjNzZpbJOCeQ7yzaSerfSaOzliRWfW3a2wbYzPURRRYmnSdcVwwKR+GU/QpH
	 8Ce3/T+vVPhP2/aGCKKIz8+f1osE0woLfN4OZ7C6FJn9f8kPEthud/CHyJuMwbDI7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056130;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rba4N2p2IeyIgkn6hdTSWK4epzrCSv7BPw9rszLdLmo=;
	b=fbYA0Q+24DC2nxge1kDsRcytjd7XdOaJ5RD/XDJNUzJ4Iho4uEiJrJN+oBiSP1OmOQZh
	 /K9rSlrJmhyQpNEqDYmdmNtAEmKNPVNV+eHNqWqMsDlU8EkF3Cvi7jIXlRryLmXp8ceyw
	 CHx+ILuWtg5Q9txF9OmydqfU3d1kYWVluaWakNY/0tUUObtwACURTdLMdk4QsyXfQLKsp
	 HWsEcd2q6g9BFqdPVoBLGE1YCaZbJIY0g2bfOZqq/vf+6SfydzmqlGGaxNnjtWTmRVFb7
	 m9IYsB/jtj63Kj6Ye2EB9piDQ8Y+t0bw+6G5D113MHolfFR087b8A44SaVBqZr3u4vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3X1Xqok;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1200B606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G3X1Xqok
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C891F000D9
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056129;
	bh=Rba4N2p2IeyIgkn6hdTSWK4epzrCSv7BPw9rszLdLmo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=G3X1XqokRbrs09YC/2PDaZKsiZcEIfyos79RcWFmWzWt7U5lPPZgilHLL/0pwX5YV
	 ggRO+Urf2ZotgQbva62p/SGTM1FwTTCjNwOtHCcQcoe6aMdEf0SohWvcFaGWamAf3V
	 l1rluSivC5d0i+o2+Sh9oFhQxJc/buxU0b8m2g58So/tODc520M2/5I5gvDm0Uiaey
	 1YInnH6fL0a0Mbs94UXcEATJcerT+twJfMJsHFJDfqsd4K1gp5bjK/TdZSji3U80Ap
	 5kJOAAVGQHba+SuJPxx8DjLXR4FvToSZMxJ/r41O2UfZK8J9oCFB6+FiS6SaRKnRBx
	 dwGCKGAT3pBpg==
Message-ID: <sashiko-outbox-286562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 5/6] net: add a host sysctl for host-wide
 socket diagnostics
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261222200147.131735-6-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
 <20261222200147.131735-6-dave.seddon.ca@gmail.com>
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
Date: Wed, 23 Dec 2026 20:02:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: CAP_NET_ADMIN can self-enable
  net.core.sock_diag_all_netns
--

commit d812d46d3200fbf7adc36d73517c279641f07355
Author: Dave Seddon <dave.seddon.ca@gmail.com>

net: add a host sysctl for host-wide socket diagnostics

This commit adds the net.core.sock_diag_all_netns sysctl, defaulting to
0, and checks it in sock_diag_all_netns_check() before admitting host-wide
TCP socket dumps.

> diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
> index 375af3bc208aa..ead86fb273ec2 100644
> --- a/net/core/sysctl_net_core.c
> +++ b/net/core/sysctl_net_core.c

[ ... ]

> @@ -436,6 +437,15 @@ proc_dolongvec_minmax_bpf_restricted(const struct ct=
l_table *table, int write,
>  #endif
> =20
>  static struct ctl_table net_core_table[] =3D {
> +	{
> +		.procname	=3D "sock_diag_all_netns",
> +		.data		=3D &sysctl_sock_diag_all_netns,
> +		.maxlen		=3D sizeof(sysctl_sock_diag_all_netns),
> +		.mode		=3D 0644,
> +		.proc_handler	=3D proc_dou8vec_minmax,
> +		.extra1		=3D SYSCTL_ZERO,
> +		.extra2		=3D SYSCTL_ONE,
> +	},
>  	{
>  		.procname	=3D "mem_pcpu_rsv",
>  		.data		=3D &net_hotdata.sysctl_mem_pcpu_rsv,

[Severity: Medium]
Can a process with only CAP_NET_ADMIN self-enable
net.core.sock_diag_all_netns?

net_core_table is registered under net_sysctl_root on init_net, where
net_ctl_permissions() grants write access on mode 0644 entries to any
caller holding CAP_NET_ADMIN in init_user_ns, and proc_dou8vec_minmax()
performs no additional capability check.

Because sock_diag_all_netns_check() already requires host CAP_NET_ADMIN on
an init_net socket, the exact caller gated by the switch can flip it to 1
and dump TCP sockets across all network namespaces without the
CAP_SYS_ADMIN needed for setns().

Wrapping proc_dou8vec_minmax() with a write-side capable(CAP_SYS_ADMIN)
check, as proc_dointvec_minmax_bpf_enable() does right above, would prevent
CAP_NET_ADMIN from toggling the host switch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200147.1317=
35-1-dave.seddon.ca@gmail.com?part=3D5
