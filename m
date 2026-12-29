Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563765;
	b=puFgvJzMJrTO6WWcLtsFXHxR7X5pQZ1G8E7WfXpX2w5RqiNnB+W+MC4Vadm4Xs3yckaQ
	 6P9tk1S7OQVyRR3BVnUmv3fduhJGCxocQeSXhlhwSnOoPaGkkBnyZmO4N2laGuxOdI6WC
	 tO2WusFFTbDrngHu4RqPEVFEJowLH1tORqgFZ2iOW9H1wQa9yp+Ydg2VaqPzB7czI9tg1
	 pP3x+gH7tpTd91YH0tRj+QdFGomXcLVCPPxz+CGNatVlEUr+mZLuPWwQd2q8HaGWyDi6O
	 7bJOz3e7EKmDeZPU8u2pkTIViQ5F1PMbZ6aHFhMoMAXlt4HIt5gwA7Rc32xtdwicXUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/swUFH/ZhkpiWyCxTTBgQnflPEVXlx3RtpvyJSCmBuc=;
	b=cyqMXa68NO9lSB44fxttB3VOX2W653Nze/Q6Dgs5SbYJX5N3YXIvxLpRixyIXftJi+it
	 Tddwgh/qsb3sPlYYyGDD2OPSkD/cqQjztjkPl4TARk9rsNVk5YPZPASNLCMFSjPZImdqn
	 IRm869m7ORAxsdw3SXwx/lygSm/1RBYURw7TbsreuxcrdhWEF4R8E4tFNBnDCfGYF7XSG
	 M1N0ceGiaiguIbMYTOFQTaqwYGQtrrDKmjCqA0MUYip915JjZQaZrCiBq+VwtAA/a48OY
	 3o82vZURyzLMY1GdI3fUYKxKl/fz2AFxAt1GXAPFuH7DHKLiQVVnl23SqBdCoQ9Ukkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leJn0XGG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A17A606A31F;
	Tue, 29 Dec 2026 17:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=leJn0XGG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAA221F000D9;
	Tue, 29 Dec 2026 17:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563765;
	bh=/swUFH/ZhkpiWyCxTTBgQnflPEVXlx3RtpvyJSCmBuc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=leJn0XGGrQKyo6nIh03GkJXy3JLeITueI0Ta7og9s/BTeudiKub+26uVak/xw9AMu
	 ganZ/vCAdc91Fd4QLMJWsj1Q5EclK+MyIA2YeMur3Ne/8vhc4crTmK7sXD+PtgoSFg
	 wUB6rscwP9UslI5AqeaFP1n31CwhUEMXIw2fgSYwyb1gmXJptpQwuFwYAcXa4qtBZT
	 ckykmu48cptTZ0T4ruiPyu9u3P19nh6rdqENQ/QYaOdAE3oZjgppLLapbUkeGjAAWy
	 M7wWgDcCppoRnF5W2J/RE82OelYivoU6nkSU/aQqwojTxmaGWRDkxrRNl3g6Ju3uFK
	 XBeulRE3ntZbg==
Message-ID: <sashiko-outbox-291867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/14] SUNRPC: RPCSEC_GSSv3 multi-principal
 authentication
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-8-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-8-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 17:02:44 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] sunrpc: realm-stripped cr_principal fallback in
  gss3_principal()
- [Medium] sunrpc: wrong auth error on gss3_encode_mp_auth() failure
- [Medium] sunrpc: overwritten inline XDR pointers in
  svcauth_gss3_proc_create()
- [Medium] sunrpc: orphaned child rsc leaked on CREATE reply encode
  failure
- [Medium] sunrpc: global param_lock contention and alloc in
  gss3_host_trusted()
--

commit 44bfb4541aee09252480ffabb5e6a2b3754cbf47
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: RPCSEC_GSSv3 multi-principal authentication

This commit adds RPCSEC_GSSv3 multi-principal authentication support to
the server and introduces label policy 2 using the gss3_trusted_hosts
module parameter.

> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svca=
uth_gss.c
> index 418bbfffa20a6..7799ce23914f4 100644
> --- a/net/sunrpc/auth_gss/svcauth_gss.c
> +++ b/net/sunrpc/auth_gss/svcauth_gss.c

[ ... ]

> @@ -1829,6 +1877,123 @@ struct gss3_label {
>  	void	*data;
>  };
> =20
> +/* The name a context authenticates, as matched in gss3_trusted_hosts */
> +static const char *gss3_principal(const struct rsc *rsci)
> +{
> +	if (rsci->cred.cr_raw_principal)
> +		return rsci->cred.cr_raw_principal;
> +	return rsci->cred.cr_principal;
> +}

[Severity: High]
Can falling back to cr_principal let an untrusted host spoof a trusted
entry in gss3_trusted_hosts?

Under rpc.svcgssd, or when the first gssp_stringify() fails in
gssp_accept_sec_context_upcall(), cr_raw_principal is NULL and
cr_principal holds the realm-stripped service@hostname form.

A cross-realm principal like WEB1$/EXAMPLE.COM@UNTRUSTED.REALM then
becomes WEB1$@EXAMPLE.COM and matches WEB?$@EXAMPLE.COM without realm
verification, allowing it to assert LSM labels.  Returning only
cr_raw_principal would fail closed.

[ ... ]

> +	kernel_param_lock(THIS_MODULE);
> +	hosts =3D kstrdup(gss3_trusted_hosts, GFP_KERNEL);
> +	kernel_param_unlock(THIS_MODULE);

[Severity: Medium]
Does taking kernel_param_lock(THIS_MODULE) around a GFP_KERNEL
allocation serialize concurrent RPC_GSS_PROC_CREATE requests?

When auth_rpcgss is built in, THIS_MODULE is NULL, so
kernel_param_lock() holds the global param_lock mutex across a blocking
allocation.  Under policy 2, svcauth_gss3_proc_create() and
gss3_accept_label() both call gss3_host_trusted() on the same request.

It is also called on every multi-principal CREATE under the default
policy 0.  Publishing an RCU-managed snapshot in a custom
kernel_param_ops .set callback and doing a single host and label check
would avoid the mutex contention and redundant allocations.

[ ... ]

> @@ -1980,30 +2167,44 @@ static bool gss3_accept_label(const struct gss3_l=
abel *label, u32 *secid)

[ ... ]

>  static enum svc_auth_status
> -svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent)
> +svcauth_gss3_proc_create(struct svc_rqst *rqstp, struct rsc *parent,
> +			 struct rpc_gss_wire_cred *gc)
>  {

[ ... ]

> +	if (have_mp) {
> +		len =3D xdr_stream_decode_opaque_inline(xdr, &opaque,
> +						      RPC_MAX_AUTH_SIZE);
> +		if (len < 0)
> +			return SVC_GARBAGE;
> +		inner_handle.data =3D opaque;
> +		inner_handle.len =3D len;
> +		mic_len =3D xdr_stream_decode_opaque_inline(xdr, &mic,
> +							  RPC_MAX_AUTH_SIZE);
> +		if (mic_len < 0)
> +			return SVC_GARBAGE;
>  	}

[Severity: Medium]
Can inner_handle.data or mic be overwritten before they are used?

xdr_stream_decode_opaque_inline() pointers are only valid until the next
xdr_inline_decode() call, because xdr_copy_to_scratch() reuses the
stream's single scratch buffer from offset 0 whenever a field crosses a
segment boundary.

On a segmented xdr_buf such as an RPC/RDMA Read chunk split across head,
pages, and tail, later decodes of mic, rca_chan_bind_mic, or
rca_assertions can overwrite inner_handle.data or mic before
gss_svc_searchbyctx() and gss3_verify_header_mic() read them.

Copying inner_handle and mic into local buffers (or looking up and
verifying them before decoding the remaining fields) would avoid the
overwrite.

[ ... ]

> @@ -2037,31 +2238,70 @@ svcauth_gss3_proc_create(struct svc_rqst *rqstp, =
struct rsc *parent)

[ ... ]

> -	if (gss3_create_child(sn->rsc_cache, parent, secid, handle)) {
> +	if (gss3_create_child(sn->rsc_cache, parent, inner, secid, handle)) {
>  		rqstp->rq_auth_stat =3D rpc_autherr_failed;
> -		return SVC_DENIED;
> +		ret =3D SVC_DENIED;
> +		goto out;
>  	}
> =20
> +	ret =3D SVC_GARBAGE;
>  	if (xdr_stream_encode_opaque(res, handle, sizeof(handle)) < 0)
> -		return SVC_GARBAGE;
> -	if (xdr_stream_encode_bool(res, false) < 0)	/* rcr_mp_auth */
> -		return SVC_GARBAGE;
> +		goto out;
> +	if (inner) {
> +		if (!gss3_encode_mp_auth(rqstp, inner))
> +			goto out;
> +	} else if (xdr_stream_encode_bool(res, false) < 0) {	/* rcr_mp_auth */
> +		goto out;
> +	}

[Severity: Medium]
Does failing in gss3_encode_mp_auth() send the wrong RPC auth error?

gss_get_mic() in gss3_encode_mp_auth() can fail with
GSS_S_CONTEXT_EXPIRED if the inner context expires between verification
and reply encoding, returning false.

Jumping to out with ret set to SVC_GARBAGE causes svc_process_common()
to overwrite rq_auth_stat with rpc_autherr_badcred instead of returning
SVC_DENIED with rpcsec_gsserr_inner_credproblem, making the client blame
the outer credential.

[ ... ]

> +	ret =3D SVC_COMPLETE;
> +out:
> +	if (inner)
> +		cache_put(&inner->h, sn->rsc_cache);
> +	return ret;
>  }

[Severity: Medium]
Does this error path leak the newly hashed child rsc in sn->rsc_cache?

gss3_create_child() hashes the child into sn->rsc_cache, increments
parent->nchildren, and takes references on parent and inner before
gss3_encode_mp_auth() and the reply XDR encoding run.

If gss3_encode_mp_auth() or any reply encode fails, the server returns
an error without sending the child handle to the client and out never
unhashes the child, leaving it pinned in the cache and consuming a
parent->nchildren slot until expiry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D7
