Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827984;
	b=AUuatpooqVAHxjrby5wP2+3rvkFhV1lsikiJEN0h7VENM2TYW7RXkgh8RgMTB+J2pUB9
	 /AJTZlbreIty4b61bLzCNi5SbVsovOvDVrHX3Tnm+ynqzOihdmDg1BZDqQ8dGP5aCEYAY
	 yFeF8iRvRP8kSRDaRIkRHJUqoXK7HSnowvH8qq7ZONllHHDDCwTyyN6/dVdC6o9wR9MPw
	 GKKjZr1PER97KC+cBEYuu+CKXcudH6yUh7f0JzE60pwO6N6lfiYNDMD1sW851phOmxZmS
	 t/IxdbyIqOMYcnOCBlkqpT33B4NlhrvzNCx4fP/Gww8DE7gv025fEq9IWevp2QKJjOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827984;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	b=WpEpAuqLjC62dECDfMIEZAYtEThF8/mb3i9HN3Ki72Afgnl34g2EAgC9o2hbM9Dr24ah
	 x7PGJn5+NXcjqJk95DFxXPaii5ASrO4OcAYxkT1jd2TjlJHw7lKTFy0B6x06b4UliBm6P
	 ENgeCXty55BwNte+PfBtIxJXHKuSvs1Esdykfn3UP4EdV4vrjQKFNLoHXbFsmnChyW5eT
	 mqpt86IRzrqRD5MnyKFfRK3w/QXQ2W0fbB1mvjbii7ijRrcCiuC9uUEM20LshRkoJKWUY
	 Qa4QmiX0chzR8dSGHFl+4jqPqRy2SL2+4VULqVw+7/T4ca/3Ah5tb4ndmimfHk9XIZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/lGEhXC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FC8606A6AF;
	Wed,  9 Dec 2026 14:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/lGEhXC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F961F00A10;
	Wed,  9 Dec 2026 14:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827984;
	bh=6snUCaPvr4txoEWoQJJS8X/Kcgpa74EOiyjwbhCNkhc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G/lGEhXCrhfAXhlLYjFNw4mDsAd0ElTblNmrhtKBzm/yhi4iIL1LMVcNvZFoLqBmY
	 xf9QOZjAGLAgyvAY9v2cmTjWfLp/ppXZk4Fhf0IXAjB6R0/ZyG5aFB5u+5jg0N1icu
	 l3hacdxwvO/mOIrDVK7KFEPecmBxYMVWjtHZ8BZn+IOv6k5gMeVDO8yElHEI75Mfjm
	 iANuuoZ8bWBUH/Hj9wsvAL9+zBQ+DbBrwxPbXFgeP0nUotrTlwcfHcQ6uGyQex/F+F
	 i9vznnZXZdDoZHsdQ7agkHkaLjDFCDl2AMG8ajrm4c/Ue6sb1NJ8fNjuS+nOlKoiVL
	 ALWrqPVSrTHHw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:46 +0100
Subject: [PATCH RFC v3 03/26] perf: copy counter values after dropping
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
Message-Id: <20261209-work-exec-update_lock-v3-3-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6310; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jCC9Ssmug/rdXrHvQ2/SkKHZciwuTr5yLbo6MUQaKDI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsX2b9vwAutbuiyyxnc4ZQPtWZYoaqZS5tlz
 OkP25NK/haJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrFwAKCRCOsFbVPuyx
 LcA1EADAdwb0fZ9bBisdH4riY26ym3+NFFc/oHnRjENBwpk6xIT2qs7yO2MWTa+PyIbru6R/gH8
 EXF7j5+egXuKQ38OT+Zjemy2kVvY4xb/DhyC5mk3cmjNfbbT6JcPujfTXsrJmrEBfXiCrNx79v7
 3VHJAvZvOIkgZG6xTctRmUBhkHmMzQTu7ppq2oO23JvmPcv00SU0ZnBv7RshRqDxyprIYR6o8J3
 mtF6JhReHUZS+V5JFJsifQTNtC4XnZVqYTKQny5iQuwJpqTmdYgFgqBbWLxlaNHrDeLP7DGSg2s
 kz7upMupNUWPp6f7M5rcif4n+N6q5j3l8LP7adzGjYituU4V6kACgmZei6RmVfgMP9LHyB5oUj2
 z723xEznrbzZLq/rykkooTxX28HFoRiZeiuP5q23t6iUdGkv9cFPsmLF4sfVQEkf6QOactpq2hD
 epvw6eUhromOa32qwhWIJj+TUpnLfP/usk+2pzpOrOsynCmjpJ65305JzBGAR6qkNrI3c09cWbw
 Icdqp+E7e1cc6VrAZYkEl0ILAFTTxpSMZF3pfkNJwuW/EmhGnTf7FZvGxPE1PRJ/tGz2AT1YOmo
 U5y6mEWsuIORs125rA+LntPRSR3Wt0/1GZTHsTLF343YMgwsyGdP2WN1ah7+S30ZFpz1yxJHm3+
 KsC+4nLqC2Hs+cA==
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

