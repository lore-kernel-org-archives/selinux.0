Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830231;
	b=LEXI0ydsJxTZUxHIAKyXYxIZsTdWd93mo6dkqPy975l3v+nTiF6Xu3Sl/exqTZYaDaW8
	 j7DzkKvT4mwjWR3woJ795QYNjgpNVYaxe714pEJYSmaGD7B6MbSMq9iKggneBybn8SJb+
	 R1K8RbWFyuEqrh3zUxqhT4vqSS4Tbjprun8+5/fgC7Y44MLsW1O4VGAwXdd+xq1ex1EYN
	 jYG7nKxEKyP1MWdzO1r7Wbg3d7yF/1VEX26WlXss2uDUNET0wibzB0cpM8VcZHNB/y2ec
	 P24rkdlln+ZxQj7DWEL5tum19def+5J72+vDsLgbhY242Wn8iNelLeNjdkg4T8XaMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830231;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cyG+YsovXAtx2jYaZDJQ4BFMTqoqFujWI6x6nh0Ryik=;
	b=aIm57OLRMdI3j2EykTiu2kb34EClFM+idFd3EDXU+MeY3GGOWAvyNBDHNOWSNwSnUzXm
	 p9ic9t95jSoEtnGn2recLm88GQlAMf0OOXYij+z7OoDE4RByc6Wbz36OWHnX1aAjVvUBt
	 2ia5azBsjt1CfRVBmVTZ2LVf8pf+IOxCyNnhE6cW1xXoPA39dM27WyX9sMdL7OY7m2bJ9
	 UxG156jgT3WFZiyhbJods67jn0K55LKPCUtz+0KqCnh9xnwt0qTnEZYYv3oZssk4TvdTt
	 5cuh8/lxcnzkb6PQ70VcZClMq66zEFhTa1yMeCy+OZ8NjGzRdwDz4SZuVaFMqwIjXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qwbs4IMH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EA2606A334;
	Wed,  9 Dec 2026 15:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qwbs4IMH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35DD71F0092B;
	Wed,  9 Dec 2026 15:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830230;
	bh=cyG+YsovXAtx2jYaZDJQ4BFMTqoqFujWI6x6nh0Ryik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qwbs4IMHJlw4yinO0OEIgqnctdkiR0h8mX6mZcV3Rn6wS5nomKhB6aX+Sxlos9kdC
	 IZLan3AuyJTj2fk/Ft8jEmSgTbzecf/UfQb5lYdp1kN/z/S0KJ+2MZwLCLro1PRC+t
	 cEM2MTiIy4y2B34k3RaVMSjyhWiuitTMuRz4FYRh800yDoU5/bYQtUGwXHPnt4/kjr
	 S7N9uqvdvxK6qJwWm5ouoIJSW/M1JC8pawtJ9K3h3mBXaIFsOsC7A6QalTyTlrWXmb
	 fgE4Lwj46eAaJP8MGdg07DmKC9MqXVPgNXxK0oRo03ziRGtfdauQr268nC2JQonFba
	 sNx1ESdIZhnzQ==
Message-ID: <sashiko-outbox-259049@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 14/26] exec: drop exec_update_lock after the
 credentials are committed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:30:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] exec: unmarked data race on mm->task_size with pagemap_read()
- [Low] exec: unmarked x86 mm->context.flags write races with
  get_gate_vma()
--

commit e200d4bfc9db35c029c87343011321bf85f34e13
Author: Christian Brauner <brauner@kernel.org>

exec: drop exec_update_lock after the credentials are committed

This commit moves the up_write() of exec_update_lock from setup_new_exec()
to begin_new_exec(), right after perf_event_exit_task() runs and the new
credentials are committed.  It also updates the error-path unlocking and
related comments.

> diff --git a/fs/exec.c b/fs/exec.c
> index 767ba093f6493..4c8cc99f90970 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c

[ ... ]

> @@ -1340,6 +1342,10 @@ int begin_new_exec(struct linux_binprm * bprm)
>  	 */
>  	if (task_exec_state_get_dumpable(me) !=3D TASK_DUMPABLE_OWNER)
>  		perf_event_exit_task(me);
> +
> +	/* The mm, exec state and creds are switched. Let readers back in. */
> +	up_write(&me->signal->exec_update_lock);

[Severity: Low]
Can dropping exec_update_lock before SET_PERSONALITY2() introduce an
unmarked data race on x86-64 mm->context.flags?

Once exec_update_lock is released, a remote procfs reader can acquire
the new mm via mm_access() and call get_gate_vma() before
load_elf_binary() sets the personality:

CPU0                              CPU1
begin_new_exec()
  up_write(&exec_update_lock)
                                  proc_maps_open() -> mm_access()
load_elf_binary()
  SET_PERSONALITY2()
    set_personality_64bit()
      __set_bit(..., &mm->context.flags)
                                  ... -> get_gate_vma(mm)
                                    test_bit(..., &mm->context.flags)
                                      <-- data race

set_personality_64bit() and __set_personality_ia32() modify
mm->context.flags with non-atomic __set_bit(), and
__set_personality_x32() writes mm->context.flags =3D 0 directly, while
get_gate_vma() reads it with test_bit().  Under CONFIG_KCSAN_STRICT=3Dy
this produces a KCSAN data-race report.

Switching those writes to set_bit() and WRITE_ONCE() (or dropping the
redundant zero assignment in __set_personality_x32()) would avoid the
race.

[ ... ]

> @@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
>  	 * some architectures like powerpc
>  	 */
>  	me->mm->task_size =3D TASK_SIZE;
> -	up_write(&me->signal->exec_update_lock);
>  	mutex_unlock(&me->signal->cred_guard_mutex);

[Severity: Low]
Does leaving me->mm->task_size =3D TASK_SIZE outside exec_update_lock
introduce an unmarked data race with pagemap_read()?

mm_alloc() zero-initializes mm->task_size, so after begin_new_exec()
drops exec_update_lock a concurrent /proc/<pid>/pagemap reader can enter
pagemap_read() while setup_new_exec() updates mm->task_size from 0 to
TASK_SIZE:

CPU0                              CPU1
begin_new_exec()
  up_write(&exec_update_lock)
                                  pagemap_open() -> mm_access()
                                  pagemap_read()
                                    end_vaddr =3D mm->task_size;
setup_new_exec()
  me->mm->task_size =3D TASK_SIZE;
                                    if (end < mm->task_size)
                                      <-- data race

pagemap_read() performs three separate unlocked plain loads of
mm->task_size without READ_ONCE(), so it can observe mixed values across
loads and trigger a KCSAN data-race report under default CONFIG_KCSAN=3Dy.

Using WRITE_ONCE(me->mm->task_size, TASK_SIZE) here and reading
mm->task_size once with READ_ONCE() into a local variable in
pagemap_read() would prevent the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D14
