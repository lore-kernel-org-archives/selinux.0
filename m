Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829891;
	b=XsDp8vgQpgc3IuuHn1OmLPQOtg/2LGoMI+irWUuBvcqaa2h4TIWtW9eUHHe2fimPvfAr
	 6kg7QT9c0/1A2v6awjTp08ZPbUsR66DjkBv4AId/Gut+RMfAcuyW7JPV1wwRfhVP81Qpf
	 5+ODWZw6YtGm6o5n1y1jmiBSN4s2OW4vnjvSFeG0hHtLECGvVnRPscZxlBc0R617XXKgv
	 svyRQkB9Bn3unEqHgmC8SPOXKVQHxbdhmbNwVeSyDbUrus+GScqZAYT1ykMxC2wZnF1MD
	 65D0E1sOPZUohiRT3tjDD2fNDBdPPT71pZ1UM+Gra+cGtZ0HP1RTQcT9lcQkAps0atQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829891;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7GVLvuR1MdpEGJdYCCRHEZKIA2QOL5cwh4EvGM6CIug=;
	b=FAglL2ThMNWWkGGzwRPJycGt6d8LqyfRe3z/p/uqCeZK+C7xmpoUB5GnCBFAETxWcMVG
	 bcJj0AG3rkSAPskAJcbpbY2/7VvklSAdzGQDDOeqaGC+QKJ9yqfZnhRMGTA9nvqQGvdM7
	 h8MtgxSlz7QPWK8YLIrlAdY9p9i7ZgXDMEZN9ig1A7voYpkZcSahST/l1LqSl/Me9I8qE
	 feznLq7+4rb6fonU3nv0/kyk7b3tkSzwqB7bfnfVufU8FvGV2b+Rgddh1s2+r9f/KziIQ
	 h3kMX4QOeh9gsnTG+lKX1YlgY4blPdC+PGKdU2Ab3kG+Cdcrq7YvbTFLAVPQiKnU3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyBgWTrX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92EF606A692;
	Wed,  9 Dec 2026 15:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyBgWTrX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D34921F0092B;
	Wed,  9 Dec 2026 15:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829891;
	bh=7GVLvuR1MdpEGJdYCCRHEZKIA2QOL5cwh4EvGM6CIug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DyBgWTrXugZ4zrMtrXxu2cDKsVppL8e0g3xWnJJ0T9NBpFiXjoq9FlddyVbhdrmr8
	 wbjS2VNQvdBXgsnwHFh5CVcI3ei41v5/3leye8/TF++VH5ClzhtuREj45EUrfjdAFc
	 JPCgC7dqFwb1A5P6AL3HnZ0lOAapjRpjRfu89lCIdupTaweHByG63W1zcSHEROx94/
	 1L1HBLwlvQe8A7H0ts29NEEirCjyNv5xU4xikEHmPogcbUbuKKmxwFNiGQeYnj/XGE
	 DG1UM+4SvJ4zIoaDUQ0G5u5ZRW84qYSysxLfW7v/H2J2T/jwHm49O0piIPH2y/PW6s
	 nmO3TwhelNFXA==
Message-ID: <sashiko-outbox-259038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:24:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] selinux: closing PTY fds before flush_unauthorized_tty()
  bypasses tty check
--

commit 3b99026933a32d249318b3593ebafa4107c2325d
Author: Christian Brauner <brauner@kernel.org>

selinux: revalidate inherited files before taking exec_update_lock

This commit splits controlling-tty revalidation out of
flush_unauthorized_files() and moves inherited file revalidation into the
new bprm_revalidate_files hook so files are closed before exec_update_lock
is acquired.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index ebad9760038b8..5c964602b110f 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c

[ ... ]

> @@ -2531,6 +2537,20 @@ static inline void flush_unauthorized_files(const =
struct cred *cred,
>  		fput(devnull);
>  }
> =20
> +/*
> + * Close files for which the new task SID is not authorized. Called befo=
re
> + * exec_update_lock is taken as closing files may block in the filesyste=
m.
> + */
> +static void selinux_bprm_revalidate_files(const struct linux_binprm *bpr=
m)
> +{
> +	const struct cred_security_struct *new_crsec =3D selinux_cred(bprm->cre=
d);
> +
> +	if (new_crsec->sid =3D=3D new_crsec->osid)
> +		return;
> +
> +	flush_unauthorized_files(bprm->cred, current->files);
> +}
> +
>  /*
>   * Prepare a process for imminent new credential changes due to exec
>   */
> @@ -2544,8 +2564,13 @@ static void selinux_bprm_committing_creds(const st=
ruct linux_binprm *bprm)
>  	if (new_crsec->sid =3D=3D new_crsec->osid)
>  		return;
> =20
> -	/* Close files for which the new task SID is not authorized. */
> -	flush_unauthorized_files(bprm->cred, current->files);
> +	/*
> +	 * A session leader that loses its controlling tty hangs up its
> +	 * foreground process group and so itself. That has to happen after
> +	 * the signal handlers have been reset so the tty isn't revalidated
> +	 * together with the inherited files.
> +	 */
> +	flush_unauthorized_tty(bprm->cred);
> =20
>  	/* Always clear parent death signal on SID transitions. */
>  	current->pdeath_signal =3D 0;

[Severity: High]
Can closing inherited files before flush_unauthorized_tty() let a concurrent
close bypass SELinux controlling-tty revocation?

Previously, flush_unauthorized_files() checked tty->tty_files before
replacing current's fds, so an inherited fd to /dev/pts/N pinned that file
on tty->tty_files during the check.

Now, when a parent still shares the slave struct file (as after forkpty()
and fork()), replace_fd() -> filp_close() -> fput_close() drops the child's
reference without deferring __fput() onto current->task_works, so the parent
can close the last slave reference before selinux_bprm_committing_creds():

CPU0 (child)                       CPU1 (parent)
begin_new_exec()
  selinux_bprm_revalidate_files()
    flush_unauthorized_files()
      replace_fd() -> fput_close()
                                   close(slave_fd)
                                     __fput() -> tty_release()
                                       tty_del_file(filp)
                                       (tty->tty_files now empty;
                                        tty->count stays 1 for master)
  ...
  selinux_bprm_committing_creds()
    flush_unauthorized_tty()
      list_empty(&tty->tty_files)  <-- drop_tty stays 0, no_tty() skipped

Because the open pty master keeps the slave's tty->count at 1 (from
pty_common_install()), tty_release() skips session_clear_tty().  That leaves
current->signal->tty pointing to the unauthorized pty slave and skips
foreground process group hangup for session leaders.

The confined domain can then call open(/dev/tty, O_RDWR) to regain a
read/write descriptor to the unauthorized pty, since selinux_file_open()
only checks the /dev/tty inode label.

Similarly, if another task holds /dev/tty open on that tty and removing the
child's /dev/pts/N entry leaves /dev/tty at the head of tty->tty_files,
flush_unauthorized_tty() checks the /dev/tty inode label instead of
/dev/pts/N.

Checking tty->tty_files authorization before closing inherited files in
selinux_bprm_revalidate_files() and recording whether to call no_tty() later
in selinux_bprm_committing_creds() would preserve the pre-patch invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D12
