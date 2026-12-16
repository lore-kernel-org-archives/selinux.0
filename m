Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797438373;
	b=hgyZUXeknP1LuXYgyj/C2ocEbagvfNofbKj+IyJa/kF2A/RdugDLlk8RwErHvo61sD5S
	 F1NrHJ4N/gsoONEJklS5WoFPBBpoVCk8wBxQi/C7adtMZMVN4JxDiASexy2JjgKQXsLH7
	 QUjH65p5tiIuv78bqRifIn2t9ORNGNgo7WFF3XuHSSFDlBuNyNu1O2miItGqzECD/XJp8
	 dTOFkgr3NddYW5PsNVr/qum9iwuxoUOs54QhwD8TWp2SWed7qksAurrP3Tu+gTRCrc/S2
	 D6NKIKcM/16eXvPBwwTSQdJI9EidlGOpQB7zP6mMzV8EMNqdoelJ+nNX+CWDa9Eqy9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=606q2QEnbrNh6ssCz+D9pJ56NH02dWIjink+d+rrvOE=;
	b=W5Fq+nDuqFWNAlvWSYvRydP9HKNl76UgAv0+CNumjHnknQ8VwUTl0UJ9kxN3kK6W9zXy
	 umqPME0Ze9aOeA5lUwpWtfE+ERCPWcm6MqHZ+t0eG9pzm6udBNzBwbLfrt4cfUADqbAls
	 fTkTJ67TqyouQzQj+61IL4RcgAMJk3PF4fusC50IWUJT7wCQagEVPuf06TZG11KKDBQsf
	 PPk0GYG+Z1gMkgFKWewcLgslMt6npIRYBJ3rQSACnrUjB24lTlz3CBH3wRZqZH4xJOS52
	 VXEQBMrnXrAqvSPaSdHZlXLeIEUOXpwsbfhWyYDklWX0ecjoea2OSM1bfXR/hT64CRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJLfv8YO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B13606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJLfv8YO
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b3402105b9so19452467b3.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:26:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797438372; cv=none;
        d=google.com; s=arc-20260327;
        b=KLkU285FjS3Xt5Ubp+z1R9Kk35vlawG3ZK5lf+7ammV5LlvNr1xXLNvj8izQaI0jqn
         juz98ji1wmIpPgMvHVv4Gjo7Svh0wOX8EE25fZipKyJjgmagxM0EKdceDuo5v6lFdoL+
         77e8TGRaEpPX3I+25qaYD8D95nsZ/vL1IO4GapehmAYPj769zMJgPpjFghHKTPJGNL33
         RiSD5KPMFJNAD6iZV/crhcirKMMqiYbiYV6dVE0S8gqSrdedFhNz236rzTNVZ5EAhPSr
         b/p2EoxUBV7dNGjzYAM4tjLHyDZNO/qi0WGp1q6SegIFzz3tHeK+N37uyKd5YFNcBZnW
         cJuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=606q2QEnbrNh6ssCz+D9pJ56NH02dWIjink+d+rrvOE=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=qrwV4f5Qa8oNWKh4zQQ4pvkcPFPNN6tpSIMXWxoudPS9UO1DIBZJUOWt5P9CbPOWVj
         RrsCEkB2r7k5Tv+4EoP7xyrN6mDVikcxNwh8FvzQlObEOrw8ds6UPz0SqD4e3+Z1cvdN
         qKNgGCChRhRQ3Pf6MoH+c/IcLKgCrbOEZvv7wlwkaqKztcFP8TVohtTukgs+oy8CP0j1
         YQK1ObovQ19W9tmL7VHqkarb2zz9WRV01dvOrmP8dmYDP94FZ6zydM99cRE7uPLPhhzK
         jeqvpxjlJoGmLXpcek3NG6UbBD4wQ/y2ieYSic4B36NLk4x6w2E85ZefZ0H1//mZ/MBz
         MoXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438372; x=1798043172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=606q2QEnbrNh6ssCz+D9pJ56NH02dWIjink+d+rrvOE=;
        b=dJLfv8YOQCD7I+eZeavn3Bs3lA9B7bSM3B9w4aBKJp5xrdEzVpFZQnqnswqRBYDpTn
         RF8bU7M5ynz6FFc3gtMqKdXVBRH4aoz5evfd2MyTfEsf+X1WqR9UuajNWS2XlHML0KYK
         6yrELC3dSwv/A781iPZvWgg6Op/AOub2XXXPdaol87YshR90voAGYIBDWEMvUtspuZH9
         FPT03/AFvTcNROegCgqydWrW5d820grncCv8QbYK7ClFXTFTL/U1FqP5U8qHX1f/UaPp
         2x9TDmglzqF+sQ/XTzOxmC8VLyjyvGpihNDT4jY1JzmqmY2yxRhz1Mmg3loHsu7d2dDC
         P53Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438372; x=1798043172;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=606q2QEnbrNh6ssCz+D9pJ56NH02dWIjink+d+rrvOE=;
        b=dZJ7FKlMN+2N2OwlUdfS/plA+gpL56K9dcand8sYx6W3x9qo4e9xzr/ZripvMjLEle
         4in1OqdqQOqez0gNuG/ohiA6mB0JOG3kpzzT5/QoyyqemfMLkcOgWZUD1TRiFn+ZARsl
         EjagnDLpLUXPyoD2wfO4JcGKX3XaAewvncDx8kTWEbHUaA0gFJ+ZQHee/AQF0NMhcnx6
         q953WTqP0Blh4qDy+pqupp7WDkcIVRDcRDdJebnYbbheyWJY9EaN7DjcT3IVgg6dpinB
         KFU1TG1o8A+1EW8/EIY3DWeGrAmekTpyCWnbG83J8+O/ORfheASywyg/M5Ycsyd3aAdK
         fYyQ==
X-Gm-Message-State: AB4q+uGGYCUAtqorDKtqo2JigsGiagSkNl/rA0BOo2wk9nqhAFJfv6Rg
	cf9d8NJI6FqmhtyujjFE8XQ4hpWyEU5BUNsugxpvQi5MmvpNRfyX3BaMBvumdjlBYbfIZaVY9SR
	ojKIEzxTPtKHaZdk8jFY151TzDs3AzXkpUWCx
X-Gm-Gg: AZFdTZe9tAfHKocKgvfYPYT3v4tqa7irbR8CkaEL6UAGksjXjgjtkouDw55qKbom4mZ
	F84tD/KTNEUmMblzEOgEI7iOA3KdOaEQ55JHxSiwDgDaGXC15ifmv8KDRcGUwkSlk2Wu7S9ZN/N
	syJI2Cb410VgTLoyAH7CMyshT/5p4txloXeoeyDEMMklHrawinmiNbaGZSfph8QFqOPvIQX/76v
	qxNvzEi93PQgxeZbeTiCXtQTsgT6zpRh9GmuHQSbgbVXEqnaGLTIJO59c9fbHZGF0QrSj7UDY96
	IDmG4sZL8kKhp1xQ+PNcNVhJbPPnti2wHRE1XahuwZo9T3g7j/BUsJHztl6y/d8PzwclKwxx/tT
	hmsG+8rTlmF+dAk2iHxgAT0VEstv5q6n9hMGRCGh2xA8V7IPNf3HlVCzmPcpDITPxLi+bQ4BTJv
	tq5M12e1l5H49OzbbP8NpgCbcraMVSUWIejmob5etwhxEw7scPXBAK6IhViW8sPK1eY2oxYRfl5
	/SihPgu
X-Received: by 2002:a05:690c:e68b:20b0:8b4:f326:c4de with SMTP id
 00721157ae682-8b7bf2ac6a1mr6688867b3.87.1797438371893; Wed, 16 Dec 2026
 08:26:11 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 11:26:00 -0500
X-Gm-Features: Aa3M54rz-MmZBWW7JPAJGLySjLzpOLlC43yCwp3vpW_JIHis8ke9c55Hn7mjrfA
Message-ID: <CAEjxPJ42s7XOt1Au=kpfB08y3YOuuHbidgNjnrfVvmxeQzA4hQ@mail.gmail.com>
Subject: Re: [PATCH v4 01/34] libselinux: tests: pass CPPFLAGS only once to test-load-policy-version
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:15=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> The rule already had $(CPPFLAGS) when it was added to every test build.
>
> Fixes: 2ada796dfeab ("libselinux: tests: pass CPPFLAGS to every test buil=
d")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series was merged.
