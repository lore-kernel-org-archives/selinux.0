Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441349;
	b=azU2cFdmDH7i/kFaFleM015MwAGGRPNeR6iVVyBH8wKlpemTI/jeqcaV8n6arl+FJpBR
	 /hHBpeYa25tgJep2Ft6gQluhPZd/50fljuzK23lCz+8G+stwahx8aw7WR0t+2BhuX6vY4
	 ojbDtxa/CnRb7XZNQ+3TboVq3MzWPt+Oykpy4UgXonsTaleuSqVINw5cS7AgffJwXEKWU
	 XcYfWIe5UP8+zyhT19s/N6LA3qerDj6u+g+pRWUcfkB60Zsv1Ej9s1ITAu8cNfZjA6/Vh
	 vpXzt/OBebZiwMd3do+wV3Bd6L1WJ29guWIdRlnN78HvoOph4hih1ylR89nHRtG9wuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=df+hdXVE7Xe/H71iYHdwWQ+LmM/FwubbMpf1cdhcAL4=;
	b=czLkzWCxEbXz/G62M31v2WM6ceJ+AEmoAXdttFApRI9cN1odPuG7cu2vEkUIOHlj/680
	 uSHdtiueHyGSkgj6N3iZVURaGHyu1f+HIl1LQrWt8q/vxUrLrTo0adcF2nUBre1F7U/BQ
	 W8q/g2hfrxQWmXu0ktOtO66+JQxjhIoT4sJQZAd+MmdjkfidqLQkIBlud3w/Un0SStMZ9
	 bB7+DFN5F1UfL+m/UPNhIj2NmkPDXz1XjVEnhELef3aBNynVTBkFOoQI83M6nZ8vRhnRB
	 Enl2ES841IenVnFGl/8uQ87R4LVVlQDF19H+y18aIi2GKDITu2hkswD27wqMWFJqIvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=brcGsDZa;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391B3606A69B
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391B3606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=brcGsDZa
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94960131b30so142732485a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441348; x=1797046148; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=df+hdXVE7Xe/H71iYHdwWQ+LmM/FwubbMpf1cdhcAL4=;
        b=brcGsDZamgl24Xo1PFCk0Bv3RVLLtOiiT3rALRfq2vIVrm59zXS+ZAFyxL9g3XM2N9
         c21PLlWkrcHs7haewYckg9uBgcTDrsSFvwUAzPIHzgLH5ZHDWDGttK2mde9ojEb/BSRQ
         E8SlI0SXiE+S/Fzdj+oNRo/9CsNNjfYFMBcKrfd0iOrQIkyFw1etV2Uyq3WBtDK0szTh
         mueXaX8YUBrNK6sHc2otNgGi/Xls5KsJVKJtAAcp1LDgv2EE5P5y3y+TyXXMfCbKlxpg
         UXtI1UfCUJGycZ8CtrISdJxeg30sNGOz1aUyzMgQccTU36N1YIrZyKM1zPrr91POxfD8
         Fj4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441348; x=1797046148;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df+hdXVE7Xe/H71iYHdwWQ+LmM/FwubbMpf1cdhcAL4=;
        b=rn894JhyhzLqqoOTg+8N3+KViSgzvIO1F5AuLN5NzLUlj2dudxjGuAm1J7UKro6KnS
         IMalY11U/yNhy8nS72dpzlJ2seg+aewD34jwdmSc9n0U1limeYlWp9bGlnXJjtbco056
         DJ4x2f9+ds3aJiFlDvWIuKL5Gipyyz0dAslVFZxlKciwYMGgDDOUPd0uXdVSJO94Od7g
         627bwfkPBHVvMethbeckQAk1xKB+rtEBzoSgPBGKlc6ZzNVCCMMpUUh6sc/9Q6y0c1hl
         r06Y/9JeXb/qfjbP6P/nvuAFDBH/g2k6AOI4z+CjwHcwc1d0PouebADF1Z7o8gLHzFN7
         RQew==
X-Forwarded-Encrypted: i=1; AL+hErERn0V0972VLIh41SUHiKuRM/rJyQgRFiLbEt6uPtum4cZ9dcL6xppnrVvE4Ie1SvU2kojMided@vger.kernel.org
X-Gm-Message-State: APuU4Z/tvMByp6j5M8ShsIu/MavWJpKMQJZlLpF8CwO0Dfn30zYvvs9P
	OvWq1G54rlP2y7ZdFuEOhinnmj00jOvoFj11goyU2yG6a+SL7Gr6ngVkUDbMHpE4qQ==
X-Gm-Gg: AZFdTZf3fL/btiSLwYx8v/aFKRPgot0HDJMqZRqnSWDBDJwVwA8jSe7Zg9tbuML8r8Q
	FLcpfe3igY9He3FnLKPvzaieOIcFfPZ/Hkoxt6phrYM2C3ASEzWpZi0JVD7PdkcwQGkpA77HS2r
	Fn9EinI88C2x49H9YzQze1tiAOnovvTwE0YYGmOLpjOgzk0qy7kUQOOJgQzYadqmsCdO5LQmtTp
	A4W74KHvtYS0NlW8wazRrhAp8oU/yypOaqsRicwOG7gjRz/Igi3mGtAtms/9XanB7KqumGN3e8P
	TcOTL2+Yb+z8Y5tGS/BW7848k/xUFVDeSQ1lOruX28a3tRZq/A/ykI42ApfUkmOyT4v5bneBzxT
	zek7IvBf5vw/HBmbrrwwDua8EJdsoZXNzBowy2HSM9/Kdd5OpOgc8xQnx8vzBzbiD37ML+Ea2d0
	TggcoxbWsAcnnU7fmr/1z2uf4bn34vU6u9KtLdZD5Zjo4PSZCHTkGxXNYT6ARJ0/3uwbWbSc8Fk
	kCHAiEfds9lKb92135V9AcaZqGgn+Yl55lclFgcMUg0HzKQPus/yL95MOaftgEnGYOgRvFDMuYf
	PeoYKYNU/iME0mVnycGmUUakO8/GJPrDtBmVc7tcdOEBDnMOc6ubNDm9g8LwlyNLdZcukTAarjJ
	MZ28JwUNUpKv7DfQHlo8pKTE/yPMARQ==
X-Received: by 2002:a05:620a:450f:b0:949:3c50:12e with SMTP id af79cd13be357-94a8268d93fmr658511985a.12.1796441348273;
        Fri, 04 Dec 2026 19:29:08 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c9a8sm387268185a.13.2026.12.04.19.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:07 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:07 -0500
Message-ID: <d3ba8b2fb44615c28b2babb3f186701f@paul-moore.com>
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
X-Mailer: pstg-pwork:20261204_1745/pstg-lib:20261204_2121/pstg-pwork:20261204_1745
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH RFC 23/32] selinux: simplify nlmsg_perm()
References: <20260928174643.2458710-22-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-22-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Pass the number of table entries instead of the table size in bytes,
> return directly on a match and drop unreachable breaks after returns.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/nlmsgtab.c | 23 +++++++++--------------
>  1 file changed, 9 insertions(+), 14 deletions(-)

Merged into selinux/dev, thanks!

As far as the "tabsize" parameter name is concerned, while it would be
nice if we (as in all of the kernel) agreed on one name for a size in
octets and one name for a size in items, that definitely is not the
case; "tabsize" should still be okay.  If nothing else, look at the
"ARRAY_SIZE()" macro as one example ...

--
paul-moore.com
