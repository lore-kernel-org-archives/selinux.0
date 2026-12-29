Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563059;
	b=sSZt9mbcRs5qDkONJj9QBkz4Wq+k4dd9rYk/4w5wdMHxRKkIBLYP8tB80c2u5XrmGTQQ
	 ExIzO9CWHmNXyYtseAOdVBUhfIyK9dxDeRkVDnZaMMa/5fpVHcxMP47FjRy9aOdp02iKB
	 kOmBY933MbFBznz+E/oa9jdXFKb2vAGx9G8xY6QWolAeF1xu8gC96IhY/JlOIUkZCvOg5
	 Zvwhx+2OhbZnywbIvVvBSnWiKLJrD9XYEErSg8oSTDMnRLLo+q8ws9jnuMV8lBgAvFf0B
	 LKObBYv4y9nBwryitqDQyItFNXtkOoDLQX3YKLkuZjVknk9t6Y5MzlpXGmHQ6HJi2Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mqDWJtCw4YsUjVx+nxk6G72UCsHLCrITqo2J97toZ7k=;
	b=XOfm7ZO7BjoV/wdPaDAPnrgERWKv67ICqT75HH5ckHkn5HoURFvsqeaNAHBH6qR02ORD
	 Kbrg0lUssiy2t8hS31flZzraAeN7l/P/7e48QAR3SdwChSaf83rHWxcniwlD+cZBm0hE9
	 sttRDwx2wj1Ld5LadhglFXs/nuOWXyKgxVZsadTRzLde7SgfS/PwD9HwAtq3sS6zLuSrj
	 kOt3hfUS1S+OaH9pnN5w1FzGiKBY5feqL0Ee2KKHiy5Il1wYfASR8kt3pVD6Q27XPvZ7N
	 Ssvb85exZzgH659oKQVWjWo3ETMMEZiZgZXzS50fah5wp8AzdUlFbG9ry/Xgg6QxQqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFpmexQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9179606A31F;
	Tue, 29 Dec 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpFpmexQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BF731F000DA;
	Tue, 29 Dec 2026 16:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563059;
	bh=mqDWJtCw4YsUjVx+nxk6G72UCsHLCrITqo2J97toZ7k=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=EpFpmexQZ4kPPXjwkPY5lCOzl2vauBetbRug3DoEWk6YViD4fNiMPdgW3g/Cq70CW
	 ehhm6Yg7lKOJMkIgc3aJSHlWIPfgG9yAaMl/4ljVLcHM6pVOahnBbVWgyDRniVyIUZ
	 L4YcQS00pUTDwv71snhvxpWkYHhYqYZEfmQ6xMYOy7ikVZJx4Hg3dZUJPSQUrXILE9
	 XCbISeMF6STAeZv7Mrh7jwGILAF/2X8xk/suR1cbUfNohfI7Q9x+/wVr+5X6PZLPcS
	 fdB2Jcag2drMAM3n4Qf/HLUVkWGe2fHTnus+wjgWL7KTCtMXZl33RD0WhE+bSHLei+
	 FCa5kYlScUF0Q==
Message-ID: <sashiko-outbox-291851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/14] nfsd: Ask the LSM before setting or testing a
 byte-range lock
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-6-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-6-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:50:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] nfsd: nfsd4_lock_permission() re-runs open-time checks on
  LOCK
- [Medium] nfsd: nfsd_test_lock() passes F_WRLCK to security_file_lock()
- [Medium] nfsd: nfsd4_lock_permission() uses non-GC nfsd_file_acquire()
--

commit cb345816ec58103c011dbcf728cf442ecbda8e69
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

nfsd: Ask the LSM before setting or testing a byte-range lock

This commit exports security_file_lock() and adds nfsd4_lock_permission() to
invoke the LSM file_lock hook before setting or testing byte-range locks in
nfsd4_lock() and nfsd_test_lock().

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index e4e759ea38792..ff9b4d914e214 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c

[ ... ]

> @@ -9831,6 +9832,34 @@ lookup_or_create_lock_state(struct nfsd4_compound_=
state *cstate,
>  	return status;
>  }
> =20
> +/*
> + * nfsd sets and tests byte-range locks with vfs_lock_file() and
> + * vfs_test_lock(), which leave the LSM out: ask it whether the request
> + * may lock, as fcntl() does, as the subject the request acts as. @nf
> + * may be an nfs4_file's file, opened as another subject; the LSM is then
> + * asked with one of our own, opened with @may, or it would see us use
> + * that subject's file.
> + */
> +static __be32
> +nfsd4_lock_permission(struct svc_rqst *rqstp, struct svc_fh *fhp,
> +		      struct nfsd_file *nf, int may, unsigned int type)
> +{
> +	struct nfsd_file *own =3D NULL;
> +	__be32 status;
> +	int err;
> +
> +	if (!nfsd_file_same_subject(nf)) {
> +		status =3D nfsd_file_acquire(rqstp, fhp, may, &own);
> +		if (status)
> +			return status;
> +		nf =3D own;
> +	}

[Severity: Medium]
Does calling nfsd_file_acquire() here re-run open-time permission checks on
an already-open lock stateid?

nfsd4_lock() calls fh_verify() with zero access flags because the open
stateid authorizes locking.  When a second LSM subject opens the same file,
nfs4_get_vfs_file() keeps the first subject's file in fp->fi_fds[], so LOCK
from that second subject hits nfsd_file_acquire() -> nfsd_permission().

Because NFSD_MAY_OWNER_OVERRIDE only exempts the owner, a non-owner whose
mode was tightened after OPEN (e.g., chmod 0600) fails LOCK with
NFS4ERR_ACCESS solely because another subject opened the file first.  Write
LOCK also fails on post-open immutable/append flags or read-only remounts.

> +	err =3D security_file_lock(nf->nf_file, type);
> +	if (own)
> +		nfsd_file_put(own);
> +	return nfserrno(err);
> +}

[Severity: Medium]
Will every non-overlapping LOCK from a secondary LSM subject miss the file
cache and synchronously open and close the file?

nfsd_file_acquire() passes want_gc =3D false, and secondary subjects have no
retained file in fp->fi_fds[], while nfsd_file_lookup_locked() requires an
exact nf_may and NFSD_FILE_GC match.  Because own is never placed on
nfsd_file_lru, nfsd_file_put(own) immediately drops nf_ref to zero.

Each LOCK RPC then runs dentry_open(), takes the global
nfsd_file_fsnotify_group mark lock, calls fh_getattr(), and closes the file
synchronously via __fput_sync() under lock_stp->st_mutex.  Using
nfsd_file_acquire_gc() would keep own on the LRU for reuse.

[ ... ]

> @@ -10086,6 +10121,12 @@ static __be32 nfsd_test_lock(struct svc_rqst *rq=
stp, struct svc_fh *fhp, struct
>  	err =3D nfsd_file_acquire(rqstp, fhp, NFSD_MAY_READ, &nf);
>  	if (err)
>  		return err;
> +	err =3D nfsd4_lock_permission(rqstp, fhp, nf, NFSD_MAY_READ,
> +				    lock->c.flc_type);
> +	if (err) {
> +		nfsd_file_put(nf);
> +		return err;
> +	}
>  	inode =3D fhp->fh_dentry->d_inode;

[Severity: Medium]
Should nfsd_test_lock() call security_file_lock() with F_WRLCK on an
O_RDONLY file?

For NFS4_WRITE_LT and NFS4_WRITEW_LT, nfsd4_lockt() sets flc_type to
F_WRLCK while nf was acquired with NFSD_MAY_READ.  VFS fcntl(F_GETLK) uses
security_file_fcntl() instead, and fcntl_setlk() only calls
security_file_lock() with F_WRLCK after verifying FMODE_WRITE.

Under BPF LSM (which has no PF_KTHREAD exemption for bpf_lsm_file_lock), a
policy checking F_WRLCK or write access can spuriously reject valid LOCKT
probes with NFS4ERR_ACCESS.  Also, nfsd_test_lock() just acquired nf for
current_cred(), making the subject check in nfsd4_lock_permission() moot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D5
