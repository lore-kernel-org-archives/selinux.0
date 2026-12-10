Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933429;
	b=z1rL8U8Pk7Ue/r11vRZjrdOVBLm5/i+KHbTgMqPiTpfHL5T44HifVCl03WXh6uUjTnaf
	 8TOvkEaN0dQFSjjjoPSXQ9aJ++aiv0dpqiep3YZzmwOPhVxDcBkqcpr2NYikn927sJQEQ
	 eyltdz5WyWDM4gjRyK3lKIw/ifkvuVV2R3ChiDd5oI14SpmbA9spfYwxs8X9fn/B7zN/f
	 7goOnKdXlDGOs5aUCAdTQrhUfg1NFrFqTLPd9nlZxs5wBZwvcd2uuXLDwHi0tT8p8414P
	 ZkOlvXgB121F+cwHXO85Mmbf5yS2Cvi0KbrAsB5S09ULRoGx3b167b3gM9aoJPN9fEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QouQUqWiGDkWlOKTQNXS6fDFioTzUh4FE/FDUXcCR60=;
	b=thPdjz3bmcA85BIGGNZlGXaFCA0gFVCvHz3lj0purZj824TRIV6Q6OxFLIKUE1U+FvbX
	 UxBZGSAIaTJBSlzrJ1LfuUcYtBgo4stuz8ygyACX8QpHNTjyKSbp19xzK3tHip/eLxGQt
	 WdiyYvuqJfc31lOp2lSnHbLZeHkboH25xTJpzM7YjapGSeUCmsTyMmk/4JUatdAXDZ6Oe
	 QQI0NA+Wc8EOnmv37fSOXHVSfHj3XN+6ndVFFvsAL2RX7KsU5YbZLCWjRg7oeHnC7HYpr
	 1MrpAb+kCVmgchZ9flYl5vgw45/aaIYZqxioItqv16AgKFGztun6nGyLBl1tcq5uSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnJJsQ9A;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E348A606A331
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E348A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QnJJsQ9A
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso163746985a.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:10:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933428; x=1797538228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QouQUqWiGDkWlOKTQNXS6fDFioTzUh4FE/FDUXcCR60=;
        b=QnJJsQ9A6pPYeW6useXiovryTNCF8VZosMWYKB51kHeEshb+ee0n4IYlnVaCVZGA2q
         2gZVFYENhtANpzoM+9axfWLGRlutXcnL1be1PuoI+ZMvdURj4qxv7D6TuSm6D422dZfo
         JsId69Prc3dDHLmrucskuNcleLcvmDi5rUxMTyo0mOUV6BvP4oyxIyIlj0uZAJiFy2bP
         jeb3okqX1bBYHr/u6ah/O8+og7fZn5l5yNbni8Gx2I33ZCXyw9MUE7eil/i2UfK4kxgO
         h2KofZ7hRICBWE2fvfCeL/l/wC1XyZRzS5lJ9lku4DJ/gG05vBScGcNQdZiX+/O59l64
         6EnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933428; x=1797538228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QouQUqWiGDkWlOKTQNXS6fDFioTzUh4FE/FDUXcCR60=;
        b=XbdEtb0dkdTQ6u8kYXbivixlYTRTkS08hia/Ree5o3WkyVFA6Pu5sI4n8RZgL7SMkG
         D6HCb5y6gjImzHY6/8BYTDX0eo3vCf4Rye81GNna1I26gjjXsVi/B+ZXsGFIUCN1JlpN
         vNSWG+EYowm9naIZHOmUjC7Sv0D1KfIuQz254caVkm0jEdFkGhckkR6ShuG7MoRF4Nxf
         Tcmv0Ak8N54UjZHcWH5qdwnCdc94mMqQFBgGhwBYWA6mFHfcNqTbhllut0+vvCfdL4sP
         n0FQwnFobSEPjZAH9RUkNguLZ4qLHeZJmRye9zqiNhCz8QC2DDK+FgnYYmL6XRdFBn2w
         igqA==
X-Gm-Message-State: APuU4Z/vWJ9pGgCxCyxxKAvTKZ+YZWA5HAFxr7Chi0W1gkkQR22C1/v1
	LktptLr7dhik1m/QlbiYNoefenPBqARyibHmh8jUKDEclH5Qbg4D5g9ItnqvbRhJ
X-Gm-Gg: AZFdTZdmHXxD/PBarbzVQOGA3whHZYFve01N5lbeMhyB6UW9vA1E2kwpOK1U+UvlxXd
	HonazKTSZyY/2lEzhllyWW6zNNBfLwKVaNcm3rYCwY/HdM3EA39bkGtpNKSbcFCgFcWSmdJdkLl
	yJJFiovZqeCcE53l++Sg/S4tJ0i4jBNH1r6D/6QDC/k7psiB+lnGmmlrSWacXZ4ROxeMhequul7
	oJCpIIGtUz0eBSKLxZVY/bIDppapPftpKlgG/w3pIwse2Arzlag8OIpInnD8rc2R0xK07GAGAJM
	VLQ8eXDPAKWAAnEYMVDcrIysrmg/o1IByXxDcDDcPDq8u1zlEu+/2cZPHNcZOml3xtf4jXlKsIM
	BZTfSY2tMusvNCKBvoF17MrzVbXDrm7b4hlB+TRq0KJNzHsXKfCafiW7CE/ExkNvTf+kh4qK+uL
	vcAWz0cS5Sfu3jMzXQC4aTEEUpNd5r611IiKZ62N3deQ3M6YoW1XEC5qq+anXgNNuiyKQPaQKsJ
	esZgtHFZ+YxyXB48K+2IilbVsKr3/8mjHfn9iRMxAgIPjKluJzDoLi9TsFTmb0JiO5UbD1aPK+d
	+GClg4VEiHhbmGNLKFCRtCilcSgnfLlB1ybd+hhyYrpt/Dz2VGeEar0Q+NhmTSYd5djbV4v8Igg
	1aPzg+1rRgsyXKP3iVjPGVAD0DZZcl8VvNKxN5LKiufNtbeAOT3kvK/wRPDxjRUIiDrTufCmWF6
	j7zqT0rCef195kbieHnYa0cxIftp1KxRyYYgwg08atngZBDA==
X-Received: by 2002:a05:620a:460d:b0:93e:6481:c8e0 with SMTP id af79cd13be357-94ae6ccf1c7mr18557585a.10.1796933427859;
        Thu, 10 Dec 2026 12:10:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c1919dsm43891185a.32.2026.12.10.12.10.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:10:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/5] libselinux: report status events since selinux_status_open()
Date: Thu, 10 Dec 2026 15:10:09 -0500
Message-ID: <20261210201013.28123-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201013.28123-1-stephen.smalley.work@gmail.com>
References: <20261210201013.28123-1-stephen.smalley.work@gmail.com>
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

Report status events since selinux_status_open() and open the status
page before avc_open() reads the enforcing mode.

Reference: ANT-2026-BLBWCMP2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_status_open.3 |  2 ++
 libselinux/src/avc.c                      | 32 ++++++++++++++---------
 libselinux/src/sestatus.c                 | 23 +++++++---------
 3 files changed, 32 insertions(+), 25 deletions(-)

diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index 696677ed5f15..558d1b158639 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -65,6 +65,8 @@ events will result in a cache flush.
 
 This function returns 0 if there have been no updates since the last call,
 1 if there have been updates since the last call, or \-1 on error.
+The first call reports updates since
+.BR selinux_status_open ().
 .sp
 .BR selinux_status_getenforce ()
 returns 0 if SELinux is running in permissive mode, 1 if enforcing mode,
diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index ccd0ccccb4a0..25925b6a1b29 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -150,7 +150,7 @@ static int avc_init_internal(const char *prefix,
 			     const struct avc_lock_callback *lock_cb)
 {
 	struct avc_node *new;
-	int i, rc = 0;
+	int i, rc = 0, enforcing;
 
 	if (avc_running)
 		return 0;
@@ -207,17 +207,11 @@ static int avc_init_internal(const char *prefix,
 		avc_node_freelist = new;
 	}
 
-	if (!avc_setenforce) {
-		rc = security_getenforce();
-		if (rc < 0) {
-			avc_log(SELINUX_ERROR,
-				"%s:  could not determine enforcing mode: %m\n",
-				avc_prefix);
-			goto err_audit_buf;
-		}
-		avc_enforcing = rc;
-	}
-
+	/*
+	 * Open the status page before reading the enforcing mode, so that
+	 * a setenforce after the mode was read is always reported by
+	 * selinux_status_updated().
+	 */
 	rc = selinux_status_open(0);
 	if (rc < 0) {
 		avc_log(SELINUX_ERROR,
@@ -225,9 +219,23 @@ static int avc_init_internal(const char *prefix,
 			avc_prefix, errno);
 		goto err_audit_buf;
 	}
+
+	if (!avc_setenforce) {
+		enforcing = security_getenforce();
+		if (enforcing < 0) {
+			avc_log(SELINUX_ERROR,
+				"%s:  could not determine enforcing mode: %m\n",
+				avc_prefix);
+			rc = -1;
+			goto err_status;
+		}
+		avc_enforcing = enforcing;
+	}
 	avc_running = 1;
 	return rc;
 
+err_status:
+	selinux_status_close();
 err_audit_buf:
 	while (avc_node_freelist) {
 		new = avc_node_freelist;
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index e30380aee03d..7c2d2cc3035a 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -82,7 +82,8 @@ static inline uint32_t read_sequence(struct selinux_status_t *status)
 /*
  * selinux_status_updated
  *
- * It returns whether something has been happened since the last call.
+ * It returns whether something has been happened since the last call,
+ * or since selinux_status_open() if this is the first call.
  * Because `selinux_status->sequence' shall be always incremented on
  * both of setenforce/policyreload events, so differences from the last
  * value informs us something has been happened.
@@ -124,16 +125,6 @@ int selinux_status_updated(void)
 		curr_seqno = read_sequence(selinux_status);
 	}
 
-	/*
-	 * `curr_seqno' is always even-number, so it does not match with
-	 * `last_seqno' being initialized to odd-number in the first call.
-	 * We never return 'something was updated' in the first call,
-	 * because this function focuses on status-updating since the last
-	 * invocation.
-	 */
-	if (last_seqno & 0x0001)
-		last_seqno = curr_seqno;
-
 	if (last_seqno == curr_seqno) {
 		__pthread_mutex_unlock(&status_lock);
 		return 0;
@@ -338,7 +329,6 @@ int selinux_status_open(int fallback)
 	if (selinux_status == MAP_FAILED) {
 		goto error;
 	}
-	last_seqno = (uint32_t)(-1);
 
 	/* sequence must not be changed during references */
 	do {
@@ -348,6 +338,13 @@ int selinux_status_open(int fallback)
 
 	} while (seqno != read_sequence(selinux_status));
 
+	/*
+	 * Updates are reported relative to the state seen here, so that
+	 * an event between this call and the first selinux_status_updated()
+	 * is processed rather than taken as the starting point.
+	 */
+	last_seqno = seqno;
+
 	/* No need to use avc threads if the kernel status page is available */
 	avc_using_threads = 0;
 
@@ -371,7 +368,7 @@ error:
 
 		/* mark as fallback mode */
 		selinux_status = MAP_FAILED;
-		last_seqno = (uint32_t)(-1);
+		last_seqno = 0; /* fallback_sequence starts at 0 below */
 
 		if (avc_using_threads) {
 			fallback_netlink_thread =
-- 
2.56.1

