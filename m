Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268315;
	b=egidXZaM8on5M9qIV7kztmtofCc83YhpDbKEpZQN2J5Y8ELvHhYOSpEsc0Lw3royR6Q6
	 Lc73sXJQ5+0B3oxK7xCySD7atfHiIsQiJnblVXqf/NF+2VMNtkkMkTE1il3Os665udzu4
	 Rsa1JoYwkEhbiw9Ks/cjpP3swHNMKDS10gYYjVfeFqYF6yeEDEiWfVVnfXVKCd+e3h7vF
	 B8cLDSmY8meGvueqPVGoo1WpGQ26zwIU5kgMXpLVoBCibMeo5x2m1a4qnajDpyUtXau5m
	 GIvpg/U5sNwohKiNz1fqp4E8TjoLfO7CPA2kGD+h2yOBxM0qCJe+sB+5qYIVgN+CrFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zmaF0cY+3gpB8FaV3Q5DI2iTPl/JReW60a5IRO0PkUw=;
	b=WiMhkbDCAB2UkyQO4ZD+/3mSCLbJ+yxjDTHw8Ds+PGoT6q3RHYxVvqpUKMhIIvIU+bUx
	 4sxBJy+evF984nxxHvhkcSkbafTYAIDX9Go1jJhXigcgHTW5ceH3yUuUR/ICYapF0WQXD
	 PtWOVsYRZap5mhM5B0XGh8tRjdqLhsqcvMNf1HharXumISXyjI7uywB1bKsWIsTiFgxH1
	 KrxyHn35EkZYr2+pAIWXgu8LW26gh8gkXoBvuySQ5bVGKsF/sSF/HrQLCwB/13WLjuVrb
	 gxt6XjWVgcGlG2kIRX/iGL+h/Qw93GRQ3xCLSKE9mq9RfzEv3JCdsCBqdSFrPLmscAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+t04g0N;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0982606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0982606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i+t04g0N
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-94b067cc4bdso241095785a.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268314; x=1797873114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmaF0cY+3gpB8FaV3Q5DI2iTPl/JReW60a5IRO0PkUw=;
        b=i+t04g0NKNd3DKrXrLOEjQdlsuIut2QuXXPgJytvlon8/IGgd5BkjggkDyiQrTF+i6
         iSAkjLlFLW1EPmvE+Jp882baUejEajyn2VLaFkLQBJfgBlGPgiEBmQB20uV72vkjEkTH
         TuM/5DxJPXlXZ8P6iBwHvTXkqsW2zAFP56S3N0U+zgld4W3kh+vcyB2L+PYiW58ECiv7
         h5vG9rSat0083lofmR10IZfAnTTrBj08ykAuRubePsTp+B3451ikY6XrHqhXxGON8EoP
         6ZX3FFoiUxdrEQTQmogqJYxk/meuFoZreuhTHzhOwSamthq0fFxXwRcj2uKOPJ00fqQK
         zrOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268314; x=1797873114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmaF0cY+3gpB8FaV3Q5DI2iTPl/JReW60a5IRO0PkUw=;
        b=keT2/jwuC5rUSjhtgBgrEdnliPV1QTQMC5TztiRYwtsivumWdiWeiPiYvYZ4nZ8d6R
         Necl4CPsaxTk+wtrWcVzBdC8WVN0a0Ge1KXZUcnbKMF9oZOIFfw05UNPV7DGpFcJDy0d
         WBMnE7nGHVtUbcEtq9+0Yg+scx6PsqQJS4Vwta6kcapZ1eQckA2R76jEWluLxcoF+7ab
         yRi/CY07lQwGIYCPeu83UzdrBNlt/CRKcRYk4QkdcTrerlkIM+ZvAUnxHSwcBv335s/Y
         DDM2Xn3Ty5GyRNjCRISJNqlH/mzqLLdyI8uKUAzHxATU5VML930WFYeSFIe3eJ9HOuHM
         dGTw==
X-Gm-Message-State: APuU4Z/w7cL21UPD0N+ss/WNsLBSHgmMBmh7J4cfqgWyXEDG/DJUjo1+
	4hFulJiOIvjp2XGh5EjIdPMLWhv+eE7oidfNFaukVZP1w18WgCD/9qy0ZVGIApuk
X-Gm-Gg: AZFdTZe8ixwAC3bhd+NQ/xHvV5FjOnNu8Xol2Bynx6/oJHtoE25llnqmGGL53z+aBWe
	7eN/30pG+1kS1sKUEdxQjcwNAVJM7BVepUaBCgrEDpCURNacB6kpocPftPan428v22v46U4yTA8
	s5NTBlJD2bHazNWeULxdfI1bRicE9wRkVvhL0PcTr1/bheSjib/kPX3yNy35hV8bv/H7/bsWKUe
	RLZX2UrRX4Ku4t0SpMF3zEHC5VSIPm1nObyqAX4wnTCUmSiuF/cZffuhdy7AUUyyO8Bk7AkIRAK
	CpfQ61c/hbasBV6uCvVUY1ul2JmEu12eaGSa9bGn4XZnWw8wp5qsh2NY3Z+rNLLRR7lk6DNChjl
	O8kEwlV+dE3lJSPzwZg/tCqX/QSMk6ji85xdJHDjdxFZPN6TGrQEfZ9OnvO7NsxyC3l2qsIs9gp
	l7Qr3CiD4NkGo+0ldoqcq/V1PiisfzFzgZF6+r/dykisDubf5KL6bb1ifNqnHneDxt9HhOP3dik
	sRD6WXXUxgb0lncM7d+/CiNLRm4Iv/yc43nlbkNuORPU/3fxkynhcONweu1GlB8AvjisLnI7ezM
	ksZ4CtZvgB3t7Z4gJ+mi0xyyRaiC2FPGMqYdDLhwn+vZPVIGLKASBO10jD4GB1tIkQNvRUMgGGj
	Ad+c54tvgC8724r+BYcyyiQHuik8kVpU2ivVcKWUUPR+tfJXzhSOFNE2YK4LhCHMlAeyuI6k19n
	EgWp6/FevadfIyVDDBsHvj/o0ATrTS+NQejdKxP9NdJOgYZAtm4xcaIaZ12CESuylhpevUIECK0
	eRbE9QAB9PXVxTCqg==
X-Received: by 2002:a05:620a:371c:b0:93c:c96c:a5a8 with SMTP id af79cd13be357-94afdf08101mr1536844285a.53.1797268313852;
        Mon, 14 Dec 2026 09:11:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2720a95fsm436367485a.8.2026.12.14.09.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:11:53 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	bsloane@owlcyberdefense.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] libselinux: use the caller's and the current enforcing mode for unknown perms
Date: Mon, 14 Dec 2026 12:11:35 -0500
Message-ID: <20261214171135.185986-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

With "libselinux: Allow unknown permissions in permissive mode",
selinux_check_access() allows an unknown class or permission when
deny_unknown is set but the mode is permissive. Two cases can get
that mode wrong.

First, an object manager may call avc_open() with AVC_OPT_SETENFORCE
before its first selinux_check_access() call. avc_init_once() then
calls avc_open(NULL, 0), which clears avc_setenforce before
avc_init_internal() sees avc_running and returns. Later checks then use
the system mode instead of the mode the caller chose. If the caller
forced enforcing mode and the system is permissive, unknown classes and
permissions are allowed even though deny_unknown=1. Fix this by not
calling avc_open() again when the AVC is already running.

Second, in netlink fallback mode selinux_status_getenforce() returns
the last mode seen on netlink. That value is stale if a setenforce
notification was lost, for example because the netlink receive buffer
overflowed. Add an internal selinux_status_getenforce_current() helper.
In fallback mode it reads the enforce file, and otherwise it uses the
status page. Use it when deciding whether to allow an unknown class or
permission.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc_internal.h |  1 +
 libselinux/src/checkAccess.c  |  6 +++---
 libselinux/src/sestatus.c     | 14 ++++++++++++++
 3 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index a187ad171fe9..04c74a99179a 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -36,6 +36,7 @@ extern void (*avc_func_free_lock)(void *);
 
 /* selinux status processing for netlink and sestatus */
 extern int avc_status_is_open(void);
+extern int selinux_status_getenforce_current(void);
 extern int avc_process_setenforce(int enforcing);
 extern int avc_process_policyload(uint32_t seqno);
 
diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
index 8f8739b58056..c598966ab3d9 100644
--- a/libselinux/src/checkAccess.c
+++ b/libselinux/src/checkAccess.c
@@ -15,15 +15,15 @@ static int avc_ok;
 static void avc_init_once(void)
 {
 	selinux_enabled = is_selinux_enabled();
-	if (selinux_enabled == 1 && avc_open(NULL, 0) == 0)
-		avc_ok = 1;
+	if (selinux_enabled == 1)
+		avc_ok = avc_running || avc_open(NULL, 0) >= 0;
 }
 
 static bool allow_unknown(void)
 {
 	return security_deny_unknown() == 0 ||
 	       (avc_setenforce ? !avc_enforcing :
-				 selinux_status_getenforce() == 0);
+				 selinux_status_getenforce_current() == 0);
 }
 
 int selinux_check_access(const char *scon, const char *tcon, const char *class,
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 6a320cb65dc1..9302410a1ea6 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -204,6 +204,20 @@ int selinux_status_getenforce(void)
 	return enforcing ? 1 : 0;
 }
 
+/*
+ * selinux_status_getenforce_current
+ *
+ * Like selinux_status_getenforce(), but in netlink fallback mode it reads
+ * the enforce file instead of returning the last mode seen on netlink,
+ * which may be stale if a setenforce notification was lost.
+ */
+int selinux_status_getenforce_current(void)
+{
+	if (selinux_status == MAP_FAILED)
+		return security_getenforce();
+	return selinux_status_getenforce();
+}
+
 /*
  * selinux_status_policyload
  *
-- 
2.56.1

