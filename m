Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061551;
	b=HoPLOjgKgQsY8Le0CKlSs3KVtx/s90RPKgjStS86Pxzglm0RLzOr+DbFIREKxLhgDFGA
	 Gpfx1JzASLuDL5NCab6cB6it2lFqTKdIoKC4+lweVNMShLQbEFMVyU4yryOUdffypAqj7
	 GC7TIcHwDUW0ZstR47wf8dF1J4tlR0t/rOIuaS6+mgVd8VcTmefoqertqfdAAsj9vu6T0
	 03GO5HmoVZbNR2RlLmKwjKxwq6hndo71t7s4KtyXjCsOBAaT5MpE9OqCzOx/lqUXzDxcQ
	 MK9hEKWYMnj9EfpWsI1sBMAdRvUtOpY5Cn+NwuxLUBvu6Lfzvv2I/kEASEQuPybRYjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EWxIfCr7DZxvGxCsLxHihSEdM3C+ICjIyIwdxMylLbw=;
	b=p60pwvn2x8nEfkMc6/TWi0K8l4/7lcGKuZufTzTqtj/imWYUUB4/cNqh5E6S74e3uKOq
	 saQr/v10Qo8uXhJYfRzey8yoM0kxiJJ/BQAkvjly1UGVh3uwcrR1wSPF18f2ZV8ZqyTNk
	 pal9bcf3MDABhkm+TLXc2qbcYCxozccDwGzs4vmdEO1w817YU9WXYHxm3hkcYAE5PXAAx
	 GXixD+LSLuUjQWUlbOEf/e+FXT7/9kBopEogjxGHTwshtQTxYc0A6+C4f9fZ24hfcuu9o
	 IOqeC3+CIBQYrgeKagC/+k8ZI68l3WDzIURPVztYKefVBtsOutOvKg2cxjVmtDxw8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqSWtgHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E290606A31C
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RqSWtgHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC981F00897
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 17:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061550;
	bh=EWxIfCr7DZxvGxCsLxHihSEdM3C+ICjIyIwdxMylLbw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RqSWtgHAEbB7UUE3rYbFKzFUtQEm0X6xcQ+03qPU70ElvUVtpnIqxreurWuMbpqsu
	 arJ2ibBbdueAk4vlRaZvjFVqqbGk8FFwLDIi0VVDAqcd7hOD9Iht/r59VUndvS8RbP
	 2S+17eOxol7T5lqWcduPnBcUOKhdK1TD01GBs0FEh/24A+3zA7ucyb4hBANv0xlzQX
	 QxWJilntNr/9dJ9mUqBV/M/Doy9GJYE/QUp/pgiYgfCt8gmD/iU2ugWjgejCd69JdW
	 DgVYkFfZD42DbqPFgWkNUAvT9zE9JpR/401IsKUsXr9kR3U6DtOVLYxsbJN3hS+Yk8
	 5zjsOnmIIq13A==
Message-ID: <sashiko-outbox-241761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: fix uninit-value in
 selinux_socket_connect_helper()
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261130175134.88024-1-petrvaganoff@gmail.com>
References: <20261130175134.88024-1-petrvaganoff@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:59:10 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

> During fuzz testing, the following issue was discovered:
>=20
> BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
>  net/netlabel/netlabel_kapi.c:1144
>  netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
>  selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [in=
line]
>  selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [in=
line]
>  selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
>  selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
>  security_socket_connect+0x83/0x130 security/security.c:4708
>  __sys_connect_file net/socket.c:2049 [inline]
>  __sys_connect+0x19f/0x270 net/socket.c:2066
>  __x64_sys_connect+0x3e/0x50 net/socket.c:2072
>=20
> Local variable address created at:
> [ ... ]
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
>=20
> Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection en=
dpoint")
> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130175134.8802=
4-1-petrvaganoff@gmail.com?part=3D1
