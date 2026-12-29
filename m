Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562592;
	b=iIPvSJzbdZpDMOVGMjrbPJqq92xPm7iufK67hL2723PGV+LFn0vsG20+8qp7FwZ474gb
	 Q+EZBO0RD01xjZTKwAUGygOVwSWn7j7nuudqqxIbUe9GQIMy66wURP9unfGOp8CJ9SwKi
	 afT+YeBiTjsoPoPyAZbfn4iw4OTuLB5yj49Mk3E5Jf1mQUZmjT1NBatPU+x9eY9tK4llF
	 06ycw+xL88LqfdbV6nGX/aZuqrTYjv3e9vSE2nhSlJ+kwjhyWl2MVs0QS4Sq75lw3Uaaj
	 KWRCVm2p2/MVNeVfE6e7rNZZT4OmYkcZJa0b+SvvzhuYFOeY/wpRv+aaU40hK9mpfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GRhHbPEqIFjxkwdw/gDMjEJc8oarvGg2kTaXxJBX5Pc=;
	b=bbM05og2dNfQ86EMUgEkq4vGQrMmofFt/WjaYAsCIrbI8u4gXwFH1irzPnWvTzuBkHk1
	 0jNanmvhg/mF/6j8yoCXoTwhsRAPUePYUEPYaIwiLnEp75MdE/u+31cvPSVwDA1vXw7t1
	 A+kkP9ttdBHIQfjRaFCPy42hxJ14oj6DRDm4GjaqtwePPlLfVDjQ0i4lH54Vz0XYmfniy
	 pe+gmnS3cwkH+XbezTQInE5jnaBkKkFZOGH7dAgOq+rY/+6etUmhzWNnqVw0WNiw+TUx6
	 sAfZpvSNWLd/qB0ydFW3ArFYM/dQKkVKDaPsP7oav2Fl9PhXPb/hlu+wjUP1n3LRugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=morntcjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAB5606A31F;
	Tue, 29 Dec 2026 16:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=morntcjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CB341F000D9;
	Tue, 29 Dec 2026 16:43:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562592;
	bh=GRhHbPEqIFjxkwdw/gDMjEJc8oarvGg2kTaXxJBX5Pc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=morntcjY5nXKgLYsDusHUE76bAFTKyFyFa4pEAaqGhQ5ZX5nqB0bOvWM9Km1Yqf0d
	 +zzRm3mXprq02zT8Zm3SfX29y20mP2YoZ4HHq4FWMmC+yyb2ujXfQ5DySIHvI3qCK1
	 7wfThCaR4aJ1ADkWJJP1H8XpMTHIvYOLYU7cTzyO2w/R3s9ntx9n0q+T4TGwElHfUx
	 0SvoV3jWFB+zAGhNx1YMWmxZIB2JxcIAXhGEcP4DGzaDMfbTeZKXdF172HJLSN2tVR
	 rF2/F+xi+/BnYUBppnQ50geIawlTJdg0y+Yn1ROSE7hwND4oy/Hqa8Oku8D8/0o4A7
	 JnCJQM+uTx9dQ==
Message-ID: <sashiko-outbox-291840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/14] SUNRPC: Only accept an RPCSEC_GSS handle with the
 version it was set up with
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-3-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-3-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:43:11 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] sunrpc: legacy rsi_cache replay flips rsci->gss3 on active v1
  context
- [Medium] sunrpc: v3 rsc published with gss3=3Dfalse before
  svcauth_gss_proc_init_verf()
- [Low] sunrpc: gc_v not enforced across INIT and CONTINUE_INIT rounds
--

commit 5033ea284eed84357fd38ccad4e405ff6d450b5c
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: Only accept an RPCSEC_GSS handle with the version it was set up with

This patch adds a gss3 flag to struct rsc to record whether a context was
established with RPCSEC_GSS version 3, and rejects handles used with the
other version in svcauth_gss_accept().

> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svca=
uth_gss.c
> index fb8207324b1db..418bbfffa20a6 100644
> --- a/net/sunrpc/auth_gss/svcauth_gss.c
> +++ b/net/sunrpc/auth_gss/svcauth_gss.c

[ ... ]

> @@ -1144,6 +1148,10 @@ svcauth_gss_proc_init_verf(struct cache_detail *cd=
, struct svc_rqst *rqstp,
>  		goto null_verifier;
>  	}
> =20
> +	/* RFC 7861, 2.2: note the version, which the upcall does not know */
> +	if (svcdata->clcred.gc_v =3D=3D RPC_GSS_VERSION_3)
> +		WRITE_ONCE(rsci->gss3, true);
> +
>  	rc =3D svcauth_gss_encode_verf(rqstp, rsci->mechctx, seq_num);
>  	cache_put(&rsci->h, cd);
>  	return rc;

[Severity: High]
Can a replayed legacy RPC_GSS_PROC_INIT flip rsci->gss3 to true on an
active version 1 context?

In svcauth_gss_legacy_init(), rsi_match() keys sn->rsi_cache only on
(in_handle, in_token) and ignores gc->gc_v.  A version 3 replay of a
cached version 1 init token hits the cache without consulting rpc.svcgssd
and runs WRITE_ONCE(rsci->gss3, true) on the live version 1 rsci.

Once flipped, all subsequent calls from the legitimate version 1 client
fail with rpcsec_gsserr_credproblem while the version 1 handle accepts
version 3 control procedures.  Binding a tri-state version once via
cmpxchg() and rejecting mismatches here would prevent that mutation.

[Severity: Low]
Does this also allow a multi-round context to start with one version and
finish with the other?

svcauth_gss_proc_init_verf() returns early when *major_status is
GSS_S_CONTINUE_NEEDED, so gc->gc_v is only recorded when the final
RPC_GSS_PROC_CONTINUE_INIT completes.  For multi-round mechanisms, an
RPC_GSS_PROC_INIT under one version can be completed under the other.

[ ... ]

> @@ -2238,8 +2248,9 @@ svcauth_gss_accept(struct svc_rqst *rqstp)
>  		rsci =3D gss_svc_searchbyctx(sn->rsc_cache, &gc->gc_ctx);
>  		if (!rsci)
>  			goto auth_err;
> -		/* A v3 child handle is not valid with an older version. */
> -		if (rsci->parent && gc->gc_v !=3D RPC_GSS_VERSION_3)
> +		/* RFC 7861, 2.2: only valid with the version it was set up with */
> +		v3 =3D gc->gc_v =3D=3D RPC_GSS_VERSION_3;
> +		if (READ_ONCE(rsci->gss3) !=3D v3)
>  			goto auth_err;
>  		switch (svcauth_gss_verify_header(rqstp, rsci, rpcstart, gc)) {
>  		case SVC_OK:

[Severity: Medium]
Is there a window where a newly created version 3 context is accepted for
version 1 calls?

Both gss_proxy_save_rsc() and rsc_parse() publish the new rsc into
sn->rsc_cache with gss3 initialized to false before
svcauth_gss_proc_init_verf() sets it to true:

CPU0                                CPU1
svcauth_gss_proxy_init()
  gss_proxy_save_rsc()
    rsc_update()  [gss3 =3D false]
                                    svcauth_gss_accept()  [v1 call]
                                      gss_svc_searchbyctx()
                                      READ_ONCE(rsci->gss3) !=3D v3
                                        <-- false =3D=3D false, v1 accepted
  svcauth_gss_proc_init_verf()
    WRITE_ONCE(rsci->gss3, true)

On the gss-proxy path, handles are sequential integers from ctxhctr, so a
racing version 1 call can use or destroy the entry before its version is
set.  On the legacy path, if svc_revisit() drops the deferred version 3
init, the entry stays usable as version 1 until expiry.

Passing gc->gc_v into gss_proxy_save_rsc() before rsc_update(), and
rejecting unbound entries via a tri-state version on the legacy path,
would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D2
