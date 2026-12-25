Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195357;
	b=dLhTRX1U6BGpQV25IJlCS2JaV3sAR31Hfc4rY+gMs9iWUhinj15i67u0+wo9iJFxo9/B
	 /BGQ3EoGNaHKCMD5rx13CBuR9ZJH6w4nBjzD7MKNWBWf0GtwBralNKTNKjvlulL523FZC
	 +po81KZiNYj3B2aDnFBw0FItR1XSBom566VxF6bkFV0d2AjcA2Iu2euzyDbq0iugRE6PU
	 w+nj0Cl7CihQakGOmByhb9kaxJIr0Yrq0LBxElTx92EVGU99TVmcgDAwdnfrjMSy12/DZ
	 5akzBtaHc6NlrW0koasoZRagb65EbOWwNgTmoeTOyxpRDvNfFRq4S0+SOWUVHvucksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bCrIbA9KNX9TryQlRSZ14QBhWo931m7wgxigdrKK9Vg=;
	b=hhOE8anXOp9lArxUHVZiDWk6kx7XhfENLXtfZRmkgimovhyXY8pmnm1fqRL0sTy/PKWG
	 LBwS2rzTN6w205Zf/a32VQ1PREPuGKEmjsTpvSgBO0V8u9aNXQewxItcX72FNrNXKoz51
	 0C+tn/spNfwqiTXCKIDLprX1L7r/Jrl20Fon59q/aURihuQOs4e48xctpwhAKdUpZVHg/
	 TMyZ7gV8yhxLSEFu3eswUktBsmLlxsdYnVT/S/s5vwwVOPjuWMDV3aBh9i0CKK7yCsHfp
	 4x1R/t3FNtk4dq53m0eVB5v22dDwFn/njT/mD0l8GWVR8T6QxrJvap2Ka4N+IdoxMYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xy/NeJTi";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382DD606A321
	for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 10:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xy/NeJTi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84631F000DA
	for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 10:42:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798195356;
	bh=bCrIbA9KNX9TryQlRSZ14QBhWo931m7wgxigdrKK9Vg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xy/NeJTiCrhlIHdj/rmGNtWy7LusQs5mVwSrNS7tAHD2GKvzRZbjjTNEftjCic3Hw
	 zu9uMnAPNEDex4ux7Pe3nGpd2fzhA/3tAS7z34xeFBHclFTIWC78692T5dyKjZ3teX
	 1xz+HFY90trwrzm//HlxsG8qgEYzmLbZWM2MERz1SxbvS5j38JM1HchRm4Bw9C/vIi
	 UrWSm0b21Y1lPYt6xgj062vc97qbZ7cDfzNjXSorb55OtOY2bQuB4GhNaRuqwPdUHW
	 RAG0yedkMqNwB0K9JvA15dTBG1yZu7wRVgTF2HlhfEqMj7H2tXKE4BQXNHSMkwzchX
	 AymI4NaeEkOKg==
Message-ID: <sashiko-outbox-288165@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261225103118.27624-1-gofursp@gmail.com>
References: <20261225103118.27624-1-gofursp@gmail.com>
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
Date: Fri, 25 Dec 2026 10:42:36 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selinux: TOCTOU bypass from sampling fsec->permissive at file
  allocation
- [Medium] selinux: per-file permissive flag races open() and misses
  task_avdcache
- [Medium] selinux: race between enforcing_set() and avc_flush()
  bypasses revalidation
- [Medium] selinux: permanent selinux_file_permission() slow path for
  permissive files
- [Medium] selinux: file_security_struct growth bloats lsm_file_cache
  and splits lines
- [Low] selinux: missing Fixes trailer for selinux_file_permission()
  fast-path bug
--

commit 743845f34a9fe00a8b472c4eeeecf637c19e10bd
Author: gofur triad <gofursp@gmail.com>

> selinux: revalidate permissive-opened files after enabling enforcing mode
>
> selinux_file_permission() skips revalidation when SID/isid/pseqno match o=
pen time. Toggling permissive to enforcing does not change policy seqno, so=
 a file opened in permissive despite policy denial keeps passing read/write=
 after setenforce 1. Record whether the file was allocated while permissive=
 and only take the fast path while still permissive. This patch was prepare=
d with AI assistance and reviewed/tested by the submitter.
>
> Signed-off-by: gofur triad <gofursp@gmail.com>

[Severity: Low]
This fixes a fast-path revalidation bug in selinux_file_permission().
Should this include:

  Fixes: 788e7dd4c22e ("SELinux: Improve read/write performance")

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 30776b0107f29..8c206b453fbc1 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -3838,7 +3838,8 @@ static int selinux_file_permission(struct file *fil=
e, int mask)
> =20
>  	isec =3D inode_security(inode);
>  	if (sid =3D=3D fsec->sid && fsec->isid =3D=3D isec->sid &&
> -	    fsec->pseqno =3D=3D avc_policy_seqno())
> +	    fsec->pseqno =3D=3D avc_policy_seqno() &&
> +	    (!fsec->permissive || !enforcing_enabled()))
>  		/* No change since file_open check. */
>  		return 0;

[Severity: Medium]
Does this permanently demote every file opened in permissive mode off the
selinux_file_permission() fast path once enforcing mode is enabled?

fsec->permissive is set for all files allocated while permissive, even
those allowed by policy, and is never cleared after revalidation.
Long-lived descriptors opened before setenforce 1 will run a full AVC
lookup on every read and write via rw_verify_area() for their lifetime.

> @@ -3852,6 +3853,13 @@ static int selinux_file_alloc_security(struct file=
 *file)
> =20
>  	fsec->sid =3D sid;
>  	fsec->fown_sid =3D sid;
> +	/*
> +	 * Record permissive mode before the open-time permission
> +	 * check so that a grant made in permissive mode is
> +	 * revalidated once enforcing mode is enabled; toggling
> +	 * enforcing mode does not change the policy seqno.
> +	 */
> +	fsec->permissive =3D !enforcing_enabled();
> =20
>  	return 0;
>  }

[Severity: Medium]
Can sampling enforcing_enabled() here miss a permissive open when enforcing
mode is toggled during path lookup?

path_openat() calls alloc_empty_file() -> init_file() ->
selinux_file_alloc_security() before the sleeping path walk in
link_path_walk() and open_last_lookups(), and before do_open() ->
selinux_file_open() runs file_path_has_perm().

CPU0                                  CPU1
path_openat()
  selinux_file_alloc_security()
    fsec->permissive =3D false
  link_path_walk()  (blocks)
                                      sel_write_enforce(0)
                                        enforcing_set(false)
  selinux_file_open()
    file_path_has_perm()
      avc_denied()  (grants open)
                                      sel_write_enforce(1)
                                        enforcing_set(true)
                                        avc_ss_reset(0)
read() -> selinux_file_permission()
  !fsec->permissive -> returns 0  <-- bypasses revalidation

Once enforcing mode is restored, the denied descriptor permanently takes
the fast path.  In the reverse transition, an enforcing-opened file stays
marked permissive forever.

Moving the check into selinux_file_open() alone still leaves a race
because an unsynchronized boolean cannot reflect whether the AVC check
relied on permissive mode.

[Severity: Medium]
Can a single permissive-to-enforcing transition still bypass revalidation
between enforcing_set(true) and avc_flush()?

In permissive mode, avc_denied() caches denied permissions into
node->ae.avd.allowed via avc_update_node(AVC_CALLBACK_GRANT, ...).
sel_write_enforce() publishes enforcing_set(true) before avc_ss_reset(0) ->
avc_flush() clears those entries.

CPU0                                  CPU1
                                      sel_write_enforce(1)
                                        enforcing_set(true)
selinux_file_alloc_security()
  fsec->permissive =3D false
selinux_file_open()
  avc_has_perm_noaudit()
    avc_lookup()  (hits stale grant)
                                        avc_ss_reset(0)
                                          avc_flush()
read() -> selinux_file_permission()
  !fsec->permissive -> returns 0  <-- bypasses revalidation

Because avc_lookup() matches the unflushed node, open() succeeds without
calling avc_denied() while fsec->permissive is false and avc_policy_seqno()
is unchanged, so subsequent reads and writes bypass revalidation forever.

[Severity: Medium]
Should this invalidation be driven by avc_ss_reset() instead of a per-file
fsec->permissive flag?

The underlying issue is that avc_ss_reset(0) flushes the AVC without
advancing avc_policy_seqno().  The only other avc_policy_seqno() consumer,
task_avdcache in selinux_inode_permission(), caches the same permissive
AVC_CALLBACK_GRANT entries and remains vulnerable to stale permissive
grants after setenforce 1.

Advancing a dedicated AVC invalidation sequence counter after avc_flush()
in avc_ss_reset() (separate from latest_notif) would fix both
selinux_file_permission() and task_avdcache, avoid the open() races and
permanent slow-path demotion, and add nothing to struct
file_security_struct.

> diff --git a/security/selinux/include/objsec.h b/security/selinux/include=
/objsec.h
> index 2f21568251ffe..19c2bbfb521e7 100644
> --- a/security/selinux/include/objsec.h
> +++ b/security/selinux/include/objsec.h
> @@ -84,6 +84,7 @@ struct file_security_struct {
>  	u32 fown_sid; /* SID of file owner (for SIGIO) */
>  	u32 isid; /* SID of inode at the time of file open */
>  	u32 pseqno; /* Policy seqno at the time of file open */
> +	bool permissive; /* File opened while in permissive mode */
>  };

[Severity: Medium]
Does adding bool permissive grow lsm_file_cache by 8 bytes per open file
and split cachelines on 64-bit kernels?

struct file_security_struct grows from 16 to 20 bytes, which both
lsm_blob_size_update() and calculate_sizes() round up to 24 bytes on
64-bit systems (+50% slab memory when SELinux is the only lbs_file user).

That also causes 25% of objects to straddle 64-byte cacheline boundaries
on the selinux_file_permission() fast path, and the field is dead memory
when CONFIG_SECURITY_SELINUX_DEVELOP is disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225103118.2762=
4-1-gofursp@gmail.com?part=3D1
