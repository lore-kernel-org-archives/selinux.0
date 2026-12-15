Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365397;
	b=IV2gPN7d45NfgmY/SHOxsDuaM2SvKmJuZwo6E5i5tK3FIaVVQJANeoLf1DWwLv4tYIlr
	 aN4bUNQoSe+3M7PDdchghHQQuKTRPcfGfUgir+ehH2olpMN6ahSlopKBHd/pzST2AF1UN
	 0x3aycc9CBGAzMvK3IxLN9g9k3a9DFO++8AJ2eoWsNQl4kjN4/vmjZ7+UH3hptBG9HwJU
	 aZJVWo4gJ+iXIK6uc42eCa1u0AvCzXIUAYvX4My/OnXfR7uWkktSwvNbdjIuNTrJffWsL
	 +6W20jhrOMeA6qp5Mw7mPKZJ3fXeiVsp6gZggxD37QY3RD0nku1O9cJ91gfbm/8C3sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
	b=OXd9hj4nrxRzj8eKrj26kSLwxdJ6UKi1OZygKWblV0kBp2oQSJY91Qox10Kqo4/alnCa
	 69ETL/rKGI0WUCRX286L0liC327MaH0yJMeHVblmH1VZ8S3ZYo30VGv9EG3FS8JCCDldo
	 9XhKHPMU16+ZV4insIEkIZVx9aYt0EOdb0+3aAdDx+tZ5AdhknmwKUAN3n4FlPktZ0GyO
	 aQwUZ4MGPlDjDoyKYYxc77liEfBxj3XSRF8DWybVzBxpmlWsW3oLpf/HJLGF8W6CgkoTK
	 sT6Ogxe710Js2JwDhYjvqBXCisgFeLjxMTxZoIOZeuI8gh53Lg5p7lzXyAa5iJxz61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG8d20KU;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD2606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9CD2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oG8d20KU
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0361b7cfso113539085a.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365396; x=1797970196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
        b=oG8d20KUsJUxTJyo4skXRx3zZO2xMbEvZxMUlIqv9uMEhOBnBUl5KDIKKSf8KOYm/t
         0St6xgQ9sz33gu29hENW0c8KovSpjiWWE9UagezF3G+3eHX4hlaokd4ufvaPcMrpluFh
         7acWS6DmT//0mQ+Q6Rnd/vaOGUXk+DAmUj4/COkmXeU4J5ircq5hFSWsPwG3fkOVy1+b
         JrVnxVynX14y9JjmaFHV+XJrv0fUB5pY8UmvoEzfmcpiwkdwFtZSfwVpXkErU4i8MXxC
         oXRkHSKVazvcVXEUMk7C7OEnFDcBbjDsn7VBxeyuIV7mUZ3LiTRa2sm/ynzDP4GwTkkj
         6Uvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365396; x=1797970196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXLOSkpp5fE6qfyBAjXrkbdRKNyNL7Dm8Uj8mogWkH4=;
        b=QSqzkakec8KQKf7CPn+WvskiU6+pLgz1pr/rEb2x4WNM5pcpvue2v6duUDiG3uScRA
         UakuhjYUxlBNyObBgqcPu5OpNhOkMHTOaRx9Jf2Ic4ROAXUEU1pfrIBxENMQGXITGkuh
         SzL2GaOQq4Ycs6bXJF1TnhnYpMkJLGqgVQ4n+u2NZQj9idDpzCn7eMpcLQ7KCEu8lsjv
         CSxTkf6WbatSFz5UGd7iEbwywtWC2BpZ/wWTTSxpxDS36smJ4BURxvAxlR4RWmBZ29lp
         vuW+/E+dy8kykYyYdAYRYHpG9MNxz6orj8+xk5N7kwMgKnkpcLDZzbXJnQI9G59hTKT3
         dBtA==
X-Gm-Message-State: AB4q+uHmoNP6HbULnaHdNznmr3KyHjkDgC/vg1uQ35xa1FFPkWwyl4Go
	T2VcHw4PwPxy3WOwkdfI86PBGBt6dcqzTq8kLjINZtu1aQ+irNS9Gthtv8/iLKUO
X-Gm-Gg: AZFdTZcCmACdAeXFLGuTVsFlAw1piZXVK4hf/wTQ2TaHeDeaRIbL7vOtjvoIEfQ3pTq
	PYGlwK2ZPHOSsg9DNy2XMUq11wldyaFyDSYq9/ED+Yn+l1YogyrsutTEWV5F5Yeunby+o7UoI5z
	olbiq0sNbZmdqcbmpRJLlFJVHKur//7K+gK4qe2o8cTFZF5QcaONccCBZTEwE8I7hEm+CdlYQRG
	95xPj27EpysebzHX7FrB7Xl5KCPA4EAN2GRRwu/IfpVLtlmGEhhT3e/H8S4JqvDlWh36WGRI4XF
	mPc402yBMTO/AddZgY+8v0Z5ho0Durs4EMlHHArH2V+rJQ53m2Eiy4f2C7JScEqd5u9UkpvFeq0
	i9x+vgD4o42K0n4+8HIKy0OMiI6sdlcS0qFWtOTU5M2gU75ceRGlIqJQxMnZJHysYK0RCIhFX3Z
	grPnopCPOQiolrLV3Ejyhy/CjKdpk6KbW1bVdVOaCJ/koD0oE5OcCArg0BFhRFTqDp8qRaKDVOD
	JWVjV6TWZn4WUYe23c0oVe+0ECy/xFDIBXFBCwY0Hy211zVJrDDg8PNQKjqZ0AAcggdJVURndwd
	W+xAWTf/X/tx5GytbQe5s5eHmzkUoQhLz75vV6cMreCLkguM66QVYH6nuhhNdB3oYl+SFhER8iD
	Q0NjApLN62FmLvqQk40NM4ztkWz+U71zTRsPGditdjPVZivGlmHDW5X+whaPYtb3qCgtCZH4Xw5
	rNvlpRWMf63JPbGeisiX7eXdcKHOYtv5pfwrEFPCYuZEvSAYlryQ+cxp2eHtRihsRCWjK4
X-Received: by 2002:a05:620a:2a0c:b0:93f:633b:ee1f with SMTP id af79cd13be357-94d487a025fmr49356285a.28.1797365395705;
        Tue, 15 Dec 2026 12:09:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 04/42] libselinux: honor permissive mode when the passwd class is unknown
Date: Tue, 15 Dec 2026 15:08:59 -0500
Message-ID: <20261215200938.397364-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

selinux_check_passwd_access() and checkPasswdAccess() allow the access in
permissive mode when the policy denies it or the decision cannot be
computed. But if the policy does not define the passwd class and
deny_unknown is set, they return -1 before they look at the mode, so the
access is denied in permissive mode.

Go on to the check of the mode in this case as well, as
selinux_check_access() does since commit 0d8c770ad74e ("libselinux: Allow
unknown permissions in permissive mode").

Fixes: a88d24522fe7 ("libselinux: selinux_check_passwd_access_internal(): respect deny_unknown")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/checkAccess.c                 | 19 +++++++++----------
 libselinux/tests/Makefile                    |  2 +-
 libselinux/tests/test_check_access_unknown.c | 20 ++++++++++++++++++++
 3 files changed, 30 insertions(+), 11 deletions(-)

diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index c598966ab3d9..b0e2579b10ed 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -92,17 +92,16 @@ static int selinux_check_passwd_access_internal(access_vector_t requested)
 
 		passwd_class = string_to_security_class("passwd");
 		if (passwd_class == 0) {
-			freecon(user_context);
 			if (security_deny_unknown() == 0)
-				return 0;
-			return -1;
-		}
-
-		retval = security_compute_av_raw(user_context, user_context,
-						 passwd_class, requested, &avd);
-
-		if ((retval == 0) && ((requested & avd.allowed) == requested)) {
-			status = 0;
+				status = 0;
+		} else {
+			retval = security_compute_av_raw(user_context,
+							 user_context,
+							 passwd_class,
+							 requested, &avd);
+			if (retval == 0 &&
+			    (requested & avd.allowed) == requested)
+				status = 0;
 		}
 		freecon(user_context);
 	}
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 29eb975ad63a..7b4e9fba2529 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -118,7 +118,7 @@ test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
 test-check-access-unknown: test_check_access_unknown.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
 
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 891865b48646..21881a0416b2 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -17,6 +17,7 @@
 #define TCON "system_u:object_r:etc_t:s0"
 
 int __wrap_is_selinux_enabled(void);
+int __wrap_getprevcon_raw(char **con);
 int __wrap_avc_netlink_open(int blocking);
 int __wrap_avc_netlink_check_nb(void);
 
@@ -28,6 +29,12 @@ int __wrap_is_selinux_enabled(void)
 	return 1;
 }
 
+int __wrap_getprevcon_raw(char **con)
+{
+	*con = strdup(SCON);
+	return *con ? 0 : -1;
+}
+
 /* A netlink socket on which every notification is lost. */
 int __wrap_avc_netlink_open(int blocking)
 {
@@ -173,6 +180,18 @@ static void lost_notification(void)
 	expect_unknown(0);
 }
 
+/* The policy has no passwd class. */
+static void passwd_access(void)
+{
+	set_mode(1);
+	assert(selinux_check_passwd_access(1) == -1);
+	set_mode(0);
+	assert(selinux_check_passwd_access(1) == 0);
+	set_mode(1);
+	set_deny_unknown(0);
+	assert(selinux_check_passwd_access(1) == 0);
+}
+
 static int rm(const char *path, const struct stat *sb, int flag,
 	      struct FTW *ftw)
 {
@@ -214,6 +233,7 @@ int main(void)
 	run(fixed_permissive);
 	run(open_again);
 	run(lost_notification);
+	run(passwd_access);
 
 	assert(nftw(root, rm, 8, FTW_DEPTH | FTW_PHYS) == 0);
 	printf("unknown classes and permissions: %u cases passed\n", cases);
-- 
2.56.1

