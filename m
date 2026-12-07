Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685302;
	b=1F1vWNCW7ZeNLT2H8fgrj2xNM+3f2SbZIo+BEQfD6RdS5HPDYougZ6S8vNDIrVdT7p6I
	 3FcxuwKEr9Y054yDHwXEV9LzTFSomrkPb3wMLBeGqzSazMxCX2yhEbbllZ+QHQj9T9mjv
	 wFNoE3pUOCQrDX/Mvr7lwYqiMljgwVCgnR5LV1vw3vItg0NZFE7OaVYx6QaCrDezIFINc
	 PGBVJIQ/RLH1J9yEAq43w06jOKtxFaaGBaalt/P2xQ0u3JsO0TmUULkjaxcr/Ad+0bVx9
	 ygSEP3gyAxFacsnW3luYR20LCKV5VSjP24eO/iPqUFMljioupFqRsThvTMMkavbkj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mqr8KYbXXi/m1tzZANFq4xuJxq3jkvPBeSnI83MbHrs=;
	b=M7tj5HycvpPFF9B60Z7ZilHScjdRGC/MLs3zBHT+ZQUt2/AJyv8hlaZXXdokfVCjJUDN
	 HNgNNdGHIc+LqQ5tyxMafUmbpEcdS3lrBaZe5USyul1N/ajEte7gAqsZvRkFlM/DKpZsT
	 L+zY3UFYMPLLkudKtcDktH223PIwfbLpQiNdsnMK97Jpje6SNT5rrawfOspCBNlXw0dSf
	 bjnTyjN5BMixeUp9+lkQsvZUesro1+bPleOlUkTUejX1s606Ht9SxeS04BRedEfwOS0dO
	 tpAfL0SaRe/NhUo8KGVyfDzY3fZELf7g3hoc8Y3fWbqlbrkcUFOdquPtJwnh12FY4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN4gUNuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB312606A31D;
	Mon,  7 Dec 2026 23:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FN4gUNuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058011F00936;
	Mon,  7 Dec 2026 23:15:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685302;
	bh=mqr8KYbXXi/m1tzZANFq4xuJxq3jkvPBeSnI83MbHrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FN4gUNuj9mZi3xNAc5UvtZSdUFPWPKC0gwjfe3KvqX1IRMm7duZ/VNfgBsGTWNrq1
	 IajIXunzC33nf1sIU0My9NLgW4cQ3fLTM8x+ufyOLGnUqkdv/G+jUv8Yzn616TSykK
	 3wnUYLqq0Zdp5VwmRoM+lK5u17FDibxh8Fm6D9ijZqef43VFwtMv5PJlguUigCkcOZ
	 gJJgBS/BS2yMO1yhE11X23rklhIQh/C8D5XdUVUpLQRHQJpsm5RSInWLv1w+dDaM++
	 i6OHNtakEkwPsiQRaZejdupjZ0BSXrNgaG7pf8sYPAoFRBlqKRSdDWobqcFaKoAs3i
	 7vWzHYTZjG0lA==
Message-ID: <sashiko-outbox-255368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 10/21] lsm: add security_bprm_revalidate_files()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-10-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-10-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:15:01 +0000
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
- [Low] exec: alloc_bprm() comment omits
  security_bprm_revalidate_files()
--

commit e64c2db5f500b39a4e537b88645c94886902c1f0
Author: Christian Brauner <brauner@kernel.org>

lsm: add security_bprm_revalidate_files()

This commit adds the security_bprm_revalidate_files() LSM hook and calls
it from begin_new_exec() after close_cloexec_files() and before
exec_mmap() takes exec_update_lock, moving the task rename ahead of the
new hook while keeping perf_event_comm() after perf_event_exec().

> diff --git a/fs/exec.c b/fs/exec.c
> index 87b78fce609de..29c81c39bc3eb 100644
> --- a/fs/exec.c
> +++ b/fs/exec.c

[ ... ]

> @@ -1217,11 +1219,52 @@ int begin_new_exec(struct linux_binprm * bprm)

[ ... ]

> +	/* Let LSMs revoke inherited files the new creds may not use. */
> +	security_bprm_revalidate_files(bprm);

[Severity: Low]
Should the AT_EXECVE_CHECK comment in alloc_bprm() also list
security_bprm_revalidate_files()?

That comment enumerates the security_bprm_*() hooks that are not called
under AT_EXECVE_CHECK, and security_bprm_revalidate_files() is skipped
along with them since bprm_execve() returns before exec_binprm().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D10
