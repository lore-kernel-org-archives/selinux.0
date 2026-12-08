Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690077;
	b=adt/RhbIKVBvK3FdcBqOKuIXqsJVQxeowzzuc2U7Q/GRjCbYmJf02jA1S9Sb0OFP0fvh
	 Ys6k65e5T3pVy3vO8WTyyJO/8F2rzqorMoktKSySIP5epa7BuIlTtt8iuByo2lGFp3iwK
	 PS89XIhhvt4Wrb72eOvgWIpDhDlSjQqB0dcFb77VFrmRpAwMvKEXkOL4Ys9JvkLEv39gh
	 YQ93pRtHiCvaLv/3ph2xI0bhgkFh7TDP+G6e32VDePIun06+ka6psECLd2hEnnPNk7Cg8
	 qnqEStSyEDErcY+FiJWI4EcYoCx0fqyKPlKbVBodOxn6WRKTHQgaJlKSdIGffyVP14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690077;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cZ3w2qWPPcBKMe4mU3V23nNmgg7Zt9FWzf0AVORvg0I=;
	b=NpP+wtCKuUZ0/Y3YER5ONrX46M1WxdyP+pmua8LZn7+DKt6ReDO+9yq7S2oUDcf+hnYt
	 ennvF19wmhy9hSnZVpQmbs8TSESjq1hmYh3XOjfsOMTvubDBFA/PxDNPnhI4L+1+AiDKl
	 92R0Mgkd6iO30xyjUzhc8BSseq4zGxNy782eAJdEUApczeP2ErF7B51Qjz8BoUx5PToVa
	 FSwYYkqtpcN/NjF45Wse4K0BXOIK8RbhG/cmVd/bC9arEIJ5WzYYEBXOSTxLnMuL9E8cv
	 9nn7JHhvvaW8CyA1A4n9VDHDD51AnRfwXhW2T3aVGVu+vDidOKfM3B4e//r2NFK1LRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Cm1pKr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30659606A6A8;
	Tue,  8 Dec 2026 00:34:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1Cm1pKr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE7F1F00A07;
	Tue,  8 Dec 2026 00:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796690077;
	bh=cZ3w2qWPPcBKMe4mU3V23nNmgg7Zt9FWzf0AVORvg0I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l1Cm1pKrohJBupNuswfyt4eNZUWVYSpzZaoNEnD7gLgtDbn93i5LG2s1834FO/kF8
	 rnhN7Y03s+3tCTHSOs6ena/ArmVz6fLrXIgQZLdmXHsWyngmxJJFYfvVbY6gHEGJBn
	 mlZv8JoPIPoGjzPayrthhj5AdjiuJMJrZIFxmZrBlLA6nKO0YDTdB2V/fRHNkYAm5P
	 WV3W1cDYtKLHJWeHn0toLza8306ndHS7Lfd/EDxF4ulbq5RvmwXd+MNmJBorg9eWRN
	 AA1uEthhz3YPLKeKoy1JJtnAVgmQhO9m+LuoFgX84VrPp9F76DJg5jAcROVgIWV8+C
	 /E1Uwp9dP8wQw==
Message-ID: <sashiko-outbox-255467@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 15/21] exec: switch time namespace after dropping
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:34:36 +0000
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
- [Medium] exec: exec_task_namespaces() after exec_update_lock unlock
  races readers
--

commit 52ca31fc3d4a46da3022efa465ae357cf75d1f26
Author: Christian Brauner <brauner@kernel.org>

exec: switch time namespace after dropping exec_update_lock

This commit moves the exec_task_namespaces() call in begin_new_exec()
from under exec_update_lock to after exec_update_lock is dropped and
security_bprm_committed_creds() has run.

> diff --git a/fs/exec.c b/fs/exec.c
> index e039313cefee9..0771d98434a4d 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c
> @@ -1272,10 +1272,6 @@ int begin_new_exec(struct linux_binprm * bprm)
> =20
>  	bprm->mm =3D NULL;
> =20
> -	retval =3D exec_task_namespaces();
> -	if (retval)
> -		goto out_unlock_exec_update;
> -
>  	me->flags &=3D ~(PF_RANDOMIZE | PF_FORKNOEXEC |
>  					PF_NOFREEZE | PF_NO_SETAFFINITY);
>  	flush_thread();
> @@ -1353,6 +1349,11 @@ int begin_new_exec(struct linux_binprm * bprm)
>  	 */
>  	security_bprm_committed_creds(bprm);
> =20
> +	/* Switch time namespace now that the task has a new mm. */
> +	retval =3D exec_task_namespaces();
> +	if (retval)
> +		goto out_unlock_cred_guard;

[Severity: Medium]
Can moving exec_task_namespaces() after dropping exec_update_lock let a
peer open the pre-exec time namespace under post-exec credentials?

proc_ns_get_link(), proc_ns_readlink(), and pidfd_ioctl() for
PIDFD_GET_TIME_NAMESPACE hold exec_update_lock to keep ptrace_may_access()
consistent with task->nsproxy.  When a non-dumpable or privileged task
calls unshare(CLONE_NEWTIME) and execve() into a dumpable domain:

CPU0 (execve)                      CPU1 (peer)
begin_new_exec()
  task_exec_state_set_dumpable()
  commit_creds(bprm->cred)
  up_write(&exec_update_lock)
  security_bprm_committed_creds()
                                   proc_ns_get_link()
                                     down_read_killable(&exec_update_lock)
                                     ptrace_may_access() <-- passes
                                     ns_get_path()       <-- old time_ns
  exec_task_namespaces()
    switch_task_namespaces()

This lets the peer obtain an nsfs fd to the pre-exec time_ns, leaking its
identity, pinning it alive, or entering it via setns().

Separately, because task_exec_state_set_dumpable(TASK_DUMPABLE_OWNER) runs
before exec_task_namespaces() freezes frozen_offsets via
timens_set_vvar_page(), a post-exec peer with CAP_SYS_TIME in the new time
namespace's user namespace can write /proc/<pid>/timens_offsets first.

Preparing the new nsproxy and freezing offsets before exec_mmap(), swapping
current->nsproxy under exec_update_lock, and deferring put_nsproxy() until
after the unlock would avoid holding exec_update_lock across allocations
and teardown without opening this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D15
