Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677093;
	b=3FIpVmXa7lBRBhHGgWiekOI/J1nzZhQrDKmzrozx/d7xScZazZcbPGGwKmmWa8SBPfYF
	 u+SL5qphUWaVu0dA7qe4+4KxH5X5NRngdqwHx3Ta+8FSX+4NszBDm1E0EfRBbMe0ZZeg8
	 bwN4Xmh2SOyZuQ1RE9zDg+ljI3fz1QhgEnNis5ixW0Sx0ZlUX/fhqjFk/SIe4H1ljqEj3
	 AXAor2DAhdQo3zQ2bCwv+kRESDWoDpxMFaWR5H3QJftqPKlnCwfz3uTJ1tlkdzqTa6yNM
	 gaweBLu6F5AvB6OVwuTiYgFICjSIViV4KrTQpaJGr5n2+z0dFrhIUTGPldoJZOpSoZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677093;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GHidhCX64pTTGzQBegSSpSSBcs/jAWtXkvHBTOXBqf8=;
	b=TaomhemaKo18afMoTRifJVAyzT5X1DUvN8laxQ38W9iruF2188AaZdBPsXvD0PX6hysh
	 n4gSsIfw3NQ2vtbvFvhvRSFySpEmNnZLRwP3X9Rbe14e9kfdnZvF6JUvZpM+8/bLdqk2w
	 m/KH9v7EHMQGoVvYvdHUhOBvjCkWs23qYTPHYKAdx04ZigOiOc14l2hqCxYFjwsFrNR1U
	 NBvIovHG8OVGgb63x91kTEIu33sBCuWj23JzSvkz8+OGXM7r9FbvnYEHXRDOV+MhM2HhO
	 xA0nQy5U5vSYXsWcPO5f5wHptFlYIFME58laEty1QtvuNGk879OUFTk1Alpj4ytgYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTJMYNU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15422606A31C;
	Mon,  7 Dec 2026 20:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTJMYNU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89C781F00936;
	Mon,  7 Dec 2026 20:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677092;
	bh=GHidhCX64pTTGzQBegSSpSSBcs/jAWtXkvHBTOXBqf8=;
	h=From:Subject:Date:To:Cc;
	b=bTJMYNU6OGdBZhCi9cKeohFYTZH0eU4D4eLAwva2uhounLa/OMRwqPr1YwtDBP2o4
	 +LavJxe9B463Sz6vI5/285Hu3SVdk8jxnKN50PLb200oF4mE9LqmXAHpQCo+Eng1bs
	 GVeIwqkvEHXQ6Hinz+OLpRMpumLJPZObtHFaLARDXxnqANbu1WRSnO8iwpNTvshLvt
	 ubJxR7hMjItj9rq2HXhLpUj6sDsWnNXQhvq1O2vTCv8RZ7fpyE2OEZQZf7dRbWJMXa
	 FZh/OW1+eh3OzAAeJsxOjTbYGEZo7urHelLldCXLksWW+K13Y0eU4UgIJOKRPCju5p
	 IzS0c6pPiN9mA==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC v2 00/21] exec: move sleeping work out of
 exec_update_lock
Date: Mon, 07 Dec 2026 21:57:05 +0100
Message-Id: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOyw6CMBREf4XctSUtDwVXJiZ+gFtDTFsuUCGUt
 IAYwr9L0YUblzOZOTkzWDQKLRy9GQyOyirdriHYeSAr3pZIVL5mCGiwZyyg5KlNTXBCSYYu5z3
 eGy1rcigigZJGIk8YrN/OYKGmjXuD6+UM2ae0g3ig7B3RzQS3SIThraxc5di+Y/s/bN+N3LhSt
 tfmtamObCN/raI/ViMjlGCUpDSMwzQWyalG02Lja1NCtizLG4bXtWT/AAAA
X-Change-ID: 20261120-work-exec-update_lock-7f4bec04bd81
To: linux-fsdevel@vger.kernel.org
Cc: Jann Horn <jannh@google.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
 selinux@vger.kernel.org, Kees Cook <kees@kernel.org>, linux-mm@kvack.org, 
 linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
 David Hildenbrand <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=6180; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SekAvww8iCaEJNG5xWKLdt5fqw9wx42iFoZ/oZatkGI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx26dioj0BUKsJVEN2fMABOj8ur6fSHi2yUFk
 xRtHTP0+jaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdugAKCRCOsFbVPuyx
 LVo3D/wM4kHbXiQlpdtf52SY2ve6/WDeFh9dFPDsIOfI3Os70aWGKGM1HX8BaUYDWNkr/73eEME
 5awhBae78qMtdje0PlxliW4GOVdwlsxGwWzXu/up6tLVk7sfRAdPnThx1wYnE1Dw5bel98x7Lh+
 6/hPDzIG401aqsXa77DZ2w//NPStqEwvnQ573duyFLKoq6TwvmdLGq4qXYY00+WeNpv+i8+aUox
 2nTIGWfoiLKO4RcDahV6H1l3zCVd0CxgwahGzbCRM8uHc2ePIF9rQSxuTJQLV/MmBegmdR2mx7C
 uylqihMbD3/O8DFsuOUCUPzsB95z3rLvabqJchnK4qZCi7aHgLAV9er3eURovCgEpWcZ66FOUq/
 KWWy/J/gHkVvN6hl5S/8Z++25bmBKWQH3ytSfELDz7soKnJMyNmZarzaVf1NvMenl55fC5PWYGn
 KfvzLqWgV31930bcQO1zK0epAzl73aDyislueKr0lD5Ab20dXsLldMJ/swSdS6peFbRxN7endVj
 Z3xz84g3kwp695NDWEXspGHnGFaRdVBsupnQijBGRbSsy6e7Oo8yfjgQJrZBtxhBJdKBBIicjGo
 CA66qoScDBmlexGR6HFRw+QGM8KHNH1sbP0zAn3CALJkRAsrgQzcvnY+59wAopoxpgBQrc1+Mcf
 rPC2i8suOesn3TA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

I've been massaging exec quite a bit to move a bunch of stuff around
and get rid of a lot of sleeping work out of that path or at least move
it out from precious locks that are used for access checks.

This is another round I plan to upstream. The gist is that we're relying
on exec_update_lock in a bunch more places now and we've been
willy-nilly moving stuff beneath that lock for a while. That's not
sustainable. We need to clean that up and really only do the absolute
minimum of work under that lock to avoid stalling tasks indefinitely
just because stalls an exec. It's also just good hygiene because it's
getting really hard to understand what that lock really protects.

I've spent some time playing with various patches. Some of them went out
independently. This is another core chunk:

* proc_ns_readlink() copies the link to userspace with the lock held.

* kcmp(KCMP_EPOLL_TFD) copies the epoll slot from userspace with the
  lock of both tasks held and then waits for the epoll mutex which
  epoll_wait() holds across a page fault.

* perf_read() and perf_ioctl() copy to and from userspace with the mutex
  of the perf context held. perf_event_exec() takes that mutex with
  exec_update_lock held.

* SELinux ignores a failing replace_fd() when it revokes inherited files
  during exec.

* A vfork() parent is woken up in exec_mmap() but a child that shares
  its signal table with the parent only gets a private one after that.

* SELinux and AppArmor revalidate the inherited files from the
  bprm_committing_creds hook, i.e., with the lock held.

* Move the time namespace switch out of the lock. It doesn't need it.

* Drop the lock right after the new credentials are committed instead of
  in setup_new_exec().

* Don't take the mmap lock of the old mm in exec_mmap().

* Look up the vma for a link in /proc/<pid>/map_files without
  exec_update_lock held.

While at it, don't take the mmap lock in exit_mm() either. It's the same
leftover. A vfork() child that exits without having exec'ed waits on the
mmap lock of the parent it has just woken up.

* A vfork() parent is woken up before the child has left the mm, in exec
  as well as in exit.

What's left under the lock that can block is the hardware breakpoint
flush in flush_thread(), perf_event_exec(), perf_event_exit_task(), the
allocation in set_cred_ucounts() and a sleepable bpf lsm program on the
bprm_committing_creds hook.

The perf ones still take the mutex of the perf context but perf_read()
and perf_ioctl() don't sleep in a page fault with it held anymore.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Rename the task before security_bprm_revalidate_files() is called so
  that the denial records of the file revalidation keep carrying the
  comm of the new program as requested by Paul.
- Call security_bprm_revalidate_files() after would_dump().
- Allocate the new exec state before the task is renamed.
- Add Peter's rework of PERF_EVENT_IOC_SET_FILTER and rebase the perf
  ioctl patch on top of it.
- Add a patch to call task_vsize() without exec_update_lock held.
- Minor commit message fixes.
- Rebase onto current mainline.
- Link to v1: https://patch.msgid.link/20261124-work-exec-update_lock-v1-0-e489035395b8@kernel.org

---
Christian Brauner (20):
      proc: copy namespace link after dropping exec_update_lock
      kcmp: look up epoll target without exec_update_lock held
      perf: copy counter values after dropping ctx->mutex
      perf: copy ioctl arguments without ctx->mutex held
      selinux: close inherited files that can't be replaced
      exec: move unshare_sighand() before exec_mmap()
      selftests/exec: test exec with a task sleeping in a page fault
      selftests/exec: test exec with a shared signal table
      lsm: add security_bprm_revalidate_files()
      bpf: mark bprm_revalidate_files as sleepable
      selinux: revalidate inherited files before taking exec_update_lock
      apparmor: revalidate inherited files before taking exec_update_lock
      exec: drop exec_update_lock after the credentials are committed
      exec: switch time namespace after dropping exec_update_lock
      exec: don't take the mmap lock of the old mm
      exit: don't take the mmap lock in exit_mm()
      proc: look up map_files vma without exec_update_lock held
      proc: call task_vsize() without exec_update_lock held
      vfork: wake up the parent once the child has left the mm
      selftests/exec: test when a vfork() parent is woken up

Peter Zijlstra (1):
      perf: look up address filter files without ctx->mutex held

 fs/exec.c                                        | 160 ++++---
 fs/proc/array.c                                  |  13 +-
 fs/proc/base.c                                   |  68 ++-
 fs/proc/namespaces.c                             |   7 +-
 include/linux/lsm_hook_defs.h                    |   1 +
 include/linux/sched/mm.h                         |   4 +-
 include/linux/security.h                         |   5 +
 kernel/bpf/bpf_lsm.c                             |   1 +
 kernel/events/core.c                             | 257 ++++++-----
 kernel/exit.c                                    |  10 +-
 kernel/fork.c                                    |  24 +-
 kernel/kcmp.c                                    |  72 ++-
 security/apparmor/lsm.c                          |  23 +-
 security/security.c                              |  28 +-
 security/selinux/hooks.c                         |  22 +-
 tools/testing/selftests/exec/.gitignore          |   3 +
 tools/testing/selftests/exec/Makefile            |   6 +
 tools/testing/selftests/exec/config              |   3 +
 tools/testing/selftests/exec/unshare-sighand.c   | 236 ++++++++++
 tools/testing/selftests/exec/update-lock-fault.c | 547 +++++++++++++++++++++++
 tools/testing/selftests/exec/vfork-mm.c          | 363 +++++++++++++++
 21 files changed, 1597 insertions(+), 256 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261120-work-exec-update_lock-7f4bec04bd81

