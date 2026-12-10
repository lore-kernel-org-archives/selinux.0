Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920795;
	b=RtyoZVSA60WiXz6KwFdE3EwP0slR+aa4usCM6HSQLVf+7a7Rg/X6iQE7hWOPeVRcKmwm
	 8oNdMFf4SfGaLXUbIetniibs2si5VRPSYzg2sXJvKAOpXbX1/YT9jWZLftFaXTEGVhxrd
	 EzMhalBoWrpnDsdsglYIzZjjPbLFljJw1a7fZIGzNtnVUCQLynAuj/XTH8WyMhO+MrIqg
	 MyuhtuavwFNyWn5OMS28Q7Pkk31NQpd37czD1cvUMSEYmmZe9UEaofwhLV0HdBzesUtNw
	 FbkthBW1L5XPSb3w9PCTZXGcHlZLFEwTk7xnllBjmueBnXTdWA+UlbnfdoOoQWNuNDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ubFfLAM/GqbJpdzpMSVfv+jIqUbJm9+WSh0Crm4jQc=;
	b=MWlTWn7JKbD05rjf16iGo00k7KXjokYEKUJyE3w1e8pD9L/piJSO91eHnQZHWnuwh3+x
	 hRohBSQmSCldteXiRhuZr5DYLYRN5ZINNszFZ2jezSM/bLL9SqcVMxmJe0fHwX6ttdhEE
	 YhW/3bIhwjql4ND/Ac4VN+NNtK5TPdFwrGymi66v5gx639XXyoXWw2coQ1SEc4sBKpSVL
	 oXSuNgTV6ceLu/pH6NTU6qyhAd4rwLNSCffTUHoAkVgWBsQT/9estEGDIEEHQj9kwEREs
	 9MgVJnDf+yKDZKuRlKDt/151DgLQ4mmFHBbt22A1sKFsHakY3P9ZDRrhewXVDQrMSng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TtgoAypv;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC8606A325
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TtgoAypv
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-921d59aa5d2so297186d6.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920794; x=1797525594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ubFfLAM/GqbJpdzpMSVfv+jIqUbJm9+WSh0Crm4jQc=;
        b=TtgoAypvi6JYNSnI5wIvMf3G8gkqqesIQTWV3Jztjk23k822VFvWnIGH6TnBCYLL+D
         CDUPjIL0ozN0bxDI9j8OKpbLugzinrGyyecUHIAaSWyUaHUzvj4pbZvJXhOEeduKKZND
         CJwb36Ofth4mKKkl4HS9RYzq6M1Ol6NRyGcE4HZUdBfpD26iG1RyCiPvhB3/6aKZRF2N
         IAXezhhZ/oCDf5dEan7OnW4sX7lU22vmLYIFZxJo3MQMVBocZlt5K5F8r1z4sdECh499
         u7n3R3oXKxLYoIdcdDOhPhv6TZUhrU0eMTZLOyhtJOdeUiPTDQESpQKTkS/E1lApsKO9
         Z6yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920794; x=1797525594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ubFfLAM/GqbJpdzpMSVfv+jIqUbJm9+WSh0Crm4jQc=;
        b=EGYjvkh2QN3fkU6J5tOKWveqLIS6HZH0Flr2li41meNzo7rjqtaD7rMxRWy7GlLRi7
         nm20zG6ShrVUcI0OHh0vH2eONJhWLMfUg/KbEICxzFKuGVLyMi2OoedaioTtcRzbaH9M
         9YFjEBMyMyBac7YuWWvFQ02DhGBdx4u3r0JP2XNaI11EY6OfUd6c6V2Q1mV6YK03IaDX
         JZKFuP7F7dP2/h3921r/htTVVcF6WR8vXaWcI1iqE1M++4AaJz8385T0E1rPT2Snt1+V
         WO6yljWiNmdpKY7COxtfU6xigRIyQQbL+mChyFEaorLiu0W20QqsDxxDWkAA5JsaQbeG
         jvug==
X-Gm-Message-State: AB4q+uE9HPSZT/ZWzbUCy6aDE9elyF8KYCXE413Y/+8/NejTFZJuKVrG
	W4PGnr1dfWgJPqVxCpM3KnlnHeKT2tmfu/Tef0bP5dFp53y4m0rqgoQqejcN7vWI
X-Gm-Gg: AZFdTZfdb/1L4epdzEXNp7lEh98qdzlOSUC9Dnrv5+9PbEED2jPsL40KTTxwr771gjx
	WEh+aGaqD1I9IaMA4+U/N/y1d4ybUCc3iIURe4iksXEL5zEU0c1S925jJfU2FgaenKN39ehqr7c
	WOgUwbUHgjSr5CjoCSVsyf9nJ+2gvs9wqXlzx6O+v9X5YT/2xdfR96IyT2fXVD6tXJaHJgWP3Ii
	OdC/1gSSeNQcRZbhEZjtHfroAxbp/SMK8qddc2pywviRiKlkaq07BcLpm9HLWzCcO2Tu0kYahDY
	YqSBF/yO9kmXh+dIoBCGg5BM+YS08flRXquGxpxzIDtTBHIhnDrLnuKjcp4SsO5w7xH4/eKJ+1K
	/640Ad97yQxMXhkVV8OexdnSx0+ZpF4IbHnApULZ78meMzdTbVDACZLJz0OmGHXDLbJjMpCmpSc
	IvgwQ0k5bPBynqIjoV3sOxlyVpt8uACXe/Yak49NNYIELYNpw2y4x9SIS92ELZwxialkKgCA3WA
	DujqCehPJD7N6jxqppJGWBekBaCiRgX86bFfoy85Lb8QpOkxtUSJ0FSFtIWXCXWo9fB3NOenRf3
	sQ/NUSMEa8mDu82uAtsc4jtCwy4NYR8lhFgUV6W79o4PuoGhymtvm9T4rI51UnZkOOFMrnqVEfw
	VDnP8pLbPZtSKeAaa7vz75dGcgKV0OIRJyeQYuaJTTS1njRLbfun3UpsB9ZDcfSLVevm/9MEMmT
	qYAi4Q5F1+U/awh8mDRafcGoGFWVvu3BjU0rqD/GmFk4aE
X-Received: by 2002:a05:6214:629:b0:921:d203:ce29 with SMTP id 6a1803df08f44-923c35eec02mr101358266d6.5.1796920788388;
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 23/35] libsemanage: validate writable module metadata before extraction
Date: Thu, 10 Dec 2026 11:39:07 -0500
Message-ID: <20261210163920.26034-23-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

Use the same store shape check as listing before selecting an extraction
payload. Leave removal and the single-store path unchanged.

Reference: ANT-2026-87ASFN4F
---
 libsemanage/src/direct_api.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 18ff7d0afa9c..6ca69e06fcc7 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -2097,6 +2097,12 @@ static int semanage_direct_extract(semanage_handle_t *sh,
 		goto cleanup;
 	}
 
+	if (semanage_ro_root_count() > 0 &&
+	    orphan_cil_cache(sh, _modinfo) != 0) {
+		rc = -1;
+		goto cleanup;
+	}
+
 	if (extract_cil || strcmp(_modinfo->lang_ext, "cil") == 0) {
 		file_type = SEMANAGE_MODULE_PATH_CIL;
 	} else {
-- 
2.56.1

