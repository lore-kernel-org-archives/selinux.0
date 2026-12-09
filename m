Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827998;
	b=5bNVfUGoReHouZNs+BoE10Io0Vz4VfgpOz7g1ihyQKqUUA2Fh8Lw4qDi9qEcAUaM93VR
	 SDmdNJEIkdbF/j6HjW6ahe59sG3l5PpXsVhqhX2gUw616PdzfQs8ot3UqReaTWEnDo5BP
	 LrielJokR4Qhla0Qd4jOMzpMjc5bL5R2PqXC382yfIT5yvYbdMlyS3MPCMhLHvfL+PdkP
	 csJWAXaApQguAoQr6/JuJQiet3KJqpbYTCY4qx6g9lB98mFuFYa5Zlm2Wa3wwTWbAqYHk
	 vTTrV18bw8pSxjXcCkARA1dLgIbCUmqaLbrwm/qKH1RBXhv4bPTKkM6QlHtaSSzQlEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827998;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	b=rLHQFY7GMLmFaW8OXyUrTjbfChhE9y3DTEld864lfZ0qktL6Y8bYtb2+CrGTbcguaKyN
	 wIwXZAGV0FoIjIxAslzlZw04RwEQR/xSlkFoR+gq6x2mWpqXZGtncE7YsaUsL7wX7nsQ6
	 FAAnSHsTMfB02Rs9/TWbDMOnIziAWo6nq0ITIt7U7E5TiEi6aiWR9HGP2VOr7MK4qnAAu
	 5hHJvh+J6qErBRSrvVn0zwFOuFsnd4tJS/y0m9RHfe4Ic6eSWgsK3jWViS7buqw6tSBSX
	 oyQ374dezssLrrl9pZlU5bJOX44/2gUQr/8yAx8gw20p09bUqss1Kb21FEiXxggNX1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khLSquFJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75AE606A33B;
	Wed,  9 Dec 2026 14:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=khLSquFJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB311F00A07;
	Wed,  9 Dec 2026 14:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827998;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=khLSquFJiVWr3w5jW9wEGJCg4zm3NPk2GrChI4vC9+PIwEXhgaJu/ukhPpSZrBXMt
	 CR6/wJi9qscb6TrorGunnuOmlReW3GiWUU6lHcCNJlHVpdw25xqsS6Pgd2HEeY6apR
	 B4t4rdx92FUaTbpZC1MJAru/9FWL1tLHWZ9bpFe1iQ085rI6nj/70EkuXgrXVFqdjL
	 5eU1WytJGZDL26DO2iBd+o+c8NXxGQDoKqxebPJoaXQbWqbALR99VC2T3JypQpYG6d
	 /iaeF0KhOy0riOluKvE7rjUwlgkBm+0+407rdpn5YaIlWKpvv49Dt8y138lWm7e03g
	 eTlhWLAVwNb4g==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:50 +0100
Subject: [PATCH RFC v3 07/26] exec: move unshare_sighand() before
 exec_mmap()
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
Message-Id: <20261209-work-exec-update_lock-v3-7-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2204; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pWVPxAwAMw0YvkeIRqynkrF5yt3eHd+5CejAQJ+duu8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWseajr/ypMmUTFfubYuIrngKkdgQ9VxXk8ll
 naP5mWB+5qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrHgAKCRCOsFbVPuyx
 LSaiEACTxZQdJ5u6TyK0l+efIVTeOZUQYxA7VvU6ukXodMzwJb/qXMul37XGaSmgWOJgKNX2Kwn
 7HEFuA6/GgZS/qWf1WKypR/I7E2rzY7g3z7LUR+ynMIeEmM5fKEy1ZWba9LpDA8B28dTipxN4ga
 r/5S9UCe5R4hryzpetY1Fzkn1bIYg14Zr1BQGeUMexQRXyxA3nNFsKcYMhHhfA0HBsvn2WOJ7yV
 hk04MzX4Fdrq6lOFvrXCyubOyWaSB3DFD6Itb4CmNessChbtyGF6uv8BulEb0tH3M0WhimkF6yM
 g8xyaZbIWHCb/RzsriF8EUKmKaAw7Co6MDxbH4V6vH3H+Q+Ml9XBBJuFtWjJptU8lTO3dzZqTZR
 1rW8OmY0mtT5PZ9DDoaXfPlZs7CpScCaQTSAtLkGTU8xdg/FJXNo9ehXV0UN/+M3NKb3SCLgUR8
 XV2epRoghBiAZbmaSrTdOfJty2niw+CiDmOb43PSjM3D1qsSvAVYL0Jp5IrbjvcGWzYiujYK0EF
 IcQ6uXuPtHF9SzVuY+pYzSDI2MtJoEsuRlVwIUbb8vyPUK4wuMwiWaTaGJkl4NJzuAKEtVXvP7o
 YpsCgQZgICP7sMStKEAtITKJFIxhlRzUM3sgFkGF2OncuX3D67f50GzKU7LapMIYkxqCgB7YB02
 Wc/fDD2VqB75wxg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A task that called vfork() sleeps until the child has released the mm.
During exec that happens in exec_mmap(). A child that was created with
CLONE_SIGHAND shares its signal table with the parent and
unshare_sighand() only gives it a private one after exec_mmap(). So the
parent runs again while the child is still on the table they share. If
the parent ignores a signal right after vfork() returned the new image
can end up ignoring it as well.

It used to be the other way around. Commit ccf0fa6be026 ("exec: Move
exec_mmap right after de_thread in flush_old_exec") moved exec_mmap() in
front of it for two reasons. bprm->mm was to tell whether exec is past
the point of no return and everything that can wait for userspace
indefinitely was to sit in front of the lock that became
exec_update_lock.

Move it back to where it used to be, right after de_thread() and the
posix timer cleanup. Nothing in between relies on the signal table still
being shared. With that the table is private before the parent is woken
up. And the new table isn't allocated with exec_update_lock held
anymore.

Fixes: ccf0fa6be026 ("exec: Move exec_mmap right after de_thread in flush_old_exec")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 8d2b14e1d455..87b78fce609d 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1171,6 +1171,14 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	posixtimer_exec();
 
+	/*
+	 * Make the signal table private before a vfork() parent that shares
+	 * it is woken up.
+	 */
+	retval = unshare_sighand(me);
+	if (retval)
+		goto out;
+
 	/* see the comment in check_unsafe_exec() */
 	current->fs->in_exec = 0;
 
@@ -1223,13 +1231,6 @@ int begin_new_exec(struct linux_binprm * bprm)
 	if (retval)
 		goto out_unlock;
 
-	/*
-	 * Make the signal table private.
-	 */
-	retval = unshare_sighand(me);
-	if (retval)
-		goto out_unlock;
-
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
 	flush_thread();

-- 
2.53.0

