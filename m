Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441336;
	b=vj5Lm5Cyth8JHLXf8cGJc7zAn8mCMV31UNeCYbrZn8Sri2ITvxO3MpsDTE+0jmuYjJmB
	 svOv31ZsDgY1FnkdOMGcl/YDcoxBbsyeWpb0nyiL9SvCuGPHxeeeMpuHgd8PQJ3LM7HL7
	 6hC9vTmRuIuRifWp5KyVDqqKWdSkRdZqxJ77hIMXgcIwQvQhyBGTGA1O9E7zS7epWTJHn
	 CthpOO0nO9dNubo/RI0Suux10bu6nIQ5/0Wx1t6YJgQs/sS8SgnXayc0ZwjVmINhQLMjY
	 hpyR+m/3KEvoO2JybEgRxgf+Z686aAguKxjNHXXoTl0Jzh15hjDC51ZpqJNVSHVcLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=7pI4xKoC+D3BvhnpTyIcnBqXwkXr3liqZL1D0mtgEN8=;
	b=1ycjcfBWWSzAYZylahHsxQJQlRujnAK+e7pUZFuXkj/1FsnGyUyj1we8tWwgr7/jFELO
	 +gJiq9FeU3BO4qrf6g2PlDKkSsTc1scyUeGvaWh4Y0Su5xVje9U6Fd29K0fAl7vUCxQag
	 B+o1fnP+Pn7jLtIAnOBY80Ne8RhsAhkTPPli6eriwTmX1BoKsryEJx5jgPLgmXvxhsfBU
	 /1ly6oMb1eKtTlesbPlQNwxvSkAf/oTNgGrNzdfyiOk3v16qKS5eDL3mGGwr4W+FKuR7F
	 yvkOHtve0EAo84ZSDKmEdDTRKKCL4eCf4qoc9RO+ueME8TCdNytqyJXVD2ssbC9W9mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UMmh9xQF;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6208C606A698
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6208C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=UMmh9xQF
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921e1922e92so14390646d6.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441335; x=1797046135; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pI4xKoC+D3BvhnpTyIcnBqXwkXr3liqZL1D0mtgEN8=;
        b=UMmh9xQFVy2A1KApca+gN9bUwHWVz7StbAf7OAkPxL/xs0zMj+pWQeOKO6d1XfwHaM
         tveLqmuPxh0GPomk+7EziZ7nPmJfTp4BoErqSf/vwvU0b+waDGgAQm4vRZAJZhyxHyby
         zHgWpS8nF1cpC8roVJvxPA3UcquLg2sbe5qyL8RNWrNpDW8QxUuWr5G1kvunNABy9p2q
         VuPlxYjQ+Msm+cjeKfBa0igLI3zEmLwT9z7Nj5wyW7Temb0tfkDP6u6MXLTtoTFR1Gjv
         Saqp/GdFkk2C8M7etfl4P6UYBr4YOZrp7lvg4TymLOVsk3HXHHGxxeytE7lL7x1j5M2z
         3H6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441335; x=1797046135;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7pI4xKoC+D3BvhnpTyIcnBqXwkXr3liqZL1D0mtgEN8=;
        b=hmYe0zeiW57vglGSreX8ooucGMfm2Dzauba29Qa+WoN/SwB2XlB6O0rn6zZqOlcsmx
         DisIpjci9Hko6264tWeOP0nzgcHojpW27dw+b8cwfZzsWpOcrBGimV+cbgKoYu2Ge21r
         ychwadnSpyFwcZQzlEpuNwmtPCkLvK/nwXH/K1Ov5WdFD78GjrOR1x5PV58jLmKlNseH
         1KBY7i6AiiCB3h0jXDhRdKVFapKfrkMkZGGPP2zIEdu8P4Ml1c/V3Efz6TvS43JDfmNR
         CbHA1FOlyLH141fwYg2DxiaR1odHWNTLSGYLswFaB+VPTjZ8QaBfW3V2hqrGsFYNJwvF
         yajQ==
X-Forwarded-Encrypted: i=1; AL+hErEH0EfNnUQO+NHnAhJYKgPgwoftCVQ0EhDIzzLY4AjtRV4LRDv+xoCjy5QgANB+d5pWWtD7MqrH@vger.kernel.org
X-Gm-Message-State: AB4q+uGK0E+HZ0SEWJleB1er2rSeWpQfkB9tPMBJ9eheDVo92BupnFVb
	dZFSep33L1eGIwnTmEvNgfmqB+b8oRgorsZ4nWtxYksMOYkPMR2GkZFalngGWR3ZPA==
X-Gm-Gg: AZFdTZeDP79U3AkNe1BQXCMUq2WIEU02pZAdAZeAF9iXZjGG5VGkICdtWnZZo56rriq
	A43A6Gvg5KFKWgb8rTeib4JIqtwZrf+2Iyi0Sfzrw0U+Qlrio5YZpoB5KKtKWAYgB8/WgEFoU1+
	UsaPvXM4bbgDa39GEbiHMFy0mjkAjcon4ZX9oMY1NrI+WRqETYWR04bzIDvW/qAz5haWyR0JC+e
	8zu8AxlEtneNeAZg85NhEkidRudcdaFa//7emCm3Ks7iByOqA6hlIIuLR9G0Pj0hy+I4YBzGz48
	SSkwuuqo0f7JHYQ0lBvbL4I5PDQ5L09bgaowAuw7sLopTmp/oCCf10AdQYYRqIJRE0EDWVGpJIL
	0NHe7FeFtaWB8DgTcTmYaGS36lA8OUlCZOEJupRvBnChAwWMxlFsxl320OUnXdXYTZSrKwmKYuT
	YkUpTXBD6h581IwlQvYAZkAVUQ+fUqikpemFmQnopAVjLM8Bz4UvcvdGpk7u9U1ZznVnggkRzX6
	mx2AvkFBMYTfdWrSOuI9faHmi/W3ASpBIjQgkzXa3qsTRZnAnG5cEBJR9hrIVsbYm1lObBcchNZ
	qbvBpiSAnV3gXYU2efKMbCn+C96fOdxMIF0Jk3IwTGYTex6PwoABSAybOXVBIfgVRHaWS8VJE7M
	3csJ1ks3MugqPSDI5X1keTAP2KN0TbA==
X-Received: by 2002:a05:6214:4343:b0:921:152a:4e48 with SMTP id 6a1803df08f44-921e26a509fmr62957906d6.32.1796441335396;
        Fri, 04 Dec 2026 19:28:55 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e0577f09sm37635076d6.17.2026.12.04.19.28.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:54 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:54 -0500
Message-ID: <98b1e7ecfd3d02da4f9e55e4326cb509@paul-moore.com>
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
Subject: Re: [PATCH RFC 17/32] selinux: drop redundant last_class_ino parameter
References: <20260928174643.2458710-16-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-16-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> sel_make_classes() is always passed a pointer to the last_class_ino
> member of the superblock's selinux_fs_info, which its callee
> sel_make_class_dir_entries() already accesses directly.  Do the same.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 14 ++++++--------
>  1 file changed, 6 insertions(+), 8 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
