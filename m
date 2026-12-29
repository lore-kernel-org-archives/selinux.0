Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562912;
	b=soBRu+2h/0z+lLflaswvsiAjR0j0zxexbC9YFX6zy8QvoTxT+DGvXSUXbuMpJwTUf96H
	 0NclxWN4xmDec9icGPIsIzgA6mboh3hsSII+tGMRxuGLLwLae3ExSZ51VhoYee/qBw1o3
	 /5Dlaw32UT0fFHZwj00dwqVNHmkfZRsnjLR0pZXQfWFCDVzMl4jzHmhkzGn8IzKnZnckN
	 6vcO4UDVUCw7cTngSLeXOMaGa9i/CibpPUG7+EVRpeS3vQ9Lm1xRIcPPEWAadRvVpinKX
	 Qs0rqBMYmcqj6e93PvH1iKnpdiX6IwtA1Ls9+RQJLJDJEF8SWXUYWjA1kS9V+m34M8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562912;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/az7Wm3SsQpS+TbqzN25O6xCJFxG5xq+rBU4UrvrV2M=;
	b=wwf0A1eWDt0G0RR/Z2boqg+a4YL/mQ+e0ylb4VFzDMvK56wa70+hS8eQFdiCkAwCernr
	 QMBoLLDyFG4bSOdw+xhl4EkNNRBkqkqmC76L7MhtMJYFJAEoRfyO+x8JyFnD7+Zl5jcbA
	 rzX5y2JslpCkpe2JTdse6AG0XVoNYIsIVrDI5jt+wl8MeUXVDTn8SAiW2geJyEYzJyVAG
	 /qJLLQ2rGi8foBQMEcGjf+6u0xBjlOk9aW0mNjPzXOm05abvScZRpQIb837DEZeH8Aw1j
	 A+V1PVY9MyYgC5knkqNR6ztUc1cuNXm1q16unSM8qUMzgMzyeI6j9nFtYHsHLy/4e5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQZYZT0X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02564606A31F;
	Tue, 29 Dec 2026 16:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQZYZT0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68E3A1F000DB;
	Tue, 29 Dec 2026 16:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562911;
	bh=/az7Wm3SsQpS+TbqzN25O6xCJFxG5xq+rBU4UrvrV2M=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=BQZYZT0XkaIkYIYZk98ZbB1yd+afjSDpcFulKDxtMa+RshjW6rjhzSr0/KyIMum7I
	 jmmByJr6sZF6YNkuSbpj83FP6wbl0MvxCgtCS+JagN/3pYigw6uKnZjEwahWknYZZL
	 QwDey/u05X72X/qjcn/z4n9C/LkpNdCtfRjwTqehNrgoB0SHTE/qsNFhDfO+Pck61k
	 QN+k0o3XwLjLG+6Mcqy165qDM12fsYPBIg4nwecwhA2Ya2mM1NikZGCMs28/m8qc+F
	 gU26PswLHwDuxvgB6dBXXWmVWMH78XX4meAi8s7+gt4p/bwr1YdwrtUvpXceoJxoH5
	 qfkjXDnhQTiLw==
Message-ID: <sashiko-outbox-291848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/14] nfsd: Enforce labels on all exports with a
 default_label parameter
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-7-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-7-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:48:30 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] nfsd: nfsd_setuser() breaks LOCALIO by calling nfsd_act_as() in
  client context
- [High] nfsd: LOCALIO bypasses security_file_permission() and policy
  reload revocation
- [High] nfsd: NLM lock and testlock bypass security_file_lock() under
  default_label
- [Medium] nfsd: nfsd_label_init() pre-policy check bypassed by SELinux
  initial SID names
- [Medium] nfsd: built-in nfsd fails open when nfsd.default_label
  exceeds 255 bytes
- [Medium] nfsd: missing barrier in nfsd4_policy_change() and unset
  nfsd_labels_used
--

commit ddf8be33dce41f5f10109a8d450a76a4d203c638
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

nfsd: Enforce labels on all exports with a default_label parameter

This commit adds the nfsd.default_label module parameter so requests
without an RPCSEC_GSSv3 label assertion act as the configured LSM
subject on all exports, and refuses to load nfsd if the label is
unrecognized or matches nfsd's own subject.

> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentat=
ion/admin-guide/kernel-parameters.txt
> index 4f2654f8facc2..d8ceb665acdb7 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -4417,6 +4417,17 @@ Kernel parameters
>  			driver. A non-zero value sets the minimum interval
>  			in seconds between layoutstats transmissions.
> =20
> +	nfsd.default_label=3D
> +			[NFS] Enforce labels on all exports: requests whose
> +			client asserts no RPCSEC_GSSv3 label act as this
> +			LSM subject, rather than as the kernel's own, on
> +			every export and for every flavor and NFS version.
> +			If the LSM does not recognize it, or it is the
> +			kernel's own, nfsd does not load. nfsd has to be a
> +			module, loaded after the LSM's policy.
> +			Format: <string>, an LSM context, such as
> +			system_u:system_r:nfsd_unlabeled_t:s0 for SELinux

[Severity: High]
Does NLM enforce the default_label subject on NFSv2/v3 byte-range locks?

nlm_fopen() in fs/nfsd/lockd.c applies nfsd_default_secid during
nfsd_open(), then calls nfsd_reset_creds() before returning to lockd.
nlmsvc_lock(), nlmsvc_grant_blocked(), and nlmsvc_testlock() then call
vfs_lock_file() and vfs_test_lock() under lockd's unconfined kernel_t
credentials without invoking security_file_lock().

Remote NFSv2/v3 clients can therefore acquire or probe byte-range locks
even when SELinux denies file:lock to default_label.  In addition,
nlm_do_fopen() reuses cached file->f_file[m] handles without calling
nlm_fopen(), so subsequent NLM lock and test requests also skip open-time
MAC checks after an SELinux policy reload revokes default_label access.

> diff --git a/fs/nfsd/auth.c b/fs/nfsd/auth.c
> index 74f876a327742..b61c2de206e56 100644
> --- a/fs/nfsd/auth.c
> +++ b/fs/nfsd/auth.c

[ ... ]

> @@ -10,6 +12,58 @@
>  /* Smack exempts kernel threads, and AppArmor cannot change their subjec=
t */
>  static bool nfsd_lsm_enforces __ro_after_init;
> =20
> +/* The LSM subject of requests without a label, on every export and NFS =
version */
> +static char nfsd_default_label[256];
> +module_param_string(default_label, nfsd_default_label,
> +		    sizeof(nfsd_default_label), 0444);
> +MODULE_PARM_DESC(default_label,
> +		 "Enforce labels on all exports: the LSM subject (e.g. SELinux context=
) requests without an RPCSEC_GSSv3 label assertion act as");
> +static u32 nfsd_default_secid;
> +
> +/**
> + * nfsd_label_init - resolve the default_label module parameter
> + *
> + * nfsd does not load with a default_label the LSM does not recognize,
> + * or cannot enforce, rather than serve with labels unenforced, nor with
> + * its own subject, which it would refuse every request for. Before a
> + * policy is loaded, SELinux takes any label for that one.
> + *
> + * Return: 0, or a negative errno.
> + */
> +int __init nfsd_label_init(void)
> +{
> +	const struct cred *own;
> +	u32 own_secid;
> +	int err;
> +
> +	if (!nfsd_default_label[0])
> +		return 0;

[Severity: Medium]
Does a built-in nfsd fail open if nfsd.default_label exceeds 255 bytes?

param_set_copystring() returns -ENOSPC without writing to
nfsd_default_label when the string does not fit in 255 bytes.  For
CONFIG_NFSD=3Dy, parse_args() logs the error and boot proceeds into
init_nfsd(), where nfsd_label_init() sees an empty buffer and returns 0,
serving all exports with labels unenforced.

A 256-byte buffer also rejects valid SELinux MLS/MCS contexts that fit
within GSS3_MAX_LABEL_LEN (2048 bytes).  Using a custom param setter that
records parse failure and sizing the buffer to match GSS3_MAX_LABEL_LEN
would keep initialization fail-closed.

[ ... ]

> +	own =3D prepare_kernel_cred(&init_task);
> +	if (!own)
> +		return -ENOMEM;
> +	security_cred_getsecid(own, &own_secid);
> +	put_cred(own);
> +	if (nfsd_default_secid =3D=3D own_secid) {
> +		pr_err("nfsd: default_label \"%s\" is nfsd's own LSM subject, or no LS=
M policy is loaded yet: not loading\n",
> +		       nfsd_default_label);
> +		return -EINVAL;
> +	}

[Severity: Medium]
Can SELinux initial SID names such as "unlabeled" or "init" bypass this
pre-policy-load check?

Before policy load, SELinux resolves names in initial_sid_to_string[] to
their own initial SIDs rather than falling back to SECINITSID_KERNEL:

security/selinux/ss/services.c:security_context_to_sid_core() {
    ...
	if (!selinux_initialized()) {
		u32 i;

		for (i =3D 1; i < SECINITSID_NUM; i++) {
			const char *s =3D initial_sid_to_string[i];

			if (s && !strcmp(s, scontext2)) {
				*sid =3D i;
				goto out;
			}
		}
		*sid =3D SECINITSID_KERNEL;
		goto out;
	}
    ...
}

Passing a non-kernel initial SID name like "unlabeled" before SELinux
policy load produces nfsd_default_secid !=3D own_secid, so nfsd starts with
no policy loaded while logging that labels are enforced.

> +	pr_info("nfsd: labels enforced on all exports: requests without an RPCS=
EC_GSSv3 label assertion act as %s\n",
> +		nfsd_default_label);
> +	return 0;
> +}

[Severity: Medium]
Can a concurrent LSM policy reload miss recalling a delegation granted on
the first default_label request?

nfsd_label_init() leaves nfsd_labels_used false until the first request
runs nfsd_act_as(), which sets it with WRITE_ONCE() and no explicit
smp_mb().  In fs/nfsd/nfs4state.c:nfsd4_policy_change(),
atomic_inc(&nn->nfsd_policy_seq) is unordered, so weakly-ordered CPUs can
reorder the READ_ONCE(nfsd_labels_used) in nfsd_labels_in_use() ahead of
the increment:

CPU0                                  CPU1
nfsd4_proc_compound()
  cstate->policy_seq =3D atomic_read()  (0)
  nfsd_act_as()
    WRITE_ONCE(nfsd_labels_used, true)
                                      nfsd4_policy_change()
                                        nfsd_labels_in_use() -> false
                                        atomic_inc(&nn->nfsd_policy_seq)
  nfs4_set_delegation()
    atomic_read(&nn->nfsd_policy_seq) (0)
    hash_delegation_locked()          <-- stale delegation never recalled

Setting nfsd_labels_used in nfsd_label_init() when nfsd_default_secid is
non-zero, pairing WRITE_ONCE(nfsd_labels_used, true) with smp_mb(), and
adding smp_mb__after_atomic() after atomic_inc(&nn->nfsd_policy_seq) in
nfsd4_policy_change() would close this race.

[ ... ]

> @@ -160,9 +215,10 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_e=
xport *exp)
>  		new->cap_effective =3D cap_raise_nfsd_set(new->cap_effective,
>  							new->cap_permitted);
> =20
> -	/* Act as the asserted subject; the LSM decides whether nfsd may */
> -	if (cred->cr_label_secid) {
> -		int err =3D nfsd_act_as(new, cred->cr_label_secid);
> +	/* Act as the asserted or default subject; the LSM decides whether nfsd=
 may */
> +	secid =3D cred->cr_label_secid ?: nfsd_default_secid;
> +	if (secid) {
> +		int err =3D nfsd_act_as(new, secid);

[Severity: High]
Does calling nfsd_act_as() unconditionally with nfsd_default_secid break
LOCALIO for foreground userspace I/O?

LOCALIO enters nfsd_open_local_fh() -> nfsd_file_acquire_local() ->
fh_verify_local() -> nfsd_setuser() in the calling NFS client task context
with cr_label_secid =3D=3D 0.  nfsd_act_as() then calls set_security_overri=
de()
-> selinux_kernel_act_as(), which checks kernel_service:use_as_override
against current_sid() (the client domain rather than kernel_t) and fails
with -EACCES and an AVC denial.

Even if the caller held that permission and already ran in default_label,
nfsd_act_as() would still reject it as matching before.  Because
__nfs_local_open_fh() does not disable LOCALIO on -EACCES and
nfs_local_open_fh() returns NULL without caching *pnf, every foreground
read, write, and commit repeats the failing open, spams AVC denials, and
silently falls back to loopback RPC while background kernel workers
succeed.

[Severity: High]
Once LOCALIO caches a backing file opened under nfsd_default_secid, can a
local client keep reading and writing it after an SELinux policy reload
revokes access?

When LOCALIO opens a file from kernel worker context (such as nfsiod or
writeback), nfsd_open_local_fh() caches the nfsd_file in *pnf.  Subsequent
I/O hits that cached handle in nfs_local_call_read() and
nfs_local_call_write(), which invoke filp->f_op->read_iter() and
write_iter() directly under filp->f_cred without calling rw_verify_area()
or security_file_permission().

In addition, nfsd4_policy_change() only recalls NFSv4 delegations on
LSM_POLICY_CHANGE and never calls nfs_localio_invalidate_clients(), leaving
cached LOCALIO handles open indefinitely across policy reloads and file
relabels (including on NFSv3 LOCALIO mounts where nfsd4_policy_nb is not
registered).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D6
