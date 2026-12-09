Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827977;
	b=wAAoDmZpxq6wZlSXRbSmjRjETfw6hH5OY5ynOVtVmA1oBgcn4eH/wxFxNeBQVd9euV81
	 28s1QbmBLtP2ocCQXZa92sRJ515VSb/qLScEaRKwq1/uixMj4wPudKkd2toM4mmba0Ckd
	 X4ufLi6ExT+c/XCEV4qCxSIkZLEjme86vq4pXNs2/55nuKxhIK4GJhplDg3Mk4ZGxzYtw
	 Qhi76sX6cbBSaL9GRaAMT/PRCqW1J2i1/5DLrR91hqrTkTPhGP7uclt/O73yRc0JEc+h3
	 sm/hu2F48aNI8dvH/mQUZfpoRqK+DH8YTyhRKovGioH+vs07P8nykSlOt0r01EWkQxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827977;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	b=clw5KsYbLJJhDQMRBR8N7gmwAjMZiJyujR7Cd15BneNDyfl2Kwsu8Y41uK/mzlDnf11/
	 +z6UXW/74osQ8iIqYl83IG53BLUITCHy4ArBawjYuQnd7LtDXcU/IRxT9heEc42riCNoT
	 bCLvaJJxYgsl9J+1FyzZLd+4qTIdKDFB2talVaTq5dzxsLtdgTb0EV1a31KN0bjYQpjbu
	 vI8HGvo6RKOzpU8LgLbfDRUmkvTizf5v478dIgc6DBPxKyryBB1xH1Try13x5RkIWHwsJ
	 EMg7k8EpVVMLbh+IGHrziQV6wk0v8kapyp8fSlpm+xj6DACSKOwWbTddZ1iUk/qC6WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc6JezdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F3EE606A681;
	Wed,  9 Dec 2026 14:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qc6JezdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B59A1F00936;
	Wed,  9 Dec 2026 14:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827976;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qc6JezdTx6HpjyujBnEADzPvaDM2ofLdwxpTvWrwZyRYgzlFR+BvPo2MFkL6mJR2M
	 RxESc2M1NRJK/vkn0ecRjVIs4zd0flCWunAWTaFLRX87AJd0KEcfxT+hYz8/4tcOur
	 Y7gbYgdfEhJDJz4nVop0ikfsWp4BM9U4RFoKH6ERz5NiR0yMFtyFyqnTaD/UPlpaWd
	 ilboI0raMk/Nm56Z797N9jj0DJ9Py0mfY5dQ5v7B2nvfhBOK5I/hxhw3BeYjXtKGg+
	 vLHhahIMEyRF2JSRYSzs0WNOWAJY7uOUptZlPO0n3FtFYW0MXPI/Mmarz3I/PpnHkx
	 dppYZpLCcWAHg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:44 +0100
Subject: [PATCH RFC v3 01/26] proc: copy namespace link after dropping
 exec_update_lock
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
Message-Id: <20261209-work-exec-update_lock-v3-1-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2853; i=brauner@kernel.org;
 h=from:subject:message-id; bh=VDNo3f9XJU73zIOfCXI8YAazvaGDX6TlaG2kI4oixLc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsUuz7c1cuyrG/tZ6nl7+uLRrYk/WVdjV20A
 IRzAa/HafmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrFAAKCRCOsFbVPuyx
 LVUuD/90t7cvgPAk7r3Qz4ibORh8FbJoF9SuwUrAmz95PQUbNgF9TnSh256QkuPgVZETlyshaZm
 cGlOopHdSTkdjO3sIh/bFJaFFZx1CAil88rm0NTn0fg5FJ7VyKSqOdxn7sIHaIijpwTYk+zq1vY
 ubVa/NZ9bA98nqAAKvDmzZhqxytTr8p50JgYfP3dPuZlMizPjx0W6LxrOJ6ruBH83GuWny5iXkp
 pr45kT+wZkf1T7jSuQ8ZMKXLtL4WZL1bulmjBIwUAEDBTdjtzrqNcOo1uJPj6SD35uGqW7iOCOW
 xC78nE+fy1AGlpmencuqvkUSb0Cu2VNkEvMYq0W6msdR9vY+Gj7FTxrDYKT8sAWJOBPkm/YwjTx
 PfaY1yL+xsbSZsZ5Oj/W4szre3whKFLzr6nVIkDFHSUWmQlQzOwpaeMXMGl2KcNEGvL9/GfNt3g
 QWeWzlVlTCIPliSTNSrUE3mGWefAZpdZPmupkiMJMaUABSpxSxa7Bq2K8CJ7kmCKkV7pAl29j3B
 oeRWXXLq7NiJkEbcilj9m5gS9i60D16mZa/hwWz9gpJEKexeH0IIeqCIv0kVGc3K6FVD9uuADa7
 tPR/waslghe0DqaLZdNTD9oQzNXqN/LK2UO4UeV/UvU5kwsgXncApma11nYgP7OdIXLvinXTy1i
 07QywP6nbhdo3eA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

proc_ns_readlink() copies the name of the namespace to userspace under
exec_update_lock. If that faults the lock is held for as long as the
fault takes. With a buffer in a mapping of a file on a FUSE filesystem
or in a range registered with userfaultfd it's the caller who decides
how long that is:

  locks held by ns-reader/230:
   #0: (&sig->exec_update_lock){++++}-{4:4}, at: proc_ns_readlink+0x180/0x340

In the meantime an exec of the task waits for exec_update_lock past the
point of no return. And everyone else who needs the exec_update_lock of
the task queues up behind the exec. So a read of /proc/<pid>/stat hangs
as well:

  task:exec-task       state:D pid:229
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_write_slowpath+0x472/0x1820
   down_write_killable+0x1ba/0x240
   begin_new_exec+0xa4b/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:stat-reader     state:D pid:231
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x5cc/0x10c0
   down_read_killable+0xf1/0x5f0
   do_task_stat+0x13b/0x2870
   proc_single_show+0x110/0x1d0
   seq_read_iter+0x2e4/0x1280
   seq_read+0x29b/0x550
   vfs_read+0x171/0xb20
   ksys_read+0x111/0x250
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

All it takes is being allowed to read the namespace links of the task.

The name is formatted into a buffer on the stack anyway. So drop the
lock before it's copied out.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/namespaces.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/fs/proc/namespaces.c b/fs/proc/namespaces.c
index ea6ec61a0430..4c91ccbed21e 100644
--- a/fs/proc/namespaces.c
+++ b/fs/proc/namespaces.c
@@ -92,12 +92,11 @@ static int proc_ns_readlink(struct dentry *dentry, char __user *buffer, int bufl
 		goto out_put_task;
 
 	res = -EACCES;
-	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS)) {
+	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
 		res = ns_get_name(name, sizeof(name), task, ns_ops);
-		if (res >= 0)
-			res = readlink_copy(buffer, buflen, name, strlen(name));
-	}
 	up_read(&task->signal->exec_update_lock);
+	if (res >= 0)
+		res = readlink_copy(buffer, buflen, name, strlen(name));
 out_put_task:
 	put_task_struct(task);
 	return res;

-- 
2.53.0

