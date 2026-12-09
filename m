Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829248;
	b=T4SkGhToAOP2/DJfYdk+8nMzSY9yufp9iwr/qnvnU6JsAR2MKU36C+Ea/zGJTzfzgz9I
	 I1TlqdB6xj4v8EwYJI1IkIUFfxcXnB9zqoCOLnWsFxG2N4XnzcdGHamCjcM4XjDGglvmI
	 eT/UCBEL+2QkVaM+7+p3hEnO6WlzkcXn2T1Ycx5/vEuizGBB0wXxT2gE83pYzEgbei7+B
	 xsx6467lCzTLcUPIoop2EKXnBWtfEMV2e/ycdKa6yD8E/nB0UAIR8NeC9V5el70svqDd7
	 5sYt8M4zWbadBunJ+EO5t6/9jx9KGCvFDU4mPsFSxK7f5zhx+fJuzS2LtmUTj34+6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/XFRczIdH0G8AN7gPj5PFXHLnXVIDNVChBQzFQM2UPM=;
	b=t9v1vccL1R/dU3OwYhNa7tSB+/3sivSZ4m1tbjmAkEgC7egS72TOXowP+o892y9CvHxr
	 uDfdolFF+PXalnky4h5xjUDCHmfvvTu60f+2R4DzjkBkS7W4UFuDHBV/AUs2zezPdea5s
	 dh/eudb6dLr5HyvF3o+l1kMhltuzd5dgKWbXhSPPohi21+pAKY15RQdNJvFiWEVMzWF/R
	 uH1UhKfV1XB0NIvEhfgItEOqsCItGYagrHBpFPjpi7PJDnHiYiUaFvzGuG2NYn+sNDcZY
	 Cvq/pTTW4MC7CDmV63kgC1e2LCUBpEZhessG46P+HvUfQEYdp9h4gxP2TR859UnITwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpo8Myqh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F657606A330;
	Wed,  9 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lpo8Myqh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782781F00A04;
	Wed,  9 Dec 2026 15:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829248;
	bh=/XFRczIdH0G8AN7gPj5PFXHLnXVIDNVChBQzFQM2UPM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lpo8MyqhivoB2CNuSXE253O/k4O4JBtaBDBD9c2XMqKlcu5HnJ1Cnh1A7R+0wJ5lw
	 uNgIDqbA8wTqDzCTu+Hqe7tB5m59QAxONymGwXXUM/jDuc/5L2WpH685qeSWXZSd/w
	 k6A7Y+/FvfONY7tNQDplkAYd8nblGfPnzCSzlzXnHVR2jXihTOR/tBr6V3zdNExsQY
	 AbskoGaXIUIvXRvPj0CYgJTd9cLRQDZoSOB+3ujojEinbYHYCLvYA2YtqFt5B5Xr0y
	 KUEK91W02h4+yEJWq6zLcYJDO8awSICuv+p54jNDksm5+N9WAyz6HCyiBclEsQm9RS
	 Y+oOARPPsqOkw==
Message-ID: <sashiko-outbox-259013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 10/26] lsm: add security_bprm_revalidate_files()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 15:14:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lsm: commit message contradicts security_bprm_revalidate_files()
  tty contract
--

commit cadb1012ec23d08d0dca398b7f7b84a6534d7efa
Author: Christian Brauner <brauner@kernel.org>

lsm: add security_bprm_revalidate_files()

This commit adds the security_bprm_revalidate_files() LSM hook in
begin_new_exec() before exec_mmap() takes exec_update_lock, and moves the
task rename ahead of it while keeping PERF_RECORD_COMM after
perf_event_exec().

> SELinux and AppArmor revalidate the controlling terminal and the
> inherited files during exec when the security context changes. Files
> the new credentials aren't allowed to use are replaced with the null
> device or closed and a controlling terminal they aren't allowed to use
> is dropped. Currently, they do this from the bprm_committing_creds hook
> which begin_new_exec() calls with exec_update_lock held.

[ ... ]

> Add a new hook that is called after the close-on-exec files have been
> closed and right before exec_mmap() takes exec_update_lock. At that
> point we're past the point of no return, all other threads are gone and
> the file descriptor table isn't shared anymore. So nobody but the task
> itself can install new files or acquire a new controlling terminal until
> the new credentials are committed. And nothing between the new hook and
> the bprm_committing_creds hook touches the file descriptor table.

[Severity: Low]
Does the commit message contradict the contract of
security_bprm_revalidate_files() regarding the controlling terminal?

The kernel-doc in security/security.c forbids revalidating the controlling
tty in bprm_revalidate_files and directs LSMs to use bprm_committing_creds
instead, since begin_new_exec() calls flush_signal_handlers() only after
exec_mmap().

Clarifying that only open file descriptor revalidation moves to the new
hook while controlling terminal revalidation stays in bprm_committing_creds
would keep the commit log consistent with the hook contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D10
