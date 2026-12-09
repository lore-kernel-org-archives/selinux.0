Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836397;
	b=2jgOWOD8dyzt8yZYOJmqWIMvJMc1hsefmbqKTZiIsZeCwaYw1GYvmzQj8H6bE21Gukb7
	 suEIdWrMSQ1nyv9w0MCFsi02qdbOcNb9Ae56NGtbumCYb85PzybH3IaOBKlDhqoc51ILd
	 LVsXZ17I9n9spNJad2mRJ6mWz751VgB9F9i0pYUTrqpQBMXHO5UXgtj+5T/jI4LWxVve5
	 wi1X/AnHwBYo6OhTLJqF8KhMMIGIm7OXia2pLAPu3lIcCiofeNw00ID0VjK9YDuXOPP+G
	 HZbjEPHT31Ak8GhtbYAgo+005WeYwVAOzmuRc0n83L0iUGjl4dInzOXFfClIRRkkuRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836397;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3W17Zs7KC7d3bHv3STTDjStfSTL7T4L5DYdn1E/NJn8=;
	b=Y8LrhOzK2o4p7U6zR6Oex/mWXqtYoAjOBPk/q5V/28h0Bl66hPhnim0mjMzrEuqwCqNn
	 J8Vr9OI5kReLAuVAbmvFLFkdQBZldANVgulGuS3hpmdYeWQUMXDnNtA/jjwB0DlYZt3L0
	 Sj07UsckKj0XDKhzzrxtRerDZxW+2UPV2syDf+vM19Hgwecpevv22rHO8k9ebhRBWQ0Zk
	 NMme7iC1a2co2vmRtij2yxkAD0cf3r3EgDHAV8++oNtnU/bo9umx+GXQ++TmfZy7ZuViE
	 EugG1kKJnmH06aH+1RzzPTvW/eclrNOpMuX/gqcYr+5M5JUllzGkZKOMgeFbiy7gDSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6a00FRS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A6B606A31D;
	Wed,  9 Dec 2026 17:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6a00FRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C1A91F0092B;
	Wed,  9 Dec 2026 17:13:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836397;
	bh=3W17Zs7KC7d3bHv3STTDjStfSTL7T4L5DYdn1E/NJn8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=E6a00FRSyygNOz2uVf5l0eWoBqVFrjOYB4NmMe3rpI+xn1fjC7y/nY+s20FECD2TH
	 nYMIWshfSc5xTokTdsZOyFStwLQ+JeLO948Tg+JUNwdR4VB9hG1OQPLHK23+TFFoCQ
	 vV1nKOhBbnjgWFrp6OAF6pDSss3qvXg766NjWha3ZtGhC+rKO3ZTDGaaruamvxjNEf
	 aC6nYJEf0G/O9PiokP60fHIRRv9JlZA7mKr4UYrOvgMck3dRMB8dcYT0PpDi2jwxN3
	 Ht2mvR7Cno116UfKMjVrjatkvgp6ItFTfzu1SbGrpA7CWCpl2trKx8Hokfc3FwjFRd
	 WxydXDoPOQpDQ==
Date: Wed, 9 Dec 2026 18:13:12 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 12/26] selinux: revalidate inherited files before
 taking exec_update_lock
Message-ID: <20261209-lustgarten-pechvogel-festrede-d7e7bebd66ba@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-12-c581732d7247@kernel.org>
 <sashiko-outbox-259038@kernel.org>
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
In-Reply-To: <sashiko-outbox-259038@kernel.org>

On Wed, Dec 09, 2026 at 03:24:50PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can closing inherited files before flush_unauthorized_tty() let a concurrent
> close bypass SELinux controlling-tty revocation?

This is mainline equivalent. A task that closes its fds to the terminal
before the exec or opens /dev/tty last keeps the terminal on mainline
today. No race needed.
