Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797865662;
	b=ZA6TcVteZ0s7DbwZckLTfu/2oDA9tMZux5m8vMCdirhH7GwANGg/uY8PooCg2pEbP6U3
	 rgMoehuyu75ed7MCiiRQXLrE/IG8kl38uFXo2AlU75Q53hqFUmphwtaYFEvDtY6EPmbgi
	 tFvHzIXBvRXT1JUra/Hx9uLxyWaAhvkujZj2HYRRzvP00t2NJVrAwD4vYqjUCf4SElU2E
	 jjJ0zYN571dJaJ1MQNkAWSit2qyOpzOLKGm8KL8DRvE0zRIw8IJoOQQ++5pV9AJsokW+U
	 V7uDf2mgnDQxGlRF+tibdzrxu/cr+nxvrxga10c5dl4PNsrbpH7OBjIkN98nXjXqPlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6lUoQs61LwVV/gJ0frcvhB+rLLmM60Um9mC/1fRq5Jw=;
	b=L8dfmLTdnp6T8fQx/DSYz2PJJEIQ8IfTlN21aIcV2gisK7iBdDkShWVRNqC3I5Flgzd4
	 9C3F8Q5oJ7xnld8rblL+Gfb+ucOqdoyYxZBJTSU1kUkh9Nc18J6qyVX4fr4/CO/QoLlgO
	 qMrFsDwe21uHDjtU4cHj7bpqTAa2qoXBsPjRAXvo0gOod/TlJknaZMgsrrfEvBE+XqODu
	 8j1WZZEAJVjO0cQIz1a40ChxuyM5iQU70Y8U65eC5xkXkKmOmenYLsjV53NZONdqGkvO6
	 1CAWsAUMteEehQ+Is0/902o1D/M9jPYt3Co8IeVkRAhMKkS56Blk9tR2HQsjp/wgdvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxANhrGd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0489C606A68A
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 15:07:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0489C606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxANhrGd
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7bf894fecso2638857b3.0
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 07:07:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797865661; cv=none;
        d=google.com; s=arc-20260327;
        b=GgspiWZaeobY4oCQ4mIz0LXJBrWVqyMH7ulXZFlOHYfB2FBGPbuLqOmEZRfIgg1Ldf
         ldHFVzdsxY/AnF4X3LMCp1iS01DaZQWl65g1DCb0InEsH6x55F2F+PqWEeiAMmt2Ch1q
         xbNfBvHOGYUZmYeeHLAT09DTNlOeEl+8Dl94qZQuV+xz2i8aPRkyiEg6rrUriW+0ishF
         GkjqFklpWY27nh+fjznOw51wegAnGAE363tdT0YtGmC/46zFGtMTNAFAbi0FZevTtKyq
         mmp5P6Bbcg0NcezjxuqcgIPHvo37Nzn9QyXDAz74k3waRrP2tKXXzYDxdQR+xz5sysuF
         t5dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lUoQs61LwVV/gJ0frcvhB+rLLmM60Um9mC/1fRq5Jw=;
        fh=Z9YGLmRicMzkZN1HkunrZwRski12U+PJYJ+35ggLvR0=;
        b=gI5niBO4ZiwbfC61dwpYfq0WKvZVF2lepEo1V4ZfAFMrAqTR6g294PU2VB9eg/eR8G
         Loo4bg/rvQ/BN8s1K70weZ8hlCMSYCFkZGQCdio8l3huADJJUjpaO8gTjali3V+gXBpH
         uzUZbR+N7XJ9SOJpNmxl2jMbSXGhBP48TNL6pcnP/eC0FaonPPCQOQs2x+n2UqW/kBIS
         /8VgdFGSGLZWR9G/k0J5YbTrYym8MLNTH527gVUdfhsEdhdbTif9cioBu+6xz0yqPgZN
         rWVrKq1+8uGlLuelmdlXylWONpVZxAmjyBx6qmN+Vm2ybI09afzXrf9MnYBCGYPhy6Dl
         /NLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865661; x=1798470461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lUoQs61LwVV/gJ0frcvhB+rLLmM60Um9mC/1fRq5Jw=;
        b=oxANhrGdowj3YFmiVDi7QkxjByWGO2Ak2Djdelk9LSojntNO/oorAmPO60Y5q5AOh6
         DtZngarVcpXKqrj1NDih4fq1Cnu6TmZyY7uCE3GiS8bb6dg+VSuaedOtzyJJ2PJu/JA7
         /AAH/kczlPUxJwBneAsqoiw/XPROFMTbfvfDawlNejG2Rw6+CO6ghqRKK34KKi0XYIGS
         2nS3ZsUuYicJITdSejaHBFIGdKhJ8N5JInT5Z+IHdUgnSITjtZ8hv6zZwzxARZ1hS4Xi
         2rck3nJ9wxjfruQIvUpCmaV9GLuoVXKx8uQXpmS/niBDNl6c4BpfGzKK2c8ubrsJcZZ2
         ijSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865661; x=1798470461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lUoQs61LwVV/gJ0frcvhB+rLLmM60Um9mC/1fRq5Jw=;
        b=R1a6IrP8Oh5xK2hTiEaUpmCfbL5Zb0erySb8BH6uzR0kjI/2EPx6OoHq8qHI4j/zJf
         7P7J8+MGJc/TC0yfVLiQVXhE91s21jom+/99fR+9isNfQft1L2cjvSWSvX/MsJr51jES
         s1SToqRe7VgALYnLxV66mAIoeY31lAEQdRkfuU0CxjA6BMU2yyK5pKwmSAw8AFbP5Zpz
         tecb2n6YEqBEDOw3OWihqxA5wPWAxbBJ+kUe4aOnULzMZzhBPuxYtWffT0OcztMxsxQB
         1NTYdRr0w5096J9fOB+Ou8v4NavY+HtMN6PlsPaTxHB5/UgptXLGvFjGDpLqF+jDR/mY
         k2Xg==
X-Gm-Message-State: AB4q+uHrzgdSssE10Iw+kqTNfUR5Gcondwv14TDAgSgpIbvXamkfEKfl
	3iqKFLkgrHZD6lUBpm2AozRUt5QLdZO2ELUKbL8wtEN1wSqvcZSA7idiK38wCp7lxSPkTc/2+dN
	3/30G/GyKY8yHCHUxszuw5EfAW8wTaDl24Acvuuo=
X-Gm-Gg: AZFdTZdZMV3LxYVYHStmTyCnzya6y6Y/QDJn4TdjmAl+b/ac2yy5lDRnz46jyJStVtr
	O2l2r0vll9eoBEj3UIEPRTa9pOjgiMZMqJ94325ydtkee9FD651oE9xI3athYpBiLi/YmVq/ZWx
	Gqq7eH2N2mv0rKKjansbRRZMwVRv6+yRacbIQLaMoXcUtWckEkZINNT8rwGfjq2byBJJMyS01Oh
	6EAhVG4Np3F+vpRcwuxCaahFNZFaWTdkeKWJx+6utUxaEbO0FuG5uXIjfE9ygp6IkJlIb8QwH24
	mC1nlSrpz43t+/CZJSnWWVWBkWaZbsY8EaNlxi+o2AIZcXQtCKZh+FalbJWKbv6YmhFgzVTP4K0
	GaHzVyYO7N/9DFt4MN30nwY3FD+SYNwMX8VgeN0dPSdI/3nZchuQ1LrXKTd4h30+0G6AU3mNs6n
	AlcD3P0ARb8Ea9RJUWvPSI5s2UbAmMce0GYFgPVHcw/en3rPLabGGzuEcsQhG9sV0Xy4tcVY2le
	tWN0p74
X-Received: by 2002:a05:690c:ec2:b0:8ac:e48c:4f95 with SMTP id
 00721157ae682-8b9115bfc4fmr1056737b3.1.1797865660843; Mon, 21 Dec 2026
 07:07:40 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayeAzKLfdmkanHsS@localhost>
In-Reply-To: <ayeAzKLfdmkanHsS@localhost>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 21 Dec 2026 10:07:28 -0500
X-Gm-Features: Aa3M54rZe-cldNuxl5SbQuzaqRxvD25f4LANBtYnPPzM4enWDO6oai2tnCqNO7o
Message-ID: <CAEjxPJ5MUzZHBRa=AtP+q=D73yO_pXSPRZkVM3a=mMyg7vzgGw@mail.gmail.com>
Subject: Re: [PATCH userspace] libsemanage: add unistd.h to modules.c
To: Yanase Yuki <dev@zpc.st>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 2:16=E2=80=AFAM Yanase Yuki <dev@zpc.st> wrote:
>
> libsemanage 3.12.1 with musl causes the following compile error:
> modules.c: In function 'semanage_module_find_path':
> modules.c:582:21: error: implicit declaration of function 'access' [-Wimp=
licit-function-declaration]
>   582 |                 if (access(path, F_OK) !=3D 0)
>
> Adding unistd.h fixes this error.
>
> Signed-off-by: Yanase Yuki <dev@zpc.st>

Fixes: 524a85f05abc ("libsemanage: add semanage_module_find_path() and
use it for reads")
Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
