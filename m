Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828008;
	b=Kj5Q3GcYGFklwrk62HU3K+HkMYOpRuJibvveEAY4125tbu/YulIFo/kqcUMNAqyN8blt
	 RHIRAmLs1rUljFxyIJUNfZFZSTXAJKNpD/HjPIfN3OG+YVTANkzzPzdQn3OP36ndUrvch
	 /FotEz6Vm/xPAkcEjpzRQEv9oAG/RxgI5fc0JhN+EejhPShNe8+8OzAkiHvbfcIkYWkAh
	 l1izgMZquYnt9hfjxCZQ8TkJeBRiiBsyZVYWmG9m1R72PzMN8U6PBqTveWLhbkzAxXw5Y
	 FD/gm7LkOOQhjzjfGAVPogOTcuG6AdF0WqrTkwbIw+CekvRD5S1/az8hbaGrQkunacw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828008;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=10zg7s84tg+opYaLRZqAm+z2MlzlvMjoTRP25SWxXto=;
	b=o1gVi4YLZPuzpcetnX1m3NIv0fxNqKnGjHjLOsqkn3XxbGakDgHH5l5V0Ol6Ga6kCEJi
	 p4bCLe3WxCZzSWByHJBHOLMziQH54ImBPe7VmRNsbxQ6aWf1qEpLxVg2ccM/K/EUco4h9
	 KJ4Rg1zdtcrZVzTufT+MsND8P/7IfX9LlP931DwxtkWr5N+iheEnQCW/edtCsVKOmTplb
	 01acjFTNmcbm+xldAGpF4JHosKha5Zo3ZF3tnsiFk9l2/hhSySIGUEx67wzZ0vlQxoHGP
	 UXqZi61RRKAMbsB6/HuYFvnWsjeCA/KL4KuowV7HGak5M+EVEvJB+vIcXbJbOIaGu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/tFrg1m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7092606A6B4;
	Wed,  9 Dec 2026 14:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/tFrg1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC7B1F00A04;
	Wed,  9 Dec 2026 14:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828008;
	bh=10zg7s84tg+opYaLRZqAm+z2MlzlvMjoTRP25SWxXto=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Q/tFrg1mRH/OPvZpQMGnuuMXXZfejyVX0ft/TbQk4+EwRM96mWSB10fBL9uL5q7RE
	 3MoxfkyH4lBwpokOU8rfvlDzFxgngrnkIABCtgASVhdVcivcFKffIuh8tJTWoXS7sB
	 HDraDPyZVv9+QfQ1u3k3nvOzUECt7xmuYaIzMWjMPKD/3OmeINYcyVCV36UTJB2PX+
	 +/QJ5z1Q3i/YeFQlmvp9s+92Q/O8XVhGhg/qdhE1b5qheePXziaatzwGuSl6MoGRob
	 6jq/X3GuYAa9zuxYjO/zQSJ6eexZfoQJyYnpttow/60Kg1V1MwcOeQWctMQxjhIEP8
	 3IbMOLCc+HUiA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:53 +0100
Subject: [PATCH RFC v3 10/26] lsm: add security_bprm_revalidate_files()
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
Message-Id: <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=12580; i=brauner@kernel.org;
 h=from:subject:message-id; bh=NdxWBKC88zArb9290tbiLbv+JqFz2F0eB9bpeTHJOIo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsjbLsNOWr7WCnk3miSn+5Xko+u/93c0gpQ6
 aeGRXtSa6CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrIwAKCRCOsFbVPuyx
 LYrhEACGzoocuopMrsdiaHdwtEC1LnFnbFcWMT6NpohyanSqjXKSOCPX0TuNV92lYY1PT1s5vTt
 WEtulZVhbKsWVpDpiTAh88PmdmO12j1nD5IRDUHpTsE3G5uWQw1MvVcwkI1sOIKatrUiQObZVWx
 BYyMYAHDA0rDbJh7+QA6xIUzpkESaeY4g2crVqeFTR1bdpgZ3HUVb+2ZsQqXbnrZoWUyE1SAYFH
 N0DvTTF53RwoiZuse1Y9ov+7a0RBhV31r4J2LyosTjADO4Vy9pIPBHm1bPSG/FxRchPVFs6NpWO
 Qpr98hspStwVqOLEsQCf3OmQkhCuJCiqycu6tPvCUtVLeM4xxY4kHgtKnu23gPkoxacdAe5a+ii
 Rhp7wUNyF3d3X9CVKKimW1rrRpuoqU7HET+8jEdREd22IFghpbRevMT1cn2N+RHP9HBpT7geRPc
 aixCBMjFMIlZElvVRWLeUfvi0AKDeP1isAmpUHbac/CYG3ewrgZc3I/txQO1AypG2sIbeVXU3Y1
 kTV9CR5JY2yYYZDZqdebkyr9vG9R6zHkg15rktny9HRA2cxKGI4VaHlKNisypg/xn3uumL3p5q6
 S/BEvlC5wLNfDHXIO+TQGKL+fJLlXCbxpGQQhZB94QdHhKldttNaahASlw9B5FJLXs7bW/VE+Ar
 uJnZsWxvl3h6kMw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

SELinux and AppArmor revalidate the controlling terminal and the
inherited files during exec when the security context changes. Files
the new credentials aren't allowed to use are replaced with the null
device or closed and a controlling terminal they aren't allowed to use
is dropped. Currently, they do this from the bprm_committing_creds hook
which begin_new_exec() calls with exec_update_lock held.

Closing a file calls into the filesystem's ->flush() method and that may
block for a long time. For the same reason commit e780259b54e6 ("exec:
do_close_on_exec() before taking exec_update_lock") moved the closing of
close-on-exec files in front of exec_update_lock.

Add a new hook that is called after the close-on-exec files have been
closed and right before exec_mmap() takes exec_update_lock. At that
point we're past the point of no return, all other threads are gone and
the file descriptor table isn't shared anymore. So nobody but the task
itself can install new files or acquire a new controlling terminal until
the new credentials are committed. And nothing between the new hook and
the bprm_committing_creds hook touches the file descriptor table.

LSM audit records take the comm from current. So far the revalidation
ran after the task had been renamed and its denial records carried the
comm of the new program. Keep it that way and rename the task right
before the hook is called. Both happen after would_dump() so a denial
record from its permission check still carries the old comm with the old
credentials. The task_rename tracepoint moves with the rename as it
reads the old name from the task.

The PERF_RECORD_COMM record has to stay where it is though. Events with
enable_on_exec are only enabled by perf_event_exec() and disabled events
don't get the record. So perf record would lose the comm of its
workload. Let __set_task_comm() skip the record for exec and emit it
after perf_event_exec() as before.

Allocate the new exec state before the task is renamed so that only a
fatal signal can fail the exec between the rename and the mm switch.

Note that the new comm is now visible while the task still has its old
mm and that an exec that is killed while it waits for exec_update_lock
dies under the new comm.

The hook has no users yet. SELinux and AppArmor are switched over
separately. Note that bpf lsm programs can attach to it like to any
other LSM hook.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c                     | 85 +++++++++++++++++++++++++++----------------
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  5 +++
 security/security.c           | 31 ++++++++++++++--
 4 files changed, 88 insertions(+), 34 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 87b78fce609d..767ba093f649 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -840,18 +840,15 @@ EXPORT_SYMBOL(read_code);
  * held for writing. The replaced address space is stashed in
  * bprm->old_mm for setup_new_exec() to release outside the lock.
  */
-static int exec_mmap(struct linux_binprm *bprm)
+static int exec_mmap(struct linux_binprm *bprm,
+		     struct task_exec_state *new_state)
 {
-	struct task_exec_state *exec_state __free(put_task_exec_state) = NULL;
+	struct task_exec_state *exec_state __free(put_task_exec_state) = new_state;
 	struct mm_struct *mm = bprm->mm;
 	struct task_struct *tsk;
 	struct mm_struct *old_mm, *active_mm;
 	int ret;
 
-	exec_state = alloc_task_exec_state(bprm->user_ns);
-	if (!exec_state)
-		return -ENOMEM;
-
 	/* Notify parent that we're no longer interested in the old VM */
 	tsk = current;
 	old_mm = current->mm;
@@ -1094,6 +1091,9 @@ static int unshare_sighand(struct task_struct *me)
 /*
  * This is unlocked -- the string will always be NUL-terminated, but
  * may show overlapping contents if racing concurrent reads.
+ *
+ * exec renames the task before perf_event_exec() has enabled the events
+ * that want the new name, so it tells perf itself later.
  */
 void __set_task_comm(struct task_struct *tsk, const char *buf, bool exec)
 {
@@ -1102,7 +1102,8 @@ void __set_task_comm(struct task_struct *tsk, const char *buf, bool exec)
 	trace_task_rename(tsk, buf);
 	memcpy(tsk->comm, buf, len);
 	memset(&tsk->comm[len], 0, sizeof(tsk->comm) - len);
-	perf_event_comm(tsk, exec);
+	if (!exec)
+		perf_event_comm(tsk, false);
 }
 
 /*
@@ -1124,6 +1125,7 @@ static struct file *bprm_identity_file(const struct linux_binprm *bprm)
  */
 int begin_new_exec(struct linux_binprm * bprm)
 {
+	struct task_exec_state *exec_state __free(put_task_exec_state) = NULL;
 	struct task_struct *me = current;
 	struct files_struct *files = NULL;
 	int retval;
@@ -1217,11 +1219,52 @@ int begin_new_exec(struct linux_binprm * bprm)
 	if (bprm->have_execfd)
 		would_dump(bprm, bprm->executable);
 
+	/*
+	 * Allocate the exec state before the task is renamed so that only a
+	 * fatal signal can fail the exec between the rename and the mm
+	 * switch.
+	 */
+	exec_state = alloc_task_exec_state(bprm->user_ns);
+	if (!exec_state) {
+		retval = -ENOMEM;
+		goto out;
+	}
+
+	/*
+	 * Rename the task before the LSMs revalidate the inherited files so
+	 * that their audit records carry the new name.
+	 *
+	 * If the original filename was empty, alloc_bprm() made up a path
+	 * that will probably not be useful to admins running ps or similar.
+	 * Let's fix it up to be something reasonable.
+	 */
+	if (bprm->comm_from_dentry) {
+		struct file *comm_file = bprm_identity_file(bprm);
+
+		/*
+		 * Hold RCU lock to keep the name from being freed behind our back.
+		 * Use acquire semantics to make sure the terminating NUL from
+		 * __d_alloc() is seen.
+		 *
+		 * Note, we're deliberately sloppy here. We don't need to care about
+		 * detecting a concurrent rename and just want a terminated name.
+		 */
+		rcu_read_lock();
+		__set_task_comm(me, smp_load_acquire(&comm_file->f_path.dentry->d_name.name),
+				true);
+		rcu_read_unlock();
+	} else {
+		__set_task_comm(me, kbasename(bprm->filename), true);
+	}
+
+	/* Let LSMs revoke inherited files the new creds may not use. */
+	security_bprm_revalidate_files(bprm);
+
 	/*
 	 * Release all of the old mmap stuff
 	 */
 	acct_arg_size(bprm, 0);
-	retval = exec_mmap(bprm);
+	retval = exec_mmap(bprm, no_free_ptr(exec_state));
 	if (retval)
 		goto out;
 
@@ -1269,29 +1312,8 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	perf_event_exec();
 
-	/*
-	 * If the original filename was empty, alloc_bprm() made up a path
-	 * that will probably not be useful to admins running ps or similar.
-	 * Let's fix it up to be something reasonable.
-	 */
-	if (bprm->comm_from_dentry) {
-		struct file *comm_file = bprm_identity_file(bprm);
-
-		/*
-		 * Hold RCU lock to keep the name from being freed behind our back.
-		 * Use acquire semantics to make sure the terminating NUL from
-		 * __d_alloc() is seen.
-		 *
-		 * Note, we're deliberately sloppy here. We don't need to care about
-		 * detecting a concurrent rename and just want a terminated name.
-		 */
-		rcu_read_lock();
-		__set_task_comm(me, smp_load_acquire(&comm_file->f_path.dentry->d_name.name),
-				true);
-		rcu_read_unlock();
-	} else {
-		__set_task_comm(me, kbasename(bprm->filename), true);
-	}
+	/* The task was renamed before exec_mmap(). Tell perf now. */
+	perf_event_comm(me, true);
 
 	/* An exec changes our domain. We are no longer part of the thread
 	   group */
@@ -1563,6 +1585,7 @@ static struct linux_binprm *alloc_bprm(int fd, struct filename *filename, int fl
 	 * be called:
 	 * - security_bprm_check()
 	 * - security_bprm_creds_from_file()
+	 * - security_bprm_revalidate_files()
 	 * - security_bprm_committing_creds()
 	 * - security_bprm_committed_creds()
 	 */
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index 87d9d06710cb..c1bb7501d530 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -52,6 +52,7 @@ LSM_HOOK(int, 0, vm_enough_memory, struct mm_struct *mm, long pages)
 LSM_HOOK(int, 0, bprm_creds_for_exec, struct linux_binprm *bprm)
 LSM_HOOK(int, 0, bprm_creds_from_file, struct linux_binprm *bprm, const struct file *file)
 LSM_HOOK(int, 0, bprm_check_security, struct linux_binprm *bprm)
+LSM_HOOK(void, LSM_RET_VOID, bprm_revalidate_files, const struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_committing_creds, const struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_committed_creds, const struct linux_binprm *bprm)
 LSM_HOOK(int, 0, fs_context_submount, struct fs_context *fc, struct super_block *reference)
diff --git a/include/linux/security.h b/include/linux/security.h
index 40831fab5470..e1a85b2f7005 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -360,6 +360,7 @@ int security_vm_enough_memory_mm(struct mm_struct *mm, long pages);
 int security_bprm_creds_for_exec(struct linux_binprm *bprm);
 int security_bprm_creds_from_file(struct linux_binprm *bprm, const struct file *file);
 int security_bprm_check(struct linux_binprm *bprm);
+void security_bprm_revalidate_files(const struct linux_binprm *bprm);
 void security_bprm_committing_creds(const struct linux_binprm *bprm);
 void security_bprm_committed_creds(const struct linux_binprm *bprm);
 int security_fs_context_submount(struct fs_context *fc, struct super_block *reference);
@@ -753,6 +754,10 @@ static inline int security_bprm_check(struct linux_binprm *bprm)
 	return 0;
 }
 
+static inline void security_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+}
+
 static inline void security_bprm_committing_creds(const struct linux_binprm *bprm)
 {
 }
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..8fc135e6cf08 100644
--- a/security/security.c
+++ b/security/security.c
@@ -834,6 +834,29 @@ int security_bprm_check(struct linux_binprm *bprm)
 	return call_int_hook(bprm_check_security, bprm);
 }
 
+/**
+ * security_bprm_revalidate_files() - Revalidate open files during exec()
+ * @bprm: binary program information
+ *
+ * Revalidate access to the open file descriptors of a process being
+ * transformed by an execve operation, based on the old credentials pointed to
+ * by @current->cred and the information set in @bprm->cred by the
+ * bprm_creds_for_exec hook.  Files to which access will no longer be granted
+ * may be closed or replaced.  @bprm points to the linux_binprm structure.  This
+ * is called after the point of no return, once the file descriptor table has
+ * been unshared and close-on-exec files have been closed, but before
+ * exec_update_lock is taken, as closing a file may block in the filesystem.
+ * The task has been renamed already, so audit records carry the comm of the new
+ * program.  The controlling tty must not be revalidated here.  A session leader
+ * that loses it hangs up its foreground process group and that has to happen
+ * after the signal handlers have been reset.  Use the bprm_committing_creds
+ * hook for that.
+ */
+void security_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+	call_void_hook(bprm_revalidate_files, bprm);
+}
+
 /**
  * security_bprm_committing_creds() - Install creds for a process during exec()
  * @bprm: binary program information
@@ -842,9 +865,11 @@ int security_bprm_check(struct linux_binprm *bprm)
  * transformed by an execve operation, based on the old credentials pointed to
  * by @current->cred and the information set in @bprm->cred by the
  * bprm_creds_for_exec hook.  @bprm points to the linux_binprm structure.  This
- * hook is a good place to perform state changes on the process such as closing
- * open file descriptors to which access will no longer be granted when the
- * attributes are changed.  This is called immediately before commit_creds().
+ * hook is a good place to perform state changes on the process such as
+ * resetting resource limits.  It is called with exec_update_lock held so it
+ * should not block on a filesystem.  In particular, it must not close files.
+ * Use the bprm_revalidate_files hook for that.  This is called immediately
+ * before commit_creds().
  */
 void security_bprm_committing_creds(const struct linux_binprm *bprm)
 {

-- 
2.53.0

