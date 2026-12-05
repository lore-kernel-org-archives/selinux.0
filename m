Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441307;
	b=ziJ8SLgFlWQMXEbPFXAjBQzYcdhZNwR7ErlGHNfBtRi6R5pmsD4XQyvHY8ah+uviR6VI
	 3+hx0oKpT7WGojcO9azbVetel6h7iaWnOf5DdcrZiL7RoY/wdEFjNM/UsBQi/b+QUyKWY
	 9EufqMeTcfLcZTPFLHzQuRwDryxFszD0PDhUBMzaL4Vwu9M7Bxh3TlqKp2MqUKAEsggEq
	 gmhkGm188hq8zB3wJqQXqrhRQIe/g1vF+89E3/74Y9toyDbD4xsQpnovZ3qndgfsGvAfJ
	 P/zNC1BG6CrqtEAZZVJkmbBEVKkQuxVsVtJyl5z2wUnbrXWHna56Y3w3mCOQLutBY+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=LkFvSR6UV5FDy+ouMP364X56xMLkCwuO+g6W5MvxKwo=;
	b=q55nsFXKYSrYj/nSe4Jv9kUPeggP41iCyG1RujRSFl8cDt3cQt1iQxapwZyeo1HUSbE5
	 Db/S03veq92Gx2fS6vVF6MMf0j/VuxzVK5SkibSNu/exrNmj5Bpfqs2u+c7VA1rO5bSev
	 yz3HwOMNyZ91jKgtYPg3vI43IK78qfBA5No9BbF4dfsf50b+5i4Y4Q7s8YvGejG8H3Hus
	 U9jZtmLIc3pL9vR6jhlgHwXnlX3kaq2yBY4Vy/sZqpxbXiW7v02tgyXRd1BdGIqDpCa7L
	 fLRiE3frDa1H0M9cXgaFIDPwuTq/yPqfGzwuu94fEYVz0YMKa2e6dqBXtpKUmuAs4/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MuUqJfgL;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E8A60A3822
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E8A60A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MuUqJfgL
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c35262674so11683011cf.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441305; x=1797046105; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkFvSR6UV5FDy+ouMP364X56xMLkCwuO+g6W5MvxKwo=;
        b=MuUqJfgLTkBRg8WFRAP/HAw/3j2WvjwSztM2+hHY+lZrqbtISfOsMtV8PvZyTpynoI
         ht5YwtcW7BI4IUd2POSaVDjtQWaDEWL41txlCj0C1rS8+MxMxRR2Zdpzn3yR3pHy7rqI
         Fj5dkrTZ1aUYAiu9UDcIPNKAxUOO6QTpiovCOAvf0JWOByjirsFWLHE+GL1fIum/hcuE
         qw83X4k2HD3SbtOzQgilPfAfsPWAF54NCuXNGyflteLXx10kP5ZW/bMmB7oWlme+W9z/
         8BJ8iIMFkhwyysuCDrvJmrDekxDs7UeauXyqNT2ZErBUm99uW09S2KVK12xg1Fk/CMLe
         O5hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441305; x=1797046105;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkFvSR6UV5FDy+ouMP364X56xMLkCwuO+g6W5MvxKwo=;
        b=18afYWmvwPMGx9Ci+EM6AaCcK8sjwg2f6DLiiXsKT0iEZGEvjM6KMWkVZqibB2E+Qh
         M5an2atRO9Y7lFZpSkQunDZNdTvVPWr+izXs4VxRb0/vjOAaRO/6N8x2Kh68kGPtcCTx
         M/H+69+KhQfAiPCgBMBPnzhzLrCq8uilNxobNnsVv0ESYl/17SAB9IsXf+EYZCoKMZcD
         Ua9nCHsIz3Y5f6ZEy8+qb+UyidM23rGETNT6clmNaKA75L6BV/04sjEDWatB4nsGlIkV
         cc9iweK8erDtnvXFEbRhPXW97ldEJWpxh+xW74k+8SkJJricHwtpADoUrhI9gAaJ7RiS
         vJ5Q==
X-Forwarded-Encrypted: i=1; AL+hErFTKUAjXCZWyOtomtA1cMD7IbE+XH7KJI8T/ycFVr0PxLnLJJQmrselQkijYObJd0uMqyfGaV0Q@vger.kernel.org
X-Gm-Message-State: APuU4Z80kGj0+usXFs3p4eNwWze6GvmbR4UK8iVNLCufmtOV+OsAfj79
	vIeQAMShL+9tzgSvtsqmEyISqlfdoQGYRsonCT2GITOv3OxDWBmioqosqEoRNFloAg==
X-Gm-Gg: AZFdTZcVNk0FSGLD2h9JUJiTuGnfhFG/se52tmMbhUGsSxL+3VybSJenkLKpOt6lQuq
	25BRmEkxpW+E5IMpktglzYMUlsM+c/gDDIeSvLydS/h/hdf1Z9P8jFqcuN5pv6uUsH684xJEnFB
	PQ51UawA9fB9q4OpejwxXifgcDz607uNVCDRLwwFNJB2zMXoFJnNRWKz993hX7W1BHvek9brQL7
	wrdFAhgqMPaZwDvXK4Pw51X+ENOWL31iHgamZh9XF4xF9hOKqzJX9bbbravUShKKkhOIcjivCJA
	7T5JUjlqOA1O4xqC0tG3RkFMU4im73YCt+hPecnIZmnJFglk8pledhzJ+2scTEj3CZxYZ4j9E6L
	klafonwm3GJGn5R4PXLMOJhr4IifDdyt+9wOAh1gBexHDQpUDRLZiitdOnL58Zwsx3epLvu5gP/
	w5iChxrbvymCDN3XO83TKVi+LG6hl1fatbOZb4NgXaYG89a42Y+MX6w3q7+qRDoLBod/KL/q9YS
	FDjv5uJkSM+g6VzXWOUtA4Mtn8D5/0LH2+3JnV76Pq70S7hKmSslOEPu9bbsKjH59TO/NiLlPKP
	psIE2cVQMXzaDg91C6spK0g62x/rDvJ/38wlTu1c1aSLLK0dvOIGyN9jQH2uNT0atgXxssyP3JX
	zylhHKWXE3XNJKcLDgvUgsHhbDTSxEU7PrrP0AAEdhyiOZw37A24=
X-Received: by 2002:a05:622a:58c6:b0:55e:2b17:b365 with SMTP id d75a77b69052e-55e38f9e886mr65729261cf.75.1796441304994;
        Fri, 04 Dec 2026 19:28:24 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm37032986d6.43.2026.12.04.19.28.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:24 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:23 -0500
Message-ID: <f561007ad80e69f45fcd3ff1a29b48db@paul-moore.com>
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
Subject: Re: [PATCH RFC 3/32] selinux: use kfree_strarray()
References: <20260928174643.2458710-2-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-2-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Replace open-coded loops freeing an array of strings with the
> existing kfree_strarray() helper, which also handles a NULL array.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c   | 21 +++++----------------
>  security/selinux/ss/services.c | 22 +++++-----------------
>  2 files changed, 10 insertions(+), 33 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
