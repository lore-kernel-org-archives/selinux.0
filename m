Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452787;
	b=xcH4eybmtZ6A5J54LxnNe1C+ltjSgMpjLqh4C3RMuv3bZ6vwszdgrJ3Fu+eizsYVJMIl
	 A7FxPliuqS2d2rQTNkq82RGBjfMr3kCLagK5SCIld2JCjSuGGB9SuAAOd+evqKGZi16Gw
	 ozOgRqDcqppOQ02QNBKLHEaokh+lDaJlZcaY3+cV8RWlsiINVCdK/1SX9DVRXuFQI6AmD
	 Ew57TBE10Ul/gTkSWkH2uz+sEMM4u3YVJvpKhOaRXRpA6KCfmB/EXDpKj0C0SS1lukRD9
	 2ACDBEamcZz0erWQNXnX6VuZL1yNgN8QJWvAo2vQJC5eSVIFUOjPqxVOW0M06TojWxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=njWbwWFstPSlbDard0e0cZLVV8161i3LtTIrZLv0q6Y=;
	b=duKQXI6Df3HE81z9AoncplX6kkjkuzHxC5Dz5f24SE76TkYdyEUymiAR9okImMdoeQ8M
	 1uDI9AHFYMvgnKgsARWHg5jj05ip6wxA90q1pU+vKQQISLxP/L8KXW66RGgl+8aTkcayh
	 qEJcCQallHCSx1RH5qc+LGTmCw4wZGBj974QK9ly61muiybOTazpb0DDYeVYPg4PCHPnL
	 bZF+SWD+Yife8+J+m1sy7s3wPRb6Qyn7lBx5Yg0bDQJFCeN/VzCsyO25SfOfK4iH4TXHg
	 CzAbXKHmz/kLJ989lGdBXAbvOvSkBIITrtwuRMD1VRlnz0wtkQLRJDXXSiUhE/JeXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjLHMo12;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F2C606A6A8
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F2C606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjLHMo12
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55eafee7931so586501cf.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452777; x=1798057577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njWbwWFstPSlbDard0e0cZLVV8161i3LtTIrZLv0q6Y=;
        b=BjLHMo12EaB525m+VX5xixpV2s8b9TcCawR61GdJC33SHrKSlqP4tMqCeHI2aT58/z
         NyfkSXHqZlT2pfgNZ5olFS2yuF0f6PNj7uoYGOcahLlJOnkTocf7luboUdmqd+ETT6fd
         Sef+tAiDkwsmtoEQ7+I7dboZO5i40JJVExG8PEq5/G4cVeNFX4NE5j+qxTU+d4js4Sz0
         TNqzut6w5q2E+5lRzxoODyM5M6DoRd21yeoo65fOJW4sCBvQW9h2DbY0IOmpDYIFedzz
         3mLXF2tgIaE2V9afJ+uB13ajidkP8ZlSx1cDcRealid1VMmM/kYQ745Wu0i4vo2yxd1L
         Jtww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452777; x=1798057577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=njWbwWFstPSlbDard0e0cZLVV8161i3LtTIrZLv0q6Y=;
        b=Voogapmv1dKV9BKcz+WL6WwBSDRz0jZfgX86EQ9udibCQkbS+UUoZvNbBxJOWfEjkk
         Aeh7VrX0yVrzAx6Z07j/ObhFY3teRCqumkCMTW3d6Snu3QXk/aC/wW3rHltssEP4sZ6b
         2RwCU3yhag3eREFoCs/c7EnOyQookxIINLjygmN2tN1khYKDCEmbMM/wKobBkTB9gaJM
         j5z9yaWm2Ln6RKjLChQMsqSeOgFk0fWpND3xn4liKR22iHGkq6NpqdUNip4r2ziPqwgq
         x3dkt6UNqT5xGvcRpcI3RhFnaoJ837xmboSEV+alrzqrU9MO7Z+IRq6xVtwzu26JM56A
         z1+g==
X-Gm-Message-State: AB4q+uH8Q+5/6ZROHZTLoFH6jfR39qaULLu6j79me7pypPA4iPCoSGxr
	8YNo8QA8NjshQ1lJ6IMq62gHyNUT8qbvJsDGGtyVIGyVyasGmidwteTKhEbKFshy
X-Gm-Gg: AZFdTZe0VE8KxI5SLWzs7W1hPe7S3gEt+14AJBO4vz4UwLFjG4KYjwn+aY4hr9XC09n
	jyuqbjlgWgmV8sMk5devQcDR9OVDhskvqLTwc+cGSpf47jmHobxsDAtVNqzO6AzD+ar+x+DrF5x
	wIN45BAUcvpF1ZhURMFrU1ZTvWhRjFzdA2ShBwYqOkrPIxvaLp44X7Xgcu370oHZWJsk99B6OYS
	/HD5R9cFbsEIoVF07vFM4BAR81B5mJUjrCNaqo20F74REPPsOLM7x8MRZ5vL+qMS9Mw6YcQ0FEP
	wmYOLXjqSB7QbQMsTNXEfCcN42Fja3LQsUSsX/htWvpMgwz4a6Dndfvr75OjCgtCtsY64pPiC86
	1kfyeGwrqjeBTSck8yI0p/y0JfIN/RN/UvEuiU+t5ElWpO8PX5sKz0ExZVQCgIjwOH0MhFML0Ld
	bKAVtRjG93JkHnbotab5Be5yPLY7pweyMsfpXRl+7waesPIexHu8msPDaaoq9QmyuGsUshL5IVe
	cVX7GeXSa+AVqX8K+3Erb7nK494kjo6Esf7+iFk6FK/4vd+DIdP9Q2XVuPGKWDocqlPjfYQ4VNs
	n1acaBnJWGFyXKqz0s9F0iLsCLCHr7YB+OR+k93fJaHr4aSKiyMGfARbNtHU21L7oSd6gS+fzWQ
	p2762sKRdEDaZcCeTpc7KsL7CtzmI8hlM3lBdD2fbXjAItMbonHRFY6Dnl2zy/8P/VGbKuQaeub
	MnFIRM8ExCBlXyz8WPUVuElaUNinhKG4SvbNkKBbB2zwYeXJBGuVTejFgXH+z1aYE0ntdt
X-Received: by 2002:a05:622a:1651:b0:55d:846f:cae2 with SMTP id d75a77b69052e-5603fe01a34mr56553131cf.21.1797452776195;
        Wed, 16 Dec 2026 12:26:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 06/11] libselinux: repeat a failed cache reset after a setenforce event
Date: Wed, 16 Dec 2026 15:25:49 -0500
Message-ID: <20261216202554.1160380-6-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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
avc_process_setenforce(), which sets avc_enforcing and resets the cache.
If a callback for the reset fails, selinux_status_updated() returns -1,
but the next call finds the mode up to date and returns 1 without another
reset. An application that failed to drop what it derived from the old
decisions is never told again. A policy load does not have this problem,
since last_policyload is only updated after a successful reset.

Repeat the reset while one is pending and the AVC follows the mode of the
system, and return -1 until it succeeds. A policy load at the same time
resets the cache anyway, so do it only once then.

Permission checks ignore the result of selinux_status_updated(), so they
go on with the new mode as before, but each of them repeats the reset now.

The netlink fallback for kernels without a status page is not changed: it
ignores all errors of the callbacks.

Fixes: 05bdc03130d7 ("libselinux: use kernel status page by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/sestatus.c                    | 11 ++++
 libselinux/tests/test_check_access_unknown.c | 54 +++++++++++++++++++-
 2 files changed, 63 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 9302410a1ea6..33358f524a45 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -154,6 +154,17 @@ int selinux_status_updated(void)
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
+	} else if (enforcing && !avc_setenforce && avc_reset_pending &&
+		   last_policyload == policyload) {
+		/*
+		 * The mode is already set if a callback for the reset has
+		 * failed: repeat the reset until it succeeds. A policy load
+		 * does that by itself below.
+		 */
+		if (avc_ss_reset(0) < 0) {
+			__pthread_mutex_unlock(&status_lock);
+			return -1;
+		}
 	}
 	if (last_policyload != policyload) {
 		if (avc_process_policyload(policyload) < 0) {
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index a6e60acf84f9..857329c05080 100644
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
@@ -297,6 +298,54 @@ static void open_again_callback_fails(void)
 	expect_open("1", 1, 0, 8);
 }
 
+static void expect_updated(int rc, unsigned total)
+{
+	errno = 0;
+	assert(selinux_status_updated() == rc);
+	assert(rc >= 0 || errno == callback_error);
+	assert(callbacks == total);
+}
+
+/* Likewise if the system has become enforcing. */
+static void setenforce_callback_fails(void)
+{
+	set_mode(0);
+	assert(avc_open(NULL, 0) == 0);
+	add_reset_callback();
+	expect_known(1, 1);
+
+	callback_error = EIO;
+	set_mode(1);
+	expect_updated(-1, 1);
+	expect_updated(-1, 2);
+	/* Checks go on with the new mode, and repeat the reset as well. */
+	expect_known(0, 2);
+	assert(callbacks > 2);
+	callback_error = 0;
+	callbacks = 0;
+	expect_updated(1, 1);
+	expect_updated(0, 1);
+	expect_known(0, 3);
+
+	/* Permissive mode does not need the reset. */
+	set_mode(0);
+	expect_updated(1, 1);
+	callback_error = EIO;
+	set_mode(1);
+	expect_updated(-1, 2);
+	set_mode(0);
+	expect_updated(1, 2);
+
+	/* With a policy load there is one reset for both. */
+	set_mode(1);
+	expect_updated(-1, 3);
+	callback_error = 0;
+	policyloads++;
+	set_mode(1);
+	expect_updated(1, 4);
+	expect_updated(0, 4);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -367,6 +416,7 @@ int main(void)
 	run(open_again);
 	run(open_again_cached);
 	run(open_again_callback_fails);
+	run(setenforce_callback_fails);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

