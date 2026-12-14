Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270438;
	b=vPD9JIlvZLWxhv2UCuX16x9wy8vZ41ZDzbaOLtVyW8wRPSnik8VY6YsEXYwAp5YZXULW
	 jESknz9ajRRZJKyzYE6pdwULuCkpF8yDiZmUkuHLxfP9KCCxzobKsOQwgyI0JlmSWXHWA
	 qVLDU6lNpNtxqRrpzcbS6IVoOODVfJ3LmwTozzZGVDMFu7gncsO1mtIQGP8EUv1RIn4cI
	 UIptFt7iYC+fOCnoEZXDcLUEBKos/F9HYtIYc5PMGhexJiwVLTfdo2bp18Cw39zHi5pn2
	 XkikMlc0UTteaVrI2AvNJBJj5p/3RiRcUyAvEuSxBwe9oQYjzIY3rsyugF8S5WFc7xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yqBlfRdB9LBf2ODjrbq2sVPgNmzgtEZKdpLCpGVf7us=;
	b=MhnA3uqq9yrF3AD4kjKwHQiHUbUu31KXJNUTamfFncKbEJO7DtTzF+FQYy71+tMwZe3N
	 59+O3mlDe3YvQuQdoWwHebtp0sZXd72sReVLJVqH67bZKTviclxAxb3gNSxG6kyXppHSF
	 EGqQ/0cQT1mhdf0veXfgvA5lkk8STnoHU2Oml8/1nEzOibUPI7GfrAew0R+G7CTi7ELjh
	 PaheCdBW2LgtjzWMSZ9rtNCp4A/ZxSEPmfit2n2vc5xOFR5BEW9FV0QtAkqbd408Yqf5U
	 Rg5/8P2M5zCCW30HuEqi1D+0oiZx2FoyeFis64BLB1JmVZz8gBqu3m8/O9ljmDIEFFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjzbUTvv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F47606A32D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:47:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42F47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QjzbUTvv
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b5e346b658so34699097b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:47:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270437; cv=none;
        d=google.com; s=arc-20260327;
        b=JzDW+UkyfIBzyIocFvUIp52q7ge+1EnssDLoaVI2SLAbLW+cGZLTMaaCi5k04LT6fL
         WdBSWJ3F8DhtWzT3vI+r+0zL191Cr5yuvgfnYNGJrSUj/QSby50Gc8/M0oWErRbbZSBB
         DGvSq3cXpSA/2yIgVCywB65kbzRrlWTD8yYRdXyoeshuFsZLTcJhfeRiarDM8sNf7mQf
         45pzGdNp9GRRrgY9ClrIooYih/+WpPR9FjIc8FGXh/zmaG0RY6UF4+/f/5IZd0XQoWJJ
         WAMXDG1P5k2oX1DaxgYv03WEuU17LAmtTHVw8qCRe7nYDgw40r9SG5p2kEPrWJBIo1MJ
         EkWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yqBlfRdB9LBf2ODjrbq2sVPgNmzgtEZKdpLCpGVf7us=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=PRXM4kfzat0ZbXLncfUo8VocIfWYly/9rVXAtZhp9X95XXWkqak510hLQlQMc/eo8g
         5U0X2nJ/yp6MfWEcX5zlyBZvSW/8w8z4kTZVpCxigAag58Ro0hQveM9zxRPKMR2fAw2H
         fE88GO+cnvEBKmdHAcP0PPx5sY1y5dl0pmJyJzHaUaQDTaxMF6XCREddGUnowz6zdU0x
         nNFj3BiUmIv2SSGmKwkNw+tbQHJRg7m6aTfwkXYunjiCEkrX4ia6sp84MBRcOuFpQwvX
         v5VlKzt31bSoK21IzcgVL9taI2NXkNeW1h5uCgYeTFILEt1wv6DaOw0fPRyQwo/9QqCo
         FomA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270437; x=1797875237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yqBlfRdB9LBf2ODjrbq2sVPgNmzgtEZKdpLCpGVf7us=;
        b=QjzbUTvv0ojCRsHOUwmZdeVI4g6tEpCwoz/+/bzx2lN1KeUimDaB6l1JUC9NruoNsT
         JGG2u3EkFRdYdKFXQ3hgTlV/zj1kUczOkhe6CM+BdwiDZ3G8TENgZY1qNfycDHBPL1Lw
         iw6VX49qjMnXY8reekSz/+NuJbRtK2EVYSaVWBuRNZwzZbtyqIYDheNJs6Zlsfk4tVdV
         U/FZhgIWyH08RysaLk2g8LhU909+wdCc0NQVT5Xpu+QRYdSEHTqo6h+xBqGZ49xLVqzo
         Dhbu55sa0GxyMUXD13hPxugWUTqMRJK6aLRBoZMxYLA1fW0a9+qnNOrIa2cLbNrRMe/A
         06DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270437; x=1797875237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqBlfRdB9LBf2ODjrbq2sVPgNmzgtEZKdpLCpGVf7us=;
        b=mqW+rg93u5DQAKjc9t0h6yAQk2HJh/RGw9s/iWpQHQWujPiPOhsN6dvkWuCvXfRyb6
         9B51/E3YnKAHLZ9KvxutoyqyBRdlEurZVOSyMytV8y81hYEofSo+PiaD8/1NtjElEZ6y
         9lQDtFaj24VqnTfD8J5mgT2Lx1dtd365z0Y9NTBUgM/y9sNQZ2CCMQcmFzQ+FmC3WdXW
         EoP0qVh4ySwA9oD5sFiy5uUHR+7CnDku+cxMLkiRMQY0qy8BuvVcBxIMiGOTAEI628WF
         qppiP+Je/MqoLfZKKkP31IiP6VsNT5ZWPXzToC1yGr/mEeboEtGQKLegJfPubT1Aiw9r
         +etA==
X-Gm-Message-State: AB4q+uFwAf6FG+XEQbeznwuKfWAEFQZV4A1x64UlDN9kdNai3GykhvR8
	PLuopaW6Ef6umqldmzNacxnS0IXmzciMj7mLrQjLdbEq6Fpep75vteD0VZ3vzxB5eaiOH/BmyXa
	nX1pYKOTIaq900SJeT4h/stOpQvZptqE=
X-Gm-Gg: AZFdTZesQP9bJiSneslJAXWxGyUTUnjeYD51RnqtXnKZ/iaz+UHBDAG996f/HZ3OaJl
	JOCzP05IoSckpsAKAYvqWpNIV0KHw8CicKgBPFTyyf40Z6ZjG+lAyr8kAPWRH/DDtbNr9bBSB03
	xTo0D9GTFzAGFVGqQN5Do8Fo9R2xjFXtmIlgt1nUYOZ5PLWw2e3Cyyl/6M2G6KNudI3Du8+Uezw
	g3m18zmQccougLURMWGN5UUPyBnXV21SZ4Eq+5fIICcZiqdk6DfCZyhZtEWAd/cmR0sYp4QZv/Z
	4YSrxq24z5xS4pWXAaxDW7LVxe1NE0Y/pwaJoIZx3bfle9RVtaFUOcmA0oOH1EGPpNPq5xDhUCv
	ldxppfwM6Gb9jGahUspjiyhqAhkn3wuFQOboklEdFIs4BZ6003oJDc8G/T5PKVhFEAyGukjFrqt
	BIwR/QqvYSZY52NRkQLXp3M5nxG0B3vWryuuaSy7q03d56dQhe8js4+LHT8HVayofH46OagdGwo
	NZhGX+o
X-Received: by 2002:a05:690c:387:b0:8b3:47fd:a020 with SMTP id
 00721157ae682-8b772785a57mr54977797b3.35.1797270437315; Mon, 14 Dec 2026
 09:47:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 12:47:06 -0500
X-Gm-Features: Aa3M54rKyQj1U02cRoQ5MC6O7eFKGVj5IEGlb6EUpX24OhJUwiRpQdI3NnQFVNY
Message-ID: <CAEjxPJ5VYZ6M0ukCKD397-YTg1F902HKBcm-hBZcDjJSscdFKg@mail.gmail.com>
Subject: Re: [PATCH v3] libselinux: Allow unknown permissions in permissive mode
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:36=E2=80=AFAM <bsloane_git@owlcyberdefense.com> =
wrote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> In selinux_check_access, we first check security_deny_unknown, and allow
> unknown permissions if that is not set. If the permission is known, we
> proceed to invoke avc_has_perm, which handles permissive mode.
>
> The above leaves a gap when security_deny_unknown is set and the system
> is in permissive mode. Under such a configuration, selinux_check_access
> would fail on unknown permissions prior to invoking avc_has_perm. This
> commit updates that behaviour so that selinux_check_access treats
> security_deny_unknown as unset when in permissive mode.
>
> This new behaviour is consistent with the Linux kernel's behaviour,
> which allows access in permissive mode for unknown permissions, even
> when deny_unknown is set.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>

With my fix on top,
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
