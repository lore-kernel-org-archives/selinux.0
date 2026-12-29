Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563023;
	b=U49u+5MQ/EMK3vPSRyxfFtRMK9nzuE0MYso58ntOY6p3R54cdDXactA/H9C1MQ7t6sOi
	 jfmqbzu8X8f+sAfZLNY65PXtuEUlsbC05vUYrrze74QAUv2jGDvpwpL7AjunqiaqzMwvy
	 2q+g2xSgMUpwIpICKuRBz/nFJdcx46Oc4Roxy8IjxqoEYyKPX8/Z7NYTuPkY/WxVwSZT8
	 H/GiQpYY9to2aZ1Z5Levp9GoTAZJxgN/AhPaD7RzTNKCGx4vveAeAvUVYrVcJPuc03GSX
	 RAH2nBEC4AhpVRo7YqOubsaJaZoM/78LA4TMq4t/p7cKudFIbTicSi7v08jjB55Zsag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563023;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u1WTWluL/SICoh9NuoJaev8xMZUAh7cC94rwJXKyLGE=;
	b=A0ErcpCM1kMv8duE1b1JIhcBJa29gFPwKRf/IUt0I7WqX0d3rw9V3UoX9CbNoo6dC28A
	 ghrGTHH7ehlJSMilne1/L7LgKBzsJ+VpRsWFTH2jyJLgLG49Q5OgVOAoXBqaWck7L/Yrw
	 kH9sus4BFnyRMjlIx9ZItLKmwWeeXxSIjHb0zK4bYo+/MCzfI1cOugR2StDFr8hPsCZHH
	 utUeih/zOGW64k27wDrM2tELd0q7Vgv04ZVN2q/tT2O6K6z6pbYMBVADGJGMrPs6DXlvl
	 trgqbL+PEc4l5/2WZYjbEbCH92wGBrfPeX1mtDGyGvT/boJvzNlsFm42N8gH7mObYWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtFm8Ysz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111EB606A31F;
	Tue, 29 Dec 2026 16:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WtFm8Ysz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 670671F000DA;
	Tue, 29 Dec 2026 16:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563022;
	bh=u1WTWluL/SICoh9NuoJaev8xMZUAh7cC94rwJXKyLGE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=WtFm8YszhammR0D9qWR6jRtKXyINxxJOybhFiLDBcN/S4zav1hmjF3APuVQ3LLARL
	 M6nn5D9ImZf++tQCCu2iukv3kpicabdl5xKb9MIk8UdzqpKYDCLYWD7M/Tb5v3tIyE
	 P07rWuYqudEeJkQM9J3WwQ2YlQEIKFS9FHdNlBL51a+d+KX9dqwNURh5tNGln/9N+D
	 3zf+nObcbQRe+s6wLXqrcs6I9ByKVq1rXpFEuqSE+I2ZwBP4vCAEC0bxWV6UZ7KeVU
	 X202ZaguqC7Qr53+l/DioHdlI3mijwqTrFBUhnuvHhH9jIwv2b+4LGT5aCRVLqZzwm
	 r3iWW2SQ04i1Q==
Message-ID: <sashiko-outbox-291850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 04/14] nfsd: Don't hand a request a file opened as
 another LSM subject
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261229163222.2650404-5-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
 <20261229163222.2650404-5-ronniesahlberg@gmail.com>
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
Date: Tue, 29 Dec 2026 16:50:22 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] nfsd: nfs4_check_file() loses FMODE_NOCMTIME for write
  delegations
- [Medium] nfsd: nfs4_check_file() ignores same-subject fi_fds[O_RDWR]
  entry
- [Medium] nfsd: cached opens bypass SELinux file open check after
  policy reload
- [Low] nfsd: nfs4_upgrade_open() ignores already-opened open->op_filp
- [Low] nfsd: unconditional LSM subject check overhead when labels
  unused
- [Low] nfsd: redundant fp->fi_lock spinlock round-trip in
  nfs4_upgrade_open()
--

commit 3e2803c24704faa506515f371798da5f70ab754d
Author: Ronnie Sahlberg <ronniesahlberg@gmail.com>

nfsd: Don't hand a request a file opened as another LSM subject

This commit adds nfsd_file_same_subject() to compare the LSM subject of an
open nfsd_file against current_cred().  It uses this in nfs4_check_file() to
fall back to nfsd_file_acquire() when the shared nfs4_file belongs to anoth=
er
subject, and in nfs4_get_vfs_file() and nfs4_upgrade_open() to reopen the
file so the LSM checks open permission for the requesting subject.

> diff --git a/fs/nfsd/filecache.c b/fs/nfsd/filecache.c
> index 3b974fe116975..96f5b65279042 100644
> --- a/fs/nfsd/filecache.c
> +++ b/fs/nfsd/filecache.c
> @@ -96,18 +96,41 @@ static struct delayed_work		nfsd_filecache_laundrette;
>  static struct rhltable			nfsd_file_rhltable
>  						____cacheline_aligned_in_smp;
> =20
> +/*
> + * A file opened as one LSM subject is not shared with another: the LSM
> + * would see the second subject use the first one's file (for SELinux, a
> + * fd use check between the two). nfsd acts as the subject a client
> + * asserts with RPCSEC_GSSv3.
> + */
>  static bool
> -nfsd_match_cred(const struct cred *c1, const struct cred *c2)
> +nfsd_match_subject(const struct cred *c1, const struct cred *c2)
>  {
>  	struct lsm_prop p1 =3D { }, p2 =3D { };
> -	int i;
> =20
> -	/* The LSM would see one subject use a file another opened */
>  	security_cred_getlsmprop(c1, &p1);
>  	security_cred_getlsmprop(c2, &p2);
> -	if (memcmp(&p1, &p2, sizeof(p1)))
> -		return false;
> +	return !memcmp(&p1, &p2, sizeof(p1));
> +}
> +
> +/**
> + * nfsd_file_same_subject - may the current request use an open file
> + * @nf: the file
> + *
> + * Return: true if @nf was opened as the LSM subject the current request
> + * acts as, so it may use @nf as its own.
> + */
> +bool nfsd_file_same_subject(const struct nfsd_file *nf)
> +{
> +	return nfsd_match_subject(nf->nf_cred, current_cred());
> +}

[Severity: Low]
Should nfsd_file_same_subject() short-circuit when !nfsd_labels_in_use()?

This is called on every NFSv4 stateid I/O RPC in nfs4_check_file() and while
holding fp->fi_lock in nfs4_get_vfs_file() and nfs4_upgrade_open().  Without
a fast path, servers with SELinux or Smack enabled pay for two
security_cred_getlsmprop() hooks, nf->nf_cred dereferences, and a memcmp()
even when RPCSEC_GSSv3 labels have never been used.

[ ... ]

> diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
> index 2c81d02006551..e4e759ea38792 100644
> --- a/fs/nfsd/nfs4state.c
> +++ b/fs/nfsd/nfs4state.c
> @@ -7024,7 +7024,8 @@ static __be32 nfs4_get_vfs_file(struct svc_rqst *rq=
stp, struct nfs4_file *fp,
>  	set_deny(open->op_share_deny, stp);
>  	fp->fi_share_deny |=3D (open->op_share_deny & NFS4_SHARE_DENY_BOTH);
> =20
> -	if (!fp->fi_fds[oflag]) {
> +	/* Another LSM subject's open does not show that this one may open it */
> +	if (!fp->fi_fds[oflag] || !nfsd_file_same_subject(fp->fi_fds[oflag])) {
>  		spin_unlock(&fp->fi_lock);
> =20
>  		status =3D nfsd_file_acquire_opened(rqstp, cur_fh, access,

[Severity: Medium]
Can cached opens bypass the SELinux file open check after a policy reload?

When fp->fi_fds[oflag] already belongs to the requesting LSM subject,
nfs4_get_vfs_file() (and nfs4_upgrade_open()) skips acquiring a new file so
security_file_open() never runs; even when nfsd_file_do_acquire() is called,
a matching entry in nfsd_file_rhltable is reused without re-checking
security_file_open().  If an SELinux policy reload revokes file open
permission while retaining read or write, new OPEN requests from that subje=
ct
continue to succeed while the prior open or filecache entry stays alive.

For owner-matched CLAIM_DELEGATE_CUR and CLAIM_DELEG_CUR_FH opens sent in
response to a policy-change delegation recall, NFSD_MAY_OWNER_OVERRIDE in
nfsd_permission() also skips inode_permission(), allowing an open stateid to
be granted even when read and write were revoked as well.

> @@ -7064,12 +7065,29 @@ nfs4_upgrade_open(struct svc_rqst *rqstp, struct =
nfs4_file *fp,
>  		struct svc_fh *cur_fh, struct nfs4_ol_stateid *stp,
>  		struct nfsd4_open *open)
>  {
> -	__be32 status;
> +	int oflag =3D nfs4_access_to_omode(open->op_share_access);
>  	unsigned char old_deny_bmap =3D stp->st_deny_bmap;
> +	struct nfsd_file *nf =3D NULL;
> +	bool same_subject;
> +	__be32 status;
> =20
>  	if (!test_access(open->op_share_access, stp))
>  		return nfs4_get_vfs_file(rqstp, fp, cur_fh, stp, open, false);
> =20
> +	/* Another LSM subject's open does not show that this one may open it */
> +	spin_lock(&fp->fi_lock);
> +	same_subject =3D !fp->fi_fds[oflag] ||
> +		       nfsd_file_same_subject(fp->fi_fds[oflag]);
> +	spin_unlock(&fp->fi_lock);
> +	if (!same_subject) {
> +		status =3D nfsd_file_acquire(rqstp, cur_fh,
> +				nfs4_access_to_access(open->op_share_access),
> +				&nf);
> +		if (status !=3D nfs_ok)
> +			return status;
> +		nfsd_file_put(nf);
> +	}

[Severity: Low]
Should this call nfsd_file_acquire_opened() with open->op_filp, like
nfs4_get_vfs_file() does?

For OPEN4_CREATE with NFS4_CREATE_UNCHECKED on an existing file,
do_lookup_open() already opens open->op_filp under current_cred() with the
requested flags.  Calling nfsd_file_acquire() ignores open->op_filp, doing a
redundant dentry_open() and fput(), and can fail with nfserr_stale if the
file is concurrently unlinked on a re-exported NFS filesystem.

> +
>  	/* test and set deny mode */
>  	spin_lock(&fp->fi_lock);

[Severity: Low]
Can the subject check be folded into this fp->fi_lock critical section?

Right now nfs4_upgrade_open() unlocks and immediately relocks fp->fi_lock on
every same-subject upgrade, doubling acquisitions on a spinlock contended w=
ith
every READ and WRITE on the file.  Dropping and reacquiring fp->fi_lock only
in the !same_subject branch, as nfs4_get_vfs_file() does, avoids the extra
round-trip and eliminates the same_subject local variable.

[ ... ]

> @@ -8784,6 +8802,11 @@ nfs4_check_file(struct svc_rqst *rqstp, struct svc=
_fh *fhp, struct nfs4_stid *s,
>  	__be32 status;
> =20
>  	nf =3D nfs4_find_file(s, flags);
> +	if (nf && !nfsd_file_same_subject(nf)) {
> +		/* Opened by another LSM subject: use one of our own from the file cac=
he */
> +		nfsd_file_put(nf);
> +		nf =3D NULL;
> +	}
>  	if (nf) {
>  		status =3D nfsd_permission(&rqstp->rq_cred,
>  					 fhp->fh_export, fhp->fh_dentry,

[Severity: Medium]
Does falling back to nfsd_file_acquire() here lose FMODE_NOCMTIME for write
delegations with delegated timestamps?

nfs4_open_delegation() sets FMODE_NOCMTIME only on
fp->fi_deleg_file->nf_file->f_mode, which aliases fp->fi_fds[].  When a WRI=
TE
arrives from another LSM subject on a client holding
OPEN_DELEGATE_WRITE_ATTRS_DELEG, nfs4_check_file() discards that file and
opens a fresh struct file without FMODE_NOCMTIME, so file_update_time_flags=
()
updates server inode mtime, ctime, and i_version prematurely during the
write.

[Severity: Medium]
Can nfs4_check_file() miss a same-subject fp->fi_fds[O_RDWR] entry and force
an open/close on every I/O RPC even for the first opener?

find_readable_file_locked() always returns fp->fi_fds[O_RDONLY] if non-NULL
before checking fp->fi_fds[O_RDWR] (and find_writeable_file_locked() does t=
he
same for O_WRONLY).  If subject A opens a file O_RDWR and subject B opens it
O_RDONLY, nfs4_find_file() hands subject B's O_RDONLY file to subject A's
READs; nfs4_check_file() rejects it, and nfsd_file_acquire() cannot reuse
subject A's open O_RDWR nfsd_file because nfsd_file_lookup_locked() requires
exact nf->nf_may =3D=3D need equality.  Checking nfsd_file_same_subject() i=
nside
find_readable_file_locked() and find_writeable_file_locked() before giving =
up
on O_RDWR would let subject A keep using its own file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com?part=3D4
