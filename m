Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796329115;
	b=J1TsE4e3I0Hmj0iXMHVOEczYT4eFibMk4JgEpMdX4yFQfWW1KpfYhVVBLowxM47awAqj
	 TLqiirUGR/4326cRbUzNHoNUYmSi0hDPDKYuzCXx7SfTrTfCJXqd33CT7avHP9QLaLqTe
	 AMl4RivsLm54+XTI8Iemb9WBnpQniu4AIxM9beuMz/LHeY5cijuNgRcJMbbItsjHUanSr
	 4LD0TBzo2e+EXzUpGqpMHAOAVV2eCj+1Dkc+WMwPc2Kwz6BbfLg86P9rqsQCHKlpdScXZ
	 cN6ixAh3wbAk34/XyTgd4IzK8V8/K3iWrcTo12yL7Knnb7+aECKrKAFe5ZG8h/JQbpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796329115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QsupYiSy3gX6i2H2Lo6rXm+HrR8bE3Y1k8nkRiAzz34=;
	b=c8TyGXqmmgR9wJz6etLpneE1fl6YsJzib1iIr4Jv4a8RpDs94wSQWY9D655eSX4W0aLF
	 a5VifeYF/KwFgizPT4OIGu37iaxVIsV924U2rIe6K22e5XsJ99LCekNRjfRCHiz0SpKEg
	 MkzLbtIugTtOqnYViVz7Ho7a/YSoc6nB3+NrQQB6v/CKgtyDr4dqpczTmfk2VY+GsExOu
	 g+7SX71LXsrtBxUwDhMbHEx6LETTL7+Ujcc70vltG/ulXh7Od0WjfXsurIoxmJDkbtz78
	 84btWiLiH3YZWdovjnNzX15kLqvj7AQSwJXJtuBJOG5yAhWD4Pj0FH0RWSamU1ep7iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOoXw6ym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BDA606A322;
	Thu,  3 Dec 2026 20:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOoXw6ym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2931F000C2;
	Thu,  3 Dec 2026 20:18:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796329114;
	bh=QsupYiSy3gX6i2H2Lo6rXm+HrR8bE3Y1k8nkRiAzz34=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZOoXw6ymcKyV4WgigmUhqvXYl4cp86WDapeuy46FPUysEDTN1b1AJShY/oXSGF5bA
	 SBVeRN3emBO1CIRJ8IQtGbmh2ZKrVpVtZtfmToAOob0AGtCRdj+zSUHguTrr5FM6mo
	 uW1hr9EcX0NpudOixFBu+0taIZcaSOoY3pZcYv2aQlf1PE5zB8AowyHZOl3HSSm1is
	 VSxHuIX1/wa0Ce2hVibidAVkufxKxLHk8MCK9ce9D/HcXv/qWfXZ+o4a6VogyuUvd4
	 Rp/0KKxY1V26riTTMckjxMhpqVfFLDlbT/wmJCs26rIX2kRsZOC44uL05Rv7p4Vo/s
	 hF61w+wbRk07g==
Date: Thu, 3 Dec 2026 14:18:26 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Jann Horn <jannh@google.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	linux-fsdevel@vger.kernel.org,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org,
	selinux@vger.kernel.org, Kees Cook <kees@kernel.org>,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH RFC 02/19] kcmp: look up epoll target without
 exec_update_lock held
Message-ID: <axHOkvppdZi8vo1n@shallyn-amd>
References: <20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org>
 <20261124-work-exec-update_lock-v1-2-e489035395b8@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124-work-exec-update_lock-v1-2-e489035395b8@kernel.org>

On Tue, Nov 24, 2026 at 11:58:25PM +0100, Christian Brauner wrote:
> kcmp(KCMP_EPOLL_TFD) holds exec_update_lock and two things both of which
> are susceptible to page fault induced, userspace controlled delays:
> 
> (1) cpy struct kcmp_epoll_slot from userspace
> 
>    locks held by kcmp-reader/233:
>     #0: (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kcmp+0x2ec/0xb10
>     #1: (&sig->exec_update_lock/1){.+.+}-{4:4}, at: __do_sys_kcmp+0x210/0xb10
> 
> (2) takes the mutex of the epoll file to look up the target file.
> 
>    locks held by epoll-waiter/236:
>     #0: (&ep->mtx){+.+.}-{4:4}, at: ep_send_events+0x10a/0x9f0
>    locks held by kcmp-caller/237:
>     #0: (&sig->exec_update_lock){++++}-{4:4}, at: __do_sys_kcmp+0x2ec/0xb10
>     #1: (&sig->exec_update_lock/1){.+.+}-{4:4}, at: __do_sys_kcmp+0x210/0xb10
>     #2: (&ep->mtx){+.+.}-{4:4}, at: get_epoll_tfile_raw_ptr+0xa5/0x190
> 
> In the meantime an exec of either task waits for exec_update_lock past
> the point of no return. And everyone else who needs the exec_update_lock
> of that task queues up behind the exec. So a read of /proc/<pid>/stat
> hangs as well:
> 
>   task:exec-task       state:D pid:235
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    rwsem_down_write_slowpath+0x472/0x1820
>    down_write_killable+0x1ba/0x240
>    begin_new_exec+0xa4b/0x2df0
>    load_elf_binary+0x340/0x4af0
>    bprm_execve+0x772/0x1400
>    do_execveat_common.isra.0+0x3d9/0x540
>    __x64_sys_execve+0x8c/0xc0
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
>   task:stat-reader     state:D pid:238
>   Call Trace:
>    __schedule+0x1691/0x4b00
>    schedule+0xe0/0x2e0
>    schedule_preempt_disabled+0x11/0x20
>    rwsem_down_read_slowpath+0x5cc/0x10c0
>    down_read_killable+0xf1/0x5f0
>    do_task_stat+0x13b/0x2870
>    proc_single_show+0x110/0x1d0
>    seq_read_iter+0x2e4/0x1280
>    seq_read+0x29b/0x550
>    vfs_read+0x171/0xb20
>    ksys_read+0x111/0x250
>    do_syscall_64+0x110/0x600
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
> 
> All it takes is being allowed to kcmp() the two tasks.
> 
> Stop that and copy the before the locks are taken. With the locks held

"Stop that and copy the (what)"

> only take a reference to the epoll file and look up the target after
> they have been dropped. The epoll file is still taken from the task
> after the access check and with exec_update_lock held.
> 
> Note that the target is now looked up a moment later. So if the task
> execs in between and keeps the epoll file the caller may get to compare
> a target that only the new image registered. The caller still only gets
> at the epoll file while it's allowed to look at the task and all it
> learns is how two files compare.
> 
> Fixes: 0791e3644e5e ("kcmp: add KCMP_EPOLL_TFD mode to compare epoll target files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

> ---
>  kernel/kcmp.c | 72 +++++++++++++++++++++++++++++++++++++++++------------------
>  1 file changed, 50 insertions(+), 22 deletions(-)
> 
> diff --git a/kernel/kcmp.c b/kernel/kcmp.c
> index 76476aeee067b..8102e5825efc5 100644
> --- a/kernel/kcmp.c
> +++ b/kernel/kcmp.c
> @@ -94,6 +94,34 @@ static int kcmp_lock(struct rw_semaphore *l1, struct rw_semaphore *l2)
>  	return err;
>  }
>  
> +static void kcmp_unlock_tasks(struct task_struct *task1,
> +			      struct task_struct *task2)
> +{
> +	kcmp_unlock(&task1->signal->exec_update_lock,
> +		    &task2->signal->exec_update_lock);
> +}
> +
> +static int kcmp_lock_tasks(struct task_struct *task1,
> +			   struct task_struct *task2)
> +{
> +	int ret;
> +
> +	ret = kcmp_lock(&task1->signal->exec_update_lock,
> +			&task2->signal->exec_update_lock);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * One should have enough rights to inspect task details.
> +	 */
> +	if (ptrace_may_access(task1, PTRACE_MODE_READ_REALCREDS) &&
> +	    ptrace_may_access(task2, PTRACE_MODE_READ_REALCREDS))
> +		return 0;
> +
> +	kcmp_unlock_tasks(task1, task2);
> +	return -EPERM;
> +}
> +
>  #ifdef CONFIG_EPOLL
>  static int kcmp_epoll_target(struct task_struct *task1,
>  			     struct task_struct *task2,
> @@ -102,18 +130,26 @@ static int kcmp_epoll_target(struct task_struct *task1,
>  {
>  	struct file *filp, *filp_epoll, *filp_tgt;
>  	struct kcmp_epoll_slot slot;
> +	int ret;
>  
> +	/* This may fault so do it before exec_update_lock is taken. */
>  	if (copy_from_user(&slot, uslot, sizeof(slot)))
>  		return -EFAULT;
>  
> -	filp = get_file_raw_ptr(task1, idx1);
> -	if (!filp)
> -		return -EBADF;
> +	ret = kcmp_lock_tasks(task1, task2);
> +	if (ret)
> +		return ret;
>  
> -	filp_epoll = fget_task(task2, slot.efd);
> +	filp = get_file_raw_ptr(task1, idx1);
> +	filp_epoll = filp ? fget_task(task2, slot.efd) : NULL;
> +	kcmp_unlock_tasks(task1, task2);
>  	if (!filp_epoll)
>  		return -EBADF;
>  
> +	/*
> +	 * This takes the epoll mutex which is held across page faults. So
> +	 * do it after exec_update_lock has been dropped.
> +	 */
>  	filp_tgt = get_epoll_tfile_raw_ptr(filp_epoll, slot.tfd, slot.toff);
>  	fput(filp_epoll);
>  
> @@ -153,19 +189,16 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
>  
>  	rcu_read_unlock();
>  
> -	/*
> -	 * One should have enough rights to inspect task details.
> -	 */
> -	ret = kcmp_lock(&task1->signal->exec_update_lock,
> -			&task2->signal->exec_update_lock);
> -	if (ret)
> -		goto err;
> -	if (!ptrace_may_access(task1, PTRACE_MODE_READ_REALCREDS) ||
> -	    !ptrace_may_access(task2, PTRACE_MODE_READ_REALCREDS)) {
> -		ret = -EPERM;
> -		goto err_unlock;
> +	/* Takes and drops exec_update_lock itself. */
> +	if (type == KCMP_EPOLL_TFD) {
> +		ret = kcmp_epoll_target(task1, task2, idx1, (void __user *)idx2);
> +		goto out;
>  	}
>  
> +	ret = kcmp_lock_tasks(task1, task2);
> +	if (ret)
> +		goto out;
> +
>  	switch (type) {
>  	case KCMP_FILE: {
>  		struct file *filp1, *filp2;
> @@ -203,18 +236,13 @@ SYSCALL_DEFINE5(kcmp, pid_t, pid1, pid_t, pid2, int, type,
>  		ret = -EOPNOTSUPP;
>  #endif
>  		break;
> -	case KCMP_EPOLL_TFD:
> -		ret = kcmp_epoll_target(task1, task2, idx1, (void *)idx2);
> -		break;
>  	default:
>  		ret = -EINVAL;
>  		break;
>  	}
>  
> -err_unlock:
> -	kcmp_unlock(&task1->signal->exec_update_lock,
> -		    &task2->signal->exec_update_lock);
> -err:
> +	kcmp_unlock_tasks(task1, task2);
> +out:
>  	put_task_struct(task1);
>  	put_task_struct(task2);
>  
> 
> -- 
> 2.53.0
> 
