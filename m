Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677141;
	b=DuA1W5IBuyKO6zDIBvXquSa/By60nl1xyclARcLmShQ1bT048b60UV+DPbSq+6FdR2Wl
	 ywT898f1M1PPozskGsS/1i+D+xT4XCb4cNMNeMFTcCHIa0VMSKYalgRFC3ExT6qoAZqSd
	 zwVIfM2Ti/FohlWXBt0ArG38mSqW3QeMVtshs8qduATpqBcPFGrEq8XOOoTabWW7ZpVnp
	 deeQOYDl4v88LL3Xrv0h6gWga98sWRnhbImDmMPIHVId9kgWyFfyDXDQhnhb4jgLtx6/N
	 k+OnnRKuVjVkwFDAryH1FG3J3GenxfyUppQrFMWpK9YjilS1Sd75CK9mimEN8LYhAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677141;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	b=f0fOSjAVRblC42MUTrrB2llLlFCVvrpEv7SgtIr1ovs1W/ORMtWqrbNMUoGwKcfQroqv
	 a3b7Oq29dN1fVR0DWudMjKMYAo48jWrwQYWBvnv/JXOtI328R4U5wwOKbNP7sHDY6Ga8o
	 oh5HLt2A4ULrkIAx7MJNeVfS2x0umnwNgigPr3nZ/4dtyHc79WAVJ3iOykHuORq45CLU6
	 6sG64vAyiJaciXhTYDV1vQIITD23x9vQA0bW6xG0bJdN3SwG1f5SccyzoTTPDbeASQdWj
	 PzARxKfUQqT9xNvZ6v9Xwm6qvjZrIr7ngNkKsS6H9MV2o0cEp9jNU2GQb3I6qyMzq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWTij6I+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8BB606A32D;
	Mon,  7 Dec 2026 20:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWTij6I+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68891F00936;
	Mon,  7 Dec 2026 20:58:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677140;
	bh=w3/4wd39CWUq23OHLPB2Kea5R6VJk77ZM2YZnsvMVpc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GWTij6I+KEGdPoRSfXbAuugFSMPBL3P2ihhbGTuAxj84A/tAtqXHQr6+VbnynZ+VB
	 F4SOaJKt+Nh03LvOU6iQynr4OcP/BlJWCXcN1+BYYd5RzOLUK8MNy+HCGkFC1SDKu6
	 sVqZ3fLQ6Mb/Ysgw7I62O2Sk6pR7o35sA4VKP2azOzdXmHKeKE9iRFeqolIe2UU6LK
	 ed/bn4jd1CJynYWz18kw/82Zfm3yqwbZneyQqGPoo3UdyVI+CSGl5kumgugIQozeDE
	 R2vDpNethSO4b822qcNY37lAtyEUlUqT23sVPLUF16kBBZrbkZYyhEOmIDFKC/gP/P
	 vZHxrjITUlTsQ==
From: Christian Brauner <brauner@kernel.org>
Date: Mon, 07 Dec 2026 21:57:16 +0100
Subject: [PATCH RFC v2 11/21] bpf: mark bprm_revalidate_files as sleepable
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
Message-Id: <20261207-work-exec-update_lock-v2-11-74de97910ece@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rPPS1sDO2Bgw335yezNfrliLxDbc2OtIPZHSnEHhBrg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFx3MWzucoqcJDXkEstSTUVc3QtlQhvVgt4NNS
 6rFJeoZ15CJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxcdzAAKCRCOsFbVPuyx
 LYLmD/4/7NbvJ5G3nd1fki4dFn+2wAZg+9gGRu8K9ksXqqCyaMtYuQ81DKBjpFZnGQcIHjUnfTy
 XgSMnR786FYqG1Bo/7p7s2rpDcsH6PpcSfQX9PKvGIVV6ZaLeQh2K2VaQ+YyjTv7jWL5R7t8DYx
 0J0H1/NZgzjvGnb/t4aCJdqlvU/KHm8gWkhduTYuqgUTSAXHae6aasBWPYv9EFGRe5uWavp//kR
 3BWG2FalgjZmAYwQ2PBkP9zZN5H3x6mVaOULwSQoQiccpEZpReen4E7lb4mqa4tHUH508eesuhh
 pwG7BbciQu4orpqgXC2zHijoSNvcg2zPvHMZgEYhDT8QPlgLR5X2/I5rZeP+FE7BmZQT9cm8ofF
 1b9rqa77oBnLs0WcvtSj7yob+1UhmXJ40z+J4HErlDuzXdQoM8DnuODfEZAIYsGIJ8dDLboqZYc
 c53sHDOtcZY6bsZtXdi720Wf53q6BcR+K5wlxPP/skvlql31OrXg7CWDH9KScNmmMObtHFy/OC0
 dn3fXFFIOZtOPass0/ooXm7ZpP0cIHa86mPPSbiYzpf0zjNc3cOQDH7oz1iMM69puyl0HO6Pjll
 fp7vgum4MeVi/dOmSQzk1HpvUCd4D6xXBZj8RjeLYh0bgRtrLKTTKyfnIVsP9lGKSOIOyfpq3Vo
 izp/Xl380wCJ0aQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The bprm_revalidate_files hook is called from begin_new_exec() right
after the close-on-exec files have been closed. It only exists so that
an LSM can revoke inherited files before exec_update_lock is taken as
that may block on the filesystem. So it's always called from sleepable
context.

Add it to sleepable_lsm_hooks so that sleepable bpf lsm programs can
attach to it. All the other bprm hooks are sleepable already.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index ae23511fd811..be9a1d04ed3f 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -324,6 +324,7 @@ BTF_ID(func, bpf_lsm_bprm_committed_creds)
 BTF_ID(func, bpf_lsm_bprm_committing_creds)
 BTF_ID(func, bpf_lsm_bprm_creds_for_exec)
 BTF_ID(func, bpf_lsm_bprm_creds_from_file)
+BTF_ID(func, bpf_lsm_bprm_revalidate_files)
 BTF_ID(func, bpf_lsm_capget)
 BTF_ID(func, bpf_lsm_capset)
 BTF_ID(func, bpf_lsm_cred_prepare)

-- 
2.53.0

