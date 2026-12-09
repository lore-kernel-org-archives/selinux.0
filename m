Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830051;
	b=opbJeX88h4Fcxn2IMdkMk7Z3sSsHYhNQH8q8ex2TGpZmN3SU5LENJzl6x5V2DOdFZEZp
	 VKs/lxEymEnfBP9fTnG8vGM5t+wzjfrVu8Wq7E56tUTDZnWfOecHc+c6Pi/bFZj1UsPPw
	 wB72c5FbRWcuFchwMwY2rtTtRqeaNcO1pBy3JApQhg6tKLaOHh61hUXPJWLayD25n/PcO
	 lOqzHH3XLol3RfYaXPcr+7vJ949BvOOBc60FRrNqCKrZkLGFuWrwOilpbcmkDE4hFfD8H
	 O0foaCuWuLZIIdCzsUEisUbZOb7MGluJ8lbtA1vjeTeyK3fx4dHp/QHH8AVvwgzT1Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZpjM5X/Hf/Q+kJvkZezNhST3L8E2jI8qlM+dMnVsF8Y=;
	b=jLG6SW1HL5rJb6y8I6KIdE5Li/RPFholeWJSYR9gTUKxazEbGUtF8DGgHrk3XQe8Y6hd
	 1gYPgGArqNej3ZO6AF+FaIU4a3RXeL6Y+dtk9eLucWp2NXiW3xyzlE4RI+PMjppa7XXig
	 8+3u7tVkZ8IZZMfoYjwv3c1bndytsKwOgvU2o+OgRTCxTIjToNgk/4US87UZ/mlu0ilip
	 LbCAMR/JGG5A/yKv9bXsfinQXx+//4EE6Vm7ipqj0Un26z4bm8lJapM6lZRfQz+cPCcwP
	 hlUBd7OPoHQDOYZjJBhDNRQe6IrgVa4ZpweBgXU5gKVZAmy8ABiBqI3OU37Q8ulQvRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7RGw8hy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860B9606A68A;
	Wed,  9 Dec 2026 15:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7RGw8hy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 082E31F00A10;
	Wed,  9 Dec 2026 15:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830051;
	bh=ZpjM5X/Hf/Q+kJvkZezNhST3L8E2jI8qlM+dMnVsF8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H7RGw8hyr4tXfCsqq4HovQoXVazxt7frRqB+05FkK2stxvjExJnLjckNUhvPZWB5z
	 x47XR67VgJFNBnYiK9kLCKNPg+PocJIk2l678eVFIYgt7NED8hLJlDbUNEyuALlexB
	 efPRZJgotkJDxxK9Ahu7DG+VUTkZ2SgFDAonHjwoALQKgrt2iWW/NG3UEmlsuGE607
	 b0uJarJuLZKyVUY0z//8iWGdHXhv/vhhW0W+5wIlDJs2FDJkUw1C89julM5YUZrYRU
	 XmUCIqvitG2SI/HsJtQLvUCV9oWh4ll1Bo61gGQft2vuRm4zRLdzonvQ6nzXmJg6h5
	 zx/Y6LBDcSddg==
Message-ID: <sashiko-outbox-259046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 13/26] apparmor: revalidate inherited files
 before taking exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:27:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] apparmor: closing inherited fds before aa_revalidate_tty()
  can skip no_tty()
--

commit 3eab11eda9ff93c0c620484f45afd86611f42b28
Author: Christian Brauner <brauner@kernel.org>

apparmor: revalidate inherited files before taking exec_update_lock

This commit moves inherited file revalidation out of
apparmor_bprm_committing_creds() into the new bprm_revalidate_files hook so
denied files are closed before exec_update_lock is held, while leaving
controlling terminal revalidation in apparmor_bprm_committing_creds().

> diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
> index eaebc3c60c5af..e3d047f18be26 100644
> --- a/security/apparmor/lsm.c
> +++ b/security/apparmor/lsm.c
> @@ -950,6 +950,26 @@ static int apparmor_setprocattr(const char *name, vo=
id *value,
>  	return -EINVAL;
>  }
> =20
> +/**
> + * apparmor_bprm_revalidate_files - revalidate inherited files on exec
> + * @bprm: binprm for the exec  (NOT NULL)
> + *
> + * Called before exec_update_lock is taken as closing files may block in
> + * the filesystem.
> + */
> +static void apparmor_bprm_revalidate_files(const struct linux_binprm *bp=
rm)
> +{
> +	struct aa_label *label =3D aa_current_raw_label();
> +	struct aa_label *new_label =3D cred_label(bprm->cred);
> +
> +	/* bail out if unconfined or not changing profile */
> +	if ((new_label->proxy =3D=3D label->proxy) ||
> +	    (unconfined(new_label)))
> +		return;
> +
> +	aa_inherit_files(bprm->cred, current->files);
> +}
> +
>  /**
>   * apparmor_bprm_committing_creds - do task cleanup on committing new cr=
eds
>   * @bprm: binprm for the exec  (NOT NULL)
> @@ -964,7 +984,13 @@ static void apparmor_bprm_committing_creds(const str=
uct linux_binprm *bprm)
>  	    (unconfined(new_label)))
>  		return;
> =20
> -	aa_inherit_files(bprm->cred, current->files);
> +	/*
> +	 * A session leader that loses its controlling tty hangs up its
> +	 * foreground process group and so itself. That has to happen after
> +	 * the signal handlers have been reset so the tty isn't revalidated
> +	 * together with the inherited files.
> +	 */
> +	aa_revalidate_tty(bprm->cred);

[Severity: Medium]
Can closing inherited fds in apparmor_bprm_revalidate_files() before
calling aa_revalidate_tty() cause no_tty() to be skipped for an
unauthorized controlling pty slave?

Previously, aa_inherit_files() ran revalidate_tty() before closing denied
fds, keeping the pty slave on tty->tty_files.  With the split, a shared pty
slave struct file (for example after fork()) can be removed from
tty->tty_files between the two hooks while the pty master stays open:

CPU0 (exec)                          CPU1 (sharing task)
apparmor_bprm_revalidate_files()
  aa_inherit_files()
    replace_fd() /* f_ref 2->1 */
                                     close()
                                       tty_release()
                                         tty_del_file() /* list empty */
                                         /* tty->count 2->1 */
apparmor_bprm_committing_creds()
  aa_revalidate_tty()
    if (!list_empty(&tty->tty_files))
      <-- false, skips no_tty()

Because pty_common_install() holds an extra count on the pty slave for the
open master, tty_release() leaves tty->count at 1 and skips
session_clear_tty().  When aa_revalidate_tty() runs, tty->tty_files is
empty, so aa_file_perm() is skipped and current->signal->tty stays set.

If the new profile permits /dev/tty, the confined process can open /dev/tty
to regain read and write access to the denied pty slave, and a session
leader also avoids disassociate_ctty(0).  Deciding whether to drop the
controlling tty before aa_inherit_files() closes fds would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D13
