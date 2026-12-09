Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828035;
	b=ldfcLz5rMGF/2SWZoRM5DyIR2KjgixQJs5hx7TkzBZBbdtM3F+xYSottgkRpCdSjML+t
	 +CCSchYUroDKTQJe75nd51sZbQ/OE5XsfTunpJiZh6/mfAWEVcXmOaP4TN3+tMvYmG9dN
	 7pqFr+1dN9++TVp4Wzqb6umLOHzENFC/2GfZ+TciVtUcerKxlxgS1rrkQsSoK080VAWgX
	 mwzivoLFHadKMJ9yT9+veh2drd5gjegHFR85cFXVaS5y/tV5rnIWaipTpjew8G5ZiaiGu
	 VT+6shVEBJ6snJt24MZpWy+kH7INZTcuRH4mXz8owC5lUmWRDtF+OgLPAHujLy26WrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828035;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5qKXF2UKwejTlOKwcC4et7v2DLWZfU+/2HXA3p1e72c=;
	b=YagSTAPOvDi3VYFZa7DVeXfvijRtxL/UBJscGHAy+/n5E6i3qpW7UN9AEeLwezm6Rx8A
	 R6am6Fq28itSHtDGyq7GsV9RZzUJCoAUgefTTflrfbwelajMm+8FcV7p1aphg2wnVVWS4
	 VZnWqfy7scb+R8+evqNWvMb9+O3l3ot0PcBwBh1tRgIXLKA3IWYhO/jW+QTCcLVE2Ng0W
	 iwfL9AWtpbFJNBi9pnIRYWgf7JWp1XdnrjjuatsRz4LZzMzidkgmZq+s+nAukOgg/s/EO
	 2+cU4iYSEqcwoLCfyk8yo4ffdwUxVcgAgR2ZjwDTezl5oBCqT0VVdiaUwif4yOkjViw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMBEYSmi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BB0606A689;
	Wed,  9 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iMBEYSmi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE611F00A12;
	Wed,  9 Dec 2026 14:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828035;
	bh=5qKXF2UKwejTlOKwcC4et7v2DLWZfU+/2HXA3p1e72c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iMBEYSmiJYot0kikrJ9spBfgsbn7hxLyPUxNQT05dC2p4fV9vGkZYb4ZLVLdb8xaC
	 9dQcfVjd2deDIn0AiFfbqcsG9ueC4Kp4mBbwK5sDmejhE4h+3OJJTVaWMIr2OrMFB3
	 Ru2QmEo7EMwaOxY7ufG+rlB9W40luVTzMJ/bmGu3dqqCti2jKGGinsaoF/pD0NcxAH
	 hqbMAVCotABj/zIm78Vm2XO11LYRYtUo9I8VH/mIDpcvKUdJNdq41SKmTqROcOqXfY
	 qidTZSrF3EZl8X2/Q9619TmUq0ShMs++X0AS4DUus8e3OD7cGLMia9eG/pbp2UCTV8
	 HoB5iTSSWJgCg==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:52:01 +0100
Subject: [PATCH RFC v3 18/26] apparmor: detach the controlling terminal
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
Message-Id: <20261209-work-exec-update_lock-v3-18-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4181; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CG3xrSZSykq6p7lKTfYCtjtYgevxjGqA5SW60rMwoyk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWswTzR2u4mmg1YNCMhixGqqe/J++n7w6jCJu
 tFb7Oft12CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrMAAKCRCOsFbVPuyx
 LW6CD/9cMdPfBKktKuFVqnBBsLkhkKVLgYSygYpjzdWdCsl0lYquDScBa5iJReoWhGuDwSuZDkE
 wnnLTjOQYAOJYQgiCgiIYwXOcrE7wI4h1OlkRSFO500XrjXkmLXMIurXzed32n0Whk1lIZjZioH
 7IwpOg3vuy/edlXxYFLS1ASSkKBIaaPFWB3IUy9dOPubBZc8LWr8/mdWDwBvK1GiJ9yevrjkmWD
 QVE0Ze8HQqGahRdxXjD02ZXH4ZegAgptd4PQzOPRIPLcJPYQDumlnnDwqgFL6k9tCsVSXEIeaQ5
 HzhUXFMN7DnAgtRNR1lWpE0Omvixp11BsOF4VHxwuNwkJ49Pl4KApdNYKmK9YCmXuO2hpvYEbcw
 xwXdAZhFxOaUyJUG99BiTDN9VWyx9QaZN+Y4cHkQUMTjwyl5cc191FPbxHEuIEZqGdIipwHN04v
 lUSXh4WDGyaF4vvZ1lftCgpAkB7plRz4EQ9GGrEwojTYpL+jmIvJLPqEYjKYzZVhe1uX6Kqdujp
 KhzmJFXCMN3OA3+60WmqI5nbu7/Yptb78JUR6/vouA1KA7Jb9lNCyOL1SnjWF34rmCuDsoQmcDV
 IaaiwH7h3R/NasR7m2syiYinyq22pki3Hs4CVyslFC/bYdmU9waREIKBFnM77nIaHTbq2EXpzXr
 jDcDomfxECTYNKw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the new label may not use the controlling terminal
apparmor_bprm_committing_creds() takes it away with no_tty(). That runs
with exec_update_lock held and for a session leader no_tty() takes
tty_lock() which can be held for a long time.

Use no_tty_hangup() there. It sends SIGHUP and SIGCONT to the foreground
process group at the same place and with the same credentials as before
and it doesn't sleep. Record in bprm->tty_detach that the terminal still
has to be detached and do that with no_tty_detach() from
apparmor_bprm_committed_creds() which is called after exec_update_lock
has been dropped.

So the terminal is now detached right after the new credentials have
been committed instead of right before. The task can't use it in
between as it doesn't return to userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/apparmor/file.c         | 12 ++++++++----
 security/apparmor/include/file.h |  2 +-
 security/apparmor/lsm.c          | 11 +++++++++--
 3 files changed, 18 insertions(+), 7 deletions(-)

diff --git a/security/apparmor/file.c b/security/apparmor/file.c
index 71fd10a5f18b..5d153692c6d9 100644
--- a/security/apparmor/file.c
+++ b/security/apparmor/file.c
@@ -681,9 +681,12 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
  * aa_revalidate_tty - revalidate the controlling tty on exec
  * @subj_cred: the new credentials of the exec
  *
- * Reset the controlling tty if the new label may not use it.
+ * Reset the controlling tty if the new label may not use it. This only
+ * hangs up.
+ *
+ * Returns: true if the tty still has to be detached with no_tty_detach()
  */
-void aa_revalidate_tty(const struct cred *subj_cred)
+bool aa_revalidate_tty(const struct cred *subj_cred)
 {
 	struct aa_label *label;
 	struct tty_struct *tty;
@@ -691,7 +694,7 @@ void aa_revalidate_tty(const struct cred *subj_cred)
 
 	tty = get_current_tty();
 	if (!tty)
-		return;
+		return false;
 
 	label = aa_get_newest_cred_label(subj_cred);
 	spin_lock(&tty->files_lock);
@@ -712,7 +715,8 @@ void aa_revalidate_tty(const struct cred *subj_cred)
 	aa_put_label(label);
 
 	if (drop_tty)
-		no_tty();
+		return no_tty_hangup();
+	return false;
 }
 
 /*
diff --git a/security/apparmor/include/file.h b/security/apparmor/include/file.h
index 807e8e49f36a..df478d832405 100644
--- a/security/apparmor/include/file.h
+++ b/security/apparmor/include/file.h
@@ -101,7 +101,7 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
 		 u32 request, bool in_atomic);
 
 void aa_inherit_files(const struct cred *cred, struct files_struct *files);
-void aa_revalidate_tty(const struct cred *subj_cred);
+bool aa_revalidate_tty(const struct cred *subj_cred);
 
 
 /**
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index 95caf5646128..643da651cb8c 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -19,6 +19,7 @@
 #include <linux/ctype.h>
 #include <linux/sysctl.h>
 #include <linux/sysfs.h>
+#include <linux/tty.h>
 #include <linux/audit.h>
 #include <linux/user_namespace.h>
 #include <linux/netfilter_ipv4.h>
@@ -988,9 +989,11 @@ static void apparmor_bprm_committing_creds(struct linux_binprm *bprm)
 	 * A session leader that loses its controlling tty hangs up its
 	 * foreground process group and so itself. That has to happen after
 	 * the signal handlers have been reset so the tty isn't revalidated
-	 * together with the inherited files.
+	 * together with the inherited files. Detaching the tty takes tty_lock()
+	 * so that is left to apparmor_bprm_committed_creds().
 	 */
-	aa_revalidate_tty(bprm->cred);
+	if (aa_revalidate_tty(bprm->cred))
+		bprm->tty_detach = 1;
 
 	current->pdeath_signal = 0;
 
@@ -1007,6 +1010,10 @@ static void apparmor_bprm_committed_creds(const struct linux_binprm *bprm)
 	/* clear out temporary/transitional state from the context */
 	aa_clear_task_ctx_trans(task_ctx(current));
 
+	/* exec_update_lock isn't held anymore so this may take tty_lock(). */
+	if (bprm->tty_detach)
+		no_tty_detach();
+
 	return;
 }
 

-- 
2.53.0

