Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441316;
	b=HrtwQmJdnzAbfFLa9Uhf/PtLEi2i+OchVnbGHTRcw9JtMNSI4vGd1Y8DepCwkKu/PE+F
	 A4jrTD9BI/PzY8/vBjidzNBeTVVx+eAoddi4FMhd/72DHYx/Y7HOSgnRucWM5uzf+DovT
	 DEpF7tmHVX3PDX1/DQCaYb1ZcWnmKHvFAKVbk9Rs3jBRkh9D1Ts219WYvZCMde+QN1P8V
	 SpNY1YOAGI0qRgdbcVQri1jfRjyCkKPGYapc7GidWlXWhZYzpj7Vy4vNGza3gzJWKGEn/
	 88xI+f9NgPCkVlM4gQ4eio8vX1tU0DCvznZXCENx/p7L7uVlJJ6qiKLs9efpcuO5b3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=GqkOa3Gsv96zJmb4kt7ijnWm/kpQG77YYSwzofx8xwU=;
	b=h7/FMPhUxm5w4A8nS+zMT8HTT8hkn8bfknUZamQJKbFfN8v7yOsU3LbzPwt4+0+qfI7q
	 pvm0t6fgf9UkuU4iAX5edjW1ZVnpVf9H7Dj3XQSatmR+VuQOuM/S5DkLj54E1DI/R18+2
	 eb4VWC22C1j29GEq2w4hsHIBrKJGtYYQ/JOf5jSkX6OZIsAG7khA611H0iLuoZOAULBDN
	 HPCDRnDQRUI2/2gAQTWXegAORex6j/A2qJreXPj+BnRp5vgdPopJM5vRhsKYIjWroeQHf
	 SbgEpGe7T3KmRzGWjH6wBqnEAaJE5S3z/eQ4Enr9k94sjkixQrJWC9cPXFHVXdctdVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VtoM6tsa;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEA860A3836
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEA860A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=VtoM6tsa
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f22a8515eso118241285a.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441315; x=1797046115; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqkOa3Gsv96zJmb4kt7ijnWm/kpQG77YYSwzofx8xwU=;
        b=VtoM6tsaPZpMfcBEou9y1i7LU28EUdIjFIWgptipcnbH4WkruWG/QB9+DQb1+dSv5l
         ebssNExNpLH/w/4fulIjrOVHiANvFw3QsR0OSG60BsfFecalDqCsKkVyQr9s0G4sh60s
         uNALJKRTFVfGDdSuCdk2T4mT52+qCY/BnCG5jq20LpJWvzX+MTSydiAJPneSIyMg7RPZ
         6R6FTdAYUZ+lArTujPz3C61KLeQAemVng5wotIvaqkHww5tBnM5+vwKf29eClJw3UhCo
         iYDdTBFlvnh87MeJoeuENM3uPmjMLgntFnu184wgX5ZJPHutvVrXdUPZVcfXDo8+LLNr
         Mp6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441315; x=1797046115;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqkOa3Gsv96zJmb4kt7ijnWm/kpQG77YYSwzofx8xwU=;
        b=cZq7TBBH8G72BOX96HHGHvJ02L+O6sqORIYw1xWTv5bZQds3h2aH5D4vXHIYXA3J0S
         srqlzrCQOnD5CJYiwqMQGIehGnY1GzTQLb4EWTwUa3VcWTYYOFu5wLnmH2UqJz3PYOBE
         4RzDiHYA0VItSQ01TvS8j+v8cko+e1xeJsyH+3Fme3HDcGOmAVQcN1xLHrQx1I6bpaKh
         8vrG7s2wBahdEryQW9Nz5PVEMWN8qKoNgh84CbsWdZiNfmk6T5jyhWPWa2QsKWCLTbeq
         57L4tDigreLm6Spsyz3eOfylY/ZJZ01lxRDuDLw8878WQucV7qVGFoMq1hzHvIbakU3d
         Gftg==
X-Forwarded-Encrypted: i=1; AL+hErH3vGGZGSG61YZYkvNf/8t2JuhVccLRSb4XC3bqvXESVpS0fOEVYtcetwc+EiSwN8Ba2go3i+Cq@vger.kernel.org
X-Gm-Message-State: APuU4Z8LJ/LCEaIvpevxBahtxZ2EJPRq3XL72ZtDpJZ5Qt/z9Poz6WzA
	F3pLOB8Dgxcy1JsJg81dQErmU9boWTYm752PE5Tn5g3bsZRjx4RXmFvaocPJeh0eLg==
X-Gm-Gg: AZFdTZciM39ICHbdFHUo7axpQwWrX0Kv9rr91e64euyqgeJ/42lNFNK0NI52PMng9OH
	VGLCXPdU+IJn0puRVn/Rgatn8lb0PD9QqipBn5gqN3Ystx3s49lXHzfL/pggak8IAN3Vyfz5z19
	31S8vJ9HSUzCSXDCTWD6E2R5ShWQma0HFfmHAPUqaZW6rHuCboYfWvav8WpOTvNIpnCgIH/pqn4
	9oWEwnPbZ2I/Q8YvSUNhBh/A/OO09MKSodNEv/2Ou2J624YMgDWzSFeU4x63P9NhNb13N0g4bdR
	vry3IL1pHzpvpLjfqOGZVc6hGOOE5hip4keE31u0xPlXy40YxJOG5luI//k2I7UcAV0A1Tms/gj
	bWPC8AlCNB0dWLGh1LXklL2VoNVH4riOxdHkeCc5SNR58cVcWJtXJFKlrJrxksSx/1xlEh5F/EG
	z+I+YXcVF/kuVOdz5IMY9/m6BahcMQmtvSxkbyQkbBinhq+jARHz8RS8xt83qt9ndgj5hvppQfQ
	olsQuhmXkuDEW7NRRezboqd53+76c6hDiLtnS6zMEFfVq1O/UsSlHrW26SxETrKRYQVUERWXAWH
	9ToWrjfOEFm3AHyU+7FboMyLyA6QkCIty6Rnq8T7MbLjV2Hq0uQ60yhS9zLeRMRkXU1bvIjqGsx
	FaYgDIi3uoNqJpuR3qDxPCS7lT/63LJ8=
X-Received: by 2002:a05:620a:3912:b0:945:d1b3:f047 with SMTP id af79cd13be357-94a82dd830amr625068585a.37.1796441315056;
        Fri, 04 Dec 2026 19:28:35 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f38b794sm385266885a.6.2026.12.04.19.28.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:31 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:30 -0500
Message-ID: <b400da58b31cba601ad4943ff7ba5fe8@paul-moore.com>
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
Subject: Re: [PATCH RFC 8/32] selinux: use rounddown() and roundup() in ebitmap
References: <20260928174643.2458710-7-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-7-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Use the generic rounding helpers instead of open-coding them, as
> ebitmap_write() already does.  EBITMAP_SIZE is not necessarily a power
> of two, so the non power-of-two variants are required.
> 
> This also changes ebitmap_read() near the u32 highbit limit on 64-bit
> systems.  EBITMAP_SIZE has type size_t, so the addition is no longer
> truncated to u32 before rounding down.  For example, a bitmap with
> highbit 0xffffff00 and a nonzero map at startbit 0xfffffec0 is now read
> normally instead of being accepted as empty without consuming its node.
> Bitmaps whose rounded end exceeds u32 now fail validation instead of
> being treated as empty.  The 32-bit arithmetic is unchanged.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/ebitmap.c | 10 ++++------
>  1 file changed, 4 insertions(+), 6 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
