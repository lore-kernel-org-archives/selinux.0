Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677174;
	b=ArGFxSLdn8AwLDhFnnDCBk/AOPUDIA1VGVHXMwiQWJvU0ySnawM4+0OEHRf06NxxuERF
	 VGAsLtlQ0G5BndZwaeqJ4Cj7e8bOZ4xIJsPZxvWpyPuPP6rZlctu4C6eIHuUB2bjkVYAU
	 tIADY3QMdKRQZIW6aYC8e86uVcpCOryQeT6X5U2h6kUjsHk+1vq1NJ5tBSZELprHDiQ5Z
	 vWFUgQFUiQN0YGzpvdUVZZS6iZMB9PjOlnZUIaCZEHV/MD+DmmMHZ39cigwgcESV7JaXh
	 GSTN58G2yH8YwBncDa8BQAFK+DlrSWXHpeqVB/z+xmKabWk4wOopMPLnETxFrlzk3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677174;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1rxGUPwhC5PnNK70vrECIrE43vxu7mBunSsj7T3FJVc=;
	b=AkYDAZdiXmnh+xe0YrzQ65puNZIx2bSTxRjru3MsKVpPfEqga1sd3aIZCBT75XCOx+Oj
	 VShdz8nytpgF094uCy4VUMoiTWi58zX6+9EUvCrPbGLUF+YdaVJoGOQzNGQKzJoSmF+XY
	 Y/Oya3+ZwJiJcIYLA5qv+gVILcdeGk2VunaghGb2TRiMitsvXN4fEek8ZLrXi5PwNQH9+
	 v91c2m/SJt44uYnUWKs8b5I0eLx1NmYLzs2FS4vREPXKrJtdLuGnijQWQj4YldAm/N+ZC
	 tLuppkkawzVYT25cceBWqA0iDghzpKJXBLuEvJrXayhUj64abkiHeLVABn1HN5C9D6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="naHp/uOa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DEA606A338;
	Mon,  7 Dec 2026 20:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=naHp/uOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB1C1F00A04;
	Mon,  7 Dec 2026 20:59:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677174;
	bh=1rxGUPwhC5PnNK70vrECIrE43vxu7mBunSsj7T3FJVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=naHp/uOa3M3phAdnltvMOSTZ1NBZwV+ZC4wSt8n9y/vAcDApbZFJnYeL6QvzCDHV7
	 PItyWrnNaUTIB6qsnU/+HwCnlcB53oSMjgztMpDy1PQhQCzLLXSGFtQ4lgnr/ebUsn
	 0UupOvoaLHgWsc+FKLWIeVotU+67jcnU6xhzGIDPVNrNP2YU/av2/UM48OWWJ3Vh/H
	 byPbh6xiFZhOQFKEbHBY9w4OMnrXULCJXrFAK0eYMqGeFaA9479pgOPzVZMjPyAytw
	 xhzpVVEI2/Cn6sJy8+4VNZHWP3a9DfA17IHAoZ1CGF8OVJzleK7Q6sVmHzxNGKqGlf
	 9SSG7ripdOwqg==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:24 +0100
Subject: [PATCH RFC v2 19/21] proc: call task_vsize() without
 exec_update_lock held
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
Message-Id: <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2783; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dD/KVKXJFb8LgW3lC3lEC2VuniChMu1O4g9RSyyfV7c=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3ZJ8eSEnZc7+rHvLQqe8nSG6fOBTl4d/fx3
 dJDXrsIvQSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2QAKCRCOsFbVPuyx
 LddAD/4k5hRhZ/rZFYb+AmQvvDDvz6m4OGWB4nlKarIar03XTvdhY1aT2FgLCymO7qSpe51aGuX
 fijlH+xZrf78zBfccEpsoQRNK5aAKJ8a6b2WOsW14UWoEz9x4N7Z9aT8Ihg1fdaRbLNgVBCQgfX
 kFN2nJOW4zRKS0ZJc065zJPSRd13M5+noZpfd6AJpJVPTWLo5SbzWhtswOGUg1AcLeN4+WzYd1I
 FNgzzun3rYpmUoqQebotIkLlSmDRI9J7CT2t5yhUDrsiU3oLFEMpTRp75/sqZYAQDCL3MAZdHPz
 YI0nUSaVVHbbfkDEmqClFGVg1WwW4srfyVtVCWU/gBZzJJCecRXfvq6vkzV/m/ajjX0UCOL3gaD
 DH+2YB49w6XYNoTEevuSZi71KQ8SdQ8zXr6Q3QaeBEFdaQMjR4OCAT5/xh1oiYID0vw+Q2Xfv6b
 vLlCPVEb7zv/4taflW2X01qLNpEZ9nHDA3Y9z3Hror3rIRhHv4QQxyWEeufk996DG/00OFC9lAy
 BryFAJ3OIEuXuKN0y7Js1S0foqa+4BBQVDEe4RlExMKL3Pvi1lmao0bYx/ScuUCFjw0N0fd+Plv
 Eb6v9FjcySmBuEeLYeR+48G/Z4l8vI4tFOApRhRBAlpyJGBrMCVbhR9pi32oGyugPKXdHLxhGka
 bNNLLut1wjbJhSg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Since commit 6650527444da ("proc: protect ptrace_may_access() with
exec_update_lock (part 1)") do_task_stat() holds the exec_update_lock of
the task from the access check until the last field is printed. In
between it calls task_vsize() and without an MMU that takes the mmap
lock to add up the vmas:

  locks held by stat-reader/46:
   #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0x38/0x32a
   #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x50/0xd04
   #2: (&mm->mmap_lock){++++}-{4:4}, at: task_vsize+0x5e/0xd2

So a read of /proc/<pid>/stat waits for the mmap lock with
exec_update_lock held. And without an MMU the mmap lock can be held for
a long time. A private mapping of a file is read into memory with it
held for writing:

  locks held by holder/47:
   #0: (&mm->mmap_lock){++++}-{4:4}, at: vm_mmap_pgoff+0x56/0x136
   #1: (nommu_region_sem){+.+.}-{4:4}, at: do_mmap+0x21e/0xb02
   #2: (&sb->s_type->i_mutex_key#7){.+.+}-{4:4}, at: blkdev_read_iter+0xa6/0x1c0

The lock is only needed for the access check and for what is read from
the task depending on it. The mm is pinned and everything else is shown
to everyone anyway. So drop the lock once that is done and call
task_vsize() afterwards.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/array.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/proc/array.c b/fs/proc/array.c
index f6f75d206762..3ff6f2455e5e 100644
--- a/fs/proc/array.c
+++ b/fs/proc/array.c
@@ -493,7 +493,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	permitted = ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS | PTRACE_MODE_NOAUDIT);
 	mm = get_task_mm(task);
 	if (mm) {
-		vsize = task_vsize(mm);
 		/*
 		 * esp and eip are intentionally zeroed out.  There is no
 		 * non-racy way to read them without freezing the task.
@@ -543,6 +542,17 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 	if (permitted && (!whole || num_threads < 2))
 		wchan = !task_is_running(task);
 
+	/*
+	 * What depends on the access check has been read from the task or
+	 * comes from the mm that was pinned along with it. Don't hold
+	 * exec_update_lock for the rest, task_vsize() takes the mmap lock
+	 * without an MMU.
+	 */
+	up_read(&task->signal->exec_update_lock);
+
+	if (mm)
+		vsize = task_vsize(mm);
+
 	scoped_guard(rcu) {
 		scoped_seqlock_read (&sig->stats_lock, ss_lock_irqsave) {
 			cmin_flt = sig->cmin_flt;
@@ -662,7 +672,6 @@ static int do_task_stat(struct seq_file *m, struct pid_namespace *ns,
 		seq_puts(m, " 0");
 
 	seq_putc(m, '\n');
-	up_read(&task->signal->exec_update_lock);
 	if (mm)
 		mmput(mm);
 	return 0;

-- 
2.53.0

