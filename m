Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836278;
	b=He1RsAkArY5zd4UZ2xL+DnayNHRAwdhF1h61qZ++ZEz8oB/qjXI7ilOzZNa6Yn2QQVsF
	 5eWtCfQR1B/XvWOU/XSkenXnMtM5gcQjnT8jmXrxeNirVd3MVqLyOQpcWnUbA3A0pLpL9
	 lrmeIn8Fp+XtbYZCsK3Uy4jmMGEgz473iAQSbFB2KWfItWYNqS02L/LDNrYXSYCs2yOHU
	 vYEFBaUysxAoZz2Rwyf2aBbIgRIIylCdRei7fC2iaTz4yu98ICvnZXfUWs/LHdxQLau+R
	 G89BoKuThef0+6n3Eik2GPlP6BuGVR+y+TZAB1HsUWS/u0CJiZyQPR9WXw9jHWKcgfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ea0tidp0LIgSYbJZQBCOXqrH0Ibjr3SYx0XUkey0aIU=;
	b=EthZEERhFUq3u3vX7SD30bswIt/E0RuoGD66Ng7O1Fs9tl2dTQN6zmW7/3evVzdLpzVX
	 zNGAujYEpPGSWSTfy1KWVOZDnnwJZQMnljxRPTyM9x/7af4qFOs3xS/nROHwjWMHO8TZi
	 mYCR1jVTEHCyvdmWmjlIPJvE1KGFwq+tR8bSSb9uSxjzup0Mt30nWhGRVF+IE7OuDsQUh
	 uoddMTJSSgdSMqL8/eAxsjq/KtijbsZ21AlljLN+QzQokYqfkPBPt4/VvJO9qsX78S7Vm
	 CX1/Jv6+7ivfFVwtV3/9qkhV1qK06buz9bBCGtpSEG0pY2WveUDU2MLVwxXD3zXHpPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyCAxFjQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82066606A335;
	Wed,  9 Dec 2026 17:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyCAxFjQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B3A1F0092B;
	Wed,  9 Dec 2026 17:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836278;
	bh=Ea0tidp0LIgSYbJZQBCOXqrH0Ibjr3SYx0XUkey0aIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CyCAxFjQqQiGlct1VRkEelxgfmVPVe8O8iUlYcz55BofbkzirdTlFT9tiXDdtfVMN
	 2Q2MMCQysbG8SQzLOhhMiR7TdyxIXmEb0pXNJtICt3VzgFbFzNdshgAeuXxUDQ8TKy
	 Y71rJXSzFaCVK4cKGOGr49ClcWqJIaqItqan6URuUHRYHJwOMPbEqPimAgT3TjoCk6
	 movlUo3aJ4tZYVdNtW/q3PVGWpS2cgP1P7IJUjhU3jc4CqWJlYzYMXuV9MrgRyUaKD
	 FdZry9Ww4qUwSpEVOjpI5/e331CctWed4kWxIhPMSCWffjc/Bkhs4Cdi69/UfHbIDx
	 uemZb8TGmFqVg==
Date: Wed, 9 Dec 2026 18:11:12 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 04/26] perf: look up address filter files without
 ctx->mutex held
Message-ID: <20261209-loblied-bearbeiten-hiervon-c08303170c7c@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
 <sashiko-outbox-259019@kernel.org>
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
In-Reply-To: <sashiko-outbox-259019@kernel.org>

On Wed, Dec 09, 2026 at 03:16:35PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can these READ_ONCE() calls trigger KCSAN data races with unmarked
> writers under ctx->mutex?

No. PERF_ATTACH_TASK is set when the event is allocated and never
cleared and the cpu only picks the node to allocate from.

> [Severity: Low]
> Does calling perf_event_is_tracing() before perf_event_ctx_lock()
> introduce a data race on event->pmu?

The tracing pmus are never unregistered and the pointer is only
compared.

> [Severity: Medium]
> Does skipping the PERF_EVENT_STATE_REVOKED check here regress the error
> behavior for revoked events?

Folded.
