Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737184;
	b=dZxWbEpmeCYbcrMYryzcUMEX1c6Ve5/fouavNI9+0Vmz0JiBR5jlpUK0RGK8wUuuoh0j
	 LG3vl9q4zCAZsqzDP/pff5DDHspWn3DPxJ5US0Tsi/CGLoBvvPRYL45R0yQjt0ch+VPSA
	 DV5iHDbMxtVsZ/uqVkS9/MJU7xWJe1ya9QwN2eWVEA8xlUiZk4TQk0daAFH9XBFQJ7af6
	 2Q6tH3SSls9dZdM19vxBo1Go0eFZTYZ7tJgbTLO9GIWDyUbAOarVMGdu/hUIRaO+uX+Oj
	 JAzgJkzj6tFsSkY2ZsVbNG5IE80EDtI9hC3kiS3rUHvVPQF18WMJHZaonxvc0j4BUEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6/sBwITxyBW4JwPMCxbXIGClDb6Jk2mQuqfhc1wd11s=;
	b=S6YoSSebiiYmTLHg4qM26lj20zVAJVVxJsbnJNaAP2DUM3+aqYlEdCOXbARtEArzxeSJ
	 waoPp9IW3nWsTLCSfS/f9itDICG4frKPo5Ks7K0aYMlsn68YD6y6pM0FKgvTWUvoBHaR4
	 Sg4R4Fh/SQTgS9fAJlIyqCOEKBpModRCJI4AacKDXPPAZSA5VWbD8SBlRzmegJDj532IT
	 +aZTZHZVvUsbc7u63iprPmYHwB3ApXTWDMw0+fQwOZyqBx6++5ihKI88wZltUJa9uAqhT
	 KLqrpOqxTm6Grv1FvRo2HM5J0Gq3qeKKSCPnazFpL1LgXkB2mrBKwTpns82/igMPS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0w6qll;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DF3606A330
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76DF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LI0w6qll
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94958650b09so359215785a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737183; x=1797341983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6/sBwITxyBW4JwPMCxbXIGClDb6Jk2mQuqfhc1wd11s=;
        b=LI0w6qll6EhmJj1ZpjOWiVCKxH3yvxsqzRNM+HxKtOQmepH3WPgHDMYrvc6eq4Q3kS
         y/BTv+gAAsbl5GR5lRorZ55CBvoc0kfzgAhlfYgmwYXH+nFl6axa9Xr3lU07C3SNPha1
         Bg8ll2gpUw5aLg5FK0/G8Fzqw0aVdlcx73h6yOtTjXRpnkAFdlv8yNPds1+q9wSU0YVl
         7kcpLqqfvP5rEsJIW4UqcppG1ZhwvEb3mTCKJ69sAdhJw6Jgq4C+2vCwI+sq8FmIKcr3
         hOnpI7wiHdo0/jBJ60ANvoysVg9u7zEUNGss+rtLI/hDBBFi/9a0NmZrk2biGOt+Y2tk
         xt7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737183; x=1797341983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6/sBwITxyBW4JwPMCxbXIGClDb6Jk2mQuqfhc1wd11s=;
        b=RM7KoL1XvaotTSiy8Z9A5gu6U+Nz2GRvdJDnNPdhUclZqrMLZUZ2PTp+Oc4Dw4cOBV
         KNarwCQvDtiSq20zXx8XSJosAlP0w3T9YCJFY49sbqpRy3gUebuHNxdCibp3xoiVMzo4
         VmM1JEb+ddsa5zSgIkKL3uk4bOSDwR1qQ6lYyHGFJk2UTQbZ2uejKqMk4xbOcR8iGGQA
         1j0TdT7bZmaLSw18WOHa5zXYruBI0z+mQ2PXbMNBSPsk9egIA0z+50Ey4UQySH4ycNUU
         fuCFP5TqCa3ikBHgvCMZvtUpWHyiqLbQln7PR9GnyeyVfMMDGYBdpSbkex+Bm7qgiDYw
         KgJA==
X-Gm-Message-State: APuU4Z8h0Rta419LnvJ2j7yQF+ciM47TKTLZAbCr56HWFExNoYkopWyT
	beE5rpGY9v9pGB6H3/LzHiEU/68i2oetjxcxq7KLlxKpQ3p3CKBTlkP63vLhHuFh
X-Gm-Gg: AZFdTZcmNPsmUyeoasMspeM7aKYNF4PW9+iwkuJFB48+l39H3q9Y1aqUn5atE7aLFJh
	QJ5wsqAlTZaileC9iE4szwN3c9qdADDOZjLzl40UsaVX2IklMoXywgf2JvpQ0TLYa/t35BnjELs
	OidDo25s/qb9Au/FZmnzL47/uRXFcV7KB84owjJ55bK7VYYaRwYUq3QTrWyKc7wEzdDrY99aDQr
	1fVFabLzweLq9X9whNhJDpTyxiqD2SYYZ0Le/gn2LbhtLvKS+6HUOpn9wHipZKIZu0B/s3YT8kY
	fyPS26LQgtCtDHjMmCh0Kvlhb++ZWOTFXFQKfmXhD5DLv0ozUVRCQmIsESYsD+b9gRcjjIDFzJj
	3LxH21uJ5VU3mEWdwlX5K2Onmm9Sk5wIVM3HGwW+uHbMpA9ldLYrXm/OFlc/Byg6gATt1gfDqO0
	LPnmTXeuGVn+nOiaCV+RVpC2wJrZ6Ul43boUEpsOJwrKwAfhUE5enZJe1ePqH08lKSHrBa+RgaV
	pQSdC+AXuNUsRTdIAtsayUSyH9qOmBAAQu+z5oQwIF3USSaUk9zHh8v3/IRCj9odlo6y6k+d5T0
	BGAx13KxKA4BRJ3BwExSzH5EUXHjAxI3OENSWMv48jPuHZmt4X+uMFa+REHpdFKaga/iHWhECvM
	Jmyce/RchIu8aRWnvCAkgF28RGKkaTvLPtL+octDQsMkPbxQ8Jkx7lFTuSQUlrDx7QXctgW+ge+
	rMP8rhR0pp3KQB6QINMyWDJzeM6zzJcj5y5PfmFPhMF4S2kQ==
X-Received: by 2002:a05:620a:688c:b0:93f:362a:a893 with SMTP id af79cd13be357-94a82df7cb4mr1825767185a.50.1796737183379;
        Tue, 08 Dec 2026 05:39:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 5/7] checkmodule: document rebuilding affected binary alias modules
Date: Tue,  8 Dec 2026 08:39:25 -0500
Message-ID: <20261208133927.5978-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-TY2RQF93
Reference: ANT-2026-LNFBDO9W
Reference: ANT-2026-9T48X7VT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/checkmodule.8 | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/checkpolicy/checkmodule.8 b/checkpolicy/checkmodule.8
index 519d6c34..4e79e822 100644
--- a/checkpolicy/checkmodule.8
+++ b/checkpolicy/checkmodule.8
@@ -65,6 +65,20 @@ Specify how the kernel should handle unknown classes or permissions (deny, allow
 .B \-c policyvers
 Specify the policy version, defaults to the latest.
 
+.SH "UPGRADING BINARY MODULES"
+Older versions of
+.B checkmodule
+could record incorrect declarations or requirements for type aliases in
+optional blocks.  To correct an affected binary module, recompile its
+original policy source with a corrected
+.BR checkmodule ,
+repackage it if distributed as a .pp file, and reinstall it.
+Relinking an existing .mod file or running
+.B semodule \-B
+on the installed package does not repair the stored declarations or
+requirements.  Modules installed directly from CIL source do not need
+this recompilation.
+
 .SH EXAMPLE
 .nf
 # Build a MLS/MCS-enabled non-base policy module.
-- 
2.56.1

