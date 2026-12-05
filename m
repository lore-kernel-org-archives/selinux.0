Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441310;
	b=XdCKCK5vnKPxS8OQrsFLMTR+WJ4OKkoTMZKYNhDs10/k7FFMPRw6LwpDM7EVM3k6GyaA
	 XU87hxXcFaWjgqplugxQuTJ128lvSphfcoCsH6/hHWiEeQ03BeEn7we9Qll6NMzwsVNgN
	 g2VyyVId1pGyRh4Z9dl5YnobwgGOYxoUN+m914Z88pqe6eUnsatxp3hMYxn0o0OAaNqdt
	 CjDDZ4ksGyAekoTWPgdNuYzYXd1mtMUrkHxaEZMPYEGxEiNODLv9+FJEMhxvEYOUx7hSk
	 AHsphuPNHrh1v58X0ioOfnhWJelzhYxl7gc+QaNxUGbQzAmIw2isM/oGx6bqtbqtxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=gF5q549SG0yHkHjbirlk9WTU23GnjFbRWkYPGlz00hk=;
	b=AMK74xIqTu7i67Ko7mN7kUmX2xvfKHEdd1wZrrxEEWduJ1VPDtEgdBFRzH0AxmRu7mY3
	 i6q/n66lOVSZMA8Mz2fLcBPPsBoXbVDlw2dp9PJ2p1TCmNAxqvhoQG9ONkRf3H/1/ZgOK
	 J8xQXW4vlaiuoEU1MzbxDyo8FI2BqfwmbGZg5dm0DIaMFHMcnMwErhB2zL4iRYm1QLpju
	 aPRlJUIccyvDZgkGl+KkUfnw+mvd8cj1rBE/nQVkgWK/RlrX+S39MaSpi/g1NBQb8sEju
	 NqDAGsYQtVyrMn4rfKFRO/YL43nGgFX0eaIFfdUF0rTLMzfdrYiUArtiYm4UxcOrLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ZUyfwt+B;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A64606C294
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A64606C294
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=ZUyfwt+B
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921df8ee95bso16484196d6.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441309; x=1797046109; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gF5q549SG0yHkHjbirlk9WTU23GnjFbRWkYPGlz00hk=;
        b=ZUyfwt+Bbgve1aq9f5qOAi2Jne/pSvRZ7QI71P/JLgTya4Ry9mjTK/FzagV6Cky1hn
         qw4VHJbfL1n6lANu7B8z313iAHNCsB8zMZEUCHVAAIuQekPWRjIcQaBEItNq2EvqBxiz
         R7OAs+DzWaT5b9vOBsFiJ/9N14BKPehk+4HkKMEEHbG3hkK10vfLHDYZI1vnjVb+WSvm
         PkZrX56mh0ZyAeWuA03V4w7Sr4cn2Ibq1FSXlfYUilDQxW/AymI6rybGSRLyilIsGQND
         UR0tUJCQgeU7MdUSZUCsy/wPdB9qqXaW8SzxXTFgSuXkpQ3KXF0REwThd1bYXDYU7per
         OG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441309; x=1797046109;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gF5q549SG0yHkHjbirlk9WTU23GnjFbRWkYPGlz00hk=;
        b=K5ukVzeVf+H/LzFmy2a5S07j/ia558A+6XP94jrdOUNzTJFMsvuVoLHwTrvqunkJsd
         0DEPy57k6ZpSGNS9VviQ/QFfK1BNAFP2LV5ZXMTldY/9MHRq1f99RYbjqS6Zoj1kxNNM
         zqExTHTeFI3InZXJXWpAQOZDuFQvD76fgR4+CXsxmfTsBLBKGZPEp4BoOa/7o0fgy0uc
         HxX5vj/iegPldtIghZSZcsGG2w/SRkyzPQyks4vJppZ7mSJVrVl0MFzzqEm/zi7jVnH2
         jEqAfuxyszLp4yLvo3Uxph4otp0JIdKcuF950g1P8GQ1N4KhDraq5wxSC4JwUp/M1pXY
         OirQ==
X-Forwarded-Encrypted: i=1; AL+hErEi3nF7Qan1KQGrhxU85p4Yqp03FnWSd/s+wjqDwWtqAeLHc6qylmF84wOZ0TB9Rc2EPsEBwk6q@vger.kernel.org
X-Gm-Message-State: AB4q+uGGBrApL6Nzto8OfN3a4KnSrYhFRZibYRhS765ayKaPy7RXI+Sz
	8fh9MVVPV8F1XYn/LOQZM8MEYtGmogdc8FP+lDRcOQM2kJCPDEJSNjosrJqkrQf0QQ==
X-Gm-Gg: AZFdTZcLCGSXeHjUlI56Hwl/GtFx3AguEk2Ynb465QtcpHmlrH5MugL5guY0mllZ2Ip
	3Y6UoxOpoM/kW51oF68tLK/D5/3TvoWYwNIdaNuRkHPbfBfs3udmnS/G2nHVjGIYZdcMA1G3DtO
	Z9E5oyk97Jzp8UBNKR5DOUuOQ5a7Goo611tZvNPNfhuevKmwQgdNpxW9vQQDgbwirbB5MW84sbh
	FFboLlHrpX7ruunnduw+AZts17UUT5Rx/UJLooY8n0oXJOH+9aTLYzRthLqHIjk8u6dMUnxPdFp
	Cq3T+ZTc6R6H2Kra1OwLzH4HF7Pz6eqGXKAHEixnZsgeUqeB6pGjG96u9+cSa5zI9C9duXbtYWt
	TD3tZ4pUERP2LdWfOpzNuGcvuGyxkAgejsD3/eDGhenBY3F0X1FCyz37kb/erCmcyFbY+Vobkkv
	cqE/GzWX9HEXr1P+jd5t143Agk5qbvLLXCH91SLIAc581QcSdQJVM2yoR8YYXIPiZ554+b6H092
	XHUaaoRSHgENCIQdNVYC4pVE2I5OTS9UVhtz7SV3vAGeg855mkkKWmgJprOaIzUlBXa2Hinalad
	wIkCUBUneqFuTIi72zIoFfn/zN0EK6R10acI+gioffe7MLAMu0vGwuhmsAG0lnJWjcJ66QvEW0V
	EL2WLw/+Kez7GthwzoLPsY0to+dNSfT/2OOSGfmh3qmX6NJaPpg8=
X-Received: by 2002:a05:6214:5b0e:b0:921:d702:f4cc with SMTP id 6a1803df08f44-921e247c153mr66522346d6.42.1796441308937;
        Fri, 04 Dec 2026 19:28:28 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04150b5sm37873726d6.0.2026.12.04.19.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:28 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:27 -0500
Message-ID: <6baf7b74339d9faf8fd85f015a9753b1@paul-moore.com>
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
Subject: Re: [PATCH RFC 6/32] selinux: use memcpy_{from,to}_le32() in avtab
References: <20260928174643.2458710-5-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-5-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Replace the open-coded endianness conversion loops for extended
> permissions with the generic helpers.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/avtab.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
