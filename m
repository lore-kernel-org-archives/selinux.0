Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828015;
	b=j/4v2ID6IIHvPpqf6tQsdZEMj5s7bZs+XxI+6K6pfYqUxbF1PqzXpuxir905HOdMs29e
	 UVnbLjs7uJKcXXTtm5FwqAlCB0cdfwImg1ihp9XNescF4K1o9tJ3cVV/yWujLcL5qWbp6
	 OV4ABVlwkz7eHVm3yq6XFpqNf0/yLwnpfQn5IhhHbHH25Mwlq3V7VdLZ3FPBNP2zVtDTo
	 3rViJEEMSDQr264OOul3vrZWp0sKPxRbHpDx2ddObOv5xinOEYUcLgOO6PBum++vKvBPD
	 NIX2lBrjWZbXIrAvWQaLCPhpsoOfQmClMgKGIRcoSaBP9r0xwnkuSARzMXRL3Z+OElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828015;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=E+GmoikyvcPbLgMwpi7XsdTsI6hPR09ctLdKHINFOxc=;
	b=EKyPQbhO2Im+ibSHadhVU745GS10CLcOVW5aNFl9u3zYX3oU7NF4hAUWeVOeQrKw3rVm
	 Sz/hBtrQGr30qAHNdDWVl3F349dT7WwvkmtyYUwRRx58gqmVCI+pf0oZjkdp3NwP0g+Pb
	 SRp0VrLgp+BUP5rYCCVE2oJsXuZiRt/8/Ma0fZJL93d3osl8NGyb1c5kxQUGRSevt9b5R
	 yrNKManizeGREUX6sBWZtZk1WNhL+LsbK17YgddvXAPyoNJOHeW2cyBJX3BvfcDqP9SZb
	 XM0ADuD7MQzbdReHbFqBLnGul3VcSAjAndNEfwhWRuQHXsqy84zSjCzxSqcrYOCtv3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNXJOPRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAC4606DE0C;
	Wed,  9 Dec 2026 14:53:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNXJOPRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31CBA1F00A17;
	Wed,  9 Dec 2026 14:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828015;
	bh=E+GmoikyvcPbLgMwpi7XsdTsI6hPR09ctLdKHINFOxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oNXJOPRwbgwiEX6eEHCZEBtYTSjbXe34RG3NTUiAP+Jzyn+BijWBHMvwUpitoX1iU
	 DPjL0jAiRgRb1/qxQwwUGxd2KiE9lGi9pQw3TwYXifVgjYhKcJbN+ZMbN35YLolZeL
	 ajW5BuNuLebQ/oPbA52RWrPsQAaRR8koQsp+TPDxsPizeMFG3AinXyDeCdYUd/S1F+
	 pV7EaVs8TrDn7QIHgAUKoFlnG47GHBWTG8iEsOad99AFuUyqCKH0JyMB2jBV1ZH0cz
	 Fe3V+hwwErw1LMrMjxfcSV/KCSaHb5AOrVNBI82kP6W4xZF7nTno7jqXphgy5o0ERM
	 VDPDLZPX/yM0Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:55 +0100
Subject: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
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
Message-Id: <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6343; i=brauner@kernel.org;
 h=from:subject:message-id; bh=udUcaRc3DH/+bBb4OFkfUO7YoTBQRnYe4YLeIiShRIo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsm2Gp0elN8yYKneCnyjxzsmR2aNKRQAV0wO
 TfNFeUQAjqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrJgAKCRCOsFbVPuyx
 LQjQEACA8+0oTDzBED0nQXA3XdiZKD9fVhXcJ4p7ujU6lfK/6+1BwJ7M+OSfHNVLCL200ek6HYe
 W6QmZw6nF9MbMkPTWBsPd/cMD9yX2VjBAR6DRy3GyM8XYRwiMqPZhE6anKp5SOhX65v9kwnhvkt
 2d6bfQGBBBbaBdQMbV+2mHTOpEZ+YiTM5UTuMtCkq/tlLkTnaVGrdPN+h9gr1yNCg4ylZZ6FBze
 yZUm1WOuf5ktB6IHBUusdn28fmlsRkrCORhSraouvwoCJjnp9QPi4kO18nzEo7yF2/UYPnlfm8E
 d030pxkyymms8Da7pGo7V0+MsOJt4A/XQwe2QpXMqpvL3OXkMy268myIVHbpzKTvzDo9mT3xLc8
 KKWLuq/yptYYr8cInDU9cIFIHks5a0UrmyKIrQtBTSRkj3GGCiWo3lBB/jpyKexbqJFHtPOoBW1
 wntvEx0irMgtHw+PxyVaY7u16MsB3mxp6JRuV/EjfPbzHpuEVwkmcBuUi+R3yOIIfwTcaFPmwS8
 +LWI5GzP07nmiRMd2Z1tLbGe3P4bpoq++ZnLHuP2ISBRnWsut0Y4i7HDSQsSSdBuzV/u7YcMQbr
 f0pawxmQvxubQs+peXYVO038cnFBcr4GvsXWYVUO0M0yKMtO3jE4GeCVhTzjkM6Y9ZjMDQwVE2Q
 +vTS7SHMm35xs7A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

When an exec transitions to a new SID flush_unauthorized_files()
revalidates the controlling terminal and the inherited files against the
new SID. Files the new SID isn't allowed to use are replaced with the
null device. This is done from selinux_bprm_committing_creds() which
runs with exec_update_lock held for writing.

Replacing a file closes the old one and so calls its ->flush() method
which can block waiting on the filesystem. So a hung filesystem blocks
everyone who needs the exec_update_lock of that task. And a FUSE server
that looks at the task it serves the flush request for deadlocks:

  exec                                 FUSE server
  begin_new_exec()
    exec_mmap()
      down_write(exec_update_lock)
    security_bprm_committing_creds()
      flush_unauthorized_files()
        replace_fd()
          filp_close()
            fuse_flush()
                                       do_task_stat()
                                         down_read(exec_update_lock)

With a FUSE server that reads /proc/<pid>/stat of the task that sent the
flush request the exec hangs until the server is killed:

  task:se-target       state:S pid:143
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   request_wait_answer+0x1a9/0x320
   fuse_chan_send+0x110/0x250
   fuse_flush+0x1af/0x1f0
   filp_flush+0x33/0x90
   filp_close+0x12/0x30
   do_dup2+0xbf/0x1b0
   replace_fd+0x7e/0xd0
   selinux_bprm_committing_creds+0x1a7/0x2d0
   security_bprm_committing_creds+0x1e/0x30
   begin_new_exec+0x6dc/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:se-fuse         state:D pid:142
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   schedule_preempt_disabled+0x11/0x20
   rwsem_down_read_slowpath+0x186/0x5f0
   down_read_killable+0x78/0x1b0
   do_task_stat+0x87/0x10c0
   proc_single_show+0x67/0xe0
   seq_read_iter+0x11c/0x480
   seq_read+0x127/0x1c0
   vfs_read+0xd8/0x4a0
   ksys_read+0x7c/0x110
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

The flush is a forced request so the exec can't even be killed while it
waits for the reply.

This is the same problem that commit e780259b54e6 ("exec:
do_close_on_exec() before taking exec_update_lock") fixed for
close-on-exec files.

Fix this by moving the revalidation of the inherited files into the new
bprm_revalidate_files hook which is called before exec_update_lock is
taken.

Note that the files are now revalidated before exec resets the signal
handlers. If the new SID may not inherit the signal state a signal that
the old image handles and that arrives in between is now flushed instead
of killing the task. That's what already happens to such a signal if it
arrives a moment earlier during exec.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 40 +++++++++++++++++++++++++++++++++-------
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index ebad9760038b..5c964602b110 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2480,14 +2480,12 @@ static int match_file(const void *p, struct file *file, unsigned fd)
 	return file_has_perm(p, file, file_to_av(file)) ? fd + 1 : 0;
 }
 
-/* Derived from fs/exec.c:flush_old_files. */
-static inline void flush_unauthorized_files(const struct cred *cred,
-					    struct files_struct *files)
+/* Reset the controlling tty if the new task SID isn't authorized to use it. */
+static void flush_unauthorized_tty(const struct cred *cred)
 {
-	struct file *file, *devnull = NULL;
 	struct tty_struct *tty;
+	struct file *file;
 	int drop_tty = 0;
-	unsigned n;
 
 	tty = get_current_tty();
 	if (tty) {
@@ -2512,6 +2510,14 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 	/* Reset controlling tty. */
 	if (drop_tty)
 		no_tty();
+}
+
+/* Derived from fs/exec.c:flush_old_files. */
+static inline void flush_unauthorized_files(const struct cred *cred,
+					    struct files_struct *files)
+{
+	struct file *devnull = NULL;
+	unsigned n;
 
 	/* Revalidate access to inherited open files. */
 	n = iterate_fd(files, 0, match_file, cred);
@@ -2531,6 +2537,20 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 		fput(devnull);
 }
 
+/*
+ * Close files for which the new task SID is not authorized. Called before
+ * exec_update_lock is taken as closing files may block in the filesystem.
+ */
+static void selinux_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+	const struct cred_security_struct *new_crsec = selinux_cred(bprm->cred);
+
+	if (new_crsec->sid == new_crsec->osid)
+		return;
+
+	flush_unauthorized_files(bprm->cred, current->files);
+}
+
 /*
  * Prepare a process for imminent new credential changes due to exec
  */
@@ -2544,8 +2564,13 @@ static void selinux_bprm_committing_creds(const struct linux_binprm *bprm)
 	if (new_crsec->sid == new_crsec->osid)
 		return;
 
-	/* Close files for which the new task SID is not authorized. */
-	flush_unauthorized_files(bprm->cred, current->files);
+	/*
+	 * A session leader that loses its controlling tty hangs up its
+	 * foreground process group and so itself. That has to happen after
+	 * the signal handlers have been reset so the tty isn't revalidated
+	 * together with the inherited files.
+	 */
+	flush_unauthorized_tty(bprm->cred);
 
 	/* Always clear parent death signal on SID transitions. */
 	current->pdeath_signal = 0;
@@ -7695,6 +7720,7 @@ static struct security_hook_list selinux_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(netlink_send, selinux_netlink_send),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, selinux_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, selinux_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, selinux_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, selinux_bprm_committed_creds),
 

-- 
2.53.0

