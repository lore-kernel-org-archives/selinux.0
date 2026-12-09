Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836336;
	b=kffuFe5Epxm6UiHmWyqNhDfjDN493sYeu/77R2b11xFzb17gSc+Z8iTqolCr2jtqLoEx
	 bTadQwf+vjUMYKnrK8xrsmcyqRxRfz+h5Dr43ZyVgTfGPlwGmSOslcsBAg0QSXu4ooav8
	 orv4kRlAMA1Hajo70S4Tzra7EJaMhQ0YOMik7EqcAqRZQHfcJX6X1qiw4Gyhm8bZL85Lu
	 VfWCH2ArTRQYTNPnfgglDmydNjrxb7xfm6umA61d3GugJYbJjLkIa4xh8SXEvjlJ4ps/A
	 p/krkCzdAzanoYr18plYuIXN51BXNSIx9pCeDWMfdZsBOH7KP0jSgmmhsBr4UMcKFlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4ggK5fK9rRUv6NVHfJI4YDqkmD67QLnkVjvzPvCpFww=;
	b=QC8rHtzAvkYFlrMa1bYWlSwLCAXGyna88uQVmSOpXECjG1RrmEukSPzWGaRDZeDTnQwC
	 1deix/MNSvYnYrtHmiYg97rI3cMMNKLcewJnCLyN2+/NgUmLWT0bdJ/4n+2Q9oH2V/VvB
	 vLmvzyO6VybvGKhrRwdcaFthtxo9hUhvAwZqlahpviRTtp0nBv6g9lLrYq3UXpAr237n2
	 R6Dga7p7oFa7+hak6hoOHxPyB9bP2E38fgUbG0CbkbaJMspla9gJSYZEa6tSlEHkUFgHN
	 2qS/+xW9ouPJ4BwqV2EzTrDCp6scxKXHYzvA36wq3OS6m/40/HeX3RFQemAKjV1Wlug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llilRp3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C0C606A31D;
	Wed,  9 Dec 2026 17:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=llilRp3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FC721F00A04;
	Wed,  9 Dec 2026 17:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836336;
	bh=4ggK5fK9rRUv6NVHfJI4YDqkmD67QLnkVjvzPvCpFww=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=llilRp3YusTqVvYumHBAfnr8w0Mh4PzEhHNKQgxcihF4gBVkeTTp6H39Aa92hMKYc
	 jfVQJ7BZvM7IrHP1E+ApTjGvQWm0go9g/v/1auDeZOQLAGOxE2UojHudvEtbCr4/SI
	 CAMjjDJAlW+lq0m9LXOWirzlY/Tpl6qOwBmzQ6wd2gT1RYJ3i4w4xeXsDdowpU4q/h
	 Qs6fYqb5zuNv1RuTl3VWtq2BndXV357eAYuFgD5s35x1T7bcFh0rgsx9oEqbxmJFHi
	 PtmugPC9UCK93sA1NSgRXwxihDHzpWSmrgBeqDiMFLcArTav9rSjWkHAmj0PmEvugS
	 lcTLeEi21YncA==
Date: Wed, 9 Dec 2026 18:12:11 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 10/26] lsm: add security_bprm_revalidate_files()
Message-ID: <20261209-ungelegen-umkurven-bonus-cb38a3a98f1f@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-10-c581732d7247@kernel.org>
 <sashiko-outbox-259013@kernel.org>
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
In-Reply-To: <sashiko-outbox-259013@kernel.org>

On Wed, Dec 09, 2026 at 03:14:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Does the commit message contradict the contract of
> security_bprm_revalidate_files() regarding the controlling terminal?

Fixed.
