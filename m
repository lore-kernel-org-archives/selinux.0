Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531716;
	b=Xs0/SKFuAAXaN4rMcKsliT3WZZtHqwLZ0OEUmRdAJlx4tuO+BYtOn167G9L8c0O3wiJb
	 jYoELwqtOzqVFNnR9JaYN8ai1q6RVrIqSQJR338KCTUc1EBzh5sFauHlf4YuvmfaPccJZ
	 6nFgsPkqlJFZTAZv4Faghqf1OhMM5Oxxy/ZreSHgFnLJeb5tZSMLVl7m2q4iuL+kLpdMs
	 IDyh5yJuCeiP5GYlXGPvBDo1vOKavZuL/rvUmUHUjnevANTlOz/1WdQSoQC51u03e8Gkb
	 X+IixkkJowYeADQcV75hwB6j0jPisXoAc/0wzdPREW5SP6iwKuWPDMfhXLSbWMVdecg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
	b=rARUz4WB+otpuxEPXVpyW62EOCa3UdnWWiWOYztUnSzSEw/RQhVXX2xmAlZ5dV431GLy
	 ELe7JTtzRQpuWs7ha0u7ycCc3GCg4uZ78ekg9YO19YVmMm2A4/H1ADEnswHI9AbdDUCv1
	 knHTsnprnacCaO0L2nGcydsxXVquLl0SAda21USz6qSdugv869ThUtY2IiQXWPvjPIR0t
	 BH6t0XSEawj0vclhKH7DUzDa1fvHuP+LYCot3ug2n/l3R9ihr2GyROhQpkRHtvc0vZCmE
	 FQDNWoMRiwvr6pKq7eaC8/lWsUpQHRbfrTLPR4Lj1vDMKEEkaRLTUWT6KFFy6UZU0Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfWvic41;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739BB606A33F
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739BB606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfWvic41
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso555782137.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531715; x=1798136515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
        b=NfWvic41s5GsKLAiejd9teKprAm7F81lwy9atXJ+vAdJ/CJ8wllFnKljlJCyJdX5st
         lr4Mvk2xgAao53T1MWNKUhVzBJLbICTRtOPwVwae1Kd9vMmrenxmOv4+mcKVU8bSlvnn
         ZhHHubHYxo69ooSkDjTOGan6p0Fby1cmNFbcxZ/uAWKkT86aSCFv0LJ8DkZE5VhOh8VJ
         a5GOSGktegi6os2EDt8uwt2C8tpOpcGZH5CMoIGjzoyGPmIHIajPocTlGQwzEU+zM1du
         DYYeDNgtoE1tDS8AHpdA/RXXd9OAxO5O12YjZ0DLFG1g5baSB3/e+NeieIrOg301+P5q
         CUaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531715; x=1798136515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
        b=alwITWtNQcE9dcH6N9SfDCtRrwWWgD/1Z/G4t9FK0ad6IHHdPoGXLtvJZCgOU0VAj8
         0qtqQbuhpzuZ82Os5pckeQEu6PDm6JcweA3lGfbz7+aStQTUYOmuhww3TFsfhbdbtLpU
         wQ3KbSVcwvRU5v+iHRuOBqxQG57wlCA6KHWGxGkPXZVJFwGk8HeZKzj1PBPhKzRc9LL6
         SxWqz4aLFWI/X3W8KZbnnb7LGHVjBuvpk4w8P9/OVMjfrAUYHdLfjPWXiiWGQTvYaSdG
         lfg4snmwFS0EqgKgHPx4pyJQOZLeDRyKrgzibY1/vBRO2xr2KpSiRJKPP6fE1h+70jhw
         haAQ==
X-Gm-Message-State: AB4q+uG4gyD+i8VEZGCkV/jw7+1kjmt8zHYBfd/dCa6PqsOw0dJWWOuB
	ArJZuYqhyJrMBPOcrWcDls7hxPKh5MKkuAejiy7tPXas8WNKuDwKLkfrGhrvCv8D
X-Gm-Gg: AZFdTZeWrsFVvNVfGN1AJabZW48KAXWOuuW3h/0CC0/paWUcjPy2UX0kUtf+7ygoUOH
	tb9sjb8DajEzII7XnIK3fiYWNDLZRz6D/gNh0/AfiozYYh3NMVIfr+iTSRZsx3Fa471jeVFxILp
	Apg2QtAJzQoXciIvp14kcMp2iTDw+daUqUY1GfKqyzHVc8QLlSGGL+cnk0wWyUcyh6Aoqrv4AoQ
	WHG/fAXtFbBZHQPPC50JXt8azS9Lc1hJ85ivU2w99LLmPptzXz0ndJsyWs42ox+2DjuowFECdOm
	+zr1oTFAGvuXp80DTfy7WLsFdXYr3hdHkEW1fxy3PNsfCtNw0aXh6BbnSCxVy6WG1eo5Y1QPiJz
	fFcFaeu56VshmWj9r34aX/KS4Fi6TgKR4Au1prP1Y0hnq03Khi/wn1f0o2yrDLMY43YzzevQtQs
	FgmujbW8h4GOYuuBhaxa0fvkwm2X6YZ4e/l4dax560a9VC+e2RAWU/+OwWVYM7n3cE48R6l4vVK
	iRngDEmLOW5p+RMpsvqUFRDdTT5P2kX2ClSJqXRIpfYyeF6CVFeHzErsWqoblWUy0GET3f8+Nq7
	vGdcQnFn1SgQThxq+lmIvWjKSU/MxYX1YFcGpA9sm+oaYshH4TqiBDa4lf2V6TLCAfKeUHbWHIF
	VU/AfFTSS+XjFRKLpgLq48J2M3XkK2BXyo1sYEeuCgtpiOlfgzMLb0X9CJtzti4kagTdHdy05uB
	41rwPGEZSyrNSisBux2nXkSTwaHr1sv6et2ygB5FiywUJ1wJQyXFzRCjNXw3pwGeTCJ3Fm
X-Received: by 2002:a05:6102:a46:b0:7db:2e75:9dbf with SMTP id ada2fe7eead31-7dd6c35f331mr1591822137.17.1797531715415;
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 1/6] libsemanage: genhomedircon: set the uid and gid of the default fallback
Date: Thu, 17 Dec 2026 13:21:31 -0500
Message-ID: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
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

semanage_genhomedircon() sets up a fallback user, which
setup_fallback_user() replaces if there is a __default__ login mapping.
The first one has no uid and gid. Without a __default__ mapping,
write_username_context() therefore passes NULL as the replacement for
%{USERID} to semanage_str_replace(), which calls strlen() on it. If the
policy has file contexts with %{USERNAME} or %{USERID}, the commit
crashes, depending on the compiler: gcc -O2 drops the strlen() if
%{USERID} is not in the string, gcc -O0 and clang -O2 do not.

Set them to the same pattern as setup_fallback_user() does.

The test added by the next commit has such a policy.

Reference: ANT-2026-GHS7QPO1
Fixes: 3b23f12eb9aa ("genhomedircon: Add uid and gid to struct user_entry")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 30c4a277103b..bc729f71a547 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1850,10 +1850,13 @@ int semanage_genhomedircon(semanage_handle_t *sh, sepol_policydb_t *policydb,
 
 	s.fallback->name = strdup(FALLBACK_NAME);
 	s.fallback->name_re = strdup(FALLBACK_NAME);
+	s.fallback->uid = strdup(FALLBACK_UIDGID);
+	s.fallback->gid = strdup(FALLBACK_UIDGID);
 	s.fallback->sename = strdup(FALLBACK_SENAME);
 	s.fallback->prefix = strdup(FALLBACK_PREFIX);
 	s.fallback->level = strdup(FALLBACK_LEVEL);
 	if (s.fallback->name == NULL || s.fallback->name_re == NULL ||
+	    s.fallback->uid == NULL || s.fallback->gid == NULL ||
 	    s.fallback->sename == NULL || s.fallback->prefix == NULL ||
 	    s.fallback->level == NULL) {
 		retval = STATUS_ERR;
-- 
2.56.1

