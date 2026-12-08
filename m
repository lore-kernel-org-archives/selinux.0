Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738269;
	b=Z2itJcB2EUKUSWcGHZhJZe0MUXUQuXe5NIsskLhYryGaW4MLfVBjHRGlN6IH2BXL9+1m
	 Eo05+ikWrQQoi4jSYHQh1n4rAZIWkDVoHmhDeXLkuDOd+bcVfKVye++xz7fLZ0B5U38oz
	 /FkOb/41sOvkHxEdDnbY+0cVkh1UiSxnkCMCPHjMuyuJ9gYkKW4m2eC8eh6Yl27H65ICs
	 sitTwLeur8yOXx/nGDYfiRDfcUiDLTdFK2MN3keoV/NBsMhg3unql9P8gQLNdsaS6pgM+
	 3TymMX/2issg5BbiW9kwxzY2N+IahXR7XoCq3LdfLrHIqqliM4NqhZJc4Fl7AUJFIHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
	b=ecaSuzcLvbUI2mZSDczAPVoaofxY8DN9rcqLWwjHqKGUpmn5yppmc7zNyMHHXNJHzIFb
	 LZx7gi+GZjcQ6aGPxPijrhc+K8titlt+e4zyb3UwXBs6m1QAEo6fGuwzTDILYev7RxiAN
	 8GtBOZCNlWm6ii3fhH0nRY8tuPnk6yHQ+Z54p9D9/ub6nsmbdGCbqPgFGUaAJkQj9ap8A
	 XN8heyllFDNbquKxz7JXLjtsMAWVP5M0r3suEwPpt7ujWgQ2J5oGEIyiiP98IlFpWJJZ8
	 4pNbsuiR5aSxOlrS8+6FyvAAVWyKlbLHMeiARpMZZiUjs3j26hsQV9SHpF8k1vf2cbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftel1GeG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73B1606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73B1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftel1GeG
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67583c777abso1164001d50.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:57:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796738268; cv=none;
        d=google.com; s=arc-20260327;
        b=QdaeKbsja8mA1k6BdCrpL4hRNF14Y8KOJZUm4UGLtn7l5Eo2sbGBbo4C3iF03IO91K
         KDn2FlITJaKWnr1kU18V3/dA0IucpIlt/3NRo1LXdUpo+XwLiDZbw4sthy/5uE7y0lH0
         hCB56zOwyGA9AkoiTIssQ6EwxJvANsmpfE52UPC0lF4awOZFw5jhtOkatQc7NJcHINtn
         mciMh8Sa/Qc9XIY39aexASKe0iIqcm4036GGXuaRk0CnurEtisUZWJ6ZiF5LfosLyham
         0W1deWo2oLO4EtISEhY7fyuJaqbumcn220j2tP5T8SXgy92PFKcrrf8I9Pguuua2Ujga
         qIQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        fh=cWGZODDy4vWf7n+e/DJRcZBXVVgRYMS8z0C+8Kqi+c0=;
        b=EirOGgXXALeFbxqdybrTEt7LLZultNbwK7vdciz9DhU60Ov+xz9EayNnJuz4vBYX+F
         ru8fpPTHqz8/qJcGO+EMi+ncdOQknuwvT2edCl/5QJHWw7lAVp/neVH/X+5lzX0c7U8G
         QCUk42Wg3domMiwFuLB1V13mnPfSkyp5GzurjEN9CwmnfDF6YqROhO7qdX6z23nup6Qv
         cCSw2cuDsCZf96XNGlTr7VgL8wseYEQ6sQp6SHf+SQmx3MPpo7McnKr3IBb3PkNkwrWn
         ntJG+xU8jC0gNUxFAijeSxGLstTI7l30sBjSsHAVugTWo+ybdfja322lT0zrszfSrM3y
         BjkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738268; x=1797343068; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        b=ftel1GeGm3KcTaHy+HUx8yj+CIyXTLZV1I7mBm1RBhZSaZN3Cpad/ig5E8i89qgEMh
         Lbl5Vknf1Qz6/yf9IIpxgf1+UBsqXRJ0tBYtE82T/EwChuEJfs80wZBwGfUa1T1F7rpf
         6mbzjz0c79DsSeXpeKYQHRFO5NQwm8bHvMPOMZ+kAKW0ccjHzKBNMUrMp82karj526Fw
         xLddqKlIO6VYIK7RKp1Nl3PWqUf5uk9aK0AYDlq4TIYrOno++K/nEqqaojzET52G78at
         cHJ+ExSf2k33n8GLv2NMekgRlSKLpCoVsee3hWAsgOhrE5+ZYBXTeDi9Rt6dK8ryrYCd
         d7Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738268; x=1797343068;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=32dNuEggNxpVHQRU5tF8AjwkPE4CuYSbVaW4ZgOZNOc=;
        b=CC4nWYpKo07tzh2cnxP1L0ydoEHF3DwgK9axlKaIF6bgMdoJntgkeX/M/Jz1IYREtm
         BWKYHdLQRqoEueq/v3FppcInT18SVHN+zAKK47xB92td6g5dXdMYj2aSaM2KpcZ5UCBG
         Bt4uVCU+MC4gHPN+EPl5XZy7lKaYZRUO3uvth0H64SMwjSAW8yfiDnAulTg1G7seQ5BH
         keg6c7cSsjUp+lrVjivOQd5l2ETDeKpGTNqoOECOPh03BtzWLmfdgIDoUGF7mxUjg3nr
         mkL5Xmb97pfbaAnf5gGa7yLp8fdY1DzGVzm9PLIwsaj2f/8hvMBW9Pe7Tq43l9z4f5Ni
         zrig==
X-Forwarded-Encrypted: i=1; AL+hErFpUyNxHwKoA5ZXf9KhhJhqYk4J7v8NWfOKhYZm9bs722q/sLSTuBOI7hkJx02lTOOBAmizGzpn@vger.kernel.org
X-Gm-Message-State: AB4q+uFZLJcCcfRCMSmZORAUBan3JVXiPbxlLhChLlqxXLnIW8xgUsZZ
	7HnxlIm69K5ExnKl/Kpaylwgn2W5I0FOLeYlsXRaGPuezTXbVykte0o6K/z7UmHTWIfwJ0qIdMc
	8y71A7rCSpwiJpqy/gCp5z22pOlWYpAY=
X-Gm-Gg: AZFdTZfiEjcDTUd+WkNFsqxXwL7wERf+XV+uWjQ8zTap5t2F7BfqJ35+c4GCxdCkZ4b
	BFvIaKxKiM1y6mea9E0+y/UtzIEE0XRX37VIOX09h4iuptzdMcavd/yipvfu9tme0gy3BVx0uMp
	mXEMQ01D9IN7aoZPVDXNXMdcIz2BfiYR55STmLIU6gFJodjQPDbQmffVQxnwnO1Y6W68ssMEYS5
	t8MAan1QfgKdTuILUXzT/RBGD/rLNTLhg1jOW0xIfibveAokhar9i+LJMECWFs74oAnqM6FEc/c
	qf9YWhTrqIGvhl0EgIPmxRdndCRoDd+t/ZMubqxySh3iqBmeFxG17kaG4kVqrB/EbX6J7rxwFzL
	PK1g6SXDAniGPS6sTaVw7bO2H4YEodbctrcJ9VMVU1hng3BP8p0LAIQdHJfm5fcKRNxgJtIFTU2
	7Ap2Q1uUSf8aVBBSBBSeZDEwDaaxlYFs/GQ/isErClFLAqBc+2R5r3WHJegqZfXQDOhvGVgvV2H
	bsJ3gM=
X-Received: by 2002:a05:690e:4809:b0:67d:c255:9c0b with SMTP id
 956f58d0204a3-680182f3114mr1007024d50.18.1796738267918; Tue, 08 Dec 2026
 05:57:47 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179667071635.365795.6134294516477600043@skku.edu>
In-Reply-To: <179667071635.365795.6134294516477600043@skku.edu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 08:57:37 -0500
X-Gm-Features: Aa3M54q3Jr2sedu7XQQ0x7rTujz_6Tlno5N1YS0m1kd2XAvuQPgIkWGAAmwcj44
Message-ID: <CAEjxPJ7+-TGqbC_T7WJJ+hEQ8O9UQXBzP2aC=bJLBQ_Aig_mEg@mail.gmail.com>
Subject: Re: [PATCH v7] selinux: validate primary symbol count when loading policy
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 3:49=E2=80=AFPM Kyuwon Cho <kyuwon.cho@skku.edu> wro=
te:
>
> policydb_read() trusts each symbol table's primary count independently
> of its serialized entries. A malformed policy can therefore request
> oversized policy index arrays and trigger allocator warnings.
>
> Bound each count by the remaining policy size where the format guarantees
> at least a u32 of serialized data for every primary value. Exempt the typ=
e
> table before POLICYDB_VERSION_AVTAB because type attributes contribute to
> nprim but only version 20 and later serialize a type-attribute bitmap for
> every value. Exempt the role table at every version because role attribut=
es
> contribute to nprim but are never serialized in kernel policies.
>
> Since class values are represented by u16, also reject a class primary
> count above U16_MAX before it reaches the later GFP_ATOMIC class-array
> allocation.
>
> The input-size bound can still permit large arrays when the policy contai=
ns
> padding. Allocate the bounded policy index arrays with kvzalloc and
> __GFP_NOWARN, allowing an unreasonable request to fail quietly without
> requiring physically contiguous memory. Keep role_val_to_struct on kzallo=
c
> because role counts cannot be bounded by the policy size; this preserves
> the existing KMALLOC_MAX_SIZE ceiling for the two role index arrays.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
