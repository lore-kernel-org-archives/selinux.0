Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828032;
	b=iwUvE4qMkXI06wPFwXbQiC6gjnWMETwKOgW18jB0JKJqueuTKMwyyu88eTR4BGuXFRl4
	 CTGpKhai+GSDk3qq1NQKuRQUuKI9sem3cZl3Dhvpv1w3eeFCreAxntI+/iLVkzLQn/QOn
	 Dm258e9jRnax1UVn+gxpPi1uIcV1H7Ym6yJAPS0FxO8nbSClxNIwBnC2ZO3CjlkASTd+l
	 6PlCo8RsVp0pQEUp4GOayKdkj+koIoIeDO/P1yczx24oGBN6EOA+bJgpVXhRnmGMpA/8C
	 rraVrwNuChO2YIqX73V2QpfyPfw+cVoqCjM/WmgBB5OYWmnvKGQ+vtoQw9xRgqJ8t3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828032;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BKFL2lMmBjcPCbCYcZBYsT8jPQ5xExHyYLIC8OKXBeY=;
	b=4uAQoOJ6n3gnPXNcdD6xYL6+rZMqm/4Xc7HKa2vpFssF+pqPeATQGAS4VXj9T6n12Ev7
	 iZE22mpcPtea3W7L+AYtXaFdCF9/mgxWR+WixrZwMlLb5amAXESc+H7exVjTZwHYiKpqe
	 pY/icwEyNAsiGQrs29Kd1LQtnDGXLcxPuefxp0o3Jcn7fVZ97FlHgmatLF+SOtzb0hK5o
	 JKjYlzfwscK20cyCYdh/jGvyTPoS6Ny8h0dUV5cmmLeJzPMTEJu2SsQiWKKJT12c5EWUV
	 ZgxjsZyek0E42f/4PtFrNM2AYUxqG+zgaYA93eoyUP0FjX/8aUlRcsMKqWhsNW4xtRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d31hRmIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5D960A5BCE;
	Wed,  9 Dec 2026 14:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d31hRmIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317E41F00936;
	Wed,  9 Dec 2026 14:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828032;
	bh=BKFL2lMmBjcPCbCYcZBYsT8jPQ5xExHyYLIC8OKXBeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=d31hRmIx40nlPJfd0D/kJT8FQtugamooakvsveju68wAMwt+InCtyDI9VeHRgYLV0
	 WytbOMLUr2n5opqX7CZ9Hf99x+iih7BSfi+J7oafldiv1QMD1RZXmTj9pkE29LI0H5
	 C7A5mD61GOAjpZkMvwGcqxoPSfkoR36Voan69nPndfOtZzQwVCZlbpZcEeOVAUJgIZ
	 CX3sNYBE/ex3T5lo8R8HmaKavItMqYnoB8Um/gR1O5z0WWmRB5sCCdWboBgbxGYNSs
	 8+cStkttaLWvMBecUJ5MLpNKTPQHTKCNAWT+opPBVZCBPkb9vxEBfo5PfxVsROC0rW
	 trr+EK5BJvp8Q==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:00 +0100
Subject: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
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
Message-Id: <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=2/dIIxwMSdteINw+LuFbBX0lbWUzdG0NIQKAEerfK0Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWsua1QGJABbkmUujkcp2oVu6sd8kDls/f0ry
 +vYeN4PE6SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrLgAKCRCOsFbVPuyx
 LWjZD/9qCB3yuzFWeS43g4bNx+WCpG8/XvaBuuRMQwTodrzHCympIR+7b1TVfgz90jGoLmS61nQ
 6diHhI0c+ZFDnZSVY4zTghXdXDZnsVO3eQaU3OseLwXHPOjn9cncKgS10xD2lB2fDw9MZlpk46R
 sJDH9EM81sdpo4+dfx0F7vBfdNP01BxoJZUVoGfLhqmHfIaSLTqmtv8nflga3YyzMwpnb14srk9
 72SnPXl5bQQQOx9moCKRK1BGwccZ+Gf/MiQ1eynZ8g2H+EL22qreOpsfO0YbGd90JYAXuYbT2Zu
 Fs+pPqb/+J/H/rb3qQKbMjzHDDZKXy8n6ufBMwWxnhS40e53o7+c69kVPHNlVaTuUml1Ev0kTLt
 emmf9+lXF58W3P60YsrKyw+EzIxS3AQ04ekkt82fENFZNIzxYMonVZioh6lc4Rmfn5behPnsonZ
 RvveI9Fh3hcRsTnPLe4eyshp8gzz6XcdwGmqAHv7AIyuoDD7DwONj87e5xSLMS2niSHH/kPmGqy
 g3Mm2ZYYCPb78U6wogREPDv55iFTbSCuhiBvS6OJIqkEIqJntiakUTCbR4p+2CVYqOc91PpM308
 KGI2Fzfs6Xfkv0bfnvq4obIMH1gUzTAIBbMkxQ0LgwBOdzLE/kjK3yuhXRF2XtVGtu31kYke+uP
 ZnqAoaTvmgJgxHg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the new SID may not use the controlling terminal
selinux_bprm_committing_creds() takes it away with no_tty(). That runs
with exec_update_lock held and for a session leader no_tty() takes
tty_lock() which can be held for a long time.

Use no_tty_hangup() there. It sends SIGHUP and SIGCONT to the foreground
process group at the same place and with the same credentials as before
and it doesn't sleep. Record in bprm->tty_detach that the terminal still
has to be detached and do that with no_tty_detach() from
selinux_bprm_committed_creds() which is called after exec_update_lock
has been dropped.

So the terminal is now detached right after the new credentials have
been committed instead of right before. The task can't use it in
between as it doesn't return to userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 77af01716d51..e820695b6684 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2480,8 +2480,11 @@ static int match_file(const void *p, struct file *file, unsigned fd)
 	return file_has_perm(p, file, file_to_av(file)) ? fd + 1 : 0;
 }
 
-/* Reset the controlling tty if the new task SID isn't authorized to use it. */
-static void flush_unauthorized_tty(const struct cred *cred)
+/*
+ * Reset the controlling tty if the new task SID isn't authorized to use it.
+ * This only hangs up. Returns true if the tty still has to be detached.
+ */
+static bool flush_unauthorized_tty(const struct cred *cred)
 {
 	struct tty_struct *tty;
 	struct file *file;
@@ -2509,7 +2512,8 @@ static void flush_unauthorized_tty(const struct cred *cred)
 	}
 	/* Reset controlling tty. */
 	if (drop_tty)
-		no_tty();
+		return no_tty_hangup();
+	return false;
 }
 
 /* Derived from fs/exec.c:flush_old_files. */
@@ -2568,9 +2572,11 @@ static void selinux_bprm_committing_creds(struct linux_binprm *bprm)
 	 * A session leader that loses its controlling tty hangs up its
 	 * foreground process group and so itself. That has to happen after
 	 * the signal handlers have been reset so the tty isn't revalidated
-	 * together with the inherited files.
+	 * together with the inherited files. Detaching the tty takes tty_lock()
+	 * so that is left to selinux_bprm_committed_creds().
 	 */
-	flush_unauthorized_tty(bprm->cred);
+	if (flush_unauthorized_tty(bprm->cred))
+		bprm->tty_detach = 1;
 
 	/* Always clear parent death signal on SID transitions. */
 	current->pdeath_signal = 0;
@@ -2644,6 +2650,10 @@ static void selinux_bprm_committed_creds(const struct linux_binprm *bprm)
 	read_lock(&tasklist_lock);
 	__wake_up_parent(current, unrcu_pointer(current->real_parent));
 	read_unlock(&tasklist_lock);
+
+	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
+	if (bprm->tty_detach)
+		no_tty_detach();
 }
 
 /* superblock security operations */

-- 
2.53.0

