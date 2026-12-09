Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829745;
	b=iyf4r4SG56ufPRnfXFDp69vFVhqyoqXEDTFPePq1zMywmHVWi/yF583GPhdNiyP8X7iK
	 xAIgpoOD97CHnSynbM/46k8pfTMGbBHFuJ7K/37DDTQFAiz3zPWxl5cS1yfDYSsvDQuCr
	 Q8vm/Qth0gGbW32xSTU4Tai2XqstKPsVUhbNo60tBLrKyMCNJ/ck5weeeCDR+5PgumZGS
	 XDDijqzHsYiSLuTBoF67A/jSi/9ugFuQ8v4AlWRJz08Q5XNTzq+1RvqUXHYl/OJpHRvWX
	 zz8WjP61Xr6mtlNnvxEW1NccrpK4cl/iD2AE6PkerHTCu87hYUkF7zXo91RcOq1Nqpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829745;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wNAbelktbF/qfd60dMUwb7MOrFoPfOe7UYUF1z/8gSY=;
	b=j7D8z0egG1rXd/gbsbr3CHimbNe7zwFtVNXlDBvwHJji1iZ+se62lPBbnQ1EmaiD5Poh
	 EsFBzqR7zjYpDzJHHFxgvkI+6ZPiyUiZcQ7MsH3U0sGBu8uhTkDjafsZIN8kryJpZAMSg
	 mc+X5G4hYPP0nhHNeWXHJ5q/9amcm02wjN88/XOITvM8C6ZSN0PENVLCMcMI5h8PyKsUU
	 H+ay+mQ0zFSXy2r7FikR7JjQNNe6TR6VvSmlY8QxlAgZykv8TRJViW337w9lccLeRLwtc
	 nPgBt1xjr99hJ6M7kPYpgvE6YkHfbHp4RGi/Vj/aEs1vqj3pZtdh3sOTv4iJnwv6UuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hJ/EMhyn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADA48606A31D;
	Wed,  9 Dec 2026 15:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ/EMhyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E481F0092B;
	Wed,  9 Dec 2026 15:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829745;
	bh=wNAbelktbF/qfd60dMUwb7MOrFoPfOe7UYUF1z/8gSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hJ/EMhynR5o5CBfr9rE8xmHQUWBK5DxkM4iF6UD22j1Fc6l4Uj2Yu2uPsNXCHXesD
	 Wx/90zNxYPHdEq33UUpUb0aWU9OOXvT214dtF50U/0npe0OFyLP0g2zvmcXGmaksVX
	 UkOZ5iSnwYlsCd3LmVdOQzkF8WHCTOM9PuC8WI4ZC5YxWzZB41WZNcBdbHhxsxLUDp
	 BcthEAksvjjw55StJBd5P6YtKgMhMg2PvTAadkTt0B8hZ4o5PLvzJVVKdanFGv96h8
	 j8U1zUc+C1PN3MOtsoipXX6zB5lHp8DTQdTuHefswq7geiS0rxadSOFj/DaVqaVJxD
	 dDLK3INo3KOsQ==
Message-ID: <sashiko-outbox-259034@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:22:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] selinux: no_tty_detach() runs after PROCESS__SIGINH signal
  flush
--

commit e968b5b13ac9134836988b0861b69d912665dcc3
Author: Christian Brauner <brauner@kernel.org>

selinux: detach the controlling terminal without exec_update_lock held

This commit splits controlling terminal teardown during SELinux SID
transitions across selinux_bprm_committing_creds() and
selinux_bprm_committed_creds(), calling no_tty_hangup() while
exec_update_lock is held and deferring no_tty_detach() until after it is
dropped.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 77af01716d515..e820695b6684d 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c

[ ... ]

> @@ -2644,6 +2650,10 @@ static void selinux_bprm_committed_creds(const str=
uct linux_binprm *bprm)
>  	read_lock(&tasklist_lock);
>  	__wake_up_parent(current, unrcu_pointer(current->real_parent));
>  	read_unlock(&tasklist_lock);
> +
> +	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
> +	if (bprm->tty_detach)
> +		no_tty_detach();
>  }
> =20
>  /* superblock security operations */

[Severity: High]
Can calling no_tty_detach() at the end of selinux_bprm_committed_creds()
allow an unauthorized controlling tty to deliver signals that survive the
PROCESS__SIGINH flush?

Before this commit, no_tty() cleared tty->ctrl.session and tty->ctrl.pgrp
before selinux_bprm_committed_creds() ran.  Now, when PROCESS__SIGINH is
denied, signals are flushed, reset to SIG_DFL, and unblocked while the
tty is still attached:

CPU0 (execing session leader)     CPU1 (PTY master)
selinux_bprm_committed_creds()
  avc_has_perm(..., PROCESS__SIGINH) -> denied
  flush_sigqueue() / flush_signal_handlers()
  sigemptyset(&current->blocked)
  no_tty_detach()
    ctty_detach()
      tty_lock(tty)  /* may sleep */
                                  ioctl(TIOCSIG)
                                    pty_signal()
                                      tty_get_pgrp(tty->link)
                                      kill_pgrp(pgrp, sig, 1)
                                        <-- SEND_SIG_PRIV bypasses checks
      tty->ctrl.session =3D NULL
      tty->ctrl.pgrp =3D NULL

Because pty_signal() sends the signal with SEND_SIG_PRIV,
check_kill_permission() bypasses DAC and selinux_task_kill() checks via
!si_fromuser(info).  An unprivileged PTY master holder can widen this
window by contending on tty_lock() to terminate or stop the new process.

Calling no_tty_detach() at the start of selinux_bprm_committed_creds()
(after the sid =3D=3D osid check), before the PROCESS__SIGINH flush, would
still run without exec_update_lock held while detaching the tty before
signals are flushed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D17
