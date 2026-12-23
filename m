Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045409;
	b=i94sI/rf+2SxnWsQ1iVavcxm6jTBYc3XQQUX7Dmi6oQtBbBmjedngLFq0J1ZRVsMzkIC
	 jTvFlgF+NauS29b0G0I1RF5dE4nv9nFYKN/9cqNsIwCQVMX9bMxlrSoYW81m65JBpe8xz
	 YtYakQ76XLjAlCap6mpaYEgdCl96yvAz5kLMhbbTDZBjQOAQigJJwHrRpYmzIITsLfcLT
	 YlRuvMnMwZaqg1tZZUswZC46cEkFH1Eb0LhQayYbuW6j85pjq+H5Njto3jf168tDn1q5g
	 ZbWukve0OR6f6+iWQnsryPng1C2NSeM6OYj9Dkm/l8esyCT2lI8QJXrMK6TbGQvEajg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yzSSo22E2UVVnZ3XNS46PrrmL/BkEjMQmkR2Xi1zV3s=;
	b=F8yB+QMskpF6xBY+p9tZGlSsuB4UcZ/NYwryNT0LsyHG8XrDRtHYhr0hROqsA2b2rJSJ
	 h0kaLwjQzyavXgZM/jzT4qB3sEV9PyPpuEoTYjV6Pn09d7kEAWrC8odI31OvjuuTYP/Xy
	 9bhVdAvL4A8K9OMikaOpdHdQmWOncv53fE1TMCA7E9eVOIc/Dg3/TsQNPU5pnlMTEfu+l
	 kjS6MCgw3BwfYhZ2MaPJjZ3x2FlnGqonqtLiVR0PETEqAXtu+f+IXxWev78UmAuMzXHKZ
	 lwMigktdi5lQQvvjbwT6iXk1+D/tlHc9u04cprNU60fi2ge43E4/xX3yh1aRCYKzWnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozIWwhlC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E280C606A31F
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 17:03:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E280C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ozIWwhlC
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4f4095a7aso19072967b3.0
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 09:03:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798045408; cv=none;
        d=google.com; s=arc-20260327;
        b=PWEX6zWXQuYPy1NLjMunXc15Jf1F7YyGmUEqowVC0NpxVz9S6BoGBPue45EOsySRMs
         QerAoPOv6cp8yVTcQAmTf2kRFhkUPX2ORCMkqU+w9PvIqxRJ1OvvX+4+Prn9Lkb5LnA1
         iXOFg9dtKgQx/a3svBbZYYecmRCVclBmqtG9WNKEEyXoBLXgONzW03e+LP9ZRlQZ/0f5
         r/E8jLRGyw7NcWxnLBqBR/AqQpGXyxtcQh4egwi7W+c8TwiDLOuJ4Nxuyh78yCUfDJXL
         3x4nWkQmWXBiDC2FT1GJuRQBwftuBnKi1mze2zLUJC3YiZ1ARBpXtG1Ho58bY1VRwoo9
         FzPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yzSSo22E2UVVnZ3XNS46PrrmL/BkEjMQmkR2Xi1zV3s=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=cOkJxZN0Onfknffbo26ppd43DvhNk+wKbSopYRzB48GYbdukeGGJewvEvcyNQk4tuk
         omxSA7FMnc0YYy37J9oSnc9b4LH5CygYxwoH0XzsxdmqgjTFYFsf1dCaTgm79a1qu238
         UkzuRUZ9RqXH0DDeq7JfVUTEYsJ7xjBbSpZimq9yeiDXrJOV5Flvf5VAM03FftHOmwX2
         gvjbOGZH4YYou5Vbz31ZlRdt7zBmbSGYTQRattcMPUocsfS1sQu7RNeficgsE9UDcUf9
         AfpAYxouGFPBaP7OjUbzUFB4flsHB47K5Dlay9WlwkxAqFtjo+F+YZrNahjWyZ3/9FrZ
         BrIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045408; x=1798650208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yzSSo22E2UVVnZ3XNS46PrrmL/BkEjMQmkR2Xi1zV3s=;
        b=ozIWwhlCW7ez/FhqCwNFGG6D3tqXdC4JollfyXETSD8GJQgx1ZtHEEqsNIQeqCYSwt
         4SKbO0DNDWjHXoRWSfoWGEBEkrf6IUOQOuGK4ruWhHO3HaYeT1PiSiriAeRwxEgxSxf0
         AM5Y2tEDbHhO1nBPb7iF/kyT++NkHIUYGXF/Y1lnlGG7nfLwbi+wp6ecjxenB2xzg2ke
         rGBg+/UwH/nY1cxU/U+G29a5+LSvp+VHcCe4fJ5uu+sQU3+tORzN2OcYq/e3IBRFx1FX
         AqOEpLC47iTsRcXC0utqKHVa+8o3yz3ARWGb96+Jz0tylRqm3nX9MWPlJ+Tke+Nk3Uei
         VQYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045408; x=1798650208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzSSo22E2UVVnZ3XNS46PrrmL/BkEjMQmkR2Xi1zV3s=;
        b=Iloiur6fHzfILFLjnosVPE5nHZb6I2rSFDjZeQWoGQ8l4eAYkmv4q88PxooR6OD7bM
         x+/+fKxfOIcazkdhlq3pTOBAWt31BYG0vXLHDTrEMHZ9Mmdde32qjK9f7n3lKr4gf5bl
         IrX6rR4cw7vsxDKQVHtLloQ2nOsmJnSjDC0POpPiY1NxaK9k/N9JyLWWu0n3QCu9eoaR
         jYcodFX4QJLwnrmDHqL8DwaXGP4UDcGXOBaHg/eMJv1v0xcqJzyxz0rVOdzZn8mrCNoZ
         /bOOTba531zds0Du9IF7A/GFEVTZiOgGlmEJ2CU9vsDxG2GHEgmcRUaAqhvRjjR4siSQ
         w1YQ==
X-Gm-Message-State: AB4q+uHIj3KkKAU+a5HqxN9ZJcTWS+/+NPLYB7JWsfzZs4O+HdivU/Me
	siz8EHY6siBK2dhMbOgOlI+XSO8r3DyToVVTaZCV0gg6mPcpxvk0hqhaQAuDIsKnoAp5uLTgQ8k
	fvhknfd7sPzZDqw5vvUgyBmRmQs2WuLadaSsT
X-Gm-Gg: AZFdTZdCTARsM29DDvgnklVxrAgUoU7Gp0kj125IVP3PJ7gEIYvecNkmzhB0orQqh4G
	6svaY6OKLq1YjC8zqxS6NHQcQbUJEeRDwdX+uXqOoqNv5HmCNj0NEv90KYM45niKeATzTDXFS/b
	yEt7Z6IwTCZYGk4MqzRKxbq8Ms1ux1eqrbcIfl34Vm5pFP7XGjfBy2pqqJIJWKmA/cjm6qqa+HW
	Nl4fSFX6PZM7uSihjpvOu6H0Kev6lNE8apurATGHJnghXbColf+TjBD9+Df0dzISDhj+Gq6P+3i
	Sdc/qxk3k+WfN0g/9M0r4vmK7ciceOF3a5ziRfk1SBtDYp4hUgy2C455eXZZ3KOP0+tqcSvD6l6
	gBWcPhL2ZH0xkHM8EXtuQ+03HaXCvknFlfIC0UGcAiLcrxMxYn43C/gUT7ar5dZuZb3KR4JTzq4
	j6ctMc3Wcck22xTudS1Ebohg1ESpCdIbNEVH1mE4a166hY9HrQp69uMR5j3h5UCUQ1QxeWC678j
	4cIXS6f
X-Received: by 2002:a05:690c:f:b0:8b9:8ef:f459 with SMTP id
 00721157ae682-8b919297defmr26777987b3.32.1798045407684; Wed, 23 Dec 2026
 09:03:27 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222191930.120121-1-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-1-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 12:03:15 -0500
X-Gm-Features: Aa3M54rfj1C_NN9V0Q9-EZWo-KPTu0omq0vlqxPaUXdsTHXdw3d93SmGGX5ZdSc
Message-ID: <CAEjxPJ78f6wmnGVAtfPFBSUMPXtpWdBMYk8+LWJVocZzTDZ=sg@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] show progress for fixfiles -M
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 2:19=E2=80=AFPM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> fixfiles -M relabels each file system through a bind mount, so setfiles
> -p only shows a running file count instead of a percentage, and the
> output doesn't say which file system is being relabeled. Patch 1 gives
> a percentage when the walk starts at a mount root and stays on that file
> system, patch 2 prints the file system and its position before each
> pass, and patch 3 uses the count of each file system for a mass relabel
> with setfiles as well.
>
> Changes since v2 (thanks again to Stephen for the review):
> - patch 1: reset the total together with the file count, only use the
>   estimate for directories (no more "FILE 100.0%" for a bind mounted
>   file), describe it as an estimate in the man pages, commit message and
>   comment
> - patch 2: unchanged
> - patch 3: new, for "setfiles -p spec / /boot /home". It is independent
>   of the use with fixfiles -M, so it can be dropped or taken later.
>
> The final line still shows the path below the temporary directory with
> fixfiles -M, like the other messages.
>
> v2: https://lore.kernel.org/selinux/20261219135130.46115-1-david@hardeman=
.nu/
> v1: https://lore.kernel.org/selinux/20261218180213.37061-1-david@hardeman=
.nu/

This series is merged.
