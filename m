Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677121;
	b=0K70JcWN9A6Jh07x7qKwkkHDhlCQSMVC5sYqbDzuC70juCKGIr78Jn/w8F1MXCVAcQqF
	 PuOVKfJrbGslFP2Z3rbkg8Fcep0QNI8a8534G9g+AUy/z4qC4s0YDEtQ23+GzJ4iRmWkG
	 y4DeiwyqNKPXLv7ZTPvTfCW+bI50RWWhb289eRDMZ/oINrvdNryhCDx1AikqRGuZVAEE5
	 UkfEyiV1XIg6/sfCN1HwaZ0q8JaKe/fsrc/UWKdyBU1Ej+jYzE4upeCslodp5axvdOi67
	 CQ5xs2rNroUDLsU6a9+dW0c7cJ1nAd3iVi8vEuvVXGj4Tn5YQqNt8lBwOe3OlIXRvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677121;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	b=V70x4pYSq2ZQWTmtD+AcaPKQ9comAWmG8evkNCtmemRQURWSWa5XBxTN72Lptax+5hqv
	 hYAF0tfUFUh+yLoNXfTLQhibjdA95/U7xDGOSs0cxAiZvJ2FTKqs5C7wFCl2BK8EfmNfE
	 5oDXxOEyVvWEWv5AXSIivhPs81Mp2wAkgwFFB9DV5eOSXyLzo+lIMLgY7haofpOwxXyN8
	 uK/t0MmHjUj/1Ap/Aac8a0iXTrpcoITKORq8Nr49t8i43C9dGPyX4AnikITQGly3MdVAQ
	 GBYfXmuAXb6Ir1BRUl25IMYQOECWKu0WpGckRaPULiwKCcLC9RtO0ql2p8DJkifW7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg1etXsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCC6606A32D;
	Mon,  7 Dec 2026 20:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg1etXsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 194031F00A15;
	Mon,  7 Dec 2026 20:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677121;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Eg1etXsa1qH6xaF6juaVPoRgqDuDE4GeEUS2ZNBF7y8Q/h/JjmKwPHHokt1S6jh0H
	 nmn2jNU8zYFIRJGY3GwD+Rb+aPSLw7bPFpEFFWJhZTC8T5QpMtSmdgo9ACDpgtzNFT
	 DrqRQudjh/wsoZX6yPSuDBUJFBq9X0EtLNDM+NzigDhp08cwJGdb1X4La1pfkzfax6
	 s5cFnkV5vKQzEAx9jliJTs+/Xs0w6Nwv7Gwpq01TEO8qqHy5mVvy3myNYANExDvWwf
	 b3e7PUZD1at709G3fXv6qJIaXibacSTGZuug4zBL8qC4YlugnOVwqWy5HTMTRvZzMU
	 9XvBKHp0izkvA==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:11 +0100
Subject: [PATCH RFC v2 06/21] selinux: close inherited files that can't be
 replaced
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
Message-Id: <20261207-work-exec-update_lock-v2-6-74de97910ece@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1934; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Ti7W5OTtHH6ud/ktLrd+rizsrYKY3OnDyDw6uy8LnL4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3EVqTL9GxjJS3upFzd0IpKlXpXDG8NcsC0k
 VybqJ+cLJCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdxAAKCRCOsFbVPuyx
 LfH1D/9FrwUp4/WFXR+F5kQBTQP1P4kGWV4b/4DH3UE/6HloPodwsoe9i02THWUPG9yapRsusGg
 NgVodQzjdb/EPWl+Wuw0RC4sg+W91dt0kj4H+2iyDst/pMU33ro9bwCn5VHsQw93JPqt58wlz/f
 eFOfZdxG/2TH9ZWji0Z1h57wDwTM8SIJUMTuLMvgIiy3o/KtlH6EIKk50bXi2ZdUh8J9JMpbY/u
 OdZA9OLLunPh1CtXRDCmQbfJvoVjy+yWvJoYeV62NEiifHI8n1je7obbQm/VMTIsbMeh3U+EVsJ
 FH42ceVfL1t5E5sAV3AfV32deGD2AhDUSQZmqvqIqBrVX81Erf1weZXX2bA0hTr5hBsH/cep8mC
 oqyOMUFQSkhpI5tIK1QRfoRsCx/kliAESA1PD7C2Ku6qPmN14Ww4Jo4/eRPQxJc/FQtUM7EKABD
 H/7596Pm121no4IKcJmfNPG34HmCqDtsioYw200lF5nJBFsN//KOtWg967TMChFzf7SEOc/9tD7
 07a+o8NDSa3gqFLaTOwXXgNcXaT4ieh7wi5U+CzBBbEiYQBHYKSXvbioL5jw8FphI6sr2crudpn
 eJ1+MAyqI0qqpcJKLS7VlZQcaqvxUCtXXZNxFtMFgERsmy3UtPSWLIEQfaHy6JjulAmNi3/bUab
 Wo9y3eLDoiFdp9w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

When an exec transitions to a new SID flush_unauthorized_files()
replaces the inherited files the new SID isn't allowed to use with the
null device. It uses replace_fd() for that and ignores the return value.

replace_fd() refuses a file descriptor at or above RLIMIT_NOFILE. And a
task can lower its own soft limit as it likes. So a task that sets
RLIMIT_NOFILE to the number of a file descriptor right before the exec
keeps that file open in the new image:

	fd = open(path, O_RDONLY);	/* 3 */
	getrlimit(RLIMIT_NOFILE, &rl);
	rl.rlim_cur = fd;
	setrlimit(RLIMIT_NOFILE, &rl);
	execve(...);

The new SID still can't read from the file as that is checked again on
every use. But it holds on to the file and what isn't checked on use
like lseek() works.

Before commit ee97cd872d08 ("switch flush_unauthorized_files() to
replace_fd()") the file was closed first and stayed closed if its file
descriptor couldn't be allocated again. So close the file if it can't be
replaced.

Fixes: ee97cd872d08 ("switch flush_unauthorized_files() to replace_fd()")
Cc: stable@vger.kernel.org
Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 security/selinux/hooks.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5f6a81868341..ebad9760038b 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2523,7 +2523,9 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 		devnull = NULL;
 	/* replace all the matching ones with this */
 	do {
-		replace_fd(n - 1, devnull, 0);
+		/* replace_fd() fails for an fd at or above RLIMIT_NOFILE. */
+		if (replace_fd(n - 1, devnull, 0) < 0)
+			close_fd(n - 1);
 	} while ((n = iterate_fd(files, n, match_file, cred)) != 0);
 	if (devnull)
 		fput(devnull);

-- 
2.53.0

