Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534426;
	b=m5Sw9jX5gN3OqUB1WMnk0yj9kRT9B7xJiEB7G2iATdaiO3/l+SYc3FEQhjk+F11rGI3k
	 2LK/UpVfnyEF1hZ+GXKeMYJPli9bMqWQek13jDcgrdq4HaDQEZWXqRbQSTa9LOZfVMBsf
	 njfActppjbz3KHKVXrhD6coQuZ1hVhZngFrfQcQe3mK4O0W1PZspyPlEuMiVTuj4Sca/+
	 ZJTkANqIV8RqxALYliz0qknCmtKccQFTNdviEQ7+vxTPrA6m6i6l5kA7Azdq+2oub0082
	 JWLboCk/9lIdAbqXrj628WUWAe5v0JQHrqchVX9t3U5wnH2TGsFSSdZjelsr3Z8xewQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=35I7uVxEZyY+X0EuuTuEcpjrVJDe7Y2qPaDOo2gC614=;
	b=ZFbVTK6NPsnB0HPakleb504S+ULXjrICDuNJ062SR5PNWNNIbFT9a+MxLzGRVwPdbIq4
	 Nt0F9/fr/j2EuXhgkWBcJ2v4K3DMV2sa1hvGXWvsVjbhfVzimP3Tnvy0tM/4VUQlSm2/1
	 tCmemerD7IgBXyrjRbYdM0l+7oOFkvfDpG267SxkCXHPtuHKxdVq06XM71IuO2c63PHqK
	 7UjY7y4mpTrmMloFLoj3kVpcwMM22yXuIO6ypSvUscwYyDXnx9N2j62h6N9OGMkMDzss2
	 pk9WbpgCX9FOWx19fzAurNdcVAfAwWytsChpA9/NZoWnnxwRwvwnCwX2cwAjn6JAfgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyzRGhvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E040F606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E040F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyzRGhvZ
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4efdc8c20so8622357b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:07:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534425; cv=none;
        d=google.com; s=arc-20260327;
        b=dh37pxxZgr8gTTp4gfuLRs7924HHQYW9THncBrOXoBxmEiepUpoLk/dQyoDyNqiZU6
         QvEy68VUk9wFZchOkJqSxwU4hY5853K7fEUhHwvGJafYLs5aNobbXOf5ZQSTkU4z4egH
         SE9/AARtRJl2/yI/lGuTcPMwZKLRI5b3PNtm/4ZW3EICF6bSP2+e7G+Guo5ulhuHrv41
         DsqCNHikZOrS4PRRardYUaTNSSIZrTaQcZlOjTjIreYMcgwKeLGN6QCo7/tJYElHw3UJ
         yFRWKO6adFaiMFB2j3FWx05qU60twNx2eH4j+VJ1nrIbl5loXzH4XFYMJGUP7GVtoP9G
         0EXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=35I7uVxEZyY+X0EuuTuEcpjrVJDe7Y2qPaDOo2gC614=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=bWzqmcukrt5hMw8eKgQVp7Klyp5/AriPmpQdNjbEyyTUZ/rpoidlS831pdckb5GyB6
         OiRyxFpcWjZmQ6caLWC4dBgxnKPhEyfwOfnlG951L04x3Djoxzlr2wzcE4DHjFAs+2zf
         cp43k7DFVopM+O4dlMZwvEhdURnRs992ZHbfOjTpjva6HEEvgzbqch7O7H8OdLiZen6b
         Q/FcW1djB2IAQoETTlVxsjgRqc71MEaZtgJox+mRU5HpMmFYaFn7Si776iQimRwNZInJ
         T59p7SvvZttmFN8lTIodXDniaRgPG+OUxIb9+VC10mSJUViFSPZGgZ2EI3vfC63Php67
         3gDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534425; x=1798139225; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=35I7uVxEZyY+X0EuuTuEcpjrVJDe7Y2qPaDOo2gC614=;
        b=GyzRGhvZ8BmNVD7FZIC7SjHwUvBQktcuFEDwdIWacI1kdmxFriSkOUY308P95RZtcS
         HpTqQ+S2Uvwd0hacr6OXpwF8FIPx7nRCMwjh2PyRF/Y9e3FJGP5x6CXSIRdu95PhhPaj
         ybPsCXmqL5Tr8LS5+50Sa3XaWfAt6d0coFM+abkFTOl7gmJt2cEIgzTPQLl2Keaoiqh6
         KWO7kGg169CPZyPze/g2boE8vPVWtLTg31YvHvj5C0juumXxvijbbNXrloDrOi+E0Hyc
         jrDQQv4bhL5VryIgjC/GyUpig5tZFhjQ5A8Xdr93bPjsC90RdGJyt5mLypzqGer2Dwvw
         KBUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534425; x=1798139225;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=35I7uVxEZyY+X0EuuTuEcpjrVJDe7Y2qPaDOo2gC614=;
        b=WZ9WY5gkoHSfaT5GVg+Mlkxz15nIyzDeNaqBh4oNfe5EqLRBgL/n7e1x7X6Non4KZd
         PL6FZ7w6+KOwOYo9CPOMCegRVBPpO0K1DjABOpiutdzsNFnG3tJg9lCOejLdLnmYYUxf
         1Oxg/h3EPJX17kA2zjGcbrWxJRlIqboJXuwbnYzzjz9TlaI1jC9mip3dnmFrdmPmpu+A
         hO5deFc1iSBK3xduTlgT/eq5nU0nn8KkMVfFtjjpMX0CqHA0diGBn1KckBmqiikkUUqT
         8lqSeTLnt60TalYNAsEEF3PXMKD7AwNm+PcULRTmJtUI7s9LEELXLWIk5inie0idsQI/
         OuNg==
X-Gm-Message-State: AB4q+uGhYLAiXiDRIqvpN4p/d7dSprwHGqfMgDz3EY++Hwco5+BghjNL
	y92xmZ7mklHfWYo3Qbl9e4XhoilqqXYuXYv5Ku1L0Pd74RKla9dmJ5QHuUFL9verN/2XdoFgdK0
	7KXBDBB7D1ki5fONNMjzYyz2UUbTWaKDwWlsR
X-Gm-Gg: AZFdTZf+6oNKwtR0zCH28lRwtatiQ/dWoHol81eomIzlRxgPViu5NYMwmF5BwBhETV2
	+GTne/OcM5+7qmwsf9jgqqYRiMAJqE5z8tXVzze6PtDCpKMDqlb7b0227KjgelCzNkpj2uXtY7x
	Xy0WWPiEnS5CAlRxABzgRhh5g/j4p7BVkjWgmBFX0LcgqjeGjTcspTDadnD7dzwq+yx3/mLbkit
	xlEdK3s3tvobmrwXJk/gWVQPxMarMorJe2L0fY11p3gZXYgPy3RW9y2EYirrGbvXdireqEL0Zo5
	n6oqDTBxwKzB0V1xJhok1PiZuo6dsirroOT9NHXbzQYpjMStCzuVZpZUlJrU980wfH5/v0fubpz
	x1kJzP1deTGRmtglGOC6jziNIOKkGCbat/ldujIDN+vsnzjMP1sk2m+iFIPL0M84nhTrvA4lR8w
	pO2if3YKvgva1Sygde3yvjT1EhMcuzyp4GnWZfETojiSoHjI/JnKThT701aX3T+K0+otnYrrA0C
	EMC6OX+6nQFsQw4YnYdPOrW5WEzXg==
X-Received: by 2002:a05:690c:287:b0:8b4:d6ad:563e with SMTP id
 00721157ae682-8b7d8a02b6dmr11177467b3.52.1797534424964; Thu, 17 Dec 2026
 11:07:04 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 14:06:52 -0500
X-Gm-Features: Aa3M54pQ-PnPUK8cirpwAcA4toy5_rKenBiFbFWnaAELFUpDVFQuaWXnoC1u9Og
Message-ID: <CAEjxPJ4Jkz7BAJVuC=DOZ7HY6iDwTVaa+Lw3rSzAEzcEU1rNrA@mail.gmail.com>
Subject: Re: [PATCH v4 1/6] libsemanage: genhomedircon: set the uid and gid of
 the default fallback
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:21=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> semanage_genhomedircon() sets up a fallback user, which
> setup_fallback_user() replaces if there is a __default__ login mapping.
> The first one has no uid and gid. Without a __default__ mapping,
> write_username_context() therefore passes NULL as the replacement for
> %{USERID} to semanage_str_replace(), which calls strlen() on it. If the
> policy has file contexts with %{USERNAME} or %{USERID}, the commit
> crashes, depending on the compiler: gcc -O2 drops the strlen() if
> %{USERID} is not in the string, gcc -O0 and clang -O2 do not.
>
> Set them to the same pattern as setup_fallback_user() does.
>
> The test added by the next commit has such a policy.
>
> Reference: ANT-2026-GHS7QPO1
> Fixes: 3b23f12eb9aa ("genhomedircon: Add uid and gid to struct user_entry=
")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
