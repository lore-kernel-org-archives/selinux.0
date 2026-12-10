Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933430;
	b=rBDef5YvXopx1Yk0LTmiuficgRUqzRXbD7SpszhouOk8TyQXlAK1CXucW+8rvGBpi9l1
	 EPJEIhY61fgN95UnBv3FZf9J+iBN8iz3QUY91d10oidKa+KOgEklumJtS4H66HJyC7n+q
	 ptbSYE1GJV4+3Wa7SDXVy6p5eO4CsCvdLMjZEMRwCdaQBG9pzylK/be4uT1mAWbw6hBDf
	 oUSI0aaTsQkkKOL6szZYqH7OAzGFJGrCdbtDGv+kd0D0xfo28CDZBqhLqnoxkCDA/hquJ
	 jp+FjWB/hU1+siZ6OlqOSiOY43AhA8ht97g2EixVhA8iHo8diuW54eoXAUoe8qUZWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K5Fb8viaSz3RC8IqpnxU3Lu02+Nuo8zDhQkLUpFTGE0=;
	b=l9Z8ROZR+4DnMTQeURYhi1TKeW/epQWSygi6EoQDst17OKzPPM+np8wo6iNsGcZiaL9p
	 SVC9xlMzgG1x6tx8ROa3xdYAXrJ9hd+wmV0NGNbVPOO4oB/h/G8v5U5LOISrz84cfjJGe
	 n5Qp+0yy3qItviaWbqIqg1hzWU8MO5nIKn9iu5SE+7UYWsix5WCrpBpAX+o5JEATP5Dk0
	 PVyhjpikW95HMMuhm6jTECs9fljkvAyqWfLWX6aYeaNel5yqNQw1TA+OHrC4cnNAWlnMR
	 YfxxfCU9H8bu4h/2n8hdi+j31ANdF8s1+4yOXsukPpzpG77KPIbf+5qok76U1K0NgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo2rlCmq;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BF1606A33B
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BF1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uo2rlCmq
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949680e6d83so15632085a.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933429; x=1797538229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K5Fb8viaSz3RC8IqpnxU3Lu02+Nuo8zDhQkLUpFTGE0=;
        b=uo2rlCmqu1x4tmYXSuSMyEb5b2OfP8E40YP0RVwpxfQ9cTCyZJ+DTXBltpUTaYRO1W
         48uqwCTJlWhlxV4idafnadyTekIjJnyz/f1fgXqYvItJHzJkuf+507oH03nnmv3Y/0n2
         p6BIDJBthTzeRspsbCEtsltAVpV9fSuHIWyxBUvSQtX0tiSCOTJIRMYeVpc+eyu0/oxR
         dlDqJDFzZ70aA+hHemwJBuXqYgpQcEB9xC7WNm4n5rP18hAgD03EdmHlOJHFgrCxAHiG
         h8eIckxEk+p9LvyoJusCqV2oIrVZ4Ecy72n/xpZlcBU34ILsaC8FG7Tpw28KClKm9ijL
         LNhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933429; x=1797538229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K5Fb8viaSz3RC8IqpnxU3Lu02+Nuo8zDhQkLUpFTGE0=;
        b=VC0v2GIlnlHYY1Ozo/Eo+ufikImUZUthMiI0Hkd6TmkvUzWYPrdM2FZEg3RkHfoKC0
         ri9cs5i29m5KQbpm9k/Jfko40MtJ6AIobNBFWRvpi+UMktbj/uSJsQd56U94r+h5VcOW
         xcEXdgEmCcq30avPAspRk8ojf/vkdU4e7U6MHAaFWpYhe1yX8nNW8XzI+rVwMeg1eMOO
         l3VvSSEZTzICJ9+R5UyDtij2CCaUYb6DOYRwlmO59BQtYxVzne1AhIMo5zZy7Xv/xjKQ
         9fKLRkpuW8Rm8atdGwWTSJT7Pgad28FqQS89hj3kMbdSWOGv4qxAThgTufi+S9VH7Vup
         qfWg==
X-Gm-Message-State: APuU4Z8b6BOmdglD57m3gK1bAlCBDm7ST7pN1SBEBNed2DatZ++a8UKv
	Kwo8ysSWilm2RrRr+cWg6UjTyCF7MfpYzqBXvuUb4AO3GWK3NIyXQ9nFS63ldMpN
X-Gm-Gg: AZFdTZdmrQ4gFeIrUcmIxLur0pqDWfVBUqSZJEBab46Iu2rH/21mXF/vkraRgf3sNHA
	g59lCkyBhWPj1Eb+Q+cF1aT8c1ydNSoThKdfCKJy7IbfoBHhDwlYWbubtYJ908S6ynHesi2DmJa
	Bo9ezqgG48AAUTievwTjfxZJWQ8CujYK5v/cnjHN2S/kShPtckCCO3RYCFIZ85xrS9q6ENjoxkA
	Qu5mQ74f1SWLXrFGuPZMTZ2ZGgOCwFNPuYfMfwEjW1c+Tog40OOl4lO9ls8yy9ybpmNVJQSdm8n
	6ZYMNB/iKcdxGuJ0ly7J56bbICFjEm6BjXxXr2K70rLKwjD+65PcS++wxyIii19mPIbxeHT+1ll
	jQX4Hoaf91ai9RcIOiJnNNN10hzZTV/XjgYz579CbwAXVMODDLO1gtQMxUAiKL7Rt/6H6wdWdGG
	BA4OMSfSYyPGean3LmEpj8BkiAQJQrFoOdvEGJDQ/FIHM+XicDWM+WeYG1lRS/odYx98q8EnI4i
	etFMpvwQkJbASRdBlLC8vdg1ygqfe80+lelEBlDipjqMQKrXXfxE5aJYEkge1pTrdqVk3d3e8xi
	ClPasCCmeeczXLro1Ly/KcnpPsniPmi/Nozjmfm6S8AGbMo3tZuUU9gLi3/OEjRi6KiWKlqHGpl
	d3yT68+d2qc1qBY+IXkvD4lfeNtGAPhzUdk5Rq5lC77T6cDWepUNq7TeCpHYi4HA9045zpSHHhL
	AoGP2FDmFVfa5vZpv4U+g3pZzVYIG/sT+kNiNXtn/UeC/ZIw==
X-Received: by 2002:a05:620a:178c:b0:949:9a01:597b with SMTP id af79cd13be357-94ae6d934e9mr17639085a.29.1796933428439;
        Thu, 10 Dec 2026 12:10:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c1919dsm43891185a.32.2026.12.10.12.10.27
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
Subject: [PATCH 3/5] libselinux: preserve open status on AVC initialization failure
Date: Thu, 10 Dec 2026 15:10:10 -0500
Message-ID: <20261210201013.28123-3-stephen.smalley.work@gmail.com>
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

Record whether status was already open before initializing the AVC.
On failure, close it only if this initialization opened it. Leave the
enforcing-mode read and normal AVC teardown unchanged.

Reference: ANT-2026-BLBWCMP2
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/avc.c          | 5 ++++-
 libselinux/src/avc_internal.h | 1 +
 libselinux/src/sestatus.c     | 5 +++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 25925b6a1b29..c9009bb17f1d 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -151,6 +151,7 @@ static int avc_init_internal(const char *prefix,
 {
 	struct avc_node *new;
 	int i, rc = 0, enforcing;
+	int status_was_open;
 
 	if (avc_running)
 		return 0;
@@ -212,6 +213,7 @@ static int avc_init_internal(const char *prefix,
 	 * a setenforce after the mode was read is always reported by
 	 * selinux_status_updated().
 	 */
+	status_was_open = avc_status_is_open();
 	rc = selinux_status_open(0);
 	if (rc < 0) {
 		avc_log(SELINUX_ERROR,
@@ -235,7 +237,8 @@ static int avc_init_internal(const char *prefix,
 	return rc;
 
 err_status:
-	selinux_status_close();
+	if (!status_was_open)
+		selinux_status_close();
 err_audit_buf:
 	while (avc_node_freelist) {
 		new = avc_node_freelist;
diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index 3c21ffef1500..a187ad171fe9 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -35,6 +35,7 @@ extern void (*avc_func_release_lock)(void *);
 extern void (*avc_func_free_lock)(void *);
 
 /* selinux status processing for netlink and sestatus */
+extern int avc_status_is_open(void);
 extern int avc_process_setenforce(int enforcing);
 extern int avc_process_policyload(uint32_t seqno);
 
diff --git a/libselinux/src/sestatus.c b/libselinux/src/sestatus.c
index 7c2d2cc3035a..6a320cb65dc1 100644
--- a/libselinux/src/sestatus.c
+++ b/libselinux/src/sestatus.c
@@ -46,6 +46,11 @@ static int fallback_policyload;
 
 static void *fallback_netlink_thread = NULL;
 
+int avc_status_is_open(void)
+{
+	return selinux_status != NULL;
+}
+
 /*
  * read_sequence
  *
-- 
2.56.1

