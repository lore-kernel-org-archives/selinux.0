Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677110;
	b=ZQChb/Hxogi8Bz6UoFCWmX9muXAV7p97UZ6ObVMwekuHffnCwNBS8GYuCaqF1Ri1A9aC
	 4vvBQC33jHbqHKBBn7LSHCGycofncOAl1R4ULSktzwa0lo2oWhwDqhhK6yeS1N5ALbqLo
	 wXJacXDvpa+gLgtMT1DUCqgMAVgJUNoDNS6YBZGdd8bC3OBqnQzIwZKme7WWwEmDkIdk4
	 UNENnES+bHpd+7kupkwwyaOhHlPh4bqjJb20QfgXhtCj7wzJ8egCA/HuYTAjbB/zmdw3R
	 eHvt3miKXnmfSzI6BPH8Ggu6P1hzdnsHBbrfLeARtTMQ71wWyiF9NF8E17tpYYsMx5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677110;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3iY+VZ4BUO+Bu8JCgmv+toUSV8d/7DClWXClzdo60tw=;
	b=sfVa9BIj8uqyOtwCbJogLkarl0exzgZuabWX7RcquKlfnl/vmXi0eh2fw5f1mHh2NFu+
	 2e56iXBZ8Hs2SPdyzI5zqfckUuxsNgDFrNoexwyt6nI3XNd1RdxtW+/QoGUmwB5bFnFzN
	 h1LGbV5S1Yo7LJJW2Iy0MaxRbrVh2zYDmipPZrVioabF/fHJIlVe+g/Y8XNvcNJHMfI0o
	 taWtT5WwTZf2GMyII0WCy+rD6aI5QjDwrHyueBct9U7d9yoJSmbVjr7+curiS7Tv2JE5O
	 RbP4APVAKOeCUMdT9CEYWNA0pHvl2VukYFiRZKfRLXXYCvfI6Pgy/zWXerzDfILmhoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiPJTHJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA3E606A31C;
	Mon,  7 Dec 2026 20:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HiPJTHJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 783441F00936;
	Mon,  7 Dec 2026 20:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677110;
	bh=3iY+VZ4BUO+Bu8JCgmv+toUSV8d/7DClWXClzdo60tw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=HiPJTHJ8jZ4IXGiZnIEK+0dy0hy/FvWIMPAnUbIJGyW4HuHLHrSup5TOiU1OcRvs1
	 x9O+EpOXsZQL0va3as3RlBEXYoW2QzvPPOJjnpaqZogex/0LnB7tEnZ2az0LlqAQKG
	 DLVFX7EibjIwDLxMYZrVHkj4I8PCcZ2f3iI7RYr+zolBMJTkGV3n28kXQ/NqMSZrhl
	 hPxozMNWar8rBVezxyZLyFv7gaQGKLSwvXniS0M83Kzpe7QcRd9YIhUiLzjeboyyC/
	 uAnenNZXf6KQfg63BnImc53Zi52ENTQgol6Y/pj1IpnaJeksRxE7eh3rr9/oO6ZXwH
	 h7rRS+o0J+lUA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:09 +0100
Subject: [PATCH RFC v2 04/21] perf: look up address filter files without
 ctx->mutex held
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
Message-Id: <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=13383; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xP2XUqMYU5X2TFhUdKzvif4AXNvYUKgJKc3BHrC8cUE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3BnS+kCdsLzCwPb429Q16Sj5wFL9SWg0xWS
 tpT5Fjem8+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdwQAKCRCOsFbVPuyx
 LbmuD/wPIsKalLjVBYQOOZbVh5kTO9TA9OA/rsO3v2jYKfJabeMdfr+bZ6wfx8epPO0aIgOY/q/
 I07NWjt96oSjHMmNsi+OM2yfqv7A+1PQ0ocwLgh3ym+Qq6CNxqm/qTKrbfOalC5S1kTD4mkBl/w
 hd8mu9KSrvh1n3ozo0LrOjUX0S/SjG2TM8yOPHYKyqB8ZuPJEQ5LuCH+LfmyA+sCgV7J0hIDe0c
 BZERBtWKl4DF+3H5UGKKz1XnIECjMpDbfE/ne1enP2oe2vFG5Yf6D20pWM8NOVouTVBoU2roP/m
 SxvFqCTEu5RRVHA7PC6g5rpr5MjjkHWQLA6m3BTx0KL7PTBikAlbyplbD91fpxpDv2fm2Rv9FVN
 L/cJQZlnmEUjFk8P6BE1lQ5BszjswanulxA6OxIWFB5W6cuXDWWaQitrpOJnjaIVnypQKlA2vEJ
 5a8ItuF4k073hREkP5LUqYmFLJTUfxgZlCsXJEyvX1mcvjj0JKvagbjt1IS2T3HDZ+30k2CPcaS
 yW+7NjpQSTrQTMhPbNkqcVbsUzA527xUHR0Dh2C4RYEd4uVANOHI5CipakYgA6sKuSOy56fTCM4
 cNnkuSCrREv+CTB1Im/gplD3w/mZzKVXlpk4s99kCgzvLiv8cz9VWafVG70DYGp//DxlH6IyVlN
 /xK91x/ngJOdV4Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

From: Peter Zijlstra <peterz@infradead.org>

Christian Brauner <brauner@kernel.org> says:

Peter posted this as a diff without a commit message (cf. [1]). So the
commit message is mine. What I changed in his diff is listed at the end.

PERF_EVENT_IOC_SET_FILTER parses the address filters with the mutex of
the event's context held. A filter can name a file and the parser looks
that file up with kern_path(). So the mutex is held for as long as the
lookup takes and on a FUSE filesystem it's the caller who decides how
long that is.

perf_event_exec() takes that mutex with exec_update_lock held. So an
exec of the task the event counts for hangs past the point of no return
until the lookup is done and can't be killed. And everyone who needs the
exec_update_lock of the task waits with it.

It gets worse. Since commit 6255da28d4bb ("proc: protect
ptrace_may_access() with exec_update_lock (FD links)") looking up
/proc/<pid>/exe takes the exec_update_lock of the task. So with such a
file in a filter the ioctl takes the two locks the other way round:

  WARNING: possible circular locking dependency detected
  ------------------------------------------------------
  perf-addr-filte/113 is trying to acquire lock:
  (&sig->exec_update_lock){++++}-{4:4}, at: call_proc_get_link+0x4f/0x110

  but task is already holding lock:
  (&ctx->mutex){+.+.}-{4:4}, at: perf_event_ctx_lock_nested+0xb2/0x200

         CPU0                    CPU1
         ----                    ----
    lock(&ctx->mutex);
                                 lock(&sig->exec_update_lock);
                                 lock(&ctx->mutex);
    rlock(&sig->exec_update_lock);

and an exec of the task deadlocks with it:

  task:exec-task       state:D pid:114
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   __mutex_lock+0x7bf/0x11f0
   perf_event_exec+0xb9/0x640
   begin_new_exec+0x622/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:paf-setter      state:D pid:116
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x186/0x5f0
   down_read_killable+0x78/0x1b0
   call_proc_get_link+0x4f/0x110
   proc_pid_get_link+0x3c/0x70
   pick_link+0x52b/0x640
   step_into_slowpath+0x16a/0x3a0
   path_lookupat+0x169/0x2e0
   filename_lookup+0x124/0x230
   kern_path+0x2c/0x50
   _perf_ioctl+0xbd9/0xea0
   perf_ioctl+0x50/0x90
   __x64_sys_ioctl+0xb4/0x100
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Note that the filter never contains a procfs file. kern_path() follows
/proc/<pid>/exe to the binary and the parser wants a regular file. IOW,
procfs is only walked through and exec_update_lock is taken in the
middle of that walk.

The parser doesn't need the mutex. So parse the filters in perf_ioctl()
before the mutex is taken and only validate and install them with the
mutex held. The filter of a tracepoint doesn't need the mutex either. So
set it from there as well instead of dropping the mutex for it in the
middle of the ioctl.

The parser bumped the event's count of file based filters as it went
along and looked at event->ctx->task. Count the file based filters when
the new filters are installed and test PERF_ATTACH_TASK instead.

This also makes the count exact. It was only ever reset when a set of
filters was refused. So once an event had a file based filter every
later set took the mmap lock of the task and for a task without an mm
the new ranges were never written.

I fixed four things in Peter's diff:

- perf_event_set_filter() checks has_addr_filter() again before it
  calls ->addr_filters_validate(). Only intel_pt and coresight have that
  method so every other event ended up calling a NULL pointer.

- perf_addr_filters_splice() uses list_splice_init(). perf_ioctl() frees
  what is left on its list after the ioctl and with list_splice() that
  was the filters that had just been installed.

- perf_event_is_tracing() is only declared with CONFIG_EVENT_TRACING.

- perf_ioctl() reads event->attach_state with READ_ONCE().
  perf_event_itrace_started() updates it without ctx->mutex.

I also rebased it on top of commit 037a68742191 ("perf/core: Check
perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER") and carried the check
over to where the filter of a tracepoint is set now.

[1]: https://lore.kernel.org/r/20261127091852.GD83911@noisy.programming.kicks-ass.net

Fixes: 6255da28d4bb ("proc: protect ptrace_may_access() with exec_update_lock (FD links)")
Cc: stable@vger.kernel.org
Suggested-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Co-developed-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/events/core.c | 150 ++++++++++++++++++++++++++-------------------------
 1 file changed, 76 insertions(+), 74 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 45b160eef6f6..68574a7ac68f 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6643,16 +6643,24 @@ static inline bool is_perf_file(struct fd f)
 
 static int perf_event_set_output(struct perf_event *event,
 				 struct perf_event *output_event);
-static int perf_event_set_filter(struct perf_event *event, void __user *arg);
+static int perf_event_set_filter(struct perf_event *event, struct list_head *filters);
 static int perf_copy_attr(struct perf_event_attr __user *uattr,
 			  struct perf_event_attr *attr);
 static int __perf_event_set_bpf_prog(struct perf_event *event,
 				     struct bpf_prog *prog,
 				     u64 bpf_cookie);
 
-static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned long arg)
+struct perf_ioctl_ctx {
+	unsigned int cmd;
+	unsigned long arg;
+	struct list_head filters;
+};
+
+static long _perf_ioctl(struct perf_event *event, struct perf_ioctl_ctx *ctx)
 {
 	void (*func)(struct perf_event *);
+	unsigned long arg = ctx->arg;
+	unsigned int cmd = ctx->cmd;
 	u32 flags = arg;
 
 	if (event->state <= PERF_EVENT_STATE_REVOKED)
@@ -6703,7 +6711,7 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
 	}
 
 	case PERF_EVENT_IOC_SET_FILTER:
-		return perf_event_set_filter(event, (void __user *)arg);
+		return perf_event_set_filter(event, &ctx->filters);
 
 	case PERF_EVENT_IOC_SET_BPF:
 	{
@@ -6762,10 +6770,23 @@ static long _perf_ioctl(struct perf_event *event, unsigned int cmd, unsigned lon
 	return 0;
 }
 
+#ifdef CONFIG_EVENT_TRACING
+static inline bool perf_event_is_tracing(struct perf_event *event);
+#endif
+static void free_filters_list(struct list_head *filters);
+static int
+perf_event_parse_addr_filter(int event_node, bool event_task, char *fstr,
+			     struct list_head *filters);
+
 static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 {
 	struct perf_event *event = file->private_data;
 	struct perf_event_context *ctx;
+	struct perf_ioctl_ctx ic = {
+		.cmd = cmd,
+		.arg = arg,
+		.filters = LIST_HEAD_INIT(ic.filters),
+	};
 	long ret;
 
 	/* Treat ioctl like writes as it is likely a mutating operation. */
@@ -6773,10 +6794,38 @@ static long perf_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	if (ret)
 		return ret;
 
+	if (cmd == PERF_EVENT_IOC_SET_FILTER) {
+		int cpu = READ_ONCE(event->cpu);
+		int node = cpu == -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
+		bool task = READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;
+		char *filter_str __free(kfree) =
+			strndup_user((void __user *)arg, PAGE_SIZE);
+
+		if (IS_ERR(filter_str))
+			return PTR_ERR(filter_str);
+
+#ifdef CONFIG_EVENT_TRACING
+		if (perf_event_is_tracing(event)) {
+			ret = perf_allow_kernel();
+			if (ret)
+				return ret;
+
+			return ftrace_profile_set_filter(event, event->attr.config,
+							filter_str);
+		}
+#endif
+		ret = perf_event_parse_addr_filter(node, task, filter_str,
+						   &ic.filters);
+		if (ret)
+			return ret;
+	}
+
 	ctx = perf_event_ctx_lock(event);
-	ret = _perf_ioctl(event, cmd, arg);
+	ret = _perf_ioctl(event, &ic);
 	perf_event_ctx_unlock(event, ctx);
 
+	free_filters_list(&ic.filters);
+
 	return ret;
 }
 
@@ -12008,9 +12057,8 @@ void perf_bp_event(struct perf_event *bp, void *data)
  * Allocate a new address filter
  */
 static struct perf_addr_filter *
-perf_addr_filter_new(struct perf_event *event, struct list_head *filters)
+perf_addr_filter_new(int node, struct list_head *filters)
 {
-	int node = cpu_to_node(event->cpu == -1 ? 0 : event->cpu);
 	struct perf_addr_filter *filter;
 
 	filter = kzalloc_node(sizeof(*filter), GFP_KERNEL, node);
@@ -12053,8 +12101,17 @@ static void perf_addr_filters_splice(struct perf_event *event,
 	raw_spin_lock_irqsave(&event->addr_filters.lock, flags);
 
 	list_splice_init(&event->addr_filters.list, &list);
-	if (head)
-		list_splice(head, &event->addr_filters.list);
+	event->addr_filters.nr_file_filters = 0;
+
+	if (head) {
+		struct perf_addr_filter *filter;
+
+		list_splice_init(head, &event->addr_filters.list);
+		list_for_each_entry(filter, &event->addr_filters.list, entry) {
+			if (filter->path.dentry)
+				event->addr_filters.nr_file_filters++;
+		}
+	}
 
 	raw_spin_unlock_irqrestore(&event->addr_filters.lock, flags);
 
@@ -12204,7 +12261,7 @@ static const match_table_t if_tokens = {
  * Address filter string parser
  */
 static int
-perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
+perf_event_parse_addr_filter(int event_node, bool event_task, char *fstr,
 			     struct list_head *filters)
 {
 	struct perf_addr_filter *filter = NULL;
@@ -12231,7 +12288,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
 		/* filter definition begins */
 		if (state == IF_STATE_ACTION) {
-			filter = perf_addr_filter_new(event, filters);
+			filter = perf_addr_filter_new(event_node, filters);
 			if (!filter)
 				goto fail;
 		}
@@ -12317,7 +12374,7 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 				 * different processes.
 				 */
 				ret = -EOPNOTSUPP;
-				if (!event->ctx->task)
+				if (!event_task)
 					goto fail;
 
 				/* look up the path and grab its inode */
@@ -12328,11 +12385,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 
 				ret = -EINVAL;
 				if (!filter->path.dentry ||
-				    !S_ISREG(d_inode(filter->path.dentry)
-					     ->i_mode))
+				    !S_ISREG(d_inode(filter->path.dentry)->i_mode))
 					goto fail;
-
-				event->addr_filters.nr_file_filters++;
 			}
 
 			/* ready to consume more filters */
@@ -12361,9 +12415,8 @@ perf_event_parse_addr_filter(struct perf_event *event, char *fstr,
 }
 
 static int
-perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
+perf_event_set_filter(struct perf_event *event, struct list_head *filters)
 {
-	LIST_HEAD(filters);
 	int ret;
 
 	/*
@@ -12375,71 +12428,20 @@ perf_event_set_addr_filter(struct perf_event *event, char *filter_str)
 	if (WARN_ON_ONCE(event->parent))
 		return -EINVAL;
 
-	ret = perf_event_parse_addr_filter(event, filter_str, &filters);
-	if (ret)
-		goto fail_clear_files;
+	if (!has_addr_filter(event))
+		return -EINVAL;
 
-	ret = event->pmu->addr_filters_validate(&filters);
+	ret = event->pmu->addr_filters_validate(filters);
 	if (ret)
-		goto fail_free_filters;
+		return ret;
 
 	/* remove existing filters, if any */
-	perf_addr_filters_splice(event, &filters);
+	perf_addr_filters_splice(event, filters);
 
 	/* install new filters */
 	perf_event_for_each_child(event, perf_event_addr_filters_apply);
 
-	return ret;
-
-fail_free_filters:
-	free_filters_list(&filters);
-
-fail_clear_files:
-	event->addr_filters.nr_file_filters = 0;
-
-	return ret;
-}
-
-static int perf_event_set_filter(struct perf_event *event, void __user *arg)
-{
-	int ret = -EINVAL;
-	char *filter_str;
-
-	filter_str = strndup_user(arg, PAGE_SIZE);
-	if (IS_ERR(filter_str))
-		return PTR_ERR(filter_str);
-
-#ifdef CONFIG_EVENT_TRACING
-	if (perf_event_is_tracing(event)) {
-		ret = perf_allow_kernel();
-		if (!ret) {
-			struct perf_event_context *ctx = event->ctx;
-
-			/*
-			 * Beware, here be dragons!!
-			 *
-			 * the tracepoint muck will deadlock against ctx->mutex,
-			 * but the tracepoint stuff does not actually need it.
-			 * So temporarily drop ctx->mutex. As per
-			 * perf_event_ctx_lock() we already have a reference on
-			 * ctx.
-			 *
-			 * This can result in event getting moved to a different
-			 * ctx, but that does not affect the tracepoint state.
-			 */
-			mutex_unlock(&ctx->mutex);
-			ret = ftrace_profile_set_filter(event,
-							event->attr.config,
-							filter_str);
-			mutex_lock(&ctx->mutex);
-		}
-	} else
-#endif
-	if (has_addr_filter(event))
-		ret = perf_event_set_addr_filter(event, filter_str);
-
-	kfree(filter_str);
-	return ret;
+	return 0;
 }
 
 /*

-- 
2.53.0

