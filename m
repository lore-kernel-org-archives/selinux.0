Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260844;
	b=fg5QHxPZaq70y/1v5P2ELHIawa3IAobOJKhf+vLtKszA039q/JsfMkMwQmCAoL3vXD+F
	 OjCpByS6LxrTCKEmW03qOVafJqi+eaTJ9f7ou3v+0Ci+Mj5H0JuUYD1My+lf/bhh5a1z8
	 vj7GMwrNUXcd4ecied4yBz0Vys5CjuBOX0uS6UZ72ETmf7FbHixa2eDJEiIFWtHRibHY+
	 YEbSKwHHS1mAGKrlqJ7dvE6wCYLxCqc9J+644rrXFzLBLfahGHYOUBET+I8yd37mySPvJ
	 ZgdApdZ4F198PTlFdSMr55iiNDBOgQ5hwlr4jM42Z8i1oenQQAw3trjUPWOxQNJbElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jJxg4mUcbZIxoNpYKFqqA4n06UYqJgCSNQB0y3J+pY=;
	b=QQrbVufoRwHWKZ5XUPkyEmb+vPfXP37TQvviJ8APEMYPlCpRwvq59CnERcRtDF02Ww+o
	 7o2NWBHPBvhYo6RoqGdn8ViOe6vg+RTWfR89U42j91cRzSbxfTmYVf4/QKTd7SJ/bEITJ
	 +KcPM1jR62ZSNnCN8T823F0FrvOV2FeibOvjmMKTIoYsG4XbRa8oHC35MKddAY8L0WTKh
	 Zw96cwwTqTHVNX6ex8XxGijG3ibAIa+XBDIlKaKn2YlSbcLZ3TnzQgHK8NZE3Ujlj2c8M
	 Nq8Kpl6LOxKrsUvrxcH1kZDc5yeNhHlzSdrqKiXEImqoWXrHDYETfQ1T0DRGx8quAww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="B/gGUg0w";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14C8606A31A
	for <selinux@vger.kernel.org>; Sat, 26 Dec 2026 04:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B14C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/gGUg0w
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f717c964faso32833035ad.2
        for <selinux@vger.kernel.org>; Fri, 25 Dec 2026 20:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260843; x=1798865643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jJxg4mUcbZIxoNpYKFqqA4n06UYqJgCSNQB0y3J+pY=;
        b=B/gGUg0wnoiTZ5Tjw26hpQC5fi5tyC1uzyOaVAnmonrk7KWFrHie0x5DWQQ2a8Ubls
         nSdvtSFzsndM2F566jmC1cuAeBiSvjFwBvkEy0t2yqjT0qGCseqNP4D2DCYQx2DQesfJ
         bEK4yXd3KQh4KFmVPznrxB+P+ssPaQ7sN3DSS/6LAW83wGQFlpQ+YzAoM5zm0tLE3Un7
         Yh1Ybw2ZXaC5RCBwUSV1xx4R3p34JqZNiBUCQUFJGvaWHFAwO7II5zR7ZypOUu+w0CQY
         mQZjI7y8Q2oOCAveFb58yAiY3cwc56yjZEtVNtMQBrsBwb9lmn2s5f/PJuXOCBAhj9DE
         QSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260843; x=1798865643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jJxg4mUcbZIxoNpYKFqqA4n06UYqJgCSNQB0y3J+pY=;
        b=A+ifl6nRYVkFssasdccGsh5F2JFXXk/GNjUvkMXhK8FlvLAHtq6l4ny4POi6KidiFP
         PpT22rSVUitvMtmXzpvXZdHFJ0pW7hvgONojdRp5FLzu4D2Tc60AhX/eyyRrvTDpcoCY
         Bs9U6u4vL+bTUI4EuKKFxEgBGZuEV7VbbrzZe10QhkLgIN+JYEOOZNQzG7ltkg+phvYZ
         ng12524Q3x6ocnBc/y0OWvmNusNI0RQwGBzGb+ni7eM/DfcuCqS0xotfeSrg+os8tud4
         DVABjRVYeG+ab25uvD0CvAeIys2egd7VUBlZomMCey2y2OLNPzw8fLRDjyna52unotO7
         2veA==
X-Gm-Message-State: AB4q+uHvP5fumJU/SA3svmxQ23+GrqQK8sxk+P32dZnHyLPtbIx5bGRv
	g+OEUhhFgcxy2E2jtPX0Oi2ySvV2eTLFyFYNszRBkbFcgaC4Az9oVT5Aewuy7jaDOVE=
X-Gm-Gg: AZFdTZfMbz0oYYwtE18HH3O0OyA4O6uCTYhDtMGXhz2dwQKql8DgBgPK1E8mP++rSRR
	sDlzBLYp65LcXDS/dxfG3I2ZqlDqHUHup6s2R/aRxdHkrtSmCc/svkAM9L7cEGDdgly1JNXwdfy
	KaqFqA/Pcc9vwGAXdotbATd0RD8ZhA25TC1pYegd0THehYMIZWi2GmGAzhu00z5A3B28dG+tyjK
	4mti4x/zx/4n1u6mREIm3HTRDknUo7PN0HXdsGBndNjmv36owjOh73xVFCfqy4S1WXiY1H6tmX4
	4Zy1xMQ7lcPdrPi2nLRBYViy38PTs204A4rjTj9IiUjwbGMSCYsegFqx628BdLuu37c/CUsNBI6
	2zbayY9NA110uMPSTtwLZnikQricX+lkTAy2ccIhPU/vH0JPG3nxPMSPiAqgc2+B5k/Z8Ck7Px2
	HUU2ypP+4B/aCQrbgrvCHCmE59fNW/jvXS/nTBargkIn4jM/f8WpUmTKRf33ehKOSix5QMyaHQn
	P0yNrYlqKhIL9C9d/W9CX6CIRIcTM3SPr5GLxlUtYfmPnlBQS8yIFEzKanCb8cwuqCQ0bCBeutS
	4AR4OBDWv4xdcu+BrTuIm4tblTarI1vbbTPM7ekBL2y46DWwJKVAZZ1jNkIcDYmF
X-Received: by 2002:a17:90b:4d83:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3bbbb7b44c3mr10340060a91.37.1798260842844;
        Fri, 25 Dec 2026 20:54:02 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm8174288a91.15.2026.12.25.20.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:54:02 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	sds@tycho.nsa.gov,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH v2] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Sat, 26 Dec 2026 11:53:53 +0700
Message-ID: <20261226045353.28380-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261225103118.27624-1-gofursp@gmail.com>
References: <20261225103118.27624-1-gofursp@gmail.com>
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

selinux_file_permission() skips revalidation when the task SID, inode SID
and policy seqno match the values recorded at open time. Toggling
permissive to enforcing does not change the policy seqno: selinuxfs
calls avc_ss_reset(0), which flushes the AVC but leaves latest_notif
unchanged. A file opened in permissive mode despite a policy denial
therefore keeps passing read/write checks on the fast path after
setenforce 1, until the descriptor is closed or the policy is reloaded.
This is the file-descriptor counterpart of the AVC grant caching fixed
for CVE-2026-146283. The task AVD cache has the same shape: its
permissive+neveraudit shortcut in selinux_inode_permission() is keyed
on the same seqno and likewise survives the transition.

Instead of recording the mode per file (v1), make the value returned by
avc_policy_seqno() an opaque cache generation: latest_notif plus a
counter of permissive->enforcing transitions, bumped in avc_ss_reset()
when seqno is 0 (the sel_write_enforce() path; policy loads pass a
non-zero seqno). Both equality consumers - file pseqno and the task AVD
cache - are invalidated by either a policy load or an enforcing
transition, with no per-file state and no sampling race at alloc/open
time. The bump happens after the AVC flush, so a file opened between
enforcing_set() and the flush records the old generation and
mismatches once the bump lands; a file opened after the bump was
checked against the flushed AVC in enforcing mode. The AVC itself
keeps using the raw latest_notif, so decision seqnos and avc_insert()
are unaffected. Files opened before the transition take the slow path
until closed, the same behaviour as after a policy reload.

Fixes: 788e7dd4c22e ("SELinux: Improve read/write performance")

This patch was developed with the assistance of an AI coding assistant;
I reviewed the change and take responsibility for it.

Signed-off-by: Gofur Triad <gofursp@gmail.com>
---
Changes in v2 (addressing the sashiko-bot review of v1):
- Drop the per-file permissive flag sampled in
  selinux_file_alloc_security(): no alloc/open sampling race, no
  file_security_struct growth.
- Invalidate via the avc_policy_seqno() generation instead, which also
  covers the task AVD cache permissive+neveraudit shortcut.
- Bump after the AVC flush so opens racing enforcing_set() record the
  old generation and are revalidated.
- Add the Fixes: trailer.
 security/selinux/avc.c | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 9064f688f..4cf131bcd 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -75,6 +75,7 @@ struct avc_cache {
 	atomic_t		lru_hint;	/* LRU hint for reclaim scan */
 	atomic_t		active_nodes;
 	u32			latest_notif;	/* latest revocation notification */
+	u32			enforcing_bumps; /* permissive->enforcing transitions */
 };
 
 struct avc_callback_node {
@@ -986,6 +987,19 @@ int avc_ss_reset(u32 seqno)
 	}
 
 	avc_latest_notif_update(seqno, 0);
+	if (!seqno)
+		/*
+		 * seqno 0 is the permissive->enforcing transition from
+		 * sel_write_enforce(), not a policy load.  Bump the
+		 * cache generation so that state recorded before the
+		 * transition (file pseqno, task AVD cache) no longer
+		 * matches avc_policy_seqno() and is revalidated under
+		 * enforcing mode.  Done after the flush: a file opened
+		 * between enforcing_set() and here records the old
+		 * generation and mismatches once this lands.
+		 */
+		WRITE_ONCE(selinux_avc.avc_cache.enforcing_bumps,
+			   READ_ONCE(selinux_avc.avc_cache.enforcing_bumps) + 1);
 	return rc;
 }
 
@@ -1231,6 +1245,14 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
 
 u32 avc_policy_seqno(void)
 {
-	/* Writers hold notif_lock; readers only sample the sequence number. */
-	return READ_ONCE(selinux_avc.avc_cache.latest_notif);
+	/*
+	 * Opaque cache generation for equality checks only (file
+	 * pseqno, task AVD cache): policy loads raise latest_notif
+	 * and permissive->enforcing transitions raise
+	 * enforcing_bumps, so either event invalidates state
+	 * recorded before it.  The AVC itself keeps using the raw
+	 * latest_notif, so decision seqnos are unaffected.
+	 */
+	return READ_ONCE(selinux_avc.avc_cache.latest_notif) +
+	       READ_ONCE(selinux_avc.avc_cache.enforcing_bumps);
 }
-- 
2.53.0.windows.2

