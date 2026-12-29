Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564102;
	b=lQM8qmF1fxYx+3kVpTCVr5SOgEcmd1dQVYJxYa95Bnn+zESWFNsy1czAMv1mInM9A+Ga
	 VLVLvsttMv9+7AmXhJCXuFVoVpqA30XRz8EjKK+guHkmhOjLS8BL4onKXE8tzGQBQS956
	 cZ3TCjXJEiq3tXJpomEJpz+RMsIanuNM2VL4BL4fOvyHomWR0JLzWnvG5rDgVToZ4IZKO
	 pCqizVopdS6/nms+TtCKsTzqnNv2DMsyJAfMmz0wM5aCDfF3wB/gsKo7AEbOUs6eKLi/T
	 tZPZij+BvPm3d2EL5B+7tleY+dHCp/1JT9sb4vaGo8eoosajcGag+0zk4jcVwNBwyrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564102;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d6mxDPwN8Rj4SYHuKsLGS5WaqmIM88e8LtK+0MkYmFg=;
	b=ut32ftV0Kdv9p+UPxCXjFAyN+12kP8w01+SwcXNHBmY2mL6dnFDojhc/nDLpsGUIxSMt
	 PcgDCDJWm6zdMPE2s0NQHVUcPPrb+yU08kfP+Ju+p60eBuNBEfpgaOVA/Dmxqbo6PU2/q
	 xbE6rIIT3ajDSDDwSZeP+oxEBty8vfUgNoqqcthZoTql38pK1egLIUQP1OgqFTw+rGMll
	 P/10Sl20QKj/YK9oDOzoq9yhGFB4VIHMrta4C8r79kvgTg6pe2JwWUywipZ1qo3R4ph1r
	 01wr86n6j3JI906l4JFcDziB3NaI9z/FHdYWvu8cVcXUzEOqKTg27CsbavKDyyt6Beg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGbLbfYz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96691606A31F;
	Tue, 29 Dec 2026 17:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGbLbfYz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0045F1F000D9;
	Tue, 29 Dec 2026 17:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564102;
	bh=d6mxDPwN8Rj4SYHuKsLGS5WaqmIM88e8LtK+0MkYmFg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=lGbLbfYzp3m3dXFO59yhp6hfm/Wisbk3Yo5VKANf9P+xnPvj5mcTwyAoZwo8aT5qy
	 RBR+hatgj/kmxtB3vCgdWKwjZNL78Blwqh3U8Nn2NCxll8qwvCD/WuuYnYgte+whCC
	 tj75zPrn4gMpK1lTjpHNaJL8vB3LWtCxqARO6aDXbpZfIF5Bu6uQt3yEexWEyfX0O3
	 7RffhoB2uSVEb9kjhPlOPeKyXwoU12Hflghx955GClhf3HZuvMigw1dovR9s6L8rM7
	 KI74VgTt+PgYdlIla2Qx03NizeJRQb8bwQ0KKxJN+bCUc4lVHWv99LPhNZNR/YCNQz
	 bx/7BR4a7/Bow==
Message-ID: <sashiko-outbox-291885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/14] NFS: Add a gss3label mount option
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-12-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-12-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 17:08:21 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [High] nfs: SP4_MACH_CRED strips gss3label on WRITE and COMMIT RPCs
- [Medium] nfs: nfs_init_server_rpcclient() breaks gss3label auth flavor
  negotiation
- [Medium] nfs: nfs_update_delegation_cred() ignores LSM labels via
  cred_fscmp()
- [Medium] nfs: missing pointer-equality fast path in nfs_cred_cmp()
  hurts I/O paths
- [Medium] nfs: NFSv2/v3 root probes fall back to unlabeled AUTH_UNIX
- [Medium] nfs: SECINFO sends unlabeled machine cred without EACCES
  fallback
- [Medium] nfs: delegated byte-range locks bypass server LSM on
  gss3label mounts
- [Medium] nfs: delegated timestamp setattr bypasses server LSM on
  gss3label mounts
- [Medium] nfs: nfs_verify_authflavors() picks flavors incompatible with
  gss3label
- [Medium] nfs: embedding struct lsm_prop bloats nfs_access_entry to
  kmalloc-128
- [Low] nfs: access_cmp() repeats security_cred_getlsmprop() under
  inode->i_lock
--

commit 9a11ddb5f678f15d78f0dcf4517f1e8b0063a18e
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

NFS: Add a gss3label mount option

This commit adds the gss3label=3Dnone|user|host mount option so NFS RPCs
assert the calling process's LSM label with RPCSEC_GSSv3, compares LSM
subjects alongside Unix credentials in open contexts, state owners, and
the access cache, and disables pNFS and LOCALIO when labeling is enabled.

> diff --git a/fs/nfs/client.c b/fs/nfs/client.c
> index ea99b3c1057aa..cd381f129b9cd 100644
> --- a/fs/nfs/client.c
> +++ b/fs/nfs/client.c
> @@ -673,6 +673,20 @@ int nfs_init_server_rpcclient(struct nfs_server *ser=
ver,
>  	if (server->flags & NFS_MOUNT_SOFT)
>  		server->client->cl_softrtry =3D 1;
> =20
> +	/* Each request asserts the label of the subject it is made as */
> +	if (server->gss3_label !=3D RPC_GSS3_LABEL_NONE) {
> +		int err =3D nfs_set_gss3_label(server, server->client);
> +
> +		if (err) {
> +			pr_warn("NFS: cannot assert labels (gss3label=3D%s needs sec=3Dkrb5%s=
): %d\n",
> +				server->gss3_label =3D=3D RPC_GSS3_LABEL_HOST ?
> +				"host" : "user",
> +				server->gss3_label =3D=3D RPC_GSS3_LABEL_HOST ?
> +				"p" : "i or krb5p", err);
> +			return err;
> +		}
> +	}
> +
>  	nfs_sysfs_link_rpc_client(server, server->client, NULL);
>  	return 0;
>  }

[Severity: Medium]
Does this abort NFSv4 mounts before root security negotiation can run?

nfs4_init_server() sets ctx->selected_flavor to RPC_AUTH_UNIX when sec=3D is
omitted (or ctx->auth_info.flavors[0] when multiple flavors are given) and
calls nfs_init_server_rpcclient() before nfs4_find_root_sec() ->
nfs4_lookup_root_sec() runs.  Calling nfs_set_gss3_label() here fails with
-EINVAL on RPC_AUTH_UNIX or an incompatible first flavor (such as krb5 with
gss3label=3Duser), so nfs4_lookup_root_sec() is never reached.

> @@ -828,6 +842,7 @@ static int nfs_init_server(struct nfs_server *server,
> =20
>  	server->port =3D ctx->nfs_server.port;
>  	server->auth_info =3D ctx->auth_info;
> +	server->gss3_label =3D ctx->gss3_label;
> =20
>  	error =3D nfs_init_server_rpcclient(server, &timeparms,
>  					  ctx->selected_flavor);

[Severity: Medium]
On NFSv3 mounts with multiple sec=3D flavors, can nfs_verify_authflavors()
select a flavor that nfs_init_server_rpcclient() rejects?

In fs/nfs/super.c, nfs_verify_authflavors() picks the first flavor in
server_authlist matching ctx->auth_info (or ctx->auth_info.flavors[0] when
RPC_AUTH_NULL is present) without filtering for ctx->gss3_label
compatibility.  With vers=3D3,sec=3Dkrb5p:krb5i,gss3label=3Dhost against a =
server
advertising krb5i before krb5p, it picks krb5i and
nfs_init_server_rpcclient() fails the mount with -EINVAL instead of
selecting krb5p.

[Severity: Medium]
Can NFSv2/v3 root and submount probes fall back to unlabeled RPC_AUTH_UNIX
on gss3label mounts?

nfs_init_client() creates clp->cl_rpcclient with unlabeled RPC_AUTH_UNIX.
When an RPC on server->client fails (for example with -EACCES on a refused
label), nfs3_proc_get_root(), nfs3_proc_fsinfo() (also reached during
unprivileged submount traversal), and nfs_proc_get_root() silently retry
over server->nfs_client->cl_rpcclient without checking server->gss3_label.

[ ... ]

> diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
> index 49437037f948d..34d720c06e3cd 100644
> --- a/fs/nfs/dir.c
> +++ b/fs/nfs/dir.c

[ ... ]

> @@ -3060,6 +3060,19 @@ static int access_cmp(const struct cred *a, const =
struct nfs_access_entry *b)
>  	return 0;
>  }
> =20
> +/* With RPCSEC_GSSv3 labels, what a subject may access is its own */
> +static int access_cmp(const struct inode *inode, const struct cred *a,
> +		      const struct nfs_access_entry *b)
> +{
> +	struct lsm_prop pa =3D { };
> +	int cmp =3D access_cmp_ids(a, b);
> +
> +	if (cmp || NFS_SERVER(inode)->gss3_label =3D=3D RPC_GSS3_LABEL_NONE)
> +		return cmp;
> +	security_cred_getlsmprop(a, &pa);
> +	return memcmp(&pa, &b->lsmprop, sizeof(pa));
> +}

[Severity: Low]
Could security_cred_getlsmprop() be computed once before taking
inode->i_lock instead of on every access_cmp() call?

nfs_access_search_rbtree() and nfs_access_add_rbtree() hold inode->i_lock
across the rbtree walk and re-call out-of-line security_cred_getlsmprop()
on the loop-invariant cred at every same-UID node.  On insertion,
nfs_access_add_cache() already populates cache->lsmprop before taking
inode->i_lock, so passing the precomputed lsm_prop would avoid extending
spinlock hold times when multiple LSM subjects share a UID.

[ ... ]

> diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
> index 5af6a032f1454..b73c71604f62a 100644
> --- a/fs/nfs/internal.h
> +++ b/fs/nfs/internal.h

[ ... ]

> +/*
> + * Compare two creds as NFS does, and also their LSM subjects where each
> + * request asserts its subject's label with RPCSEC_GSSv3: what one subje=
ct
> + * was allowed to open or access, another may not be.
> + */
> +static inline int nfs_cred_cmp(const struct nfs_server *server,
> +			       const struct cred *a, const struct cred *b)
> +{
> +	struct lsm_prop pa =3D { }, pb =3D { };
> +	int cmp =3D cred_fscmp(a, b);
> +
> +	if (cmp || server->gss3_label =3D=3D RPC_GSS3_LABEL_NONE)
> +		return cmp;
> +	security_cred_getlsmprop(a, &pa);
> +	security_cred_getlsmprop(b, &pb);
> +	return memcmp(&pa, &pb, sizeof(pa));
> +}
> +
>  static inline bool nfs_match_open_context(const struct nfs_open_context =
*ctx1,
>  		const struct nfs_open_context *ctx2)
>  {
> -	return cred_fscmp(ctx1->cred, ctx2->cred) =3D=3D 0 && ctx1->state =3D=
=3D ctx2->state;
> +	return nfs_cred_cmp(NFS_SB(ctx1->dentry->d_sb), ctx1->cred,
> +			    ctx2->cred) =3D=3D 0 && ctx1->state =3D=3D ctx2->state;
>  }

[Severity: Medium]
Should nfs_cred_cmp() short-circuit a =3D=3D b before reading
server->gss3_label or calling security_cred_getlsmprop()?

nfs_match_open_context() runs per page in nfs_coalesce_size() and
nfs_flush_incompatible().  Without an a =3D=3D b fast path, even sequential=
 I/O
on the same open file chases ctx1->dentry->d_sb->s_fs_info->gss3_label
(which shares a 64-byte cacheline with atomic_long_t writeback in struct
nfs_server, causing false sharing even on gss3label=3Dnone mounts) and, on
gss3label mounts, calls security_cred_getlsmprop() twice on the same cred
pointer per page.

The same applies under clp->cl_lock in nfs4_find_state_owner_locked() and
nfs4_insert_state_owner_locked(), which also re-evaluate
security_cred_getlsmprop() on the lookup cred at every same-UID rbtree
node.

[ ... ]

> diff --git a/fs/nfs/nfs4namespace.c b/fs/nfs/nfs4namespace.c
> index 2a03f02bba7ce..cfb3e9aaa7659 100644
> --- a/fs/nfs/nfs4namespace.c
> +++ b/fs/nfs/nfs4namespace.c
> @@ -228,6 +228,10 @@ static struct rpc_clnt *nfs_find_best_sec(struct rpc=
_clnt *clnt,
>  				new =3D rpc_clone_client_set_auth(clnt, pflavor);
>  				if (IS_ERR(new))
>  					continue;
> +				if (nfs_set_gss3_label(server, new)) {
> +					rpc_shutdown_client(new);
> +					continue;
> +				}

[Severity: Medium]
Does nfs4_proc_secinfo() still send SECINFO with unlabeled machine
credentials on gss3label mounts?

When _nfs4_is_integrity_protected(clp) is true, nfs4_proc_secinfo() calls
_nfs4_proc_secinfo(..., true), which uses unlabeled clp->cl_rpcclient and
nfs4_get_clid_cred(clp) (and even with use_integrity =3D false,
nfs4_state_protect() with NFS_SP4_MACH_CRED_SECINFO substitutes
rpc_machine_cred()).  Against a server enforcing a confined default_label,
nfsd4_secinfo() checks NFSD_MAY_EXEC under default_label and returns
-EACCES, breaking cross-export lookups because nfs4_proc_secinfo() only
retries on -NFS4ERR_WRONGSEC; without default_label, SECINFO bypasses the
caller's LSM directory search check.

> diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
> index 6759fa61b9b45..9c6fcc01b45fb 100644
> --- a/fs/nfs/nfs4proc.c
> +++ b/fs/nfs/nfs4proc.c
> @@ -3371,7 +3371,10 @@ static int _nfs4_do_setattr(struct inode *inode,
>  zero_stateid:
>  		nfs4_stateid_copy(&arg->stateid, &zero_stateid);
>  	}
> -	if (delegation_cred)
> +	/* With labels, the server has to judge the caller, not who got the del=
egation */
> +	if (delegation_cred &&
> +	    (server->gss3_label =3D=3D RPC_GSS3_LABEL_NONE ||
> +	     !nfs_cred_cmp(server, cred ?: current_cred(), delegation_cred)))
>  		msg.rpc_cred =3D delegation_cred;

[Severity: Medium]
Can delegated timestamp updates in nfs_setattr() bypass _nfs4_do_setattr()
and server LSM checks on gss3label mounts?

In fs/nfs/inode.c, when nfs_have_delegated_mtime(inode) or
nfs_have_delegated_atime(inode) is true, nfs_setattr() applies utimensat()
updates locally based only on UID match without checking
server->gss3_label.  _nfs4_proc_delegreturn() later flushes those
timestamps under delegation->cred (or rpc_machine_cred()), allowing a
same-UID process with a restricted LSM label to apply timestamp changes
under another subject's authority.

[Severity: Medium]
Should nfs_update_delegation_cred() in fs/nfs/delegation.c also use
nfs_cred_cmp() instead of cred_fscmp()?

When nfs_update_inplace_delegation() renews a revoked delegation for a
different LSM subject with the same UID/GID/groups, cred_fscmp() returns 0
and leaves the old subject's delegation->cred attached.  Later delegation
RPCs then assert the wrong LSM label, and the nfs_cred_cmp() check here in
_nfs4_do_setattr() compares against the stale subject.

[Severity: Medium]
Can delegated POSIX byte-range locks bypass server-side
security_file_lock() enforcement on gss3label mounts?

In _nfs4_proc_setlk(), whenever NFS_DELEGATED_STATE is set on
state->flags, the client caches fcntl(F_SETLK/F_SETLKW) locks locally via
locks_lock_inode_wait() without sending a LOCK RPC or checking
server->gss3_label.  A process allowed to open a delegated file can acquire
a lock that server LSM policy denies, and lock reclamation on delegation
recall can later fail.

[ ... ]

> diff --git a/fs/nfs/pagelist.c b/fs/nfs/pagelist.c
> index 71f0ce2bc4eab..450fe87664773 100644
> --- a/fs/nfs/pagelist.c
> +++ b/fs/nfs/pagelist.c
> @@ -1008,10 +1008,13 @@ static int nfs_generic_pg_pgios(struct nfs_pageio=
_descriptor *desc)
>  	if (ret =3D=3D 0) {
>  		struct nfs_client *clp =3D NFS_SERVER(hdr->inode)->nfs_client;
> =20
> -		struct nfsd_file *localio =3D
> -			nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
> -					  &hdr->args.context->nfl,
> -					  hdr->args.context->mode);
> +		struct nfsd_file *localio =3D NULL;
> +
> +		/* LOCALIO does not assert the label */
> +		if (NFS_SERVER(hdr->inode)->gss3_label =3D=3D RPC_GSS3_LABEL_NONE)
> +			localio =3D nfs_local_open_fh(clp, hdr->cred, hdr->args.fh,
> +						    &hdr->args.context->nfl,
> +						    hdr->args.context->mode);

[Severity: High]
Does SP4_MACH_CRED strip gss3_label assertions on NFSv4.1+ WRITE and
COMMIT RPCs?

nfs4_sp4_mach_cred_request requests OP_WRITE and OP_COMMIT in
SP4_MACH_CRED.  When an RFC 5661 server grants them,
nfs4_proc_write_setup() (via nfs4_state_protect_write()) and
nfs4_proc_commit_setup() (via nfs4_state_protect() with
NFS_SP4_MACH_CRED_COMMIT) call _nfs4_state_protect() without checking
server->gss3_label, switching *clntp to unlabeled clp->cl_rpcclient and
msg->rpc_cred to rpc_machine_cred().  Writes and commits then lose the
writer's LSM label, either failing with -EACCES against a confined
default_label or bypassing server MAC enforcement for the writing subject.

[ ... ]

> diff --git a/include/linux/nfs_fs.h b/include/linux/nfs_fs.h
> index d2c716322c6f2..92534110416f8 100644
> --- a/include/linux/nfs_fs.h
> +++ b/include/linux/nfs_fs.h

[ ... ]

> @@ -63,6 +64,7 @@ struct nfs_access_entry {
>  	kuid_t			fsuid;
>  	kgid_t			fsgid;
>  	struct group_info	*group_info;
> +	struct lsm_prop		lsmprop;	/* with RPCSEC_GSSv3 labels */
>  	u64			timestamp;
>  	__u32			mask;
>  	struct rcu_head		rcu_head;

[Severity: Medium]
Does embedding struct lsm_prop directly in struct nfs_access_entry promote
all access-cache allocations into kmalloc-128?

On 64-bit multi-LSM kernels (where struct lsm_prop is 16-32 bytes), this
grows struct nfs_access_entry from 88 bytes (kmalloc-96) to 104-120 bytes
(kmalloc-128), adding 32 bytes per entry=E2=80=94up to 128 MiB at the defau=
lt 4M
nfs_access_max_cachesize limit=E2=80=94for all NFS mounts including default
gss3label=3Dnone mounts.  Even on SELinux-only kernels (4-byte lsm_prop),
placing lsmprop before u64 timestamp adds 4 bytes of padding and pushes
timestamp into the second 64-byte cacheline instead of using the existing
4-byte hole after __u32 mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D11
