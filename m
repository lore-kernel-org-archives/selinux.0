Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244847;
	b=kMayBBQJeo+Gd70LQ57xQXDAZ2BTsrP2KFfo0HTHsRD5HKaijmUWpVrZAEKJLopl0V06
	 5Ueyd04IFlwJ6GpOIc2xRo+DPxA8sYSMxg7FngcO3HUB+3yj0F+yRi+41klQ1ne5gMOY0
	 Bdxq6TB7juEnXeGxH/faHWJMuRz+Odjp4qE4g2dpTDz280jkGkV5dkz4cc8ddiIDUN+DK
	 pPRO8ol0jKenZMJ5FnDVBBFJYlROgYausEBqHiNx0Mj2YwdhdTtk8qYUovSAfAss1UuIN
	 rJSSrxWQlvwZENzRbxDFmBgXqlTWczQuwW8O/2arjoXluZdgoy8QeWrv9sx5ZWUf25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=2M/aipxXfAMHivUNj+l5DmpkMlppCjjJ1G6mO2Lh27A=;
	b=peTC7Dmbf81tZv7mLWQkAre8xDjCHz4FkNjSUwFgEQ5m3xPt2vNd7bwtxrhywWhr1rIk
	 IyVLlayADwedlvl2iX7aSLspXmKMoZcSqOvzeMVtuwZIPNLmSUT1Ud5x+mcWFvVvaywSG
	 7v8Xt77WhGxrM3vkRPs4hceVsbkr+pyuCsIvxgAm7fKqDzFdER0n5+L9b9yvD81tXKlmp
	 B/V82LHKzs/3gnThPD9Xpvfs1psUedi+GVFwJ920o8D6GHDCJXNxnJBWzSGJh7eNZc4oh
	 QTj7C5Nru4dGzETzJCe4QFYnPq42ugMuaAphsThlvBo1VhhAQY8o9riIlNqwbGpCqlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KR6DrBvo;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C7D606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 20:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C7D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=KR6DrBvo
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-921367ef6b3so98022646d6.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 12:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796244846; x=1796849646; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2M/aipxXfAMHivUNj+l5DmpkMlppCjjJ1G6mO2Lh27A=;
        b=KR6DrBvoY7yM1tpJd0ThcUb6QWCAlL3e+XtZ1URz1EMWy6tX2LrcPXPlo+nibJLIkO
         UdpuIa5ZvxyAdk2HA8AJlgmRkW6wCJqcdX0JCR7fblSXvP4txIiv4JmTlSzaaNrlbcS/
         N/mfUFPiRd3Mc3z+Zl42hTbOYzzwFBKmKI3UQsTyG3/Nwgjks0QxFBCiy3XouRXx9M2F
         sjRYdOdheHJcNDPIZJCt3qg3aOklamONFLOTa+QE04bLIw0s8nRpoH5/KZPxUthJa43R
         XIiGdBZIPRR8whvjQXewtQnIRUvoZS1rQL9vpZVugHhKXIkyXHHsqzkj4BnD5SDWx26O
         H3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244846; x=1796849646;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2M/aipxXfAMHivUNj+l5DmpkMlppCjjJ1G6mO2Lh27A=;
        b=QfKs7dJDuBa9XnipK/Zhp4Y6Sjfmubn0WkHxLu27oArTArBKZqaB/Ko6Beib1FO2IE
         UFxkQkeQYpo0ZO9Rj33XnaMJyLRqB0uG3NseTllSJfFReMbHwuZxIg4x3EMoFfiSJc/v
         AOJuAm/SzZtf3F5NeR51XonPWIrG6aj9RcH7gi4GAjoLpbxkRYeCcYy/isXgerv5kBM4
         2xpPBk2v1jSSK3juZAeXtWVtExvMNmfFixBzFhRUAkaoqllJeRvKqFvvo0+9FvC7k3tj
         SSVPLGDIsMH2XD1SPxa1nL1S9CVXMkatxL7ClCtk5kBzhirkrHPNZqIncjzAcgP5f8mc
         P4vg==
X-Forwarded-Encrypted: i=1; AL+hErGOBLyS3uEZi2DlWsVtA4P5IjUEeteJetReP0RDEpa2tPfGqJmZwUcTx8w7fQP8JOT7tFEj26uE@vger.kernel.org
X-Gm-Message-State: APuU4Z+7dpOgLrqS5XZnKZY34vJkjfnQD/gns0gdx0yi4xGL8rdWDWdB
	mWNZQl11aDKR+fNY9YoILi7muVmKfDeUgu47PnFgLvr+o5s9d878yLctLpwi6skwtw==
X-Gm-Gg: AZFdTZfxdGlzjGer978afdSH4qTZ6CyyMQLqpZwY+2dNpnWRNr2Cdyzc87+2BptOZXW
	7qvPq6jG68IRL/ECg89t4b4Sq9dgpiveW1L76YcCx3mjzLSAVIGbE+8Hkfiyer57PYpOIchXzKM
	z3KUS1b7tL0mrjDM2KIRjlq3A6k1k6t0GD5Ap5x+TNi17Ma0eG9itK5nyYOYJ//cespNzpWCmuo
	Is7XLAYTbjnCg29h3razkyMmmJxI6W+jUbeeaJHXVhanjS5rsBx2xMnTyEpx0y1CqzmYqq2Y4Zq
	RinHRq8kxfmper/5S7sBPiBU9K3E3vbgQoYtUB81uTGIxByeZggylqsyKd2hpaTyduGFrI7lRTE
	BTIrBylMg5wXI4W/LcZeQEIHTn1riy1zc42ZUXa91PaIe3ys2XRp5D24DIkF9C+lxrrGRqZe1y1
	awctbICE7PUz3RBwfCxOSGpuhhEAm8l8b9UiBNEGlAiaz2f+GbTy4Y1P0GdP+ALgKNf21pHdwPb
	OsvjeNKzwkE/WyF/Ty4ckKVd45z3fyRm8fScOjKyk7PAgLYUnuPXdpkbm3FepcCZ2SmABNWIOWE
	FTLAa0SuOJUIaSOdJ24bJeEvbW8tlVgYPfxywALGKTxq2FuaMb3PKznDanU6mLOdGVWlReJqPza
	BwHr1loIc55e+6m9EKvAIMAIpF2ybb595Ra+Sa1ku4aVm0mSsTenp
X-Received: by 2002:a05:6214:2481:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-92191b0cc45mr401978166d6.50.1796244846306;
        Wed, 02 Dec 2026 12:54:06 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134796329sm356743786d6.2.2026.12.02.12.54.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:54:05 -0800 (PST)
Date: Wed, 02 Dec 2026 15:54:04 -0500
Message-ID: <a62ec337d5829553a6c2e9b6dbcdaed2@paul-moore.com>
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
Subject: Re: [PATCH v2 2/5] selinux: restore the context string on -ESTALE  retry
References: <20261109153802.76176-1-cgoettsche@seltendoof.de>
In-Reply-To: <20261109153802.76176-1-cgoettsche@seltendoof.de>

On Nov  9, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> security_context_to_sid_core() retries the conversion when
> sidtab_context_to_sid() returns -ESTALE because a policy reload froze
> the sidtab in the meantime.  The retry passes scontext2 to
> string_to_context_struct() again, but that function mutates its input:
> it replaces the ':' separators with NUL bytes while parsing.  On the
> second pass the user field is followed by a NUL instead of a ':', so the
> parse fails with -EINVAL for any context, including a perfectly valid
> one.
> 
> Without force this makes the caller see -EINVAL for a valid context.
> With force the (pristine) saved copy gets stored as an uninterpreted,
> unmapped context, so a valid context is treated as unlabeled until the
> next policy reload.
> 
> Restore scontext2 from the caller's buffer before retrying, as
> services_convert_context() already does for the same reason.  The
> buffer was allocated by kmemdup_nul() with scontext_len + 1 bytes and
> the parser never writes past the terminating NUL, so copying
> scontext_len bytes restores it exactly.
> 
> Fixes: 9ad6e9cb39c6 ("selinux: fix race between old and new sidtab")
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/services.c | 2 ++
>  1 file changed, 2 insertions(+)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
