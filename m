Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829396;
	b=Z9mabiY0LEhX2+vpmpm/Heo/E25p4MIbO/P10uWp2+MJDQyqhjn9A6OVyYlin06eRviz
	 EbigzhfzAaO6gf+bsUHm7jUYuXHaDWNJAbYylfx9AEIzMH989cjJwIPa0umV93Nxwlsmz
	 QrBP3stbqSWSGU/N4HtlvFVYVMn2u4hgb19J1IKWPLAhiMDqYtF1OY1NsMmIz7dhoOch1
	 NQAR1qraLCSH+uzenZ9+K3rMxh22FUWQyaGIpdq84781M25pw1wRccwsmczvkOeq0RYMc
	 Kcnf3mDwWz1qRRFT1jInOETAfBHDHjrmQbJNBvTEMqrtcMOJISqOBKqJIIJNMT/bdvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829396;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dqFvsVtSXpkIaArkTkdnZvVSsozb1njjIIBpng7iavg=;
	b=v4j71hcHVqEmaLmpmqJjFp0pk+PrDS62PaiqgQU0BVb4LAZ7eNJAmiNZyY8MAySsAzZP
	 LzIHYtebtqUbc8urhDuZ0g4pe2IaAzW8T5RMfQeJvBvUexkO7kz0MeT6rK4RLBg3GamNf
	 s8nSLWT1yLhAiCyU8dlxt8pQRaKsQ9WRy3A2bT4kFgrr94lGikfCSyImw0+01wmu5KY1Z
	 1w7oWqa3lvMdNthzFJddiEvL1RjOCShjIkOTINVCvNgIm8oQqTRWLS02m2PdS0Q7qjt5e
	 4J3/DJv/1pzkLxSoaiWJWKRZ4AlamCbY4juH4TuNqziTraNymUj5ClJMEk5W1vSHcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/aR5ss0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3BB606A31D;
	Wed,  9 Dec 2026 15:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/aR5ss0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7A21F0092B;
	Wed,  9 Dec 2026 15:16:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829396;
	bh=dqFvsVtSXpkIaArkTkdnZvVSsozb1njjIIBpng7iavg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/aR5ss09rGVuZ8DFUslHByQtdh1dPLrc6dWZ+xEXJcQv+v6Lhro4lG5AvNwQaZfh
	 TQrjnGDRgEHLQXGThB6hleH5dzst4rRXsjgUiFmRB+kSbnzThrLx7+TuT9mP+vukdk
	 XFCyoXa2aru7z4dzj18ZOorq2Lkbc77MOYGGmOb0Wwc+Fg/iiM6DqTaaqCEEGj8Ies
	 aGvvjjpG0JZStNK8aYf1hONUJUxnvOeH/xdAxSy+S83wSUJNr/hTGOaC5TgEi62ZRJ
	 UTuTfXubJVf366/mcXp04intMjKf5hPCGuVBbhOjiwYb/EczjBK+oQRFkesBZxT/U7
	 Yx3o0UUAV7tfQ==
Message-ID: <sashiko-outbox-259019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 04/26] perf: look up address filter files without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-4-c581732d7247@kernel.org>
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
Date: Wed, 09 Dec 2026 15:16:35 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: perf_ioctl() skips revoked check before
  PERF_EVENT_IOC_SET_FILTER
- [Low] perf: unlocked event->pmu reads in perf_event_is_tracing() race
  with detach
- [Low] perf: unpaired READ_ONCE() on cpu and attach_state in
  perf_ioctl()
--

commit 1ff799d82a57861d235d7704ff1f4d4e9faaecc2
Author: Peter Zijlstra <peterz@infradead.org>

perf: look up address filter files without ctx->mutex held

This commit moves PERF_EVENT_IOC_SET_FILTER string copying, tracepoint
filter setup, and address filter parsing into perf_ioctl() before
acquiring ctx->mutex, avoiding lock inversion between ctx->mutex and
exec_update_lock during kern_path().

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 45b160eef6f62..319bd0aed7d6f 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6773,10 +6794,45 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
> =20
> +	if (cmd =3D=3D PERF_EVENT_IOC_SET_FILTER) {
> +		int cpu =3D READ_ONCE(event->cpu);
> +		int node =3D cpu =3D=3D -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
> +		bool task =3D READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;

[Severity: Low]
Can these READ_ONCE() calls trigger KCSAN data races with unmarked
writers under ctx->mutex?

event->attach_state is updated with plain read-modify-writes in
list_del_event(), and event->cpu is written with a plain store in
__perf_pmu_install_event() during perf_pmu_migrate_context().

Pairing those stores with WRITE_ONCE() (or checking event->hw.target
for the per-task test) avoids KCSAN warnings.

> +		char *filter_str __free(kfree) =3D
> +			strndup_user((void __user *)arg, PAGE_SIZE);
> +
> +		if (IS_ERR(filter_str))
> +			return PTR_ERR(filter_str);
> +
> +#ifdef CONFIG_EVENT_TRACING
> +		if (perf_event_is_tracing(event)) {
> +			ret =3D perf_allow_kernel();
> +			if (ret)
> +				return ret;
> +
> +			return ftrace_profile_set_filter(event, event->attr.config,
> +							filter_str);
> +		}
> +#endif

[Severity: Low]
Does calling perf_event_is_tracing() before perf_event_ctx_lock()
introduce a data race on event->pmu?

CPU0                              CPU1
perf_ioctl()                      perf_pmu_unregister()
  perf_event_is_tracing(event)      pmu_detach_event()
    event->pmu =3D=3D &perf_tracepoint    __pmu_detach_event()
                                        event->pmu =3D NULL;  <-- data race

perf_event_is_tracing() performs up to three plain reads of event->pmu
while __pmu_detach_event() clears it with a plain store under
ctx->mutex.  This triggers KCSAN data-race warnings on removable PMUs;
using READ_ONCE() and WRITE_ONCE() on event->pmu avoids the race.

> +		/*
> +		 * The ranges are allocated when the pmu has address filters
> +		 * and stay until the event is freed.
> +		 */
> +		if (!event->addr_filter_ranges)
> +			return -EINVAL;
> +
> +		ret =3D perf_event_parse_addr_filter(node, task, filter_str,
> +						   &ic.filters);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Does skipping the PERF_EVENT_STATE_REVOKED check here regress the error
behavior for revoked events?

Previously _perf_ioctl() returned -ENODEV before copying or parsing the
filter string.  Now a revoked event without address filters returns
-EINVAL at !event->addr_filter_ranges instead of -ENODEV.

A revoked address-filter event (such as coresight-etm-perf after
perf_pmu_unregister(), where addr_filter_ranges stays allocated until
free_event_rcu()) still runs strndup_user() and kern_path(), returning
parse or lookup errors instead of -ENODEV.

Checking READ_ONCE(event->state) <=3D PERF_EVENT_STATE_REVOKED before
strndup_user() preserves the -ENODEV behavior for already-revoked
events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-work-exec-=
update_lock-v3-0-c581732d7247@kernel.org?part=3D4
