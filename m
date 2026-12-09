Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828048;
	b=22LHA6JAxHlppx6O2+CUmzYG1Teo8DV0xCzvUaZmG9Z1B7lGTuqz/ClUBKd5F0/qcNDU
	 KS52WQGWCmrufPfp6csTXnviOQIy9Qmlz4yoObb31zw7e1g+GGBhuO6zG0Oyk3nGB5kYB
	 8+Qy8T6GEQH9E7AKy40Vgk+kj0nNdy9WXImyumWdhirzmVCXMGVuuQbncMnm7gCt6lQDQ
	 7/AoN7eB8dsXew0V79u6miPZVMs7c8E7Sxw3UTs1hNA28G2QpGFjTw977gUzrdQzWF3rn
	 sSvVZDiQV4cCC0K+9/5Eu9QRJSMjUhYB48uv4PWZk/pGRujO4HWYnRlzEktjQnfZisw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828048;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	b=rJ8iBPK0HQqeUDCOAa8458M7GfUbCGXN7fPCE7RpWh/nOVpFlDdJrGdNSbaFgzhLCKjm
	 qR5IPl3XhwFso5wclIYvhad4/QNiTWRh0scGHhjBS8m4E/9P0pWJ3fj3M4qDgncXtccTb
	 yXIeBG5It7uVfyaQmSdFIYWBZ/h0eIKTbosEeyRKwdo4tZ6Wi+hp1lZx+BN6oSlU9t7P+
	 rQgH8bfv6icK573ktz+SbVY19fnmioJkUS0Y1AsaacgkoRNYI+e7bnanhdSByGei2NnHv
	 AU3LJVLeTN2IbUhDwN3HsxHb7vnz/Vv0NEh4CxPyUtl+oH3hs7vOXPLmg3wotSZU+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHOThU3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC7D606C381;
	Wed,  9 Dec 2026 14:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHOThU3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5B8B1F00A1B;
	Wed,  9 Dec 2026 14:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828048;
	bh=wr5M978uz6+6IxdA86DVDRpBdxoqopzVTS0L6YAYybo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KHOThU3J0wlI6ybB69bCaJPrLAOJmh8F/5CxlRcS5UxbBI7yPtwlbkiNCd9fRx4tE
	 CTViPudL5AdTc9n2jMdhZTI/K3OKYhqU/ui8/08vi8Z6xGOIKrf0ngAkEhMkSDcSwm
	 Vpq8BubkERlTruQ5EK8DrkyHOtNFMKLb9ZWqhZ9E/8sRl/Kytfiiq77rwKDmvMsUgB
	 H0sXdphXP/U2KqTAx8szzXwGMbsQEyqPJYe7NyvhFGCSOVeqSsfNmz7ZvRech4UGCV
	 9sqBCNF9OJiqDA5nYiZqrlfHzUHF2/DWt6nbBc1f1TvBFRVIPjc17h7nzydD0OFBRL
	 GZAG+SZ+CMvQQ==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:05 +0100
Subject: [PATCH RFC v3 22/26] exit: don't take the mmap lock in exit_mm()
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
Message-Id: <20261209-work-exec-update_lock-v3-22-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CaYSwCwf/fMoSViY/vIeFS7FrBHZLRthgFYXR8dWoo8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs2JpXi42WvNMxophigfBGpJO4/dmMdul8+F
 rzxfvEqLzCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrNgAKCRCOsFbVPuyx
 LRvGEADjhwK7F263p4mM5S3fI4ObdIAJxxQdvxLvRnvVvdFlYVGhZkOqClVuabBpEGDsBBnp0mW
 Jwg9Nq411MExo76FH8z2QuXX60xSJ34xZHKz1hVSNzwHmM5GLm6xYIWjOxEyZe76kUHZc/n0L51
 9vfi+904b66x1EZ4ZYIk0wOtwoCyAFW/EGDql2oatjxEGUiEDuucmnSGHGacjl5w6t21SNf+Hpj
 v92RSMQwtUrdjsmyv/s6L2kx0QTtY5fpEapl0SkWIz6h9tHd/GhH8hEXTmYnlRX1eAWo9GeRoUE
 9t83EmUMtSnXk6DIixzWMKqz1FMYdebzhKqOgjacC6vNFcaO8kRdlVB7S4qTRP5r4385EZ4wThe
 +KuRpr/FfDPWzvT8Jf9iicBuVKxfJAI3gcpwNtjWu2E1JtZ5v7l2NT8HIUgQmKUJkCDvNv1sIUC
 yi55eLTFyxJ9nRgDqKa7MWUH7c+STirBLIyNk52RX3Aul05eEEmxly+Fr0U4qd7ffm9VRoc67N4
 aoKacLjH5aG/4O85u49dW+1wT4rQEQ0YzP+sFwDL3gYFLjfwskh/anRx9wMX8pye4QA1u6mg1pC
 9C8nMFzhrcpZgjsQug17DZVvJlno212U3Mu9MkWaiuXGdSJB8oRG5wg68AW9RFzcpD/z9j9hTHf
 ugeW+z0opBQ5PgQ==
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

