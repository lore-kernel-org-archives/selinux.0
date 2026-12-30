Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660900;
	b=4Uxph8Mags1B0K01F71n5+anIWfk+lygtY+mSHU5EAum0fz4hNh8Wk3P/cAiqKi198CD
	 KY7USI2C0Bt/31l56PVn+EXp8K68OyTikXXzTRPpoaqw4QIzOQ7BK+lo9R3f/ocmBRnbN
	 SsYMd8rMJM5tK97xhNzTYub/9S/g6kOihEHTRIThgYIKEZRzUKgPLu4cF/uC1n6IWY6lH
	 1GqJCo99KW6Y60Je9b/i9/8baOea0pYii7Bd4mvVSnNfelve1Xgj/tIghNTANVSunP5XD
	 qK1BBJ+wSAVUe6X29TlGV093BWOmjGcv3/taXHe7YkKvFOJs+BuHKfKQPW07OA6B7ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=27hxMl4M6zfFecIQeg8s+YXprxUrZ6Ma5uXwaI6veoM=;
	b=xxyDiednlAplU3wyX0j6olbYV4Thyqa+DOuq4hgpPQdE5uNZfukh1mYZIz0Jdbs0Jy5j
	 mzbb0C2+BOTtAUZsF8PKF9hCSpkgt2JWbaOLE7EdIy9IkvET1fstE2VrcYtpVXVJ6z7du
	 zXvaaqFJ/kP9l1269SaPo7FTuXUbaWsc+BqiKXyWbOmzPD1ZvLRGmj2Rv2nusgD5r6Or9
	 Qv9HKigOFqIbOAvsliOQwlIr57tD1wVfKLGGDJvXkrwj37d/0VbCj4szeCwNYpezjtkMQ
	 QxKFGHrI460OcrWZsfYd8vhewoDxIiQMCKIzp8Zof99yWVBiPXyoF02l7pQZdUNt+FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyZ2MOjr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A6A606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 20:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyZ2MOjr
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7a47e4595so70887157b3.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 12:01:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798660899; cv=none;
        d=google.com; s=arc-20260327;
        b=Eq2PezF9GiupUJ0zY+tGgtmOspcjTDCGB4a8cRf7jUMGs6PX1XMNSdLO74YMB7B+F3
         jAMjZkSrKHxNtWB6vmMAEm+lRPDcztfQWBTNUoUlOoPsew2pPloGM7O/smJVjZxlaNOO
         219Q1MZnU6pok36pjwsQ357BjfjP2TR4PsHUeXfhsNRrXVyTU2sYecYUo3KWvLPQQKOo
         rSrIj4xMI2RS/5oBuuz2dlgGgEGJP8EFDtnBtt2X38C76TvUIUgWVwVxzms4Dy6TtE3k
         jtugMx+OZBOr6SqeDqYCV6AOzXDetlxUMhnKtOFDp9f5sKlgO3svD/SBGx9Wa1rL5WBv
         hN/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=27hxMl4M6zfFecIQeg8s+YXprxUrZ6Ma5uXwaI6veoM=;
        fh=khqimLN1EPZxivVe//dFWdOoMEe0/brO5dlhQ2uc7ZU=;
        b=nab2G3E8so6+mt5BkEYJTZphNx482+OTAblxvDTimkF/2Uy+I+7FSoB/xLL6Yb3blt
         uYSmyPkCbmWXPxY4JiatneH+1myCbVVUaqf/a18i/q9ZkLiYpvsgMNQS2yjvr78OeXO0
         uHlLioNoczO3cw8xbYGyh/KclxGC3WetywtnFwbGH3qsjXK/hnBmbbdRnSWcdSP2kblX
         tnGhRULAK2wetCCZMURV6OOjdRpUtwyF4iTIR9bY0iQciL8ewGqG+sFMjSudtUB6W7SU
         fgO+SdMDnP7wlRIlrlFlga40EyEh0x3AVpJ/16YJVXOqBwZ9sdYekc2XKQsiL3SmYY/Q
         O6RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660899; x=1799265699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=27hxMl4M6zfFecIQeg8s+YXprxUrZ6Ma5uXwaI6veoM=;
        b=YyZ2MOjrtOo2HRriLv0GmiP6aGMCQVLTZzFDKR2wIsXdY/cPGght4pJFUODuBkDays
         hEjn8XBfbFzsfICAkoSz8LfIiaIHOlhzgg3JjFtTQpYSfUIYj01JDO3x3rfrG6Cz79bU
         PS7+8g9k2O7CnaeRyuUOEnENYflS+Ij3DAZe0LlR5II1w3IJHRGVbr995jqkc+s0705P
         E9eSh4dQolHx5A79eAtzgyWJrR8sA71A3cipyIEuavOK3J8lvL1qZnbA1HfXdM7P2eHl
         Sp8tctefAaw81Asy7zbXfM28atTWSY4KmBAwEDu044KCUNizm4T21TIVuUBRUAZjmpca
         cZ+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660899; x=1799265699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=27hxMl4M6zfFecIQeg8s+YXprxUrZ6Ma5uXwaI6veoM=;
        b=M8eLtYlRJ74a/jShcjeAjkJSPziJJSbjLHbOZSipxCZKlhBbTFLLegXGxZYeSRIGxb
         p6KN2rs4PSjQ+964R2y1bG9VFKgwdfZRpA3f2QZXQK4eZckMnFJmLwbaJTuPR2xp48W9
         C6demWzqfM8kLszdN0jCYcLFuFFS0YvFkWkBNeB9cNLpdpqfMH9Sny8eq9etDJR4S1jq
         Iw3efrjvwUb8s5GvqTcoagspVjw0zmdeztMRUs/NiOorbVHTHkbXsJIyToB9TeuFmPyM
         Edr6LgWJoodxv25FngneiMqjVTViPN7T8gfO4hV/0zFWajoQtxQ9RMx8pqBHW71XepAJ
         1UMg==
X-Gm-Message-State: AB4q+uGG6K1FkPPQrYkR+HbeCHxsBKdtvlyBFQPAhjZINbHPcad/4Uq1
	qa0WSt1aafdZSH70KvON3Z9BF66yCGTINnOoo52g4CGE43WCUCCXNtl4oieeBIQFS5AXKhdNdHE
	Y6eGUSSF//lizmlYGEv9QRobi6iKoVq/kX9LF
X-Gm-Gg: AZFdTZd7EHwBRiaKjWvyBNqbSvdanscUZVeF/IpUksd4QK69F+lpbBZoGVFeDkLiRBL
	B8Aqty7f891QnueGlDTh4rVeIQ969omUiHj+oBBFQF97UgVJcWZZ/orXBuBff0PSVxHVaV3WYcQ
	Z8ptdzyy7SdF6Tl4g3hmq3xiAATU1pGJlVKHpFnO+SSWKf2BsZ/LlAoQ5BH3EGnDWJHKwxnBgud
	DUbGyHQF1XQ4+p6uMreSlufIBLcUUI7ton6yNgnl/DG1oxSkp+9jKdNgq08KcEu/etsfFmF9a25
	rWGOe8pwLo43py6TYG5+pSgFyXjoFxQXTVOhHl+2ibfIwfsUC1IR29+Y0FdcyAKG2Dw2EIaSOlY
	Tk12dIx8U43iNnaNg1kYo7ekdhQ4n5yFfqo8wmXIb/c3u0t5PzHeHr6Tg9GjzCNe/9kSBeDWTnp
	SV5ges58oMp8y1W4dMBzo1bNO3fYbro0ZGp01h9PdrWLe/5vjFSXgM8tumG1VywXav26kmG6GH7
	CM/hZ8Z
X-Received: by 2002:a05:690c:7208:b0:8b7:5eb5:9f72 with SMTP id
 00721157ae682-8b919330497mr92423797b3.22.1798660898824; Wed, 30 Dec 2026
 12:01:38 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230184629.4049328-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261230184629.4049328-2-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 30 Dec 2026 15:01:28 -0500
X-Gm-Features: Aa3M54qgxehDQn65W17xYpFlseiR6cUgbLXDwlWT_e1qPI8iRuG3pXgMhuX-Pww
Message-ID: <CAEjxPJ4rwKGwAP2co_drujPmC4MDOG4SpY8YbiHuXqE98taVzA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mcstrans: cache only canonical translated levels
 from client requests
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, Inanna Malick <inanna@recursion.wtf>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 1:47=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> From: Inanna Malick <inanna@recursion.wtf>
>
> Commits 357afe0f82d5 ("mcstrans: cache only canonical raw levels from
> client requests") and 932a0a575e65 ("mcstrans: cache computed
> translations only in the requested direction") restricted
> trans_context() to caching only canonical raw spellings so noncanonical
> variants cannot consume cache entries.
>
> In level_in_domain(), the to_raw path still passes client-supplied
> translated strings directly to add_cache(..., TRANS_TO_RAW) for single
> levels and for both halves of a range. Because compute_raw_from_trans()
> matches base classifications and modifier words case-insensitively,
> trims configured whitespace, drops stray separators, and ignores
> remaining non-alphanumeric bytes, an unprivileged local client over the
> world-accessible /var/run/setrans/.setrans-unix socket can supply up to
> CACHE_MAX_ENTRIES (65536) distinct noncanonical spellings of a single
> level (up to MAX_DATA_BUF =3D 4096 bytes each). This pins roughly 245 MiB
> of un-evicted heap memory per domain in mcstransd and saturates the
> shared domain->cache_entries limit, disabling caching for both
> raw_to_trans and trans_to_raw lookups for all clients in that domain.
>
> Mirror add_cache_from_raw() with add_cache_from_trans(), caching a
> computed translated level in trans_to_raw only when it matches the
> canonical translation for the computed raw level.
>
> Signed-off-by: Inanna Malick <inanna@recursion.wtf>
> ---
> patch 1/2 is unchanged from v1; only patch 2/2 changes.

This series has been merged. Thank you!
