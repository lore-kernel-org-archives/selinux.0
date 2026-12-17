Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531653;
	b=Lnv0oaRHgtO831Jb4pG7QRBY/B5QOAB6qnXQkPu3k3MzAlXiPJbNvSOv1JtF/j65QscC
	 BFJfptYSAgpgJiAM1bPy/pMyXM6PeZP5tDoAzSsQyxtTHDC+55uq9rWRaU1GgzO094JEg
	 mDb/o93f3TFbb6kZLQF8c8/+/+73UpdKaZBrWLmqSNV1Q0Yc8HsurSRADVInotmdm+dnH
	 aKyVI3fYj9YeJKsJkYOajMA6l6i8D4aFmpCrhavJ/LGQccmM/Si1AEVe3TcQcg8aNmbDq
	 H+2LKpYff8L3NZITy4kxUK58m2QCRiAyOZ0IHWL9bN0Mug4XZ3GYOkl7BdaVkaJAwoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jMyhihIWRXYkT4kQ9eBXCNuxW5Nzi0mFYTqMqjE04BU=;
	b=mqKKW0KtYJHllVZvmVNM4ZViMfT/D51PkB5eVntx6Z0L1gm6e4WTCViH8n7YBk3ssOLh
	 pQ+KKKzx7Z+DKx0pCNLsZWN3Olm7IlBVg3HhoQinz6M4PZY+SH1709ALn3bKW44QJrzVs
	 rEeBfE8x4tfjjqBwOGmRzbUIRYLrTti6Fx9BQp1C1gcVtovHWTv5ZOB3SMdIOi3bDCk+t
	 FJbCE7W7HfPaEy8EjGLusbWdBrKT3ayImiz//NcFM3wGNGle2TOXKYp+BM/HCbX+heTJS
	 I2eKlwf659Fmf7+aeWmvfCcJcUGE/a6ngX0JvcXgh8InoKjfWJjNVhJF30ZKneha7wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5ChOoP8;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED4F606A329
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ED4F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j5ChOoP8
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5361e313e63so11222141cf.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531652; x=1798136452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMyhihIWRXYkT4kQ9eBXCNuxW5Nzi0mFYTqMqjE04BU=;
        b=j5ChOoP8Pg0DcjP7XEvVM2wl/YQQ1eRHplUOKAI/CSy0XQsBrlQ8fIGXsqLyJFQWQJ
         oEHm/6rTRt00ETKtptCVA+nqsj+dSASDNF3qrpNNQaLK2JJUG9a2/STHyskvR9vzIMFl
         9kMXPTkkNDhUVOkQYr8kirGqGJMQ/LEksc+768d8SUoLaBgiLLvb8om3iq4mfl1Cmqg2
         gz8MAed5ltcuv2ptUcLRzpJZqc5SIepwJuc50QEDXIbV7CDyaDrRg+mOzHg7TiFI8Lhe
         JAuj37tkX+jTrvqzfTowK6nk337nQ3ZnRRN1a2/Ef2uOC30Jg+ROYBgwLvFC5H5t6FF1
         Ytuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531652; x=1798136452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMyhihIWRXYkT4kQ9eBXCNuxW5Nzi0mFYTqMqjE04BU=;
        b=wRe6ioFgaws+C1dAaJiVJ9DabZuILKDr4mYvB9B5wmuVTpELNMLl4WDsfr+HV3Gml9
         mjoPOMfUHpQ87y9P87wqOBpILucyU3jZki08bNztKE+kKjKo9T8L2yGIbV51C2GKxNcL
         D0+t+RH0yIXwmqaC91cs3ttw5J6cGydEsO2PE7FSgGPU2Clm97ecKAcjZKhFD0Qrjf6y
         Mo3+Hij3ugEpfGfnZR53OhrMIrz0hIIPCDKIkeADBiM+akhvVJWUWNK1tdWMrXROrMG6
         UmhHbk6cTdf6iPkX1GFHR9Ms7hzJGiuYUtAdmujYo1hGPutU6oq+qgkLOyxikBmh7Vya
         G3ow==
X-Gm-Message-State: AB4q+uH5VFCOrIoeljD1e7WZsBpQ6TONtEoB4plwRRGJVeZ5VPcUInnB
	PSGBA/SdkSw61yLq6dUSl3WDEqx/8HMRGi56ffThvvaq1LWypCbdlMaSOi8o+uYd
X-Gm-Gg: AZFdTZdJ6a3UqBF1i0iIsSJ5JhT22PX555gf/k+d0HQ4ehfEu+CAisk/LE+IvvQhJtI
	Selzrq8ZmrInvzGafXUG+AcXzCJXI2H7lE6qJttHoWEiHysWQ3TCaodJ7uBWeF2obqcjMAnroex
	AjepZEUFSQHB9QgRw7l1JIVhKbiERmOC/g8WM0y17uNy7oCP/9w3CmN5a4M+8+S6s+kKUn1RGiR
	i6VpGxvbHBNLbhbMPBEc2HbBEcgrq0MeXpDs9bHOo2j/XgGNjcu2O+7HlCVd4OKCNNk/gXHAw6v
	gm4qbe045uwgDBreXQjEChQk+iLBqeUgyR0/1wR/tBfAxtpiDT9aLqCeAh24RyHygxjepcYW8mk
	xtljjPzmu8dRn2FBCSAL1p53eDxYAYxsw+zTbskOyUH68IHeXCwQ3zEkkjoY8o8lUm+gPxCaKDP
	XVLhXBLkjB3o23ECS252WMhxCpay29BNuC6BBPUQUwSaJLBIMEe+PPr/sS9Y0rYEQ9KDvSSf33P
	5CJuvhTub02ldz4MW6QsLtPp65JZpAsJTwUJYxw/s7BGCtFlXtVF4DSpcte8iAj/x8GrnCbGcvK
	iGGDdbA5jUxzJx2wkhlwlsZTZrKnplHPlresHL75RlLlZDc7PsoFgXwt0ehvSbQSV9rxZTyoGN7
	gTarMpKl/ZTmeO8iTHAnjorwBUPp/t48wQLt+A6Jt3Zo7i86vZpVSpFscTJ0EkVyyNBTp/Z9wLg
	cbxxhZNbBKnAUvHNUYID432H/3IjFM/Ud1xc30xFdKSdcDgZNFavkUFuoM0bYJ+SDKOokl
X-Received: by 2002:a05:622a:30c:b0:560:2a21:b90c with SMTP id d75a77b69052e-5605af86dffmr5935231cf.68.1797531652245;
        Thu, 17 Dec 2026 10:20:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 08/13] libselinux: repeat failed callbacks for a setenforce event
Date: Thu, 17 Dec 2026 13:20:25 -0500
Message-ID: <20261217182031.1937041-8-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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
 libselinux/man/man3/selinux_status_open.3    |  12 +-
 libselinux/src/sestatus.c                    |  26 +++-
 libselinux/tests/test_check_access_unknown.c | 128 ++++++++++++++++++-
 3 files changed, 160 insertions(+), 6 deletions(-)

diff --git a/libselinux/man/man3/selinux_status_open.3 b/libselinux/man/man3/selinux_status_open.3
index 558d1b158639..fdc8766fd229 100644
--- a/libselinux/man/man3/selinux_status_open.3
+++ b/libselinux/man/man3/selinux_status_open.3
@@ -109,7 +109,17 @@ callbacks (see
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
+nevertheless.  The netlink fallback ignores errors of the callbacks and does
+not repeat them.
 .BR selinux_status_open ()
 and
 .BR selinux_status_close ()
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index b0b886dd0f51..3bda694a36f2 100644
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
@@ -44,6 +45,8 @@ static uint32_t last_policyload;
  * be fixed, and it says nothing about the system before there is an AVC.
  */
 static uint32_t last_enforcing;
+/* SELINUX_CB_SETENFORCE has not been told about the last mode change yet */
+static bool setenforce_pending;
 
 static uint32_t fallback_sequence;
 static int fallback_enforcing;
@@ -156,17 +159,17 @@ int selinux_status_updated(void)
 
 	if (last_enforcing != enforcing) {
 		last_enforcing = enforcing;
+		setenforce_pending = true;
 		if (avc_process_setenforce(enforcing) < 0) {
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
+		setenforce_pending = false;
 	} else if (!avc_setenforce && avc_enforcing != (int)enforcing) {
 		/* The AVC was opened while the mode was a different one. */
 		avc_enforcing = enforcing;
-		if (avc_enforcing && avc_ss_reset(0) < 0) {
-			__pthread_mutex_unlock(&status_lock);
-			return -1;
-		}
+		if (enforcing)
+			avc_reset_pending = 1;
 	}
 	if (last_policyload != policyload) {
 		if (avc_process_policyload(policyload) < 0) {
@@ -175,6 +178,20 @@ int selinux_status_updated(void)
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
@@ -377,6 +394,7 @@ int selinux_status_open(int fallback)
 	 * is processed rather than taken as the starting point.
 	 */
 	last_seqno = seqno;
+	setenforce_pending = false;
 
 	/* No need to use avc threads if the kernel status page is available */
 	avc_using_threads = 0;
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index f279d1bc4b8d..507a16fc7fb3 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -298,12 +298,14 @@ static void open_again_callback_fails(void)
 	expect_open("1", 1, 0, 8);
 }
 
+static int setenforce_error;
 static unsigned modes[2];
 
 static int setenforce_callback(int enforcing)
 {
 	modes[enforcing]++;
-	return 0;
+	errno = setenforce_error;
+	return setenforce_error ? -1 : 0;
 }
 
 /* Expect this result, and this many calls of each callback in total. */
@@ -364,6 +366,128 @@ static void setenforce_without_avc(void)
 	expect_known(0, 1);
 }
 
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
+/* A callback that fails for the reset is called again until it succeeds. */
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
@@ -436,6 +560,8 @@ int main(void)
 	run(open_again_callback_fails);
 	run(setenforce_fixed_mode);
 	run(setenforce_without_avc);
+	run(setenforce_reset_fails);
+	run(setenforce_notification_fails);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

