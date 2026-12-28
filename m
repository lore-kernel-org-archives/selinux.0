Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473217;
	b=CMw/K1eYkXsREqAjKondJRxJJIs/M/mqoDC1Fj3WRaFPsHooX2k24XeCEqzGqynvs7+Z
	 sKdO0GcE3yh/1J1Fc8r35QkcTwm7j26mVH2g7TEUcksL2rb12W7I2RoszF5A20jxNserd
	 m5DZdJR8O62XjAu1i4pTZdhlfEDESsOT9zYXGqFfcquwAiDN6xnOw6Gb0k+HJb+J0UXH/
	 7V46a9HXICviSTnbyrU9GaU2iOztcPG2A9pUtaoaZBVPsj+lAVL/ONIxhAT8FoFJ1AgyP
	 LHOR+HUAoTu4KXiyKli53/V7YifEcti43lr5BiPyjryMubVUaM72bE7f34ZDLzX9mcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9G2rQ0vQZovtCwDYe8J+gupRYTy+wY2d6I/2EsxBQEs=;
	b=R3mlNDHeHJqgyjB/f7UEQ81BTfjER1ZWffVOH4TLrlFGaFaEd6Yk7mpF5Gd5WljkHfYc
	 +6jIyN4c0+PdBW5BKVZstX+Yn8My99XkVamKMD7XGp7dXZteZpAorEdNdvM4lZSd+ACzy
	 uRc/wLnyoIQApjOe8f2ezwxPG+yP14dLLvSOldvo21NfjJ318CnknORnOQGmVeUVsqFfA
	 diMp34XtHiX09DOM+WKpIexgP+KwcSUI6eCBQsTlw6FQoa+XH9HohEy7YMA5nwYoe1Rah
	 TogUhghhkSwTIiQHD0Fl2I3xTk8Jsvw9qgveWgzybIeuHQTy5yRh6e86S1vXYDjtAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYXlpbfS;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CF6606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 15:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYXlpbfS
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso10173704eec.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 07:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473216; x=1799078016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9G2rQ0vQZovtCwDYe8J+gupRYTy+wY2d6I/2EsxBQEs=;
        b=iYXlpbfSTKLQ59X7zCSd/EsZHQ5sVtar8kK/K7ZkI8MqluPEiOU9jz3r7qo9tKsJOo
         S1JR1wOg4mAb+oVSznujHbC6YD51693jQpGFFUFVmu17aXIDSexEz/F6wa5oidbNaTK/
         /zMLIu7c82Kqhee2kcppJG2o5taVqUYQ06vQEjpamKzM+2u++nO7V8RHYvummjj6veQm
         x2q3ocdvCKQVcAq57I++ElBKK+kpt7zB3Ft6GovmO4DDctlS7Za/IdqwuEaF4z/l62A/
         +fGF3W1VvPF/0sYpGQEp7AaEXkmfZ34N3ylKkNdln5gdvWjrYeMKQashmo+iJDnnHaDS
         oF/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473216; x=1799078016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9G2rQ0vQZovtCwDYe8J+gupRYTy+wY2d6I/2EsxBQEs=;
        b=rxUgWrtfDwM/5G+DMGY7MZhVVaf3p+a4JCd2KcoKe9iuSrFTGVZDAUk3YHicYY/xJv
         XVr/+sqolB7PHBjD0bmvnV1E9v25PRFPYtQ+hwcsEUOdwEwhVFw4Fu5dbAzE/+Xlzcx+
         VKDmyH98h6i32WFnPYeijXwlfJz3sbhu9VRev5/lPXohOchRm+4pODgMyAehwInPugVK
         TzIcqEXYYRAmjSodKXnb/HK8Xk9Q/vzA8+D+Gkb3Byx5iddI9yGjYVInOscFV1aLsey7
         keEoyAD5nkglbtoyNUXgOZAda1KKYqL6JFWNqZ+LNEGOCO4J6TELY9z+kCdui/I+TXbm
         PEmg==
X-Gm-Message-State: AB4q+uGVTsWhLD5iG+D2wxU0aLpBRbcbiviu4VcmOjUoYSHCBnd0eR6G
	KFnKKBbjf9df+fdMyXwCp8xGckVc7x/syMA9Wd1Ub72BU7DzYlf2pAGisp9UPrRFL5r+Bg==
X-Gm-Gg: AZFdTZcObtjGqrSeerUY7qYCG4FNZHZcxcp/0ZtC+y0likNU0P2d0ufkqEMDp9avY8n
	HETnHctjkiBkpdJdpsm9YXSBmNHZ5BVcCWkashOuDC6xDyMuZHAty/f6JAumVqwtYizs8prJ1S2
	rP7fJXfAuqmxUdN5KH2YORbSo6wlJxy1jSjP99K5Pd7tzRadBPjzBeMe+/ueKlGYbZ2DUVUH52p
	WSHMsJr3TDyk3R0pjHFIxFhorMA5JM/ErXGuVz9GNnEQt7SZ6irRyOgtJstilc02oXKR+7Nn+GT
	VucUgk8GBe4e/Nb+dP6aLjsTa+sU+/1u5SjaP92+zdLhdHfLT7SoSZfsQ79AEJEg70oVLzxRbfZ
	B2/Dg6ZgnlhUOV8JtaC+mB4A4bi7qwIskWhvIe1IjSeEDT84XriJe/DVk0CKG4lH/l+SHCiy8k2
	61bAh6ZMwgEHwUonmIEHqA4ZS8FAlwgpKn6yyDQuKFayp2PSHD1z4c6b00pT4eF8HHVLjYIiYll
	1R5u32I7Jak5UWWNS0NfzOgJQgZ00Qf+JuL/9VW2ZjgaCOmnY0a6ut+OF4Uk2IENvY73JQXnuq+
	QxRpYU3r4dRkXEfDKDmnTHmNyT54lNVn9sqB8FG+VrOdBl8/nsjpbAv76dfRnA==
X-Received: by 2002:a05:7301:3e1b:b0:38a:c571:98d5 with SMTP id 5a478bee46e88-38b27837de4mr28794015eec.23.1798473216200;
        Mon, 28 Dec 2026 07:53:36 -0800 (PST)
Received: from DESKTOP-2P7I3B9 ([125.166.116.70])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm53148453eec.25.2026.12.28.07.53.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:53:35 -0800 (PST)
From: gofur triad <gofursp@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	stephen.smalley.work@gmail.com,
	gofur triad <gofursp@gmail.com>
Subject: [PATCH v4] selinux: revalidate permissive-opened files after enabling enforcing mode
Date: Mon, 28 Dec 2026 22:53:25 +0700
Message-ID: <20261228155325.1782-1-gofursp@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261227042032.1055-1-gofursp@gmail.com>
References: <20261227042032.1055-1-gofursp@gmail.com>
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
READ_ONCE() means readers always see a consistent generation; the
previous version summed two separately-read counters, which could
yield a value matching state recorded before the transition.
Concurrent writes to /sys/fs/selinux/enforce cannot lose or roll
back the increment because it runs under notif_lock.  The AVC
itself keeps using the raw latest_notif, so decision seqnos are
unaffected.

Changes in v4 (addressing the sashiko-bot review of v3):
- Replace the latest_notif + enforcing_bumps sum in
  avc_policy_seqno() with a single cache_gen counter bumped on
  both policy loads and permissive->enforcing transitions, so
  the paired-read TOCTOU is gone.

Fixes: 788e7dd4c22e ("SELinux: Improve read/write performance")
Assisted-by: Muse:Muse Spark
Signed-off-by: gofur triad <gofursp@gmail.com>
---
 security/selinux/avc.c | 33 ++++++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 9064f688f..648fe40fb 100644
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
-- 
2.53.0.windows.2

