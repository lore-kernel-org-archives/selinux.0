Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828018;
	b=0SXaC/x/fOE1LXytXkCxc6Qx7RsOASbtA4yYdY+XpCykesZO44wp4idTRdxhZoTKziRE
	 GtPfGw3ytQJ0N6P84IYBzVrByVH34G2Kh//ioGi9jKhyz98hHFCXKOdxd5DTKMawHerO1
	 ng/bdcnGYbf7WISicyyZjzLsgWuSn94qKonlM71tUmY3cO+DiWS8TfEl9yHKc8CcU+f7/
	 k+6kbjXfHUUfLeoSSOfOUJNvH7mY8P7MOREUZxS93Fu01QfCKAfPtibfTbjwp2De+zESn
	 n/LAOrmOSf+pdGzDzPciIxjsiHV9jksSFjabtg6CUOZHuiJ+8E3Sel5yno0EkZy+bNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828018;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uv/m8rv6QAfQsOWtvZ6ubve9K9R9U49rDdJC8X2EXdw=;
	b=EfaKmNJrUU0fvPPxHfghJn2kireen/vqT49UNP7cLcrGs/VAr0oRr1skmG+24vHreKW9
	 UomHSSchf+FkovCWbtCt64DGmCKAvO94Hc+SzO1DQaJfDrL2yv0k1ZCh6VGs8OYCJ7met
	 5Q7MK5M1nz/fQuBg41hjh+ygFpR5Y6/oHMglZZPv3779k76gSil4U1be+pew6ZIVmtk3o
	 Ks/R4Cpgo2EcBWrb5lJh51Xg/7c6Le9xBrJ2gUOne/Nmeb9JcYUY4DrGhJ+9OIO5Yd4Fv
	 YTbu5Y8eBeJ6AkO56+UYwqqDcg0xvdfCy8DPV3sM22B4u3TJ4YuyE6w9zfPX/tYOcLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbw3yS5q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CD3606DE2C;
	Wed,  9 Dec 2026 14:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lbw3yS5q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB42E1F00AC3;
	Wed,  9 Dec 2026 14:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828018;
	bh=uv/m8rv6QAfQsOWtvZ6ubve9K9R9U49rDdJC8X2EXdw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lbw3yS5qAVq/5iXfDv6coqZo0nkuWW0oz/BCbxJImXZIfsHbgkr6OKfSommkN5+Gt
	 qVWQZaErswr60jDjSJdC7Tz9zp6d9MbCcBuoYVhjeIOF9hZB3m30ObO/IkKbaX/s/5
	 Xf6gRQEpHzAg79gBaTgj9/2BhSrE/hSYO5JJ6FCUOF8k8lP/QVPCOG4yNgwxT+QSvu
	 3+8fU5P4HPVVeHF6TukUYXyXuJf+oM6FOIa8losZlphwOeBemR9ULA/9jyfb/nU/6c
	 8pUzv6AIiuplQjIntTREZ8O7mMaKsMx6SvtX3q2Q8gKzOEdgfq42cBAxxGQR4xXI3j
	 27XfMCf74Q23g==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:56 +0100
Subject: [PATCH RFC v3 13/26] apparmor: revalidate inherited files before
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
Message-Id: <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7016; i=brauner@kernel.org;
 h=from:subject:message-id; bh=QYqOCKtTNCrxRwT6S8JJLpM9sBJt8vMnol93HM4Wwmg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsozznLm2b6XfxLp6agY6Ga5RMuTJAfKakr0
 /heybF2O4GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrKAAKCRCOsFbVPuyx
 LWcxEADZ3LOQb7I4L+s6mSCfWXYg53h1rlV1XfMMmgpEkcTIQ1QepWzZAPJWz6StMSEHH+qyznq
 8jpzYtZZfKQEy5nTj/xgshWTma1QRhj8FmZyGTYz0TKvYSpJp/9ol29bf3WQPdBKHmN9sYERFlt
 6+tjUixCdqb+jwgT2u/fuOX7F8n2antHrgWN6bjXtRxkxMPTFHFp5NVaB/Fv1c1Ig47FpH6dQTA
 kimKpyMspnvye5PtWOg8AL7J69RynKCfSxaDkLShOTYGoYrHJMipV/xNw7I89tSR1IhsCMAqrC6
 9QnT7IXdpSfAwLRLTzhilGwQFA5ZwCNgXaqZ5bne1TN2FXwjpUyfGA5lDb9TLe45htyTlOq0MfW
 /nSqdFhbUGxmSBBBNT0YzrxlzX4iLu5vbT/QjJem7aMWs8WBkm7Kzb3PfVkj0829XyGIoLq1H/8
 ZjjT3few8J6T5TwRZ5LrfjpFIK3IUqwU0LuF7nW22/nzciQlyCe4+CSFrtnvIIcI4VOxIsD+Kpc
 US4ZRdloWkZlmd3L5yzX8ed/82acqt9qjG4h5pRd4rPNKGlzZ+mNAXMMDXc0S7pWvfB7cIjAhBI
 A6PMNhlZYM1WLTh4agVAvADS0cBDzSWEvbu425r6yH4t4+YuUT6oFrKCZ4LX0l3TR+phOq+q5Hi
 rpRc//n8yckP21A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

When an exec changes the profile aa_inherit_files() revalidates the
controlling terminal and the inherited files against the new label.
Everything the new label isn't allowed to use is taken away from the
task. This is done from apparmor_bprm_committing_creds() which runs with
exec_update_lock held for writing.

Taking a file away closes it and so calls its ->flush() method which can
block waiting on the filesystem. So a hung filesystem blocks everyone
who needs the exec_update_lock of that task. And a FUSE server that
looks at the task it serves the flush request for deadlocks:

  exec                                 FUSE server
  begin_new_exec()
    exec_mmap()
      down_write(exec_update_lock)
    security_bprm_committing_creds()
      aa_inherit_files()
        replace_fd()
          filp_close()
            fuse_flush()
                                       do_task_stat()
                                         down_read(exec_update_lock)

With a FUSE server that reads /proc/<pid>/stat of the task that sent the
flush request the exec hangs until the server is killed:

  task:aa-target       state:S pid:98
  Call Trace:
   __schedule+0x53e/0x13f0
   schedule+0x36/0x100
   request_wait_answer+0x1a9/0x320
   fuse_chan_send+0x110/0x250
   fuse_flush+0x1af/0x1f0
   filp_flush+0x33/0x90
   filp_close+0x12/0x30
   aa_inherit_files+0x191/0x2a0
   apparmor_bprm_committing_creds+0x61/0x90
   security_bprm_committing_creds+0x19/0x30
   begin_new_exec+0x6dc/0xf90
   load_elf_binary+0x12a/0x1990
   bprm_execve+0x39d/0x870
   do_execveat_common.isra.0+0x165/0x180
   __x64_sys_execve+0x38/0x50
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

  task:aa-fuse         state:D pid:97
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

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/apparmor/file.c         | 13 ++++++++++---
 security/apparmor/include/file.h |  1 +
 security/apparmor/lsm.c          | 29 ++++++++++++++++++++++++++++-
 3 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/security/apparmor/file.c b/security/apparmor/file.c
index baca370ddfc0..71fd10a5f18b 100644
--- a/security/apparmor/file.c
+++ b/security/apparmor/file.c
@@ -677,8 +677,15 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
 	return error;
 }
 
-static void revalidate_tty(const struct cred *subj_cred, struct aa_label *label)
+/**
+ * aa_revalidate_tty - revalidate the controlling tty on exec
+ * @subj_cred: the new credentials of the exec
+ *
+ * Reset the controlling tty if the new label may not use it.
+ */
+void aa_revalidate_tty(const struct cred *subj_cred)
 {
+	struct aa_label *label;
 	struct tty_struct *tty;
 	int drop_tty = 0;
 
@@ -686,6 +693,7 @@ static void revalidate_tty(const struct cred *subj_cred, struct aa_label *label)
 	if (!tty)
 		return;
 
+	label = aa_get_newest_cred_label(subj_cred);
 	spin_lock(&tty->files_lock);
 	if (!list_empty(&tty->tty_files)) {
 		struct tty_file_private *file_priv;
@@ -701,6 +709,7 @@ static void revalidate_tty(const struct cred *subj_cred, struct aa_label *label)
 	}
 	spin_unlock(&tty->files_lock);
 	tty_kref_put(tty);
+	aa_put_label(label);
 
 	if (drop_tty)
 		no_tty();
@@ -725,8 +734,6 @@ void aa_inherit_files(const struct cred *cred, struct files_struct *files)
 	bool devnull_tried = false;
 	unsigned int n = 0;
 
-	revalidate_tty(cred, label);
-
 	/*
 	 * Revalidate access to inherited open files. Each file is
 	 * revalidated holding only a reference to it, with no locks
diff --git a/security/apparmor/include/file.h b/security/apparmor/include/file.h
index 1614c07fc53e..807e8e49f36a 100644
--- a/security/apparmor/include/file.h
+++ b/security/apparmor/include/file.h
@@ -101,6 +101,7 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
 		 u32 request, bool in_atomic);
 
 void aa_inherit_files(const struct cred *cred, struct files_struct *files);
+void aa_revalidate_tty(const struct cred *subj_cred);
 
 
 /**
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5a..e3d047f18be2 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -950,6 +950,26 @@ static int apparmor_setprocattr(const char *name, void *value,
 	return -EINVAL;
 }
 
+/**
+ * apparmor_bprm_revalidate_files - revalidate inherited files on exec
+ * @bprm: binprm for the exec  (NOT NULL)
+ *
+ * Called before exec_update_lock is taken as closing files may block in
+ * the filesystem.
+ */
+static void apparmor_bprm_revalidate_files(const struct linux_binprm *bprm)
+{
+	struct aa_label *label = aa_current_raw_label();
+	struct aa_label *new_label = cred_label(bprm->cred);
+
+	/* bail out if unconfined or not changing profile */
+	if ((new_label->proxy == label->proxy) ||
+	    (unconfined(new_label)))
+		return;
+
+	aa_inherit_files(bprm->cred, current->files);
+}
+
 /**
  * apparmor_bprm_committing_creds - do task cleanup on committing new creds
  * @bprm: binprm for the exec  (NOT NULL)
@@ -964,7 +984,13 @@ static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
 	    (unconfined(new_label)))
 		return;
 
-	aa_inherit_files(bprm->cred, current->files);
+	/*
+	 * A session leader that loses its controlling tty hangs up its
+	 * foreground process group and so itself. That has to happen after
+	 * the signal handlers have been reset so the tty isn't revalidated
+	 * together with the inherited files.
+	 */
+	aa_revalidate_tty(bprm->cred);
 
 	current->pdeath_signal = 0;
 
@@ -1860,6 +1886,7 @@ static struct security_hook_list apparmor_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(cred_transfer, apparmor_cred_transfer),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, apparmor_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, apparmor_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, apparmor_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, apparmor_bprm_committed_creds),
 

-- 
2.53.0

