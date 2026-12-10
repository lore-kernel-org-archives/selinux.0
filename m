Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920786;
	b=uB8oeHm5vg+6Q7BBTU6B1XDRKTSO9mxdm4anlpP3sRYHY1sSr7r1iF24UijovscIZz6+
	 ZSd1/xuYV7wmHi+COqU7GJFEd98WCc7wSEoSUtbbJgqPcx2zFwsrW56RWeeTqDy1jPVag
	 j/AoIYhCEz8Qi8vDwLJR1mNJRrpIRLJkwijjflhGHfwjvfB8wmMA/ha03/9pt+I54vA+j
	 8g5B2lYXPqR0/2DGnCdjTFUXV264PGWOCFCqs3uKLOsTjhAFolrn/AOwf09ADjqkpsrWF
	 1bPIF93ALXGu1sbyD5AqPoDIl/jnPZVMjMLQVrsSJS/IHsNMr4k58hxu8DZW2mjGVMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jzRqyMEGzu2ci+NBX+MNL1RCjuV1x1nLG6j7OGdLPEA=;
	b=UrEUhveXRQuBoauiyIs+B7wbQr+QVvZVPryEUHj3EXdBOMe6aTc6qwYIpiK/CRGKt4fE
	 jfOChhXWVYGcZYuk5ByAGTylf/+LLoMo7vYpSYwmIgsbvHa31i/lKGw6QkdSPDT4/WUdM
	 gIH4ixZ5TkOcoKUdl/77wAAagRDZ9MHtTDAVO7usmoLKqcCQHHWmOc4uVY5JIT6tuSiuc
	 GoRp25Z4iOzSguKWfCFEQhatHnPlexoL2HFu6wOwNpkEdzjLawP3nfrXVDmitRHvmkg59
	 DxDGNnZ0OhGsNDAMEM3h6EqQnnDi4WJLfKGzwdq8W40GWOHJwP3o04EkzsJf+sAI9eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mny7a1cd;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D72E606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D72E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mny7a1cd
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c847584b8so102616d6.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920785; x=1797525585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jzRqyMEGzu2ci+NBX+MNL1RCjuV1x1nLG6j7OGdLPEA=;
        b=mny7a1cd/xTUDM1B6t90Wx+5sftKIzDGifxyab/zFmgQDuuO9jzb+x2/rEPft1J85n
         PTumNd6QKSq4+leS2Vz8paH49U0CT2Xw2CtUgcTumdpHsMPQW5a34INfzKEgBhcFvWNM
         eGvZbZnVJHj8db6pcjSkrRi4R9xE0kfL405XAyQvVagbHLfRmNE+h/Q0kgdBHVoP6Fbt
         u+9mdc7ZN7VSESdlm5q6iPwJzK64hzXoo0deoF4X/aCbuoNletUc7fQNEtWAylXQN4X4
         r1aWedESwSMVDhLhDC/b5zWD8BuJ5i34mCOB7l+LdXXThdrvR2JKizH7JjfVTmd0kBgk
         jgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920785; x=1797525585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jzRqyMEGzu2ci+NBX+MNL1RCjuV1x1nLG6j7OGdLPEA=;
        b=wyy6LzyWM+wY1YleDpGlWCtd/4K0XbF/W1o4hbM8PejRGE2Ck0uodLgP7qruQtitke
         fkm+b422QsRb06ItyLh1szpZ6lxYWnQMDgAHG5zOK6VcxbRCs0/qDHYlRNF/wnOMgycy
         JTCTUsYcvlchYqhL6MdkUWPZUCgEkWHPG88lCJdM/qUSOwsp8+h8rn1PkDv93QakFkJe
         MdES6s3L+2P0V8OosDr767IbvoS/8R2RLgNpN+kFlKsFIwWYrvKYHhYUdMWzqZxfWKO0
         hf6aDzfnRPpjVuAzNAjbW6GcPjP+KSU2fHcwoVQFhQu85o8D/tVdGjY3R9H3a7CGExTN
         iVPA==
X-Gm-Message-State: AB4q+uHmx1Tq+yClXkOO57XUr6EGXAt3APUoj+whb+jdn/p7sFL5z8hR
	7xaBC3ph0O/rGG/7id3W/AEKQ2KEQq0E7kfPiXwcEiCK1irNlwRGZHFa4YmGhfUN
X-Gm-Gg: AZFdTZfeeuZ6PD2PQe4UjOehWC8aw9fA23AdqCZhUAyt5VeQb/uxq8bQIUlRna6Ymso
	s6RQpY7aC/3scJLOzOoD4szRNLasqpnsWCPxU41TmleSnyHQKp+pCpCKspZ5pIWuN75SDuowwNU
	uONfzi5dp6Olrpd1I/7u7QdA4G2dhxE7bjrSBvavMIQjXPNkAHENiSk0nf5hkd2eKAlRjZDFBNG
	Qv3E+t/sIph90MTJF0Iho0HDbBiq10/76nN8h9VfWWdL+m2FZ2B3QWY5hFiPTWCga5Dyxq9eiGn
	m+cdX8zylrBIP5TfOr6Gdk1vfxCgJGj70sv2L4ddwXb8CqSQBUnm4dBSWTTNih80nyjl8RA7FbW
	J7NEMgtlAIfT2e7X9w+OMfc/FZv3mVhMcjCS71Or1zUORpRCc32f+rOmRXVVowrd0/nso28Jjoq
	1KDLOstylkvaAXJ4V2mDkMSoIo5Dg7RhbktrIY/W3O7JQ8iHcrRaAr2uWRx64QTSFYSOe4bE4EQ
	/jwBMIft4mGIKLf18O2bWUvKU0nR2c/L+cxJYi3w6uZHfFQBIg5l1tvZQuyQHeWYXF2648bO34K
	FhSctR9fEThoFN+BSvZbxxwXqjWoVdEnxpZGjaSeXfZBoe4AF9uAN1mtLfwIpv3/h5kD4dh2Mtf
	KQc20sY5QQsXnYATHlNLtMgqAsKeh3ZA/V77Gbr16aJuYFrqMhQttqI4C51E0OzQLEDOm9rZ3MY
	BT/OOe/VqChOEwB+BppY2pVMhKpu2UgjYH+9VJyZiQs8ia
X-Received: by 2002:a05:6214:3292:b0:921:4d59:d946 with SMTP id 6a1803df08f44-923d26ed00cmr45412156d6.29.1796920779785;
        Thu, 10 Dec 2026 08:39:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 06/35] libselinux: report status events since selinux_status_open() and open the status page before avc_open() reads the enforcing mode
Date: Thu, 10 Dec 2026 11:38:50 -0500
Message-ID: <20261210163920.26034-6-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-BLBWCMP2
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

