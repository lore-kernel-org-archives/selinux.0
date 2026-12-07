Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677154;
	b=n9s8VWJ6Zaj7GSyHE4kM96moAo4J53pGoM1DLodHA/iKvQ0cBISpPsGoP4eacFTKuhbZ
	 xF6mLoghEwB9CEzxIZIzgh7iQTvVq1AGt9fM3oGXq5paru5+fASjESEyP+WFyXlAMcMdg
	 FGcJAd2KA4iVyjJ9z2M22+Y7e05CPBvYpkThrYj0SrmsN/2xZQSd4abqEaOFdaM3r2KBE
	 RyJVo55N6WN3FjKRF4fpMzcuOHlkDwV7zT8vYpweobLEkZE3RpmuwDzzviLl2YWHBwOfS
	 +46XAhaKyon3xtJ687NYdL+5X+ow2fd2Qy2TsHE4XQpGNezLP5IguaaVhfKHOgD/nvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677154;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qUCQhR4lSCcx8zi1yYehZHRnpIaaiSX+Wy8XRxInjTU=;
	b=YPjT8A6OsnbwaaIK34lmOChRebvZb2L9HTOac+tUyc+ObIqfBXbW0jT8VbkkrZcci0BS
	 A4uWf4JPdkQ7Vc1GI/eSbsdjJ9Yf0nXy2fbcdhVle5BTaDsanyqY5ySDGdAi0xZpI/RhV
	 eG15/r1HjY44y4fq/b1RTJbUVc7q4fuGHrLGcDye/TLX6dfhGhKcQC77QO9JSxaZ0y7NW
	 YrauLc8FpqRIFLOPZXLTzLhIyVoGJ8oqm8W3ycLQ+jAhOAwgoxqbn/Na+RYK18oBzsCcI
	 kqLiLPB23C2VrdtLy3Q1EK+lb/9L9Iqla/HtjtR0PzTNANjtPPAJGAi6wWQUZyDj2IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2shOe3U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A434C606A31C;
	Mon,  7 Dec 2026 20:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2shOe3U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2D611F0093B;
	Mon,  7 Dec 2026 20:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677154;
	bh=qUCQhR4lSCcx8zi1yYehZHRnpIaaiSX+Wy8XRxInjTU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W2shOe3UtlLkAC3OsQAe8WuI4KWL6CoUTncFWMklLDEIR0UDg3L7AhbCujZwqPzJc
	 xreWnbvvbDxmpeWU1uFFg+kOrHXNdms1WwE4ipPBdS1Y3VtRrVPqIkquCuoWipq72N
	 nCchMamlBzo4pFUolTnrLgHz8I4zew9ohrNNZbC2FrxgHixO6wpJlXrCY/TRdNW2DK
	 R8iixq/dhtMN8gUcu+pl4scG3W5DLviWxmGf4MPFPbh1dXT6Le46fRk5XWWnnNWJoZ
	 xDKvvLSnxiYYeZHWNx4wcXbOLijVyqf1oDX6L0tTtVnbfL/BD+ryQFakZcUCKZc0Ja
	 fIhnUYGXM3UkQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:19 +0100
Subject: [PATCH RFC v2 14/21] exec: drop exec_update_lock after the
 credentials are committed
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
Message-Id: <20261207-work-exec-update_lock-v2-14-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6206; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NEyJ5NrUYEIrbPHawJ4e8ck4WGwHr8M+IF1+GxSnl8w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3RX9GaZ0MJP1rjk4UcXj+hoRodQfTANaef1
 e1PcDp4YEKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0QAKCRCOsFbVPuyx
 LfPoEADVGM3i7xV9ijlzxuY3VbjyIeBmh81ZrNu5o14pehDQSI3UDmnYnFf0TF2VB/2TmcdtjQ0
 dbu/weikV/A80oj1w1NL7Ms9acBB2u6tuqDAxb2Hsp0OELSZiPwUyXXSesLflfhH8naAeVbNsIx
 5y7AE5ulX7Zj7b+imDSHxuQHtjXRBbppBZ7Kl1+uoZPZrXNkAefOFZxgtDU2gZh3aBZOY2zq2Lp
 INcf13PP/9mRnw3zRmSpJyDDkmr10avdPUGyhXW5LWKzEV61yRalhURmMRxJju7MRcu+mqhHvzK
 YFSre9nNaGhHzWIkoUfcPg/GPLakfx/m0eOuF94DkPgtimgpe8gmmd155TOsDJhSHyB/UcnmyQ+
 nJ7p8twUYIlVsennXLfK7B83zDpN8oBYHhAqfYsnb5wgUOVCS6MjOtem5eMftkcryLjOX9TIOZA
 pILZstloYdVcFDECINX3rjhvvgWMmjpRK7dfeewhTay5JA5QyQ9buYGO/QIYMV5xtsEBOizdSuM
 jAj0V9scrrVe3TkD5KidXewNUUT16lis/HE6clcz2wFTEuGCDIaWH7KoSJm/E6nQRvYGma1BkmA
 AG9pCrYzpkfR0GLDNpMGQWzKePRAwmk4tCy+rjPdbB1mZ3KXZI0NIphaQ7SiwFvpi0B/ryqOsfg
 ot3mWkAsAX6CSKA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

exec_update_lock makes sure that nobody who takes it can see the new mm
together with the old credentials. It is taken in exec_mmap() and
currently held until setup_new_exec().

When it was added in commit eea9673250db ("exec: Add exec_update_mutex
to replace cred_guard_mutex") it was dropped at the end of
install_exec_creds(), right after the new credentials were committed and
the LSMs had been told about it. Back then the personality and the mmap
layout were set up before the credentials were committed. They only
ended up between commit_creds() and the unlock when commit df9e4d2c4a53
("exec: Move most of setup_new_exec into flush_old_exec") moved the
credential commit into flush_old_exec() and left the unlock in
setup_new_exec().

Once the mm, the exec state and the credentials are switched and
perf_event_exit_task() has run every reader is checked against the new
credentials. But we still do a bunch of work with exec_update_lock held:

- security_bprm_committed_creds() which is a sleepable hook for bpf lsm
  programs

- installing the execfd which may have to grow the file descriptor table

- the binfmt setting the personality

- arch_pick_mmap_layout() and arch_setup_new_exec()

So drop it right after perf_event_exit_task(). The LSM hooks don't move
relative to commit_creds() and cred_guard_mutex is still held until
setup_new_exec() so nothing changes for ptrace.

While at it, fix the comments that still point to setup_new_exec(). It's
begin_new_exec() that commits the new credentials, changes whether the
task is dumpable and calls perf_event_exit_task().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c            | 39 ++++++++++++++++++++++++---------------
 kernel/events/core.c |  2 +-
 2 files changed, 25 insertions(+), 16 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 29c81c39bc3e..e039313cefee 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -837,8 +837,10 @@ EXPORT_SYMBOL(read_code);
 /*
  * Maps the mm_struct mm into the current task struct.
  * On success, this function returns with exec_update_lock
- * held for writing. The replaced address space is stashed in
- * bprm->old_mm for setup_new_exec() to release outside the lock.
+ * held for writing. begin_new_exec() drops it once the new
+ * credentials are committed. The replaced address space is
+ * stashed in bprm->old_mm for setup_new_exec() to release
+ * outside the exec locks.
  */
 static int exec_mmap(struct linux_binprm *bprm,
 		     struct task_exec_state *new_state)
@@ -1193,8 +1195,8 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	/*
 	 * We have to apply CLOEXEC before we change whether the process is
-	 * dumpable (in setup_new_exec) to avoid a race with a process in userspace
-	 * trying to access the should-be-closed file descriptors of a process
+	 * dumpable to avoid a race with a process in userspace trying to
+	 * access the should-be-closed file descriptors of a process
 	 * undergoing exec(2).
 	 *
 	 * This can block on filesystem ->flush() and ->release() handlers,
@@ -1272,7 +1274,7 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	retval = exec_task_namespaces();
 	if (retval)
-		goto out_unlock;
+		goto out_unlock_exec_update;
 
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
@@ -1322,7 +1324,7 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	retval = set_cred_ucounts(bprm->cred);
 	if (retval < 0)
-		goto out_unlock;
+		goto out_unlock_exec_update;
 
 	/*
 	 * install the new credentials for this executable
@@ -1340,6 +1342,10 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	if (task_exec_state_get_dumpable(me) != TASK_DUMPABLE_OWNER)
 		perf_event_exit_task(me);
+
+	/* The mm, exec state and creds are switched. Let readers back in. */
+	up_write(&me->signal->exec_update_lock);
+
 	/*
 	 * cred_guard_mutex must be held at least to this point to prevent
 	 * ptrace_attach() from altering our determination of the task's
@@ -1358,17 +1364,20 @@ int begin_new_exec(struct linux_binprm * bprm)
 		if (retval < 0) {
 			/* The reference was not consumed. */
 			fput(executable);
-			goto out_unlock;
+			goto out_unlock_cred_guard;
 		}
 		bprm->execfd = retval;
 	}
 	return 0;
 
-out_unlock:
-	up_write(&me->signal->exec_update_lock);
-	if (!bprm->cred)
-		mutex_unlock(&me->signal->cred_guard_mutex);
+out_unlock_cred_guard:
+	/* free_bprm() only unlocks cred_guard_mutex if bprm->cred is set. */
+	mutex_unlock(&me->signal->cred_guard_mutex);
+	return retval;
 
+out_unlock_exec_update:
+	/* bprm->cred is still set so free_bprm() unlocks cred_guard_mutex. */
+	up_write(&me->signal->exec_update_lock);
 out:
 	return retval;
 }
@@ -1410,7 +1419,6 @@ void setup_new_exec(struct linux_binprm * bprm)
 	 * some architectures like powerpc
 	 */
 	me->mm->task_size = TASK_SIZE;
-	up_write(&me->signal->exec_update_lock);
 	mutex_unlock(&me->signal->cred_guard_mutex);
 
 	/* The exec locks are dropped: release the old address space now. */
@@ -1433,9 +1441,10 @@ EXPORT_SYMBOL(finalize_exec);
 
 /*
  * Prepare credentials and lock ->cred_guard_mutex.
- * setup_new_exec() commits the new creds and drops the lock.
- * Or, if exec fails before, free_bprm() should release ->cred
- * and unlock.
+ * begin_new_exec() commits the new creds and setup_new_exec()
+ * drops the lock. If exec fails before the creds are committed
+ * free_bprm() releases ->cred and unlocks. If it fails after
+ * that begin_new_exec() unlocks.
  */
 static int prepare_bprm_creds(struct linux_binprm *bprm)
 {
diff --git a/kernel/events/core.c b/kernel/events/core.c
index a44d00aa2b4b..41f703b98475 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -14911,7 +14911,7 @@ static void perf_event_exit_task_context(struct task_struct *task, bool exit)
  * When a task exits, feed back event values to parent events.
  *
  * Can be called with exec_update_lock held when called from
- * setup_new_exec().
+ * begin_new_exec().
  */
 void perf_event_exit_task(struct task_struct *task)
 {

-- 
2.53.0

