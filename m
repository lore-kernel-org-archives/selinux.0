Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626721;
	b=qRtmhxTHC5lfFiB+vUaULAVQXM5v8GfaPtMc5DO8CfAO/Eh4UTklhw03qWdMG1hAlV0C
	 AYwwhqYAATK3t/WWBAqkP/+1AuZOnr1Er/2+ayopQJrMz/w2k1ykL2/dcV+8o/KvgDnwY
	 sfKJSGyw0Bo+dsagYqN8jVFKcbUVnFxNHaUO+BNCPwC/LTsQeomNNL+1/asCM/LsT+3lc
	 QniDaxv7EUEdLPZiOZ5QmdkrOM7nYZDDYSvGwvpBXdc1iiwubBlLIghy/MMMYS6PsjWGy
	 xF9Jt9uZBKGzVr39dEBc1NhdJx/3eVN+3BtrLluYg7LJE+/vi20mobWIgYLAznMwM5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ayi/FIh41v9JY15xVxb+RdUviQHTpLqyk2xd2/LtJOg=;
	b=2tLYMMSyaVLEPffFpioEOkDcsQ3uESZ0cCw6qm8aqWvPYOu/SNbaHdpKtK9b2U+0OraO
	 a+UD0SUBM0rInfBcbqej4ofJ7SK65qtId5VfKMOP8Buk+c0W2c4i/77e38qApAIGGTYa0
	 xw85HXDZSP78H4sK2WzzJza4rFOuLY7tb3U4gQumEVQqK6siTsO0HSLDDFfNaiVwqa/PG
	 pycSGa/D6YlgvH00M90pr7SBoFhciFrs7FX+vsgEvDb85Qpmx5kmHKl4eo8tJL4ZBMGUR
	 SiOQeYHBq7JzwF5k9cwZwEExBLtPc4qy/+E+V4ChIuToHVbKn4sQLkKnhSS7CQk13Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzrIss49;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC11606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 10:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzrIss49
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6741F000D9
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 10:32:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626721;
	bh=ayi/FIh41v9JY15xVxb+RdUviQHTpLqyk2xd2/LtJOg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BzrIss49ys+QJX9LHcmQLDmuBI1JKcVymjBNHgJyKFJDYXx5CS0EzdFIRMbsZOpM9
	 Nf8CJElAt3s4j75Nr8ns+kbaQpF3MS/oEWMzOgnvvtqcoAqO5QlIldAKl05WYbVu20
	 assRula19FmH8gdskp/PHeukUzkfBSQ0xVCYg6D11Ei8TFKQsPZFsiuhluSjs4rLKo
	 KF+46UyzPCtZt4Ba8S+1JTmYs3ryXda/6N7KbUzQvG+6cvCXygQK3aJz7sOxOAfC0U
	 qBDafPCNHr7wxZkMekDM2LV+q8KvRwbiK8KoPGgdD8MfheaamWbkJvTdR6oqt8+HGE
	 P7H3TmLANzGOQ==
Message-ID: <sashiko-outbox-292696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] selinux: revalidate permissive-opened files after
 enabling enforcing mode
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261230101608.2212-1-gofursp@gmail.com>
References: <20261229053129.1221-1-gofursp@gmail.com>
 <20261230101608.2212-1-gofursp@gmail.com>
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
Date: Wed, 30 Dec 2026 10:32:00 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] selinux: selinux_revalidate_file_permission() suppresses
  auditallow on refresh
- [Medium] selinux: unnecessary smp_load_acquire() barriers on I/O and
  path-walk paths
- [Medium] selinux: AVC_STRICT bypassed by cached AVC_CALLBACK_GRANT in
  file revalidation
- [Medium] selinux: IS_PRIVATE early return skips bpf_fd_pass() on file
  revalidation
- [Medium] selinux: refresh_av blocks append-only files from regaining
  fast path
- [Medium] selinux: redundant AVC lookup on
  selinux_revalidate_file_permission() fallback
--

commit 8437e218108ef93fd9582f3bc77103dba78fe5b1
Author: gofur triad <gofursp@gmail.com>

selinux: revalidate permissive-opened files after enabling enforcing mode

This commit adds a cache_gen counter bumped on both policy loads and
permissive-to-enforcing transitions for avc_policy_seqno(), and updates
selinux_revalidate_file_permission() to refresh fsec->pseqno after a
strict recheck of the file's open-mode permissions.

> diff --git a/security/selinux/avc.c b/security/selinux/avc.c
> index b91f914d292e5..23a9b582f8055 100644
> --- a/security/selinux/avc.c
> +++ b/security/selinux/avc.c

[ ... ]

> @@ -1206,6 +1225,16 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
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
> +	 * value.  The acquire load pairs with the release stores
> +	 * in avc_latest_notif_update().  The AVC itself keeps
> +	 * using the raw latest_notif, so decision seqnos are
> +	 * unaffected.
> +	 */
> +	return smp_load_acquire(&selinux_avc.avc_cache.cache_gen);
>  }

[Severity: Medium]
Does avc_policy_seqno() need smp_load_acquire() on the fast paths?

On weakly ordered architectures, this adds a hardware acquire barrier to
every read() and write() fast path in selinux_file_permission() (which
also adds a second smp_load_acquire() on fsec->pseqno) and to every
directory lookup in task_avdcache_search() and task_avdcache_permnoaudit().

On a hit, those fast paths return immediately without reading the global
AVC or any release-published state.  Acquire ordering against the AVC
flush is only needed on the slow paths that actually read the AVC
(selinux_revalidate_file_permission(), task_avdcache_reset(), and
selinux_file_open()), so a relaxed READ_ONCE() fast-path check with an
acquire helper on the slow path would avoid the per-syscall barrier cost.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 30776b0107f29..bd85f32c32c43 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -3816,13 +3816,98 @@ static int selinux_revalidate_file_permission(str=
uct file *file, int mask)

[ ... ]

> +	if (unlikely(IS_PRIVATE(inode)))
> +		return sid =3D=3D fsec->sid ? 0 : file_has_perm(cred, file, av);

[Severity: Medium]
Does this early return skip bpf_fd_pass() for BPF map and program fds?

BPF map and program fds use the S_PRIVATE anonymous inode and never go
through selinux_file_open(), so fsec->isid stays 0 and every read() or
write() enters selinux_revalidate_file_permission().  Previously,
file_has_perm() -> __file_has_perm() ran bpf_fd_pass() unconditionally
even when sid =3D=3D fsec->sid, and inode_sid_has_perm() already returned 0
for IS_PRIVATE inodes without creating AVC entries.

Returning 0 here when sid =3D=3D fsec->sid bypasses the SECCLASS_BPF check
and its denial audit, letting denied syscalls reach
fsnotify_file_area_perm() and fail with -EINVAL instead of -EACCES.
Calling file_has_perm(cred, file, av) unconditionally for IS_PRIVATE
inodes preserves bpf_fd_pass() without creating inode AVC entries.

[ ... ]

> +	if (file->f_mode & FMODE_WRITE)
> +		refresh_av |=3D FILE__WRITE | FILE__APPEND;

[Severity: Medium]
Does requiring both FILE__WRITE and FILE__APPEND here prevent
append-only files from ever regaining the fast path?

Standard policies commonly grant FILE__APPEND without FILE__WRITE for
long-lived O_APPEND log descriptors.  Since selinux_file_fcntl() already
enforces file_has_perm(cred, file, FILE__WRITE) before O_APPEND can be
cleared via fcntl(F_SETFL), requiring both bits leaves those descriptors
permanently on the slow path after a policy reload or setenforce 1,
incurring two AVC lookups and an avc_denied() call on every write().

[ ... ]

> +	pseqno =3D avc_policy_seqno();
> +	rc =3D avc_has_perm_noaudit(sid, isid, sclass, refresh_av,
> +				  AVC_STRICT, &avd);

[Severity: Medium]
Can a cached permissive grant bypass AVC_STRICT and stamp fsec->pseqno?

avc_has_perm_noaudit() only checks AVC_STRICT inside avc_denied(), which
is skipped when denied is 0.  After any non-strict check (including the
file_has_perm() fallback below) hits a denial in permissive mode or a
permissive domain, avc_denied() calls avc_update_node(AVC_CALLBACK_GRANT)
and sets those bits in node->ae.avd.allowed in place.  On the next
access, this strict lookup sees denied =3D=3D 0 and stamps fsec->pseqno.

Because avc_latest_notif_update(0, 0) bumps cache_gen without advancing
latest_notif or avd->seqno, an in-flight permissive avc_denied() can also
poison a fresh enforcing-mode AVC node across setenforce 1:

CPU0                              CPU1
avc_denied()
  enforcing_enabled() =3D=3D 0
  <preempted>
                                  sel_write_enforce(1)
                                    enforcing_set(1)
                                    avc_ss_reset(0)
                                  ...
                                  avc_insert() (same avd.seqno)
  avc_update_node(
      AVC_CALLBACK_GRANT, ...)    <-- poisons enforcing node
                                  selinux_revalidate_file_permission()
                                    avc_has_perm_noaudit(..., AVC_STRICT)
                                    fsec->pseqno =3D pseqno  <-- MAC bypass

Once stamped with the post-enforcing cache_gen, the bypass stays on the
open file's fast path until the next policy reload.

> +	if (rc)
> +		return file_has_perm(cred, file, av);

[Severity: Medium]
Does this fallback perform a redundant AVC lookup on every I/O syscall
when av is allowed but another bit in refresh_av is denied?

For example, on an O_RDWR file whose FILE__WRITE was revoked by a policy
reload while FILE__READ remains allowed, avc_has_perm_noaudit() already
populates the full 32-bit avd.allowed and avd.auditallow masks for
(sid, isid, sclass).  Discarding avd and calling file_has_perm() repeats
the RCU AVC lookup and incurs a noinline avc_denied() call on every
subsequent read().  Checking av first (or reusing the populated avd) and
testing refresh_av against avd.allowed in memory avoids the second
lookup.

> +	if (avd.auditallow & av) {
> +		rc =3D file_has_perm(cred, file, av);
> +		if (rc)
> +			return rc;
> +	}
> +	if (READ_ONCE(isec->sid) =3D=3D isid &&
> +	    avc_policy_seqno() =3D=3D pseqno)
> +		smp_store_release(&fsec->pseqno, pseqno);

[Severity: Medium]
Can checking avd.auditallow against av instead of refresh_av, and still
stamping fsec->pseqno afterwards, suppress auditallow records?

If a file was opened O_RDWR before a policy reload that adds auditallow
on FILE__WRITE (without auditing FILE__READ), a subsequent read() has
av =3D=3D FILE__READ, skips file_has_perm(), and stamps fsec->pseqno to the
new generation.  Every later write() on that descriptor then takes the
selinux_file_permission() fast path and never emits an auditallow event
for FILE__WRITE.  Even when avd.auditallow & av is non-zero, stamping
fsec->pseqno after file_has_perm() silences audits for the other
open-mode permissions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230101608.2212=
-1-gofursp@gmail.com?part=3D1
