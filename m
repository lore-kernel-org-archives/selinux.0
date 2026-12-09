Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828055;
	b=bPvExyrrv/GGyt078Dx30jG1Ipw5ABI/tW37HyuG51u3++DskRZXl+uVSPolU2+ZKUCl
	 aPOdiVd1aLr0XjcWBY70ivRt7ky8n6vRyzXtAsrF+kt1XHMk7xFb69WpXR1V0IWo0hivo
	 2HfLe9kgsd/qbNJVolXrHlDPhuT38eunN0nA4yArUMtH90ZSH2FF88lyc5ZCJ0ElasOt/
	 Toojhy3I3oJ7OsyYNoQM+ifAQRTs/5UPhkac4zCfyEaMILGQocwCJduh5zrLgMVMZqX1n
	 1NrT9//4WWbsfuHGNFzap8KSSGLpufRmuRiVtX4EhyeX4rlOL7jARbkVRJIjzzdeKag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828055;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VjNCwAqHiBFw4YWv8S6+/wyLt7baqULohNzLBp3cl0Y=;
	b=1CVChkDVRs2TdIcwKciSWDU3BK1HSOKOXHizqf3bHJQNG3gGbdhLqNp2xrw1Uqmor7U2
	 aF8JFavpsU2aML33h5WqOjQ4GdusEIF0tgBgeyPYF8JmBezbefVGjSAHzSqDMDCbtR31y
	 mTjE9VdDxSfDrF5Vo0jOcN++uxVzNGSlOGe5YlMX5jKLRH25g65J5fzcn6ZkShNtDedxf
	 uM+0qDOp/BtNqxIT4UxyRdWPIzgZ4DxrbxBMCrlMugyOWkQMjgoBlGkkgPZmejK4+xFM8
	 5ftmfR4RJemlBn0SqLG6ZGUn6faIiWr0DpfmsjmD4Izpm8YeH/LFvhkzMFQS83NKfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHcXx8Px;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DFD606C381;
	Wed,  9 Dec 2026 14:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHcXx8Px
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ECFC1F00A04;
	Wed,  9 Dec 2026 14:54:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828055;
	bh=VjNCwAqHiBFw4YWv8S6+/wyLt7baqULohNzLBp3cl0Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QHcXx8Px6VfQxecys+S+pl6HYA6MlGXcdZPWF4IuozWqzISpFaqgduIlrt8ig4ptp
	 dQdtZLI0IzZI58s0m22TZAzXNsnj1XjEsh/VB4vx+vQGFAH5Jg/asECsxpk8p3YRqT
	 fxW2DYKBTVytooHjm/MymswLcfCkyMP6dSmiP7MYMzc83LEl2PaF87FDaiundiKb8g
	 yRRwW9qve/dXz4okPlfefIjwHoz7RzFfiX8dd/AKcObi/sgdtJ/WPqg8BOWEuPY7xF
	 2JpwVagzi6qYEW4ZzVF/Q0rAwTBeXQk4Hf8U4XaKjI0f4P49mG28Hmjn+cPXCMLJeh
	 hRB1HCgAb8w2Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:07 +0100
Subject: [PATCH RFC v3 24/26] proc: call task_vsize() without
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
Message-Id: <20261209-work-exec-update_lock-v3-24-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2873; i=brauner@kernel.org;
 h=from:subject:message-id; bh=W6cabiVmnNgcHu/SSxOkpzsSzsdhAZwxvNC7iU6S9ZI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs5kWU/aRJerrsZ98mw7ZJD22rLFYWJqQhp4
 NHrikb6mLKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrOQAKCRCOsFbVPuyx
 LekYEACHBHSZBCmYIg5FrInQIo+tIJBHXokfitVIiL0QcBOnZixiH8XovNJzB47emftfdd8Vptv
 6X8lFCjnTlXbhWifgdC9oveMtWL8skgYjk/fjUi8JV+n6jDD9VdZ6kBKU0CWomwUjQzukoCI5ho
 do5IHil3a+EAdjwWE3t1K4jyYJ4Lf7/mSRzXUrT4Slmsbk1EruVXJOo1TRjRfqPKWvnK7IFsbRM
 pJpkCwFityE1vqmX2fJm1SwgOnP1UYaNm6g2YU9SCyVQR9oAG8CbfSj+LAT05ydyqw724RGiS21
 AbpD1no2O/RiRe8qCOyAbLce036rrq0YXzjsDpDzYEE8B4AipfA6eXyHf+Bg1k9e1o7IJfwjqa1
 674WK5a1wKEpNn5966qVGSQZ5F8yJtyrsVhFVOlbhwEXYIDTNnucxSELO/ANlg/ntZIv7cXLC6f
 dRG7BXfUEDxnSZYiNthdoLo+EfOlrDz+KQaq0obL8CdR3jDeltXF0KbI1YICCDO3Rt+fdCPzoZC
 bqVjGtkv7YiK0M92onBg6iHgAV3rsBjeXrGluo716IlIrvqIV0rGfoVfAmFC4QrsINvGbHjowWv
 M5O5veg8TQtSAXsEdWSvUWTqI/5z0zzTUrV+w0pFu0rSoP/r5+mm9xMzU5OH3+pXLV/sO5uT2PP
 jTHCoaHyZnw+6vw==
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

Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_lock (part 1)")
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

