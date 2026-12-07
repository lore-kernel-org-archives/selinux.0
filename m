Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677150;
	b=AbNrwV4aMeJQSCwHF5iLxD2/3w5dwPKxoVrgXk2gIXNKUqCVAqFHAN+5chFixrDbsd6V
	 ROzJ1UUFlN87BDsRe87CX+sS3hBiZHM5B4BVzc3HKcbbTxi4+0iw932x8es9S6i7GSncc
	 KfUv9MhPKHLcVh7l64r09LdGUab74Y5q14Vno3OwZidYFabueiy5rvQrvUjz4jx+cDRGg
	 yOTscUCQd/4vihPMnogTG4sUsif4UtFjTFdIpoS/8Ur7990WXH1/CPkMG3pJxxjoURLnW
	 ZtpoE9iL7xOrsdg4djdOQXDWG0xktycTdUwM6MAZYVTlU7RvBWcX2lAeAkzBcIC0ldw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677150;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=u7jfm+AOK05lgyKDjZVcNePMiNXtb8z3FPiXFJdGVvo=;
	b=OozGzKlmMCteJyqYKyzIYmDHnc3JEo8FCJihALOPOE5KzlEXMJ8YGgfoInYgymrGU04C
	 haM1+zuzNpoNzSl+y9MzEx8znkx3lTjlIGUTxK/A1j4AJ8tZ4t7RzcfueQUvfMrRQ29MM
	 /p6NiUGiY67wb13TosZ0kPJm7NW9PV+qX5b8SZIkPKI0AtrZOUhbvSQSqsQA29JIu9pk2
	 jnp4OT+LETQkfs3hDZNr/kH4aQOFQrfniuOWNpqXuTdzVlwKPLtLcO5nY9E0ayuCfhLCU
	 pivQ7cX/nMf6V5WYkvpKMBQHhMUlGI20U6Hynixu3Hj+QuRB60LhnNh+4ZLZetKrILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNIzakho;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42009606A32D;
	Mon,  7 Dec 2026 20:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mNIzakho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14F4E1F00A04;
	Mon,  7 Dec 2026 20:59:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677150;
	bh=u7jfm+AOK05lgyKDjZVcNePMiNXtb8z3FPiXFJdGVvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mNIzakhowrluTuS1oO7QfvsydbBpUGtjqjtRJzGUuyyKU4SeBbTUJf+gm+ZfvBhJB
	 SclWqIDA5nSFCPqxULohT5ep+qb2DV1XR7KNcklZlAAT6Q2Z+GG/AuOSNzUMZ9uXRi
	 9dN7L36j8krkYIcHxIkYkqt/9BlY006CNgAcQzaGzHdBTWlSTOE28K02qn9tlE9oLP
	 NUUl92Ku2Iv4L1GE8PjHRQysIt0sfR5PnliAnTRyY8O2Bk7zST+CLDST/BhoS9Q7MY
	 /ROXGb0zim89cc7KoUlhD+Jrch98iZY9LGpb+YBhuVjLkXkOMijn5zrgExFiTx0nNg
	 ooVBYfwsfiJCA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:18 +0100
Subject: [PATCH RFC v2 13/21] apparmor: revalidate inherited files before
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
Message-Id: <20261207-work-exec-update_lock-v2-13-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4838; i=brauner@kernel.org;
 h=from:subject:message-id; bh=wzjR94Hub3Ga49h4K7kNMGoLn6JtRoSnUegf9Fujy2o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3QIuiuWwfgjI3nyLLB8JlP3cZjX27wyWGYY
 Yx7XqFPImiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0AAKCRCOsFbVPuyx
 LRnSD/0e1NCq2Ew1GotF4GFTqM9Xe9N3D2OZT5CWEK0CBwzqNZStMuHtCb8QVPL44RlmPbKwT8E
 Re1e4oBEy4awr1GU58mMKFmIk7lKOjeacPjQ0nGdCPLW8HEPgK4n5KCKWRBHKfhXWj0iG94wph2
 fuACgAzz8BaUi57onZkbZpzNICA/QtU0QWYTZbRUjlsds7Vb028AUbQMepuDkDqGsQER0QTaaU3
 iz7N9LCKutm4amFNqEx8qBBt0cFIpe+XwvF4fcYBgyA5k3727e9E1kefLMjAr0nhfs6Nq95Do2C
 Js22uUADz0PVUKIeh2J/tXwmaKKGNT+JCDmaGxx0tzhBhs5rXom0O0EBKrv9wfV5wwsvvb8uW4R
 uzOdrirDb/BtebVDdNHNaRof9DTlyeMt/eyB65Le7IO3d/+60G7fzSI1UVOq6WTUSKC10GAzFzU
 OxgCR8avU7qnWjUb2zkacwgD/aqlWvt8svltY8Mi8rR7J3b1VIDSZQTsWibz5Y9JYbggHHQlcEV
 o+fpICdItT7w2pXkcekNicEXFJSTseNeJ0zqOoNNgKbJlK4uOntYvyS5Sp0LafkivYhZXFvAtPR
 dX/Yqpf07bllvshXSfv9byrS0zXu+fP/tQFZ+m3BKYWZCi+BPpsOz6Dt4jTNvpGiKju0oxopR0V
 feOIY33fLAdrmWw==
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

Fix this by moving the revalidation into the new bprm_revalidate_files
hook which is called before exec_update_lock is taken.

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/apparmor/lsm.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index eaebc3c60c5a..e40619b0f4ba 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -951,10 +951,13 @@ static int apparmor_setprocattr(const char *name, void *value,
 }
 
 /**
- * apparmor_bprm_committing_creds - do task cleanup on committing new creds
+ * apparmor_bprm_revalidate_files - revalidate inherited files on exec
  * @bprm: binprm for the exec  (NOT NULL)
+ *
+ * Called before exec_update_lock is taken as closing files may block in
+ * the filesystem.
  */
-static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+static void apparmor_bprm_revalidate_files(const struct linux_binprm *bprm)
 {
 	struct aa_label *label = aa_current_raw_label();
 	struct aa_label *new_label = cred_label(bprm->cred);
@@ -965,6 +968,21 @@ static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
 		return;
 
 	aa_inherit_files(bprm->cred, current->files);
+}
+
+/**
+ * apparmor_bprm_committing_creds - do task cleanup on committing new creds
+ * @bprm: binprm for the exec  (NOT NULL)
+ */
+static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+{
+	struct aa_label *label = aa_current_raw_label();
+	struct aa_label *new_label = cred_label(bprm->cred);
+
+	/* bail out if unconfined or not changing profile */
+	if ((new_label->proxy == label->proxy) ||
+	    (unconfined(new_label)))
+		return;
 
 	current->pdeath_signal = 0;
 
@@ -1860,6 +1878,7 @@ static struct security_hook_list apparmor_hooks[] __ro_after_init = {
 	LSM_HOOK_INIT(cred_transfer, apparmor_cred_transfer),
 
 	LSM_HOOK_INIT(bprm_creds_for_exec, apparmor_bprm_creds_for_exec),
+	LSM_HOOK_INIT(bprm_revalidate_files, apparmor_bprm_revalidate_files),
 	LSM_HOOK_INIT(bprm_committing_creds, apparmor_bprm_committing_creds),
 	LSM_HOOK_INIT(bprm_committed_creds, apparmor_bprm_committed_creds),
 

-- 
2.53.0

