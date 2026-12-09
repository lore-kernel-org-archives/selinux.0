Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829104;
	b=mFf4dK+bVQBXWfmDyn+0sU3When9GfL5S5xPnxgKlrgKjs4gwH65yphHEPtSrhQ0h6tO
	 FcxTy8/v0jyz2yZLMOVEI+R4lqjpuIdEPq0U4ddS7N8fTceALjwRTcPE/UwbLJhXBf/9k
	 wUdsqro95hiU7fRCHyvg6UwC4DzsjZuSfqz1DpgVJPtyFfjDTGJcjfbwVm41TCVZz51IL
	 /Un2dVYWgZylLmLjHvTws5Mc3o/peVqkWKBjINih6dy4Z8wlDAKQS+8NuUyghXaSaLrCJ
	 1Rj4BOKvY9khH0JwOVZDy9skmUbk8tnObz7BfJdgsz9bxuwg8RPoK7Sj+C6+EocrHuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829104;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fjcYsRRmOD69KBh6DzuT5+AlQpvP+QvFDwCOY62RzX8=;
	b=tbpXIeUGHC/Wgcze4T+wAIm208m4vQb27CRBW5VTl4nA0+Ns468wH5VpBea/6vl+2/jy
	 JwMpu8kjY52lGTgd6LzG3RlEBP+fE1aKKGgQMYy4pqKn/DuVZ+vYiQ3hX+EuLVcFhN/De
	 /ux6frftoDsTUNX3/eDiR+/uUMUAtMlpwvDrEH2FzNkz+PmplSb6AniOSdG9TERUpMeV1
	 z0GpOVdgJ1UZGt0F0K0ALGZw2Y9exn2DWih7gTUlOQivwt5zNFw9mdpjYDWY97xlPalNn
	 7NsyvUyjhWacvbMdSU8LXsLJkJA0K+qW0S3+YT7fk+MfGVBt+oKltlCGjHlFNI7vHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqoFy4Zn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A965606A31D;
	Wed,  9 Dec 2026 15:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqoFy4Zn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CD3C1F00A04;
	Wed,  9 Dec 2026 15:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829103;
	bh=fjcYsRRmOD69KBh6DzuT5+AlQpvP+QvFDwCOY62RzX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QqoFy4ZnSGsQESM1UOIZHqWyX4ocJDNWe7PeDWCu4ObEalhO4P+7+NmDJbOFx6aJ+
	 9LPJcB6ri9HT8182sDV3SStPgohid6XBmtOtd5OavnHu8eW6ePnEvcR2JAHCmmc9Fn
	 5ifScdgHag4KYAjBiLkFy7YYy2RNBvaBRaxVFOcb7C6abDEzDoaRNpiEwJasvKRjeU
	 RyRtKaog/IMcJ0MePGzD0jETysMYQuuQ4Z+CIVumUy5z3ohKsVLDjq3mj90dnk4RHc
	 ItzAl08tRFg0zTRxhWbgWMF0RXhjuofzYR4Y6kpPQFY1Q2qy3Cktwvq3rURw3M8f+K
	 756WPGBv2nlhQ==
Message-ID: <sashiko-outbox-259004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 05/26] perf: copy ioctl arguments without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-5-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:11:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf: redundant stack zeroing and bloat in struct perf_ioctl_ctx
- [Low] perf: unmarked data race on event->pmu in perf_ioctl() vs
  __pmu_detach_event()
--

commit 18e8db4cd6b27960cbde517ba07cf8b8d96faf1d
Author: Christian Brauner <brauner@kernel.org>

perf: copy ioctl arguments without ctx->mutex held

This commit moves userspace copies for PERF_EVENT_IOC_PERIOD,
PERF_EVENT_IOC_ID, PERF_EVENT_IOC_QUERY_BPF, and
PERF_EVENT_IOC_MODIFY_ATTRIBUTES out of _perf_ioctl() so they happen
without ctx->mutex held.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 319bd0aed7d6f..e98c32a96f8d2 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -6650,10 +6650,16 @@ static int __perf_event_set_bpf_prog(struct perf_=
event *event,
>  				     struct bpf_prog *prog,
>  				     u64 bpf_cookie);
> =20
> +/*
> + * What perf_ioctl() gathers before it takes ctx->mutex and what it copi=
es
> + * back once it dropped it.
> + */
>  struct perf_ioctl_ctx {
>  	unsigned int cmd;
>  	unsigned long arg;
>  	struct list_head filters;
> +	u64 value;
> +	struct perf_event_attr attr;
>  };

[Severity: Low]
Does embedding struct perf_event_attr in struct perf_ioctl_ctx add
unnecessary stack usage and zeroing to every perf_ioctl() call?

struct perf_event_attr is 176 bytes, growing struct perf_ioctl_ctx on the
stack from 32 to 216 bytes even though filters, value, and attr are
mutually exclusive.

Because perf_ioctl() uses a partial designated initializer for ic, every
ioctl call zero-fills the omitted 184 bytes (which perf_copy_attr()
already zeroes with memset()), and PERF_EVENT_IOC_SET_FILTER carries the
unused 176 bytes across kern_path().

Putting the command-specific fields in a union (or keeping attr scoped to
PERF_EVENT_IOC_MODIFY_ATTRIBUTES) and initializing ic.cmd, ic.arg, and
ic.filters explicitly would avoid both.

[ ... ]

> @@ -6827,12 +6812,39 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  			return ret;
>  	}
> =20
> +	/*
> +	 * A copy from or to userspace can sleep in a page fault. Don't hold
> +	 * ctx->mutex for it.
> +	 */

[Severity: Low]
Is there an unmarked data race on event->pmu between perf_ioctl() and
__pmu_detach_event()?

In commit "perf: look up address filter files without ctx->mutex held",
the PERF_EVENT_IOC_SET_FILTER block right above was moved before
perf_event_ctx_lock().

While it reads event->cpu and event->attach_state with READ_ONCE(),
perf_event_is_tracing() reads event->pmu with plain loads, racing with
__pmu_detach_event() clearing event->pmu without WRITE_ONCE():

CPU0                                CPU1
perf_ioctl()                        perf_pmu_unregister()
  perf_event_is_tracing(event)        ...
                                      pmu_detach_event()
                                        mutex_lock(&ctx->mutex)
                                        __pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint        event->pmu =3D NULL;  <-- dat=
a race

Dynamically unregistered PMUs are distinct from the built-in tracing PMUs,
so the comparisons still evaluate to false, but this triggers a KCSAN data
race warning when PERF_EVENT_IOC_SET_FILTER races with driver unbind or
module unload.

Using READ_ONCE() in perf_event_is_tracing() and WRITE_ONCE() in
__pmu_detach_event() would fix the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D5
