Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798345246;
	b=woD6gtlgQIDB7pq9ddoD93JEg/3SeBymWoUTnMogJUyAOtEMB5jfrgu9STpyVXkj6Rmw
	 HMA0+lcfVAdPXThV/GGzE5pnwI84A+TGeakjBdIhMXsX4Ku2ui5FCjGOWrIyWtlq5nnDf
	 qTLdTXa3hudQtQmMdl4s01H8xuiM0JgNeHPDguUqOogBlMfjMtZ4PPzLU4IC7tSQHX/cQ
	 nrmxcRVrk6btiUZD1k/Z2x4deA0ZgL6zwOcFmhR/MjnAvRhTR8CgRcYaAd5jpgdpBVV6g
	 OSi9GKxyylYoAONgQURvXv1tf6W3arhruUqkSxIXb40XjPBtXZ6XUR5or4ACVcMdZmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798345246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EqpjQJL8I8uMPMz5lXQLI30kDDbxzL7zD3Toqm01tQc=;
	b=mTQLyVx65Kh45v0+e4tb53E6X9xglfIlY9xIvRnIFtbzOtiyZT1Ah3EpE8q11i86ekCt
	 JC8kyy1H2bM7BcVzjf35QUlfSrmkjLbcXZ6krmUmhmk1zcjqhvVvm7Wza31Nyq/at2vrX
	 fh5jvRyqT0qJQNTUv4v3gTiPxZdE4E04FLG/qVe16QJzNkhSiswYAhK5lcoTaCuR3itzB
	 eBqmiw5kfoHWI7NlUTP8dq5GmZCqrvVCk8iHnubZPaAanYrRdIgF0Q0h5JzkND1o6pFCq
	 TbUlHqexjexubIgbvKmooAwkqjlIzYBvxCWHtCyFVVsjhSFUqfwPq+DXQgg0KLv3V0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDXPN2E4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6114C606A31A
	for <selinux@vger.kernel.org>; Sun, 27 Dec 2026 04:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6114C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oDXPN2E4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so4360103eec.0
        for <selinux@vger.kernel.org>; Sat, 26 Dec 2026 20:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798345245; x=1798950045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EqpjQJL8I8uMPMz5lXQLI30kDDbxzL7zD3Toqm01tQc=;
        b=oDXPN2E44DsClvKfnVou+uZDcyZQMmW1wXWOLYBOdvsJmiDVqbplIJFIyiqsDt3QKO
         44MpNDgMxpvbLmBVErfi0EA05GdOvwAluPxyECrzsNNNdF8GLW+fntr2UQpoDhms+HC4
         iaf8ZgRv0GIrdQnbCb2mVfBJxSftpHtwRuroBn7pVDMrbafiFu8KO02iK0gHhEYLBXhc
         ckMyMACgMzbjqLFcSrGlbvQLQeQ4V2QfU/NSkKlWpqCrd3ScbygOx6KKqVyesCIqZZCN
         6wJHK24yK+YddAh/veGT1m5kbKWdcOGvdlX/AbeQCntfluNal8vJvcsCXsH4vyHLbiex
         aEKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798345245; x=1798950045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EqpjQJL8I8uMPMz5lXQLI30kDDbxzL7zD3Toqm01tQc=;
        b=F5yXezOMfx09NaZExFfqZge5R8g6xLPkho/Rg13q8ep8M7m3p3RHIoY8j6z228SbmQ
         j2lmRGz/EYwVgUI2BzOZPHCFCZFq2aAWMtRT6eBfzbBagDvjZY6pD09OgaIbvhcUB00h
         OQBR0KuML+YmJZ7SpUniLwdfSnDqQX3nBtyAOvjP9TCOlRBnynJz8xp3LpLa2YOYDFxe
         MvOfJpPi606rcI0SdBUoK+AhmiqOQrIafR8lKRc7CzFrzRVj2poPtb18YdKUM2R5oSqV
         k7bIujafPRUYR8VtV9n1t9ytps88YxFra7JAGu38JWu9tTJB7YjSoI5Rbg3XB9om0bVj
         /nTw==
X-Gm-Message-State: AB4q+uFg6GBtjkbjS/kotDygeDv+DZ3RKiYtlaR0OhOWjxbMG2APxeom
	VT4Zw1fqkcTDtadMa+BymOivJk/bJCJbfsxVnIHhfJcAItexc52cSY6BKqqyxhSin4w=
X-Gm-Gg: AZFdTZe1K8vfVEozEK1/A14uNu0qUYaqzcT+jd0SHt4zT+62bxRB29ze3yG7sXPmto4
	xwwv6RfPz7z2bZ6HHMqYarYMzqGq8Go1VCgULFdK8U8Lg7ejGb+dk8tDWrzgFZLXA+wi9gEqgGK
	sht1jnH/YNJ3Nm2stAtyLs37u1hA6dowOK2MsW60StKREfZ93UxHSF+b2WYKXzrYESG5OwyRnen
	hZrrxVBXRuoT4Ugaoc/jnJOdbglxAdJjgKleIyAld6d0G9wV+bo1QViT7o+AIE927Vq7okNO08R
	QjSPfwsA9QTPRSf0BhHEOHogTRPoY3ECA7uc0clakfveO7uqBfKewJVGOPUiTh+aVCNU8uhdPCo
	CbrynOZ/mfBeJo7QSJMFn3WWw1qkilfWmMt+7eyCTn8AOnLxCu0Wa2b45m38KZ3tae1oAZ8ulCc
	JQ4B52W0c+JvKY95LFdyQgSUw9qz6eZmIc/YQ8rKWdWggIUnmEXH9Ghk9/YuMJOupYkx4KEJPh3
	0Uk9Aw8rUM5vahaT4SZDodRj3/zYRsRfCDltWwG3O+aE8UCBI9g3b67ZmqokbCCUkwJ/cGlLlNE
	t1pLe2o7tY4HcSC8bD5lYBZ+/qi71cHlg7ex1ZSNWu1+43gFfNh62XlFkl8w/A==
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr24232825eec.0.1798345245251;
        Sat, 26 Dec 2026 20:20:45 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm27407418eec.22.2026.12.26.20.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:20:44 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH v3] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Sun, 27 Dec 2026 11:20:31 +0700
Message-ID: <20261227042032.1055-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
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

Bump a separate enforcing_bumps generation on the
permissive->enforcing transition (avc_ss_reset(0) from
sel_write_enforce()) and fold it into avc_policy_seqno(), which is
only used for equality checks by the file pseqno and task AVD cache.
The increment runs under notif_lock in avc_latest_notif_update() so
concurrent writes to /sys/fs/selinux/enforce cannot lose or roll it
back.  The AVC itself keeps using the raw latest_notif, so decision
seqnos are unaffected.

Fixes: 788e7dd4c22e ("SELinux: Improve read/write performance")
Signed-off-by: gofur triad <gofursp@gmail.com>
---
 security/selinux/avc.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 9064f688f..852fdcdd6 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -75,6 +75,7 @@ struct avc_cache {
 	atomic_t		lru_hint;	/* LRU hint for reclaim scan */
 	atomic_t		active_nodes;
 	u32			latest_notif;	/* latest revocation notification */
+	u32			enforcing_bumps; /* permissive->enforcing transitions */
 };
 
 struct avc_callback_node {
@@ -580,9 +581,21 @@ static int avc_latest_notif_update(u32 seqno, int is_insert)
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
+		WRITE_ONCE(selinux_avc.avc_cache.enforcing_bumps,
+			   selinux_avc.avc_cache.enforcing_bumps + 1);
+	} else if (seqno > selinux_avc.avc_cache.latest_notif) {
+		WRITE_ONCE(selinux_avc.avc_cache.latest_notif, seqno);
 	}
 	spin_unlock_irqrestore(&notif_lock, flag);
 
@@ -1231,6 +1244,14 @@ int avc_has_perm(u32 ssid, u32 tsid, u16 tclass,
 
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

