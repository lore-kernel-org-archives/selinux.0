Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797542129;
	b=x44JJxTNfEEWEWSfPbSpITCNC1Ea01sGeg5kVa9V5XFJhFy+/GFPh/DwvuhT0gJQHgU0
	 VEoGSPg1c2x1qGQc8zS8zUsO4mj6XDCr+XHI2KT2felzbpSwHU0RmeuICO7sTxIq60DFs
	 DlC39d85t3tewX1UwCDBmO56yfymrffLxp5qD0X/MvNfszxGX5M2P6tjTSt7DN8fEF3NY
	 AHS7ni0oKb7T8KcNt6PLTK5YpNDgaYJhUfFzifHEbaBrWHPJN0PvTNdIfiPFGaBfy8V5U
	 CHs9Io347J76IGStAylxucim/TBTfnV0JXt5zFt/z6ElgIE3GOS1L7IHXoPHLJ1neoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
	b=PfTnxAruxUaqqpn2G/spXqs5/DGmP03Yv3fdm/5aYMKXvKT/IaRndYl34JPmE0JAVgmr
	 zP4Y8mqWNsIVy3i2WkxuPUiLBvKewXPW2YXshE3l7m3JTYlOs8cMFSTAkb1Cq93LCp7LM
	 f2r46ktaeHFiB3R+9W0CgE3s10a+dY2t3FoIN2NY+hOOCmRtcHKZGtcxp3Kbr/04wydX3
	 8LPf/zd0TPWqvog3nqRD7M9JzeapOsk122LMdhR8x2A9lKG+MXVConD94110kq6NeLLeI
	 vsIVsDh7qvYaUwCh0opGph5kPh2tsQp7W2JOZE+9P3VQEii10mqcljG59eHAAvOcsXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZQWxdwY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81571606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 21:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81571606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IZQWxdwY
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7c4178744so14474127b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 13:15:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797542129; cv=none;
        d=google.com; s=arc-20260327;
        b=O1sMG3NYAYmprvFe8vIXtaMYUvun/aW4JfWjqn1BB0fXH4EN4NwzFBmgfTU/GR2w6f
         TbZRNmAvPaeD9G+juxq/R8Fm9d03ISP0PAZiO4TvW0sTule7GC8Q0mMOsYikNoFPhaLy
         Lp06p94IJNJs+zaB8/2I/34X4jweWJZdSj4uZk3vJFXnb5oNmIn2fXJcinMy7WFR/EWA
         lgQzNHTQTJgJC68BvUuyJWsOfXf8muvfcZIpz6qfZDHjocZDs7NzV23CrsTW4vFftelS
         7v6rYoxjuXZ0EO1Z8ScGN77R049biJz9Ppng2PTeAR7zhiDP42wvdmbQ4GIHrl86el9E
         VvDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        fh=Vd74GQLHBTZzxV5dV0JlX5DaLL0FK5q+PN8UEGR9t8I=;
        b=dfh3Pdu5P5RB7zPL2lC4BQLbzxZBIP/gUndjISBZ3+1XXhfDH5iR0Abv7cbBSL9ZAn
         ZFZ7zGW+ysGfCAy1aETYnNhQgQEd3VRYEimt9yb0q3DjKoQKsO3RR2jqIXCXIsZuyHu2
         0DnTRuczaLJTSyD6SvAMDyxMyfY4FaLBIVNSCJ5YxFdbACYrxfq0Yb/XlvnizzcIafpc
         w8u7osO+4Vqxrg9Uia4Dttk0CvbDcOxMc9kB4ujRbwiL3JKhuDv8zQO2t/7dPp5mx+MF
         FlGNyd/wmIxYfJKJREuJbRCgoTQ701PbP6dXgZCQsmWP9of1xowuHO4cF129WeiL3Yr5
         fF0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797542129; x=1798146929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        b=IZQWxdwY/dbK4dbonFN4Bjm2MkpGvWcAtLF2XWycUBIzTT/egJYhaH9Shu4fCeiaKT
         x2QRbXnWI+9jsaa1Ko2i+X3fbdkNRZ8cqYAjnw4S40NAAkF6kIK4/mcGeAIDvV7OpAlY
         k4QLmfI0R4gq2VgEyifsesM5FgxT/IdMiY9YK6FIJMd7NvUflxrnuUEfTnwiHeFwv+WZ
         TTmPAR7vrF+sOvJSAbJWRSn0ocYLNa3goRxcmdIKO88XLnsblZ+0DQnE7qg/rpg2WJwj
         iw/UstdVL0Ojg60GDUH6qFZK597O3qBNTy05w9Vc+Q7B/sqPPKogxeZkXgtlb/oi6ipz
         5H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542129; x=1798146929;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6emvOWPLxQvDSpaMVg8+D4bMxwdP48gjIhd/XBXc6II=;
        b=cWg8lwb+5vQqspS78AEP+DbfGxY8BmAd5A+OydlWhjqCmdvUhH8/tR7wMS8pKjjiyn
         Fan9/xsEdGBh86MrQ/uGbjjECArr4aikr6zDynDpyX15qR/j/OEkd6toxgIUkwFybc3+
         wGOyMPbSi00Igdulw4CWwop5oUzj9nsLdmc0Fi6isPaixPXGmQ+E9EBw94hJOvhTT8Cu
         CyzDjS0pg3mFuwWsMvOeAxN2963HF4MJQb/j4uTudEE6E/ng+/r1Y9VCkgkd0bZjO+yJ
         uT4+cVURCLVlF+s/zPcHKMZeaaAADqRIy+kqXX0wBvpOeI4/K5WiKRL1+aC8k8mA5ve/
         UL9g==
X-Forwarded-Encrypted: i=1; AL+hErGBfUu4qpxSWVQ/v5gdoZXU8uXtLlpeqS/ld3J/cexNmyFUZWw/18T7CXEPbAjLrT6piG3KkNb5@vger.kernel.org
X-Gm-Message-State: AB4q+uFlopp26Hzi5RnvF1uEu/pB5lqdl2NgbIoTlvqlOZScY3F5IyNv
	MRzWr6TjcUli5J6JHff0w8uYBzSPbG3vFNbZ347Yw58KxtWdnujxaSnPgdSp0BXLkR+m/FsP8B1
	IGS1h1pHuZYf3kLbzBSzpIzAXWTlxdLM=
X-Gm-Gg: AZFdTZcMbaddwEg4/Y5NYFSBCz89MhVeU0C9VNyRl2GasAZVKMi6I9lu5yqUeKeBuev
	94TeEkmskijBoJv9xZZpDXdzym81EDwSKCwArznkitQBVRTbJ+jhGf/pwLuyMtzMu9ofTJNzljx
	zF3PFFiKxTtRFAv/hp9Zao+WF9h1/IRMtz8wwiQrJFsdoJ9vvbAdbFwPdkVfwyMl2BwU+a7Ycqi
	BBqwGax6cohZJk3/Qijtvmy7roMLYlNROqj0GOcN6fdkyp1WGt8JKAj+/oAO1Y/sAKn4pXFuLY/
	8oQmkpwU0E4jcGp7eyxAJ4JiEPSX8ckc5cwq+zZYMFHk2EvMFWSYXNOZ2a03XGUrOML3gq69/BZ
	hJ4AzOzsmwDRjCY4cjV5D2ildmMMUpxT+7xaBBouaxv+uO/MtIyljRLyhC1fYcD+43QVfXhkTQb
	A5qUrnEQ298htsE3TnSVDiNpMEXNtzwxwNPygywcYX07a6vnJKqSJThvU5rcXgYsUHClGcIZY0a
	locAV0X
X-Received: by 2002:a05:690c:a208:20b0:8b4:cd96:e2cf with SMTP id
 00721157ae682-8b7d89ee0a7mr8912857b3.42.1797542128491; Thu, 17 Dec 2026
 13:15:28 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217191112.52-1-ndokutovich@gmail.com>
In-Reply-To: <20261217191112.52-1-ndokutovich@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 16:15:16 -0500
X-Gm-Features: Aa3M54oOdLJ01jMauNKv1H6fbCe-IGmI7tcgwVoPBHF0khZk6OHbU5SjqngO2ew
Message-ID: <CAEjxPJ68z72Bh5D9pHDrh+uuprSYjg2_hbiJYFTa7rCsrNYWbA@mail.gmail.com>
Subject: Re: [PATCH] selinuxfs: Fix 32-bit truncation of mmap policy offset
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:11=E2=80=AFPM Nikolai Dokutovich
<ndokutovich@gmail.com> wrote:
>
> sel_mmap_policy_fault() computes the policy file offset as:
>
>     offset =3D vmf->pgoff << PAGE_SHIFT;
>
> On 32-bit kernels this shift is evaluated in 32-bit unsigned long before
> the comparison with roundup(plm->len, PAGE_SIZE).  A mapping at a file
> offset at or above 4 GiB therefore wraps to a low offset, passes the
> bounds check and maps an unrelated (low) page of the policy image instead
> of returning SIGBUS.
>
> Use a u64 offset and cast vmf->pgoff before shifting.
>
> Fixes: 845ca30fe969 ("selinux: implement mmap on /selinux/policy")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
