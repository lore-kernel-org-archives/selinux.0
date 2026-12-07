Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677107;
	b=FBqmUcEZE2lpFAQqDVSZULj3dXINhYSh2ieaNCSUJvb383w3s5Izur6cI7WsE90rez+K
	 92L5R4Mp3VwQBUHyOJ2nOfUKyupVjglMDqmrlvWPA93TmWMxACsoXs952GMA0qzKc45uY
	 pUPgpVb7Xr4sWvgwGcbJx4kqzAg9M0gWQsF/92BKXGTEj0TYPQxpnvaMrpu1WVMU1GYGU
	 hXs2OInLrWClGxcCEDVmjEQwhCrtEChJYB+ZA0dh8gqNJnLPM9as3lsg5G0UlUHViKGe7
	 3glEu2bUGvZTDUV2wEk4DIvTIMOvWfrjzXYFpuNPDtdvcvjVHSzDrBUoRa4OpK37DNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677107;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	b=G4jxt8YLCemwKxaoCgZEroWQ1p+e+O3uKwhaeL2tsc4AKOFBQdDEOxq70ymsUiBNaL4e
	 S3mo7UQFtgF3Qa8zTj50IqokJ3L1P54l/6P9koPSinTiWOW5bP5B+dMkBHVS1eryEPUeB
	 NUcudSlgY7vXKQ5B6leKu5Gsq5YFTPQQXqNN1soaiMo0hWP3D5EXId4ots/IUxS0KlS0q
	 +alrZPBqGwhcfDFJnzx8eIVP+E0W4qVgL93ejuFPvvOPiR8IB6BLr0oYmn9evBa3mFQTb
	 u5p6Ny89L9RPpEoz/YnCsq0p6LiXcg+DQmHqzGnpfwSoWLp5hd5A+t7Usp8RwM/Zhvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af4O59nt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDB4606A32D;
	Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Af4O59nt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBA61F00A10;
	Mon,  7 Dec 2026 20:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677106;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Af4O59ntW21YzKxjJy3ZzpsH4JvjwnDS7KKnZcOJ6MPpHRlGOG3s2+zdWWaeXH5nc
	 8JWOhgQU5yGsrmpf1bmY4d7SxMtaqtOXTdZ5JpmZm5ov8+vtrrYxRXOHwcr9+Gb1v5
	 xiGlX5QiDbCFPuuop2XRKKP6EjDTd+sIlJ6eB7efUM+TnR8Co8pjpQrifEklIEW0gX
	 fAdrY19o5M7vnxcV3E5cfqY+aT+75sEXB+4cBwrrqkdJ8P4ya1ej4qxMSjvDY36hyh
	 fMR8XR9Va/SE+k4YEuvllvYMwmlidSBuWHkNSlLFDZV8qCCY+zBA9a5csmx8TV3ypd
	 f0l80yLIZfZVQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:08 +0100
Subject: [PATCH RFC v2 03/21] perf: copy counter values after dropping
 ctx->mutex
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
Message-Id: <20261207-work-exec-update_lock-v2-3-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6310; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jCC9Ssmug/rdXrHvQ2/SkKHZciwuTr5yLbo6MUQaKDI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx2/eXDmNbhbOyFF0W+bWIl37+bK6g91qjZNn
 +FUiC5B9UuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdvwAKCRCOsFbVPuyx
 LVUSD/9rV9zgi722hFVvwQaJ/I+vGYeqeFb7SVrSRwjRZMQU0+rrMjbKA4D6EE4HNDYdsQr1ijC
 MO8I20SxGvmymENVZUEjEvdURDTiAOMD9ZuhtOwrVHzUjOWaCsOQqAQylwGAEHHYXMWc6S7B6C6
 FJs661ye8ZOSx6sgE7sH1XLI4YvQzuSaQFBTlQBA4UecHC3ESlHb31VdWYYXRCy7TVZgODOY2St
 RcU2neLAO2oW+qCVvJsJEUkSkVzGovoMpSe8fctys6/wFxvU+nPzzTV40WFjAj7PP/yQ7xK9ygB
 BtiEeZ4+larJrY5Plu0ZvCSOgKhdo9/s8L16kwM3O+F/5b1WnnmEAoaAGpEHlS/5irU1bh4eoUe
 Motl5/1rAlmUZ83pRupA0BoIbmHEfXuB7Pv+EtoTxy/OEwnf7Yf7c//FkflIyHvf8anE9n2ujlx
 HYeXBi5XerUTXd2FaZ5ZXVPYr91zhwQ0zGKAO9b1WrHgxImJNlqB2ROzeJveLHr9ZXXqb2kprsq
 LeIYvZ3VutJlM067DjU+WcQJYWCgBEJ+LEG20h0LvMY1vQhnx5CVA7s3gIvqZQYqm3CMBNwJRUo
 dDmmro29e2xMzEtIseeNBLI9XMAv6xOq09TPahIeMhsMGvgZeJ8yWTEhd/EPMFcZdAEfXCO11S1
 or1xK/dSUw3kwzg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

perf_read() copies the values to userspace with the mutex of the
event's context held. If that faults the mutex is held for as long as
the fault takes. With a buffer in a mapping of a file on a FUSE
filesystem or in a range registered with userfaultfd it's the caller who
decides how long that is:

  locks held by perf-reader/212:
   #0: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0x18f/0x360

Since commit 2e498d0a74e5 ("perf: Add support for event removal on
exec") perf_event_exec() takes that mutex whenever the task has a perf
context. And begin_new_exec() calls it with exec_update_lock held. So an
exec of the task the event counts for hangs past the point of no return
until the fault is resolved. It can't be killed either:

  locks held by exec-task/211:
   #0: (&sig->cred_guard_mutex){+.+.}-{4:4}, at: bprm_execve+0xb7/0x1400
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: begin_new_exec+0xa4b/0x2df0
   #2: (&ctx->mutex){+.+.}-{4:4}, at: perf_event_exec+0x17e/0xe40

  task:exec-task       state:D pid:211
  Call Trace:
   __schedule+0x1691/0x4b00
   schedule+0xe0/0x2e0
   schedule_preempt_disabled+0x11/0x20
   __mutex_lock+0x6d7/0x2700
   perf_event_exec+0x17e/0xe40
   begin_new_exec+0x1c1e/0x2df0
   load_elf_binary+0x340/0x4af0
   bprm_execve+0x772/0x1400
   do_execveat_common.isra.0+0x3d9/0x540
   __x64_sys_execve+0x8c/0xc0
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

And everyone who needs the exec_update_lock of the task waits with it.
Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") that includes a read of /proc/<pid>/stat:

  task:stat-reader     state:D pid:214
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

The values are gathered in a kernel buffer anyway. So hand that buffer
to perf_read() and copy it out after the mutex has been dropped. What a
read returns goes into a struct on the stack of perf_read() that the
helpers fill in.

Fixes: 2e498d0a74e5 ("perf: Add support for event removal on exec")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 43 +++++++++++++++++++++++++------------------
 1 file changed, 25 insertions(+), 18 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 365fe0e38ae4..45b160eef6f6 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6196,8 +6196,15 @@ static int __perf_read_group_add(struct perf_event *leader,
 	return ret;
 }
 
-static int perf_read_group(struct perf_event *event,
-				   u64 read_format, char __user *buf)
+/* What a read of an event returns, filled in with ctx->mutex held. */
+struct perf_read_buf {
+	size_t	count;		/* room in the buffer of the reader */
+	u64	values[5];	/* a single event */
+	u64	*group_values;	/* PERF_FORMAT_GROUP, allocated */
+};
+
+static int perf_read_group(struct perf_event *event, u64 read_format,
+			   struct perf_read_buf *rb)
 {
 	struct perf_event *leader = event->group_leader, *child;
 	struct perf_event_context *ctx = leader->ctx;
@@ -6226,23 +6233,20 @@ static int perf_read_group(struct perf_event *event,
 
 	mutex_unlock(&leader->child_mutex);
 
-	ret = event->read_size;
-	if (copy_to_user(buf, values, event->read_size))
-		ret = -EFAULT;
-	goto out;
+	rb->group_values = values;
+	return event->read_size;
 
 unlock:
 	mutex_unlock(&leader->child_mutex);
-out:
 	kfree(values);
 	return ret;
 }
 
-static int perf_read_one(struct perf_event *event,
-				 u64 read_format, char __user *buf)
+static int perf_read_one(struct perf_event *event, u64 read_format,
+			 struct perf_read_buf *rb)
 {
 	u64 enabled, running;
-	u64 values[5];
+	u64 *values = rb->values;
 	int n = 0;
 
 	values[n++] = __perf_event_read_value(event, &enabled, &running);
@@ -6255,9 +6259,6 @@ static int perf_read_one(struct perf_event *event,
 	if (read_format & PERF_FORMAT_LOST)
 		values[n++] = atomic64_read(&event->lost_samples);
 
-	if (copy_to_user(buf, values, n * sizeof(u64)))
-		return -EFAULT;
-
 	return n * sizeof(u64);
 }
 
@@ -6278,7 +6279,7 @@ static bool is_event_hup(struct perf_event *event)
  * Read the performance event - simple non blocking version for now
  */
 static ssize_t
-__perf_read(struct perf_event *event, char __user *buf, size_t count)
+__perf_read(struct perf_event *event, struct perf_read_buf *rb)
 {
 	u64 read_format = event->attr.read_format;
 	int ret;
@@ -6291,14 +6292,14 @@ __perf_read(struct perf_event *event, char __user *buf, size_t count)
 	if (event->state == PERF_EVENT_STATE_ERROR)
 		return 0;
 
-	if (count < event->read_size)
+	if (rb->count < event->read_size)
 		return -ENOSPC;
 
 	WARN_ON_ONCE(event->ctx->parent_ctx);
 	if (read_format & PERF_FORMAT_GROUP)
-		ret = perf_read_group(event, read_format, buf);
+		ret = perf_read_group(event, read_format, rb);
 	else
-		ret = perf_read_one(event, read_format, buf);
+		ret = perf_read_one(event, read_format, rb);
 
 	return ret;
 }
@@ -6307,6 +6308,7 @@ static ssize_t
 perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 {
 	struct perf_event *event = file->private_data;
+	struct perf_read_buf rb = { .count = count };
 	struct perf_event_context *ctx;
 	int ret;
 
@@ -6315,9 +6317,14 @@ perf_read(struct file *file, char __user *buf, size_t count, loff_t *ppos)
 		return ret;
 
 	ctx = perf_event_ctx_lock(event);
-	ret = __perf_read(event, buf, count);
+	ret = __perf_read(event, &rb);
 	perf_event_ctx_unlock(event, ctx);
 
+	/* The copy can sleep in a page fault. Don't hold ctx->mutex for it. */
+	if (ret > 0 && copy_to_user(buf, rb.group_values ?: rb.values, ret))
+		ret = -EFAULT;
+
+	kfree(rb.group_values);
 	return ret;
 }
 

-- 
2.53.0

