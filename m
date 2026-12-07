Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681135;
	b=mLGlSxhB9xG0BILB19x/MC0ZtAZeo3FrJ0zcQ5f5C0yOceX93d2DDgYoMhAbxU9H+G5U
	 c7T/dem9etRIW3NsI8aKw5mWuNNn9Avu7QnbRmZydq2BesUxypa7XA/8KzdQBo2whTdgz
	 IgfQFdonENg5l3X3iXsqCDloGNJ7Agjf/JV6C7ukwFK2SrL5V2kEeDI9XYY2vrZ1gGQIK
	 XTtcSwaAVNhcs6JnSe8GjhjlGB6ogvpkG3gWpvlt7OF9D7qmudBS2U05Pcr8pAKYEIWPT
	 Zri+BJOIuH57Uc1AbbvfxqZxRntXhIR5c6McRWs77TL4mvKoGI0P8kvExzA2l9QCdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VZjJJs060e2xvhn3zsrT5BsBGP2Pb0hjw6P9z32q+xc=;
	b=nk/TABAJlNk3b43MR7wnb67eiY55hY++UwUdMSuXCsVdVO20pHw/ZWNOJkH+6X6EJkwQ
	 5kqzxi/a2CTaSlFchLr/G59XK403yU1KZJGIM7S+UIAo/FgYvSltJNjEGlTzvAZFeDORt
	 sRNwk23F/Exvt0Qmn3vacPIuAIGKh1EodpbV8vO48QCRsfGl/UVR4AMsVZxTupgVQSrZx
	 hLJFEO0jI6tCnSwN2qkl4M6XuVYVY1ajZjc4F5zA71F4rHLM7yhQ1iMAHEh+24YI063Ef
	 wlvjQMJK5NUY7x7KlpEFI+fhBs8y2p2WAFskUi/mWoyDpAEK5n9+kwVcbrxhqMDZlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVLrct9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D160606A333;
	Mon,  7 Dec 2026 22:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bVLrct9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BA41F00936;
	Mon,  7 Dec 2026 22:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796681135;
	bh=VZjJJs060e2xvhn3zsrT5BsBGP2Pb0hjw6P9z32q+xc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bVLrct9fHFiGMxwlfLRo3rUBLSWfonjSUAQ0T0gP9HxpozMkRu8lgB/GUatGc0XYx
	 k2weUdGu813wWegKLxDpjh+4jfyDfqpEssANM9mc/e8oFsEdie7f9DMSTmUmRD3Uo2
	 zklgGxhv8N4idYV4EW3FhfgebPO0Pz1G6pw8dZYqxdDZqMTZS0ME8KJ462d9718uU+
	 JXplSHVknnc5IML7BL4cW0l/CacqkJu/Ysmkfk6KjUf3UZnDlE7sHLWRO5LvcAt/gh
	 FwpxJi3N7klGF5hmLtqPyggspBaDJn0I17FNskMFUHYMuv0B5aIClTDUWZRBp3ujBq
	 oaxvvXectHVug==
Message-ID: <sashiko-outbox-255235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 05/21] perf: copy ioctl arguments without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-5-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:05:34 +0000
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
- [Low] perf: unmarked data race on event->pmu in perf_ioctl() vs
  __pmu_detach_event()
--

commit 7373d0c2be0c8843e62940debf5bcf71ad3339f9
Author: Christian Brauner <brauner@kernel.org>

perf: copy ioctl arguments without ctx->mutex held

This commit moves userspace copies for PERF_EVENT_IOC_PERIOD,
PERF_EVENT_IOC_ID, PERF_EVENT_IOC_QUERY_BPF, and
PERF_EVENT_IOC_MODIFY_ATTRIBUTES out from under ctx->mutex in
perf_ioctl().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 68574a7ac68f4..a44d00aa2b4b8 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6820,12 +6805,39 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  			return ret;
>  	}
> =20
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */

[Severity: Low]
Does perf_event_is_tracing() race with __pmu_detach_event() on event->pmu?

In the PERF_EVENT_IOC_SET_FILTER branch just above, added in commit
"perf: look up address filter files without ctx->mutex held", perf_ioctl()
calls perf_event_is_tracing(event) before acquiring ctx->mutex.
perf_event_is_tracing() reads event->pmu with plain loads, while
__pmu_detach_event() clears event->pmu =3D NULL under ctx->mutex with a
plain store.

CPU0                              CPU1
perf_ioctl(SET_FILTER)            perf_pmu_unregister()
  perf_event_is_tracing(event)      pmu_detach_event()
                                      perf_event_ctx_lock(event)
                                      __pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint      event->pmu =3D NULL  <-- data r=
ace

When CONFIG_EVENT_TRACING is enabled and a dynamic PMU unregisters
concurrently with PERF_EVENT_IOC_SET_FILTER on an event for that PMU, this
is an unmarked data race on event->pmu that KCSAN can report.  Using
READ_ONCE()/WRITE_ONCE() on event->pmu in perf_event_is_tracing() and
__pmu_detach_event() would annotate the concurrent access.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D5
