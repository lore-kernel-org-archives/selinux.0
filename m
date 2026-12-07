Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677137;
	b=P/37G1zz8QsZBqv5WTk7i4MMYsJEt1lQw8HAFvsqkO7rKwdW1JaPtaLeneZbKg7B1y9V
	 qvZPJzzYdrlNVj+76AZmzEKXwj48irflU+ty13Vgp8S0Z05Ibngr0wVbR0w25yEsbp7G9
	 wk0zVbPGuN5k2rKa9VybCD2w7p+853bksjGHUeyvsmMGbI3nkDEWeVsl6zfIb+I4N9RQc
	 oiTyhJ0jSJbAG2eztWOYJzQVKlS/HRei4c7rdwgOGq+162uWlkfneQaAB7AiWnE5/pmXe
	 fJLkoaYAvQrIuIf+XdvtK4P7xpulTj0TWsoJR3rmDc1utor01iPLGMVU2o0pJl+94AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677137;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Hkx7Qzga7HLPaR9yR0aI7T7ABUnIDYTwrFPeFisnYto=;
	b=O+vv97mee3MfIYRTtUq9qS8jKpd3RnOA+9Dp40p8sYtxQTC/l0tQhOoNPxB//kUOPCOf
	 TVhE2BFAhGY4L+Ql2jcAjhS68nXWufvqEkJhaKNyrh1UhP2LEtiYPF9pBODg8yR89egSB
	 NMM3u8hSzYTlLjfEuGacMpxYLcCJkdlh58aoFjnwUL61kkr+NYjwyPSm3cyfc8tWkxtH2
	 qQLItErXcZnhnTvK6MaWKfhqQyK2u7GQ8QAQA93CGPpxZukvXbtxG1W2reHWEvoF8V09z
	 kltpXn9uREDXi4zf8btrMQlmVhrSZYXRvZxW3H3GCEOw1DCxAgSr9GtwcSNSF4K1wrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiSkz5RH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97785606A31C;
	Mon,  7 Dec 2026 20:58:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JiSkz5RH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57E11F00936;
	Mon,  7 Dec 2026 20:58:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677137;
	bh=Hkx7Qzga7HLPaR9yR0aI7T7ABUnIDYTwrFPeFisnYto=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JiSkz5RHg0y/0tl+iHp5W1f80dMfJv4K0SUFJ3VakhQ1V+pzuG9PRYaF5usblbgBj
	 fvxe5L0lDlqxoCiYCYJC3ntOGGnzE6V82w3DZPR9wDp6JHmFKrbMCRciSjaCzy3Yfz
	 uVTH/veA90FU1diJI5NV7eE56dGskupFXzBTxEkBfzN3bUjtKG0zpRZsEb8LWSk3kj
	 Ejwjg43jCdp4aJCURkniU3lkNe1qaGtx2x+fqrMavIn/5o+C47/AHAaYyJ6OfwufQ6
	 2YaxEjd5Do6dFUyfDgXqFhv8DsHPkDCBesab2+xm01rDnrAI89ivEA6velUtMN/1kw
	 Y08SkjqDau/YA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:15 +0100
Subject: [PATCH RFC v2 10/21] lsm: add security_bprm_revalidate_files()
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
Message-Id: <20261207-work-exec-update_lock-v2-10-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12036; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+H0eaKW1DTKxUzu50OjXaisQDoK/VQKQKX3zgkuHOhU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3LAYSMR1CXRNTFUFnAvb1FEm4dButoWKGij
 KrN9EfLD7aJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdywAKCRCOsFbVPuyx
 LUSTD/9+orszEecnmoh/yVnTmlCBfEyOv6kuQUzfITdIyt3sMJxm4uYDTLE6TMI/scPAjzDGp0V
 C2GlXOev+byfF8KnAkuuEB4eKOEt1rEqsC5x0mXM7GrMTu7V9E9XHd8ymFf7KbDgpVwUZkHzp0k
 hghoM/SmGiuGx1a5DAQft9qzyNZnq1TXQw4VTH+/OTcr5UEt1IQOGHIMMVOdI9tPoRfbHWFXSY2
 0VgRKdlMz5gTq8sXfZq7eFzy5UQv/Y5NeVsD0AItJC5FK6lDLCl3QzD9f1FgBZlXq6hVR7QPVdI
 ih1PxrqGvJL3HPYmYrNxwmMR0nMDnBEI/j+h7MRXcam4kpNmrtHh6ODbeJ7tHES5ttU1a2wgcTO
 mSeEicOiRBmxlvgmCacePu39T4sOsdMTLvHRQ1THplWK0AHdZ1rcdadkM3ao6lbzwyZoNAPyKUA
 Ss02IqYr4gugb92CwjMDFbKvvreeoi5lRmk8cwTht/Tod23oluj74tWCY3D1aQbzY9FtQVJU3+T
 46PeVbsYQsLr34XnZ0HJ5E+AbahNAOMN03N31I3FmGLwTtCvx9W59uxaS/bBNsw0uV3C0n0Ex+8
 Fk6rWHzjiDqiO+AA/br2MLOyMSc0CRfc6HZQfUpRVhlPDlQ8p4pi8vu87RZ1oNQv15jV53aBwGu
 yradg+KKAUqZibA==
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
 fs/exec.c                     | 84 +++++++++++++++++++++++++++----------------
 include/linux/lsm_hook_defs.h |  1 +
 include/linux/security.h      |  5 +++
 security/security.c           | 28 +++++++++++++--
 4 files changed, 84 insertions(+), 34 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 87b78fce609d..29c81c39bc3e 100644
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
index c50f833d55a6..79e8c2fe6329 100644
--- a/security/security.c
+++ b/security/security.c
@@ -834,6 +834,26 @@ int security_bprm_check(struct linux_binprm *bprm)
 	return call_int_hook(bprm_check_security, bprm);
 }
 
+/**
+ * security_bprm_revalidate_files() - Revalidate open files during exec()
+ * @bprm: binary program information
+ *
+ * Revalidate access to the controlling tty and the open file descriptors of a
+ * process being transformed by an execve operation, based on the old
+ * credentials pointed to by @current->cred and the information set in
+ * @bprm->cred by the bprm_creds_for_exec hook.  Files to which access will no
+ * longer be granted may be closed or replaced.  @bprm points to the
+ * linux_binprm structure.  This is called after the point of no return, once
+ * the file descriptor table has been unshared and close-on-exec files have been
+ * closed, but before exec_update_lock is taken, as closing a file may block in
+ * the filesystem.  The task has been renamed already, so audit records carry
+ * the comm of the new program.
+ */
+void security_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+	call_void_hook(bprm_revalidate_files, bprm);
+}
+
 /**
  * security_bprm_committing_creds() - Install creds for a process during exec()
  * @bprm: binary program information
@@ -842,9 +862,11 @@ int security_bprm_check(struct linux_binprm *bprm)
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

