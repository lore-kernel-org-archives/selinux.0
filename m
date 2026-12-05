Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441328;
	b=1JSGFXMVXjz9EfqElYj//g8rAqwVm5jcjvtB2s89cvOA+TzsyzuFSpM9urDpUxnzOv/0
	 poOhNEW32TzpHR98Zd73gJJOUjBXG8q863+27k4lPVYWLG3/aS07Agw+Xz7ybbaTpAEaw
	 4F3o6DX5zjmuWxZ1Fz/YYWzDvgApaAc+7vRpAVfj5NkaTOmaTAAYWgBh8DWoc8OT/crXL
	 jZPvgd2ilqseKzmAbdW0RqcHCfxsifEDA/y4Dhlbj/7X0HiOvZahmJAWvwvcp77BPT4Ai
	 rm+BAnOeVPcLcy4rnUk4N481w2QkDbgsErkmHRL4taqTSgXseoPVk1fPlftHtgYU9aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=EI5cQvps3AafgT4IiE4KPYVVGAqLxMXBCOcOU0lml0c=;
	b=lIVYDo9faCVDnikZz/e8vOQwfTfC0SdM36nQo4wX4e+psyYLgVDvx+S24Q/kO9A4BjGj
	 kaX25RBeXgn8MVORIZz7gNCbbJN05Mt1M8oGuQ4OtNEtUcDBqZmRjOX+9xnCF3+Pw2g1y
	 Qcs9Iiu9ZNHxJnRt9TRp1I5h6JvUX1RTRICqeC2kr+H4dOjzbQpp+20VtkrWgklU8AvlV
	 0S9A+Z3xLtNLmKECu6F3Pc9ybo+pl/b+tAlpIqKRSSOPwStjIw7ti5uRtVMA4CaEcjy13
	 NnXBNjJQavGRjIpln5UxREXGsGF4Q98sBOr2QHOCJfegN1cpptHDX9Rrlyf+tGw7zBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=W6iasJMX;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E58B60A2626
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E58B60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=W6iasJMX
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso13898541cf.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441327; x=1797046127; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EI5cQvps3AafgT4IiE4KPYVVGAqLxMXBCOcOU0lml0c=;
        b=W6iasJMXWj5SEoNRYq/RbXOgId+TmSFCoxYUNMtp1+IjAmPi3fe/Ke6UaexIn4WbUT
         DpvJEeC75L1tz2JK2J1epBU9IWQvr7aYby3iEAGMWOj4AZuADjZ0nP3nhVMn9mMU+eG/
         zajkkLZiaGuMJF9amw/Y6QA7WuxY6Qz1UZUqOgF7aNiJpZK/2ughSvyvVk3Vj9r35X4u
         +RRq0tkNQnzJktl1sTSekjo9GOumYUvxlkSE8DuepWbjQX53p4BriCk/6/DkoT8UNO1z
         OHX+xxxb11kJ0Gf0fxYV82i55ZcU4pg6sDzqK4TGuf3DSMxfxZ8W6meqL7OVHADvDmNM
         iSiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441327; x=1797046127;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI5cQvps3AafgT4IiE4KPYVVGAqLxMXBCOcOU0lml0c=;
        b=i0ulsDRa8+BaVPkY7J/NnMs64HwM8s6O7ihLeyUzgFScdoTlIxAHoxuagxYhODcodh
         WbXkV03qrmO/luQ1Lf0TDpKw+OtE11aYl2uzuPF/81hUjsdAc5/UNFV1FF5bhYeBwSrp
         DKyOYq7Chj7u7Nvfp6/r09q+UbLOvr39zkpH9Q6whhp59KwXyMwY7uYSIL0d/PiqRYVw
         IVl/y54x5rrhe8GU0o2VLEypTcRxcH55AmrwnEJKokGzqKYPmJ67WirpYCfmjv9OfrRN
         WI5LdYHw58/dFfbs4EID0gAkRsCzczH9O88VwzF5Pq4Jz9i4gRF+4iR6Avg7f4+YvNei
         HUDQ==
X-Forwarded-Encrypted: i=1; AL+hErFcbDngdDZ2fgGbYTduLygxjpo9sK3ZGM8ys38xxytj2nWlP3EwpLznKK7A+deTy+dyRTdhRoOC@vger.kernel.org
X-Gm-Message-State: APuU4Z+vh3qE8yHxcWhfEeOA4xYSPxqBrLC0vab0jrAkTxGXovzy9TyK
	B46yQmDLh3VHR/dgYz9HQdoMJ083tOyrYGr/Kao0/xarQPSU3t8utie9gzqJhlX0+A==
X-Gm-Gg: AZFdTZdaoXeHn1totFLGTtz6Am+f+TXSAotdHKTX6WqnLRdeSqmGmY3xVPeoCOMeCPV
	zupgmle2hhs3EtA1t6U7kEE0RVnSGhcvvf9T89cV9dsO6dOXyJ4VMTOgU5v9a3PJtswkx4C3R2n
	tKXT/KPnXwxkJ+t7etp+Q0mMsDGIeUAgSsS2umRYyzraSECYeepyNg1iCWXlETEtLgzigJY/sPN
	ZAiVKEA8StHbug6FIKDblskaALsz6/HjZYtLJfWG+NIHBlOEiYy4/srtuOIkZrtb1hic8MfO38S
	4qZACC/DVrb8n7oP1CWhMTUUZwH/Z8rcs0AJKCpBKeWO/zZOtQ4OeGXUowmbie0upbBVYEV07XA
	IXcIuHVBDzqiCWj/uOIxDSNoj9yxjVy0QMsOObls4Dj3AQdJfSDc6AoN8knOrALHrH/R9mGcsXB
	NYc25/ID1O2ABC5X5VvkCgg6uPuA1Wr9Dqyj9/ELVylx2a7gGcoABtFue83o7lscEpjB8ZICG/M
	+J33Ph32r0fLBNRYeKyUqWPwSnKJDnpyCpt5DCMg42xuB4blySkMVC/Gc02erwSALB0a2cX+2CW
	FBdvOQ0U9pLsSQUm73I+/zMXVmhlgFNuGqXAa2JzrnvX/IIL05T4uV1xOEQ2AN3NMIiP0lPu5Qd
	R9o4dsxJfPP+N0LvW5ykho8IRTKAkDQ==
X-Received: by 2002:ac8:5a46:0:b0:536:8bb3:ee45 with SMTP id d75a77b69052e-55e38978874mr65834721cf.30.1796441326581;
        Fri, 04 Dec 2026 19:28:46 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b381asm37096506d6.41.2026.12.04.19.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:45 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:43 -0500
Message-ID: <f818a74b3bf026d483807d451d6ea2ba@paul-moore.com>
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
Subject: Re: [PATCH RFC 12/32] selinux: avoid context string allocation on  getxattr size query
References: <20260928174643.2458710-11-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-11-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> For a size-only query of the security.selinux xattr the context string
> is computed, copied and immediately freed.  Pass a NULL buffer to
> security_sid_to_context*() instead, which only computes the length.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/hooks.c | 15 ++++++---------
>  1 file changed, 6 insertions(+), 9 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
