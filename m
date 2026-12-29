Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563108;
	b=gIDcTKOjAQwLkGgyEOk4VTi5C1Fv4d7eZa+9de5PiVdj/vRoCdR80yPLkAOUiwSdMPRI
	 2LVyCXqgz0/DivwQ7Qay1dshiy4JMgHanJRZ/U9rZK8iuNF/Z2gWYlrjtXlH8zmb1DDPm
	 fE9IMDSaDwG2VKzjlqiwsqCveIVLcW57KRMekQPOBq02Qj051h1Yub8yJuTMvMytFMbTe
	 tpCRCn9bdRnmDOnkhrlk10ilSxzwS2YvCEP3ZCxDZW0ED8PwfCFsUTW0coqyT8CFOjvTM
	 7kaufRosz/WSuiS/4//yXxjkaPC79XpegJi4OcB5IVYWUuX733zmst8T3W+4cJG1bgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gHE0AAM9iKfKhtxHmjt3aW12/8AH4I/Mc045P/Wz7O0=;
	b=ynBzmmfohCqaBY9hP7/XBabKqE3ckN68GiDnhiwsW5iUIjvmvdSx9Mk/sVEur9kznhCR
	 RpTXQfMSa3GqVeJuRJaaBVtPGkxODG/jrSTxKKvVvM/DRn1roQwnpstc5cTirrK0biBjb
	 4YZjDrjw21ZfLhituBp/292tHaTpeo2QsZe2CV97T6aHOSn+EwD2TxsLk6JSpgHx/CCPL
	 AEMPykPwbRpiQzt6QvMnJwahFEEkXuuFr3OynoedlY6k0L3jcSoWuiSEv9EtGK5hU+18v
	 /OyvPN4TdYJrr1c2qx5EtH44oMVFSgVEsfviRAM+CBJuSW279PjqvAlPSyOX1ZkcQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwqBpPC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDBDD606A31F;
	Tue, 29 Dec 2026 16:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwqBpPC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D231F000D9;
	Tue, 29 Dec 2026 16:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563108;
	bh=gHE0AAM9iKfKhtxHmjt3aW12/8AH4I/Mc045P/Wz7O0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gwqBpPC0HyxDTnSprUSbTv1+rJF3Yn41UahnQVT0389PEwSw9qPFl6WTAmAatZgw1
	 lwcxHI7Io+CZNixERWBT6+6THrHK3NKFPMcqp7k+Rc9r5rdZ5g1qc25weij+C6v4xI
	 8V5PRtyJXjd/WksKoOTI6c++1H4K/xGcL4GDOg18zLJP79fGuEeOA69AT+8gelzFfy
	 DeZvmRlO5A4pgZLyLlorkLhbpbksz53WOkK7wzzT9dDdGyKsgDeio6Z0NB3tWUnRPB
	 ov8yksPFx8Bj1whSxkAIGM6ooqDitxyEZeOipQQb0t/z+KxxBSoV+PhefSvM9P4W56
	 QSynXJhYTa6NA==
Message-ID: <sashiko-outbox-291853@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/14] SUNRPC: Add RPCSEC_GSSv3 label assertions to the
 server
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-2-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-2-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:51:48 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sunrpc: gss3_accept_label() rejects SELinux contexts with a
  trailing NUL
- [Medium] sunrpc: svcauth_gss3_proc_create() returns UNKNOWN_MESSAGE
  for PRIVS
- [Medium] sunrpc: gss3_accept_label() accepts and echoes unvalidated
  label pi
- [Medium] sunrpc: CREATE/LIST SVC_GARBAGE sends unverified
  RPC_AUTH_BADCRED
- [Low] sunrpc: rpc_show_auth_stat() omits new RPCSEC_GSSv3 auth_stat
  values
- [Low] sunrpc: unlocked TOCTOU race between gss3_label_policy_set() and
  gss_svc_init()
--

commit 499c732c0036e4e727d5e6c74491ecf8627cf5ac
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

SUNRPC: Add RPCSEC_GSSv3 label assertions to the server

This commit adds server-side RPCSEC_GSSv3 (RFC 7861) support for label
assertions, implementing RPCSEC_GSS_CREATE, RPCSEC_GSS_LIST, v3 reply
verifiers, and child rsc cache entries carrying cr_label_secid.

> diff --git a/include/linux/sunrpc/msg_prot.h b/include/linux/sunrpc/msg_p=
rot.h
> index ada17b57ca44a..8c057cc63c00f 100644
> --- a/include/linux/sunrpc/msg_prot.h
> +++ b/include/linux/sunrpc/msg_prot.h
> @@ -79,7 +79,12 @@ enum rpc_auth_stat {
>  	RPC_AUTH_FAILED =3D 7,		/* reason unknown */
>  	/* RPCSEC_GSS errors */
>  	RPCSEC_GSS_CREDPROBLEM =3D 13,	/* no credentials for user */
> -	RPCSEC_GSS_CTXPROBLEM =3D 14	/* problem with context */
> +	RPCSEC_GSS_CTXPROBLEM =3D 14,	/* problem with context */
> +	/* RPCSEC_GSSv3 errors, RFC 7861 */
> +	RPCSEC_GSS_INNER_CREDPROBLEM =3D 15,
> +	RPCSEC_GSS_LABEL_PROBLEM =3D 16,
> +	RPCSEC_GSS_PRIVILEGE_PROBLEM =3D 17,
> +	RPCSEC_GSS_UNKNOWN_MESSAGE =3D 18
>  };

[Severity: Low]
Should rpc_show_auth_stat() and TRACE_DEFINE_ENUM() in
include/trace/events/sunrpc.h be updated with these four new enum values?
When svc_process_common() logs SVC_DENIED via trace_svc_authenticate(),
these RPCSEC_GSSv3 errors will otherwise be printed as raw hex values
instead of symbolic names.

> diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svca=
uth_gss.c
> index fc8fccbcfb3cd..fb8207324b1db 100644
> --- a/net/sunrpc/auth_gss/svcauth_gss.c
> +++ b/net/sunrpc/auth_gss/svcauth_gss.c

[ ... ]

> +/* Turn an asserted label into an LSM secid, or return false. */
> +static bool gss3_accept_label(const struct gss3_label *label, u32 *secid)
> +{
> +	char *ctx;
> +	int err;
> +
> +	if (READ_ONCE(gss3_label_policy) !=3D GSS3_LABEL_POLICY_ANY)
> +		return false;
> +	if (label->lfs !=3D GSS3_LFS_LINUX || !label->len)
> +		return false;

[Severity: Medium]
Should gss3_accept_label() also check that label->pi is 0?
svcauth_gss3_proc_list() only advertises pi =3D 0 for GSS3_LFS_LINUX, but
here a non-zero policy identifier is accepted, resolved against the local
LSM policy, and echoed back in rcr_assertions as if it were supported.

> +	/* Smack ignores the length: pass a terminated copy, and refuse embedde=
d NULs */
> +	if (memchr(label->data, '\0', label->len))
> +		return false;

[Severity: Medium]
Does scanning the full label->len with memchr() reject valid SELinux
labels that include a trailing NUL byte?

SELinux context_struct_to_string() includes the trailing NUL in the
context length, and NFSv4.2 sec_label encoding in
nfsd4_encode_security_label() puts that length verbatim on the wire for
LFS 0.  A client sending the same LFS 0 representation in
RPCSEC_GSS_CREATE will be refused with RPCSEC_GSS_LABEL_PROBLEM.
Trimming a single optional trailing NUL before checking for zero length
and embedded NULs would preserve Smack safety while staying interoperable.

[ ... ]

> +		switch (atype) {
> +		case RGSS3_ASSERTION_LABEL:
> +			if (have_label) {
> +				rqstp->rq_auth_stat =3D rpcsec_gsserr_label_problem;
> +				return SVC_DENIED;
> +			}
> +			if (!gss3_decode_label(xdr, &label))
> +				return SVC_GARBAGE;
> +			have_label =3D true;
> +			break;
> +		default:
> +			rqstp->rq_auth_stat =3D rpcsec_gsserr_unknown_message;
> +			return SVC_DENIED;
> +		}

[Severity: Medium]
Should RGSS3_ASSERTION_PRIVS have its own case returning
rpcsec_gsserr_privilege_problem instead of falling through to default?
RFC 7861 Section 2.7.1 reserves RPCSEC_GSS_UNKNOWN_MESSAGE for
unrecognized assertion types, and this patch already defines both
RGSS3_ASSERTION_PRIVS and rpcsec_gsserr_privilege_problem without using
them.

[ ... ]

> +	case RPC_GSS_PROC_CREATE:
> +	case RPC_GSS_PROC_LIST:
> +		switch (svcauth_gss3_proc_control(rqstp, rsci, gc)) {
> +		case SVC_COMPLETE:
> +			goto complete;
> +		case SVC_GARBAGE:
> +			goto garbage_args;
> +		default:
> +			goto auth_err;
> +		}

[Severity: Medium]
Does returning SVC_GARBAGE here send an unverified RPC_AUTH_BADCRED
instead of an accepted reply with RPC_GARBAGE_ARGS?

By the time svcauth_gss3_proc_create() or svcauth_gss3_proc_list() fails
to decode arguments or encode the reply, svcauth_gss3_proc_control() has
already verified the credential and written the v3 reply verifier and
accept_stat.  Returning SVC_GARBAGE to svc_process_common() overwrites
rq_auth_stat with rpc_autherr_badcred and truncates the reply at
err_bad_auth, discarding the verifier and falsely telling the client its
parent GSS credential is invalid.  Setting *rqstp->rq_accept_statp to
rpc_garbage_args (or rpc_system_err on encode failure), truncating the
reply after accept_stat, and returning SVC_COMPLETE would keep the
authenticated reply framing.

[ ... ]

> @@ -2156,6 +2736,9 @@ gss_svc_shutdown_net(struct net *net)
>  int
>  gss_svc_init(void)
>  {
> +	WRITE_ONCE(gss3_label_policy_locked, true);
> +	if (READ_ONCE(gss3_label_policy) =3D=3D GSS3_LABEL_POLICY_ANY)
> +		pr_warn("auth_rpcgss: gss3_label_policy=3D1: RPCSEC_GSSv3 labels are a=
ccepted from any user, who can claim any label: for testing only\n");
>  	return svc_auth_register(RPC_AUTH_GSS, &svcauthops_gss);
>  }

[Severity: Low]
Can gss_svc_init() race with a sysfs write to gss3_label_policy during
module load and miss logging the warning?

load_module() publishes the 0644 sysfs parameter via mod_sysfs_setup()
before do_init_module() invokes gss_svc_init().  param_attr_store() runs
gss3_label_policy_set() under kernel_param_lock(mk->mod), which
gss_svc_init() does not hold:

CPU0                            CPU1
param_attr_store()
  kernel_param_lock()
  gss3_label_policy_set("1")
    gss3_label_policy_locked?
      -> false
                                gss_svc_init()
                                  gss3_label_policy_locked =3D true
                                  gss3_label_policy =3D=3D 0
                                  (skips pr_warn)
    gss3_label_policy =3D 1  <-- policy 1 active without warning
  kernel_param_unlock()

With CONFIG_SUNRPC_GSS3_LABEL_TESTING enabled, a sysfs write in that
window can enable policy 1 after module arguments were parsed and bypass
the pr_warn().  Acquiring kernel_param_lock(THIS_MODULE) around locking
and checking gss3_label_policy in gss_svc_init() would serialize the two.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D1
