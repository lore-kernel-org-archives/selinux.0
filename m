Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441322;
	b=AcHElwvU/bUa+7c9GS0Xk2HIiJxMQV3ODeQKxk2c+Ny+mRSFVcCsR5+Ynes0jIHuj5h5
	 +HYWc4dDn/rVLOxhM0bNUJNIChU2/7zKxfFjB+ZVZ+GvyZWcGXtorMLNpzjvZfJ5byrQL
	 RB63zJS3tI6hl0CTV0FEeZm1nEgI4bcq9zQU24YuQKcnADPvGEnorioxFEIQ2SFN5VmZ+
	 GQiRAquZlSmJ5vem80j0BozgJ+9Z7G6c8jkBUzNvq7tUZf9scj88FhS3gMTYXFqFgRs0G
	 myJYYT/YmPxzTmIXxHseRPrb+sfxXwIwtrRiaaH7k4OD16wTWXSs4dZo221AbrVPF2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=7YzWknBCguHILpKfIpS8Nc4jLipxwQhHndzgOHsFAyU=;
	b=cU68u4JsnQIxVXGcdKLbofQqNdkuwiEM4jBu4g/w1dQBQdLLF4c89qqLCcRVmyFJlyRJ
	 1MLxXTpiENismxRvo/R4WR0LSZgg1IX5s0On6++FsXfJc/OxUzX3q4rorn4Eof7W3Bowu
	 +6fVlDf/DacbPKAKSIo8dKqGBODxenI16tFUGfpvWEVMslfIxi7cmzfXp3nXSfRKtdyve
	 f4v4kMeULFMYFhmllwZlIZjTM5TiMQC7zPpu0D1ybrWlXuL5LpViORpgtqJVOZrT1PO4g
	 0H4PePa1WLyrkwBN3d4VZLCBSFqr/3KzaiXNJEHQJ5WqavjTUpVPJQ8DBNdiNQZKdJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=eXaxHJ0s;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17279606A6B4
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17279606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=eXaxHJ0s
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9215934a14cso18231746d6.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441321; x=1797046121; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YzWknBCguHILpKfIpS8Nc4jLipxwQhHndzgOHsFAyU=;
        b=eXaxHJ0sDRCHUUf3SQFvK+hawIAxvRiDfV8uWBUKqI2VwuG8XaRqa6aAVScnGauTGb
         nd+3GeoDn7tjS8uaU7pSj8qqzKYPm55zJcftiQvjCBq4ddrs2PvkGkD+2WG/gUrqUBnX
         sEFm4s3OrRi/FK6ecOrA5TeV570BuPMOfrOQ5xWUH3pL5F+alnmlp8tQQeHVCHQkePZV
         WeG/tCiQ2s9jjrhzKM6XUFM2GMWNMrdN+Yzyyr7tc6nZEVtKvqMhLe4TvZU8xADETMhs
         KUg4UXcMi5qXZebFCWFNOZpFppaokspG0yfRS9/fSyaH28PoKDxDPGZQ65tIpoDgK66D
         reWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441321; x=1797046121;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YzWknBCguHILpKfIpS8Nc4jLipxwQhHndzgOHsFAyU=;
        b=k3KKY1J7V0EsAlXGy8Q+Yy4pXqiYgk3d0Wy832WQ5MtEVerT9gqXFEcArqihWpS8Uj
         bCbegD90VfSenIlsCO1kAo7Os45P0IBg8mvDwsoN4KPNRQwaWvNiWRiAXt8NhIhJI/Q8
         IbNlTpSVEe/1IGRyrLZwC38Nufzp4iJDAPre/sEw2VkoOF2X/sPekKlm+TXoOU8hGgzq
         zzK5AEwdqFkNhaIV+XxSo0QRgdloMJh16XkzulrmtxMmppza5JrQnw4q1ihlij675hC1
         cjTup8bXQ/hMgBWq2LEAkIjyOGPat7KoH8rMXsObDaKMvS3D5stRo4pgIjy1LjPDaHEr
         dSVw==
X-Forwarded-Encrypted: i=1; AL+hErFIPjQibIDs0eG94E2XBpVPBPi+1Tz3maNcQtsmR9YdP+CiLM+OayqtgoWMGWMkHAahdwPXDqY0@vger.kernel.org
X-Gm-Message-State: AB4q+uEAYw2nfAYD5v8WD9/3qW7hIOJvvIm2aswhqgcLuHBjq4aOqjO4
	LYxe23qaT5WAVtIbAy1p91/8dEXhQo728aS+g7468js/SUeMgQGADZRAzFtDEkPLwg==
X-Gm-Gg: AZFdTZd9dTOCwO/F1VjoqR/s9zqRiYf6xCfO7NKvZAGwm0+9bkJDBMup3uPcCYb+Kt1
	OPi5KfV1au9EnZZQ9uvjq3yH4jeIalkWdiJaGtLLtn2H3WNohFfwroggs42tLSwgHuKNlRv0CVU
	y4uJ5j1qela1+LmW/FIBmbwAAmLAuTb5Eeq3qAYPPj/JujgXNS9xCbFNHmJQj/28UmFh2uYZp3p
	3qF5BVt5Dtjq/bpLEYvFaPal6Cwi9Xq53crZ+xyv0WJFtcoccTBH1r/aMp38/BGipKc8HqVMi2c
	Geu+dadNrkwTa+hNDrv4A53CgZtfUKaKpF7LwSTFfLbdXM7f0FAjjZ9xzD6/dbeLCHpHMjeVaaL
	lwHRrAmg7/gyVIP67vHI0/01f5WG0rz+xMNgshtoBxf4Em3alNwu06MO7gFurJnUY4IGEHsQ2Ge
	3Bi+r4jP/PnNa+t32HwhwrjNBLV2A4i+FAsBTFNdAaUe93Lw4Vkn3/jvdu/cLgHP2yoJyU+pAEp
	XoZsc1JH0QKa2QgZiTvnMSdvWl+9DjSzkU1/D9mtp+N3tZxZPyTK+2kKbtfusSmPMFfA926mdys
	zuKs6tUQXx8mRILc/jI2sXy2oJKWnaOopQotPQhqCKFk8qchYW5iFwx5nfTC9YVntK+bfgvjN5N
	ihcRiTWWGbPoYDy2b1vsH1OMGzw+VbA==
X-Received: by 2002:a05:6214:3188:b0:921:3541:ed1a with SMTP id 6a1803df08f44-921e2463fabmr67730996d6.32.1796441321221;
        Fri, 04 Dec 2026 19:28:41 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b381asm37095456d6.41.2026.12.04.19.28.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:39 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:39 -0500
Message-ID: <82c6012d7885ba292c13720b33b018ff@paul-moore.com>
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
Subject: Re: [PATCH RFC 10/32] selinux: use struct_size() and isdigit()
References: <20260928174643.2458710-9-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-9-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Use struct_size() for the size of the flexible xfrm security context
> struct, matching its allocation, and isdigit() instead of an open-coded
> range check.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/hooks.c | 3 ++-
>  security/selinux/xfrm.c  | 3 ++-
>  2 files changed, 4 insertions(+), 2 deletions(-)

Minor merge fuzz due to previously merged patches, but otherwise looks
good; merged into selinux/dev, thanks!

--
paul-moore.com
