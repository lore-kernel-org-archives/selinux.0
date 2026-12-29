Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563361;
	b=IkVSnk2IIgS44gryQNMLsMzlHigXSRlTWctxn5pz4h+dtFYNgAyyXVauYLjXuLWtt/6e
	 yCF/IJHUWFUDJP21XhI9VXTuycIkNqZ6H8IDN8PGwfPDBPBjBdf7w9xVPvgZH5REIN7DZ
	 nWpNxhXaFJERZK8aG3cvPTVcssu+xsy6fdcKWTj+4VeoKmTicbn8iMh+Ed3fRLp5CcgUh
	 rAJ9w8SIw+jnUJ19dikOb8AZEm7H+slNEsTzTKCJRL8BCYP+zFk9QbtgaTUnhpnrVyQCQ
	 vspOCnVzNnXnooEhBOmgO6dVFwnIHKc6mvUuVT1Frk7+iW1sciz4ONLhSM0y55ZA/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qe+rn/AwxdKvzfRy6U+e/Cg4jvqfbPyY5AU5CnP9f3Q=;
	b=KvQwa3RvEznhicNt6Az2dJ+hw9URwxk9GA/ZiwX3zEoB+e9F3l5tGPoiXuLEHOgc3KfQ
	 jwDvqhjxq4esJrdTZUrEa/pD4dLI7e1o3/whg9hc+c5jXSivA9LVAQZPDRWMhPa29h7pG
	 l1bU45Tki4qlosQ0Cx9EunmwzaO3ZY+ioIbtdw/fjGRf4jx78jlvDJcx0kECdvjd5cxDS
	 a7rQ72/q3PmmRdtISHYFa1Ul+uvpq1q1ClTOs1K0gOi3NTiD1COOMQjMIR7NcFdiHsMO1
	 HDJkE8eePXz01ru/Gyyito6aqgDMH8t6p3NVRaQAh3SKk7SqL0XXiEkojSOrclLa/bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5mJwi4D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F00606A69C;
	Tue, 29 Dec 2026 16:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5mJwi4D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E196E1F00936;
	Tue, 29 Dec 2026 16:56:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563361;
	bh=Qe+rn/AwxdKvzfRy6U+e/Cg4jvqfbPyY5AU5CnP9f3Q=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=f5mJwi4DJqINwPEnpeYXpUwAJLlsDYavEgc0ptNhzdYd+HR6ZPeTfxkz6yu3CRdYL
	 Qm5yeFz7j710jCpj26u6ZuptfKTbAFI5fv9OTFxTcxzksFh9D/wESWQn1uz+mD1ABi
	 GxIb5V2CQTf6wfVX8Vq3qYEOOrobLHPBJD8QFVkUVREe6Y5/YwC9yXUdglrhc1d3S4
	 VW2z3u4wwH09Bz9whlmEAqw06PtcO20t+p2NHEvWX4pVd+Gj+ts53djKPh/1zmAESK
	 e8Sy5AqeLjsB0Wrle/sCdomZHqZXQ5E78zD3loFqUf+PmTlBzsKo7ncA1q7I9xt0TV
	 MAAlVFF/GBPhg==
Message-ID: <sashiko-outbox-291857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/14] SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat
 values in replies
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-10-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-10-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:56:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sunrpc: duplicate rpc_show_auth_stat() formatting in
  rpc__gss3_refused
--

commit 091f6118749a01740931efe941dc459b01a2cc9f
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat values in replies

This commit handles the four RFC 7861 RPCSEC_GSSv3 auth_stat values in
rpc_decode_header() so calls fail with -EACCES instead of -EIO, and adds
the rpc__gss3_refused tracepoint to report which status was returned.

> diff --git a/include/trace/events/sunrpc.h b/include/trace/events/sunrpc.h
> index 5b5ad7778ca49..942acbeb8e4c9 100644
> --- a/include/trace/events/sunrpc.h
> +++ b/include/trace/events/sunrpc.h
> @@ -543,6 +543,46 @@ DEFINE_RPC_REPLY_EVENT(stale_creds);
>  DEFINE_RPC_REPLY_EVENT(bad_creds);
>  DEFINE_RPC_REPLY_EVENT(auth_tooweak);
> =20
> +TRACE_DEFINE_ENUM(RPCSEC_GSS_INNER_CREDPROBLEM);
> +TRACE_DEFINE_ENUM(RPCSEC_GSS_LABEL_PROBLEM);
> +TRACE_DEFINE_ENUM(RPCSEC_GSS_PRIVILEGE_PROBLEM);
> +TRACE_DEFINE_ENUM(RPCSEC_GSS_UNKNOWN_MESSAGE);
> +
> +TRACE_EVENT(rpc__gss3_refused,
[ ... ]
> +	TP_printk(SUNRPC_TRACE_TASK_SPECIFIER
> +		  " server=3D%s xid=3D0x%08x auth_stat=3D%s",
> +		__entry->task_id, __entry->client_id, __get_str(servername),
> +		__entry->xid,
> +		__print_symbolic(__entry->auth_stat,
> +			{ RPCSEC_GSS_INNER_CREDPROBLEM,	"INNER_CREDPROBLEM" },
> +			{ RPCSEC_GSS_LABEL_PROBLEM,	"LABEL_PROBLEM" },
> +			{ RPCSEC_GSS_PRIVILEGE_PROBLEM,	"PRIVILEGE_PROBLEM" },
> +			{ RPCSEC_GSS_UNKNOWN_MESSAGE,	"UNKNOWN_MESSAGE" }))
> +);

[Severity: Low]
Can these four RPCSEC_GSSv3 values be added to the existing
TRACE_DEFINE_ENUM() block and rpc_show_auth_stat() in
include/trace/events/sunrpc.h, and reused here instead of duplicating
__print_symbolic()?

The server-side svc_authenticate tracepoint formats rqstp->rq_auth_stat
using rpc_show_auth_stat().  When svcauth_gss3_proc_create() refuses a
request with one of these values, svc_authenticate prints raw hex values
instead of symbolic names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D9
