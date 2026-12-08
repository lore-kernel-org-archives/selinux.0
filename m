Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796688944;
	b=sDD6Y97k1xwGfk0nddwAaIY4jdERwyhnpS/fHgqu7p3n3IMevEwfJWLnUt427ZHQrX+L
	 9vj8cS+cXFQ63SiAdh6qFnWfslWTV3vbY+iXL+c6EmE+HLUvlz88pQ/dhrqM1PDIAnzYd
	 QzeeMBZ84y6NEyuMrjrc1dNFP5OlInAisG0mzA4awThoAueT5vOs827yy3FnytcAuDTaW
	 RxGXG1YYliyNBOz7gNKXsEKJLkMcIFZIp72cZXQOv6RAE1EtGv6P6gLi8iiBfBrnS1jvE
	 nfGXFOXNYYYOYIhx2g7rEjG9h3CUjMBQ8tPqqrcrLC5fE+8PpGx/75q2d2BMSpWICuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uZ/J6K3yb/FsX3BHqQ7SOTZuvFv9Qg3S1wXkiOytCRw=;
	b=udGjikb2sZP/dpH6XfvVGAwFfPQBkWuzW4paxDh1aG0H5a5OmhSfTLizsIEyvqayWaex
	 3mVrBW4ArxSmgqvVVznQ6wepbMSkYwvnEMvi2zTHFL66IYzdq6aSOQ1pXExrQQO++fSx3
	 TwSUdTioyAJ0FjbcG/7ZPpPqwifDD2zwS6HjGyZL2kaXdC0CBAMD2I26MvO5NvkxO9H1+
	 GKgAOECldoWLMyfXA9kRDMSuQVpylVg0S3TblXx8U8ik3zgMWnjAlEU/IABylYzsi4aBi
	 OovOXemYFB8svasPjoZJCcid8nD/VKTSQVGFgeP6yC282HDAisHeOoF/AaPk2D3YQPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA81uN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42132606A31D;
	Tue,  8 Dec 2026 00:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdA81uN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9064D1F00936;
	Tue,  8 Dec 2026 00:15:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796688944;
	bh=uZ/J6K3yb/FsX3BHqQ7SOTZuvFv9Qg3S1wXkiOytCRw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DdA81uN8RjXOK+TkL1Z9U8rIwHPRUWubwamePuUCThNKIGVmWPfB70M+FjA3uzbFU
	 oTUN58Kv60a0YR8c6EzpHUo63CSigueBELaoHDx7PCjtNvjrLqsjByJFA0IojgU94T
	 9EfCQYF58lQIACvL+M65GACqJ2Qv5jkmfViBOZiaVQdsteztBdZ3OVlPjK6xYuBpte
	 eq7hva9pM2kmKW8aUfyjPONuDSelfaVRtdvRfeiEI/6nS+Xk+13bE+/2ntWkTjDQDQ
	 Dm7lTCNfKcPdT1cZik0dz8FSHCK+luqWgRi5k4eTjdPkbn4/5R3RBfxnqyqLZlYE/R
	 aAtw8111jZ0Kg==
Message-ID: <sashiko-outbox-255448@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 14/21] exec: drop exec_update_lock after the
 credentials are committed
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:15:43 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] exec: early exec_update_lock drop races x86 mm->context.flags
- [Medium] exec: drop exec_update_lock before setup_new_exec() sets
  mm->task_size
--

commit 732b9813591598624797c50625b3714220f0d40d
Author: Christian Brauner <brauner@kernel.org>

exec: drop exec_update_lock after the credentials are committed

This commit moves up_write(&me->signal->exec_update_lock) from
setup_new_exec() up into begin_new_exec(), right after
perf_event_exit_task(), and updates related comments.

> diff --git a/fs/exec.c b/fs/exec.c
> index 29c81c39bc3eb..e039313cefee9 100644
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
> +
>  	/*
>  	 * cred_guard_mutex must be held at least to this point to prevent
>  	 * ptrace_attach() from altering our determination of the task's

[Severity: Medium]
Can dropping exec_update_lock here race with x86 personality setup on
mm->context.flags?

mm_alloc() zeroes the new mm_struct, leaving mm->context.flags at 0.
On x86-64, load_elf_binary() calls SET_PERSONALITY2() after
begin_new_exec() returns, where set_personality_64bit() updates
mm->context.flags using non-atomic __set_bit() without locking.

CPU0 (execve)                    CPU1 (/proc/pid/maps)
begin_new_exec()
  exec_mmap() /* flags =3D=3D 0 */
  up_write(&exec_update_lock)
                                 proc_maps_open() -> mm_access()
                                 m_start() -> get_gate_vma(mm)
                                   test_bit(MM_CONTEXT_HAS_VSYSCALL,
                                            &mm->context.flags)
                                     <-- data race, returns NULL
load_elf_binary()
  SET_PERSONALITY2()
    set_personality_64bit()
      __set_bit(..., &mm->context.flags)

Once exec_update_lock is released, a concurrent /proc/pid/maps reader
can acquire the new mm via mm_access() and race with
set_personality_64bit() in get_gate_vma().  The reader can see
MM_CONTEXT_HAS_VSYSCALL as 0 and transiently omit the [vsyscall] VMA.

[ ... ]

> @@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
>  	 * some architectures like powerpc
>  	 */
>  	me->mm->task_size =3D TASK_SIZE;
> -	up_write(&me->signal->exec_update_lock);
>  	mutex_unlock(&me->signal->cred_guard_mutex);

[Severity: Medium]
Does moving the unlock out of setup_new_exec() expose mm->task_size as 0
to concurrent readers?

mm_alloc() zero-initializes mm->task_size, and nothing sets it until
setup_new_exec() runs this plain store.  With exec_update_lock already
dropped in begin_new_exec(), a concurrent /proc/pid/pagemap reader can
pin the new mm via mm_access() before TASK_SIZE is written.

CPU0 (execve)                    CPU1 (/proc/pid/pagemap)
begin_new_exec()
  exec_mmap() /* task_size =3D=3D 0 */
  up_write(&exec_update_lock)
                                 pagemap_open() -> mm_access()
                                 pagemap_read()
                                   end_vaddr =3D mm->task_size;
                                     <-- data race, sees 0
setup_new_exec()
  me->mm->task_size =3D TASK_SIZE;

pagemap_read() reads mm->task_size without locking, creating a data race
with setup_new_exec().  When it sees 0, it skips the page walk and
returns a spurious 0-byte read on a live process.

On x86, arch_setup_new_exec() also calls mm_reset_untag_mask() unlocked
after exec_update_lock is dropped, racing with untagged_addr_remote() in
pagemap_read() (though init_new_context() already set untag_mask to
-1UL).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D14
