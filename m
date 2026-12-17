Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522148;
	b=nWdamyBA0N8KGhZ8THY7x13QGHThXE66zm65Tgg7kZt/8pynJx5AyMqkYpom/1PI1t5c
	 0MNsxdAMXVbJTwugiJE9yzzfH3URKzJvHf61hkKu+SC1QZvOu6bn2yBtmznHS6cKrqWsL
	 EBL66tXhtA0PEEMwGZWrPmNTeNsJu8rItgcDCWTn6V/ILrBPJ8bftkDp3F1qsZe7H5ArR
	 Ohz4tUhf/hRvfYEgzT+UMjvN4yWBt7hohLDGAgmTMkPj/vQ3AIeHyOAPR+3g63oHVLetw
	 YcA35md+uH/i0m8Qkm8PuYt5nkY2p7nxoYKv8xfIZpsbQuQ/kuaBz8Vk7nCPVR6kwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SA6wEeF0VCbDavsT8j5ltSFjL34R+fgda9T21/vuCKM=;
	b=e8Kn7gboxVPXCCX6BgpS9JoxKSJj/hvhe0Q499R4NTdtaslom2HB0oJOJN331pcGCGNA
	 ZeJFApIUguMfKbcZpv4FyuZ4ea0lzDrZz0oJE+sjHUXcdJBiF5ygca1iADeJbS6RXcJlK
	 HPchABJ4worO6WxarJ3fG+PNZ0oPJlm7aB3DJQPqrvQUVK/N+ACMZOEnIHeM5lb/2IKFj
	 BsaT+8uY9zEq/aG7dxpWLMMvQONiwIIKxRAdCaAL/Izmmlcq0lh+zBAHdO/vP+sfWAQMs
	 fm6vaIU0zVDH3TIAjx/7i+ynmpuMOJjXntMojwvu5u1iQzaxO0Dxa3OSiAs8M/QhuRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uctQPPie;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43041606A6A3
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43041606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uctQPPie
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-924577537d3so2225566d6.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522147; x=1798126947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SA6wEeF0VCbDavsT8j5ltSFjL34R+fgda9T21/vuCKM=;
        b=uctQPPiexZifheNasqTlYRodCO9P6q+G1uhcaV0giQ+Wq8c28mFwNRKLSK3747h9De
         kNwlGESuQG1/Xh0f2c8gDVZf/VcAgf9Anb1WHZB0ae9RiNm1P9hvQLJH9YoCKBLya1P4
         d1wVdPN6f8qnAHtRxqgluJ/Mzb9L4iLqw+e15rcf+LtW+p+zBT7+yUm/lfeJGgrRMHYb
         AE9+TzNnWALTGkQezdIPj7DF41+XlEwKROwrbsPuocTsXRZRQ9A9+x9Q0deDTlHV2cDw
         gAT6vz/5n40x72NikCas/WeCgNUryfxD1cHfmvfvrcKUquuTUxTZFL6zgfxo7hshYaHi
         blkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522147; x=1798126947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SA6wEeF0VCbDavsT8j5ltSFjL34R+fgda9T21/vuCKM=;
        b=r095F6fptGBtzB3wJR9NXV6gn0GPnX+CL/5lgJ8Qz/5xVLh2gyVATmLXfe1gGy3DU4
         P6Vd1LSwfaJPgFrEC0IOYdWWE1Dl2QHlLmuD3TZJe/KE4ilEBRXn4cb5PlnhVd+2opTU
         dWECUa27sOFczlI2/Z7h06nPPcTkmXypR80XunnduvgZafEwYUTmE6ypuub2UY5ysr0K
         NHm2MzFiWuATJR7JLhHYyX1hs8gJJUUrftx7VxE+psAr+YHD+ISnBYkHHY2p4ZgyX7hn
         AYTL+J3HJtcMN6JL5bLBShSU5uLgq4U3HD7azIwYNqc/MujATRgkaTkWbC68oZpDJd2+
         M3Sw==
X-Gm-Message-State: AB4q+uEND6QqzH0d59mePR7/27vhAupskkWzIrjaeRqdIA7jBXiKD/eU
	YGd0tyusajnhlpfdzME0kdQvXrhnuUiLWKQL5B00m0RDAf4L1rQKUqJZqmtnIXa0
X-Gm-Gg: AZFdTZfJGCUcXwtKvEklsPUStayMz/VsyZNdgXMYsReneIwbmZTpeOOiSlX8ym52/GJ
	eo4KDlScL5z6GPLcjLtUNTpPzP09cSP7lQFbA48r32Fx8EQcJlEmg0FcAqp5ThDGF2RXL/YWA0X
	HEXwwlE9baDzR4nLd+vhJ8OKU6gtcernBSU0RJXzoaCEqlKdz6qs2TijWvNstMohC3EWq3b5oDJ
	eMtmJ1BO8/Rjr775MBsXuie878ony9cu6k1wa29iPQvCkD+SOdak33yzSuMYvKeAeL4vEfpDBd+
	PWtKWZC7q70chWsJwFJR1Wh6nDQWI8rxZKKunK788bFIf35p73ySdmCXXAmtLSp8+nhHd6ltf3z
	79nBVOYSMb4kiMJUfBeoRQsQ2M5LcurAMeT7I6pzX2uf5GET1WY9oogua9f+2sYd17CETDLhCWb
	0kqJuOIGKSx/xNsUpT0MZDp2F0cAzzU8k/lrwskm/mVJTFQMIPxSyBs+qlmvrT+7GLYm1GCNUi8
	w2T9le/cXuxKUql2W7E678GS15Im1OKQTlqP1PfO/G5dGkky7OiZh/VONZk3moAJniJfUglxnID
	NbPoq9a1UjGlisxUUSxtvY6zKiSZMg/KIEhfPaB8g7hqwy03orKt2cMgTt4K+q+qm141VJIW+8W
	px0DHY5lVsE2Pw1J29s7vTWb4fvYqQvKRmYTA72kFro0kVTu7OW2TNnbkTHaZV6ToT51V4ekmyh
	CEOMCfpp8TjAheXIesUMnnJsJA7S/YTbcc1/xMdTnFFfVyTLtYva3h3W5HLnnorqAYTq9I
X-Received: by 2002:a05:6214:8608:b0:924:3760:c8f1 with SMTP id 6a1803df08f44-924533a86f3mr39960326d6.51.1797522147217;
        Thu, 17 Dec 2026 07:42:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:26 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 07/12] libselinux: repeat failed callbacks for a setenforce event
Date: Thu, 17 Dec 2026 10:42:02 -0500
Message-ID: <20261217154207.1621860-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
References: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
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

When the system becomes enforcing, selinux_status_updated() calls
avc_process_setenforce(), which sets avc_enforcing, resets the cache and
calls SELINUX_CB_SETENFORCE. If a callback for the reset fails,
selinux_status_updated() returns -1, but the next call finds the mode up to
date and returns 1 without another reset. An application that failed to
drop what it derived from the old decisions is never told again, and
SELINUX_CB_SETENFORCE is never called for the event. The latter is also lost
if it fails itself, in either direction. A policy load does not have this
problem, since last_policyload is only updated after the callbacks for it
have succeeded.

Remember that the event has not been reported yet, and do not acknowledge
its sequence number before it is: repeat the reset while one is pending and
the AVC follows the mode of the system, then call SELINUX_CB_SETENFORCE, and
return -1 until both succeed. A reset that has succeeded is not repeated. A
policy load at the same time resets the cache anyway, so do it only once
then. If the mode changes back in the meantime, only the new mode is
reported.

Permission checks ignore the result of selinux_status_updated(), so they
go on with the new mode as before, but each of them repeats the failed
callback now.

The netlink fallback for kernels without a status page is not changed: it
ignores all errors of the callbacks.

Document it in selinux_status_open(3), and test failures of the two
callbacks separately and together, with and without a policy load.

Fixes: 05bdc03130d7 ("libselinux: use kernel status page by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/selinux_status_open.3    |  11 +-
 libselinux/src/sestatus.c                    |  20 +++
 libselinux/tests/test_check_access_unknown.c | 150 ++++++++++++++++++-
 3 files changed, 178 insertions(+), 3 deletions(-)

diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index 558d1b158639..9cfc5787a7d8 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -109,7 +109,16 @@ callbacks (see
 .BR selinux_set_callback(3))
 and any registered
 .B AVC_CALLBACK_RESET
-callbacks are invoked exactly once.
+callbacks are invoked exactly once if they succeed.
+If one of them fails,
+.BR selinux_status_updated ()
+returns \-1, and further calls repeat what has failed until it succeeds.  This
+can include callbacks that have succeeded: all
+.B AVC_CALLBACK_RESET
+callbacks are invoked again if one of them, or
+.B SELINUX_CB_POLICYLOAD
+for the same event, has failed.  A change of the mode is in effect
+nevertheless.
 .BR selinux_status_open ()
 and
 .BR selinux_status_close ()
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 9302410a1ea6..23e5f9366ac5 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -9,6 +9,7 @@
 #include <fcntl.h>
 #include <limits.h>
 #include <sched.h>
+#include <stdbool.h>
 #include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/types.h>
@@ -39,6 +40,8 @@ static struct selinux_status_t *selinux_status = NULL;
 static pthread_mutex_t status_lock = PTHREAD_MUTEX_INITIALIZER;
 static uint32_t last_seqno;
 static uint32_t last_policyload;
+/* SELINUX_CB_SETENFORCE has not been told about the last mode change yet */
+static bool setenforce_pending;
 
 static uint32_t fallback_sequence;
 static int fallback_enforcing;
@@ -150,10 +153,12 @@ int selinux_status_updated(void)
 	} while (tmp_seqno != curr_seqno);
 
 	if (avc_enforcing != (int)enforcing) {
+		setenforce_pending = true;
 		if (avc_process_setenforce(enforcing) < 0) {
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
+		setenforce_pending = false;
 	}
 	if (last_policyload != policyload) {
 		if (avc_process_policyload(policyload) < 0) {
@@ -162,6 +167,20 @@ int selinux_status_updated(void)
 		}
 		last_policyload = policyload;
 	}
+
+	/*
+	 * If a callback for a setenforce event has failed, the mode is already
+	 * set, so the event is not processed again above. Finish it here before
+	 * acknowledging it: repeat the reset until it succeeds, unless one for
+	 * a policy load has, and then do the same with the notification.
+	 */
+	if ((enforcing && !avc_setenforce && avc_reset_pending &&
+	     avc_ss_reset(0) < 0) ||
+	    (setenforce_pending && selinux_netlink_setenforce(enforcing) < 0)) {
+		__pthread_mutex_unlock(&status_lock);
+		return -1;
+	}
+	setenforce_pending = false;
 	last_seqno = curr_seqno;
 
 	__pthread_mutex_unlock(&status_lock);
@@ -363,6 +382,7 @@ int selinux_status_open(int fallback)
 	 * is processed rather than taken as the starting point.
 	 */
 	last_seqno = seqno;
+	setenforce_pending = false;
 
 	/* No need to use avc threads if the kernel status page is available */
 	avc_using_threads = 0;
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index a6e60acf84f9..24a5429b6e57 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -27,6 +27,7 @@ int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
 
 static char root[] = "/tmp/check-access-unknown-XXXXXX";
 static unsigned cases, decisions;
+static uint32_t policyloads = 1;
 
 int __wrap_is_selinux_enabled(void)
 {
@@ -96,8 +97,8 @@ static void put(const char *name, const void *data, size_t len)
 static void set_mode(int enforcing)
 {
 	static uint32_t sequence;
-	const uint32_t page[5] = { 1, sequence += 2, (uint32_t)enforcing, 1,
-				   1 };
+	const uint32_t page[5] = { 1, sequence += 2, (uint32_t)enforcing,
+				   policyloads, 1 };
 
 	put("enforce", enforcing ? "1" : "0", 1);
 	put("status", page, sizeof(page));
@@ -297,6 +298,149 @@ static void open_again_callback_fails(void)
 	expect_open("1", 1, 0, 8);
 }
 
+static int setenforce_error;
+static unsigned modes[2];
+
+static int setenforce_callback(int enforcing)
+{
+	modes[enforcing]++;
+	errno = setenforce_error;
+	return setenforce_error ? -1 : 0;
+}
+
+/* Expect this result, and this many calls of each callback in total. */
+static void expect_updated(int rc, int error, unsigned resets,
+			   unsigned permissive, unsigned enforcing)
+{
+	errno = 0;
+	assert(selinux_status_updated() == rc);
+	assert(rc >= 0 || errno == error);
+	assert(callbacks == resets);
+	assert(modes[0] == permissive && modes[1] == enforcing);
+}
+
+static void start_permissive(void)
+{
+	selinux_set_callback(SELINUX_CB_SETENFORCE,
+			     (union selinux_callback){
+				     .func_setenforce = setenforce_callback });
+	set_mode(0);
+	assert(avc_open(NULL, 0) == 0);
+	add_reset_callback();
+	expect_known(1, 1);
+}
+
+/* Likewise if the system has become enforcing. */
+static void setenforce_reset_fails(void)
+{
+	start_permissive();
+
+	/* Without a failure there is one call of each. */
+	set_mode(1);
+	expect_updated(1, 0, 1, 0, 1);
+	expect_updated(0, 0, 1, 0, 1);
+	set_mode(0);
+	expect_updated(1, 0, 1, 1, 1);
+
+	/* The mode change is only reported after the reset has succeeded. */
+	callback_error = EIO;
+	set_mode(1);
+	expect_updated(-1, EIO, 2, 1, 1);
+	expect_updated(-1, EIO, 3, 1, 1);
+	/* Checks go on with the new mode, and repeat the reset as well. */
+	expect_known(0, 2);
+	assert(callbacks > 3 && modes[1] == 1);
+	callback_error = 0;
+	callbacks = 0;
+	expect_updated(1, 0, 1, 1, 2);
+	expect_updated(0, 0, 1, 1, 2);
+	expect_known(0, 3);
+
+	/* Permissive mode does not need the reset. */
+	set_mode(0);
+	expect_updated(1, 0, 1, 2, 2);
+	callback_error = EIO;
+	set_mode(1);
+	expect_updated(-1, EIO, 2, 2, 2);
+	set_mode(0);
+	expect_updated(1, 0, 2, 3, 2);
+
+	/* With a policy load there is one reset for both. */
+	set_mode(1);
+	expect_updated(-1, EIO, 3, 3, 2);
+	callback_error = 0;
+	policyloads++;
+	set_mode(1);
+	expect_updated(1, 0, 4, 3, 3);
+	expect_updated(0, 0, 4, 3, 3);
+
+	/* avc_open() may have repeated the reset, but not the notification. */
+	set_mode(0);
+	expect_updated(1, 0, 4, 4, 3);
+	callback_error = EIO;
+	set_mode(1);
+	expect_updated(-1, EIO, 5, 4, 3);
+	callback_error = 0;
+	expect_open(NULL, 0, 0, 6);
+	expect_updated(1, 0, 6, 4, 4);
+	expect_updated(0, 0, 6, 4, 4);
+}
+
+/* A notification that fails is repeated, without another reset. */
+static void setenforce_notification_fails(void)
+{
+	start_permissive();
+
+	setenforce_error = EPERM;
+	set_mode(1);
+	expect_updated(-1, EPERM, 1, 0, 1);
+	expect_updated(-1, EPERM, 1, 0, 2);
+	setenforce_error = 0;
+	expect_updated(1, 0, 1, 0, 3);
+	expect_updated(0, 0, 1, 0, 3);
+
+	/* Permissive mode is reported in the same way. */
+	setenforce_error = EPERM;
+	set_mode(0);
+	expect_updated(-1, EPERM, 1, 1, 3);
+	setenforce_error = 0;
+	expect_updated(1, 0, 1, 2, 3);
+
+	/* A policy load resets the cache, but does not replace it. */
+	setenforce_error = EPERM;
+	set_mode(1);
+	expect_updated(-1, EPERM, 2, 2, 4);
+	policyloads++;
+	set_mode(1);
+	expect_updated(-1, EPERM, 3, 2, 5);
+	setenforce_error = 0;
+	expect_updated(1, 0, 3, 2, 6);
+
+	/* Both fail: the reset has to succeed first. */
+	set_mode(0);
+	expect_updated(1, 0, 3, 3, 6);
+	callback_error = EIO;
+	setenforce_error = EPERM;
+	set_mode(1);
+	expect_updated(-1, EIO, 4, 3, 6);
+	callback_error = 0;
+	expect_updated(-1, EPERM, 5, 3, 7);
+	setenforce_error = 0;
+	expect_updated(1, 0, 5, 3, 8);
+	expect_updated(0, 0, 5, 3, 8);
+
+	/* A new AVC has nothing to repeat. */
+	setenforce_error = EPERM;
+	set_mode(0);
+	expect_updated(-1, EPERM, 5, 4, 8);
+	avc_destroy();
+	setenforce_error = 0;
+	assert(avc_open(NULL, 0) == 0);
+	policyloads++;
+	set_mode(0);
+	expect_updated(1, 0, 5, 4, 8);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -367,6 +511,8 @@ int main(void)
 	run(open_again);
 	run(open_again_cached);
 	run(open_again_callback_fails);
+	run(setenforce_reset_fails);
+	run(setenforce_notification_fails);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

