Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677126;
	b=RGzYNyXS2kPlFr7fJ/TJTWHCYSKgcS29ttWRgqRLhKx213Q08rwoYIXT3Of2Y3gqQMDK
	 4ZMgngP9jDR5J/Pdxdx91TMKNeK8czZWdAJEfpiX5c2B6M2hJh40urQ7dO1j5PVOqybXF
	 JaiWo/1Pa2MJwNgkuFAOPv9Z/SPzqKKAltdM2ksc7rRHbbi9eC7vKaux0Xj6Gjy4CcVKl
	 fqhmxKMuUz+lcV+2ynZqkKv77eNFGMRivbLoXxSQsQvyBv7SS+6t64GbCSI5yYE+kVfr3
	 PjxRbctZCf8Zw+6eEgV7zczMAcAcZxENBahqDNWLItppz16GJKMoDQ+50KmHcWz22Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677126;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	b=wNZotltVTa2ht2D8DfnZg0qlEih3xHHPS/DLpn8WN5jRjv+okttefDDJr5EpmYGMjx4P
	 LQ/QHtPE8EMDnJsQpuutIY0kua4yPc9tEqcWJxfFh48t6IAS6OMDgjYl/JJbzt3bUk102
	 HhG9LZ6qOFsNDkfUzyEQav6iw+TPzulBuXW3fxeZhYmJ2hGV0CP1J0Q/IuIJ64A6s7la8
	 35291gLJAQ4oJomFaKKzTnJCG7V2twizG0yCAwrNmI64TNXTo0fTT3tqBvNXiFNMpoT+J
	 HaAubqUR/onFjgalZLOgfDZJ4oQrt+D3SkrGLNwAGLEzMZPjMYua60QGnY0tkIuKXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVH7tI6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1B4606A330;
	Mon,  7 Dec 2026 20:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lVH7tI6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB88E1F00A13;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677125;
	bh=DMm8TAfXhgn+li/L8rikTWiI0lZOOOggXlEgb0n24T0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lVH7tI6I3FEqt+I49dlWnZfREthDXa59bIRc5EV780Sr4VJ9P8LCSzj0vrfddp4Wd
	 foCgLTkaO9hP4oEZOTos5IgkDD5MjYyWk/vJc6CDs+LHKR2DWH0VHRWeCi+80RYCN1
	 0u/5FCYVtpgKj7d90ROY1Z4GKuPx8d7cMiEgSh/N59H9qikkL3YguAvYsAkM786m2D
	 tRWjx0cqpS22+Nd2LQ9eqxhUNL0aseELJhkWbR05yOY8fZFfvrYjmDpanoHnXHj8wt
	 j6P1Zzn3/K1JQynGqlQH3+Iij2Fs+EJbCXkykTgytYChq10hg94U7VV+9VK4PdJrqE
	 JWaFPRZuAbEhA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:12 +0100
Subject: [PATCH RFC v2 07/21] exec: move unshare_sighand() before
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
Message-Id: <20261207-work-exec-update_lock-v2-7-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2204; i=brauner@kernel.org;
 h=from:subject:message-id; bh=pWVPxAwAMw0YvkeIRqynkrF5yt3eHd+5CejAQJ+duu8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3GC8RXGip7Pv1Y+Bscp95WlO4wQjfvNklt3
 vmJ9adXyXaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdxgAKCRCOsFbVPuyx
 LRfyEADoRfUxRoOmH5O1NcmKGjziclmhkhBiZtJLcYMpXK1Sc1s9plgZEV+t2btk5g49D8XMSxx
 DJHCSoQfGrFjUfYWrIJLhWkzNlK0fpomjyo09k/cLOvdj0TKUZgrJZ2jAqHWJ6VC2yDEmckWhJr
 /CBn1+cWBEQnKDFlKTSEtdhXo8HQ2UOqbA0NgaATrxi5O75Zthuzqd1V3DxHtwy7dS5EnhBChI7
 s7tK6oc3SdWimTVQeV7GhA3qR6JXCcaCvHZ6TN31gh8rxAhAbRiSuNJfS8T+7Y2KV9mwdiW+HAK
 U0x1rqIqQhVKEBxs3pOD+W0WHQfVV07Cmm/1/kK5odzjAP7dWrPxu+m4sZefqXBthuVgNtbwHHq
 HfaBccMdT81VRsdavJ6k+SIFg5kA6l4ZLZ8KgBY5I3g/IHefy2DNxT56jGLMN2tPx05SoGxQNpm
 OLg4+iHrXGwA7lWJcTK7rixzWcY7vdT7DEteMtNAWsXI8ExzIsDm6JYPuRVSzXCskq6JxloU6S6
 PZ4VX7t6iN30wpEEguvvBASZ0vnJl+Vr+lAyPNphKAPU8Do3q5Hzi3Z5gyIhlhaE1apMZdaS8uQ
 3trnKw/qIKo7FCkigqucL3cRPNtFaTRN9MLFzvr2lSztKiUzSNM+RvBVvVfdwDFIe890FIVxw99
 sB9BZ1R3mvYBjrw==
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

