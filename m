Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523195;
	b=fQhWUIV0EA/squynQTrW9jlaBLQr5RB0uo1Ees+TReHnUUIE46LKUEqBIRpovCTIvjAJ
	 a74yO+ftDbrAeDS5Dyn+s/uauFErwpdLaEi8SugcNcBwojaC5GBC2i3wenxcDnl8CgPPd
	 xduXHRgCOOOQHUybZ0NyCPry8Y8Q2S6/ARIEi8eY81YfjukjwxluBxEt5miS9uCteiaOn
	 XGufB5jDof0NW/qG0tieXIuogHVtzgUsnYybH9NohWHuZS1TX8ZAbOEtp2ffm8VJT5Ip7
	 9TdYmruuyNb8QFVpA26J79u7LqKVpz1aO9bXqw5gpSOpcBaDg2FBB7ibMyHG8isR2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lebJBPWhOMls3rK1vqhtDC25TdAfRbdCeJXiUwREW5A=;
	b=jWxelOFXp6gSRrODBmkg/ynbI4Yo6Bg6bW38fxk+P9Btc+m1oXEFIlB4zcLsTM9fXpHu
	 ArtZ6wXFowlX43CufD7n9oC46fLAwwsnxV+MJm02s2ko1EUAn+/dOezoCBpnTc3bMW3u3
	 Vl9Vq5pod1wVCCiBFptcPvPvIzrz2DkhjaLdDeUrHDCjP/DeViuxaZnsp+zdA7jpewfkz
	 P+0oE7XRs2X+cQqrSuf+iCqurdMsjni/2mqOvTRsgfjrKeSxKnyWVSYJ8INutZWH6fgmo
	 J9P/f1hMSZY+cFQ5ILJDptSCCpftpzSHoAd5/gIvNbaCm0u/pZX9aO2rY81ugQfY16g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjj0P441;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B71606A31F
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 05:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pjj0P441
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319091F000D9
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 05:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798523195;
	bh=lebJBPWhOMls3rK1vqhtDC25TdAfRbdCeJXiUwREW5A=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Pjj0P441mKnsi91TrGjlFkbvo0URBvHSJ3IVXEbtMT7e2EkAD1UVxNT4waYL99wEZ
	 U9RsScej2FEW/Lb+qdXzD4IBdsNvxaCgyF7S2wIRlOr+AcWmcIqE126rhTiGLOmoLZ
	 FelNeKTZreFZuG1nM3zRs+MJ7h6TY+LDC2MtPbqlgpAy/yo2dqACz7qS7XJLnsv00p
	 UXrdkvVDc9yxNA8gG5FtGgH5lRYQsy8fJ0FbinTKsOBEmoNMy8AJ0IvXQFO8T/0KsO
	 bUS7EcoCaWKizkNpyhu//RiVOCK2DpcvffkXsgm7bzpxhv0RGSvZI8HGM6DIPHaZ64
	 p3WTQGViYNeUA==
Message-ID: <sashiko-outbox-291184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261229053129.1221-1-gofursp@gmail.com>
References: <20261228155325.1782-1-gofursp@gmail.com>
 <20261229053129.1221-1-gofursp@gmail.com>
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
Date: Tue, 29 Dec 2026 05:46:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] selinux: O_APPEND TOCTOU bypasses FILE__WRITE in file
  permission revalidation
- [Medium] selinux: missing AVC_STRICT in
  selinux_revalidate_file_permission()
- [Medium] selinux: missing acquire-release ordering on cache_gen and
  avc_policy_seqno()
- [Medium] selinux: TOCTOU re-read of isec->sid in
  selinux_revalidate_file_permission()
- [Medium] selinux: redundant AVC lookup and missing IS_PRIVATE check on
  file revalidation
- [Low] selinux: missing IS_PRIVATE() check in
  selinux_revalidate_file_permission()
--

commit 4fd0b329d734e65bd059a26367c90fcb9b10ec39
Author: gofur triad <gofursp@gmail.com>

selinux: revalidate permissive-opened files after enabling enforcing mode

This commit replaces avc_policy_seqno() with a cache generation counter
bumped on both policy loads and permissive-to-enforcing transitions, and
refreshes fsec->pseqno in selinux_revalidate_file_permission() after
revalidation succeeds.

> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index b91f914d292e5..ccf6f403fba6d 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c

[ ... ]

> @@ -576,9 +577,23 @@ static int avc_latest_notif_update(u32 seqno, int is=
_insert)
>  			       seqno, selinux_avc.avc_cache.latest_notif);
>  			ret =3D -EAGAIN;
>  		}
> -	} else {
> -		if (seqno > selinux_avc.avc_cache.latest_notif)
> -			WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
> +	} else if (!seqno) {
> +		/*
> +		 * seqno 0 is the permissive->enforcing transition from
> +		 * sel_write_enforce() via avc_ss_reset(), not a policy
> +		 * load.  Bump the cache generation under notif_lock so
> +		 * concurrent enforce writes cannot lose or roll back
> +		 * the increment: state recorded before the transition
> +		 * (file pseqno, task AVD cache) then no longer matches
> +		 * avc_policy_seqno() and is revalidated under
> +		 * enforcing mode.
> +		 */
> +		WRITE_ONCE(selinux_avc.avc_cache.cache_gen,
> +			   selinux_avc.avc_cache.cache_gen + 1);
> +	} else if (seqno > selinux_avc.avc_cache.latest_notif) {
> +		WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
> +		WRITE_ONCE(selinux_avc.avc_cache.cache_gen,
> +			   selinux_avc.avc_cache.cache_gen + 1);
>  	}
>  	spin_unlock_irqrestore(&notif_lock, flag);
> =20
> @@ -1206,6 +1221,14 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
> =20
>  u32 avc_policy_seqno(void)
>  {
> -	/* Writers hold notif_lock; readers only sample the sequence number. */
> -	return READ_ONCE(selinux_avc.avc_cache.latest_notif);
> +	/*
> +	 * Opaque cache generation for equality checks only (file
> +	 * pseqno, task AVD cache).  A single counter, bumped under
> +	 * notif_lock on policy loads and on permissive->enforcing
> +	 * transitions, so either event invalidates state recorded
> +	 * before it and readers always sample one consistent
> +	 * value.  The AVC itself keeps using the raw latest_notif,
> +	 * so decision seqnos are unaffected.
> +	 */
> +	return READ_ONCE(selinux_avc.avc_cache.cache_gen);
>  }

[Severity: Medium]
Does updating cache_gen with plain WRITE_ONCE() and reading it with
READ_ONCE() leave a memory ordering window on weakly ordered architectures?

CPU0                                 CPU1
                                     sel_write_enforce()
                                       enforcing_set(true)
                                       avc_flush()
                                       avc_latest_notif_update(0, 0)
                                         WRITE_ONCE(cache_gen, G + 1)
selinux_revalidate_file_permission()
  /* reordered ahead of cache_gen */
  file_has_perm() -> stale AVC
  avc_has_perm_noaudit() -> passes
  pseqno =3D avc_policy_seqno() -> G+1
  avc_policy_seqno() =3D=3D pseqno
  WRITE_ONCE(fsec->pseqno, G + 1)  <-- stamps permissive grant

In sel_write_enforce(), enforcing_set(true) uses plain WRITE_ONCE(),
avc_flush() locks per-bucket slots_lock[], and avc_latest_notif_update()
uses a separate notif_lock with plain WRITE_ONCE() on cache_gen.  In
selinux_revalidate_file_permission(), avc_policy_seqno() is a relaxed
READ_ONCE(), and the following lockless AVC hit or enforcing_enabled() read
has no dependency on pseqno.

A weakly ordered CPU can therefore evaluate the permission checks against
stale permissive state while observing G + 1 both before and after,
permanently stamping fsec->pseqno for the enforcing generation.  Publishing
cache_gen with smp_store_release() paired with smp_rmb() on the stamping
paths (or smp_load_acquire() in avc_policy_seqno()) would close this window.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 30776b0107f29..06c4f167cea14 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -3816,13 +3816,58 @@ static int selinux_revalidate_file_permission(str=
uct file *file, int mask)

[ ... ]

> +	if (S_ISDIR(inode->i_mode) || cred_sid(cred) !=3D fsec->sid ||
> +	    isec->sid !=3D fsec->isid)
> +		return file_has_perm(cred, file, av);
> +
> +	/*
> +	 * Sample the generation before the checks and only record it
> +	 * if it is unchanged afterwards.  A policy load or a
> +	 * permissive->enforcing transition during the checks bumps
> +	 * the generation, so the recorded value then cannot match
> +	 * and the next access revalidates.  A bump after the second
> +	 * sample likewise leaves pseqno holding the old generation.
> +	 */
> +	pseqno =3D avc_policy_seqno();
> +	rc =3D file_has_perm(cred, file, av);
> +	if (rc)
> +		return rc;
> +
> +	/*
> +	 * Refreshing pseqno re-enables the fast path for every
> +	 * access, so it requires every access the file was opened
> +	 * for to pass as well, not just @mask: refreshing after a
> +	 * read-only recheck of a read/write file would let a later
> +	 * write skip revalidation entirely.  This extra check is
> +	 * noaudit and does not affect the result above, so a read
> +	 * still succeeds when only write is now denied; the file
> +	 * simply stays on the slow path.
> +	 */
> +	if (!avc_has_perm_noaudit(cred_sid(cred), isec->sid, isec->sclass,
> +				  av | open_file_to_av(file), 0, &avd) &&
> +	    avc_policy_seqno() =3D=3D pseqno)
> +		WRITE_ONCE(fsec->pseqno, pseqno);

[Severity: Medium]
Does passing 0 instead of AVC_STRICT to avc_has_perm_noaudit() poison the
AVC cache and refresh fsec->pseqno in permissive mode or permissive domains?

When an unexercised open permission such as FILE__WRITE is denied by policy
during a read() revalidation on an O_RDWR file, avc_has_perm_noaudit() calls
avc_denied() with flags=3D0.  In permissive mode or a permissive domain
(AVD_FLAGS_PERMISSIVE), avc_denied() runs
avc_update_node(AVC_CALLBACK_GRANT, ...) and returns 0 without auditing.

That persists the unaudited bits into node->ae.avd.allowed for all callers
sharing the (ssid, isec->sid, isec->sclass) tuple, suppressing future
permissive denial audits, and lets WRITE_ONCE(fsec->pseqno, pseqno)
re-enable the fast path for later writes.  Passing AVC_STRICT makes
avc_denied() return -EACCES without modifying the AVC or refreshing pseqno.

[Severity: High]
Can a concurrent fcntl(F_SETFL) toggling O_APPEND let an unprivileged task
bypass FILE__WRITE revocation on an already-open writable file?

open_file_to_av() calls file_to_av(), which reads file->f_flags unlocked and
checks FILE__APPEND instead of FILE__WRITE whenever O_APPEND is set.
Meanwhile, SYSCALL_DEFINE3(fcntl) calls selinux_file_fcntl() before
do_fcntl() -> setfl() acquires filp->f_lock:

CPU0 (F_SETFL 0)                     CPU1 (F_SETFL O_APPEND + I/O)
selinux_file_fcntl()
  /* O_APPEND is clear, skips
   * FILE__WRITE check */
                                     fcntl(fd, F_SETFL, O_APPEND)
                                       setfl() sets O_APPEND
                                     read(fd, ...)
                                       selinux_revalidate_file_permission()
                                         open_file_to_av() -> FILE__APPEND
                                         WRITE_ONCE(fsec->pseqno, pseqno)
setfl()
  clears O_APPEND                    write(fd, ...)
                                       selinux_file_permission() fast path
                                         returns 0  <-- FILE__WRITE bypassed

With enforcing policy revoking FILE__WRITE while keeping FILE__APPEND, the
file ends up with O_APPEND clear and a fresh fsec->pseqno, so subsequent
write() calls skip revalidation until the next policy reload or enforce
transition.

[Severity: Medium]
Can a concurrent inode relabel between the isec->sid !=3D fsec->isid guard =
and
avc_has_perm_noaudit() stamp fsec->pseqno for an unauthorized label?

isec->sid is checked unlocked at entry and then re-read in file_has_perm()
and avc_has_perm_noaudit(), while selinux_inode_post_setxattr() updates
isec->sid under isec->lock:

CPU0                                 CPU1
selinux_revalidate_file_permission()
  isec->sid =3D=3D fsec->isid (SID_A)
                                     selinux_inode_post_setxattr()
                                       isec->sid =3D SID_B (allowed)
  file_has_perm() -> checks SID_B
  avc_has_perm_noaudit(SID_B) -> 0
  WRITE_ONCE(fsec->pseqno, G1)
                                     selinux_inode_post_setxattr()
                                       isec->sid =3D SID_A (denied)
selinux_file_permission()
  fsec->isid =3D=3D isec->sid (SID_A)
  returns 0  <-- fast path bypass

Because the fast path certifies the immutable open-time pair
(fsec->sid, fsec->isid), checking fsec->isid instead of re-reading mutable
isec->sid in avc_has_perm_noaudit() avoids certifying the wrong label.

[Severity: Low]
Should the avc_has_perm_noaudit() check skip IS_PRIVATE(inode) inodes,
matching inode_sid_has_perm()?

For S_PRIVATE inodes opened via dentry_open() -> selinux_file_open() (such
as pidfs files from pidfs_dentry_open() when vfs_fallocate() calls
security_file_permission()), file_has_perm() short-circuits on
IS_PRIVATE(inode), but avc_has_perm_noaudit() still queries the AVC against
the private inode's raw SID.  This inserts spurious AVC entries for an
unlabeled private inode and leaves fsec->pseqno unrefreshed when policy
denies access to it.

[Severity: Medium]
Does calling avc_has_perm_noaudit() unconditionally after file_has_perm()
double the AVC lookup cost on the slow path?

file_has_perm() already performs an avc_has_perm() lookup for
(cred_sid(cred), isec->sid, isec->sclass) and discards the resulting avd
(and does zero AVC lookups for IS_PRIVATE(inode) files).  For a file that
stays on the slow path, such as an O_RDWR file where FILE__READ is still
allowed while FILE__WRITE is denied, every rw_verify_area() read now
executes two full RCU AVC hash lookups plus avc_denied().  Reusing the avd
from the first lookup (and short-circuiting IS_PRIVATE(inode)) would avoid
the second lookup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229053129.1221=
-1-gofursp@gmail.com?part=3D1
