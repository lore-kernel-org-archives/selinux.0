Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997821;
	b=WcmRHnHVYnNpQsevs3dHIxA1t9upjrRnARwuaQA9M1mip9JxmQbBWuNuSh6gOJeV/Rwj
	 st6FiNusxMHp7MTaUEwT/xpE7RRBgw4kAjtECrdJYpVxrrtoBbt2mmG8AXvGHxYtcZ1Si
	 Tgb279mIxKWjgZX6JSk3kJRc3a9+eaxbnbUJ7Vk6rLUKoFxypwnt3fSHcOeSrKU/Q0Seb
	 4sMym1nBXixnTg2dzB4SMCx98q1PVUBY67kg/Azic6EvZNvRJ1iOAiPbJFVRFe6QJX+J5
	 9Hit+AGxo/Y43T7NBbtiPDwWB1LUDlZUe2gtpidR2G/afio2XXcFR/J942ihjyTZKGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vliUNeRI6PU4UrvXDZbJpQVkjDagY23k6vxCTdQpbgA=;
	b=2btiLJaXRrbW0xsg9srAn9p+Y2ZFlgRZs9RV5dapmduM99S8iAPvuJfZQm53otZJKJfy
	 kP/9pVQmMgRovmIXu2MvUjJvzJwlZ8srkLfnbPPINcFixnIGuzbGGYbStVQ6JjDGj4Cn8
	 PNq6KR3t521Io/bI8ts1QNe0MC4iE7tP4kLSQzTKmWgt3nLvMA8lfcBA1NFQpI+uKaLbx
	 L6uXlOzMq6h12sL39gA0Owatd/9HJ1BcK8+FpPQnSi+Mp7bUZmnFSuBOH03++LzI/En2m
	 pwobjFxmT13PhDHNkCN88Kv0zFQpUTehF8ceNCXmrXxYHHCnFr4jP50vv2FJDRA/mMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGzWspQZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BB7606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BB7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zGzWspQZ
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4fb5d96b3so8688627b3.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796997820; cv=none;
        d=google.com; s=arc-20260327;
        b=c5xS6UKqqH+0Bqybp3fMlOFYNee0RzODzpPi4evO2fa3CdYst4KmNDN9TeE8UjtJI+
         s8KhGtP8s0vjQ+U3+D8zBuVVHLWCXgVzbOh5q5LFKTpEwhnwG9hMYBWUhRfz/ljXf5+0
         YShhFvfVIS147Rgme/c9puicremub82Uw7hX2EYqvDajTsZx+R2c2a2349Wxa7eee4/q
         H+p6x5Vc3Li7PemmhhEDctbZXkDS+soS79OrF3ZctH4BDWs/ieTR7KXbTrzmreIw5mXQ
         p9u+FEfhN7asaJsRny9qhlVWh5Kx/clmwNQNamD5z8InpAA5TpompXTiZoGKTW5Ku/J/
         /q5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vliUNeRI6PU4UrvXDZbJpQVkjDagY23k6vxCTdQpbgA=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=jbvhNtmqxhHS42qvDK2t/sFVTXc8TuUoiMnB035Fk56W9l2DLd8vYcdyQmDrLX5dk0
         /9mbfHuFM89E+GudUVvpq/Vd9Gw0lsIXYLLq5Rvcp0TNw3KLe1X0v+xOamUWkA709y9k
         vMBvEOxheu1WfO3T6ld1B/g2GPVTbyZogRKs3BRGnTqEp+3DV5URx9Eo9/d3mlBM9iwh
         b36RRF85dGZZi+2tgPCgpQd7iuDrWhlFQrgnPjlpSPpdTLwcuRFDTBdiPBxDYA+KfnGP
         EL55frlXamNJxUpG9GHpKB87hYB50gUoWFZed9eKX0P/owr0hr9f+hv8n8PiVA4fncW6
         LFUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997820; x=1797602620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vliUNeRI6PU4UrvXDZbJpQVkjDagY23k6vxCTdQpbgA=;
        b=zGzWspQZmCAkDvmcBeN6eVNPWvR733tga/rJRQzBaugSe5PvG7TBHJXPBjhmX3ByBt
         S2QH/OQyvoMjtJrMB4xKZSFVwgZC3Md1KlU25v4QedgRBIh22s1ZFy2aJ24GC1YPM+4Z
         gyPM9ndyj0OcsJSu9S79kIpvwRdgBC5hEawouVuSUHzl1DNZ/tq9R3wKTiJUKFXrVdSI
         /6kkZ+mujlleUd+z9jclD3WYVdfe36ZNYXdBRH0+ojvj6tWbee/TVx3iqZYEBEWrgDw5
         dCiw4fiCYLedmXexPhavDJMyfSwLRrD9/2Bn8v8PMMzX6Y3oaLZi4X+tRdhPCgJwrkep
         bGhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997820; x=1797602620;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vliUNeRI6PU4UrvXDZbJpQVkjDagY23k6vxCTdQpbgA=;
        b=ww0JQaot1ek4JLenx6++jy+piCvrEKXx0Qxlyjpj9Bsq65OL7bqXL3R38w6ChQ0eVS
         QKBIMYG08gBEDVifhfeSB1n72WLVNTlqPJySBIGzI5kijuOCihRboPMo2vlUP56HBJ0Z
         jOCKg3aKmevQDwRHNmWX7NXYWouuaibG8ApqWQBl1y4kcBW5JLxDl63jTsOoXtd3UvTe
         NIGitjDFA1LX5tdOBIe+QOElho1wsEs2vJMHJZCKGVH2VmsjvfwK/vn5THoewbh8cQEL
         P+TahyuF8ZI+hWnpG6WHgG+NHrgT5nZNPM+w8ro0CWZwF43gvmJ7mCeSN4Eb74+EgRuN
         Cjgw==
X-Gm-Message-State: AB4q+uFTFk93iJVnZSDBiN4ts//oYZWb2mCk1V161LpGVH1XCXcmhyHv
	B9Uq91EZ8jy5sWnyOAyhhejWvn7SW+xzxmsSS2TBZLh8RXaeHi1H39r/nbkT/fVVQyqHknLuELm
	8IFAY+2OWRK3jVbvyeWvcY53S+wTwqTrByuoF
X-Gm-Gg: AZFdTZcxcNltNuBQu84r23L6slJT1fFD1AIIoOPLOj3AwjORzU+D8PxxF5ZQaH06Eh0
	bpm9VdgP/D4z61sH5813VkoKgbWu81on87cI7T7juGtoFH4qSH+tpx+z/thkJhh5FgLodxdqedY
	RKI1doYY4Cv3xusW968cNZVwqtPeLI9oxo9mJ9gX26ueTISLv9KXxevm8PrEZpC0W0LUfoGXAJd
	bIB3UvqTH2UIajsLJrdFKuZnDXOlRa7qW8dyUqVWnWEotgIpkmvACIPb93oPrNrwfeYKGTklbP/
	UlCydMSjKmYa+8VF/PAncEGjouwtMqM/K94PffiQOBa0BG3eBKfGL1h6qmVxyTYRTAxrESy6ndR
	3ZZjnXPj5SiLmhZzAPmbIZaia5lZF6t56i4uI/nRj+p3E90l/ZiyhHARB0t1PUdSaYd1EIFnn0y
	GUaI4qNLiUEinbBe715ciQIe0qf3/wGthJ8kMG+S6AEXOwwzJZka2IMRFfHcTkyPbCgEjgutf4C
	4MQ8l93
X-Received: by 2002:a05:690c:8009:10b0:8b7:669c:a6d5 with SMTP id
 00721157ae682-8b7669cafc3mr3693227b3.4.1796997820329; Fri, 11 Dec 2026
 06:03:40 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210200650.28010-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210200650.28010-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:03:27 -0500
X-Gm-Features: Aa3M54oi_zufCzvr-gLvnK_tYjfAJxYe6nc-uB7S_xxYf7HBXfbYfZzRGn5UM4o
Message-ID: <CAEjxPJ51owFR_JNOuJnLBNsBgj+t350=VGJbnq=mnTX1qssUuw@mail.gmail.com>
Subject: Re: [PATCH 1/2] chcat: start chcat -l from the login mapping in effect
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:07=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Start chcat -l from the login mapping in effect (getseuserbyname)
> instead of __default__, so %group mappings are not ignored.
>
> Reference: ANT-2026-OUN3AQNP
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
