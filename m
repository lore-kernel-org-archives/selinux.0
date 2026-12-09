Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828045;
	b=P56b66lsJYrjacH4tlgIjXUDXSyG/+1AtsUZQZ8+K7qfZJ6FftPC83g3gd/wzpbPhoCi
	 F5jsOXRYlifmNbhTYadd/8RarP1CX8l0dh1i8dP3s54+iF5AfotYYmZpH38GbecviQo9W
	 D+5cviCn5DT5k26T8/nCBcXx0twdO5ZZbAi2V+u9ZBRcYNZgCF20L+JjZbywP/X2Yw6mp
	 QENNB2g77EaxVVA4KorbWG67TkJxVq8VZchcWIQzCtsKqmXdN1hB1YFiUHZN2dzcV7JhI
	 3P0AvsSGfDuKJxJRqJhTRt/u4iK+RTk+xtKOqHT9VSF0vp7jxQUqSGT9eOsnG1jAo8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828045;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mBUs9egSBvGYeRinJOgDw2WAAkCfgyRLykiWVuWRiIE=;
	b=uJ8ST9ZcJ16wQfDrPLtY8qchO8ZNM51V+8gIgs1JPzrTg0P+2zYv3AsXBHO71kkZUmOr
	 gdelXe1SJqIkjQBxj+jpwxusBGsSy56xLVbSyaKTWA7Z8VSG34F1ipxei1LzCnfOa3vlw
	 2yoHQG6Uu6jHMqtbp4XJ77Zr1Z/BXaS9/YbGa3IxSY0YIVX+X5k1+hiAQh1gyGBNVp6Ic
	 LE3SPot9uhjbaCCnI2+/KnUR39k3lefPVdpBtMdG/kWkfIW8Gsaxpx5E7iiSfLeRVv++s
	 CDUr+0kmH5Asa7sAhHVQyt627d/MuVWxtuWyv9EK/piRnCttgNZj0k4VFO42x6WA2mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYJBjZ7J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B45BB606FA26;
	Wed,  9 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYJBjZ7J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EB11F0092B;
	Wed,  9 Dec 2026 14:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828045;
	bh=mBUs9egSBvGYeRinJOgDw2WAAkCfgyRLykiWVuWRiIE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iYJBjZ7J6A6CrsxI6N47pPRZ1ZBf9/0iUG5HE96iZCcxnn0j5fLGPMqp9E60HxjL2
	 o79UFfimeTMYxO5ji5TkUnIhl7oMSfdvPsS2iIETu4Poid94DLMPaun2gvB9Tz+vaf
	 AwV5v2+m8sKdhB0tIN90irJg4vJosnVpo5SzBX4qH23LvTTeX96CY3P3tfzBZdG47W
	 e4ChMHqfyq2VQ9gY21EOuvC3BfG0DbEOhYFZwBV+5qbwL8eHjcVkKP3rDwM0Gmfy29
	 ZjkcnrCq1i7rj3B41MsSkb+E6IAJA9nMTHNpyoZDNPNxC8U6QK/tjn1vtk24w4t8z3
	 Fy7S8WX17yDtg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:04 +0100
Subject: [PATCH RFC v3 21/26] exec: don't take the mmap lock of the old mm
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
Message-Id: <20261209-work-exec-update_lock-v3-21-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=brauner@kernel.org;
 h=from:subject:message-id; bh=j90moLgaGrGYEhKDfyc+cvcFWIAoXFzf2/mKKBp5WOg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWs1/mYScPKLJMBPU1rNS2ESMxgPXPEAYO+vy
 x83+WNl7GGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrNQAKCRCOsFbVPuyx
 LZ/sD/9ldYhu11RmJL0tyKDFgSRoJtuCymVCFYXoP0Fxx269cp4tRC72cyce5dJpHYnC5Esedjx
 mtl6sv36jyfXADxbzpmN5Gb2ZlwzbK7z3YReZiMBeQOaO3fFxwSNe40J6AKiySsgrQXldpfolFC
 YsA1UM1zpwt+LXkqfUfVf2WiHzXdY+sM2BPm0zXkg2fmMaAB6ubM+r/oys+8dkk66g8zbHe/TMM
 QzeAKhx0J1a6ocETCyOVzjlGrTkh7j9UE2TmiUY6SDMYnkyyPTF7DEZhFC4CItgc3Xyd1LlJOiE
 7YTvPAIBJiWs+qkn1fLiYeS8FOdrCE1GLoxaPjoXBwFW99QD8RUvQNtXQSZZl4GmQJ7lMt2pc5n
 pYhO62SaNyzYsjYkQDjNEZvccUihVF9Kiv3b6S9BmkiOVyizqKRwHnD1N7PaUAhIYbJpjY/46Og
 cGy6FOqhy5OjKX+ovX5vz262918lyaJQWGUHrJAjNIRR/kLytwZsY8npNM77Xw48bBJaiq0ONi0
 Sl6DmjeQVHGA/WIr+ktT0E3MsapjPKnOwZjnJNn83OUyiNINCX/WoE4CMhRAZ5edsnXrQRg3tsh
 ydMKGaywS1q3xzDf4mjr981VNm8vO2MmfsTwvs4Wl5F86JBd/f+ee/2ZEBjS1rGdTwfv36HHa9m
 DvLCNXBNYgjHFbQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

exec_mmap() takes the mmap lock of the old mm for reading while it
switches the task over to the new mm. And it does that with
exec_update_lock held for writing.

That lock was only ever needed for coredumps. The coredump code used to
take the mmap lock for writing and then killed every task using the mm.
So exec had to check for a coredump in progress under the mmap lock
before it left the mm. Commit 7e3c4fb7fc19 ("exec: Check for a pending
fatal signal instead of core_state") replaced that check with
mmap_read_lock_killable(). And since commit 0258b5fd7c71 ("coredump:
Limit coredumps to a single thread group") a coredump doesn't kill
anything outside of its own thread-group and doesn't take the mmap lock
to find tasks anymore. An exec in the same thread-group is serialized
against the coredump in de_thread().

Nothing else relies on the mmap lock to keep a task from leaving its mm.

exit_mm() takes the mmap lock for the same historical reason. The next
patch removes that one.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index 351aae7d518c..87ea944d3183 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -861,19 +861,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	if (ret)
 		return ret;
 
-	if (old_mm) {
-		/*
-		 * If there is a pending fatal signal perhaps a signal
-		 * whose default action is to create a coredump get
-		 * out and die instead of going through with the exec.
-		 */
-		ret = mmap_read_lock_killable(old_mm);
-		if (ret) {
-			up_write(&tsk->signal->exec_update_lock);
-			return ret;
-		}
-	}
-
 	task_lock(tsk);
 	membarrier_exec_mmap(mm);
 
@@ -900,7 +887,6 @@ static int exec_mmap(struct linux_binprm *bprm,
 	task_unlock(tsk);
 	lru_gen_use_mm(mm);
 	if (old_mm) {
-		mmap_read_unlock(old_mm);
 		BUG_ON(active_mm != old_mm);
 		/* Defer teardown to setup_new_exec(), outside the exec locks. */
 		bprm->old_mm = old_mm;

-- 
2.53.0

