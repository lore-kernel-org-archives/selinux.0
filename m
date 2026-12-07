Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677097;
	b=Gk2vRX8LgjCIfj7lXOWcFA9y73m+0UrLfwjpPOOjXJ87Ou01Pjwl+9SqnXR1K+SwIthf
	 SUAjxhTodcTwe7uI9YxiKXyfROlhyT1PDoD5oW6lyEcER++yxB/44mCXqR0X+3Ck74z9L
	 L2RuNz+d0KvadrUpTTfe3ZG7U0w5YnG1ODm01kJPaEXkSL0eoO4VYGLJR/w3VGvOtt4x2
	 x9/enKCraszuNaxp8Qmdi9qSqoSU8sd7K8MDb5dENLdjzLeA0HacF4vLA68dfKxREqSwU
	 c5Be2bKEmtipK3Y5hzJPiSD5lKQXJv5VtxzabaUQfUMlatDwkpRTDE5ufo9gKIRCTQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677097;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	b=HD0m+Q0sjrzPG/MPPgCUoFqZ2yx+UkpyT9MBadml3pHb3ScQtffzBxbe2mHj6ZX0CKAY
	 4CBYGhMwL0q7j24Yd/USM04xTZc0iJiqJSSifhlYrfHBjm19d/zB+eqsRTHGHj5Tih6RJ
	 kPV5sr8/7dTHVzKcXmJIm7d1FNhvs0ehiluX9gM/RYm0bihqzJVkQmatl1gjCfy2qBd3a
	 Nfpmvrix8sJSrew1imotNJtnt3+7qXutvmqG/iuk2qUHsIQ34Og1/v3iMp1hiKS+VlZLB
	 p4nXpa7JFst2iJqkkJoo3y1jY15K1e1CKxolc0e4t8Q4I+//JRwEA71HUZTUFD79usg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AukUlH9K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEC2606A32D;
	Mon,  7 Dec 2026 20:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AukUlH9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE0B1F00A11;
	Mon,  7 Dec 2026 20:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677097;
	bh=QawX6rt6bhyIbAMdXOb0h/vKdTCwlO6RLZs00fN4G8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AukUlH9KS/CJzAunVoh7P1BwM8KpNKHGsvkHAA7btyR77lgkjL643mmjNeb+aRj+4
	 gpLcBYTpG/nfo1ZePUdZe3VjeDhHzTN8EJfacsIOYIbH/Gx8N6dteUiU9AZwDJGgk3
	 B2zmVqYgt8dIg7aqYI9BCJCVB5ZAQvuWb78AeAnQfR9UcRy6ozsQw8VE0paRZ33j0z
	 rFMJDUKuOP35hMp7pA8GgxXxVOGoZ131rDUn94ANhV2kglKfcn7Vp1cKgnTfLRy+9s
	 91jyu9Dp9704AaRAON+FJW0FaXLVvdlBRyYhLhingzVjGAPGJx+bUw5KV6qC/gL3AO
	 mNTc91tQgoWjw==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:06 +0100
Subject: [PATCH RFC v2 01/21] proc: copy namespace link after dropping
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
Message-Id: <20261207-work-exec-update_lock-v2-1-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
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
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx286MgRfUAhOxCV3zYKynyIG8ccaEkghS2qx
 zPPmscayxSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdvAAKCRCOsFbVPuyx
 LT2yD/42/F1G9CNlAoIcAUO/7+nZeb0Az9/B2uNs7twSZzS0JqeEJ/OHb+1IlpmcDOyV4RHxBV7
 UzZvnTROAQt5YLteQ5UJrACLzKOVzavktPp+30eFCcaYmvWHYMEF/Pp1RiqvFyT/1ZfoPNadOis
 D0pSIX5UORDp2WFYqFdheGLdzJtclccWebs602xSYMBImebYGb1UZL5JE5fMeq8qsJ5++swhQaL
 VBW7J5I0L38ronVGL2i9xLPQYwL1Vh1/uruAX1HVvpKV9I3TjelrAOg+zPnFsC0MjElZ089aiwt
 OV74PrRr3wM1jtPjugUo4SFmXRHhfK1IZcXaMxr8812dte1HDlqGzOV8h2zTHanFX3OoYXWg9jL
 bUZcz2m4MsynsWpT3jVOBY7soAi/M0Rjty9eJ8/kvmbORScRYG3Nea+yUrNToXeqJBxiHEEsDu0
 maMYInj5yovCQFAjT1tK0c4GITH/LkN97hxBeyKKDRaBC6jRQcpGGv9fyCRf8T1E7oiAKZcrg0u
 hq5h0hDIEy+bjPkF8cVm8yJIpoLOLbezP9zV94TvYx5ZXj+quOxBEmQvnISxLWPuowL8O0BDAuq
 zovaEH459Tyf0wEhiigS0El9EGmW+b4j5HAjVB3DwP8iZuuLazeurPnC0SJ+L4GvM7qlwD4eYUa
 oiabHfePVmuLsww==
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

