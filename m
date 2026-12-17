Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531653;
	b=Z22p5plPI1/sYnqXo+oFqln14J2j/LluDcKLAx/idGAanqA+005dYxhS7SOtcljxcyrH
	 KE/Z8hbYxejMl8MjN3T2uUZ/57FyrIM0YuAnkIgaIyOeiRd+vUHMQ6+eJM2JKQXYEWnnC
	 HodQy5S9c34urqBK8A15eqd1/iuaOEtpbX0YKeDrwTeXVgeO5rJzDmFg5rPNbPQcZSu2v
	 PJSos/dHH1NzmQyjGAeVekygFQILcwNg8FaNz935FJQV1pzR73w4Mik+dpkFYBe53e6wt
	 YS2TljTOW1SnzuttL8f79anuOnP4lG5GNGZhE/XYBFJDbzv73EClh03oeFdDC0Kgp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tMgH9GAuRfIYnlrUnyUZbJUcY4ak+d0mUC7i1js6JwQ=;
	b=3KsUdS9E4WHpilwMTgXgY7bFsOxuCR3SGCx9iBal0zM2EeaBAK3z91VlNxGyGPQNpp+Q
	 eSDsH1AJrkZ5B6jzKDJ1EPFDAalI+GQA6ty0JA50Hlur5Rkzth3xjuP2oat7Y+VNbcIXE
	 i9/yaGrAXdZ5CNCVweyMg10XPx+ZsHLDoshfvh+Ep8RE3/O3h4tIZnq/6LFyLm/NIdVEX
	 qBTTN/GM23v1FPvjln05UO1vJ7K/MMKJtMqLbIkgBi1XbGm6ggQ+bVuxO1QZVSl7yI3lE
	 tgIMUxe6tjK3Est+gkn2Sy7SEXqRXnfAtRYClpULu8EQo7RRBJAoZssaHhPbLWih36Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKCpbTQj;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A96AE606A32F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A96AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKCpbTQj
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55ece5e9717so14342261cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531652; x=1798136452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tMgH9GAuRfIYnlrUnyUZbJUcY4ak+d0mUC7i1js6JwQ=;
        b=wKCpbTQj+xUV6yeoeMXtDYMFPU/AQv8yB1hh0egFje8G4e2ZRga1ydmaWM3wwKbbsZ
         mY8DvC4AiEGuzNyxPASnpMS6KLOI8ohT+rZqgFR8+fXynz9UOKEyhYO/IE/Kgx0zEEXX
         MQy210nH5CqpH38fB8k8q94fqaXGuwZ/PV4Jy+6t56uBbb+ymO4eO3l0zIwB4OnmsNPj
         bgZND6QXPBdqKHn2XaWJQigWNlYxhr1MV1zunFw5dvdMYK24yp87BHZXambndrAiOufZ
         6ml4aYm7CWNFeD+VcXv+tQnXdm4Rs5sRxdp7vzotAbEGhnfsKbxefmJve7Wplq7/HaFM
         0VfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531652; x=1798136452;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tMgH9GAuRfIYnlrUnyUZbJUcY4ak+d0mUC7i1js6JwQ=;
        b=Jt/BZVzgCNtIeltp4zcnFhABYa09O6KDoWijXjwcwTVweHalvhhuU8CdQ4C+qQH3SZ
         ggZ9vtAw7NNqNTP+KW2Jzdp9wa5iReDlK5j+amky3t54Bdzj2c8f3YCpJ3qeSBPSD2TQ
         aGFMHfaSXmVhOOALuzURxs9ltjoFX7k9QaHKrinFoCQB/cicq+3Ik8JE48e4QEsGqE0B
         FdMIZZ5Herq6BxrzkBTk/qskEG0OxRdpXX+9+WhKbyXhVObujDkZNOs9n0Hhf6XkY42W
         QolQw4d5NcLjrah+Lrccq9h4dpMRLmj/eFHO5u0wLCjQGpHbQTLKsByc6WQfNom14gKk
         EOow==
X-Gm-Message-State: AB4q+uHw+JoXa+/6Flz/Ci3hwEol/Adgsmt1ouo9JHmOW7RF2wzhPTp+
	5GeD6UDEaNLP2D/a52NoxuuIKi2wfd3RunsXkjk7qfvknJDJBvRgrCJBldyBs49o
X-Gm-Gg: AZFdTZd6j92MwLIvUQEF38NOqbCKIQZePT9JaQBJfB5eNvhdep9OuQLoQNjOJceurGL
	Uv68LnOzS6MGPOkEfw4lGV7/LbEJ+vh8zCEtV5urr2bstWCUZBj1uGU4LffJeOVS3iUHaKaUl8b
	9zFMMX9k7YGNMCyawSaqnONFYcSApAk9lv4S2MvJAWp0woiQFYWbG5s5z/gX3k2c+gi73saxswK
	+di3IkewOP4AEZupy9J244dJ76v5F3Snd4DkC5ChtzS/VSB+a9hJeMSIb9h5i6+AVHBKcqJqbCC
	wYA36cfvCYuyUCYX5y09WO2T6kfDmv0zHdrse8YcxgoWuEhOCRCfe7Lo55Uk4nVkzlml3V4GHss
	E5f25k+EqIUw26crl9fWN9AwWZU8/MMZ6MrkKMiibWS+qgkZCiUJ89hXC5OEqmkWt25+CF+/nY7
	13i9+7lTGGLPlcIdjIFDMzQ6Tu/tR8OHTT+hqLTj/b2NbrRL4e6GJfC7JGKaFWk8SP6GRmuTDn9
	7YRguLJURpuk6BfjlMioDyjXIvTRujDmG9VLHvfpe8YJQq9swaexYPBv18ImdQfjH78V4QAE+VS
	LeDWaKZKJ10b10aCsTXXIjwA9KGJeFoGVvVemwsNPBGl7ngyAz5KB7w8nIQY9iB5t/TqGVmMpOO
	2J+8o8+sf727DRfQnCgX4JcE75ZXy2qe41PbbzN/PX3QvZLS6nrLTlYyQ1R+nkvX6wUJ2F4c5Ok
	31An0TwOw6ANq0cmm0Wlw5r7IEWdLEsbTaQepdvHB+X9f6Gm+lCFwsXvw4QZigeo6ML0bz4Q==
X-Received: by 2002:ac8:5dcc:0:b0:55b:ccf5:c04e with SMTP id d75a77b69052e-56048c7713emr70330191cf.6.1797531651503;
        Thu, 17 Dec 2026 10:20:51 -0800 (PST)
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
Subject: [PATCH v7 07/13] libselinux: report setenforce events independently of the AVC mode
Date: Thu, 17 Dec 2026 13:20:24 -0500
Message-ID: <20261217182031.1937041-7-stephen.smalley.work@gmail.com>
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

selinux_status_updated() compares the mode on the status page with
avc_enforcing to find out whether it has changed. That is the mode of the
AVC, not the last mode that SELINUX_CB_SETENFORCE was told:

- With AVC_OPT_SETENFORCE the mode of the AVC is fixed. If it is enforcing,
  a switch of the system to permissive mode is reported again with each
  policy load, and the switch back is never reported.
- Without an AVC, if the program only calls selinux_status_open(),
  avc_enforcing has its initial value of 1. If the system was permissive, a
  switch to enforcing mode is not reported, and a policy load is reported as
  a switch to permissive mode as well.

Remember the mode last seen on the status page, starting with that at
selinux_status_open(), and compare with it. avc_open() and avc_init() read
the mode later if the status page was open before. If the system has returned
to the last mode seen since then, there is nothing to report, but let the
AVC follow the system, as before.

Permission checks are not affected, only the notifications.

Fixes: 05bdc03130d7 ("libselinux: use kernel status page by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/sestatus.c                    | 16 ++++-
 libselinux/tests/test_check_access_unknown.c | 73 +++++++++++++++++++-
 2 files changed, 86 insertions(+), 3 deletions(-)

diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 9302410a1ea6..b0b886dd0f51 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -39,6 +39,11 @@ static struct selinux_status_t *selinux_status = NULL;
 static pthread_mutex_t status_lock = PTHREAD_MUTEX_INITIALIZER;
 static uint32_t last_seqno;
 static uint32_t last_policyload;
+/*
+ * The mode last seen on the status page. avc_enforcing is not the same: it can
+ * be fixed, and it says nothing about the system before there is an AVC.
+ */
+static uint32_t last_enforcing;
 
 static uint32_t fallback_sequence;
 static int fallback_enforcing;
@@ -149,11 +154,19 @@ int selinux_status_updated(void)
 		curr_seqno = read_sequence(selinux_status);
 	} while (tmp_seqno != curr_seqno);
 
-	if (avc_enforcing != (int)enforcing) {
+	if (last_enforcing != enforcing) {
+		last_enforcing = enforcing;
 		if (avc_process_setenforce(enforcing) < 0) {
 			__pthread_mutex_unlock(&status_lock);
 			return -1;
 		}
+	} else if (!avc_setenforce && avc_enforcing != (int)enforcing) {
+		/* The AVC was opened while the mode was a different one. */
+		avc_enforcing = enforcing;
+		if (avc_enforcing && avc_ss_reset(0) < 0) {
+			__pthread_mutex_unlock(&status_lock);
+			return -1;
+		}
 	}
 	if (last_policyload != policyload) {
 		if (avc_process_policyload(policyload) < 0) {
@@ -353,6 +366,7 @@ int selinux_status_open(int fallback)
 	do {
 		seqno = read_sequence(selinux_status);
 
+		last_enforcing = selinux_status->enforcing;
 		last_policyload = selinux_status->policyload;
 
 	} while (seqno != read_sequence(selinux_status));
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index a6e60acf84f9..f279d1bc4b8d 100644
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
@@ -297,6 +298,72 @@ static void open_again_callback_fails(void)
 	expect_open("1", 1, 0, 8);
 }
 
+static unsigned modes[2];
+
+static int setenforce_callback(int enforcing)
+{
+	modes[enforcing]++;
+	return 0;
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
+/* With a fixed mode the AVC does not follow the system, but reports it. */
+static void setenforce_fixed_mode(void)
+{
+	selinux_set_callback(SELINUX_CB_SETENFORCE,
+			     (union selinux_callback){
+				     .func_setenforce = setenforce_callback });
+	set_mode(1);
+	open_avc("1");
+	add_reset_callback();
+
+	set_mode(0);
+	expect_updated(1, 0, 0, 1, 0);
+	policyloads++;
+	set_mode(0);
+	expect_updated(1, 0, 1, 1, 0);
+	set_mode(1);
+	expect_updated(1, 0, 1, 1, 1);
+	expect_updated(0, 0, 1, 1, 1);
+}
+
+/* The status page can be used without an AVC. */
+static void setenforce_without_avc(void)
+{
+	selinux_set_callback(SELINUX_CB_SETENFORCE,
+			     (union selinux_callback){
+				     .func_setenforce = setenforce_callback });
+	set_mode(0);
+	assert(selinux_status_open(0) == 0);
+	set_mode(1);
+	expect_updated(1, 0, 0, 0, 1);
+	set_mode(0);
+	expect_updated(1, 0, 0, 1, 1);
+	policyloads++;
+	set_mode(0);
+	expect_updated(1, 0, 0, 1, 1);
+
+	/* An AVC opened before a change is reported follows the system. */
+	set_mode(1);
+	expect_updated(1, 0, 0, 1, 2);
+	set_mode(0);
+	assert(avc_open(NULL, 0) == 0);
+	add_reset_callback();
+	set_mode(1);
+	expect_updated(1, 0, 1, 1, 2);
+	expect_known(0, 1);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -367,6 +434,8 @@ int main(void)
 	run(open_again);
 	run(open_again_cached);
 	run(open_again_callback_fails);
+	run(setenforce_fixed_mode);
+	run(setenforce_without_avc);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

