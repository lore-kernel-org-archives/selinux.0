Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677158;
	b=JqZseQ056LZrGO1V8bgT0tuFtkz8mhzThZ2vsBAWAGqbEdz1z3pOp0sQvUieYGpIZZ80
	 lkOUwWhO4hgrs2qNZWxfCGQiA8DGN1E3Xk5W8AswCF3sJOGtnUkqUrpgxKfi6pvWnYjRd
	 YkyhDCCOVc8Pm07+q1HJu9XR9XBIRYayu4kHSj3NxihmI69RN87kuWSV/qEY7CUKGpZi/
	 c6ly6MzOBTpLC8uk7cANOvbwKGhXZXi9fP020h2cCsW0XWbMT8tIMr7Mlj2JVHQWyJ5z4
	 lElbM/YYAFdA4Tcww9yb2fuLP1/kA9RrbdTPhspgGaOLW7KcmE7WS4AzZTJDaFjlBug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677158;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KviIgMT8b6+ACKtQ+IyYKlfLj+iV17xtHvBUzJo2bf4=;
	b=h8Qhy9FfqbmD9j9OD0OfIE0vjyaoHFY40TVt5AgObHVS+L9y0r2cNdz7aJPAhe7MH9Cg
	 wAivM2BY+/C7KhSXci2NiE8nMYf2VxHsS9hrsbyemjjbJVzpQ9eUgUzRRmo5/7Xru6K3R
	 nPFuddq+Ux8C+1AbNHOnXcWHB+/X2ickObwxG+MBlI52skQgAyFkGSNx2J5iKFyKw7fq0
	 fbquubx1UaQiQaOmXp8irti4+oHtKf5LbMREztzKbO+AYUgOMisUoeU8Z1iNe/ngTh/uL
	 QlShp0SYXDqUw2Jz87S79xaHQuiTo7rgdptgWnnYwaMd2QRWLJsMe6L5iRZ8VdcMgtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW15h6DW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DEB606A32F;
	Mon,  7 Dec 2026 20:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FW15h6DW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE9B1F00A04;
	Mon,  7 Dec 2026 20:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677157;
	bh=KviIgMT8b6+ACKtQ+IyYKlfLj+iV17xtHvBUzJo2bf4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FW15h6DWRAkwq4zeggnptOKi/eHxSEMeSKaS2eEkPtG0KQfWHRV4GNQ4RDuqrmrto
	 SlnKWcfDGQuwj+eUEzl4LSTn1xoYGkFr5Bzhy1A7JTL1W5NCWoH2b6Q7FzfpBMnSb5
	 4S3XnmYid+DH4T6BzMKavEuTGF1gOCwjtGi66J3ym4SPTYbpkPaZO3dk9WJJ/w/whY
	 GQoPnFgNyOBNVNhZ+k8nqFo1/aXimhUe1+IbUgCxGYK782kBc/eQ61NzwMkFKrHdhr
	 47LOBL4Hyneb6oEjC+IMm2Mh50pJ/c5skuzJ8vCdoG/1N/nZYgX/PCo804LyGingoW
	 OJbInJyV3YKkA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:20 +0100
Subject: [PATCH RFC v2 15/21] exec: switch time namespace after dropping
 exec_update_lock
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
Message-Id: <20261207-work-exec-update_lock-v2-15-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1621; i=brauner@kernel.org;
 h=from:subject:message-id; bh=x4KPEsojf+FZ7GwFNmW/MYQbrSgEPCtmezgitlX3O90=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3TvOAFp8tXJZWk9JfjC+iXL097kUq7oLHD2
 ODRKx4kWoiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcd0wAKCRCOsFbVPuyx
 LUktEACS1RfsmOL0T0qwvfWD9bMi24TdJ3UrRlCcGYcnz6wXo3xZfIoYqG7e36y+SsuNLxyxhlQ
 i/kvGvggTGlJfQSbjAhXlkjjmfW+XBlXv+6hS+7lj+WD+uRH9XQOeyb/ieeBpT5RYEVIBvg+ODO
 CKDekjbisW07gnv2S7xtiVMbiZCi+AyBHhDf5wMCM3frSpAhcHqB3MSxZmbcsYHoTLs4D4qVXMU
 usc7K5WMNq2dbzUCVdTHkRvR5WfwwMpztuF79bJWhDUTOpwDi80XHFHrAPNsw3xUKmuhoka7FLc
 M9MmF5UA5XY/338sR92rbxs/asPSXly67BhhfvqB7DaMLWQsVsxqHSSvZ49wt9L/cERLt/yIBBC
 5afXQCERqUMezZ2qWOCAamlCxq0cSp5E+kD1hr/Zj7HjzR4P1/oMhkYqcWHOGXnIkL6W5xDqE4X
 foXa7U04bCJMZFvsvf7REjp89IjdBFs7tC7ziv6kk8R/toFPvwc8rox3NPA4s+yfsOQ0a+jo15t
 UR9hFKrNKkBgGaBzkd5JRWwc1NIVpjkuOwX+UhJsfjxY1sZLoRoN0yL1KNs+FNUAdjmawiXvqjW
 GkfxhWneT8SpG+bLS6UbMiHmpmiyKbcjuB4Oy1iHQJ6ghDyQILCUzK3CqQoDSlSkUeytYTPHIUB
 DwbsAuMUMIIn5fA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

If the task has unshared its time namespace then exec moves it into the
new time namespace as it's getting a new mm. That allocates a new
nsproxy, may take the timens offset mutex and the mmap lock of the new
mm to switch the vdso data and may drop the last reference to the old
nsproxy. Currently, all of that happens with exec_update_lock held.

The time namespace switch isn't tied to the credentials changing. So do
it after exec_update_lock has been dropped. It still happens before the
vdso is mapped. Call it after security_bprm_committed_creds() so there's
no failure between committing the credentials and telling the LSMs about
it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/exec.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/exec.c b/fs/exec.c
index e039313cefee..0771d98434a4 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1272,10 +1272,6 @@ int begin_new_exec(struct linux_binprm * bprm)
 
 	bprm->mm = NULL;
 
-	retval = exec_task_namespaces();
-	if (retval)
-		goto out_unlock_exec_update;
-
 	me->flags &= ~(PF_RANDOMIZE | PF_FORKNOEXEC |
 					PF_NOFREEZE | PF_NO_SETAFFINITY);
 	flush_thread();
@@ -1353,6 +1349,11 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	security_bprm_committed_creds(bprm);
 
+	/* Switch time namespace now that the task has a new mm. */
+	retval = exec_task_namespaces();
+	if (retval)
+		goto out_unlock_cred_guard;
+
 	/* Pass the opened binary to the interpreter. */
 	if (bprm->have_execfd) {
 		struct file *executable = bprm->executable;

-- 
2.53.0

