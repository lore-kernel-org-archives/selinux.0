Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763410;
	b=KJBHGF1/YWJuLNq87F838OaYnhdwW1nwI8FbYWb+Ac4gstkM99tPN9pmNlnQ7PdxrbFa
	 wo/dQTykH6WTqgnwanQAR34Ico7fa4FaQ+omMpTMzdSlZoZOfMN7Pbhl9oam8mqQMs0wy
	 tRWLXZhYJRUBsA4rGkL6mH5hV7E4BfRgpQqLfBrrFtDoMl3t1YN6KTa0zbF4kVmB4+KhN
	 RAc0Q3WZYILYvFYEyt3JuJJ9x4Z5L/40hIw7IOiAAhttlyH8c9Ccoc7YNrW4Kx+2KZxjM
	 LAi0bOOrV0xn4jNYlbggtoKCZ7B2B9BwMDdOGcQ8ic3oWcBqk/jgbdr4M/fU+BrDwHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=L1GJ4L7C9/KPQ05m3/rEZ8dcc5Ntwwe5+8q3yECsMBM=;
	b=QJRO0l87KHGPSOlbm2qerWqf5pA5gJYBsJIBeU8obrbVZamhmnrF7mrKBWxEQXR8TxGa
	 B8GTLdTqv8zvN/sUToffGK+mAg0S4uN7Pq+khC7SAGPKxB7CDMLUmKwkSciYXyrh9sjbD
	 CUUhkkH2zhV98E26OIj6rPoUuEH6InW18+TVezbGT3vebYvIW70klRTIIPxVL3SGDj+Qq
	 RVS6AkwmQ2qkyu3VMQSxpqzC1P4EMKXd49Akypr8oqTIm8TxWYV/jBALGHLqKVusgjpxs
	 hWekDXHQ8DT9PrTnlDgmfcrshjLSkXM7OeJY/nFnc/glLCpJ4JvTocYvPvDQNMaw3dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQuApl0P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95335606A32D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95335606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQuApl0P
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b6fc6923f7so3877427b3.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:56:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763408; cv=none;
        d=google.com; s=arc-20260327;
        b=Fd7NMqJY4ZC3U14FEC9vcjsOuO+OamtImHvve9eeM0pXvytCX0midZOobAT9h2QPUI
         6QITT3KJA6FgwJJS/K8u+IoxhAdFMJ9P9aB3q0dzZkhGv20JqKOJDxs/fM4SJEIEzKEj
         hHzniGyOgH66t4aKIBxq9Ao8hHxt7xgYuAGEAw7caLrxZGxsWij0TdjmypEhz2/eSsAn
         8zmGnUg8TftB4kexZG6oP9zHsYzZc6nal+hAV/7rb73e23YfX9J/8xgNDgCUOB3LMTT2
         youVxFGQ+ArSOS/HK+/49GCdoytTfYJN1GczUYQQWUVp6Zctg6tnjked/7mUZFCzuebh
         TNvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L1GJ4L7C9/KPQ05m3/rEZ8dcc5Ntwwe5+8q3yECsMBM=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=LJ0oapaNOcnQKiLn8QY4a09ahKEtJRQbztEqvYYHl+528I9V3zWATG+IaQj77upQa4
         TPLLRfslbRysrxm/QWYwDKaaII+DAQFnn5SIT9HvmFGTYfnG2dFgeFx5PllExx0zxmEe
         XUsfJkd2L3MPZGZlEKkzA/cHMyWvsl1w8wYktYa1RAmo6w/1WYnwwmxR0sDjDmdT93ru
         9h/hADNYt1rRGyUjK79q6jAMzPv4Gd2X5va9wrBCm6Zv7XgD12GeDx95H6F5UHcphw4X
         JpUNnjNOtwqwglzG0CKhmdnvFt0PzlCU1NSnJHmTSh1SuYG3rRGsW6rPsmZQ2lLzy1Xt
         d/UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763408; x=1797368208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L1GJ4L7C9/KPQ05m3/rEZ8dcc5Ntwwe5+8q3yECsMBM=;
        b=nQuApl0Pizakr33jJx65VL9EjqlBkJiROQNtS5lONls7WFWVnLHpvfj6wFFZMcoMzX
         MXN5T5my7NqRGTxI/R+V8ob/e3GI+Xu8bApd5H84KIT3enI35xU0cA+AQ6MBG7UI666U
         gGdFt/d3jzdAin/Av/KdA5wl3ie7LbU1aLhLrZSFMkScm/K/zR78ijtmJzhNcHc3HN6f
         TmiyQPFgHW4iYGRR003cNnUZCi+bslaOhFzjFoor9Qjxh1NmvXcAU9wvIQm5FLV3uf1t
         k9JDvLRFWdbMQGiP8z13IhvbbwTa/VWoTwLj7Vqr+Dn7b9ld5k15cbWBx4dEHKBm8pTM
         263A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763408; x=1797368208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1GJ4L7C9/KPQ05m3/rEZ8dcc5Ntwwe5+8q3yECsMBM=;
        b=D1q72XH9YCh1J84Zzt3v+2az8ZljS1dBdBpUinwP922VX+1KHLo+vadvZOylGBmnYq
         b5vW3CHRpM13bAL3eBDCGA102RRGR1AOIGpf3SMHSFe0/4+bpxq+yN1yN7kfbItLmxDy
         tlK+fvnYF/IPtWVPHzkImeC7IdM4bPXG46Lx8JLGa0gJqJO9O6QB93qdgOY3DlLb5b/o
         f4q3+MFuZkRtS6MhkZZkyCjO7TMenUyT3qfmZcuChM5lNDE+jUi121kNOBeCmEsjRQOj
         Bimfu64xekXoubNEdmwnAoCTM4y0zYcx9n4vN1U3jFEJ0P1tiHbEtvpM2FR3WyWszCqr
         VBbQ==
X-Gm-Message-State: AB4q+uFsp9KMrdpJ3TOOroleDuWpbW0+CRmvXTExQlI6xh7CshfkXQwm
	kalyWejbwRCLHjuRTylBezcd6REXMXXhHlmSDI5pDbopR3pg3+8fBE1YlhohBpGtbeuoAvp+KOn
	2oApVU1x6qIVNgAQm6b6bXtB0evKq0gi5WORN
X-Gm-Gg: AZFdTZcMUTFI/RFv144f9GQp672OsdoSqwLZuLeDJ0KJzhryj7ZNQ7W5jNZNKCD3nna
	S4rMPX5HF/UHhZXvHXi41QDrKv5QX2hu4dvoElyIK9DHX+EpHTAXtY06Bsv5pUcD194ja6RKPw1
	+oO7pmddAqCEzij0GF62MN8yhdGw7JOC94m7qIyr2wKlu28zZdenxvYEzASAZTzqibE0oy6oRIm
	rcAK+32SLYwzNk7Vkso62g9XPpX0aFOcA77WjHnnPdU27lCaOFUzmJ4+iDapcfG97KCfBg09s4S
	rI89njguiMidO3Js3Z4xk4Ao8xpmzazaIyaLQbBIkpuz93mrxRYCleOcaJIK6nsz75dyVJTM9qA
	HLFlRRuCNP0ZTxms+uGdDYvW30hUqwnSq3cgm32dBiDpO2Iyq7i8Q2Y9YMwpRc7sdJWhtUexJ82
	MkkJcsts4KvN0XgM6Nbhzd5tMRC8rMmw7VNL5C3PyTbDLjGRe9HOfgSbMnYg==
X-Received: by 2002:a05:690e:4853:b0:67c:8a0:db52 with SMTP id
 956f58d0204a3-6802db18240mr96554d50.67.1796763408444; Tue, 08 Dec 2026
 12:56:48 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208192924.31206-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208192924.31206-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 15:56:36 -0500
X-Gm-Features: Aa3M54rH5vl12p3GzGDzEJLKI6CxbYqWLv057F97iddR3RawZXVkVmFQjjhKXcM
Message-ID: <CAEjxPJ52Pefwjg4UexOHCW=rCgVzGTdtAeOmd7uyi-j_X_2Yxw@mail.gmail.com>
Subject: Re: [PATCH] policycoreutils/setfiles: take names read with -0 -f literally
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:29=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Process NUL-delimited file lists as literal paths. Keep pattern
> expansion for newline-delimited lists and command-line operands.
>
> Reference: ANT-2026-WR4RPHB5
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This has been merged.
