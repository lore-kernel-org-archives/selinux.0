Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677167;
	b=dRDkXU4qB94eF28NZAogL30FR/19v603BSKg0/J3hWFQCkCQPDpSgsprCJVuM8Z3M/BI
	 OMy22fbxTFJgyyYOUWBbM+NFBeJGmFogIYuRj84f7zbO3ZWusmKJXvl5cILeWVgdp0z0J
	 n7g6lPxD4yL8Gir9tqPr8J/QI6JoGzg31Xg3fs4LfZMyxhzkr2wL4i33mwiOdLeLPfemm
	 UdFGgb7UiwC8Cu1nvf+cCEAFzVwi5TTVPY/cmA1fOmMb3bKcGA8IF2B6qyp3MaGMcvNXc
	 0BfDBepyx5CPcG34WkS0e7r7S0dqvQyPJyC6777OOefq7cks3SKegi8BoB+nk3UlUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677167;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	b=q0s2tG9XRFbNpt8QIE1WjLRW7Cf7zwDPO0SgonQ0TjhewZjcFQ5PuaGXi9tY7oJB3vNA
	 pW+IpqzBlazwGPw586DvqjOSQPyzS/x/ou2/MS6fT6oOrvlqBSkrIir6AsR9gBIzEWFmQ
	 8j42YEjI0d73g+IFpxVW7s9cKklXqyc4Kp89MI8Vp4DweJaHLswqORTVcS7AUn3fw5NFh
	 7iZ946whTsCT4Lnyrm/kIp769LSBvGbpiQskXP1AoAVvIoOrEpJ/dUZTQWKI2w9hLCQB2
	 FNLm1wcVdswSSev8BSgN257pIW1F2R4J5F4TzNC1wBRZtl6IzIZ6eICrrA4ahmnFgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZ1rQBy8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2140606A31D;
	Mon,  7 Dec 2026 20:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZ1rQBy8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C773F1F00A18;
	Mon,  7 Dec 2026 20:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677166;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JZ1rQBy8jQCYj1kpNBbtNdIhyJJuQQ42f5BtpFhmap/csQCmTWUbQPDxJYspqEwYg
	 btvxceA2gaoQ0Vd0qzpfhEixFb57F339xrzwhO6axMUDD9zddedwQea/PZd/n6XuF2
	 1KiztaY+Kz13bd15ZtQG5iquVGqv3hczCLaDgFlVkj2gJdrDNB06uT71HTaj9npms3
	 PYNgqI2QHQZsnENkB0ZsgfmYN/OMdI8AE+fwTDhXV2WmBtEhyi5E+Z6AL29N6q+eqI
	 kLE1Y/n6OCr0GV0NUuFoVnQ+QTBnyh1FV4N8/7fnTs6i4MK8LjE/kL4CNPUlpEhkaW
	 BemA1+s2FjGrQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:22 +0100
Subject: [PATCH RFC v2 17/21] exit: don't take the mmap lock in exit_mm()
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
Message-Id: <20261207-work-exec-update_lock-v2-17-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CaYSwCwf/fMoSViY/vIeFS7FrBHZLRthgFYXR8dWoo8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3W6QEvmkcKEfgic+Zk1OnWZGJWs5jcu7yrn
 Us0xg8wrySJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd1gAKCRCOsFbVPuyx
 LTHeEACQAK8GpgyG6RHd2OPkrBNomKSRcNjRlIqSjp/7NqKsidp0S+uDeTLgZwNBZSAIC4sv6Yd
 42A8sD5/LiN9zFvxI6EqH+MhjTQWKXh8oCPBrdBpM91Dp0kwUFnktBbtrRReI55DKtdXyr27wcM
 87tPez0oO34lbM/wsEVAMphUJsFbl7+hCDoc+p4Qb78RVYNk94XOJla1kroe8Tyud2PsdRH2ji1
 aNFz6AKT0Vk502qnMFXC8P7bKhZ4/RbRFZ6fJ76KTVYs3zz+dKaPpPR/EHpywTV1shuZ9AXWkMT
 QSPdyUBeccrWSJqiv3RsMQQAxs26pVcV+QWRZtiXeUCRRgjYnImPW0Ir7MdV1Z9xIFMTolYZNJ2
 BaQV4BatDaCEPpIEPs6tkbH+ti7pE3gLx2CNLGBBYpp3+3ttetzvjJa+HIVbmp2qYaO2SRtl18D
 v6jbkeS4Bxnqy2oYzdtl7QTg9+nRHqByuIWQXZUz/xzLd+DCkzKvXiIPixv5cUlvIAXtr2K+V17
 4kkwjKvSLZsHFrckUjVqCz3oSUCzcqfmrSCg+4v/M+S6N7OyiMGVqQcd0c6dZ9jFfY7X17D5GDo
 L4J3D9iiZqsqhgp4v1/n88y1+Worp6b7uL2aCv3L7SG9RJPzbSFmXs1/FFAPAL61I5Ixc7tMdca
 8bsbozBI2w8K9Kw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

exit_mm() takes the mmap lock for reading around clearing current->mm.
That goes back to 2003 (cf. [1]). A coredump took the lock for writing
and counted every thread that had an mm in mm->core_waiters. An exiting
thread had to look at core_waiters and clear its mm without the dumping
thread getting in between.

Commit 92307383082d ("coredump:  Don't perform any cleanups before
dumping core") moved that check into coredump_task_exit() which runs
before exit_mm(). And commit 0258b5fd7c71 ("coredump: Limit coredumps to
a single thread group") moved core_state into signal_struct and the
check under siglock. Since then the lock in exit_mm() doesn't protect
anything a coredump looks at.

So don't take it.

While at it, drop the comment that calls task_lock() more a memory
barrier than a real lock. It's the only lock that's left around clearing
current->mm.

[1]: https://git.kernel.org/pub/scm/linux/kernel/git/history/history.git/commit/?id=99365bd4725d431255ff4bdd51fb3dca60c47322

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/exit.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/kernel/exit.c b/kernel/exit.c
index d5e7bc2af804..38de318a07aa 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -559,10 +559,8 @@ static void exit_mm(void)
 
 	sched_cache_exit_mm(current);
 
-	mmap_read_lock(mm);
 	mmgrab_lazy_tlb(mm);
 	BUG_ON(mm != current->active_mm);
-	/* more a memory barrier than a real lock */
 	task_lock(current);
 	/*
 	 * When a thread stops operating on an address space, the loop
@@ -581,7 +579,6 @@ static void exit_mm(void)
 	enter_lazy_tlb(mm, current);
 	local_irq_enable();
 	task_unlock(current);
-	mmap_read_unlock(mm);
 	mm_update_next_owner(mm);
 	mmput(mm);
 	if (test_thread_flag(TIF_MEMDIE))

-- 
2.53.0

