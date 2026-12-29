Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798522301;
	b=q/4YROMIiYivHDY1NT/qfBqQN0KPUDqE5uCDJ869/zhUNOX5gHkXRw2g1Sv0AxTEpTHe
	 nLYmhgG4HTFLIOkVbNHqzsoe1/gUUil4qB3LD+7/W0Wjcfi/njD21Ap9oW+KxZsII7tk0
	 aU27Ck7deQXQ5nZhC/5ixe7jCRWnRAcKl8IFB1bHh090Y78tFa0a3Yt5/XpfZdROWh7Z1
	 A+KbDPF3rWm7C9C6+9SVqlPtmT+iO6g11nYqSt0q1juaY2tpdISqGs/cBCGb6pSyymVIF
	 g8wNcbufBKKagO0Ga9mKt3993KU6JJejAFDsrAfcqRdrcdo/WrdwwluQw2PfRknq4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798522301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fmm1Cy+KoOOHyqzGn8vo0qrqnSZv0nJdvp/CDU/BPGA=;
	b=3VS06daxpyC3SmDCCw5TjTaN9a1fEdoMj79vY9KlYjNtOBXnft+LZ9x6ssRaiXLPX0hy
	 WTegV8q3SbQs5vudqzQbQS9QAv+/d8o/jw8048iU0b6JuP59rRj7q0woD13tvVYGuts59
	 MnGsyGVplELdCq9/PRWtW+OLsKVMqCtB5mI9uNCh17Oge5G7Vby9vPHPXEF9IpRUVePUP
	 XQP07u+qdYydtb4uzEklv1DsgZ8KniyyygmYzb02iMFld0kFv7IZ2xNYz5+Vf4yK6SHxm
	 rglQinQzVtdxui08HwWg9wxLlSspfFBYYFto+QmLEejYZd8m+R8fcb3kH3ywVr1ZZQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NI+FhmZj;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03637606A31F
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 05:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03637606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NI+FhmZj
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59c999af7so40932145ad.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798522300; x=1799127100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fmm1Cy+KoOOHyqzGn8vo0qrqnSZv0nJdvp/CDU/BPGA=;
        b=NI+FhmZjR9TKP73x+yN4iyyaqQmBWjIncJZt/k0lA1pIX5qmFy17KMsJRGE1X3hbvK
         uZ164c1PNFoeXL6tKGhMmzMYA7smoLacRWM92G9kYImxcK1+trCVM3xLowSfz9mDEJFp
         3bVfnlwD+0O3n+jNF75sk/4dWVFA0Iud2WZyrkon8m5dfYZNYR70Pylo5hjhFSaC/hhT
         NFhbQnQ++otFA3ez2tpoCF5MOQoVW0sy7D/kMqYBdqS6pYcMZYkH/QO2yRKJyVjLpGTU
         libSHleUnKL7Czsikdp6rRwD5Gip+e3XhopxDQ3elODqGiEYbEg5RUMIbYnczymTCMTU
         gM1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798522300; x=1799127100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fmm1Cy+KoOOHyqzGn8vo0qrqnSZv0nJdvp/CDU/BPGA=;
        b=io2EttTQPe1eU3hUIsUtUJ9sNSoAZ5jO4jxMKsIVZ8loKkp1S0Z0aK5Jttj+zfTyZk
         W0KTge5whFV4cEGNY9a2u8AHtvX+212y9i3bf4V08mW7Gjfr4ODXGsRB0JvIE2SkeRj4
         ++vhJfAd7WcxLv2tnIR5SuxJ9ekKOwrI5YIoDN40eN14JhmfEMeFmDs7CMisKq+oTpVi
         7OrR/vhSOZZek4TOzRIc2BXsaSQQ9TOZDHm3iODa5TaENjnK+NJJQe7SyagxDPfpxcXl
         2qMUusKqv+nqzMVIU6872fE7WHEE+zo9cmTSu0fYcTGpdFoTyoiQTZNA/IVETPNSAiYM
         dK+A==
X-Gm-Message-State: AB4q+uGQj78O9Y8VB5ZE+LkHVNyrytGd6lZ3D7ml56j6IGfOXML9Lo8s
	TkFbAF3mWPGXz5Dxyt+QfR3oyy0HV1I5RDtv8yC95kFQLOu7ZUecO0WvwETj5j5onLER+A==
X-Gm-Gg: AZFdTZf1cZ6Yjnz0haggWhqFesn2Rq2xwwtEsw+9rlH6J1M+kKNK93Fb4GKVxZcgL7j
	UdfKV+y0LGuRkGkGSstnc2U2BoJI1gy64AVasbjoWr8JIch/7JpagDex2NHAhz7uBjzhYL7673x
	LRkZLG0II174304ZPwfmZZB0ovT8N5DfXo9LAm8pOqMottdBI233yWCRqpGuDA9zLL5sz4xyczy
	XDurt0KxUVSzELXkwb675f7isx/+A9/jJokl5I3zjubpbgRxgsxFCmCF29uKqCE8TewEZ1Ev8Hv
	Uj32QUbzTj5gutu+bC9yMGz3c0Zq5fDUmDlfOt8MMXakF0RZvSSRK9BbgkbJh6ZsrchxA4+uUDA
	cwxyyay+X+B3x3DF5KKvrzPLm/0/xqsSaKk6Ykz6CESmAhfDiBTAPUc8D+gR5RRPL8uXpfZcapC
	dt03EZp7tccn0MCJ9DFQSgyew2VG9QFwxTra6TJC8jNxmSLGhyYew0CH7ePTUnbgIHXDUsDkKGt
	MiS1767mD4Z0XFioKKVwZBfCo20xPMX9DEOGSHWpnVpCqmSPBhBGQhURVxxar7qXSO6pmYpXsZ2
	jW3jzJmYAZHtHjvY6zie6JtUaWQvP+bZFE6bROega/rHKBczYWX2QAG0MWf5ZWQ=
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr7933533a91.17.1798522300142;
        Mon, 28 Dec 2026 21:31:40 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c5242847sm48142792a91.9.2026.12.28.21.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:31:39 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH v5] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Tue, 29 Dec 2026 12:31:29 +0700
Message-ID: <20261229053129.1221-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261228155325.1782-1-gofursp@gmail.com>
References: <20261228155325.1782-1-gofursp@gmail.com>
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
READ_ONCE() means readers always see a consistent generation; an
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
file was opened for passes a noaudit recheck, not just the requested
mask, so a read-only recheck of a read/write file cannot let a later
write skip revalidation.  The extra check does not affect the result
of the requested access.  The generation is sampled before the
checks and only recorded if unchanged afterwards, so a policy load
or transition racing the recheck leaves pseqno holding a stale
generation and the next access revalidates.  Directories keep the
previous slow-path behavior.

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
 security/selinux/avc.c   | 33 ++++++++++++++++++++++----
 security/selinux/hooks.c | 51 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 76 insertions(+), 8 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 9064f688f553..648fe40fbd39 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -75,6 +75,7 @@ struct avc_cache {
 	atomic_t		lru_hint;	/* LRU hint for reclaim scan */
 	atomic_t		active_nodes;
 	u32			latest_notif;	/* latest revocation notification */
+	u32			cache_gen; /* file/AVD cache generation */
 };
 
 struct avc_callback_node {
@@ -580,9 +581,23 @@ static int avc_latest_notif_update(u32 seqno, int is_insert)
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
+		 * enforcing mode.
+		 */
+		WRITE_ONCE(selinux_avc.avc_cache.cache_gen,
+			   selinux_avc.avc_cache.cache_gen + 1);
+	} else if (seqno > selinux_avc.avc_cache.latest_notif) {
+		WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
+		WRITE_ONCE(selinux_avc.avc_cache.cache_gen,
+			   selinux_avc.avc_cache.cache_gen + 1);
 	}
 	spin_unlock_irqrestore(&notif_lock, flag);
 
@@ -1231,6 +1246,14 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
 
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
+	 * value.  The AVC itself keeps using the raw latest_notif,
+	 * so decision seqnos are unaffected.
+	 */
+	return READ_ONCE(selinux_avc.avc_cache.cache_gen);
 }
diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 446d0d4e1bb2..edf752c75e7f 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -3892,13 +3892,58 @@ static int selinux_revalidate_file_permission(struct file *file, int mask)
 {
 	const struct cred *cred = current_cred();
 	struct inode *inode = file_inode(file);
+	struct file_security_struct *fsec = selinux_file(file);
+	struct inode_security_struct *isec = inode_security(inode);
+	struct av_decision avd;
+	u32 av;
+	u32 pseqno;
+	int rc;
 
 	/* file_mask_to_av won't add FILE__WRITE if MAY_APPEND is set */
 	if ((file->f_flags & O_APPEND) && (mask & MAY_WRITE))
 		mask |= MAY_APPEND;
 
-	return file_has_perm(cred, file,
-			     file_mask_to_av(inode->i_mode, mask));
+	av = file_mask_to_av(inode->i_mode, mask);
+
+	/*
+	 * Only the task and inode label recorded at open time can use
+	 * the selinux_file_permission() fast path, so only refresh
+	 * pseqno for that pair.  Directory access vectors use
+	 * different bits, so leave directories on the slow path.
+	 */
+	if (S_ISDIR(inode->i_mode) || cred_sid(cred) != fsec->sid ||
+	    isec->sid != fsec->isid)
+		return file_has_perm(cred, file, av);
+
+	/*
+	 * Sample the generation before the checks and only record it
+	 * if it is unchanged afterwards.  A policy load or a
+	 * permissive->enforcing transition during the checks bumps
+	 * the generation, so the recorded value then cannot match
+	 * and the next access revalidates.  A bump after the second
+	 * sample likewise leaves pseqno holding the old generation.
+	 */
+	pseqno = avc_policy_seqno();
+	rc = file_has_perm(cred, file, av);
+	if (rc)
+		return rc;
+
+	/*
+	 * Refreshing pseqno re-enables the fast path for every
+	 * access, so it requires every access the file was opened
+	 * for to pass as well, not just @mask: refreshing after a
+	 * read-only recheck of a read/write file would let a later
+	 * write skip revalidation entirely.  This extra check is
+	 * noaudit and does not affect the result above, so a read
+	 * still succeeds when only write is now denied; the file
+	 * simply stays on the slow path.
+	 */
+	if (!avc_has_perm_noaudit(cred_sid(cred), isec->sid, isec->sclass,
+				  av | open_file_to_av(file), 0, &avd) &&
+	    avc_policy_seqno() == pseqno)
+		WRITE_ONCE(fsec->pseqno, pseqno);
+
+	return 0;
 }
 
 static int selinux_file_permission(struct file *file, int mask)
@@ -3914,7 +3959,7 @@ static int selinux_file_permission(struct file *file, int mask)
 
 	isec = inode_security(inode);
 	if (sid == fsec->sid && fsec->isid == isec->sid &&
-	    fsec->pseqno == avc_policy_seqno())
+	    READ_ONCE(fsec->pseqno) == avc_policy_seqno())
 		/* No change since file_open check. */
 		return 0;
 
-- 
2.53.0.windows.2

