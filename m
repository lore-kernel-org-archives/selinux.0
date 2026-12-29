Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563565;
	b=dr+dIL2z5gvEJpTW0rpNxrSdGmqlZm6hI8/Q7aRR1i0FKmERMzSEaPVINU7wHUyuQJ5X
	 1UJxrLlRChgnHOs6ZVVw3IPSoqjvLKtK+T6adxfp/vI5r5+yJ+bbpiOZ95zlY1UZvxnRD
	 JzwxTg42vE3DgSt9+1ftny6M7rMWG+jveeMxUpg7E3ni0/f3kG7695qFrvJg2+bUL51wK
	 +T2BbddceAGI2I8ibNcz/3rHY/BW8IHtcfV5zaplPRFDpRKzEudLy0QA4kfWxBQ0JqDQ+
	 Z98qKxJDfa3Xp1bmNfnwBrz3gUrK/WNAAEHMZpi0Qz/gbhdO2ZNrCgOrcW7AAbXnvng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563565;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3L7fMdCfi4Q4sQw5B1QaUqpC5urbfOfFXn5qEvx9kNU=;
	b=hdRhp7BkkW359KJNqGvb7bLl3mAsUXCikpwVtmPAirFBSJDkY9yo5mMeR8+OCb8d6/LG
	 ucc9JyVHjvu3zWdm4te3RzCZ3a2RaacR+eaCpFNX9x4P/XQ4mmKGah7pLLz2GwV/XKFyf
	 uW9nFWOUc8ZNU658+Ek8rn3T03AJ6G9e6aCZBePRQk8OcpU+jHaseKXYcBjPdfMwXM3RK
	 ysQfyC68KgiN40hr8mwnAPV9B0MAPiHOlT6v6iDjFmFlnBMNiFjB2qDK9F5gYs4OBDjQt
	 /sU5K4rZlwvXtfWxkBA+CZV6fyqS0WzzW+1tq/MbeqwhzKOB0xz0bTgB63jTGJBLYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD3XsMPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAAF606A31F;
	Tue, 29 Dec 2026 16:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD3XsMPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0671F000D9;
	Tue, 29 Dec 2026 16:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563564;
	bh=3L7fMdCfi4Q4sQw5B1QaUqpC5urbfOfFXn5qEvx9kNU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=UD3XsMPyb5/QxKmiXY3iNbNXOmXpPvKH0DJ807ktN0iuLWBNMT9g3gCJhiOWafWsh
	 p1jxYMAJiKq8oEs7MJCbNptERTrn4AACuHU08FiwAPTw4yzZMPp1S68TXH4FRTgRSL
	 89Uagjn0Qcm5YDb9Mxul+IfFLkv0NJFX7LekfLpappEzW0vVU1JN1i8V1RlV6DGd88
	 ZljoVy8TWbau+s3MtGZBnRV1O+9wGRjuiB9cyZPipJFwnj+2hyqbHkt3DQAWKkuJbk
	 Gw5DUET+VXfL+w2nPSykX7lP7DIXUTvUQ7zh1aIWKsyMJ8eJuevi2Sl5niyNXeUltr
	 j3r59SKWJruGQ==
Message-ID: <sashiko-outbox-291862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/14] nfsd: Act as the LSM subject a client asserts
 with RPCSEC_GSSv3
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-4-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-4-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:59:23 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] nfsd: nfsd_setuser() leaves root kernel_t creds active on
  -EACCES/-ENOMEM
- [High] nfsd: copy_cred() and same_creds() omit cr_label_secid in
  replay cache
- [Medium] nfsd: nfsd_match_cred() runs LSM queries before uid/gid on
  hot filecache path
- [Medium] nfsd: policy delegation recall permanently sets
  fp->fi_had_conflict
- [Medium] nfsd: policy recall scans all cl_stateids under clp->cl_lock
- [Medium] nfsd: missing barrier after atomic_inc() in
  nfsd4_policy_change()
- [Low] nfsd: nfsd_reset_creds() does redundant atomic refcount ops on
  every RPC
- [Low] nfsd: data race on dp->dl_recalled in
  nfsd4_next_deleg_to_recall()
--

commit 4470d7a3cd43ebde32e580c1ed85bfd162adb317
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

nfsd: Act as the LSM subject a client asserts with RPCSEC_GSSv3

This commit updates nfsd to set the override credentials' LSM subject
from the RPCSEC_GSSv3 label asserted by a client when SELinux is active,
separate filecache entries by LSM subject, reset override credentials
after each request, run async COPY under the request's credentials, and
recall delegations on LSM policy changes.

> diff --git a/fs/nfsd/auth.c b/fs/nfsd/auth.c
> index 5ef9a0466eda6..74f876a327742 100644
> --- a/fs/nfsd/auth.c
> +++ b/fs/nfsd/auth.c

[ ... ]

> @@ -19,6 +23,81 @@ int nfsexp_flags(struct svc_cred *cred, struct svc_exp=
ort *exp)
> =20
>  }
> =20
> +/**
> + * nfsd_reset_creds - drop the identity a request acted as
> + *
> + * nfsd_setuser() installs a request's identity as the thread's override
> + * credentials. Drop it once the request is done, so that what the
> + * thread does next without going through nfsd_setuser() does not act as
> + * that identity, and in particular not as the LSM subject its client
> + * asserted.
> + */
> +void nfsd_reset_creds(void)
> +{
> +	put_cred(revert_creds(get_cred(current_real_cred())));
> +}

[Severity: Low]
Can nfsd_reset_creds() return early when current->cred =3D=3D current_real_=
cred()?

Because nfsd_dispatch() resets credentials at the end of every RPC, the
next RPC enters nfsd_set_fh_dentry() on a no_subtree_check export with
current_real_cred() already active, and RPCs that never install override
credentials (such as DRC hits or NULL calls) hit this again on exit.  An
early pointer check avoids redundant atomic refcount updates on every RPC.

[ ... ]

> @@ -28,7 +107,7 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_exp=
ort *exp)
>  	int flags =3D nfsexp_flags(cred, exp);
> =20
>  	/* discard any old override before preparing the new set */
> -	put_cred(revert_creds(get_cred(current_real_cred())));
> +	nfsd_reset_creds();
>  	new =3D prepare_creds();
>  	if (!new)
>  		return -ENOMEM;

[Severity: High]
Does calling nfsd_reset_creds() up front leave unconfined root kernel_t
credentials active when nfsd_act_as() or an allocation fails later in
nfsd_setuser()?

If a mid-COMPOUND SELinux policy reload revokes use_as_override and
nfsd_act_as() returns -EACCES during nfsd4_create_file() -> fh_verify(),
nfsd4_create_file() ignores create_status, clears O_CREAT, and calls
do_lookup_open() -> dentry_open() under current_real_cred(), bypassing
both DAC and SELinux.  Callers that swallow nfserr_acces such as
nfsd4_get_dir_delegation() and nfsd4_add_rdaccess_to_wrdeleg() similarly
leave kernel_t active for later ops in the compound.

Restoring the previous override credentials on error (or keeping them
installed until override_creds(new) succeeds) would avoid exposing
current_real_cred().

[ ... ]

> @@ -80,6 +159,17 @@ int nfsd_setuser(struct svc_cred *cred, struct svc_ex=
port *exp)
>  	else
>  		new->cap_effective =3D cap_raise_nfsd_set(new->cap_effective,
>  							new->cap_permitted);
> +
> +	/* Act as the asserted subject; the LSM decides whether nfsd may */
> +	if (cred->cr_label_secid) {
> +		int err =3D nfsd_act_as(new, cred->cr_label_secid);
> +
> +		if (err) {
> +			abort_creds(new);
> +			return err;
> +		}
> +	}
> +
>  	put_cred(override_creds(new));
>  	return 0;

[Severity: High]
Do copy_cred() and same_creds() in fs/nfsd/nfs4state.c also need to copy
and compare cr_label_secid?

nfsd4_sequence() relies on replay_matches_cache() -> same_creds() against
slot->sl_cred to prevent cross-credential session slot replay hits.
Because copy_cred() omits cr_label_secid and same_creds() ignores it, a
confined subject sharing a session and UID/GID/principal with another
subject can replay that slot and receive the other subject's cached
COMPOUND reply without any SELinux check.

[ ... ]

> diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
> index 4a73030480d63..3b974fe116975 100644
> --- a/fs/nfsd/filecache.c
> +++ b/fs/nfsd/filecache.c

[ ... ]

> @@ -98,8 +99,15 @@ static struct rhltable			nfsd_file_rhltable
>  static bool
>  nfsd_match_cred(const struct cred *c1, const struct cred *c2)
>  {
> +	struct lsm_prop p1 =3D { }, p2 =3D { };
>  	int i;
> =20
> +	/* The LSM would see one subject use a file another opened */
> +	security_cred_getlsmprop(c1, &p1);
> +	security_cred_getlsmprop(c2, &p2);
> +	if (memcmp(&p1, &p2, sizeof(p1)))
> +		return false;
> +
>  	if (!uid_eq(c1->fsuid, c2->fsuid))
>  		return false;

[Severity: Medium]
Should the LSM subject comparison move after the fsuid/fsgid/group checks,
or be skipped when !nfsd_labels_in_use()?

nfsd_match_cred() runs on every candidate in nfsd_file_lookup_locked() on
the hot per-I/O filecache lookup path.  Calling security_cred_getlsmprop()
twice up front adds two out-of-line calls, redundant lsmprop_init()
zeroing, and c->security slab dereferences on every lookup, even on
unlabeled servers and UID/GID-mismatched entries.

[ ... ]

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index b6dc065862274..2c81d02006551 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

[ ... ]

> @@ -6567,11 +6571,24 @@ nfsd_break_deleg_cb(struct file_lease *fl)
>  	if (!dp->dl_recalled) {
>  		dp->dl_recalled =3D true;
>  		atomic_inc(&clp->cl_delegs_in_recall);
> -		if (try_to_expire_client(clp)) {
> -			nn =3D net_generic(clp->net, nfsd_net_id);
> -			mod_delayed_work(laundry_wq, &nn->laundromat_work, 0);
> -		}
> -		fp->fi_had_conflict =3D true;
> +	}
> +
> +	fp->fi_had_conflict =3D true;
> +	nfsd_break_one_deleg(dp);
> +}

[Severity: Medium]
Should fp->fi_had_conflict stay in nfsd_break_deleg_cb() rather than
nfsd_recall_deleg()?

fp->fi_had_conflict is never cleared for the lifetime of an nfs4_file, and
nfs4_set_delegation() refuses new delegations whenever it is set.  Because
nfsd4_policy_recall_one() calls nfsd_recall_deleg(), an LSM policy reload
permanently disables file delegations on every affected open file until
all open and lock stateids on that nfs4_file are closed, even though
dl_policy_seq already closes the grant race across policy changes.

[ ... ]

> +/* Find clp's next delegation from *id on, not in recall and older than =
seq */
> +static struct nfs4_delegation *
> +nfsd4_next_deleg_to_recall(struct nfs4_client *clp, int seq, unsigned lo=
ng *id)
> +{
> +	struct nfs4_delegation *dp =3D NULL;
> +	struct nfs4_stid *stid;
> +
> +	spin_lock(&clp->cl_lock);
> +	while ((stid =3D idr_get_next_ul(&clp->cl_stateids, id)) !=3D NULL) {
> +		(*id)++;
> +		if (!(stid->sc_type & SC_TYPE_DELEG) || stid->sc_status)
> +			continue;
> +		dp =3D delegstateid(stid);
> +		/* Not hashed yet: its lease may not be set */
> +		if (dp->dl_recalled || dp->dl_policy_seq - seq >=3D 0 ||
> +		    !delegation_hashed(dp)) {

[Severity: Low]
Is this plain read of dp->dl_recalled a data race against
nfsd_recall_deleg()?

nfsd4_next_deleg_to_recall() reads dp->dl_recalled under clp->cl_lock,
while nfsd_recall_deleg() writes dp->dl_recalled =3D true under
ctx->flc_lock.  Using READ_ONCE()/WRITE_ONCE() avoids a KCSAN warning when
a VFS lease break runs concurrently with an LSM policy reload.

[ ... ]

> +		list_for_each_entry(clp, head, cl_idhash) {
> +			struct nfs4_delegation *dp;
> +			unsigned long id =3D 0;
> +			bool expired;
> +
> +			if (is_client_expired(clp))
> +				continue;
> +			/* Pin clp as in nfsd4_revoke_states() */
> +			atomic_inc(&clp->cl_rpc_users);
> +			spin_unlock(&nn->client_lock);
> +			while ((dp =3D nfsd4_next_deleg_to_recall(clp, seq, &id))) {
> +				nfsd4_policy_recall_one(dp);
> +				nfs4_put_stid(&dp->dl_stid);
> +				cond_resched();
> +			}
> +			spin_lock(&nn->client_lock);
> +			expired =3D is_client_expired(clp);
> +			put_client_no_renew_locked(clp);
> +			/* force_expire_client() unhashed it: there is no next client */
> +			if (expired)
> +				goto retry;
> +		}

[Severity: Medium]
Can nfsd4_next_deleg_to_recall() stall stateful RPCs by holding
clp->cl_lock across a full scan of cl_stateids?

A client holding many open or lock stateids and zero delegations still has
its entire cl_stateids IDR walked linearly under the hot clp->cl_lock on
every LSM policy change, even though clp->cl_deleg_count and
clp->cl_delegations already track delegations.  If force_expire_client()
expires a client concurrently, "goto retry" also restarts the 16-bucket
conf_id_hashtbl chain from the head and re-scans every preceding client's
cl_stateids IDR from id 0.

[ ... ]

> +static int nfsd4_policy_change(struct notifier_block *nb,
> +			       unsigned long event, void *data)
> +{
> +	struct nfsd_net *nn =3D container_of(nb, struct nfsd_net,
> +					   nfsd_policy_nb);
> +
> +	if (event !=3D LSM_POLICY_CHANGE)
> +		return NOTIFY_DONE;
> +	atomic_inc(&nn->nfsd_policy_seq);
> +	if (nfsd_labels_in_use())
> +		queue_work(laundry_wq, &nn->nfsd_policy_work);
> +	return NOTIFY_DONE;
> +}

[Severity: Medium]
Does nfsd4_policy_change() need smp_mb__after_atomic() (or
atomic_inc_return()) between incrementing nfsd_policy_seq and reading
nfsd_labels_used?

atomic_inc() provides no memory ordering, and sel_write_enforce(1) calls
avc_ss_reset(0) without a prior synchronize_rcu() or full store-load
barrier.  On weakly-ordered architectures, a store-buffering race on the
first labeled OPEN or GET_DIR_DELEGATION can let a delegation granted in
permissive mode miss recall when SELinux switches to enforcing:

CPU0 (first labeled OPEN)         CPU1 (sel_write_enforce(1))
nfsd4_proc_compound()
  cstate->policy_seq =3D 0
nfsd_act_as()
  WRITE_ONCE(nfsd_labels_used, 1)
                                  enforcing_set(1)
                                  avc_ss_reset(0) -> ...
                                    nfsd4_policy_change()
                                      atomic_inc(&nn->nfsd_policy_seq)
                                      READ_ONCE(nfsd_labels_used) -> false
                                        (skips queue_work)
SELinux check (sees enforcing =3D=3D 0)
nfs4_set_delegation()
  atomic_read(&nn->nfsd_policy_seq) -> 0
  hash_delegation_locked()  <-- misses recall

Using atomic_inc_return(&nn->nfsd_policy_seq) or adding
smp_mb__after_atomic() orders both enforcing_set(1) and the sequence
increment before nfsd_labels_in_use().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D3
