Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244849;
	b=bZck0ZRLYNRIxMWtsT91bXEB6Dg0gsduxgZzZV+v+tMvmxwYwKalgu3gcAgqipC8cA4h
	 2aOJrK3icXAb6qFq1uHrnarpeVzhqodQcxio5r2CO8yKOgOxOccu8jKOPLfJQJSKOIVbA
	 T0WcahOUZPaKP6KjeTRUWtHfLu5NhOCG/fiWMiwbdONziJJgoVn1qcbOfx3KamDsX3e+x
	 Z6Ph+c5jCaDDczgyKXm90TmEaAxzpJmh5LM8UEc4p8TA5/HOPrpHl9F+8MAMF0VJWD3f9
	 6dtuCvv84mTZ8E835lONj12Ne6A73SC6vegSJafomFwvYM1/py8KCnOdH99oli8V8wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=qYuS+hwCWyOFxrMjQDbOxPeF2FcqvNqGKkjPcSCDgG0=;
	b=HMR3uUWQeSMz4Qu2sYQ0xBRmkzdbLlotyI6ZzQXzBvs4K5MxCco2auQjfKX5Ye357/N/
	 wGYK9iCyV0GtK7hKbVC3M2m8q3H/NQXvlIsX1QNtQDdbIq7mTM/mvQ3+5eyGj2nTQndLZ
	 AkkpYU75wZLtVk3e+II/gukT7flcQjMpjDPWvi9Q6suNoTYCVj/IbRoZj5cLs5lNaaN93
	 P8+92H5SlIxthz95PIW1PwN1fxx7YbhkHysZjgA5pfBRpze9vJkKJH41lAa/FKt889ly9
	 U3hiEcyKraFeI0lu4HcMHYp4Dc75Ko+gPYAns1ZtvN5MBq5Ti7tu4QxKlBQTFtt02AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QY0cyuYl;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCF8606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 20:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CCF8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QY0cyuYl
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c5b6584ceso97648561cf.2
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 12:54:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796244848; x=1796849648; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qYuS+hwCWyOFxrMjQDbOxPeF2FcqvNqGKkjPcSCDgG0=;
        b=QY0cyuYl/G3zsdqM83OyCmYNyr6xD+0IVxDyG1KHlWfQyAn4FfgF7na73XwNy1w1hK
         iHmbUa4shrshg6pZ4+XNNLqMrDGiQF1kpviO7vbTpu6U0RkmjoEqdl3s3f2srs+3v0TN
         kN9pGzEt7qCCl8lUxOfktgoXtjOjNjAXExLhUSn9S5whjw63p1uHUGLZ27aX/R9CW3XJ
         uAdWGqhfvSUEo+vB7/keRNaPriuBza7ArR563CZCkTKRW2VwHoWetS1AXkA1Z1lDaQd+
         2wM3JTB/5Pc6Hx2Sr3Gp41HCNxJ/sAeVT6qB0X44xYyCT8W9SCBoEO6jyVG8oFpIzgEU
         DzFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244848; x=1796849648;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYuS+hwCWyOFxrMjQDbOxPeF2FcqvNqGKkjPcSCDgG0=;
        b=q+rlW+xR6TXcE2sVsCmnHFgW7Hd+SBN/d/gJNTbgk4KCuZPVTDsQL5ZcGC/b6+i2lA
         tN/XP4zOZk8zmvOjO9AhVPGosXYr95AkT6ViOQBfji3L22fC9KgvCuXJCp5mjK/VPb6E
         jSluRzp2b0XSW63rJUoNtk5Pcg/6ntHyTv4gG9Mo/fPfiLzJnjFEG/XDLA7cwKhiEnDW
         mpA+JryqtwS+VgyDzpFUmmZ/jGfAr2L6FfWWoXkHnnbjTW/faZWr37dcRRkPchzxBpps
         /KQqhtqeF4mdu1uw3knTzEtAwdSE3JBcpBxj2OpRtNsmGG81Ms5PfsHcyTQn6vAIWZGO
         /OYA==
X-Forwarded-Encrypted: i=1; AL+hErEY/CVakJw8cPfkR9LdaHdFwgnX/+m/Cu+f942lAQbVvDxvTXs12IFWSS99qNmX4RqIwa7bCXUh@vger.kernel.org
X-Gm-Message-State: APuU4Z8yv4oR/7rDoVNq7Nj2ncSvCuL7cZdygpLOOI4ojr5YGFg5uFiC
	8jZX77QPAZY8xDlyBxX1hmBE0DrIjpBGYJlx78HeCJeEz+OeljjsmHOpLkIR51pBmA==
X-Gm-Gg: AZFdTZfYvg2aJsse9hDTwfV7SIE6KwPMSjamcEkOL8w57oQIO8J3S83FeOPFOAgn/M1
	6QhgfzfvVmuKnKQ49pL3r4vlm1awRX7p6ube7SNqelwJk1ygXvtxMWEeHjlyS/7z4KlpaZNYUCc
	KPIUAlFIe85LFqvHiJc2UhA72X9tAW4mwC1dzzYSDvat0YaeN/ATQPWK4pTMJudXPET75gHAsOc
	4eVL2dvLct2i/27XOVoIzWCiBQ8S848kI49gZn6gFggJYTZTRbWcEXLVcC+M9yh4ioOBBhPQQWV
	tmCST9soNUH2IXEpiJJBvarwkkzscUMLQewu1Qvk3Rre0/gPvpZg1s9Lq3kog6ESBbSaOx8Frfa
	pDwDhqkSiJWU0rH86X8TpBwaXNtZnIByDr6qGDtt9LGRdgvWe3H1E2Mnwzk6eGrJsme7amQm1HJ
	ebzPZtwvnFF2dOhwxZ5OH9s9LhVdMKUnXrj7DzsNuJcpkDVYs/u4gjR5Toi31Fkk8z4IL1FLVOv
	dy3Elx6c7v8pJ5bvVXKpstBCvpT8kqiXR26B5OFuF0AkLpL4wLAn8St1fCPdomhrTzaPFBX4wPn
	G/T2Ui3VjnEiwm3rBiMFTDTIPwXqXmALlthaXSy4jPvKFN/Ie/aSrzlsUkkH/CKV6uTbH4RKCKP
	yd5OBKEiCItg17FM=
X-Received: by 2002:a05:6214:3d12:b0:91b:d5d7:8c82 with SMTP id 6a1803df08f44-921349844c0mr814904086d6.2.1796244847848;
        Wed, 02 Dec 2026 12:54:07 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm356744286d6.2.2026.12.02.12.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:54:06 -0800 (PST)
Date: Wed, 02 Dec 2026 15:54:06 -0500
Message-ID: <fdd106d1fdd19efe6bb8a7e0dc8b0721@paul-moore.com>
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
X-Mailer: pstg-pwork:20261202_1348/pstg-lib:20261202_1348/pstg-pwork:20261202_1348
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH v2 3/5] selinux: prevent stale AVC insertions after policy  changes
References: <20261109153802.76176-2-cgoettsche@seltendoof.de>
In-Reply-To: <20261109153802.76176-2-cgoettsche@seltendoof.de>

On Nov  9, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> A cache miss can compute a decision under the old policy and pass the
> latest_notif check in avc_insert(), then be delayed until after a policy
> change has flushed the AVC and updated latest_notif.  Inserting the old
> decision at that point allows subsequent cache hits to keep using the
> old permissions, including permissions revoked by the new policy.
> 
> Keep security_compute_av() and avc_insert() in one RCU read-side
> critical section.  Both selinux_policy_commit() and security_set_bools()
> publish the new policy and wait for an RCU grace period before flushing
> the AVC.  This ensures that insertions based on the old policy finish
> before the flush.  The sequence-number check alone cannot provide that
> guarantee, even when it takes the notification lock.
> 
> The insertion path uses nonblocking allocations and already runs under
> RCU when called from avc_has_extended_perms(), where the new read-side
> critical section simply nests within the existing one.
> 
>   inline comments updated in v2)
> 
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com> (code wise,
> ---
> v2:
>   - document the grace period ordering requirement at the
>     synchronize_rcu() call sites in selinux_policy_commit() and
>     security_set_bools()
> ---
>  security/selinux/avc.c         | 7 +++++++
>  security/selinux/ss/services.c | 9 +++++++--
>  2 files changed, 14 insertions(+), 2 deletions(-)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
