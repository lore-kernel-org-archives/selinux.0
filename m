Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677162;
	b=IWj+NwKKHYzxLbUy3xGbLUI+G89rtZWn+y6icjxd17DF9ZjQVqxnSaQiaaaOU0p2hu5w
	 abbS5PPHZZ5jLqTTZ9/4z2JWt3iHnPSNhbYVR9RyOeMXcCCjnZJr9Pigbt9EymMqcVKWM
	 k4Ju5s29i0eVCRVRvaKKPxGIvbw8DQGqokjeSnrVYcGdN9ZniEv4WFWSk3hr9x/wkyQNR
	 RtIIt0Vc9ypjDJKtZko8qs21CgWNjqLbYR/Nw/ViCzb+2nvp/rBMx42sOZO2b9jAsUp4d
	 TSeLNTAVgq9IH/D8j2sJ6S1IQkGPztR1e5QLxhExZqb5EXFBKAdRtlsVRqJvaUPB83w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677162;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wTUS7rVvDplhIQyAWaKB66fgq1B+BkRTnRYONhUhsgI=;
	b=ZU5/fImMBUpJRrAzCt5Yiw8MWIq384s4nBE+8+un2STDe5PZS7+PBZOlmNJBQs6fxkzp
	 dpMti2doVJo99dGXxFKzjum1UjyYnIIITt+EW/kYxSYRYdi8G/HP3npwC+g6yHitde9jm
	 Sh36unntD46Ob7+2uWuvQRPSOpvgSkKaKOmog40314e4IkqZ13HUVg5JUjgfHn/ImHC0o
	 FcC68P48bJhXUIQ13DsbOKQMlPq9cxWxSwHgN8cFHEw2GKC09SXUUS5xeNRgJKEgb9dMM
	 t2Aldb+HB8Xl87b3qrTYJR/42RI1tVSFTbR4W6rN/wgllzrne3VbPVxy5oFvumfmNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJNLhZVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA3E606A68D;
	Mon,  7 Dec 2026 20:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJNLhZVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DC6F1F0093B;
	Mon,  7 Dec 2026 20:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677162;
	bh=wTUS7rVvDplhIQyAWaKB66fgq1B+BkRTnRYONhUhsgI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dJNLhZVAw0QQDZ18Bf+sSVMs9tXthzV83/hi9MQhzXHJ0LBArZ1ZBLDUNbBjLDpns
	 f6BRMAcFmydNgx1C75g77LE208YKi86Y1GokJr5QcH1A9xXGPpFbgbBG8LJnxdKHKq
	 EZ1aRMa5eUHkKeAU52ZOfTGLMc63lzm/jl0lTJyUW004EvjLWqIGy1xCTIDVA+vSuL
	 l0UXNBJIPuGyNF9CQ+ZHI5f8kOOWTZrHO6hP/6CQO9xrjsC0K7pEZduxT6iOJyqqfD
	 k3op9RgYm9/m0und3NbKAwiQzPwifvEVouk+UmIl4WLetnOq3MrU35fX92+Ggx63AG
	 pmPQ5Q8P9nEYQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:21 +0100
Subject: [PATCH RFC v2 16/21] exec: don't take the mmap lock of the old mm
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
Message-Id: <20261207-work-exec-update_lock-v2-16-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2063; i=brauner@kernel.org;
 h=from:subject:message-id; bh=U9ubLZgppULLo8B2BETz7RWofoe/aWcR7O9LezYh9Qo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3VI2rBuKaM3l2abSiddenBQHBZPOcKr7wUQ
 06RznrUuseJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd1QAKCRCOsFbVPuyx
 LV7fD/4jbDaNx99yrTlg3QnhxPEHCNIhZSEBZOodl6C0TNL/Eq9bYhGDxY8coNt4fr5uNLuAB0P
 fyPVPAba2HEEds6KywfF2yNa+u6XsEFcvIW7yTkZ70YYfkRPhEu23Z2wGl5bxFwwDMD9IgaERVl
 HJOslkEKypmf81DF7NZH3S7Ai5g68iRb69GcIbcFNdjDggarxc2/OE8im8te6zjqkvfcWAFMQIx
 UXo662ObYMtWbEGHhBNvs488PSYqPsytb3LHmz+zhdOYBbpH12Ej295N0YqQrP5thJ+bFCETwlv
 9yG43pQAjBX/hF68jl8eanK/AGGzOeeuzjAxsEUZoIwDJXEQdKqfKtvrb9LDpDx6LDiswbl2RCR
 g9zLHEVlBRW2Z6d9ges/5tOJV/KodX6zfJodXXd+QhMcS3tOG1vsZBsbZqOE7qmPb/NIiSNGW3+
 uxSCp3I/veUosoexppW+cMCdskrN78AbMamFhWzrHwCss95lTB7r50k4WT85QDYdJEWv0YKcMja
 mVnBeuvxItfFe/nbf20U/kN4PDRt8ReQJrDOfWzloQrjWy/kqZ/HTl0A4NgaqIiY6hOarmZb03Z
 NuLR/7Ei3SPSNXRTaMHYr0CTh6Ljdau+B7Cg/V+aWWfTYcOjb8+PTpeiqmBEw30YCx8l7DomST2
 S1HjAoHtqGIRyWQ==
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
index 0771d98434a4..1def3165fa51 100644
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

