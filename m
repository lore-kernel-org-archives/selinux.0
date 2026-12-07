Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677177;
	b=A5XUyy879UuqTa5RLySv18cV5ZbRBM3fqmkxGZ8ohOmQF+gQeUJYztR/EQCy/wAKp351
	 I7VkbJJtAIHuJxh7t4RxQ4iA6eoby3G6zVHNTkcU4PYk3rF7weM0GqJ+xvgJTPV8tJwPy
	 TEAJJtkGFc2Dx2aSgqLE3w3cYTrFJ924C1X9/bW8MunYgk9ow5y+6FnOzz/Zoj0QBdHZr
	 9i9EYkfK8Vmu3e2VuesB3iMRX6BIuG8Pb6ecScCVXvmab9W6dcgsiS44bT+fTB0rFQyR9
	 wPIxU3U3O11fZ0UaPFFV5swm2q3tKcgMXScgNdtwWjuMXrgqGOJj2XzM+WihnSESTXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677177;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ty6rV0LJG/+r/p0jIsK4QKurHzJ1yZLcYjTLp37GXUE=;
	b=oa5Ct4//F7tOvbyDFG0045Yeg8F1Vuet5e2h1FxscvM6i3WPRuhjZIssZt+GuorqgXjm
	 +6sGnuOK4yQPZo2CHa0mB7ybdCA/5fEnSwS1shiW3edRLKilCGq6g3VM+uldrpst5dzba
	 oT1dfRIYkQutD92k/Vtum/eIVI2dW5Ap2CRkNCQC/vxnD3KI76MTxY/+PnXt93faKvxm2
	 rzYHheBMA0cnC1Wm1CeWaI1j+NWR8dOFvGNg6UAlXg6NMyq1VqIsCUvgdA9v7x9ebUXEd
	 NFn6JwIKQdzwQrk/ZdsKShwkMszQws+4qWoWbrxAzHqx8XQVxI8eY2LafLwT1YUFx7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI9OtJy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA03606A31C;
	Mon,  7 Dec 2026 20:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GI9OtJy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889711F00A06;
	Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677177;
	bh=Ty6rV0LJG/+r/p0jIsK4QKurHzJ1yZLcYjTLp37GXUE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GI9OtJy2Z6zecbuSGGoO7B1FR7bV18kjvEHMXorrmH/cOVuv5Da6Azwd/vXZciyfH
	 2joXttG9HrbA2zlN1t3cxwoKT72/TwZ2vOp8xryN71S1uR48CfowQhhh7HZ3oMTqIm
	 8YYcl/J5MHuIx6Lnb2ssh+UtuEQi3ZqqNgBxYkga5rBCaUEfE2B8+mhJJpgJtJAxdp
	 dKmSNWYYGYvJ3oHrNuBKWpz86te/mWRcMR3Cn2aEq8e7Zl/cf9Ba3OYXlcoJow3ogl
	 WHwHo6n7ScKv2iWMwh7RS3PRVaM3rcF05oW8b7oxwSff3wTA8jgVmpeyK/apNxBxxr
	 6MskSJuGEylug==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:25 +0100
Subject: [PATCH RFC v2 20/21] vfork: wake up the parent once the child has
 left the mm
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
Message-Id: <20261207-work-exec-update_lock-v2-20-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=5379; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NwPYjRUbIIMagGTBd0MrbkO8PeoxAynihBf2+2G5UKg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3b/AiPDqDSyuW/5zhO2zRsHtihxOwXIj7AI
 8PaH5fsFUqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2wAKCRCOsFbVPuyx
 LfHZD/0Wo8F4yAm6upyF2hzl5zly4rY3tLSOuFk3YDKWy4V39nr5mJ94uidO1JObLG3YXYbgCAx
 AHjCEqjD1dppXiTtEamsvOGtGjd9Nnct+02dq1Kc6ltq2T564fA+C/OBYLTHKuspuQLursxmiPq
 pZUblDLoX6nKDrrZnBhBj3VPTouu2finoFuSLX2Lrm8xTiOh3Uqozq6rnSaC58c8FeYeVcFv2lV
 1JE70Ov9A2YHbzX2Jypb8CLInpc4dc8Va79Mwe743kloebkIaDan9xqlH52Qg8pJXrwCjU31iFw
 3Xh4414klGCKcGof497eOBGU3Y/U/HkH1re7C57XDpsjoDFPrlDdZBLT9Km4Np1Ycd1WxjhRDKK
 OYgSCztTBwe1xQ7wvfHhTwTFzc4aQCisikq6zF1zxjmxe9O+FZox9wjK6pClVS1Pqfyqm3+SJzF
 KtZhgMVNamN4cpszgn2nCHAcF0DnhMKLQGJwi/LxiuBn4gxj6krLkYkwwVaivTv90GLBnlcJbKL
 YIlElTZIEDEdPSl296A8eciol/Rx66WjBeW1nq0V/yYqyB7ce+Mh2iTjt/EE9YpTe4q9cTagxM9
 s8ONWQEaVs3op4nSZ85nBxyQDf8Vm9Mg1s9S98IesBP6eDVTod8pKR3U1Tyob6WaLGCA2jlNGm0
 XVQ/qjna9U1q+TA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A task that called vfork() sleeps until the child has released the mm in
mm_release(). But exec_mmap() releases the old mm, then waits for
exec_update_lock and only then switches to the new mm. And exit_mm()
releases the mm and only then drops it. So the parent is woken up while
the child is still on its mm.

It wasn't meant to be that way. When mm_release() was added in 2.2 it
was called after the task had been switched away from the mm. exec only
moved it in front of the switch in 2.5.56 because deactivate_mm() and
the write to the child tid address need the old mm (cf. [1]).

The release has to stay where it is as it can sleep in a page fault for
as long as userspace likes. So take the wakeup out of mm_release(). Wake
up the parent in exec_mmap() once the task has switched to its new mm
and in exit_mm() once it has dropped the mm.

While at it, fix the comment above mm_release(). It hasn't been called
after the mm was removed from the task since 2.5.56.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/history/history.git/commit/?id=03a85f8e25d52e15112eb5e146e2766337217ed5

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c                |  3 ++-
 include/linux/sched/mm.h |  4 +++-
 kernel/exit.c            |  7 ++++++-
 kernel/fork.c            | 24 ++++++++++++++----------
 4 files changed, 25 insertions(+), 13 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 1def3165fa51..3cedcbdfedb1 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -851,7 +851,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	struct mm_struct *old_mm, *active_mm;
 	int ret;
 
-	/* Notify parent that we're no longer interested in the old VM */
 	tsk = current;
 	old_mm = current->mm;
 	/* Clean up futexes and release the mm */
@@ -894,6 +893,8 @@ static int exec_mmap(struct linux_binprm *bprm,
 		mmdrop_lazy_tlb(active_mm);
 	}
 	futex_exec_done(tsk);
+	/* We've left the old mm so a vfork() parent can run again. */
+	complete_vfork_done(tsk);
 	return 0;
 }
 
diff --git a/include/linux/sched/mm.h b/include/linux/sched/mm.h
index d7c6a942aa7e..2adfba621713 100644
--- a/include/linux/sched/mm.h
+++ b/include/linux/sched/mm.h
@@ -158,9 +158,11 @@ extern struct mm_struct *mm_access(struct task_struct *task, unsigned int mode);
 
 /*
  * Remove the current tasks stale references to the old mm_struct on exit() and
- * exec(). Cleans up futexes as well.
+ * exec(). Cleans up futexes as well. A parent that sleeps in vfork() is only
+ * woken up by complete_vfork_done() once the task has left the mm.
  */
 extern void mm_exit_exec_release(struct task_struct *, struct mm_struct *);
+void complete_vfork_done(struct task_struct *tsk);
 
 #ifdef CONFIG_MEMCG
 extern void mm_update_next_owner(struct mm_struct *mm);
diff --git a/kernel/exit.c b/kernel/exit.c
index 38de318a07aa..6120f0dc3b17 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -554,8 +554,11 @@ static void exit_mm(void)
 	struct mm_struct *mm = current->mm;
 
 	mm_exit_exec_release(current, mm);
-	if (!mm)
+	if (!mm) {
+		/* kthread_stop() waits for this. */
+		complete_vfork_done(current);
 		return;
+	}
 
 	sched_cache_exit_mm(current);
 
@@ -579,6 +582,8 @@ static void exit_mm(void)
 	enter_lazy_tlb(mm, current);
 	local_irq_enable();
 	task_unlock(current);
+	/* We've left the mm so a vfork() parent can run again. */
+	complete_vfork_done(current);
 	mm_update_next_owner(mm);
 	mmput(mm);
 	if (test_thread_flag(TIF_MEMDIE))
diff --git a/kernel/fork.c b/kernel/fork.c
index 6d7ca36f2611..7981e9e14c84 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -1412,10 +1412,21 @@ struct mm_struct *mm_access(struct task_struct *task, unsigned int mode)
 	return mm;
 }
 
-static void complete_vfork_done(struct task_struct *tsk)
+/**
+ * complete_vfork_done - wake up whoever waits for @tsk in vfork()
+ * @tsk: task that execs or exits
+ *
+ * A parent that sleeps in vfork() must not run before the child is off its
+ * mm. So this is called once @tsk has switched to its new mm in exec or has
+ * dropped its mm in exit. kthread_stop() uses this completion as well.
+ */
+void complete_vfork_done(struct task_struct *tsk)
 {
 	struct completion *vfork;
 
+	if (!tsk->vfork_done)
+		return;
+
 	task_lock(tsk);
 	vfork = tsk->vfork_done;
 	if (likely(vfork)) {
@@ -1449,8 +1460,8 @@ static int wait_for_vfork_done(struct task_struct *child,
  * mmput is called whenever we stop holding onto a mm_struct,
  * error success whatever.
  *
- * mm_release is called after a mm_struct has been removed
- * from the current process.
+ * mm_release is called when the current process is about to
+ * leave a mm_struct in exec or in exit. It's still on it.
  *
  * This difference is important for error handling, when we
  * only half set up a mm_struct for a new process and need to restore
@@ -1482,13 +1493,6 @@ static void mm_release(struct task_struct *tsk, struct mm_struct *mm)
 		}
 		tsk->clear_child_tid = NULL;
 	}
-
-	/*
-	 * All done, finally we can wake up parent and return this mm to him.
-	 * Also kthread_stop() uses this completion for synchronization.
-	 */
-	if (tsk->vfork_done)
-		complete_vfork_done(tsk);
 }
 
 void mm_exit_exec_release(struct task_struct *tsk, struct mm_struct *mm)

-- 
2.53.0

