Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933430;
	b=31DnR2b7fzGJGZ2R22pa/9tSvR5GrerUyYPWZcb9LrFWhYr1aQs8XZ3O7CRsrq8+Udah
	 /GwGqu/WxgLfDzxJ9r3Gluug0BggYkCGQh+lZhe8E/fcBt+jdq2yIucnwdeIuXdUqT5SU
	 ONhw2XigdKgTVSymnQITErlZcPRa7GLHct7CRZVIlB2FY5YiKdNIq2mrOAz31trkAPbXH
	 VXoIlJVk/2X5muekn3MQ0zD4R6BF37Rai/0H388wyEqQ3S32jnsFnaenu+o66oZDqMpwR
	 FlMqjqqYs9zK4ZtEnbz9lYPNLNg/gXxls58IA4pO3Th8lboBA4MXzXLaE/aVP8V1QMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PVlpaE31XBF6U6x6jHHsTEPuKH5lSvNAKyOYVueLqr8=;
	b=Gw+JI/fwSKqIJxkGmowDIl18XiAKZDubou82s/MksEq0nZ6y+VLldCRWoFwamnyHM48F
	 avV6UySCikfTvzR+h0SKSmz9DicUED3diPq8GEQjrFqFfzpYwYjfPWp/5lyLcW1DDE1zg
	 bq9/F6pUfWczfQohMyl0BetrmTT87S8MPqjSqe71rq+rU9GZhHXMpbR/ftIR2Rv8jQIXk
	 A33oN9J0gT8WqPEV8/nQ4x1CgzXGXzrWwN5G7joyV6tuGg7Q0tPp4U3V5SU7UyLRxFCeI
	 IKpuQfABATMs3kFrZ3sRxj9zccACC3YziPjcVABY6M5HfWSaF3+b8XBida1I0v9sywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcENTfYY;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A27D606A339
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A27D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcENTfYY
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94965745d92so16718085a.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:10:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933429; x=1797538229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVlpaE31XBF6U6x6jHHsTEPuKH5lSvNAKyOYVueLqr8=;
        b=lcENTfYYlOTI5iY1vNGocs6g/DKKEU0f/1nMzGnWyk8pAIpo03y72x/ixUN0inry41
         eIqyrcT3X7OeHU+ZLro/WKRWoa9q9IHH4gEbvCGjlyyKKwCE8W1und/q3mGsBJRrAtyn
         L5K1PgHmDPcpTAi6QRUj3QpcY5Rh+zDFQrECkOPp7NV3HaC28J1FB5POvouW5kzgSpUF
         CuaIri4IPKtqtKGXS1fSGeXjbrSMbV560DwWImatLkGfsT8dIa6KvzewhbQZ1LpGtGVZ
         kOJ6zG/BnYuW5eQ2bsZjrzrglmZ9xmICUboFHW32SeXH4iobPl4FH/cq0id6mNA2s/pe
         zr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933429; x=1797538229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVlpaE31XBF6U6x6jHHsTEPuKH5lSvNAKyOYVueLqr8=;
        b=W7hyYGwTGhp3ilw0KVX+MbE99bPz2vpzPAlrKqcO7YImX4NADBBL5i2h24yxqgShCI
         TK2tVG3WBgscs0FQSck8CSKRsk+WJWtVQVOEB2awlzDFjlE9E2dYyAMU2qkynf4xH2FN
         Vx2mEA2ObPvfDhARfApilJ/84ZdAnjywmbA3jn0m5tmKtg9qmFSz4VyRy4Lb/0fNTyVh
         UulkI4R61ICO9dWflGdn9svHCF8m41Cl1ti/lsdUFOTqZOr+LlKDDNZImqxuvczJ/+Bh
         wiBb6DxLNEpZ0OiEKRAMoWqh16gAyyHCbT4ny4udG5bUF5IeAIYaWSiIPdiFYkz5PQBt
         CyBg==
X-Gm-Message-State: APuU4Z80nOBwKcswXqJZdUdSIhn1wiPlvCYL4qqAP1dHeCXqr/A4LT46
	NhdruayNIZvU0aWc2EH+dTFPoIaOulPuIFWJIwFqOJ6zEHHTFQMZdHnRuoA3Vv3Q
X-Gm-Gg: AZFdTZfdJ1RhACJd9b6dOa1f4hzDE650ZFFRzzpe+tKfRUck0daiX5YEcJgTUjPxWQo
	nq76IQl0Dq3ytdjSvYC5znIoBmIo8EUS6MtTxUTqOd8GKpZtxIrWj4XviedbVb3R8zDINcizDRu
	L/2j2QGmjdFLZyniWcrhYqqCPT2sHmzgYupIm4zBAdonmEEcMKM58svIRgWV2jv5cIEyyTllr1R
	JXr9poKTlkkl4LcM+HWoLaWy2ZUB+IUNImLQJmjwkb6hNA/awoWXiUgloFm/Pn2QzUToQylgjle
	4FtyR64RB4KCPqcoZJwAhbfclngAb5sjk9yO6eNLx1iTsIcXWUd7oabyHYG14Wqd/k49We1YhEX
	kqAPcZHLhPEdiGw2Zv0pjbz05ntkxisDN3ymYqD0TVbTu5LbZPk70QXLPQ+xBAiseefQG/NQDlM
	vYnUgncCmH3MvmMHliHKfMwCmDBvGvsEdU/7yZSymLo+VVoo4eFuk2Gb72ybyVIDGApDOmIsKJv
	YI6L3MDO3L+Y+eKNEEji4QFMsQreLSQXIYaJBcMJ96BWGWn1ERACL4Ci/7HSL/Qk55ro51gaF6l
	xFcGs9Qo1jBwSr67x1qV3uxKQDP5VJiQ9fUaUqTMTKNuK+YmgyZ3C44d07bqxZKtVPHG0xIEfDY
	/GOXMIiLHhoVpDDi/HCF5TFdL1oJrUEhfPlBwcIPHQDy779D4Q4vWNhx6KdeQo02CmgfBM8413Z
	Dha4q5vp/EZz8uKTyouXjqSoiHvfg4Z/1lSXY+1QVXbm3LNA==
X-Received: by 2002:a05:620a:7105:b0:949:a13a:34eb with SMTP id af79cd13be357-94ae6ca4793mr19857785a.29.1796933429088;
        Thu, 10 Dec 2026 12:10:29 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c1919dsm43891185a.32.2026.12.10.12.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:10:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 4/5] libselinux: give a forked process its own netlink socket
Date: Thu, 10 Dec 2026 15:10:11 -0500
Message-ID: <20261210201013.28123-4-stephen.smalley.work@gmail.com>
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

Give a forked process its own netlink socket in selinux_status
fallback mode and resync its enforcing mode and caches.

Reference: ANT-2026-POTQQK1I
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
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

