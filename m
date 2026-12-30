Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625781;
	b=BPbpfB1Pij0EfWAe3B5M7IGzJJVy6ewLRXZoc5991eKTubvtLyt3WTOKyH9bqdIVq1sn
	 MaNifMUG0042Q1f05hVAiZfm0K/JP7TVvw4eLL+Y95iruAxE4/nZi7T1wJJJ8erbrYyeu
	 JuQxHH6kZVjlNSD/S3OXw3WSmKVV3R/yk0QETdoaibtUJb57RT02pR6jI9FQYeqH+mwdy
	 D47MZIH9y0XD7J90zqMTbij6YlPEOch79j/AzIB0rSkWhbH3oW4fCazxgt3QXTPV0CreP
	 LU/aNZzAShsrxnyM00S0uQfUDWcET9G6DmwXKB1ET90gBzrownt6p/F+kYc4DlMAJ3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pUrMDnU3nDZc1KM9Zk3HCobs9oGDOhYrFsRorpIJzPo=;
	b=eD1Q3Ph0cx22AJ5y//iMfJZn5tFn8/GqU91Xo+t4x88fihX+6Z0/uKOd95fnb1WzTKlJ
	 yWHdcPZxaPEJJkGnVSQeQ5mU+Q5WH2CZmV/JiRPFO6eyTJdijjFaXOeyKKElVQhs65Bgq
	 13EdsiazqWchAeLevvi04+/NWsaJagX1pBy945IJuHfzPN1B0u5FrfRuOitygj84KmdID
	 O/klCFx80Hj21h0EZ88K3lvjXyQF30hZqRkwsfdVxlGHrKuph93v7Q/vvY1OaeEMVZfgW
	 kLwZM/J6Dlnsj8yXVYEToQwD7GE78PMepzTIIXLJiYujg7difSw2gppxTGJ99kJdGrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENQgXxzh;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B85606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 10:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ENQgXxzh
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2935216a12.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 02:16:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798625781; x=1799230581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUrMDnU3nDZc1KM9Zk3HCobs9oGDOhYrFsRorpIJzPo=;
        b=ENQgXxzh2CmdjSpOkXoiRvKedGgCpkbmh90XINL2Fm5/gIWJJM3A70Aa50DvC3eqXJ
         PaC3XeRjsRwe82Alnrs4KYR8FWvQiVtbeoIesFU9oSrJAKPSfd4SgrclQFq6SVPOtfBf
         9W/iXW3Y7RZcs+qPGcmN4AcrQXq7tvUaNGg9g2Njd+MYl55JA9a1iJA5EKfmL2k5Pvmi
         fPRaBcaKuitMwJdo5WWyOKXVBX7U1j18z3+BE/2i53KUN8f0gKo+9dtwz0c15NTyX6XA
         +kZu9W4vb34o2IoCCWPvcPfBEaotQNGaJsoaR+9+f9cjpyiT5blfGwbRmxqwZ5JbJ/O8
         A6Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798625781; x=1799230581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pUrMDnU3nDZc1KM9Zk3HCobs9oGDOhYrFsRorpIJzPo=;
        b=cCqxmCvCSUcK8Ruf8wxcd73cvDhFg/lT0H6j9dg/EsxKfKL/sC5x8IejGmloUeJvQU
         eZBmLQ+wiaexL3EtHf7wZP6UlRdDLxB8CoYm9/4M6CiWZT9+azKbWp6A7MzEifqKDy2v
         zO0NBayhTDbcPsu1i30M1xDDJPhR1jR3DxiIiS+hdjlx6F71qc8SlAEckabH0WW0EhSQ
         eJqwsytd8p0Q2zzzdWwvyPTvHdWV9+TAWl4Sb25K6gSbwhOLx/Q2K6xWkREE2A8Vwl7Q
         MM/IohsFsgoR10q9DqjuI8EBWlIz4Ky+zhtldCOTf88SQVNOKv2OfTG9waCjqZs7xUP+
         Bbrw==
X-Gm-Message-State: AB4q+uG1nS2a3qwfQ9xGj6uQd/xtgxEWNRB+HExm9B6VaLjWEjuDr9aD
	bb+wvz2HsmJTYTv8SNtnEgp+qBCvqsAB9u+YXuoL0XLzAqHpl7DVkiqsKpzWu7CLaFg=
X-Gm-Gg: AZFdTZdISg+hJ53ESJ3+6gMUrAnrAqpDx0zG64BlaTSm8+Tdc8dPsIG7wNrrOLXyk/J
	DAtghQEs44xzOrx3+7kGytOud+HjIuaWTwEBtcZWoV9cLrlj9azs4wggeoD/9nhDnC5P7sWD8gh
	cmyer7LIw1v/oCzXbyw0UQg+oKkes+8lzkln6+1IgBNbvLzdOKgtiwOuSupZm6Oy4XYf0z6W4mq
	jZ5s8fuczVtTrMEGukekVMgqJyqKnVnObCwikZs0bdnyxHBpu4RhZ88hIIwUxXb1lPZsNO1Ct4X
	SuW09Pcjghs93au3MhNoS0oq8aNoNjNWKWbkgvGEyln0/tLPy39b+fLHYHs8ibFS21Eup7QgTPX
	YGP8ViBKUKP9X09BG46amqMJG9eAPIqwaOe1qJxSrnyucyB1IzwRfdg7T0QRS0pZqqWaQSGaO+V
	uFvO65Bako0ykiMup6FBQu2Xml2tm2fynD5Bb1g534+ICJ7rewhTg2c7gB2UsKrdzorhnyecE6b
	RS8/Mj6Ntu6/+Rm5grZ1K2tfcWpVNQX3jrfYACYr1OBl3cyOiTvrul8byISNBTrm80yKAPrcJQg
	WAdjt7HwCIoFvprVsIxUPI3hi6WdBFUPxjWUsW+KiZO04I+fro6qF9DA8+h5PHE=
X-Received: by 2002:a05:6a21:8281:b0:3fa:3e8f:4b3e with SMTP id adf61e73a8af0-430dd516df7mr22548564637.44.1798625780528;
        Wed, 30 Dec 2026 02:16:20 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm22699999a12.17.2026.12.30.02.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:16:20 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH v6] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Wed, 30 Dec 2026 17:16:08 +0700
Message-ID: <20261230101608.2212-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261229053129.1221-1-gofursp@gmail.com>
References: <20261229053129.1221-1-gofursp@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A file opened while SELinux is permissive records the current policy
seqno in its pseqno, and the task AVD cache records allowed bits from
the permissive AVC_CALLBACK_GRANT in tsec->avdcache.dir[].  Switching
to enforcing mode flushes the AVC but does not change the policy
seqno, so both caches keep matching avc_policy_seqno() and the
permissive-era grant is never revalidated.

Add a single cache generation counter, bumped under notif_lock in
avc_latest_notif_update() both when a policy load advances
latest_notif and on the permissive->enforcing transition
(avc_ss_reset(0) from sel_write_enforce()), and return it from
avc_policy_seqno(), which is only used for equality checks by the
file pseqno and task AVD cache.  One counter sampled with a single
acquire load means readers always see a consistent generation; an
earlier version summed two separately-read counters, which could
yield a value matching state recorded before the transition.
Concurrent writes to /sys/fs/selinux/enforce cannot lose or roll
back the increment because it runs under notif_lock.  The AVC
itself keeps using the raw latest_notif, so decision seqnos are
unaffected.

Bumping the generation on the transition would otherwise leave every
already-open file on the slow path in selinux_file_permission()
forever, since selinux_revalidate_file_permission() never refreshed
fsec->pseqno after a successful recheck.  Refresh it there, but only
when the current task and inode label are the ones recorded at open
time (the only pair that can use the fast path) and every access the
file was opened for passes a strict recheck, not just the requested
mask, so a read-only recheck of a read/write file cannot let a later
write skip revalidation.  Both FILE__WRITE and FILE__APPEND are
required for a writable file regardless of the current O_APPEND
state, since O_APPEND can be toggled with fcntl(F_SETFL) at any
time and the fast path does not recheck it.  The strict check
(AVC_STRICT) means a permissive-mode grant can never stamp pseqno.
When the strict check succeeds and no audit of the requested access
is required it is the only AVC lookup on the path; the audit,
permissive and denial cases fall back to file_has_perm() so their
semantics are unchanged.  Private inodes return without creating
AVC entries, matching inode_has_perm().  The inode label is read
once and rechecked before stamping, and the generation is sampled
before the check and only recorded if unchanged afterwards, so a
relabel, policy load or transition racing the recheck leaves
pseqno holding a stale value and the next access revalidates.
Directories keep the previous slow-path behavior.

Changes in v6 (addressing the sashiko-bot review of v5):
- Require both FILE__WRITE and FILE__APPEND before refreshing
  pseqno, closing the O_APPEND fcntl(F_SETFL) toggle bypass.
- Use AVC_STRICT for the refresh check so permissive grants are
  never stamped.
- Pair smp_store_release() bumps of cache_gen with the
  smp_load_acquire() in avc_policy_seqno(), and likewise for the
  pseqno stamp/fast-path load, for weakly ordered architectures.
- Read isec->sid once, use that value for the eligibility test
  and the check, and recheck it before stamping, closing the
  concurrent-relabel TOCTOU.
- Make the strict refresh check the only AVC lookup when it
  succeeds without audit; fall back to file_has_perm() otherwise.
- Return early for IS_PRIVATE inodes without AVC entries.

Changes in v5 (addressing the sashiko-bot review of v4):
- Refresh fsec->pseqno after successful revalidation so open files
  regain the fast path instead of losing it permanently, with the
  open-access, task/label and generation-race guards above.
- READ_ONCE() the pseqno in the fast path, as it can now be written
  concurrently with readers.

Changes in v4 (addressing the sashiko-bot review of v3):
- Replace the latest_notif + enforcing_bumps sum in
  avc_policy_seqno() with a single cache_gen counter bumped on
  both policy loads and permissive->enforcing transitions, so
  the paired-read TOCTOU is gone.

Fixes: 788e7dd4c22e ("SELinux: Improve read/write performance")
Assisted-by: Muse:Muse Spark
Signed-off-by: gofur triad <gofursp@gmail.com>
---
 security/selinux/avc.c   | 39 ++++++++++++++---
 security/selinux/hooks.c | 93 ++++++++++++++++++++++++++++++++++++++--
 2 files changed, 123 insertions(+), 9 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 9064f688f553..5ae2528b3364 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -75,6 +75,7 @@ struct avc_cache {
 	atomic_t		lru_hint;	/* LRU hint for reclaim scan */
 	atomic_t		active_nodes;
 	u32			latest_notif;	/* latest revocation notification */
+	u32			cache_gen; /* file/AVD cache generation */
 };
 
 struct avc_callback_node {
@@ -580,9 +581,27 @@ static int avc_latest_notif_update(u32 seqno, int is_insert)
 			       seqno, selinux_avc.avc_cache.latest_notif);
 			ret = -EAGAIN;
 		}
-	} else {
-		if (seqno > selinux_avc.avc_cache.latest_notif)
-			WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
+	} else if (!seqno) {
+		/*
+		 * seqno 0 is the permissive->enforcing transition from
+		 * sel_write_enforce() via avc_ss_reset(), not a policy
+		 * load.  Bump the cache generation under notif_lock so
+		 * concurrent enforce writes cannot lose or roll back
+		 * the increment: state recorded before the transition
+		 * (file pseqno, task AVD cache) then no longer matches
+		 * avc_policy_seqno() and is revalidated under
+		 * enforcing mode.  The release store pairs with the
+		 * acquire load in avc_policy_seqno() so the AVC flush
+		 * that precedes the bump is visible to any reader that
+		 * observes the new generation, even on weakly ordered
+		 * architectures.
+		 */
+		smp_store_release(&selinux_avc.avc_cache.cache_gen,
+				  selinux_avc.avc_cache.cache_gen + 1);
+	} else if (seqno > selinux_avc.avc_cache.latest_notif) {
+		WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
+		smp_store_release(&selinux_avc.avc_cache.cache_gen,
+				  selinux_avc.avc_cache.cache_gen + 1);
 	}
 	spin_unlock_irqrestore(&notif_lock, flag);
 
@@ -1231,6 +1250,16 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
 
 u32 avc_policy_seqno(void)
 {
-	/* Writers hold notif_lock; readers only sample the sequence number. */
-	return READ_ONCE(selinux_avc.avc_cache.latest_notif);
+	/*
+	 * Opaque cache generation for equality checks only (file
+	 * pseqno, task AVD cache).  A single counter, bumped under
+	 * notif_lock on policy loads and on permissive->enforcing
+	 * transitions, so either event invalidates state recorded
+	 * before it and readers always sample one consistent
+	 * value.  The acquire load pairs with the release stores
+	 * in avc_latest_notif_update().  The AVC itself keeps
+	 * using the raw latest_notif, so decision seqnos are
+	 * unaffected.
+	 */
+	return smp_load_acquire(&selinux_avc.avc_cache.cache_gen);
 }
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 446d0d4e1bb2..bf29799f9f9d 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3892,13 +3892,98 @@ static int selinux_revalidate_file_permission(struct file *file, int mask)
 {
 	const struct cred *cred = current_cred();
 	struct inode *inode = file_inode(file);
+	struct file_security_struct *fsec = selinux_file(file);
+	struct inode_security_struct *isec = inode_security(inode);
+	struct av_decision avd;
+	u32 sid = cred_sid(cred);
+	u32 isid, av, refresh_av, pseqno;
+	u16 sclass;
+	int rc;
 
 	/* file_mask_to_av won't add FILE__WRITE if MAY_APPEND is set */
 	if ((file->f_flags & O_APPEND) && (mask & MAY_WRITE))
 		mask |= MAY_APPEND;
 
-	return file_has_perm(cred, file,
-			     file_mask_to_av(inode->i_mode, mask));
+	av = file_mask_to_av(inode->i_mode, mask);
+
+	/*
+	 * Private inodes are not subject to SELinux file checks
+	 * (see inode_has_perm()); do not create AVC entries for
+	 * them here either.  Access to the descriptor itself is
+	 * implicitly granted when the SIDs match, as in
+	 * file_has_perm().
+	 */
+	if (unlikely(IS_PRIVATE(inode)))
+		return sid == fsec->sid ? 0 : file_has_perm(cred, file, av);
+
+	/*
+	 * Only the task and inode label recorded at open time can use
+	 * the selinux_file_permission() fast path, so only refresh
+	 * pseqno for that pair.  Directory access vectors use
+	 * different bits, so leave directories on the slow path.
+	 * Read the inode label once and use that value for both the
+	 * eligibility test and the check below, so a concurrent
+	 * relabel cannot make the check run against a label other
+	 * than the one recorded at open time.
+	 */
+	isid = READ_ONCE(isec->sid);
+	sclass = READ_ONCE(isec->sclass);
+	if (S_ISDIR(inode->i_mode) || sid != fsec->sid ||
+	    isid != fsec->isid)
+		return file_has_perm(cred, file, av);
+
+	/*
+	 * Refreshing pseqno re-enables the fast path for every
+	 * access, so it requires every access the file was opened
+	 * for to pass, not just @mask: refreshing after a read-only
+	 * recheck of a read/write file would let a later write skip
+	 * revalidation entirely.  Require both FILE__WRITE and
+	 * FILE__APPEND for a writable file, regardless of the
+	 * current O_APPEND state, since O_APPEND can be toggled
+	 * with fcntl(F_SETFL) at any time and the fast path does
+	 * not recheck it.
+	 */
+	refresh_av = av;
+	if (file->f_mode & FMODE_READ)
+		refresh_av |= FILE__READ;
+	if (file->f_mode & FMODE_WRITE)
+		refresh_av |= FILE__WRITE | FILE__APPEND;
+	if (file->f_mode & FMODE_EXEC)
+		refresh_av |= FILE__EXECUTE;
+	if (!refresh_av)
+		return file_has_perm(cred, file, av);
+
+	/*
+	 * Sample the generation before the check and only record it
+	 * if it is unchanged afterwards.  A policy load or a
+	 * permissive->enforcing transition during the check bumps
+	 * the generation, so the recorded value then cannot match
+	 * and the next access revalidates.  A bump after the second
+	 * sample likewise leaves pseqno holding the old generation.
+	 *
+	 * The refresh check is strict: a permissive-mode grant must
+	 * never stamp pseqno, or the grant would survive into
+	 * enforcing mode on the fast path.  It is also the only AVC
+	 * lookup on this path when it succeeds and no audit of the
+	 * requested access is required; the audit and permissive
+	 * cases fall back to file_has_perm() so their semantics
+	 * are unchanged, and simply do not stamp pseqno unless
+	 * file_has_perm() also succeeds.
+	 */
+	pseqno = avc_policy_seqno();
+	rc = avc_has_perm_noaudit(sid, isid, sclass, refresh_av,
+				  AVC_STRICT, &avd);
+	if (rc)
+		return file_has_perm(cred, file, av);
+	if (avd.auditallow & av) {
+		rc = file_has_perm(cred, file, av);
+		if (rc)
+			return rc;
+	}
+	if (READ_ONCE(isec->sid) == isid &&
+	    avc_policy_seqno() == pseqno)
+		smp_store_release(&fsec->pseqno, pseqno);
+	return 0;
 }
 
 static int selinux_file_permission(struct file *file, int mask)
@@ -3913,8 +3998,8 @@ static int selinux_file_permission(struct file *file, int mask)
 		return 0;
 
 	isec = inode_security(inode);
-	if (sid == fsec->sid && fsec->isid == isec->sid &&
-	    fsec->pseqno == avc_policy_seqno())
+	if (sid == fsec->sid && fsec->isid == READ_ONCE(isec->sid) &&
+	    smp_load_acquire(&fsec->pseqno) == avc_policy_seqno())
 		/* No change since file_open check. */
 		return 0;
 
-- 
2.53.0.windows.2

