Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998085;
	b=rJUMR0dnNXLFvbOah25+hwt75htPLACufbWsDz+H3a7yhGF3wUYzw88cWqyVOrsHa9Ws
	 jpxA/XCmWxS6mrknteghLvY+5wgCYeb7L6jV4Umm/AxB1pc//nrC8Ar/paz0eu9dbNAlh
	 HoviwEsqBPWGOpz9ettCLF+wkq3EhZALktNuUGvlcDSSfADVJZ2j5Ukmk5NC3uSovlMGI
	 o+WGLg+vA36tFnavLovCUwBSniYmQ34RMu7+wrJ9cHceOX+VGZvJg5g+G0QWEpWi43Lew
	 2nomnX9sLyEqkHlzq0IL1tG35QbPcd9wncOrAWa3Wj6xBraCpGd59tssRqkhMmhuiyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=agsVNRGQn5ifaRCK/r/E9uPKFwoTI0xDwe9w5XmBpYw=;
	b=whyDfX9pWPhxA67zlKFzD3ZcNGLromWjWHbu2uJPlivDxbpTAbr0ezuxRXgHOmzSN+B2
	 ZIKChMO4Lvj2lgudUNNor+cU6pKdzZ76s0/W/XispEv4yrlIofOjKRbAl6E/wWQZj/Nwx
	 vmiaK3IrwThSPunEMwTJ9spwFE7faO/u4jP3MxbXyAVFBeOQadLAue+ZNQPcZoTXHlgEM
	 pJWT18YCcjSDCSeZLQQpe55kmd6kCyEoydrxfnrBTur/B1FdcW8R/WHrTMxBz28XW6EQ7
	 IP3bAuaqwkgDsVBP72wfYzcMSno8TOpTzKuKeuUmE0eqaMZPtCPy/w12H/lgoAVhSyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/EHVOYM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F41606A325
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F41606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/EHVOYM
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67c24619b19so767943d50.2
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:08:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998084; cv=none;
        d=google.com; s=arc-20260327;
        b=eMCtVEhn9oGReGhi0fRGofEvg22UP7wVd/KNLHin5A/kLVJ+L60anFOkaNPEmdFbgN
         IltvFoam4cJ0F0LThRqFOKMSaC7Pe10UkOiZrEptEOn3Cn13YwNyOhBD1lpQp7Fe724l
         fQgK/QRUQlwBPaya4q/xrkJk/2MGl1K2Vf0Tjlwyde6TfnlbM79oXx5v41HzqwQ2VxoU
         hNEo22zA7IhmjAQbLXfunqn+efHFBOCOhZ0I8wpRheFECn0S9hhqA526gHnYovOt3veq
         vZuEnu34pJXj+vzmDHPt5xIQgvE1A6DXnr05+Qf4Oa6k3lnrgJa2G47UIDDUyOidkoPe
         s7QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=agsVNRGQn5ifaRCK/r/E9uPKFwoTI0xDwe9w5XmBpYw=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=QQvL8JzZmZWUp/OmZQa3S0yo8uyF0HsWLL3OYdgNTOPinozHcLmhtCH9lKWsI0tAiu
         0/nF9aaCv2eFxqrDR7SiIDHbGgS65GY1o4GPb5eJ6zOKV9KO6u8H1uUs9gDgje7sRIGr
         Ew9IVvm2XbqxTnksuWwkL9jMaMa9uevNhyIPVDcgCJJVOjCt4OaKUSoDyzwwaH6dECTh
         kEd0Xoad/asfCTWHbaEQ1SA57gJYTcDV6WQxpq045C6OmN2vcf/bchvWYgrldtXlZIxU
         /pJybUli0TNBdEytgZecY/feLVllETj8yMvoAv+OzuQ/+GvaZt6yeGt1IV0+A0KU+GON
         1nBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998084; x=1797602884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=agsVNRGQn5ifaRCK/r/E9uPKFwoTI0xDwe9w5XmBpYw=;
        b=z/EHVOYMRrGU25J4KXVjwRrbGsIauBkVg7z+aUpu5uUsb/GwWSvtOh+3mFKPaQd9Xq
         PLh65FrgLrGr7BePtz0GZJm7z8HvS1E2c3mqZ27Ldfh5X8zmefF7ttZACd1/zHTNAPsb
         9+aVR89tbnPfndzAWqthybXAQSAady1Ete3a4lStbNzwYWUrlSlhhpi+73hBtpWquOHB
         7tvb8duCIJy9Ua7oLzWlWjN+274Vpv1ZxjJcu5dmMwm5PAXr1M2xWY3Pq+KKQATfx1Pe
         VD3U3A3hJ6ri7PmFS563mftKZjL7rfhvw4YM+4ms5fj1xT5Pfi/40hjN7pG0kGxszNFL
         eWZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998084; x=1797602884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=agsVNRGQn5ifaRCK/r/E9uPKFwoTI0xDwe9w5XmBpYw=;
        b=ueSQiFQJQnsYP/vitnSokK1ehVXTcH0MrIOFgCBNJyzEO/+cz6phFbnlz8cwdCVfrN
         Kg+4x/3SxgNQ1pujdfK17C/M7fQyq76yu94PallrDbMMPCQCzXwvhcFHdkk7FbN23II4
         vagQcHA/GrS+4Qy1R6LNudAt0LxPdVNBijGVA2qkUyJJoHKvaofqgfsrVSK5Vy15M6HY
         dVsoWlPGOVuyjj0p5mmbvFPAHBhtThi/cx722oRN0ptQhJsHYjwITibZM7eJqxXadBij
         JCWazH1gGCP0mHAJ1pFefOpAwFobvoIxLmlIgWgePY9rlWbzwJncPeXIoW74faR+eu9V
         UlZg==
X-Gm-Message-State: AB4q+uHUmEczCFAK+0q2qcQK7OgrJgq+Gs4ZSjINhYYlgBlLP12LT6uS
	M08PoWNvzTjLwQryi+Le2H2xzscPVaz3yHgoJS/sR0PEhfNw1ZJcw1utAh2iN3MvfwPdJsX/Z5A
	anCTaLIg4CdKve4zpU2AYL5QAEdQXrvrOMC2w
X-Gm-Gg: AZFdTZd4A+f6CWCStMkDGQuAWKSJuFNtm48eK7MArQadjlgxg+WTM0XiG+3y1eHfeY9
	Sj16GieCOC9F69XIo1EoY7L0R5iA1W9HX+F9iJMX7k2DtcGv+Ba6bOSZBBrQbu355Yov8XnDQ4u
	qyUXEft58sSHw/xMB/iiqUOwazZzWKJNBQn/Erw2uZito3gAY4BzbShyexEV0HN0+8cgto8i4YG
	kDY7K+h+hqSlGgTzTt5ozKopKdak3wdrMfJrr5iL6XdZydagzYAidXzHerCyuUWEmPYHnMi/a0/
	CFP+2Um2FbD8ixS/yABZG2i7RlLOIK/3Hk+dl7apjdCZKgrJ6CaatBz49DAP4cCQxsUgTxBTtu9
	fwZXUW5OCo3GVU0wbUE/YBUCXgThGjGaUP37nAO8r3QvoxvqCenpYYK8ZFliVgFE/WoFZ+wAoz/
	NMpBXj3jP3Y9EMKF6ztiHBhpdcVHoIHUS9pgKoXFCy0+7I1JvITxGkqNuXZf0eV4casM4wOS2tj
	OQ1ieRC
X-Received: by 2002:a05:690e:47cc:20b0:67a:693a:b1c1 with SMTP id
 956f58d0204a3-680501f7e16mr948545d50.107.1796998083410; Fri, 11 Dec 2026
 06:08:03 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201013.28123-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210201013.28123-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:07:52 -0500
X-Gm-Features: Aa3M54qR_hyybwfkkwbuuFaVHJsWg9O-7lLu_a8SEsbKiPZk20IZKh5WTbWwSfc
Message-ID: <CAEjxPJ6PjgnCBwDKk-4eAkm9U5wKWFCZXswUUZLfedVN2uvvNA@mail.gmail.com>
Subject: Re: [PATCH 1/5] libselinux: clear the AVC lock pointers when the
 locks are freed
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:10=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Clear the AVC lock pointers when the locks are freed and skip the lock
> in avc_ss_reset() while the AVC is not running.
>
> Reference: ANT-2026-0DAFQ478
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

I only merged the first 3 patches of this series; the last two only
affect the netlink fallback case (i.e. when running on old kernels
that predate the status page support) and had some correctness and
performance concerns.
We can revisit them later if someone cares.
