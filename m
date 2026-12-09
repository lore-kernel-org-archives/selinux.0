Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827995;
	b=W/FD9NUfn+Zo1/OvGlxXmVljPkUgg2jFoRkJFbhFAOBnwTwjSu30dzHiAyip+qNkafbk
	 FV5vPmfQWm2egOMm+sayg+VGxFiij6eXWo4ibdwWNL9/4Kg0Yr2wWuYTA0XNlHvWyXV1I
	 iV4d0S4AbLwd5S2Njxmu/q9PGYnvO7NcDqyL/ejMHeAJCwgSjberUhHsy6TUewfV0Dap8
	 tl/WMZRq2w3mvYYeJ6AwQHK0RAqm7Hur1M6DFTYJU0dCcQ1sqb7aHAGv1klKsqeuoX6fL
	 Om34hj1l4hbS4QZteqM3Y5wN95PII/ddtc9PY828Tw/137YZDyUE3kAovHwUUMoPPhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827995;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	b=uof308aUtmI5kc/yUQ46q5Y6e3QSyWw0+EBIvT3zkGbpYkzo1NFv8zG493u5HAGb9kOH
	 W3V6fkLo00U4k9wcBKjNi/yic1D/fYecNu6/RW2+MIrCeaMac7FbNTPejUKIn3hv57Hbk
	 Zk5DUdEPV9qQOcQi1K0WiaKGxwK24Djgu/yOnViTWzTqIGxu9RBktj/5zCDJbvFOZqpro
	 ydFeMnfuExnJTnEGDQSAhwWvcgXLMbNfDH272IXdnKXhdLXD+USt0rp9H5UQKtSFJylZs
	 iTXQkh7FB65Ttx1ogFMn9zDCSOMdAaCSgsezc4tujvAqUUB66ekmuBC9bbkGlT3Qbog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfptwld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399A060A6F4E;
	Wed,  9 Dec 2026 14:53:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIfptwld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8905F1F00A06;
	Wed,  9 Dec 2026 14:53:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796827994;
	bh=ieGSt4A4SYT8kL4IR3gIAwfbbsk8LW30xZx8/OIRdRM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IIfptwldWzM51pdx2Q+nppp435koh2Nz2J/VnYPXraqi0otNhC725PCzJzZWruIxw
	 q8BCLA2nSN9Filn2q4BEjbL0pv1YaAbiPmEVxuXb8y8aHGgEvlxQtQaXBkqhf7TJpi
	 T5eP4kRBJBNuAIXf1F2CtO4hzrrLkdGEA18+R9MkDhncQh9R3SOXbxzrZ8sYQpoeov
	 4ClJ7b0pdNimqmcK0LCpXpu7PrFRHTxpF/ciRjFXcmtjASnsKzJ9oh27Wpb53UHUn4
	 u0gk7Hf7dBW/WAPMdg77j1NGEBHdKZlT8B/7siv6oecNPNgb0ixtBOkwHaClvaldWw
	 lYgl74zZe2G+w==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 15:51:49 +0100
Subject: [PATCH RFC v3 06/26] selinux: close inherited files that can't be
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
Message-Id: <20261209-work-exec-update_lock-v3-6-c581732d7247@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 "Serge Hallyn (AMD)" <sergeh@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1934; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Ti7W5OTtHH6ud/ktLrd+rizsrYKY3OnDyDw6uy8LnL4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGWscm5qEBObsBrorqqxPwbfMF0Ocjv0bzxRVf
 pKbQapb3dSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxlrHAAKCRCOsFbVPuyx
 LT9cEACo8SK5msvXJXnY6Vf/YSbtscmxQl5Z/bmPTJbXfRsSKlW6YqbOZmi24iXDHB0H08pnIck
 hugRPZ9H3+vJVBG5xSvYEvMTmWFqhhhj1bcITrhxn1qtroerVuX5EwOQiFp9ee/xm7z8ycbaSvV
 zf2ILzAeZgKkkSlDHEK7xyDGRoFXSopB+bcgd38zJ/p0ocok+IrWuCeJHs6yF5vE/so9CK81pRN
 Rs5Z6XBu1dk8RLcg9rr1W4K+eN5Tp9694XwrddOYvXxmKrFW4y+or5NdU6jfvo6sAGLPsslxSQp
 ZQpwZzVT4x7ZAC1ON+BAq2f7YEhnx4nyTgLLGrlrJ/2e489MZIAWX9a7zG717LDGWE//1/xoOgs
 gsCqd6dmenXZ0iDkEcJ9rGE9y2DFRZ6NfTNqcQni2RQ7mE2rNAcH7ht/jbjJWHaCXM9Wz8tHnSG
 MmA0nJIcldCm4JjeaMWDBBn2jAH7d4fZER3hg96uXNUI3W5rzAqDGwvPKbsHYpef+vDxOtBAliq
 f5jdxEBwRq7WL0y6inVeEEHMQWFSLxQyC1wjxpW27rV7+muEX9ijTX2S7E90Jf40VWux44NdLaQ
 q7k0LHVSoW51/CyZabr+7dSEswecLvNNxg3Z8+6+vKLuXSzIIo2CKd9uk8VoTE9rjbDWUGW1IrP
 43Qs3tHpWmWX63Q==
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

