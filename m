Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274160;
	b=qsszVRHIz3BizK9Nj4Rh2flrkJKZNNcSPPBdt0QIyS86OzN9/dawteSHbPWzlKDEQxPb
	 hB3GospgoX7Tqndqxym79RmcsTUfTlfdPGezvUyMVGoXIs7mxfbUL8c7immpF+JTKS2S7
	 cU0tCvYUoFFWERvzcoEWdzCDPST+sAW9QSq7J+RE4raR2koQ/bUFaqv01bQQvizb5H0s8
	 PZvJ2mUZOEzEgdHnEtns18S/RRfby++m0BwBAXg7puEeGpkzME/0opsgzFVrIWDZONuXk
	 h6UxUYLSl9YH7cMY1qA5pmQaoUbVuIWgw8g9fmewJiITEls9PYHSV+P8bP9uc6ApdSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QCyUUyasABiuGzJFLYUuIB7cohVaZ3WOtnaryMQaiPI=;
	b=KEgmhmpT1FnQdNE51UWn91EyhSnveao1zW6NLGIS1Y5o/SzFZDd1wgOUDe9lE+UsLX9C
	 Qyf+hYChl7/E25IUqNLdiA4+dzsvL8RwWvuR5TEp6CnPWlUv0kSkhWXmus3O1Fz7R9GHm
	 Jk1nS/WuxZmWJ9NRKt39VWiujhga040HNirf55//Hp2UBeGR6+Cheny2HO2jZUmkQCBAk
	 /yNW7heVdQMB03hNtTbFgruWfFbzEhf1A08eORwVHuSEkLiFK/e0GJZeJej/znX+WGvlt
	 mubKpb5LNzPnsQp69bX+lSS4G+FoJ8ZTDuCh/wIAgHkA3tys/0fEdKZOS07UQVVjDXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkr4Zpcn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1B7D606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1B7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkr4Zpcn
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so37079507b3.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:49:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274159; cv=none;
        d=google.com; s=arc-20260327;
        b=OJxwQJpwBy+59WusA/nEgE6HMQq8k8tt9YPhm80RQ435yr/bBga7NfA/BUXomfdsaT
         ko9POfwpuM5jW4RmyjYuTZEigBgybBJ4rrpYlkQes4dNwmygJDZ6uCsbNLwYgV9s1to3
         F0L7fT3ChszZduG9ytPMbNN2B8FizVP5ebmw+iTMf870dHUMNzhIo5+8Aowm2wRzPpu2
         VSckEmjDMkBKiY6Q3JmuGbp7jBJvySgnm7zUyJOY+9zmsoCYbeNrHmm3IbnYem+cL2bW
         dV4/+9v0nAgUpdgiUAn/PPq45OnPac2YdfdOYLi801jWIAOvm4usS0a+X2qvILAxNQLb
         qGtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QCyUUyasABiuGzJFLYUuIB7cohVaZ3WOtnaryMQaiPI=;
        fh=zNq0YSpczCx2rwfRq0fLzCtU9+CHATNhCWpKEsc940c=;
        b=N8FsAyFljhWCILRbV2Hu6VgJvx0LeXRwqpvDr+5DOHzyd9FQH2cpSN0YTdAfXriHM6
         6fKA/ISTdqbsd3+RbO0OyIDr+pL0IrYtcSXON1RC5gt57sUx+w5XHTnVU5y1+8hByGrI
         gkQh2HIvtttsxcQGQQLc7jjiiA9i8mb1JN3HKJYRNbqp3DvYQnX1VBUc4rPAsicVurbs
         KruQ8ThjH7GYmhBgDZMXjbdJ6x1An9MJLKMGw9TxBhrxLLzGYF2UjGZIQzdMysA6dLod
         nY4zek3hj/JlJvrMvndBrMXzVbDwsg/Yt1EFS12vbM43MWYNxLveaVPrGSSzSn6A8s/Y
         7saw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274159; x=1797878959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QCyUUyasABiuGzJFLYUuIB7cohVaZ3WOtnaryMQaiPI=;
        b=nkr4ZpcnDmb9P07G/ift8pYwVDo/p156YqKtY250Bv2KDIkJFq7RFuE986s/qwTUM3
         42EFbW2BmOedD17+OUXRvuEa3QdUw+kwnnoh25QvsCkDtzb1czHM3xVcUojhJ2htDIho
         GulstDG7HUmwOlIhIjxl9QOMM3M7aSsOHKMQG/E7idW1LMW247zLsTGlxGUiSMaPRuWn
         zXG8yvgRgl8Eeay7qSnA3B52yD4X5NZSM1D2vyWB+rk3x4cjYxAt0AVS5cC1/BMDZ8Bp
         wuY5Y4JfqM44bDNXezJDqmo20IzEo4fv7GwLrKJKwMgFNlFkEQjXrN9Ae5dxQByB4uix
         VxmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274159; x=1797878959;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCyUUyasABiuGzJFLYUuIB7cohVaZ3WOtnaryMQaiPI=;
        b=Xc8a8EN4VrMw/zj3jnOT89E+1KR3uoA3dzGeXmg+4oOBExjSvDlhSyApWNOSrxdfX5
         Fv6Kn2nZV9DOrWUe8mWOL0Cp4w32+Moyxne5gSlSHMGMHQYX6SBexm8vZiFvmIZltI0p
         RYd/QGJJMLKEDPJRCcFhNxhPGtJTdzzvnp2g/w+sEfRRNH8r04J4XoOjG0y0TzS7Q4th
         0BbtPObf+V46RGnrrIdzM/D/YR1eDLnYV1Zt7FBTM+VgaZLna51ai/M3YruE6Y4qNExZ
         Che0MMBtZL/j0w6x3FmtJe8eHTReGzp0SA0YwjpBipzX8b7dDoYOBWvVHlFZkizi72wr
         A7xQ==
X-Gm-Message-State: AB4q+uFL/5lx7TqpDjGvG3dVQbUAmeuFihIruEmzt7B1Y80qAWqcrfJy
	9yxrK2FhzvCJz14WCIvJ+xSyPQRbTRGryU/Egi9Fo5HG7i7kSTtGNjwEYy9jC2sQ2/i+IV97U5M
	vECY4uEk/dCodgAuwScdnvkFKvpnaCl44Hl+s
X-Gm-Gg: AZFdTZeJxW9Vikv1qANmdO1SQ08zBZvSHMr7ZgaefsaeOSv7WL6kQfo9qUfZdvwhT5H
	T+zdEF3WWCEYTMDm0q5IOnEIUjFeTE2Kl3kTG47r1UwksoKwmtE6z/eqElxmCfv0wF61pONpQkb
	9HLpal68zxBMCI4Z5OhpqYTIw+C0AHCxuQ7+8sROP075kdCqato0osCmgIAl724gKXZBT2LaDIl
	ZaRr2wYB0iiGpFz9OFucUGuuyovWn9Wm1wRwL6iQxxz0OxPbjisGfCuDdDO9o9XwG5eKiiTTfFe
	DjS7Ufw7/fZbXnyeP3C+RRuq5Akf6MbmH9UqhRD9HBmwDNW5wh/Uu0KbIsL74uhDwZeDWKVL7Up
	T3qtwoJisDV4Rd1GUbjUaF2iObMlIKN7NiUBNdJlBsLmLRvigDHIpANZdbTQ6ftxGwpw1Mt00Bk
	I3+ZRNxfHP8F2T6OONmQ0v9hkgd6UVguwQDLY55+AjUgwjdTHm1jMAWtjJ8xTm90n9OaYns57ri
	ppaf8nWLBDMW+Q6SuQmEHvjR2B+ug==
X-Received: by 2002:a05:690c:660f:b0:8b5:3676:1bd6 with SMTP id
 00721157ae682-8b777487e69mr26385787b3.34.1797274158781; Mon, 14 Dec 2026
 10:49:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214180733.190261-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261214180733.190261-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:49:07 -0500
X-Gm-Features: Aa3M54rULkdUJowGzkat7QBiDaR7nF-XTfbzH6WVyUG0KZUfBhkgDqejSht84X8
Message-ID: <CAEjxPJ4La3jbUNONVfcigfo+qyoMHY0orZoHGwpxJzWdDT9Z=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] libselinux: do not reopen a running AVC in selinux_check_access()
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, bsloane@owlcyberdefense.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:07=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> An object manager may call avc_open() with AVC_OPT_SETENFORCE before its
> first selinux_check_access() call. avc_init_once() then calls
> avc_open(NULL, 0), which clears avc_setenforce before
> avc_init_internal() sees avc_running and returns. The mode the caller
> chose is then no longer fixed: the next status change that
> selinux_status_updated() processes replaces avc_enforcing with the
> system mode.
>
> Fix this by not calling avc_open() again when the AVC is already
> running.
>
> Also accept any non-negative return value from avc_open(). It returns 1
> rather than 0 when the application has already opened the status page
> in netlink fallback mode with selinux_status_open(1), because
> avc_init_internal() passes on the return value of selinux_status_open().
> With the "=3D=3D 0" test, avc_ok stayed 0 in that case and every
> selinux_check_access() call failed with EINVAL.
>
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
