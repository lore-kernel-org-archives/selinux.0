Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920794;
	b=x/DVXN37/PkuWfOg4gBjKqhsd8qA84kFCLbQITGuWc0xs4HpjRuvFysqCuymZQnuqK43
	 CJ4yeb4B0kakMaV7PzRM/VTVKQ1bg5S8fZrA4R8Z9ZKz3xmb2y5d6zV9Tla1ViU9CZ9wq
	 GL5WFWhqBMG6dq/cIIX+sjkdxXXY5d4C61Au6aeEryWxR+dVJI0QnYLy9lRXlKC4RYWfO
	 hgoMcdw6zNQ6qbwM6nZDjzH8HbcmKXbPeQ6ePoLbWoooGN4AKnYY4Cw693J5hZwpYL6FZ
	 P1wbDWqW9wdoXOhLEIyO50affL9matk6UV54BlocId8nwMVzVnwfkVlug0g9MFOcFVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3FJvc/9WQD5mDP4NZGpK8VCBN/9ZvratXlCGIRA31S4=;
	b=0EW+1iIxy4WjtdrqPtecM77fXjJFYMCHlZNIxAtntQB4+kqAYKIzdfJFEUbwQT4Reymv
	 vZahAnr/MnOT0ijLu0nMJdtN1KQoKzAb2Dpqv1vyg8P1yfn4JhXiY8vHfEmGVxCDFX5FO
	 IAojPlc/ZZPig9RQD4FJrZU9rQBVZhU1rhXIjBa7ieUXBqXtSqBEj0vc2R1huGqj0To0/
	 KOORE4wVsGvB5g5L/tLhkuuL8mHkxYGaCQxTSPpDL5lzheWRV8w9cvxylkPZEFz+7v3nL
	 lYst0sugmIXzK6NnBGEJFjVq/iVLGwXhgIYav4aikdYyzl0tFyukTCuogdhfajx2+7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfmOuZNg;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E77F606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E77F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfmOuZNg
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921365696d9so234036d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920793; x=1797525593; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3FJvc/9WQD5mDP4NZGpK8VCBN/9ZvratXlCGIRA31S4=;
        b=dfmOuZNgbygvlNyXTMrNdBXyinLPKTuttFSsbmTdB87tSjz8WZRuRgCaTMZd7Dn7VV
         /EOjLTwHboej71iVtGJTtf9YQz4wxyiqgSsDD1yu5wgAFsko/bhEOx8FzgYEH8Ou9ZXc
         FpQ9FX1yplVTKruODzn7ccA2EZCsdxzaQpN53nuSxmJI575vWz4asKx2ROpZHY4qcAvo
         kBFpp9vVKXXfOLi9q7c94Z1FyvIB93s/wK2pnevoZZiNa1aen5z8ZyMFwJn7gQ37J2f1
         8V9wGcSFMTL4leyu7v8f9a1aAIt4n+JpPQBDs/kmbHD3G3encRzLeTNxw44gEeVAlc8i
         09sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920793; x=1797525593;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3FJvc/9WQD5mDP4NZGpK8VCBN/9ZvratXlCGIRA31S4=;
        b=FKucPYhQy7WFnVNZhEquzr7X2rpBsMyXa/Q/JcZY/kvF/zGCeJW4+aZuNmyIiRRkpu
         bjdb+DSCuT70Rz5idQeP1ELSZKsEfWWOGkgevDy84g1vQwm1pcDL180TfraFd0nZeTgU
         b/Jj3TVQu/1vq0aQWWza/EmQEJUTAyY+51KBRlXslr1VhmUkCdzI2jtAQJ9brufWz53H
         /vOrdBE+fe36N86xuAZnr0poWUZaBWerNuOy1tiPBdAL+h9KsfH3N8IC2zrH0Jwyy+Rn
         P4iwgckBuA4k/KebM0KLKs3bPs7UkpN3b/rdSpgXXhV+VWLf8pLb/DjGaUAkHc8wSK1+
         3EpA==
X-Gm-Message-State: AB4q+uE0xUwls93TDzbPkNvbUxiUu6I9iNdV5sYBmR7mMIeXX8rq+OKh
	PHYon8VuQJmF+cutON/Y81acDwZT5rl36xCmkn1FksMkHgGK6KOLNEQZrybpR9V6
X-Gm-Gg: AZFdTZc+9XzEjcVnm71ASSy+z8F82fMvODNQEsn8TUdX+rfFGheShXaJV5yGs6Daz3p
	qMomb0sMo2cQ71vMXgpdeQfOGqwEvrdNKgsRKYQVmhsBtonGhausVAcaDyTXgDZPYoSaunl+FUz
	NQ6+4nww97F4DgU0JhKksIcb1nbH8/fXU1TAthV/+a9EKaEBymEuFiwlPOhZab8qEeCAXD8OTpV
	HaLWxL+Bf2LBS3Fgs4slS7+PPy1F/zaTs5QhO240eP26RrgZNfN4rXTHShOpXJAOZswvPazqWEE
	n0lsTK4RgUQMoH4OAYjCmG9pWE5R3CWF14chtGrxvzeUpYkZM19Is4KWqcu5+qWc6oS+YGEM75O
	KtWzdBzaYnRDbcRXk+CoURNrgfEXMhbRmO3zNEDzQ/zlJyfo02yubI2o6llZLsdq4H7Jt7qtkwL
	YGrsPn69Dj+NE4bQ2WmKz7adPWtyfxZjMulCG7jET5wgWS6TNqgpNFshxXgCGdn1qUPs1qFvsTK
	NWc+cqRM6IW06sJxey0XGzrZiXg7APBas8RGC5X2w2xIa6ZpasdjC7CUFEs7s81NwgIynDIdwUO
	AB/NJsCzGy/uid57UiIoG0cwPFTvUdTV5NPxzu1+XNGNDixNdkWkZfPHeuLrHX0J/xLRaVQ9qa5
	FSgC5mHD2EoKZxpZqk7zrvv6Yypo9zkoL9ccKmLx7dUSZhbpW9yip+1hfYjgDB0UP6tBfa+JScQ
	ebFwJO7acww02wbD0m8t/SQpFIbasBAE9GXaYnCF+86drq
X-Received: by 2002:a05:6214:2dc2:b0:921:bc58:c185 with SMTP id 6a1803df08f44-923c36f176fmr99303786d6.32.1796920787939;
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 22/35] libselinux: synchronize fallback state before child AVC operations
Date: Thu, 10 Dec 2026 11:39:06 -0500
Message-ID: <20261210163920.26034-22-stephen.smalley.work@gmail.com>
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

Complete the child subscription and cache refresh before handing out a
netlink descriptor or using cached decisions. Return the sync error on
failure and retry on the next call. Leave an inherited descriptor held
by the application intact until it relinquishes ownership.

Reference: ANT-2026-POTQQK1I
---
 libselinux/man/man3/avc_netlink_loop.3    |   9 ++
 libselinux/man/man3/selinux_status_open.3 |  20 +++-
 libselinux/src/avc.c                      |   5 +
 libselinux/src/avc_internal.c             |  31 +++++-
 libselinux/src/avc_internal.h             |   3 +
 libselinux/src/checkAccess.c              |   2 +
 libselinux/src/sestatus.c                 | 128 ++++++++++++++--------
 7 files changed, 143 insertions(+), 55 deletions(-)

diff --git a/libselinux/man/man3/avc_netlink_loop.3 b/libselinux/man/man3/avc_netlink_loop.3
index 41928be64683..8e3b2f1f1da3 100644
--- a/libselinux/man/man3/avc_netlink_loop.3
+++ b/libselinux/man/man3/avc_netlink_loop.3
@@ -59,6 +59,15 @@ If no such socket descriptor exists,
 will first call
 .BR avc_netlink_open (3)
 and then return the resulting fd.
+.sp
+When the SELinux status interface is using netlink fallback after a fork,
+acquisition resynchronizes the child before returning a descriptor.
+If the child inherited a descriptor already acquired by the application,
+acquisition and AVC permission checks fail with
+.B ESTALE
+until the child calls
+.BR avc_netlink_release_fd (3).
+Register the newly acquired descriptor in the child's event loop.
 
 .BR avc_netlink_release_fd ()
 returns control of the netlink socket to the userspace AVC, re-enabling
diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index 11e31c63af9b..98e25dd5ca7d 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -55,12 +55,20 @@ A netlink socket delivers each event to only one of the processes that
 share it, so a child process created by
 .BR fork (2)
 replaces the inherited socket with its own one when it first calls
-.BR selinux_status_updated (),
-.BR selinux_status_getenforce ()
-or
-.BR selinux_status_policyload ()
-in fallback mode. As it may have missed events, that call reads the enforcing
-mode from the kernel and is handled as if the policy had been reloaded.
+an interface that polls the fallback status, checks an AVC permission,
+or acquires the netlink descriptor. The child refreshes the enforcing
+mode and resets the caches before using the new subscription. If this
+fails, the call fails and a subsequent call retries.
+.sp
+If the application had acquired the descriptor before the fork, these
+calls fail with
+.B ESTALE
+in the child and leave the descriptor intact.
+The child must relinquish it with
+.BR avc_netlink_release_fd (3)
+before reacquiring and registering its own descriptor in its event loop.
+The parent's subscription is unchanged. This does not support continuing
+a threaded AVC in the child of a multithreaded process.
 .sp
 .BR selinux_status_close ()
 unmap the kernel status page and close its file descriptor, or close the
diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index cdbeea1980aa..528150e7d399 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -783,6 +783,7 @@ void avc_audit(security_id_t ssid, security_id_t tsid, security_class_t tclass,
 static void avd_init(struct av_decision *avd)
 {
 	avd->allowed = 0;
+	avd->decided = 0;
 	avd->auditallow = 0;
 	avd->auditdeny = 0xffffffff;
 	avd->seqno = avc_cache.latest_notif;
@@ -802,6 +803,8 @@ int avc_has_perm_noaudit(security_id_t ssid, security_id_t tsid,
 	if (avd)
 		avd_init(avd);
 
+	if (avc_status_resync() < 0)
+		return -1;
 	if (!avc_using_threads && !avc_app_main_loop) {
 		(void)selinux_status_updated();
 	}
@@ -894,6 +897,8 @@ int avc_compute_create(security_id_t ssid, security_id_t tsid,
 	/* avc_init needs to be called before this function */
 	assert(avc_running);
 
+	if (avc_status_resync() < 0)
+		return -1;
 	avc_get_lock(avc_lock);
 
 	/* check for a cached entry */
diff --git a/libselinux/src/avc_internal.c b/libselinux/src/avc_internal.c
index ec19010ab3f2..283a96576fb9 100644
--- a/libselinux/src/avc_internal.c
+++ b/libselinux/src/avc_internal.c
@@ -98,7 +98,7 @@ int avc_process_policyload(uint32_t seqno)
 /* netlink socket code */
 static int fd = -1;
 
-int avc_netlink_open(int blocking)
+int avc_netlink_open_socket(int blocking)
 {
 	int len, rc = 0;
 	struct sockaddr_nl addr;
@@ -132,6 +132,18 @@ out:
 	return rc;
 }
 
+int avc_netlink_open(int blocking)
+{
+	int rc = avc_status_resync();
+
+	if (rc < 0)
+		return -1;
+	if (rc == 0)
+		return avc_netlink_open_socket(blocking);
+	/* Resync already opened a nonblocking socket for this call. */
+	return blocking ? fcntl(fd, F_SETFL, 0) : 0;
+}
+
 void avc_netlink_close(void)
 {
 	if (fd >= 0)
@@ -264,7 +276,7 @@ static int avc_netlink_process(void *buf)
 	return 0;
 }
 
-int avc_netlink_check_nb(void)
+int avc_netlink_drain(int strict)
 {
 	int rc;
 	char buf[1024] __attribute__((aligned));
@@ -285,16 +297,27 @@ int avc_netlink_check_nb(void)
 			}
 		}
 
-		(void)avc_netlink_process(buf);
+		rc = avc_netlink_process(buf);
+		if (strict && rc)
+			return -1;
 	}
 }
 
+int avc_netlink_check_nb(void)
+{
+	if (avc_status_resync() < 0)
+		return -1;
+	return avc_netlink_drain(0);
+}
+
 /* run routine for the netlink listening thread */
 void avc_netlink_loop(void)
 {
 	int rc;
 	char buf[1024] __attribute__((aligned));
 
+	if (avc_status_resync() < 0)
+		return;
 	while (1) {
 		errno = 0;
 		rc = avc_netlink_receive(buf, sizeof(buf), 1);
@@ -323,6 +346,8 @@ void avc_netlink_loop(void)
 
 int avc_netlink_acquire_fd(void)
 {
+	if (avc_status_resync() < 0)
+		return -1;
 	if (fd < 0) {
 		int rc = 0;
 		rc = avc_netlink_open(0);
diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index a187ad171fe9..b533d87d4639 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -36,6 +36,9 @@ extern void (*avc_func_free_lock)(void *);
 
 /* selinux status processing for netlink and sestatus */
 extern int avc_status_is_open(void);
+extern int avc_status_resync(void);
+extern int avc_netlink_open_socket(int blocking);
+extern int avc_netlink_drain(int strict);
 extern int avc_process_setenforce(int enforcing);
 extern int avc_process_policyload(uint32_t seqno);
 
diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index ea5bb20c34a6..84bb70e0940e 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -45,6 +45,8 @@ int selinux_check_access(const char *scon, const char *tcon, const char *class,
 	if (rc < 0)
 		return rc;
 
+	if (avc_status_resync() < 0)
+		return -1;
 	(void)selinux_status_updated();
 
 	selinux_string_to_class_perm(class, perm, &sclass, &av);
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index a1d058f3208f..c83f28500998 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -47,7 +47,7 @@ static int fallback_policyload;
 static void *fallback_netlink_thread = NULL;
 /* the process that opened the netlink socket of the fallback mode */
 static pid_t fallback_pid;
-static int fallback_resyncs;
+static __thread int resyncing;
 
 int avc_status_is_open(void)
 {
@@ -87,52 +87,75 @@ static inline uint32_t read_sequence(struct selinux_status_t *status)
 	return seqno;
 }
 
-/*
- * fallback_check_nb
- *
- * It processes the pending event messages of the fallback mode.
- * A netlink socket inherited across fork(2) has one receive queue for all
- * the processes that hold it, so each event is only seen by the process
- * that reads it first. A process that did not open the socket itself
- * therefore replaces it with its own one. Since events may already have
- * been consumed by another process, it also reads the enforcing mode from
- * the kernel again and flushes the caches as a policy reload would.
- * The caller must hold `status_lock'.
- */
-static int fallback_check_nb(void)
+/* Return 1 after resync, 0 if unnecessary, or -1 with the error. */
+int avc_status_resync(void)
 {
-	pid_t pid = getpid();
-	int enforcing;
-
-	if (fallback_pid != pid) {
-		avc_netlink_close();
-		if (avc_netlink_open(0) < 0)
-			return -1;
-
-		/* read it after the bind, a later change is in our queue */
-		enforcing = security_getenforce();
-		if (enforcing < 0)
-			return -1;
-		if (enforcing != fallback_enforcing) {
-			fallback_enforcing = enforcing;
-			if (avc_process_setenforce(enforcing) < 0)
-				return -1;
-		}
+	pid_t owner = __atomic_load_n(&fallback_pid, __ATOMIC_ACQUIRE);
+	pid_t pid;
+	uint32_t sequence;
+	int generation, enforcing, error = 0;
 
-		if (avc_ss_reset(0) < 0)
-			return -1;
-		selinux_flush_class_cache();
+	if (!owner)
+		return 0;
+	pid = getpid();
+	if (owner == pid)
+		return 0;
+	if (!selinux_status && !avc_running)
+		return 0;
+	if (avc_app_main_loop || selinux_status != MAP_FAILED) {
+		errno = ESTALE;
+		return -1;
+	}
+	if (avc_using_threads) {
+		errno = ECHILD;
+		return -1;
+	}
+	/* A reset callback can itself ask for a decision. */
+	if (resyncing) {
+		errno = EAGAIN;
+		return -1;
+	}
 
-		/*
-		 * The number of policy reloads is unknown here, so report
-		 * one that neither a reload nor an ancestor has reported.
-		 */
-		fallback_policyload = INT_MAX - fallback_resyncs++;
-		fallback_sequence += 2;
-		fallback_pid = pid;
+	__pthread_mutex_lock(&status_lock);
+	if (__atomic_load_n(&fallback_pid, __ATOMIC_RELAXED) == pid)
+		goto out;
+	resyncing = 1;
+	generation = fallback_policyload;
+	sequence = fallback_sequence;
+	avc_netlink_close();
+	if (avc_netlink_open_socket(0) < 0)
+		goto fail;
+	enforcing = security_getenforce();
+	if (enforcing < 0)
+		goto fail;
+	if (enforcing != fallback_enforcing ||
+	    (avc_running && !avc_setenforce && enforcing != avc_enforcing)) {
+		if (avc_process_setenforce(enforcing))
+			goto fail;
+		fallback_enforcing = enforcing;
 	}
+	if (avc_ss_reset(0))
+		goto fail;
+	selinux_flush_class_cache();
 
-	return avc_netlink_check_nb();
+	/* Change the generation even when no notification survived the fork. */
+	fallback_policyload = generation == INT_MAX ? INT_MAX - 1 : INT_MAX;
+	fallback_sequence += 2;
+	if (avc_netlink_drain(1) < 0)
+		goto fail;
+	__atomic_store_n(&fallback_pid, pid, __ATOMIC_RELEASE);
+	goto out;
+fail:
+	error = errno ? errno : EIO;
+	fallback_sequence = sequence;
+	fallback_policyload = generation;
+	avc_netlink_close();
+out:
+	resyncing = 0;
+	__pthread_mutex_unlock(&status_lock);
+	if (error)
+		errno = error;
+	return error ? -1 : 1;
 }
 
 /*
@@ -155,6 +178,8 @@ int selinux_status_updated(void)
 		errno = EINVAL;
 		return -1;
 	}
+	if (avc_status_resync() < 0)
+		return -1;
 
 	/*
 	 * Fast path with no locking is only possible when the status page
@@ -171,7 +196,7 @@ int selinux_status_updated(void)
 	__pthread_mutex_lock(&status_lock);
 
 	if (selinux_status == MAP_FAILED) {
-		if (fallback_check_nb() < 0) {
+		if (avc_netlink_drain(0) < 0) {
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
@@ -238,8 +263,10 @@ int selinux_status_getenforce(void)
 	if (selinux_status == MAP_FAILED) {
 		int rc;
 
+		if (avc_status_resync() < 0)
+			return -1;
 		__pthread_mutex_lock(&status_lock);
-		rc = (fallback_check_nb() < 0) ? -1 : fallback_enforcing;
+		rc = (avc_netlink_drain(0) < 0) ? -1 : fallback_enforcing;
 		__pthread_mutex_unlock(&status_lock);
 		return rc;
 	}
@@ -277,8 +304,10 @@ int selinux_status_policyload(void)
 	if (selinux_status == MAP_FAILED) {
 		int rc;
 
+		if (avc_status_resync() < 0)
+			return -1;
 		__pthread_mutex_lock(&status_lock);
-		rc = (fallback_check_nb() < 0) ? -1 : fallback_policyload;
+		rc = (avc_netlink_drain(0) < 0) ? -1 : fallback_policyload;
 		__pthread_mutex_unlock(&status_lock);
 		return rc;
 	}
@@ -362,6 +391,8 @@ int selinux_status_open(int fallback)
 	long pagesize;
 	uint32_t seqno;
 
+	if (avc_status_resync() < 0)
+		return -1;
 	if (selinux_status != NULL) {
 		return (selinux_status == MAP_FAILED) ? 1 : 0;
 	}
@@ -400,6 +431,7 @@ int selinux_status_open(int fallback)
 	 * is processed rather than taken as the starting point.
 	 */
 	last_seqno = seqno;
+	__atomic_store_n(&fallback_pid, 0, __ATOMIC_RELEASE);
 
 	/* No need to use avc threads if the kernel status page is available */
 	avc_using_threads = 0;
@@ -424,7 +456,7 @@ error:
 
 		/* mark as fallback mode */
 		selinux_status = MAP_FAILED;
-		fallback_pid = getpid();
+		__atomic_store_n(&fallback_pid, getpid(), __ATOMIC_RELEASE);
 		last_seqno = 0; /* fallback_sequence starts at 0 below */
 
 		if (avc_using_threads) {
@@ -465,6 +497,10 @@ void selinux_status_close(void)
 		avc_netlink_release_fd();
 		avc_netlink_close();
 		selinux_status = NULL;
+		/* Closing status alone does not discard an inherited AVC. */
+		if (!avc_running ||
+		    __atomic_load_n(&fallback_pid, __ATOMIC_RELAXED) == getpid())
+			__atomic_store_n(&fallback_pid, 0, __ATOMIC_RELEASE);
 		return;
 	}
 
-- 
2.56.1

