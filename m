Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997863;
	b=EXOH6AQTE2TTV8uUYb4uIDbYDkzZX+/E2S5+U+kBDp6W0hqnNmfVLfymINZ0biN+k/h2
	 VcUnxhSALPQ3XCXjyxCh6bbgYr2H1CSSGS11ZmlEsBE7oOBqkhs40+I0Eu8QyEnJhnkxh
	 fnGaWRDZ+pmzGpEC4oIWtx1rWIEDWPKHXfGjpX/Lnb5nyWnYv+lJD1/U5vKQ1JqTlgbxL
	 eOTQjxOPHqxFhP3rDhwrVoW95qQuPNCRiNnAfTtc5yUboDBb2NgSAkUs0JZuqdKnT8mZ+
	 LP49kSbKjhUVBibIwnOOb003zcp/DtqlESzGALg0Qhl2JoecJYtQbX/ZXIgHoDNSKlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TzM9LnCd1rbZjjzCl3ZwbMpkHvcloCHFAGo4y8186kU=;
	b=cclIOjeoUMHlFG5xirHMLtKeYj+qc2kTNX5rSAoG/J9O9aU74IjmPpvpVBFRZIURL0qU
	 9D9q1ixdnDXxMstwBuL7WNbL1ppVG6dzGqW2id5guL+pm+RT6Ovl0X+d7XHbZDOGmFwG+
	 49Op4EQDvKHWQm0A2nu7mVFaW3XVbcBLnhIsLhE/PXsPH/bvGMb7pemsERV04ExnUZTPI
	 KEktyfsra2uqmRSD7CIoc1w0696pWBY5c4TRDCl/6W5oM4vGLidHZVZmIeyazeauoSwaI
	 PEexMSa++XOc3mLMLD7yyqECxDhOArubOPfoyCjVdz9CsSypiJjs5j/vat8NwlkGgmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYbQBRAj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD4E606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD4E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYbQBRAj
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67bee1f693bso487819d50.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:04:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796997862; cv=none;
        d=google.com; s=arc-20260327;
        b=jlx7KuhcVI4DYpHTxhosCuWpb9vDR9bL+4CFkjrwoafuJgabEtdf8iZOvxu6g5JkTz
         ntOTlBcH8FjdaeGUpwtt3BBezXBSO9BlSyiUkuGdXIu56d5qc6Y1XDIxkHh2pj3HTqOL
         LVuV32f3fYUxTJ3/LLDICRGr9xvVCT7ItRYoogegTo+2ZI2AidCDInw33c04cBp9r+u0
         WhMuA4VMYkoI8MbyqoIL1CLusnncjLBpQzLh4d9Y73iRmGvlHlzNt9Kyl9H6dT5wxEw7
         nrSIsdAKBDo5PQMj2kv3qZmku1UEfsJ7hpkoIeSMJzfr5ChL1kuUu2QZdXh8sHT5KEHy
         UIEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TzM9LnCd1rbZjjzCl3ZwbMpkHvcloCHFAGo4y8186kU=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=RhAWKen0yQlEt84yL6mYTu62evdncdn+E+FQZwDHQXLlhkn68l4dbKXmVWcvaZqbeb
         Tp8xNKwpXGk/HgyMHquaarIZLhHqyisjOGjVBbARA7FPLTCFYM/CDRA2WkXM+b8Ld1DB
         K9RJ7mPlID2tKoUBsUmtmmfQBJSGO9E9YaianP6aSNpAQrHYBAVURsVdYnPhsbcnwwgC
         tt32xsrdNQDsGvpwCOYu5NAyOHDdtXNxKtWl7uYavSNgCoprxllsXDkvT22di3INUdi5
         a8/YJc36B82e9hYKuZACFZNL3dSLGvwaMmuISoZ1GXC6PAnHJmTJz6jocOw/4UyZiM90
         eSgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997862; x=1797602662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TzM9LnCd1rbZjjzCl3ZwbMpkHvcloCHFAGo4y8186kU=;
        b=OYbQBRAjI56kjYAPaX/2QqHNMDzajH7jqT5VBTUbTkYVfvT5OoYgBG9o4BK54r5cNA
         FhG/8wVe7hP+NG//T/Xitvfun/t3XYuazz+W1b4kRCnGPignK50aHaPOWJeYi5FzwQxT
         +6sLEz4OeBUrvpbcey4lKXb+t2D6E5lgyIEDpZcX4xiTVwGQ227+rAQl5EkEEumBOPYS
         wZMf310Yo686pqEii7Bfp86CVbpqV+9lWhaNQ3PH1SluDjqU1gGFWRTQymPS7AVHzXIO
         pzKMU5++vdYOX03rwSBJ5apmRTO5qsbsayUEW+LYnr2GgeCj4McGR6T8OKVKug2rvrnu
         BlLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997862; x=1797602662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzM9LnCd1rbZjjzCl3ZwbMpkHvcloCHFAGo4y8186kU=;
        b=JoSP+BJIJqVlefVrpS8+UCaKhZWEHgKhLLsQDiFj9675LwQ6AAzQaYycci2xm+xwZW
         HQH4mubEyh4XS4NRJ8Z2PjVHoKZrLL7ekd8WFgezQ6aNlnitx6cRfFdrOQOqC5sCGKWk
         pB0L/mU3kY7xPoyCB9MhdTkMofEw2dQQ/qW+InfoNjPLWvnymHPUfgexvLKpXeLjfcoY
         AEcPDyHMGGkeMiohBZtfx+RcOiVTPzHMaplILN/D2sRXUqBmYTU79l5NWSEGVVeeUcTc
         FysMa4BYGwG9te+zEM0hjbAjFi+mh08S22zcCTSCBrbnND3f7DVCVHoRfGskmwlZ0315
         i90A==
X-Gm-Message-State: AB4q+uFYSsdano8nmRGT63MqfyvSZmk2g3k6dZO3NwVttVifJtSedu0c
	STiohWuD4aXxj+EIThcK+L+gGKmY80yoXoUzFGVKjtnAuFCvJe9gbmxEpduxzEcpNs6KKVXh54I
	y1xt0rRiulH1/GSaAM8eGd4I//V7v4+q7nWVc
X-Gm-Gg: AZFdTZdFHUSZprKsroQ92tsKgKnZweIV+VXVpbodEftjXOBvZbJQr3cGzDnUfN4hxXI
	dy3sIehu/K5m+PeSkhgjP78Bt/zw27/vLCDMl729i2Jb1n1rbLELOzXpOXcof44XO8YXtRz7yBk
	JicPsO3S30v+I9jxubc7AXF+s/tTwViPQ6l1d0chl6zwOWGX94qJ0vUuiTm/ld577FWmk9Xg8yq
	KeCrQSNhWV2I0ry+EfGbcHoWDcyXwJdZJgiZIOiEJCOVD2zA1T35fxatsXQiSeebwJIS0Mhv5c6
	L/XFulrsZiTUoXeDFdFoi8g7u76yRTWKNGV0CKhOoQJnQgFsOtL/NIXArOR28X94lwUzezkSzqr
	UUXfppIA36cwIq0HSfNPLhCqX+GHdx4u8fnj4jg7SUD5NOukt0Ot7jdMmA1YwzRqSChvYEhKXyF
	skYk2x9GPoCrV2pXr2SRWBid68Ff5y8XyrwDbnEfiHxJPxp5oC2x4SwT661tpTgYVsVmga1/z2q
	2DZg1UgTw==
X-Received: by 2002:a05:690e:12ca:b0:67d:9d2b:91c7 with SMTP id
 956f58d0204a3-68050106469mr2173130d50.54.1796997861203; Fri, 11 Dec 2026
 06:04:21 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200811.28074-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210200811.28074-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:04:10 -0500
X-Gm-Features: Aa3M54qFrs1etmxgut20HRcxYelTHwi_JuoqAobqIBNwR2CRemVgydMnDkEQgDo
Message-ID: <CAEjxPJ6XWfuwPdXG9R_Ne87q2emX5kHwLsXupG6DA0sCJk5uYA@mail.gmail.com>
Subject: Re: [PATCH] restorecond: read whole inotify events in the user instance
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:08=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-46QWN4RT
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
