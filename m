Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827973;
	b=0f0+ltBTMAQHTQyUjo/FWSXW9ZZvXRj7oxLN0oRKILWnEdEOFBeuB8r9YBgnigtA5cCe
	 60QudUuonnobtEzLjALnzy6OQxOckkv2GzmJuyuu/19SNzVWh1hZw7Yr7Cx7j8JPLQ3e/
	 7hmXTJ5b5ThIJ1FPsTZLnFZB7TDniScuxnmn2byW2XD4yxKnRamqhvZsGsUxEhZ+Ahzyo
	 FncSsgoJaqVpNk6enItp20Q84u8YiKn4CkQc6LAqvhcldVzvdsksCVhdKjRgCz/BJ8Ena
	 is+QY7fx7aC0tmbP6zqBM0ci5ST7q28KvTHM09uKaT0CPt7noaBX3W37XVJSqxzigYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827973;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p/9r+jMxKClDzY/nDKOZ1pefHXWjOwwy0RPYmqX8Wws=;
	b=lB16uRnwhFfvu9Tdxbo0r22mX23fE0+3JMXSXBX//G8hnL9d8c9bB4vgnBm6/aYYYX8U
	 yGqU7wNQVT7AvsTWq6HmO5Le1ykbGw052F0Uduk903lHKQcLb3/LXRQXthhJBeIAKLgEg
	 nB4SiaYyjhXeWzuwuKCNOoKEkk11I+K/310Re6QBHm3B6RzlC2P+1kf8dg9Vv3TUw0UY5
	 SU53vcMx97d3moeK6oP+E2X2G/KH25SLSQ/uOeJGrT/VeEtxYjAQJXwxFsiHZ1k+aJa5l
	 hkzrLBgFvuFgRZltGYv/BBDMaJcxX4P6XkDA0TY/5qVBuiu5zChkIs9LpPNrk0pMYZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx0yU5F+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4733D606A32F;
	Wed,  9 Dec 2026 14:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fx0yU5F+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64DD1F00A04;
	Wed,  9 Dec 2026 14:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827972;
	bh=p/9r+jMxKClDzY/nDKOZ1pefHXWjOwwy0RPYmqX8Wws=;
	h=From:Subject:Date:To:Cc;
	b=fx0yU5F+eqFkzSDhJaWKgoyRyZC6KriQi+Xk/EC37dC5iYzwr/FCYANOIBdS/2w7i
	 HIX2iJ67aTUoYzENHa+PqX/jWxCAOyAaN9GsmvSciz7WZMRmYcWC1PO4PCkg7P84mH
	 xnvFwdMeXLyw1UQGKvpBige6WRCZWgjkus15VIrda+7hRQDenbdK1lxJtnApc/M0M8
	 q06Tme5i2SixkbPTNwTFq8jZDD0b0H96DoQw/Lga+11BuP2iv2K6VunCzP7kkn2J4+
	 OHhKyByZ33cSNeCaFMDD+VbFsdAL0q60jlCRAnxaBSrRSUTYFrpKpn4YVfNM06eqtm
	 STq21H5B1OWvg==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC v3 00/26] exec: move sleeping work out of
 exec_update_lock
Date: Wed, 09 Dec 2026 15:51:43 +0100
Message-Id: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XO0QqCMBgF4FeJXTfZ5krtKgh6gG4jws1TLsXFZ
 laE756zoLro8j+c/+M8iIcz8GQxeRCHznhjm+GIpxOiy7w5gppiuIlgYs65YPRqXUVxg6aXc5G
 32NdWVzQ5SAXNpCpSTobfs8PB3EZ3SzbrFdm9Qn9RJ+g2iKGmcg+qXN7oMkTBjoIdfdlRKIVya
 Xxr3X2c2vFRfq+Sf1Z1nDIKmWYsnsXZTKXLCq5BHVl3HBd14sMIlvxjxMAkskCWZJxB44fp+/4
 JwZYkGEYBAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8112; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SHyfu6Ne2ezsfWjsT9T6xgKbnl5gplIXd0K49396qTQ=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGsZaxKg0U0i3mSziuFlPuf3JpFO0wgMxo0/R38aWY+3eNkr1
 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrGWsSAAoJEI6wVtU+7LEtqKQP/0Tp
 Ri59ks6d3Qje9vy2NShyztX9gD/EVNBwhuSuWFmDend02saiAOV1N38WYfVyb4SQGAe4jeAimXU
 F/4hIUioPNaMlXCpcuvaRADQNEjFC5CeOkTCCq7iUsT1VA5ARWaxqlAhjid/gTUAay9p28caf/A
 QVyBeCAv/iyj8KgchtOJZecsbaT/G4Ydavay5L0Ou2pGK5SfEtpcb4bbJAROcy3K/ZcCk2M7i7H
 yo7eeFcYJNtwte0+MYNR3KNV6hGcOjEsoBbMnsAGACZOlA+JI4pP8cIrKF+hw11LG5xSDRzRvQb
 xZV46p0TBqodi/eaAVOQGE0pNOEMg6AeRXkE8+bpf/ygwPox0OwX3eospaTc8lPIora6iyhHFwy
 4yovwo+bRbRff26PnEywtvZhWMjWydczw8Hxb1y7jmhT8vHRoKTC5elAqLpRlS8lvuEBAZppWBu
 +UFje0/u+95MFcb2e5lbZs5Dum17Px2NZuD8wodB6TECTPoHc4rorprOoZLwvrbLwByTpE3WdGB
 Sgdhs66xs4fs7SVTQbgS07gAn8i+n5kgPMRfGW3J79G4SQe5tXUM+psVcdE4y2OVifrstBPdaix
 Mz/4k2p32+BW+xIDYLgb8xYVbJ+XCYthkEzEFsILFeYVAEo7Ap/qqi1ZKWePQoMEeFJrRCAcQ3t
 CsUu3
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

* Prepare the time namespace switch outside of the lock.

* Drop the lock right after the new credentials are committed instead of
  in setup_new_exec().

* SELinux and AppArmor take the controlling terminal away from a session
  leader with the lock held and that takes tty_lock(). Only hang up
  under the lock and detach the terminal after it has been dropped.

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
Changes in v3:
- Leave the controlling terminal in bprm_committing_creds and only move
  the inherited files to the new hook. The SIGHUP for a session leader
  that loses its terminal has to be sent after the signal handlers have
  been reset.
- Add no_tty_hangup() and no_tty_detach() so that SELinux and AppArmor
  can detach the controlling terminal after exec_update_lock has been
  dropped.
- Allocate the new nsproxy for the time namespace switch before
  exec_update_lock is taken, install it under the lock and put the old
  one after the lock has been dropped.
- Split the time namespace side of that into a separate patch.
- Link to v2: https://patch.msgid.link/20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org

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
Christian Brauner (25):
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
      tty: add no_tty_hangup() and no_tty_detach()
      lsm: let bprm_committing_creds set bprm->tty_detach
      selinux: detach the controlling terminal without exec_update_lock held
      apparmor: detach the controlling terminal without exec_update_lock held
      time/namespace: add timens_on_exec()
      exec: prepare the time namespace switch without exec_update_lock held
      exec: don't take the mmap lock of the old mm
      exit: don't take the mmap lock in exit_mm()
      proc: look up map_files vma without exec_update_lock held
      proc: call task_vsize() without exec_update_lock held
      vfork: wake up the parent once the child has left the mm
      selftests/exec: test when a vfork() parent is woken up

Peter Zijlstra (1):
      perf: look up address filter files without ctx->mutex held

 drivers/tty/tty_jobctrl.c                        | 121 +++--
 fs/exec.c                                        | 167 ++++---
 fs/proc/array.c                                  |  13 +-
 fs/proc/base.c                                   |  67 ++-
 fs/proc/namespaces.c                             |   7 +-
 include/linux/binfmts.h                          |   8 +-
 include/linux/lsm_hook_defs.h                    |   3 +-
 include/linux/nsproxy.h                          |   7 +-
 include/linux/sched/mm.h                         |   4 +-
 include/linux/security.h                         |   9 +-
 include/linux/time_namespace.h                   |   5 +
 include/linux/tty.h                              |   6 +
 kernel/bpf/bpf_lsm.c                             |   1 +
 kernel/events/core.c                             | 264 ++++++-----
 kernel/exit.c                                    |  10 +-
 kernel/fork.c                                    |  24 +-
 kernel/kcmp.c                                    |  72 ++-
 kernel/nsproxy.c                                 |  40 +-
 kernel/time/namespace.c                          |  28 +-
 kernel/time/namespace_internal.h                 |   4 +
 kernel/time/namespace_vdso.c                     |   5 +-
 security/apparmor/file.c                         |  21 +-
 security/apparmor/include/file.h                 |   1 +
 security/apparmor/lsm.c                          |  38 +-
 security/security.c                              |  33 +-
 security/selinux/hooks.c                         |  58 ++-
 tools/testing/selftests/exec/.gitignore          |   3 +
 tools/testing/selftests/exec/Makefile            |   6 +
 tools/testing/selftests/exec/config              |   3 +
 tools/testing/selftests/exec/unshare-sighand.c   | 240 ++++++++++
 tools/testing/selftests/exec/update-lock-fault.c | 553 +++++++++++++++++++++++
 tools/testing/selftests/exec/vfork-mm.c          | 368 +++++++++++++++
 32 files changed, 1877 insertions(+), 312 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261120-work-exec-update_lock-7f4bec04bd81

