Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692091;
	b=uz1duMzvcpEgx4x6jMVZSomv85OjvpHPazTugdUosEWvI25Jin1W0dVj5Xn8ryHSU5pc
	 T6ZNqw3lrQ3pHTHlg3uWakxTBANH1WuDCyz9d+FtMgD+RdZBHioCSskDZSdUHJGTIMNZj
	 1crh6tPYAyV2pizHswEjTDC52PIvK8TABikk82Tt3nDVOrbNedpVACeF/Eh2qSVGP97RU
	 xr7OekD3AgvpIcMV7eMp+1pEb0qD58/Xb7dQUKndgfEsFKAYRiAYZbDJLsBxWc1cuwWqT
	 uGfjffh8qZxPumvRq5gYZ9TrlaQpM8QsoAQcJum29MIwSce58hJIhbsJlBMzxHL3ekg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2sNY4Mmd4s22o95gkgy2pk2niFBJPELMBv4unw0rTMo=;
	b=eJdjUSEJFz75TIY9qE5VXFLYJoOg8KNChM/Syz7kVuBsrU69dGyCQXa3ebKmcnrWVDH4
	 Mx+ESJjpBgzSf3u5K2nNXSTC5txFqSz8j1XU00E8v2ZLdtbqo5kDY1k/d1wbybg98lyFY
	 snEZKA/dwRDq2slCaPp917WoWqQFAiDA61mpSvXyYgjaxYlnbCB6nX3u+0HeraRk8VSmL
	 wN3klU6x6M7ANwKEVFta3wF+eC4u8uPGWaKDw9TvagpS5H9svVUVardYrTwzqJcgnL2dR
	 8Y8zso63aW+fwkbLmB1wA6xQX6FuA1gademazZPkmpaGQfBosWAkLRGY1QshHVUpeLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk552Iu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF17606A32D;
	Tue,  8 Dec 2026 01:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mk552Iu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD4F51F0092B;
	Tue,  8 Dec 2026 01:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692091;
	bh=2sNY4Mmd4s22o95gkgy2pk2niFBJPELMBv4unw0rTMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Mk552Iu0opEhuFBxJsVeh0us1isF1ZvFRM8bcEsGyCZ0eSnH3ZOdr1UAshMqz9RE5
	 NpzuZFvlUZSmtZLgVsxl2yxJPvYrDsnQgsJtd5KYWBt1c55HqefUp4x4dKnU++M9II
	 VqtFnGOnGz2ZSFCNvvxiUFG52nSsF3hk14vbESbrSKn4zlOXrcoGSqz4gIqqxggxlT
	 BdoaGAsFCRcxdooNJEiYDhZXvi3jIMfRLRVBcUJyh34upBDZlpGPWz+1OiST2rbsC/
	 2lISt3B/tWuUtgpFrtrClg8DZbF8ZfSa5qirvG3QDM4CwPl2nlWEN3I8vDloY1bmjD
	 uZ89gcQ2euQfg==
Message-ID: <sashiko-outbox-255510@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 19/21] proc: call task_vsize() without
 exec_update_lock held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-19-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 01:08:10 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] proc: missing Fixes trailer for commit 6650527444da in
  do_task_stat()
--

commit c3e8549b61953201fad99f575b53acfac321f8a8
Author: Christian Brauner <brauner@kernel.org>

> proc: call task_vsize() without exec_update_lock held
>
> Since commit 6650527444da ("proc: protect ptrace_may_access() with
> exec_update_lock (part 1)") do_task_stat() holds the exec_update_lock of
> the task from the access check until the last field is printed. In
> between it calls task_vsize() and without an MMU that takes the mmap
> lock to add up the vmas:
>
>   locks held by stat-reader/46:
>    #0: (&p->lock){+.+.}-{4:4}, at: seq_read_iter+0x38/0x32a
>    #1: (&sig->exec_update_lock){++++}-{4:4}, at: do_task_stat+0x50/0xd04
>    #2: (&mm->mmap_lock){++++}-{4:4}, at: task_vsize+0x5e/0xd2
>
> So a read of /proc/<pid>/stat waits for the mmap lock with
> exec_update_lock held. And without an MMU the mmap lock can be held for
> a long time. A private mapping of a file is read into memory with it
> held for writing:
>
>   locks held by holder/47:
>    #0: (&mm->mmap_lock){++++}-{4:4}, at: vm_mmap_pgoff+0x56/0x136
>    #1: (nommu_region_sem){+.+.}-{4:4}, at: do_mmap+0x21e/0xb02
>    #2: (&sb->s_type->i_mutex_key#7){.+.+}-{4:4}, at: blkdev_read_iter+0xa=
6/0x1c0
>
> The lock is only needed for the access check and for what is read from
> the task depending on it. The mm is pinned and everything else is shown
> to everyone anyway. So drop the lock once that is done and call
> task_vsize() afterwards.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

[Severity: Low]
This fixes a lock-scope regression from a commit marked for stable.
Should this include:

  Fixes: 6650527444da ("proc: protect ptrace_may_access() with exec_update_=
lock (part 1)")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D19
