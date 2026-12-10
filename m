Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920793;
	b=sJ3X1Aj9kFermrII8jr3R1VqQMlOXSlfbOvMPoz4I6wJfNEM5O/KcswLFGK4vqvNcQIe
	 jZeDIhgorge4mMjwLr1VnySBxMOWeg+l+M7TbaagdWFCH1Q+V2/CfNdmuj+egeBBwE4wk
	 H0Ufee+j3Wnp9VxiXeZxiLaqp24DajAw2nz+oYVjgACsiv4emWQvqsnnpJKyKvpg0yjf2
	 YhcoNGhtoDYYk5uSuAe30pSfwN5QUI/1AfAnRuh8syAq+7kqnymYCu0MaTWQGFsgDBAK6
	 U6Torb3ULD/9bWG0NNa4B5ruVEb0PQZp1vChZmxXylxrT0hegTus+GwTzULCFYfVYDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UFDwRQpDKlKzgVk8j22Wj+X4wySq9We8/NXxjpLbdd4=;
	b=Vt5w+7MXcFbHUmeNVYmNSPFczr61v6tJse1ZJ+8Ihk8Zhsf03rvLbJ4zmSLKczI6QHpP
	 Tpbr1HziyynDR4plcWADi7HmTc4PzLYQTJmUipdRBeR6fYp0K7usz0oOjTXK5MLd2wVFt
	 eXy3J7etDTTxufJ1VpzR2Nb+bnwv79IoZc3NBiDx56RM6yR+16HMZpKaoHC0U47Akdgam
	 lmzWmyE1kVpYq31butIJ2Q8rJJSUnnm9SzRaQwX1KxjbIUttNubNPX4yDGeJRb5S3uQB0
	 hppVg9pQsEkcN+6TEjW230PdZ5slC4xCKWjuU09eqqVce/Ie8FO/bgwb6V7nsuYpDWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQISUKYX;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AF8606A681
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50AF8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQISUKYX
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92123971d1bso20841316d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920792; x=1797525592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UFDwRQpDKlKzgVk8j22Wj+X4wySq9We8/NXxjpLbdd4=;
        b=nQISUKYXOPq0CqkoOEC4lFM7GKi3nNlvoYTk/l0cc1oF0Cl/lZFdGS+cIn5GuGkOGf
         Jwo04K5WEsWTlHnzJpzERlQBom0RspOitwSqAOtmkGQ8fsCTPmO8OEo2lqFUBPQNk8Nd
         DDi+glt5z5VtSbTsAdFeUl+XuFD5kbtUq5j0YnIzL3Uoz5+yegAMpXWtVyDHmVvr3Ck1
         QdjK8+CX1kpyfIgzWa5C6YnCu389T0ivY8Ul3+w3SQtuJ1SU/2+IUUUZvmlsXNtSk+gw
         Du+668VLta4XGV0VuaroQjy0TPIdBUvrDDhqGGD5KHU2ixgcT3I/hmpL6VG+ub2jkJcX
         xc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920792; x=1797525592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UFDwRQpDKlKzgVk8j22Wj+X4wySq9We8/NXxjpLbdd4=;
        b=MsfUXGHArE1p8WHa775qVPQ4Ke/t/levazSQH9NVCbOiJXjL451xj+IwUC9hA+tabh
         K0Jr6yDeyj+PWkRbTDYuYjIYTzutq57s9R2jN2Bcv03VLaLMBjjO7mBCpR6cYjEgX91s
         6d+fZbE5XyBOxJsc6nWPLhsvbhL1i/K4jOGmlD28rO1Is2uPANNAF8g7AszMxrlcQImx
         aiWMoWysWLJ17egGGVVn7KCinOJiT2/pvTDEusnX8W7vpLuL9+N8G2rAcN6Jidb8ECAy
         Aoxk9Zy7QYvZqCTEHjx7VcFrbhgQtbmVL+bnrQi6r2RchqnSRxn2n3QKSwiK7OjDberU
         InQw==
X-Gm-Message-State: AB4q+uHCeVt/U+E3ecncqcWE68JyNeJuiRS9x1U91AbhVoNorigpDxzX
	JXahgOalLUgAsQl3ujG4WEEz/jIE5SrZq+e9MwPkzR+iDsacW6WsRKdXkqhdyc2P
X-Gm-Gg: AZFdTZc6yBgKaY1rpv/yzjLvPQnpM/0vm2T8mhUz7EhN1XUhsJpGB2Zj9HMnDhJRGyp
	DAXZPNSeHzgAjSk6LNiR7zZWK2jagQZ7OUeWs0wWICNQCkiPRBP0aPF/s+r+/JjE0odfgGkFRR4
	iKCd1ANtdzuaiyEubiDIilL3KFT/qIP9bPrWI1hdeR1TrWWVn5UrR+6ZyEq8vkvbwjTMyxKimJy
	cHgKz9hz8mn1QX8Pubi8SRlm/MHFDeRP0lcuco3b6rXufqmkNgcRrpxrkvizGNaUxoNPTNTATGv
	OZQTAJf2kI0DpKCldqrX0kLk9HmFh9ZV8c57o1EqxR0tcn7pY5Yjnp1lbwz7YITocULvG+tS9/m
	/lQN+VAJU6TV95uhPcpFtsVCoZGr3pTShbyRIXUggDa68rOONCUjitwRG2W/OOJhUewCss61ij0
	fNJngI1BxZHIpyAw7qHVATZePFcwQ0816x/v4IiHtklJ+rS1W1cMZOPWsb3SfPG/1OFvjxr8aJo
	r9yh0UNjBA7NKcebLMAoRMnb39cuFENyrpBfkFntTS8jcRGoIIvSZKaS9tNUtuey+FrOsd77Zz4
	juUjr8NNEnjd2MehxRlLcp625cWqISZweMpnpBE68YhVbFhFiF69Ece5mDkxbjr900Qx7l8AC8E
	tgQa8ROp8jjHcUxdd06nMLKsSmnvRXIofWpcUlbDPZQj6w6exxMXcgd0LYrNAxWMWJ25jSPmIeZ
	J1/VkW/S4GYPcD9VNcmioH7Gv5fePvWawpO+8BC9AFo03sUw==
X-Received: by 2002:a05:6214:2dc2:b0:921:20c5:e3f9 with SMTP id 6a1803df08f44-923c36a5064mr98605986d6.15.1796920787279;
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 21/35] libselinux: give a forked process its own netlink socket in selinux_status fallback mode and resync its enforcing mode and caches
Date: Thu, 10 Dec 2026 11:39:05 -0500
Message-ID: <20261210163920.26034-21-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-POTQQK1I
---
 libselinux/man/man3/selinux_status_open.3 | 10 ++++
 libselinux/src/sestatus.c                 | 58 +++++++++++++++++++++--
 2 files changed, 65 insertions(+), 3 deletions(-)

diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index 558d1b158639..11e31c63af9b 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -51,6 +51,16 @@ In this case, this function tries to open a netlink socket using
 and overwrite corresponding callbacks (setenforce and policyload).
 Thus, we need to pay attention to the interaction with these interfaces,
 when fallback mode is enabled.
+A netlink socket delivers each event to only one of the processes that
+share it, so a child process created by
+.BR fork (2)
+replaces the inherited socket with its own one when it first calls
+.BR selinux_status_updated (),
+.BR selinux_status_getenforce ()
+or
+.BR selinux_status_policyload ()
+in fallback mode. As it may have missed events, that call reads the enforcing
+mode from the kernel and is handled as if the policy had been reloaded.
 .sp
 .BR selinux_status_close ()
 unmap the kernel status page and close its file descriptor, or close the
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 6a320cb65dc1..a1d058f3208f 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -45,6 +45,9 @@ static int fallback_enforcing;
 static int fallback_policyload;
 
 static void *fallback_netlink_thread = NULL;
+/* the process that opened the netlink socket of the fallback mode */
+static pid_t fallback_pid;
+static int fallback_resyncs;
 
 int avc_status_is_open(void)
 {
@@ -84,6 +87,54 @@ static inline uint32_t read_sequence(struct selinux_status_t *status)
 	return seqno;
 }
 
+/*
+ * fallback_check_nb
+ *
+ * It processes the pending event messages of the fallback mode.
+ * A netlink socket inherited across fork(2) has one receive queue for all
+ * the processes that hold it, so each event is only seen by the process
+ * that reads it first. A process that did not open the socket itself
+ * therefore replaces it with its own one. Since events may already have
+ * been consumed by another process, it also reads the enforcing mode from
+ * the kernel again and flushes the caches as a policy reload would.
+ * The caller must hold `status_lock'.
+ */
+static int fallback_check_nb(void)
+{
+	pid_t pid = getpid();
+	int enforcing;
+
+	if (fallback_pid != pid) {
+		avc_netlink_close();
+		if (avc_netlink_open(0) < 0)
+			return -1;
+
+		/* read it after the bind, a later change is in our queue */
+		enforcing = security_getenforce();
+		if (enforcing < 0)
+			return -1;
+		if (enforcing != fallback_enforcing) {
+			fallback_enforcing = enforcing;
+			if (avc_process_setenforce(enforcing) < 0)
+				return -1;
+		}
+
+		if (avc_ss_reset(0) < 0)
+			return -1;
+		selinux_flush_class_cache();
+
+		/*
+		 * The number of policy reloads is unknown here, so report
+		 * one that neither a reload nor an ancestor has reported.
+		 */
+		fallback_policyload = INT_MAX - fallback_resyncs++;
+		fallback_sequence += 2;
+		fallback_pid = pid;
+	}
+
+	return avc_netlink_check_nb();
+}
+
 /*
  * selinux_status_updated
  *
@@ -120,7 +171,7 @@ int selinux_status_updated(void)
 	__pthread_mutex_lock(&status_lock);
 
 	if (selinux_status == MAP_FAILED) {
-		if (avc_netlink_check_nb() < 0) {
+		if (fallback_check_nb() < 0) {
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
@@ -188,7 +239,7 @@ int selinux_status_getenforce(void)
 		int rc;
 
 		__pthread_mutex_lock(&status_lock);
-		rc = (avc_netlink_check_nb() < 0) ? -1 : fallback_enforcing;
+		rc = (fallback_check_nb() < 0) ? -1 : fallback_enforcing;
 		__pthread_mutex_unlock(&status_lock);
 		return rc;
 	}
@@ -227,7 +278,7 @@ int selinux_status_policyload(void)
 		int rc;
 
 		__pthread_mutex_lock(&status_lock);
-		rc = (avc_netlink_check_nb() < 0) ? -1 : fallback_policyload;
+		rc = (fallback_check_nb() < 0) ? -1 : fallback_policyload;
 		__pthread_mutex_unlock(&status_lock);
 		return rc;
 	}
@@ -373,6 +424,7 @@ error:
 
 		/* mark as fallback mode */
 		selinux_status = MAP_FAILED;
+		fallback_pid = getpid();
 		last_seqno = 0; /* fallback_sequence starts at 0 below */
 
 		if (avc_using_threads) {
-- 
2.56.1

