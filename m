Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680110;
	b=TPqjROA/3++SudEMIqD1oteD/NBBFSE1V6i3iQvSNknaveDLM4tUlZB4NNCD/3nbEo5B
	 ixIxET6SsSXO5bkI/7BUe9hNhVj4DQyarA1hZcu9iWFGyMi8pPYGkPHRzps3RduY/0g61
	 b3QHAOIWI7udKDMAW/6qjDGJmoVGpsIi6s3loogbCxnC8+qGgH0w9zq1LmXXLEiUijt1q
	 KTEw2hEmIjBw0D/dGTVjNCUj0LPFtB8rO/LsCoDb3E9tPuKB6KY1mGsG9EnlE9T/hExUz
	 deMbNdpTeQOA8ns7dWyutQ/Nk9QrH3TXeodbNkdQz6/Blr7dnas3rNmp2YovRH+wkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680110;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TzAx0TsOdgvqOZMWlRnMqc3U+VF5qFVR/nUUz7W6FXc=;
	b=2L8s70QmMprXbyd1yIgl37GlT1Qpl3L+r3wM86jPFoPnz0oo9ot47jr7SmiFvJSP+hWJ
	 HB76MfjBKalynTJ/Ddww5nZnN2gA82y2G7eKHAyNauQbvS8iBzcfq2chvYDSI3iskMDSx
	 oDwkOC9P6rLAnglF9pr5xrG7CtoYwFFr9McLmggTGZDmJbAHykxApiQxozsFd2at/QrmG
	 YbkfpBBdRlzp5h9/L3TPxGnW36hgzfQxqUXZGRekQisSW/o2BrTDtck6MQ4Sn4DTUwtOV
	 iRs/9FDjb7Gm+dbY7qe73WB6Wv5XphBcOC33aPMkxUCJHRk32LSLJpdTDE4CCzm9QZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6ZVIFGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D0C606A32F;
	Mon,  7 Dec 2026 21:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6ZVIFGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A90B1F00A04;
	Mon,  7 Dec 2026 21:48:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796680110;
	bh=TzAx0TsOdgvqOZMWlRnMqc3U+VF5qFVR/nUUz7W6FXc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z6ZVIFGu+cD8oR9YDV/hJd68rG4rVFp8+DK7seinii1uhbtQuoyyVEsUg4eVLXijX
	 cAfQE7y5av/wi4DKUNCFDP9EGDLiKsINLRZZXOaKnBjkFldW+SNn8rI2y5i1/psb17
	 HKwfyLuDLAsFI0DUZOLo2XDCxUk7JCDG8rFW0PpyfsYM4amgBVqmTpMAzhv4Poqb9m
	 WehI4FJOx/zNDB6sRnnE87QBO+INtUG2+LiV0Z6XIuG7hbtMrt376t5LezQDzMFovk
	 skOLCihFVZ6b/CXT0T3Y4lF3+H6BPVw53jVQ5FTsw8JOGtYOnJwx18QRaOg84VLxK3
	 VCJMvdv1C2Kbg==
Message-ID: <sashiko-outbox-255204@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 04/21] perf: look up address filter files without
 ctx->mutex held
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>
Cc: "Jann Horn" <jannh@google.com>, "Linus Torvalds" <torvalds@linux-foundation.org>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, "Kees
 Cook" <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, "David
 Hildenbrand" <david@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>
In-Reply-To: <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
References: <20261207-work-exec-update_lock-v2-0-74de97910ece@kernel.org>
 <20261207-work-exec-update_lock-v2-4-74de97910ece@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:48:29 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf: perf_ioctl() parses addr filters before checking
  support or revocation
- [Low] perf: unlocked event->pmu reads in perf_event_is_tracing() race
  with detach
- [Low] perf: unpaired READ_ONCE() on attach_state and cpu in
  perf_ioctl()
--

commit 6a9074ee608c159fe628bf466e6edaf093dbb1f8
Author: Peter Zijlstra <peterz@infradead.org>

perf: look up address filter files without ctx->mutex held

This commit moves address filter parsing and tracepoint filter setup out
from under ctx->mutex into perf_ioctl() so kern_path() lookups no longer
invert lock ordering with exec_update_lock.

> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index 45b160eef6f62..68574a7ac68f4 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c

[ ... ]

> @@ -6773,10 +6794,38 @@ static long perf_ioctl(struct file *file, unsigne=
d int cmd, unsigned long arg)
>  	if (ret)
>  		return ret;
> =20
> +	if (cmd =3D=3D PERF_EVENT_IOC_SET_FILTER) {
> +		int cpu =3D READ_ONCE(event->cpu);
> +		int node =3D cpu =3D=3D -1 ? NUMA_NO_NODE : cpu_to_node(cpu);
> +		bool task =3D READ_ONCE(event->attach_state) & PERF_ATTACH_TASK;

[Severity: Low]
Can these unlocked READ_ONCE() reads of event->cpu and event->attach_state
trigger KCSAN data-race warnings against concurrent plain writes?

Under ctx->mutex, __perf_pmu_install_event() still updates event->cpu
with a plain store during perf_pmu_migrate_context(), and
list_del_event() and other lifecycle helpers modify event->attach_state
with plain read-modify-write operations.

Using WRITE_ONCE() in __perf_pmu_install_event() and checking
event->hw.target !=3D NULL (or marking the attach_state writers with
WRITE_ONCE()) would avoid both KCSAN data races.

> +		char *filter_str __free(kfree) =3D
> +			strndup_user((void __user *)arg, PAGE_SIZE);
> +
> +		if (IS_ERR(filter_str))
> +			return PTR_ERR(filter_str);
> +
> +#ifdef CONFIG_EVENT_TRACING
> +		if (perf_event_is_tracing(event)) {

[Severity: Low]
Does calling perf_event_is_tracing() without ctx->mutex introduce a data
race on event->pmu?

perf_event_is_tracing() reads event->pmu up to three times without
READ_ONCE(), while perf_pmu_unregister() -> __pmu_detach_event()
concurrently writes event->pmu =3D NULL with a plain store under
ctx->mutex.

Reading event->pmu once with READ_ONCE() in perf_event_is_tracing() and
using WRITE_ONCE() in __pmu_detach_event() would avoid KCSAN warnings.

> +			ret =3D perf_allow_kernel();
> +			if (ret)
> +				return ret;
> +
> +			return ftrace_profile_set_filter(event, event->attr.config,
> +							filter_str);
> +		}
> +#endif
> +		ret =3D perf_event_parse_addr_filter(node, task, filter_str,
> +						   &ic.filters);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should perf_ioctl() check for revocation and address-filter support before
calling perf_event_parse_addr_filter()?

Previously, _perf_ioctl() rejected revoked events and
perf_event_set_filter() checked has_addr_filter() before parsing.  Now,
PERF_EVENT_IOC_SET_FILTER on an unsupported event (such as
PERF_TYPE_SOFTWARE) or a revoked event runs kern_path() before failing.

This is also a UAPI regression: unsupported events can now return parser
or VFS errors (such as -ENOENT or -EOPNOTSUPP) instead of -EINVAL, and
revoked events can return -EFAULT or parser errors instead of -ENODEV.

Since perf_event_alloc() sets event->addr_filter_ranges only when
has_addr_filter(event) is true and keeps it until free_event_rcu(),
perf_ioctl() could check READ_ONCE(event->state) <=3D PERF_EVENT_STATE_REVO=
KED
and !event->addr_filter_ranges before parsing without ctx->mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-exec-=
update_lock-v2-0-74de97910ece@kernel.org?part=3D4
