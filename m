Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796433315;
	b=ZtqMqG9cmxcryhEJVMsqjlE4fjdjUzj6psXubJxK8v2GlkT4MejZzse1PkpUFTULTvgE
	 RG/AacYqxYQqLX07vbgc+j8h2yN8+FpaBFbmKzPKmhLwREQPrUgXi3gg3wtT64UARykI7
	 hR4TSPgB1RMeHLbw7mLi9m7n1v11OB9JR1KNFtZsDNTueJ1aIIkgdAUT9tHk/2lcu1TEx
	 ds37XfElG0vzshfGVU7vgjFq7AMzc89RhjFGphE8BdVJIqRNkBW8mMkCePdXr7vLlhz0m
	 +Sjp2gLbbECtgNgYbQRsKnx2FrH6nwOHRWQF8Yl+oII/Vph0C8hHkDgeWt/hPtw7tBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
	b=5LiZgX8f8sm3gV3GDdlY54AMH4laSjkklVjFLa8hi2Ae4F9Xfl86WdJ09+y/yKjlaCLH
	 4VNn1vRrPmPxnAyyjDLx3NxbX7SVZ+DA0UVccIrWVgrgxLsKxT29w0yVvsSWqtr29HVP7
	 ExGQETAbUWGxD4efppX7by+mky+bFg63cEiC6OdqjYiv1d2UFtx6DnBAvrL3sYi3Be8hj
	 fweN7HnHpgyKAB2H2mI1LoyEBfStOZd1RxZHx8Ujs2b8fr5KWqjnMqMlnwwmfm3v5oSbr
	 OPtKea3QZ60Ut1CPt5SlmqhL6aLkNEponw88fLKvW/tFqZCUhWV1pYVJs0qBdGkzPLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8CC606A334
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8CC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m91yBdCK
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so12368597b3.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433314; cv=none;
        d=google.com; s=arc-20260327;
        b=r9tfA4RCXV4BlKjHtWHqe85tOQPr2bNK6mZVqafEZmLXFJ5bKojvRJL47MFVUyx541
         VS5t4Ash+GzEPzYo49J4Scr2Qx52OaC3MR0qlnUZUkNb13TuHm/LAyNvrWPZLbAn6zVF
         Lv+nocBA58lzeHnu5mYmgRXzjtA2La5gDLL3G+CC0vQ9xkhp4Xcbqoks42X9i42V34UD
         XYXu9PI7/PcjOGkbn9CuhddTufPouisB+5KiLK6ve4K4OHacqhPy+tqIDbVacz1btcqf
         nVYiSauIr8mJ36ApDUw0qWjjn/loaiQAm9vXMUscw+s9GWDoxgjhBzj2MXvq1S2pn4+0
         kapA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        fh=KHw+NKAW/73RGnD/jN2win4xeJSoWZP2SBBEnMP6VH0=;
        b=SrGM+NzNrM9xzYF1mS5qbeFTZiI2hXA5fbOX7UB3qm7JGt/4oqVeNf479Q4UNmMvbM
         ojbOKsASTgFvjilaq3D00l4U2fxXySnS85jemH6nOaRqRcjYdpGSaGCdNHQQ25xJiPa8
         IW27OSB1NahLZd3TxuWJPLZomhLOGYZp6oZfHctKS/oB8KV65yKbduX/QWcwNlkyKeh5
         RUQakfjAHStBbQbnU8lKG2w4lVG8QBwnQM57e69hzcZR+rOsv5wkUWXw9u6AVIQd4eZt
         +mpr/HK4B7scdQThd6KEkoNZ1V4t/beuwg/Wj1zIil5mzsUkS7Gd0qZgCgt/PSaAgZU5
         yk6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433314; x=1797038114; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=m91yBdCKKwAxoTyvs6UHLbObT6gO10JJwwR6RVCNCYLxoLjlMD8scS7tfNexW/Nidz
         XRi01Kh7cXe64F0jGzYbjVRXUV00dXEmI3bc+j8tM/iQSSZaa6Pb9E8dzbdCznybGgZf
         /cU8unVdeDDDLyjQ/X6snz5IhEPb65+Br24qPz8MnAf3/18+MNY0wn7usJ1FOiRdTmI3
         NU3/cq2bkgNd71zSxPeXMbySHMRZ3caPPYuXfIyKIhQvKag03kaszYzUTNVbWAgwVK0r
         KcdvlEtYSZxYnspUimqCYJ0HuXK19nxqmV0SQdZP1yuvdwVtsKUzGRA+5vQRWUogppY8
         fEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433314; x=1797038114;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y+iSK8AxxLMe5qJNC0U2966h5eCqPbzl+rm+0ltELSs=;
        b=g20gG7TS5lXnO588m9m6HNmr9IKcIbYjF8mukO01AtPYWe8e1KKJeHrg+K2MKF2uQn
         +K6npVvXRSgR+RoHzlQgbp+NWDAgfWf5DguTIVN103rPfPL5hr2w2cN9scBEEyFzX487
         uCxuA1kx+O+GWCXKPX6LE3byLN6hDGTe7vjjyMIiLHse78kwqxs2AYd9+MLNmmD5Yfiq
         mNOzAxga6MSggtMeoC+qLQEOmXww660aDQgWB5lQMOLk0+Qk2oaSlG4LJYR2kPGAHb7o
         5rotNs1ZaW7S10z2DewFpmpRg2kLs2GZSfdjwmqp5b5cq8d5TDvXLvsnsC+DxQjksSCM
         blfw==
X-Forwarded-Encrypted: i=1; AL+hErE8g2lej6nJNTxISKO7BK31hoxfDRHwRyn3TkbayFr9vllOLcCGTRXalF26u9w7jRYERRa3Q/ZR@vger.kernel.org
X-Gm-Message-State: AB4q+uHtJCVNr2Y/0sqljld/bxGqFkMPuGw2J59zMHi7UbfXWM/BVhUZ
	zAZa6qyrCMDE3ynTo9GPvswF6UfP/ZQ101VJedciZKnsgJDHIWZW3sOGDYrD26vEcuW0Oe4axQL
	4NI+jN0u0T1ETH+sVU1rr+aF6b8rDfCI=
X-Gm-Gg: AZFdTZdllaJK1zuvmTztANOM06hW5qerrTfiwjKlpkHNe/EpFUHmf/FvaIHtj0ZOrRe
	h6O71iJkjdb0jB+yirw+sSOZ3G0ZZf2e1PXJzCoeEy4CG1HskKQ/2sIU3L/a7xiM1c9SQc8kmPk
	HoHSP9cwsrg8NMHcyB6d0JEJE5QfjfLX3/Vzb8AjjQxHD2bwbEgQDLMDQJd8Vtq0Okqsl6EStl8
	psI2y6gyKFdLxynyTgVT5QWFk9ExoaMw5zYnym5lniAyI3JDR5HGVXjBZ0qqJevx73qDbBtpx2t
	55Y52+9wu2R7Bf6kAPt6+/927m4rfxYxOChbP0Vzs4tyny1W4TDZ8/JAO5NETabpBk1RknDjtZp
	jv30/e/Ovu6ame3YxWKIAezUXwvbYH/I00UJ3izoB50yxutzCeBJSinX+B0FuWHcWUTflBMg=
X-Received: by 2002:a05:690c:297:b0:8b4:f46c:cc71 with SMTP id
 00721157ae682-8b660d6c0a0mr20363117b3.33.1796433313858; Fri, 04 Dec 2026
 17:15:13 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:15:00 +0000
X-Gm-Features: Aa3M54ppRiXUuIj-pXBHITY8LVb-ZuIOesnflNuX8W8gOnCZMcY0KW1Tx1IFv44
Message-ID: <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > Hi Kuniyuki,
> >
> > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
>
> Hmmm ... ??
>
> I remember Christian and Lennart didn't want the filtering
> capability with BPF and rather preferred just a socket option
> for all or nothing.
>
> What has been changed then ?  Any context ?

I wasn't part of those talks, but what happened is that AI tools
figured out FUSE exists, and our security issue tracker is keeling
over :-)
So we really need to be able to install sender-side filters to stop
certain types of FDs, like FUSE ones, from being sent in the first
place...

Are you still interested in this patchset, or would you prefer if
someone else took it forward?

Thanks!
