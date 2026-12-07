Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686608;
	b=NYGwa+loJjftYy+W4/UeXPl0YGEZNtSyeBkR8M6Ik/tSx9pnYaXh8Sfm7Tq8VNMoprbL
	 xSwi4eHYIIcw5H2yIHFt/dsdGaPM09jNPFr+swS2qrQXs45UgdLoKNEpvkhAgHQlZckqd
	 GyTBCIc6+2szQhT00wugaRYqERGX0nBc7HuNNQIT78caBbOmx65nYVhBsXOmzCtHhI8Ga
	 Z+wTXvekQoNEfmWQcure/TzEEnesGgmTHUrFnZLvNle/5GWgSbrjCh6lkuPAqGkAOhle+
	 WnYfCNrty87G/Tj7OpiqvcJWf+VaP//PTPQyEbt1MDHrsxFkkv4rWiLNbUTN/CZFneg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686608;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=RItvus+68zhmMKNnMDiiygTJ4VdB0UeSS8p7qGw71lk=;
	b=G76G1YWBiuS/LjWqeqv6kOdMcGPYpepTYk/H9bo6TEZ74xUX6AE3mBv0xpsS8YHKDBA6
	 FYjUxwjFpPVvdlAQLDGA69wXBDfvN4Kfoe6FLBLiWITc2kGhPX4oxnu6sArULQ0MajVHa
	 mBClWDHiOa0Ba8NhSK7gFcPUqUtQHk+4ScyodNZpYZnvqbjhtKfYMMSnzxhqnINuncrqc
	 i4sD0Jd8s/RQpe9L27w9j8x8lCkNdkjlxZXqvu4vEL1bLMcD0ic5w2kk3Ot4xQwBmip4u
	 Z5kQ8DQ8SjqSxPg4Nq/iB2Ba/GUeBrIJIYMcFPRIeXPdRzbcXG4Jm/qDEx5VRD+vmuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENf+mpU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87CE606A335;
	Mon,  7 Dec 2026 23:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HENf+mpU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FAF31F00936;
	Mon,  7 Dec 2026 23:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686607;
	bh=RItvus+68zhmMKNnMDiiygTJ4VdB0UeSS8p7qGw71lk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HENf+mpUsAuDB7INjenQLcGI1bWUWrybDcXaS0TqiTYq7pQsZcWIcWBCd3+mlQRBr
	 tr2MufWADKStm5jGkbiTG51l2klNpjJCgVVxAKCOlRRSZ7gQpOVgJVL0ICqL4cb9Ea
	 H2kQm9+5mFZ8eg/p/pT0YPRRQ7AvrK1hQe5u1Y/foC1GTL03BQMMeaf8A/BT7rfF3C
	 r22ExptI+7OmR/Gh2EY9s60WvHe7FMefC/6WAdyFvgLzl5/vQJ2q5nEDnjSif6GFS8
	 xrsm5DfUrRLGI2uxXak2vWSmYsZ0pnMkTWR0rmLqWgFCYohEFUiUXQFFCAo7DDOj22
	 aAGbw8e8iJdsQ==
Message-ID: <sashiko-outbox-255397@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 12/21] selinux: revalidate inherited files before
 taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-12-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-12-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:36:46 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selinux: no_tty() runs before flush_signal_handlers() on exec
--

commit 0bb3d3afc2ce9f3bf0eaca18ffdbb6f470a99f18
Author: Christian Brauner <brauner@kernel.org>

selinux: revalidate inherited files before taking exec_update_lock

This commit moves flush_unauthorized_files() out of
selinux_bprm_committing_creds() into the new selinux_bprm_revalidate_files()
hook so inherited files are revalidated before exec_update_lock is taken.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index ebad9760038b8..9e12bf079a829 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2531,6 +2531,20 @@ static inline void flush_unauthorized_files(const =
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
> @@ -2544,9 +2558,6 @@ static void selinux_bprm_committing_creds(const str=
uct linux_binprm *bprm)
>  	if (new_crsec->sid =3D=3D new_crsec->osid)
>  		return;
> =20
> -	/* Close files for which the new task SID is not authorized. */
> -	flush_unauthorized_files(bprm->cred, current->files);
> -
>  	/* Always clear parent death signal on SID transitions. */
>  	current->pdeath_signal =3D 0;

[Severity: Medium]
Does moving flush_unauthorized_files() here cause no_tty() to run before
flush_signal_handlers() and break SIGHUP delivery on controlling-tty
revocation?

In begin_new_exec(), security_bprm_revalidate_files() runs before
exec_mmap() and flush_signal_handlers(me, 0).  Previously, no_tty() ran
from selinux_bprm_committing_creds() after caught signal handlers had
been reset to SIG_DFL.

When a session leader in the foreground process group has a custom
SIGHUP handler and transitions to a domain denied tty access and
PROCESS__SIGINH, no_tty() -> disassociate_ctty(0) -> kill_pgrp() sends
SIGHUP while the custom handler is still active.

complete_signal() then sees sig_fatal() as false and queues SIGHUP
without setting SIGNAL_GROUP_EXIT or SIGKILL.

Since flush_signal_handlers() does not promote queued signals,
selinux_bprm_committed_creds() sees !fatal_signal_pending(current) and
flushes shared_pending, silently dropping SIGHUP so the new program
survives instead of terminating.

Additionally, when SIGHUP is already SIG_DFL, no_tty() now sets
fatal_signal_pending(current) before exec_mmap(), allowing a contended
down_write_killable(&tsk->signal->exec_update_lock) to fail with -EINTR
and abort begin_new_exec() before commit_creds().

Since no_tty() does not close files or call filesystem ->flush()
methods, keeping controlling-tty revocation in
selinux_bprm_committing_creds() would avoid both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D12
