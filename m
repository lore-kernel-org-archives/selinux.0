Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.48.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424890;
	b=yRyEz99KbZIMAPW8XUiw9dIsXJp3H9lIMQOX5DC18pjYcn8Kffxmj6W+eh8igh06yjzT
	 COYob1W2CEJo+RykKHr5OKzZXO5HBId8CPK1KfEWF0ukRYj5uj61KrQdVNX2BFtLem1KT
	 cnA7pVX30uiw4E9XIOiwc81PMmHnYUHQ1DYPfpQ6pEzpxk8GWrfAnw6qPxkZvBA06EDR0
	 yNxwbFCiBAMGnXMZxreJteJTs50fU/FQ6XgsnC3khtm1H0we4BZWDASo56xSElbAES9BO
	 fAhoGhE81CE/21lujbHHYvbNenCl+/wV2ebO/otmnNJ2eqdIlqZX1iiSe+Pvv92RUxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424890;
	h=DMARC-Filter:From:DKIM-Signature:To:Cc:Subject:Date:Message-ID:
	 Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oovZPmevZkgdS4RUrJNdUaN0BGk2gowXF8AKmJcepvs=;
	b=VmByqoXDgEe9NMQIcSCfa8JPbi2Cph2LZKEBKzPk60oiHbIjzdBCD8XoGhNWsdK1xLzC
	 dcVT/SrfTAcEA/quP7dpf6tWyW1Tbe3IxPqoq2gym9Ecunte1dIxbGA1umMFqpTgGvycp
	 rXo7/D3u5eQEpIEwrn0w8hJzrj5W9O2R6IHoPGLmILflHI3CJWwOvTR3IoawIDUCEV/mI
	 Dr9IrPd6eN51F/a7ZNAV09S6lR+k9l0dHBuBQy65atZZmxqrRAo7zcWnp5UgsuSCJ2clC
	 9u5dbR3TLna5EW1P0jL3Q1L8KxProlvGnaLmV5E5z6BzV8F0/yovDqM8DE+Hqfj41dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seltendoof.de;
	spf=pass smtp.mailfrom=seltendoof.de;
	dkim=pass header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=A0QhSE8y;
	arc=none smtp.remote-ip=168.119.48.163
Received: from server02.seltendoof.de (server02.seltendoof.de [168.119.48.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1D5606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C1D5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seltendoof.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seltendoof.de header.i=@seltendoof.de header.a=rsa-sha256 header.s=2023072701 header.b=A0QhSE8y
From: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seltendoof.de;
	s=2023072701; t=1797424880;
	h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=oovZPmevZkgdS4RUrJNdUaN0BGk2gowXF8AKmJcepvs=;
	b=A0QhSE8y8ti2wq7SkqSFsJNRzkxKZ/st2MNtnv82BTX2AXyftXrY8qqVVZQlOrJG5KuE8p
	2f/6LzPWiroHhawkxFDtM9al6ICF8biKRHj93nEdDiPLu3k0WUO82Qup01lq9QK1V2jXXM
	dY7r6uMK1AxY6wh2WgUs1H2ya9yciZAZtvJ5gvm8EasM4gshwx1kJDpdXNlwNwLou2V9bd
	7ra7y3xW9kUn601OfOdVBaXv0AQZD9EXgyIY2mt5johATEsrrIhTF7bbw0QFQXMlcpF4qw
	bLFor++2FyBOdUnfV7KLYrtg8CY1e5hnmfxyDI5V2UrCGtgIxpEcVjlF5hAi4w==
To: selinux@vger.kernel.org
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	=?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: [PATCH v2] selinux: remove unused AVC update events
Date: Wed, 16 Dec 2026 13:40:46 +0100
Message-ID: <20261216124046.2312567-1-cgoettsche@seltendoof.de>
Reply-To: cgzones@googlemail.com
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Christian Göttsche <cgzones@googlemail.com>

avc_update_node() is only ever called with AVC_CALLBACK_GRANT or
AVC_CALLBACK_ADD_XPERMS.  Drop the unreachable revoke and audit toggle
cases and their now unused event macros.

Keep the remaining AVC_CALLBACK_* values together in an enum in avc.h.
Retain their original values to preserve the existing event masks.

Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
---
v2:
- move enum avc_update_event to avc.h and include AVC_CALLBACK_RESET
  as suggested by Paul
- keep the u32 event parameter in avc_update_node() to avoid a -Wswitch
  warning for AVC_CALLBACK_RESET
---
 security/selinux/avc.c         | 16 ----------------
 security/selinux/include/avc.h | 14 +++++---------
 2 files changed, 5 insertions(+), 25 deletions(-)

diff --git a/security/selinux/avc.c b/security/selinux/avc.c
index 2a9d4888384b..c7aa346ea9d9 100644
--- a/security/selinux/avc.c
+++ b/security/selinux/avc.c
@@ -892,22 +892,6 @@ static int avc_update_node(u32 event, u32 perms, u8 driver, u8 base_perm,
 		if (node->ae.xp_node && (flags & AVC_EXTENDED_PERMS))
 			avc_xperms_allow_perm(node->ae.xp_node, driver, base_perm, xperm);
 		break;
-	case AVC_CALLBACK_TRY_REVOKE:
-	case AVC_CALLBACK_REVOKE:
-		node->ae.avd.allowed &= ~perms;
-		break;
-	case AVC_CALLBACK_AUDITALLOW_ENABLE:
-		node->ae.avd.auditallow |= perms;
-		break;
-	case AVC_CALLBACK_AUDITALLOW_DISABLE:
-		node->ae.avd.auditallow &= ~perms;
-		break;
-	case AVC_CALLBACK_AUDITDENY_ENABLE:
-		node->ae.avd.auditdeny |= perms;
-		break;
-	case AVC_CALLBACK_AUDITDENY_DISABLE:
-		node->ae.avd.auditdeny &= ~perms;
-		break;
 	case AVC_CALLBACK_ADD_XPERMS:
 		rc = avc_add_xperms_decision(node, xpd);
 		if (rc) {
diff --git a/security/selinux/include/avc.h b/security/selinux/include/avc.h
index 87027a934a11..7aa5b2abecdb 100644
--- a/security/selinux/include/avc.h
+++ b/security/selinux/include/avc.h
@@ -149,15 +149,11 @@ int avc_has_extended_perms(u32 ssid, u32 tsid, u16 tclass, u32 requested,
 
 u32 avc_policy_seqno(void);
 
-#define AVC_CALLBACK_GRANT		1
-#define AVC_CALLBACK_TRY_REVOKE		2
-#define AVC_CALLBACK_REVOKE		4
-#define AVC_CALLBACK_RESET		8
-#define AVC_CALLBACK_AUDITALLOW_ENABLE	16
-#define AVC_CALLBACK_AUDITALLOW_DISABLE 32
-#define AVC_CALLBACK_AUDITDENY_ENABLE	64
-#define AVC_CALLBACK_AUDITDENY_DISABLE	128
-#define AVC_CALLBACK_ADD_XPERMS		256
+enum avc_update_event {
+	AVC_CALLBACK_GRANT	= 1,
+	AVC_CALLBACK_RESET	= 8,
+	AVC_CALLBACK_ADD_XPERMS	= 256,
+};
 
 int avc_add_callback(int (*callback)(u32 event), u32 events);
 
-- 
2.55.0

