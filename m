Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743633;
	b=rAb7U7GPZJA+OMuvKgpv8KyQN5cIJiatOKhEOBVMd1LVRH3kbCQJ9W8bDYmA8OTvUK4H
	 wA9XviwdAFTSqOMVMnTEskidIPJaHHINrxmEGQCRKX6l1seqN7v3qLbcGLedG47wlqUh6
	 0L6hEi7fx5vViXMXZC2s+MPai8WsI1ExhRKiE22kPYPkfBCG/6f7JySgGiNqEI10t8nP6
	 U4CFwbRXE8h9NGFxNiKeiX08EUoPlgsKLUMVThiKIZO+aHQD5KlZYhHKTYtt3JC97U6y1
	 pMfqJzaYCjLEAnMC6V04LIwuKybrxyVpNIOx+rSPfmoBBmjLkCLfu8Nyjig22aR72Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
	b=lUHIYNwcLsIVanrOR1Tg16EfV3ICJFZykTmVSuN5XJIQBHc2eMdeD1mIJRwpfGNonzp0
	 orac06gfs2DqPFds7W0H9pCpCO/+rwYfTtRWBq05/cTrR1cgEtXFWm2w6iXOEBVa1KaJW
	 NzWSq9pPfTbGrUE2oYIIYaxbMHuvV4QhVvVNuK6usUDNYUY8xdBY17kj4YqbvsU8ajKMt
	 XSveRQXs2uTyqlA7h8bI5NQSs9yMzZiqP+oCBZWQGRyoieEOzHTcNl5AeiD0DMi1sLFAy
	 RSq3lfNw24VqfYf93lJG6FfUjnvYJ1ctalcFJbe9vfmEAjsSGh8i7LVInT+3DoqB3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2028606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 19:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2028606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWQarWHI
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86882c3d721so1775168a34.0
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 11:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798743632; x=1799348432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=ZWQarWHI8+nSxTUVFwj6NpPxcWbDPdS6XyOyFCCjJRNadtqcUnDfY7qcWhGhhxC8z4
         EJn4MHKVTl9EP08CUkeL1iDeophrmE3gUr8vtCAtIcvxW1PGgOR9+VeeuwchNdxOIR+6
         20XHnOEho/wpKEEW8xqKpc2QtO188oBHyh8TFtTurUJaNETkDiFny8ejswbytO+LKqq6
         0fKPr+KM7GYA22Qd5bqsKtWp0++8gPZWLkzQJ6dETImKjj/bRMi44Qf2RYPIroggU6sI
         QsspjIIGDS8j1NoKfTrGim//5lwqxwOBccpp0bKxQX1kXuQIRMsUPnxXXmBDeY26QiRS
         hJ9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798743632; x=1799348432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jznmhFzwvRWuG4eaTtLUzSCm3xzXTa5H64i4vMegXTs=;
        b=peDKxvac4SN8+L6gG9OzXrG4BLSmzggFEb7TfHi3LGzrDRvVTdZPzgLgX3zecKTxda
         L5BSq7CObpBn+tv4kCXNhVIkpPlMmi6S/ay4ey3CW4G9roSmZrrrYy5u21m/G7hhErPJ
         idx7AfzzCwXESWNzDRSCeGNzlwvJHHdv6DFauB8w7Cqjz00bPdSdoE9b7Dl7Lj6wD00+
         dZBcA9wz1ajh0HqFZ7kk9s6249/svGqhXnXtkl7fvgW04y40WYJhC3NXNYtDxbJAGNHk
         eeS7TXwqutHlO8ZoUTqmqb/jjWNOjH29T7TCusUonX/yJaSrM0NXB7VhorRSjr1Vv5mb
         zNSg==
X-Forwarded-Encrypted: i=1; AL+hErGxto9WfUF1zKfovkzkZtTN8b27nS6nSljw/ykWhbazUp9rUdVcrueWOyeLDoR/vZEfZ6C8W0Qt@vger.kernel.org
X-Gm-Message-State: AB4q+uECkpVRjEzOwlfR+YeNAa9ynbPVnYkJYIV93bdRICkRk00kyCUa
	+mJhAX6tfgU6cUHJF/EI74TeoPR6GKvbVEXzBMQ9lrqB9p5VmMLNqtrZ
X-Gm-Gg: AZFdTZcYGIRgTsH6rb4fHPPOmkSM6/7Sa9V2kk/eQ4cX0RvZcUjg/nDBbEg+s6+Wo3Q
	M93sQDibkgXEt8O8e9uM6KyDgOIkm2ryyrp/gFQv4y0xSYDpiuUEXEqVaqWhx/v8wZoiZS11CQJ
	H1KPdnXn77bUv7nGitPUCoVutyTdd5qFcovcqyaNln/H06jNir9V5xM8+zdB0hSBDxPgERNuB9Y
	StsH5tzSEfHdp8yQGNutLb041CZncGfFN1gE0AutfkamNz5mBzvDrXFoi5Sbbavsnxcbrn1eek6
	xMwQdc+RH09AN0burgJlTQaAlJQOrdGxGLdyAdXSo0S5mOQDD+T6dodweIkX4XR7Z4QcZ9NvlmA
	roEc3rY8Im57DLDV7ICqMiW5PiT3U6ZB9vSomNJTZpSZubLr1YsXXyOCK7dyWTQJn+5eXkhSTU8
	1g7SOnUgZcjRQgfHg5CipsI/Z/o+n5uzjMbLf9C7KUK/cZu6RkKnIxdBDK98KIwbGHFFEA1Nbwh
	k1fVfhdP9rrQkj+RHaPGtnhgjxSVBQhFT3vXVAouKW7oUwCPn+fY7UYwW3+3QLgbA9FAChD5UP8
	YE4e0fV2ib4g58D+ed3a82A562qXjm16ue9DVuobLKp6YAOrpWWU0JkxAVis6P2tI6yrlOWbaqo
	seNvGVGcwp1irkfsO6Q==
X-Received: by 2002:a05:6820:200a:b0:735:90de:a0fb with SMTP id 006d021491bc7-73abcd62dc6mr21297318eaf.3.1798743631846;
        Thu, 31 Dec 2026 11:00:31 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm29624629eaf.5.2026.12.31.11.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:00:30 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>
Subject: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 13:00:22 -0600
Message-ID: <20261231190023.147890-2-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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

This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.

The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
and no LSM looks at it.

Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    An LLM was used to help with this patch.

 include/linux/security.h | 2 --
 kernel/user_namespace.c  | 3 +--
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/include/linux/security.h b/include/linux/security.h
index 16483d552be6..1b58f53cce16 100644
--- a/include/linux/security.h
+++ b/include/linux/security.h
@@ -75,8 +75,6 @@ struct nsset;
 #define CAP_OPT_NOAUDIT BIT(1)
 /* If capable is being called by a setid function */
 #define CAP_OPT_INSETID BIT(2)
-/* Is capable being called from the user namespace creation path? */
-#define CAP_OPT_USERNS_CREATE BIT(3)
 
 /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
 #define SECURITY_LSM_NATIVE_LABELS	1
diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
index 2a5ae7f338f9..46e0ea2bcad0 100644
--- a/kernel/user_namespace.c
+++ b/kernel/user_namespace.c
@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
 	 * audit: the creator may never map uid 0.
 	 */
 	ns->parent_could_setfcap =
-		!security_capable(new, parent_ns, CAP_SETFCAP,
-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
 
 	ret = ns_common_init(ns);
 	if (ret)
-- 
2.56.1

