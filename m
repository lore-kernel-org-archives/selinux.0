Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441325;
	b=kdnSqDMkuV0+dTcambYXLYB41mkU+K4aqcG/QLVX+uxmi7+Mnh9kJNH13JrIxa6yGi9e
	 z0xIoLYa4Vgb3+Cb7gsuDiZtarttACqr8mzwOhO92Eu+q/QFAlZKQ6BryvBBWUSgdH+Cu
	 BKlqtvBady/nObYjDkr0uuqBD3BQt9Y94wSNypK03bVJue2JQDj5bDH16vQEPE2FK2Ae1
	 b/ikVEav/N5xCy6ydqWjCaTUKppsbHZv8LMRBQuC22TwSk8gJtZ7gox8sGWKByNZ6NZtt
	 kK9neQ85ATlLq8lgmf8r5kKduZq41mdvicLtPZYrbj8/o2JhnPgkfgroLEbOpEkjLdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=TiKVxaA5wv1j060PdoEx4lWFJaUPYxpoykvw7Z0GnDU=;
	b=vfG90R/ZPtpu4xljL/BvSnQv9ZTo0VCZKYigYjqpuc6C3FJAT3CJTiqo1X6oFlqLEfuw
	 8GSwyx7hRDCgjus2fRGccMpjAJEybvC4oC7VGBz3sVmFQEa9Q8KDvCrqV8fWJyvDJSyrN
	 wgcrH5L2JXGhlgDpbRPSooHqIC+s0CegMxe7Q+/XMWxgF3eF+tKCltdgl5rw7fLb9fpLx
	 GNxl+mD8ipk76DLJnA7k/rQLWcsbxMnKPdB+sUseMfrA/NqH4z0DV9Be56XpMRF2CM2D5
	 3yD+8s4Lxvw63afdajVsi+fjcwCXn51lMTiCTL4s36bI2/DFC/q97L8wXkIxkdKhKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=gNum5FT7;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D11606A6B4
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6D11606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=gNum5FT7
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-945e6d9ceeaso155353585a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441324; x=1797046124; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TiKVxaA5wv1j060PdoEx4lWFJaUPYxpoykvw7Z0GnDU=;
        b=gNum5FT7zszXQDUbsmqz5UjXSN70kXzXPN5Jx4+V7YbQsBRlSjQeccGFX84FOo/vr4
         Ge2L70YQJxcdUOv5cEp1vYrEjetoOWl3ZJ6bTlplv43Q7pKMV1qCIKrB1etq34uLYKu/
         VQ1Zbq26/LVZ0xy047XOOec3ZRy6Wvpa50O4QL60BhHtrXuoEBQKSl6yjIcuvOPgSftV
         MOQKKc2tpry2JDpcRl8vj0ryGQsgPkHrRyKF6B9zlR+5AACoMWEixs0x4PL6veyGjndt
         BxeGdvacSCfJRfixH8q5sqBfe2SCd5grQbrjTZ9iw/xKWyWQ8GYuukWKG6YAcn6DXkjH
         Ty/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441324; x=1797046124;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TiKVxaA5wv1j060PdoEx4lWFJaUPYxpoykvw7Z0GnDU=;
        b=rNdZC4mfws1Wy07HMUpJNoDQ9JDyfJKKb/4DvDD5P/V3mArt+MlVxtVzgcNgZ+Vr/n
         jNftL0s8OvtlHHEaxn6lRZtH6cfdhKFeAriCgV//0CJu+9HX7Brrim9U0Hr8oUtRxC8o
         OUNWAcpsiZW3CwcSKTLpPE3/wDr5Wfj2CVM5YrONiIqdvVVRNtyYj1sueHZWZ4ENojCm
         I4mTytV8zKw2XmEdqce0nyyKgfswFl5XFtgbmiBDscwthTDwRz+dLDejAOSnAzJc9VQc
         K1flGxtG+Degbic8mRJTsU0Io0UU4kZwTSRf7WMChde+8zshmzR2iCd9yCKfW38qGFPL
         lxkg==
X-Forwarded-Encrypted: i=1; AL+hErEJ3dj9eMuobgqyuF0iscz3/pcw6IssVGyM8MUZNYQVAp47B7fyHqHPwlAt1BehSGKr3MkC75XH@vger.kernel.org
X-Gm-Message-State: APuU4Z8pgh575ETrp8RRbTF9DQBWuBJvPwX5WnFQ1yLwWjCrKJG5vMP+
	YBgt5JR2iYndAx9DI12mtwLPVI00co83R0quaTnB5ZSJsYCVg1Zub/LaH2dokdm+cMC6yIXB7j5
	dmlaIKA==
X-Gm-Gg: AZFdTZdDpKUjASDjtTae0LhSXEhjV3v41ZORYvRX2rPnFz+aHlI2Cqpm4b8vjiHqmh3
	yZ12J4OGwMgNMl79wj9Y+ICkjysCdk8dEE/AGpCMeh3OILVZDzDXlkmOaB0p+iJQp5oz1H1fyQf
	e50uzhvDzatYBWuHd7Y25eCwYcfZ0uI469OcoXUldCARVBjhhpJtXBvkczFel/PzoHbY9UXOeN2
	e20BHhxaz1kQ5ZXmFZo5NFIMLkq9gwyy++6LTqKMIiL96FI5G9Lvc5VX5MSAXD+2W4nbK+/R7ml
	o3CzSov+Kqn2QqWeE9NkEKjPUIOImR8MRlDxqd1jfYUi87oaI/LVmTpL1cIn4j5wtzz0Fw8X+Ey
	ceabDmrpzeeYxqOOMyB3/6kWcJ4AsRPix5eUSvpjY6POF6UrIvZoR9WJsk+kL/4y+kPv19yqiL+
	aMlDC+TTIfUk3fWdqX7/cy88zIqEa9dU2PpxdswD5JPh+ZaHyXC6WExKhKuHpjQ8BbXkvQVDdaA
	QJ4RJLS6/UJ44KmD58BJfbxBfo1YP/2aFcPJXEAtGsLLas5tFoLuulFU0nLGS9DC2jTvAD5Ed9S
	y+dtlJ5c0SbFDEZLPmcFurf4F9+ij+jBC9f5bkfAVdy8lNOOfSnpS9toTEgMk9oCIY66PZRDMTc
	+IeyttiSzAzJsXMuOrSfcw7aiMyVfNA==
X-Received: by 2002:a05:620a:6084:b0:93c:b10:7243 with SMTP id af79cd13be357-94a82692c62mr736608885a.5.1796441323816;
        Fri, 04 Dec 2026 19:28:43 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c0492sm385024285a.22.2026.12.04.19.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:41 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:41 -0500
Message-ID: <36a80a6d019163c6b72e227d29fd64e6@paul-moore.com>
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
Subject: Re: [PATCH RFC 11/32] selinux: use file table names to mark selinuxfs  inodes immutable
References: <20260928174643.2458710-10-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-10-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Look up the status and policy files via their entries in the
> selinux_files table instead of duplicating the name literals.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
