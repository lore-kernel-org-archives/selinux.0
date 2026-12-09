Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828029;
	b=lSsSI0zp9T8w7nQFN9b65UwVn+eNxszm/y1D+i1I3aXcM17ALTzhs2LJj+JhCPxqABVb
	 Kb483waUX4yfeD+oVesuLo3L0U4MRQv+ufsokTtDzeXoqOldo8XIDjRT5Ai9k/DO2WuPR
	 yJn8aTm8j5MHKSfgswkyEEhEUQ8TDC2Y0bQln7uZCd13/GIKVamwzvNdxd5ahuNqHuP/j
	 fRrBvAYPeFhjiWX6rXLAYnghh/j3UvDzVcbN77ds+yhR3hbRgvIXqQFWtgVBEtR5E4HZX
	 qrn9hDkaTzPKVwv30xxrwcHQBRZuCDUKCkYxIOCsXTk6u7Ymc4sbWrjEg7iOmvxQ7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828029;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=5Ob/Drt6D41I6B2RNO+RKZaNXp0JNQCsdmZo0YPjtOk=;
	b=LLUythEsjkblyc0x63KojIcZNKIMLSTj616D4yjrZ9YTRAe3QuzqNn575Szi+A7tDYQJ
	 0lhHEnBnNx0Bkm22bpRTnCXQMMwC4pKvukWRl/8R0/Enx29Nccx8LgW9KYUB0TP9hnV7k
	 YEpK35dx6BFzkw/0TUrmfO6T36P7k5uaehG1SI3YfdAsZE8es4uhsGC1zSEM56P9BRwlE
	 CGLbYFuwWgpqgMP1lLY+THTe/zR4xJiZZh3cYH9VpZUwgmqrv9IDYlEt9HhaaMqmewZTz
	 whvGvFoPmRaWuZgFf8KQEkfEcHa8uuXg4a53kDhhgzf42blXotcSl9YpKxXwJ4+9GYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hUjP1gk/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BF3606ABBE;
	Wed,  9 Dec 2026 14:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hUjP1gk/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3F31F00A13;
	Wed,  9 Dec 2026 14:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796828028;
	bh=5Ob/Drt6D41I6B2RNO+RKZaNXp0JNQCsdmZo0YPjtOk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hUjP1gk/VMBklGw77tYJ3WAgYpNECHLilEdcpTULDsj/HdFub25xHrAiyIS6cEznu
	 ZW//7X8xbXhBI9CiNa1qhUzYwVDplcQKiR7gvpu5/xHpnKH+SQRvo7t3gMbxjhcrd0
	 iZKQAqe602V+Xi0V3BaQitrCs9nWGSXzdVbyz2F51DZYFZc1pdVNECQEK6SEqgtJ/r
	 IM6n3FjJCEmqTqKpVgvojNUlvSwTV3JqbneXgcaUiAP8k/esW37qFciUmtUej69ohE
	 JQmIlSTq8IykvFqjekdsVDbYIlsV0Z/lSM6rnRIgcn52mu0PglhP42z7svVkmX4mBT
	 0Nxdf7rjJATUw==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:59 +0100
Subject: [PATCH RFC v3 16/26] lsm: let bprm_committing_creds set
 bprm->tty_detach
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
Message-Id: <20261209-work-exec-update_lock-v3-16-c581732d7247@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5350; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rOoN12/RgSCBNaRvrbY2kFpZExOO9CPnEVTU4tSq+HA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWstgd9MQ/kJ8R+aarc71Nn1LLuApyKl9+5eQ
 eJ2sQc1Z86JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrLQAKCRCOsFbVPuyx
 LXHSEACvVpUx+aOexTJw2yrPy7OVhoHNJ9cJLnhtcoPjZFJV6HOMi5jSmYzb2R78Wn8tQDswdre
 P+JT+KsNjUZUmVA1Fq1lf9b5DL4CDWaHB9Rgu8irkCNqAMMub+yeY0XlrF/DWqt6Vjgu1Jd+RPY
 Xq5i5pEJXKdOehagSDZOCl3X6ps8CNb5YXC5B0EqymMBHjVIfS9Yyveby5GPJ+Uy95OGLiD3PpP
 6jmu2BWiqLUiWC3w7z0xO2GF7irzta6TTZI8571o9H2KMkcWbOvw8dENcXTFIoHN4iH/D4SuxDV
 B3bQF/RMClRrJYKDeiqcjogoPkeqdDZ6clKrdMb8P3A4voQvP2qFlStjXdTZXo/SKBw6pUXJgBt
 +pRRXEwwBBvB/gvzd1EQevQGVct8dhdyLqHVOdkIip9Jx/DpqXal/21RPgi5z9/Ych4Qo8FjEoP
 pcQW2CxsArYHPm+BjCQ5245S1zqm7F6BMBizOcRQ0uP7HpTLTDwfvKsHfcB3NtfaV1dkHfc9IPw
 bepWuk6TqR/DPN5KSkEdLj8KNwCzgJXdVzAz94WpvCfO9fIQbW2Iht+/knc3Sr8cf2BKPsSKQOO
 EhjZvA05Sc2jM20NQXysvc2++wHcNC2PlF01XPALZ1SXVt+2gApG4M09rcvFGyCSxOADGBA94jB
 mja+ITY1i6NjSZA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

SELinux and AppArmor take the controlling terminal away from a task
that execs into a context that may not use it. They will do that in two
steps: hang up in bprm_committing_creds and detach in
bprm_committed_creds once exec_update_lock has been dropped. So they
need to remember in between that the terminal still has to be detached.

The bprm is the right place for that as it lives exactly as long as the
exec. Add a tty_detach bit to it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/binfmts.h       | 8 +++++++-
 include/linux/lsm_hook_defs.h | 2 +-
 include/linux/security.h      | 4 ++--
 security/apparmor/lsm.c       | 2 +-
 security/security.c           | 2 +-
 security/selinux/hooks.c      | 2 +-
 6 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/include/linux/binfmts.h b/include/linux/binfmts.h
index 2e87faf9a8c2..51ea279861a7 100644
--- a/include/linux/binfmts.h
+++ b/include/linux/binfmts.h
@@ -62,7 +62,13 @@ struct linux_binprm {
 		 * Set by user space to check executability according to the
 		 * caller's environment.
 		 */
-		is_check:1;
+		is_check:1,
+		/*
+		 * Set by bprm_committing_creds hook when it hung up the
+		 * controlling terminal and bprm_committed_creds still has
+		 * to detach it.
+		 */
+		tty_detach:1;
 	struct file *executable; /* Executable to pass to the interpreter */
 	struct file *interpreter;
 	struct file *loader;
diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
index c1bb7501d530..9c33a7bb72e6 100644
--- a/include/linux/lsm_hook_defs.h
+++ b/include/linux/lsm_hook_defs.h
@@ -53,7 +53,7 @@ LSM_HOOK(int, 0, bprm_creds_for_exec, struct linux_binprm *bprm)
 LSM_HOOK(int, 0, bprm_creds_from_file, struct linux_binprm *bprm, const struct file *file)
 LSM_HOOK(int, 0, bprm_check_security, struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_revalidate_files, const struct linux_binprm *bprm)
-LSM_HOOK(void, LSM_RET_VOID, bprm_committing_creds, const struct linux_binprm *bprm)
+LSM_HOOK(void, LSM_RET_VOID, bprm_committing_creds, struct linux_binprm *bprm)
 LSM_HOOK(void, LSM_RET_VOID, bprm_committed_creds, const struct linux_binprm *bprm)
 LSM_HOOK(int, 0, fs_context_submount, struct fs_context *fc, struct super_block *reference)
 LSM_HOOK(int, 0, fs_context_dup, struct fs_context *fc,
diff --git a/include/linux/security.h b/include/linux/security.h
index e1a85b2f7005..1694a1f08c8c 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -361,7 +361,7 @@ int security_bprm_creds_for_exec(struct linux_binprm *bprm);
 int security_bprm_creds_from_file(struct linux_binprm *bprm, const struct file *file);
 int security_bprm_check(struct linux_binprm *bprm);
 void security_bprm_revalidate_files(const struct linux_binprm *bprm);
-void security_bprm_committing_creds(const struct linux_binprm *bprm);
+void security_bprm_committing_creds(struct linux_binprm *bprm);
 void security_bprm_committed_creds(const struct linux_binprm *bprm);
 int security_fs_context_submount(struct fs_context *fc, struct super_block *reference);
 int security_fs_context_dup(struct fs_context *fc, struct fs_context *src_fc);
@@ -758,7 +758,7 @@ static inline void security_bprm_revalidate_files(const struct linux_binprm *bpr
 {
 }
 
-static inline void security_bprm_committing_creds(const struct linux_binprm *bprm)
+static inline void security_bprm_committing_creds(struct linux_binprm *bprm)
 {
 }
 
diff --git a/security/apparmor/lsm.c b/security/apparmor/lsm.c
index e3d047f18be2..95caf5646128 100644
--- a/security/apparmor/lsm.c
+++ b/security/apparmor/lsm.c
@@ -974,7 +974,7 @@ static void apparmor_bprm_revalidate_files(const struct linux_binprm *bprm)
  * apparmor_bprm_committing_creds - do task cleanup on committing new creds
  * @bprm: binprm for the exec  (NOT NULL)
  */
-static void apparmor_bprm_committing_creds(const struct linux_binprm *bprm)
+static void apparmor_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	struct aa_label *label = aa_current_raw_label();
 	struct aa_label *new_label = cred_label(bprm->cred);
diff --git a/security/security.c b/security/security.c
index 8fc135e6cf08..abaad5fe0b03 100644
--- a/security/security.c
+++ b/security/security.c
@@ -871,7 +871,7 @@ void security_bprm_revalidate_files(const struct linux_binprm *bprm)
  * Use the bprm_revalidate_files hook for that.  This is called immediately
  * before commit_creds().
  */
-void security_bprm_committing_creds(const struct linux_binprm *bprm)
+void security_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	call_void_hook(bprm_committing_creds, bprm);
 }
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5c964602b110..77af01716d51 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2554,7 +2554,7 @@ static void selinux_bprm_revalidate_files(const struct linux_binprm *bprm)
 /*
  * Prepare a process for imminent new credential changes due to exec
  */
-static void selinux_bprm_committing_creds(const struct linux_binprm *bprm)
+static void selinux_bprm_committing_creds(struct linux_binprm *bprm)
 {
 	struct cred_security_struct *new_crsec;
 	struct rlimit *rlim, *initrlim;

-- 
2.53.0

