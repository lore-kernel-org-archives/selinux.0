Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677170;
	b=QdGEaVOpmWL7tgqQE1rU528Ip+pMOpTIkm7+kO69h9ToYEugmo4DAS9Sz8Qdf4sW5i+q
	 0UyWNEXImZlUHltJGusAMJcgFs5AOWRt4G5B4UZfvWnqQmrQx0Trn6bYrWSNFjG7G/VUc
	 DuRTZAbI7g8bTLgpyGuCLwBcW8idYXoAY+cXpIG4C0xuSWx5T+qLXGs8IX6evRMFMckL6
	 jGA2a+v5s/ROLnsqnSkRxLhnyT01gSgaLINkOodi+Zt5T1WHA4yDGo6HS+l5jrc07wXjF
	 mUUUwgBge/Mhqq2vI2A6apKfMtR9LKAWzog8jF1BT4uqKmRWvbW/9iZG6gZD8Lj9VPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677170;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Qc0A1OfGz/luYS6Zhqx/BkWIqLGjW+Ko5crbkRVePM0=;
	b=jCa+Iy6+vUqztEMQTOHkBhlzlSuXLHb8gzKbZ/7ufhj2xGcvhQ9wPF3zl1VLmlPbbJ5b
	 1ZtDvOzVh+aboqUDhmq5OGtSpvjp2EvHApvE0F2zmfy2jYJ4+YR20hvEmbWB/dQ2UD/TM
	 XlHv7sCyYhV067hWMbGJpuG0JuAf/6IUd3LF3jDaQk7sLiIZjz03Ob0bxr4OGKLXM3MK9
	 r0ZyYUdcDcCj6Ao7J8rPdveFyIDt6pMf6N59l8MWT/Zn/kn68CE/cKWDlqKIOc8ecdHAp
	 ZI6+7T+/l/Le+4JA9XpGTUmVm58NmtL9ZOJJISPTA2oCGv7/oLH/DSBkiY8Omg96QbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlzKHKfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D567E606A336;
	Mon,  7 Dec 2026 20:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XlzKHKfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B1F51F00A07;
	Mon,  7 Dec 2026 20:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677170;
	bh=Qc0A1OfGz/luYS6Zhqx/BkWIqLGjW+Ko5crbkRVePM0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XlzKHKfhvdt39SPiogDu4oLxIkppfLtt3HQyAYpH03MfUOIzgbHQDrFOeJMnElIZ2
	 4Aynbc2fefD5Ioe3RN4VqPeOxGW6RF07AaFXUxiOFRr5meI5BaafaCt+xN9V2eZ9j5
	 wHDd/9PgM4pwRwF0ajIyhn7EdK3RxkKrr8DZAhaILwOs60O4kX4358UJd5ESDMD7Xw
	 22GRBsSqB0H4Z9ZEUx913wtAtRtt07+JuVfkJlG9f5mUuhnwM+ymcqv0kINZRNdHMR
	 8nBGXoRaWlcMkQSqu6ihQgV8jrZS1B2RcWzqDO/t1bm4wxVP+QX+R0+ovGE1DiJrxN
	 FdWgnHBm6ESbQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:23 +0100
Subject: [PATCH RFC v2 18/21] proc: look up map_files vma without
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
Message-Id: <20261207-work-exec-update_lock-v2-18-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4359; i=brauner@kernel.org;
 h=from:subject:message-id; bh=bE6ZHWnvl9ipdblUfuzXDUjIL7tgLcnZaYFZvqupJIY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3YqJtwN4V0u7SOT0cI23JfXs87dHuFCjnKa
 xE6rCjnpGaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd2AAKCRCOsFbVPuyx
 LcrwD/9HAvPeQB8TJt0q/aXwGA3ieWGxOFOR5/BtTp+cI7vpDfLlwCe2pqMkmhwmazZtOJe3CKA
 A0jD9oyU6BJdw7LdyFydDP4IHC6YnZ41bgbXf2wiWsCSo42P9s1DSEJY9p023PLgJUeUHy9+hJe
 HrJFYHRKLIG0v6C0aRf8+C61jQ5c33CbcHWPkOXotfkCHGo57ZVqPY9v9xNSIZBVLdjNp+C2rxj
 TF2rmdNdTCFkbv4JVNMwMnfJWayGPfUBSKeAEfKWcck+0ZyyhXQGJPJAbAG4KkmdqAmCwiD/8el
 lVRjaSZ7YSmWbH9kT1KDSO6EwBMnWi74yqLppzlpDW1MD09MNa+oYSjEOCJOO8aWAeMM0A9jJNQ
 4yQ1FogPK08By7Ovhjwucw/C3d/4x/xYKe2XNs31hvSpQBdVjLYSjFGS5EnbB0JqtXxNWDuImaM
 hn7QVgdpw+VZCnaRrwITFkBQJc80OFmnsHVsZ+8H4jsmKRcnAjG0/nvP2sTtetmQWr1NnfIC844
 HTgHE6zt1WANSnq2j4OLhXnuwLMVOhAqVoL/HtmzVOYDhDguzqzMxrIm97/EvOhMWmBtImJFF9r
 lAKr4YGxcJ4l7nQUDcgTsjXgy4uf1FVOy/gHEedB7yFyZ2Ucd05EhEnlJ073BJ5qRSuApnidxIN
 VTiBqHxODltT46A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Since commit 6255da28d4bb ("proc: protect ptrace_may_access() with
exec_update_lock (FD links)") the links in /proc/<pid>/map_files are
resolved with exec_update_lock of the task held. To find the file
map_files_get_link() looks up the vma and for that it waits for the mmap
lock of the mm.

So whoever reads such a link makes an exec of the task wait for the mmap
lock of its old mm although exec_mmap() doesn't take that lock anymore.
And everyone else who wants to look at the task queues up behind the
exec.

The lock is only needed for the access check and to get at the mm the
check was made for. So only do that with the lock held and look up the
vma afterwards.

The links don't go through call_proc_get_link() anymore so they don't
need ->proc_get_link().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/proc/base.c | 68 ++++++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 52 insertions(+), 16 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 7685660c3624..b28bd6c57e1d 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2228,18 +2228,40 @@ static const struct dentry_operations tid_map_files_dentry_operations = {
 	.d_delete	= pid_delete_dentry,
 };
 
-static int map_files_get_link(struct dentry *dentry, struct path *path,
-			      struct task_struct *task)
+/* Check the access and pin the mm with exec_update_lock held. */
+static struct mm_struct *map_files_mm(struct inode *inode)
+{
+	struct task_struct *task __free(put_task) = NULL;
+	struct mm_struct *mm;
+	int err;
+
+	task = get_proc_task(inode);
+	if (!task)
+		return ERR_PTR(-ENOENT);
+
+	err = down_read_killable(&task->signal->exec_update_lock);
+	if (err)
+		return ERR_PTR(err);
+	if (ptrace_may_access(task, PTRACE_MODE_READ_FSCREDS))
+		mm = get_task_mm(task) ?: ERR_PTR(-ENOENT);
+	else
+		mm = ERR_PTR(-EACCES);
+	up_read(&task->signal->exec_update_lock);
+	return mm;
+}
+
+/* The vma lookup waits for the mmap lock so do it without exec_update_lock. */
+static int map_files_get_link(struct dentry *dentry, struct inode *inode,
+			      struct path *path)
 {
 	unsigned long vm_start, vm_end;
 	struct vm_area_struct *vma;
 	struct mm_struct *mm;
 	int rc;
 
-	rc = -ENOENT;
-	mm = get_task_mm(task);
-	if (!mm)
-		goto out;
+	mm = map_files_mm(inode);
+	if (IS_ERR(mm))
+		return PTR_ERR(mm);
 
 	rc = dname_to_vma_addr(dentry, &vm_start, &vm_end);
 	if (rc)
@@ -2260,7 +2282,6 @@ static int map_files_get_link(struct dentry *dentry, struct path *path,
 
 out_mmput:
 	mmput(mm);
-out:
 	return rc;
 }
 
@@ -2280,17 +2301,36 @@ proc_map_files_get_link(struct dentry *dentry,
 			struct inode *inode,
 		        struct delayed_call *done)
 {
+	struct path path;
+	int error;
+
 	if (!checkpoint_restore_ns_capable(&init_user_ns))
 		return ERR_PTR(-EPERM);
 
-	return proc_pid_get_link(dentry, inode, done);
+	if (!dentry)
+		return ERR_PTR(-ECHILD);
+	error = map_files_get_link(dentry, inode, &path);
+	if (!error)
+		error = nd_jump_link(&path);
+	return ERR_PTR(error);
+}
+
+static int proc_map_files_readlink(struct dentry *dentry, char __user *buffer,
+				   int buflen)
+{
+	struct path path;
+	int error;
+
+	error = map_files_get_link(dentry, d_inode(dentry), &path);
+	if (!error) {
+		error = do_proc_readlink(&path, buffer, buflen);
+		path_put(&path);
+	}
+	return error;
 }
 
-/*
- * Identical to proc_pid_link_inode_operations except for get_link()
- */
 static const struct inode_operations proc_map_files_link_inode_operations = {
-	.readlink	= proc_pid_readlink,
+	.readlink	= proc_map_files_readlink,
 	.get_link	= proc_map_files_get_link,
 	.setattr	= proc_nochmod_setattr,
 };
@@ -2300,7 +2340,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 			   struct task_struct *task, const void *ptr)
 {
 	fmode_t mode = (fmode_t)(unsigned long)ptr;
-	struct proc_inode *ei;
 	struct inode *inode;
 
 	inode = proc_pid_make_inode(dentry->d_sb, task, S_IFLNK |
@@ -2309,9 +2348,6 @@ proc_map_files_instantiate(struct dentry *dentry,
 	if (!inode)
 		return ERR_PTR(-ENOENT);
 
-	ei = PROC_I(inode);
-	ei->op.proc_get_link = map_files_get_link;
-
 	inode->i_op = &proc_map_files_link_inode_operations;
 	inode->i_size = 64;
 

-- 
2.53.0

