Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836316;
	b=cZguRfx7JWjgnMyxKiDwSFWVqJ6ROMGAB1JZHnAOOQ8Jb6Y3Io856SamuPHdJ5WWKyXD
	 KZddizNbRLz8ODhwlz/6eBZ33CvWxfLmfNMNGfO283tE2CntMF3EuSYSXWf8xHTOPXQmS
	 S0x9+HBGg/CC1grLNbFd2l8aMqpVUuAq9GIxikcpPRmLMXow03oUDtzj85pRch7YTjyAI
	 yU0fbk+1wj0iQtSfVLszNxZ1HqyQVg3j2Za/K+ECITPgGHOQ+K3XoeCmp0LavpDG+/Twe
	 u0dLb8qkoq0lsnGZR97eVBTtWR364cnT+bIoiHj14TtH9A+HXXF10/H5hhYhQLoDO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836316;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F2tWpQBoXadJF57zW1eXzPliHym+Wnlh4SY9kDB5dWw=;
	b=lxwwsY6BDj2NfnUIaiDJxZazeEyDyESVt19TsWNyprsqT5Nzp5TAv5/WUl/75Y20X/PR
	 sI5GEe+VgX+qmYpQ/h0ggowxesZLzkm6dXFS3Nkqvue8nJlZSV4Gpd9wUpNkQBEMlogiv
	 a6E1tZErWMTr5JTnzZmhq7kQwBwfPra+gIDkLTv+czlsXJa5X+zc8n5r5JoCp3tEleLc0
	 6TW7VcZoaEYeJ/mBJzQUvnqNnjbkAQYkzHu62dgaD11QwzufCL5/hgOqvDj7Ma6djJ6OI
	 HrR+pii2xYb3fjZg4Y9ZHUb1gngUjiaOVSiee0IRUjl74GBytLUQiM7F7cGVS27z55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPdzNZyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90542606A31D;
	Wed,  9 Dec 2026 17:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZPdzNZyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D0651F00A14;
	Wed,  9 Dec 2026 17:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836316;
	bh=F2tWpQBoXadJF57zW1eXzPliHym+Wnlh4SY9kDB5dWw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZPdzNZyU/Q78eaTlh3VWgNEL7fB1UWt2JCRpxCj3UMwuj6Ot8tPZnRux6s7qimGkt
	 gd+Pyq6ktcVc1E2bcekSAbZEglSXll11RTzJ32gm+Pk5CZfR6zlb4VVG9CcJNHi0ur
	 s4VS7mQytD8B5x1RCzHYBhN57CTMybgHLeCgr0cT7sptNLf9i78b560OAYfOeLjDhg
	 KGOhpFYgZ09rhRxgttwmRmP2SSaMcDrMuCrx5cAQW/8OfwhsUzRqHwVaMXZTXqWsZ/
	 DpgG4LSvpF0tetkYIDrdNF8cR7VvuRNXTVKu2RIcHtOaVDWZyho19y1UVQo1/oAyBn
	 u9FKothdOESRQ==
Date: Wed, 9 Dec 2026 18:11:51 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 05/26] perf: copy ioctl arguments without
 ctx->mutex held
Message-ID: <20261209-gegeben-vierkantholz-abfuhr-0de5f27fd6bf@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
 <sashiko-outbox-259004@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259004@kernel.org>

On Wed, Dec 09, 2026 at 03:11:42PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does embedding struct perf_event_attr in struct perf_ioctl_ctx add
> unnecessary stack usage and zeroing to every perf_ioctl() call?

It's 176 bytes in an ioctl. Not worth a union.

> [Severity: Low]
> Is there an unmarked data race on event->pmu between perf_ioctl() and
> __pmu_detach_event()?

Same as for the previous patch. The pointer is only compared.
