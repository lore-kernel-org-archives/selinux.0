Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441311;
	b=XTHU8hyfD/axDP+BN1eOwB4V0ooTQ+p26YcFNey46efLg5Hqo7CFihUprbUgVcVx5lnj
	 wsP9jfAapd6gGkQdqpR/UeQBx87hyJFoXHh0PYHBSK5KXXUwZlFk+ur6pH25dW1u+2ery
	 8Xw4/L/vBPJJsvmOM0n0CZVtcaRXY7AjXGx2/OZwx2UWvZXruh3U+AM5at8XlamLeVs3G
	 iEWS9Eb3OUyaxnGvuSuTmQvAJ0mSMQ9El/HUJFazFdmnYB7ZN/fSCXB3K3vE6eadb/k1S
	 wqCpoW/4Emvg5oBApZ6NtEfrqYQboMOwbaPpf7EGW6qYx/2jgFJA3jiMKzUIVULaPBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=3UO2KAXSu1aKuUTMb9MwJ07uzvAOsUH/of1lraZeHZU=;
	b=4I3qbxwXYYW7ibC5xu+N35BCxkjb8BoXITLPnUbZkU5hrVDRt1y7V8Ar1qZjBUzAflNP
	 oEdUl3W3+szbINIvcFnv6S0chVYLm47CF2mWtCEK4Jwh5HK9CHzhnNLwT/FtPTP0j6TCv
	 osCBv7dUlFmS9quYNHiWKIwYoWtDZ3UooRWG0ee8gih5gHjbqby/5IFzPjWy13CBdiLSY
	 xxZk8LxwV5hrgv+mI/1TsfPDsJIu4IZIZqOWFntMdwicb3MaJ11F0OriZLVsZI4KQ5+iE
	 Y4e5+zVfbszjHUvDs5R8X5yYUGg6b7oJdpXozmb5gOj6JdIfWRYAjqZkYoluesXsvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=evY7Jr70;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B0C606C29E
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B0C606C29E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=evY7Jr70
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-537548b811aso13367721cf.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441310; x=1797046110; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3UO2KAXSu1aKuUTMb9MwJ07uzvAOsUH/of1lraZeHZU=;
        b=evY7Jr70joTG+k/u4h5kjA6HPoUJ8gX+FbPeUWhUVxoQWGaklFLlY/xhqV2LzCBjA7
         /Iz52H6nx+hybcJBF3kj2Jay0nfmHpeaiSSJ/TtwS2lcxrip5i++ota0Jgl9qjnY8s4B
         vRpwpasyf/43kT1R2oSICvD+Kq0Py/0isB5d//ruVAxdTUKt3d/qOkWbBlWgXIgk3jiW
         ch6r2at8+5ww0tUaMHhDKMz0WIA3mlpxBcHr9gd0vJaODUe+1pwkjYrEkLGJyMnC4zL0
         d/DYvxQNrXbCG5LW4VQ/VKSa1y44ZCSdEZ1YZaKs/RrEVtF3xVj1tjTaBGpxVQH6kbqs
         M9KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441310; x=1797046110;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UO2KAXSu1aKuUTMb9MwJ07uzvAOsUH/of1lraZeHZU=;
        b=dlL/V2mvx5KtbEWNcGJzR7+FjT+5bI1ulW0qtaZvvwN8O4qHcNy5qk6kg47XMnGsrX
         gXIJxf4GK2KAV+352VFNbrPEKZc1HJOilhAEfAM/pNJqUz9yF3JrZXhpi/5N0N99oiaA
         Iv1KOh+8REQiDFrCT7gAphNNaJr7Hyr1KkFK/qCULKTvaOsCSXSutSpnyt/+o8n8Q5vl
         VUoBU2EM+ya8OmZuY7LHdb/lzjXSW6in7ePlTzYBzVdPU+MUzQTzqb83RSlzazHnDwAc
         4zRv+QjjVLmkX/LjimMxNaAlJkEIvsQLdjMHpmnYOTHbK2j1vo5twE7zUZP6rCgVKwu5
         nLow==
X-Forwarded-Encrypted: i=1; AL+hErGVHB15O52hZojozJokdJMuruD91Z2Ro4pTq65uEQwbV+M83usejmGod5BkdfnFGVy2r2EA4vv3@vger.kernel.org
X-Gm-Message-State: APuU4Z8uigjM/uJ/r00MS1b9dUdy9QO+hrBQ1AuzKlJT7OaKYEvh0ZsT
	O0114r8Evea8RQ2zimuoYF55CUwYT9qO3OEzkFErywGAYjcgy6cBiCRTQlxm0e7BdCSsFnZhdKe
	2vEhuEQ==
X-Gm-Gg: AZFdTZeb6GsjVs8sGySHPx+HM1MtjKqh9I70HagwUnDlVEqYo6XO0NHA8mcwnETHVe9
	P5VoPssL2QBZ4E9G66PSPlg8NbqMzoPqW5bab19wAZoWO0lQjpMbu1v3zDAHA94vRuEdWljqG2k
	wzIaCLLCdFELgFDIpgnxtbGZkNu4Vbu3SMcNJl6LisALfsReQrkF8wChcQEWL9A2Onk43FhOaOr
	pIv5oJvg88N5Bxkfg03E7Qp3AgMcC2tOlmq4kQ/+6I5YXyn/JutDGNdmarO+GimaYbAZv38OPw3
	qmZLl2GCk28v6lsNufgyLS/UmVuAvfnTJEpOvzuXt/RpdBXD1ybgU1mFP2DMr6bzXvt+ggu7tWA
	ISYVDHdlL0qmUnEgsZ35qS2aO81Y/ll3qSkkNZC7WZRD7L5jyioGyxgl1ldxzGYwMiTRfdeESDE
	M+jlVXIgvz+JIKP4ageofWnzs1B82GIyO1UKS7+sOwZzllJ5Fnjri+o8z4feNUcFtrtlqDVSPQ+
	0/mzBnLmRm6ZSFfMqr8se0PExLXbz7/HD0lQ4U/E74s9OOdfF6sKpzkzpCcGbTk9nFsjBHLw7+l
	fIUs+5F32S3dv3dZaadR88DFWdtVFoxTv26/QqkUbfaqUBlI9EidnrQmsS413brKEii1fb0Mxcv
	yb1RPl+HbmVylVmq0GznTemP5OEHH0A==
X-Received: by 2002:a05:620a:17aa:b0:947:920d:3408 with SMTP id af79cd13be357-94a827dac1cmr700773785a.46.1796441310367;
        Fri, 04 Dec 2026 19:28:30 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f52638csm387137685a.43.2026.12.04.19.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:29 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:29 -0500
Message-ID: <d6d79292f9f533aaac518765d61c478b@paul-moore.com>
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
Subject: Re: [PATCH RFC 7/32] selinux: drop constant value parameter of  ebitmap_set_bit()
References: <20260928174643.2458710-6-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-6-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> All callers of ebitmap_set_bit() pass 1 as value.  Drop the parameter
> together with the unused bit clearing branch and
> ebitmap_node_clr_bit().
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/ebitmap.c  | 37 +++-------------------------------
>  security/selinux/ss/ebitmap.h  | 11 +---------
>  security/selinux/ss/mls.c      |  6 +++---
>  security/selinux/ss/policydb.c |  8 ++++----
>  4 files changed, 11 insertions(+), 51 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
