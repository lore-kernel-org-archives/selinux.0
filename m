Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261943;
	b=3oypMebjLUrT3WmEpqn9mDzYDekN6VaMMYR5x6cKLZGkvzSdopYfXiqICM75eQFtN95Z
	 YG/mYoLNzP9p8iFiCB1KqvUrwY29imTZ6LsYh5d5OyG9sEgL66pYnjSIkQX3dOP4qIB/y
	 NUqiarKQ+b6i2YcISrlW7fJXcKkdDKCBrJhMRF+VTxP6tUmEMAgjsxgm4QLUoRVfj0LLG
	 hlBIC9wY5AgVYDkNr37m7Fkecm+5BD7/giOppo7eE54ZaGTAI6sXHvWiZ5brQKV9QMN94
	 uMmJykdnJsdE2UEfI21q6AGFVGoevLFBWIyUVdkLbFjuQpRxfDmJ3iiX6dOktrH3sIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8TQkhYQClEdq55bhL8TDitzPtbmjaLyYN0+rIvCAMa0=;
	b=0K96jcmyItZRDy+5lDKU1gYMTZ47DC7aWK24/haA6dPsoLMNCV68LyqeUzSDGKy0vBpy
	 nkG8VrEVAI0+8OQvaWgZwQJ/wLlOpWcDGjXFd5XOT8mZsp+7QfQzEQp3FIZgFdBVD0YZE
	 bQfcTpKytrXwvZO3cl6/4OXUHWG/a0mGX7jsgAyd3VurG+OLFuwXecW4PqrPkKLBhchJS
	 rOXVZkoQB2HtHerx325IOaQq5Zi8Pewc3ReMTaAStZ5kryz0HfWYDiwfL52Y2/oohTEbd
	 9XU3xKEWEuIS8T7A91E/FhFhyjkbo6Ep+TR4rFA4QIdjZhM8NrnAQcCzaGKcIFNlrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gulkK/hK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C3D606A31A
	for <selinux@vger.kernel.org>; Sat, 26 Dec 2026 05:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gulkK/hK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21EF41F000DA
	for <selinux@vger.kernel.org>; Sat, 26 Dec 2026 05:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798261943;
	bh=8TQkhYQClEdq55bhL8TDitzPtbmjaLyYN0+rIvCAMa0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gulkK/hKhfISuasrewtui8Kel8SkedLMt0kqA5vBLgjtgE7ZfDUz5SsRMx8JOY7gx
	 R0cPYiUp6yCcN6uIawI+qbTnR1bFI3peoNqBrpLNZnyqjC8Mqq/VWfOY4vz6K11S5N
	 3rdrf5G64/axeLOIT/VEmdGUMyxlN0BjkKg9qsRkaEYPFPFAkQLqi6l+Pna/gl6R5Z
	 y3Ow1a1nsy64aSEcaezujOGWZ2snw5nEwx/E5rBiNUU6TCZlYSrruinkvHuWFD0c4I
	 u2utEiq604N+aTwIvST+cv3YLnxlDJFJfYUJ3x1T71GyEsrj2ZLRo4iCGz6aiJDSh2
	 8gdHo3g+DthTw==
Message-ID: <sashiko-outbox-288660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261226045353.28380-1-gofursp@gmail.com>
References: <20261225103118.27624-1-gofursp@gmail.com>
 <20261226045353.28380-1-gofursp@gmail.com>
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
Date: Sat, 26 Dec 2026 05:12:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selinux: unlocked non-atomic increment of enforcing_bumps in
  avc_ss_reset()
- [Low] selinux: commit message misstates task AVD cache bypass
  mechanism
--

commit 2bd9f2d450113267ad7d0195275eaee310e2b55f
Author: gofur triad <gofursp@gmail.com>

selinux: revalidate permissive-opened files after enabling enforcing mode

This commit adds an enforcing_bumps counter to struct avc_cache,
increments it in avc_ss_reset() when seqno is 0, and sums it with
latest_notif in avc_policy_seqno() so file and task AVD caches are
invalidated on permissive-to-enforcing transitions.

> The task AVD cache has the same shape: its
> permissive+neveraudit shortcut in selinux_inode_permission() is keyed
> on the same seqno and likewise survives the transition.

[Severity: Low]
Is this description of the task AVD cache accurate?

In security_compute_av(), AVD_FLAGS_PERMISSIVE and AVD_FLAGS_NEVERAUDIT
come solely from the per-domain policy bitmaps (permissive_map and
neveraudit_map), not global enforcing_enabled().  Because
permissive_neveraudit only reflects those per-domain flags, it is
unaffected by setenforce 1 and only changes on a policy reload.

What actually survives setenforce 1 in the task AVD cache are cached
directory entries in tsec->avdcache.dir[] whose avd.allowed bits were
populated from global permissive AVC_CALLBACK_GRANT updates; bumping
avc_policy_seqno() invalidates those entries.

> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index b91f914d292e5..6d33fc906f6ec 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c

[ ... ]

> @@ -968,6 +969,19 @@ int avc_ss_reset(u32 seqno)
>  	}
> =20
>  	avc_latest_notif_update(seqno, 0);
> +	if (!seqno)
> +		/*
> +		 * seqno 0 is the permissive->enforcing transition from
> +		 * sel_write_enforce(), not a policy load.  Bump the
> +		 * cache generation so that state recorded before the
> +		 * transition (file pseqno, task AVD cache) no longer
> +		 * matches avc_policy_seqno() and is revalidated under
> +		 * enforcing mode.  Done after the flush: a file opened
> +		 * between enforcing_set() and here records the old
> +		 * generation and mismatches once this lands.
> +		 */
> +		WRITE_ONCE(selinux_avc.avc_cache.enforcing_bumps,
> +			   READ_ONCE(selinux_avc.avc_cache.enforcing_bumps) + 1);
>  	return rc;
>  }

[Severity: Medium]
Can concurrent writes to /sys/fs/selinux/enforce race on this unlocked
increment and roll enforcing_bumps backwards?

sel_write_enforce() calls avc_ss_reset(0) without holding policy_mutex or
any other lock, and avc_latest_notif_update() has already released
notif_lock before this read-modify-write runs.  With concurrent
setenforce toggles (starting at latest_notif =3D L, enforcing_bumps =3D N):

CPU0 (setenforce)                 CPU1 (setenforce / confined task)
sel_write_enforce(1)
  avc_ss_reset(0)
    read enforcing_bumps (N)
                                  sel_write_enforce(0 -> 1 -> 0)
                                    enforcing_bumps =3D N + 1
                                  open() in permissive mode
                                    fsec->pseqno =3D L + N + 1
                                  sel_write_enforce(1)
                                    enforcing_bumps =3D N + 2
    WRITE_ONCE(..., N + 1)        <-- rolls back to N + 1
                                  selinux_file_permission()
                                    pseqno =3D=3D avc_policy_seqno() (L+N+1)
                                    skips revalidation in enforcing mode

Besides the data race, rolling enforcing_bumps back to a generation
recorded during a permissive open lets selinux_file_permission() keep
taking the fast path in enforcing mode until the file is closed or the
policy is reloaded.  Updating a single generation counter under notif_lock
inside avc_latest_notif_update() avoids the race and rollback, and keeps
avc_policy_seqno() to a single READ_ONCE().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226045353.2838=
0-1-gofursp@gmail.com?part=3D1
