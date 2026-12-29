Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564065;
	b=hEvEp2WEVdu+LqZKURPtEdKo9GR5s7pNleL60hHm0tC44baclrmRqS/+/OdzCBrGK9LZ
	 6mqjPCxX+8hzcbSTbpgkJK2J+0bVpJJiDIsk4Of7MDbZlAICfJYV1YJVJ2NBPuE7tp8WK
	 Ll+/iqPSOCdAcf0behJ1XxHQ9Og/Z3rmhvYb6rX3ZXAOO3Xtp6PU7q87vbbFCn2vFsKia
	 oxMxOv8fE3ibkMcsf+8QPaUrCdDD/3iWUySTkCcq5pKX3OxRsgUNUws/gYvsehfCx2y3Y
	 zOvAi0RRc9q2PcDsB47j2sR7KsQhUFsoRBOwphRNCbY9Rw8m1/rwXL0ct8W0p9PrnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564065;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dtOtOMchSty0gc7ygZW5uaXVCt7N2hyrPpe9qvOfXG0=;
	b=OwMYyyh0fc9KNtil0GaekyQnJHOQRRd4ap/gi22pCLba6BfClY731QqrjGYkvZhIeaxx
	 YHRI2hizh+jrQWDVFtOfnFVRE8WYWvBaMkiM/9X5HJsmkOMkxAQn002I4jzqZAOcGLaUN
	 rW0i6lVQZjxHCd9JlysmPHz9spakOhJjNRpaWCiTcQKtOInRRgePxvzWfe5enfdFA3gPo
	 LeZwPdnipEaeL1Z8izMZNIqCAE+g9VJfOPgpewlBe7yDocIITX/KpZi555SHFl/1z9yN4
	 DqHyKaEQr7S9QqeYtAmNdtbqY5m6bmSeVC13zx0Hd5XFtcbES9p8ihUkKu87gUONc2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npuYhOzu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B66606A31F;
	Tue, 29 Dec 2026 17:07:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npuYhOzu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66F061F000DC;
	Tue, 29 Dec 2026 17:07:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564064;
	bh=dtOtOMchSty0gc7ygZW5uaXVCt7N2hyrPpe9qvOfXG0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=npuYhOzuW2p9qI9xcjqXpeR9OKmBiI4uHNxYcYZmb4fR7nE1ZF8CH3zSGbh0MfwRC
	 EC5K7uE5Q6PExRlKQXv2wE7ddw+BJN8uL1MP24by0KtaUdpXFURt9YDvgoOs209hBk
	 4Z4k6SaMlbNtY90I3vNJL/LHZprF04zME1Ur6SI3TrvA0Qm6aum6HuecApu9wRwypw
	 V6l6Xp1Y935ZpC/Z0C0dfvSfZzi4K7LmAZm1SuRlGPTyDcM5btrcBLdxA3O9laB0Rr
	 MSmwtrmMgh7iTiDPZQnQA88LM8kolKBq2Kur50Iow5TkStU8NaoG5OqNUwPwE1x1fE
	 a/Fpcs65LyVbQ==
Message-ID: <sashiko-outbox-291883@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/14] SUNRPC: Assert the LSM label of the caller with
 RPCSEC_GSSv3
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-11-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-11-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 17:07:44 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] sunrpc: uid 0 upcall collision in gss_find_downcall() for
  RPC_GSS3_LABEL_HOST
- [High] sunrpc: gss3_create_child() inherits
  RPC_TASK_NO_RETRANS_TIMEOUT and hangs
- [Medium] sunrpc: gss_hash_cred() ignores LSM subject, causing O(N)
  hash chains
- [Low] sunrpc: missing rlf_pi and assertion count checks in
  gss3_dec_create()
- [Low] sunrpc: oversized child handle accepted in gss3_dec_create()
- [Low] sunrpc: unmarked writes to gss3_dying and setup->gen race with
  READ_ONCE()
- [Low] sunrpc: negative flag set before gc_upcall_timestamp in
  gss3_setup_work()
--

commit 38b059d3825e20821b97352d3e9060cdf0d5100a
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: Assert the LSM label of the caller with RPCSEC_GSSv3

This commit adds client-side RPCSEC_GSSv3 label assertions (RFC 7861) so
RPCSEC_GSS credentials can assert the caller's LSM subject label via
RPCSEC_GSS_CREATE child contexts.  It also adds async setup workqueue
handling, transport-slot release while waiting on credential setup, and
preservation of the label mode across transport switches.

> diff --git a/net/sunrpc/auth_gss/auth_gss.c b/net/sunrpc/auth_gss/auth_gs=
s.c
> index 8ddc65e894dab..58ae175f1f0a7 100644
> --- a/net/sunrpc/auth_gss/auth_gss.c
> +++ b/net/sunrpc/auth_gss/auth_gss.c

[ ... ]

> @@ -1296,13 +1359,736 @@ gss_send_destroy_context(struct rpc_cred *cred)

[ ... ]

> +static int gss3_dec_create(struct rpc_rqst *req, struct xdr_stream *xdr,
> +			   void *data)
> +{
> +	struct gss3_create *create =3D data;
> +	const struct gss_cred *gss_cred =3D create->cred;
> +	bool label_ok =3D !gss_cred->gc_label;
> +	u32 present, count, type, lfs, pi, i;
> +	ssize_t len;
> +	void *ptr;
> +
> +	len =3D xdr_stream_decode_opaque_inline(xdr, &ptr, RPC_MAX_AUTH_SIZE);
> +	if (len <=3D 0)
> +		return -EIO;

[Severity: Low]
Can this accept a child handle that gss3_verify_hdr_mic() will always rejec=
t?

gss_marshal() prefixes the wire handle with five XDR words (20 bytes) inside
the auth credential body, while gss3_verify_hdr_mic() rejects replies whose
cred_len exceeds RPC_MAX_AUTH_SIZE (400 bytes).  If a server returns an
rcr_handle between 381 and 400 bytes, gss3_dec_create() caches it, and every
subsequent call using that cred fails verification with -EACCES.  Capping t=
he
handle length at RPC_MAX_AUTH_SIZE - 5 * XDR_UNIT avoids caching an unusable
credential.

[ ... ]

> +	if (xdr_stream_decode_u32(xdr, &count) < 0)
> +		return -EIO;
> +	for (i =3D 0; i < count; i++) {
> +		/* Only a label was asserted, so only a label can come back */
> +		if (xdr_stream_decode_u32(xdr, &type) < 0 ||
> +		    type !=3D RGSS3_ASSERTION_LABEL)
> +			return -EIO;
> +		if (xdr_stream_decode_u32(xdr, &lfs) < 0 ||
> +		    xdr_stream_decode_u32(xdr, &pi) < 0)
> +			return -EIO;
> +		len =3D xdr_stream_decode_opaque_inline(xdr, &ptr,
> +						      GSS3_MAX_LABEL_LEN);
> +		if (len < 0)
> +			return -EIO;
> +		if (gss_cred->gc_label && lfs =3D=3D GSS3_LFS_LINUX &&
> +		    len =3D=3D gss_cred->gc_label_len &&
> +		    !memcmp(ptr, gss_cred->gc_label, len))
> +			label_ok =3D true;
> +	}
> +	return label_ok ? 0 : -EACCES;
> +}

[Severity: Low]
Should gss3_dec_create() also check pi =3D=3D 0 and validate count against
whether a label was asserted?

gss3_enc_create() always sends rlf_pi =3D 0 and either 0 or 1 assertions, b=
ut
pi is decoded and ignored here, and count is never checked.  A non-conformi=
ng
server can therefore return rlf_pi !=3D 0, an unrequested label when gc_lab=
el
is NULL, or extra assertions alongside the matching one, and the client will
still accept the reply.

[ ... ]

> +static const struct rpc_call_ops gss3_create_ops =3D {
> +};

[ ... ]

> +	struct rpc_task_setup task_setup =3D {
> +		.rpc_client	=3D gss_auth->client,
> +		.rpc_message	=3D &msg,
> +		.callback_ops	=3D &gss3_create_ops,
> +		.flags		=3D RPC_TASK_ASYNC | RPC_TASK_SOFT |
> +				  RPC_TASK_TIMEOUT,
> +	};

[Severity: High]
Will RPCSEC_GSS_CREATE hang indefinitely on NFSv4 mounts if the server stops
answering while the TCP connection stays up?

NFSv4 clients set clnt->cl_noretranstimeo, which causes rpc_task_set_client=
()
to add RPC_TASK_NO_RETRANS_TIMEOUT to every task submitted on
gss_auth->client.  Because gss3_create_ops has no rpc_call_prepare callback
to clear that flag (unlike rpc_null_call_prepare() and
rpc_tls_probe_call_prepare()), rpc_check_timeout() suppresses the soft
timeout while the transport remains connected, hanging gss3_create_child()
and any waiting soft tasks or writeback work.

[ ... ]

> +	err =3D gss3_get_ctx(gss_auth, cred->cr_cred->fsuid, NULL, &user);
> +	if (!err && gss_auth->gss3_label =3D=3D RPC_GSS3_LABEL_HOST)
> +		err =3D gss3_get_ctx(gss_auth, GLOBAL_ROOT_UID, "*", &host);

[Severity: High]
Can concurrent uid 0 upcalls in RPC_GSS3_LABEL_HOST mode swap contexts or
errors in gss_find_downcall()?

Because gss3_upcall() marks these upcalls private, gss_add_msg() skips
coalescing and prepends each message to pipe->in_downcall.  When rpc.gssd
writes a downcall, gss_find_downcall() matches solely on uid_eq() and
rpc_msg_is_inflight() in LIFO order, ignoring service_name, private, and
auth:

kworker A (unpriv)       kworker B (root)          rpc.gssd
gss3_get_ctx(0, "*")
  list_add(msgA, ...)
                         gss3_get_ctx(0, NULL)
                           list_add(msgB, ...)
                                                   writes host ctx (msgA)
                                                   gss_pipe_downcall()
                                                     gss_find_downcall(0)
                                                       picks msgB <-- swapp=
ed

Because both replies carry RPC_GSS_VERSION_3 contexts, gss3_get_ctx() does
not catch the mismatch.  Root's user setup can end up authenticating with
the host machine context (even without a root user ticket), while the
unprivileged user's host setup receives root's user context or -EKEYEXPIRED.

[ ... ]

> +	if (err =3D=3D -EKEYEXPIRED) {
> +		set_bit(RPCAUTH_CRED_NEGATIVE, &cred->cr_flags);
> +		gss_cred->gc_upcall_timestamp =3D jiffies;
> +	}

[Severity: Low]
Is RPCAUTH_CRED_NEGATIVE published before gc_upcall_timestamp is updated?

gss_cred_is_negative_entry() tests RPCAUTH_CRED_NEGATIVE locklessly and
immediately reads gc_upcall_timestamp.  If a concurrent task in gss_refresh=
()
sees the flag before the timestamp store is visible, it reads 0 or a stale
timestamp and misses the negative cache entry, triggering an extra upcall.
Writing gc_upcall_timestamp with WRITE_ONCE() and ordering it before
set_bit() (paired with read ordering and READ_ONCE() in
gss_cred_is_negative_entry()) closes the race.

[ ... ]

> +done:
> +	spin_lock(&setup->lock);
> +	setup->status =3D err;
> +	setup->running =3D false;
> +	setup->gen++;

[Severity: Low]
Does this plain increment of setup->gen race with the lockless
READ_ONCE(setup->gen) in gss3_cred_init()?

The same applies to gss_auth->gss3_dying =3D true in gss3_stop_setups(), wh=
ich
is polled locklessly with READ_ONCE() in gss3_give_up() and gss3_upcall().
Using WRITE_ONCE() for both stores avoids KCSAN data-race reports and
compiler store tearing.

[ ... ]

> @@ -1515,6 +2322,8 @@ gss_match(struct auth_cred *acred, struct rpc_cred =
*rc, int flags)
>  		if (gss_cred->gc_principal !=3D NULL)
>  			return 0;
>  		ret =3D uid_eq(rc->cr_cred->fsuid, acred->cred->fsuid);
> +		if (ret && gss_cred->gc_setup)
> +			ret =3D gss3_match_subject(gss_cred, acred->cred);
>  	}
>  	return ret;
>  }

[Severity: Medium]
Should gss_hash_cred() also hash the LSM subject so labeled credentials for
the same UID do not all collide in one bucket?

gss_hash_cred() still hashes only acred->cred->fsuid, so on labeled mounts
where many distinct SELinux subjects share a UID (such as containers or
system daemons running as uid 0), every rpcauth_lookup_credcache() call
degrades to an O(N) walk calling security_cred_getlsmprop() on each entry,
and cache misses repeat that scan under cache->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D10
