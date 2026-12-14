Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274288;
	b=DwCsl1RRb7Jkd1je6JoG/pWtD+RxT8mGzeNBKgz4Foz1rLZnJdmNN9x8YXWCTB0ybUjq
	 LM+Ui7m+YhVU/LxZ6QgOSNNTnZdmsO/rVSR86t83oSR24uaHCU/TXIOeHnMbgLocdgMLc
	 8o5ctKXm1Cd8DK4vd6MMVxciQ8sRoudNduVhaVrhOS4KzO44J/oaNtzCbswowgcrpCms5
	 syJ+XmCk9iuO/WZZ/GRKhbkl3p8CO6x0DPaslemB53klHgt3LKUzB50wRm0D20be3osHc
	 XMqkS+UM18S/CYAH3NBocB7Oo4CZWdkcDyL/DJrd2t3SFHz13y+yZWpnzz/i13aDIfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=f+uywEabnblqALqctmQgB4DM79lrWPI/k83TR1gezXY=;
	b=fVN7POxQ88XTRTsVnPH4oRbOsQfExyGNcYpAfqiYLm4P8WXMgcC5vODB1xlFEyEl8ZVD
	 WCriHuquU7UxrTqadQ9R8RxsHcKXSIdrpdb4ba+3TZe8qn8tm9GCHb8vK+8odavTlBpvi
	 sofrzU8TDchW+7I21PoA6jLeCMVeEwKFeRdYf5jYrxFDDusn7zyfVXXYShK12UXArh3cU
	 ynCrQyGi3PUM6LyuIdoSq/xZ9tWn+zo03aoWprGGr821mp8wlyc8wFf5/b7D5b68eWN86
	 /Aen719QLltM83smeugqO7SvjWFmtPjzkftWQOJ291MftH3bERv1gBeTAuBujddDHjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IhRVK4K/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5909606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5909606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhRVK4K/
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4c685c751so29819377b3.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:51:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274287; cv=none;
        d=google.com; s=arc-20260327;
        b=stVgEKLJPhwOihrMxswHx5LTbtgUJVmM7ckFeaY0MIEl4g5TKwq5YOfGE8eerE9ofb
         hMFrmVqX0ao46afg5HCa7p6siMRs5uRa7G6ImAxuQfyeAdYhwNHimaViDKV8lYWakp9k
         ehNl6b4p+ovtSwSN5ccxpGKJI6Q0p0u9OHjUC+fM6HtN5XvqwMjW4DU5LiPOsQdg+ft1
         x/XYOGaem4/m46PfIDuIPjtzlYu6BwULCYw+zzLUJrjZQPeXpzGc0xO696UGcJnvDNia
         kyaJ3FL2dgjMu2/lvXelsu0yfbB+ONd5CbuWFFiI+4HeDwyDIZ177R1dhuaIV/lCm5Rr
         aq+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=f+uywEabnblqALqctmQgB4DM79lrWPI/k83TR1gezXY=;
        fh=RcyhkT9k9VItRxb93ZSRgx2TNVx4TSNFo9BUEOXiros=;
        b=h4yypEw8hBEDlENfNJc7RnwayF6QE8HeVnsrL3WcNtULMaW3/5PUrQGqrf+Bg2jzgQ
         gehy00RAo7SOkx+SkBWm5tGs0oGC6bL10qggSIZErFt8bF8XyrjnzwKYMunvPWAh9AuH
         w7vG0IfjPaFOKpB6iGUwEF50/Vfm0PzNVrpcwhW+/Tl6RMRYtxvmrdqiyK65kahW/fHk
         Yb03ysTwJw7EyOchJmM7Bwqtvw3bGXs8gz3nQ1wll4h9aHUIViWuXvLDuS0GMjF+L5i7
         g2zoVU9nmfD0wC3tW4y5i1dX2Fy2OZAwEf1gEbKXh+S57vzeJcZY5n3PtNwPYoosqLia
         Prhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274287; x=1797879087; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+uywEabnblqALqctmQgB4DM79lrWPI/k83TR1gezXY=;
        b=IhRVK4K/ZAIG7j8G+bWzyCSMMu1GZS3vTXdfoYmfp96Up2bgKJV6RMTlZzT+4GDI9Y
         RYCynDhr65sMN52dd7OZJUuENYNBs5KRWoedXqRmF5FRI0n5nnnIN9nFaDs7imFptrYG
         tI6T+QAyYI7Nse6slhRmIod//uWZf+5m8Ug7bthUEYOfhfvpcQaO37tFHE2aeHTtpPma
         j3EInL0a2lu3+Axi4cG+7iRItFYCDZFF1F2bMdJ0/bcdjqSBiBJdS567lplkmnCxWTVC
         HECKIFApB7j6MD6UXdeGUl5sebZTDiIKGKGe31ccGVTTyUW06cvuxlCxa9BkwlJHsxog
         ADWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274287; x=1797879087;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+uywEabnblqALqctmQgB4DM79lrWPI/k83TR1gezXY=;
        b=VoqY1Dhpl9MKd2zg0lVKmODvycNOHnmbCqN8G7X9eU5zEo256KjE72LFpmAoO8ukBN
         eu8ecmaIH/2AkTSQqdwWDe2YwHK8Iu+KR8R4p6usCFxqK/v3bfSmZS9X5tTA2hLOWFPp
         2bCvwc8oZFEnTg6eTIfqxd8lCt3D50Wo3AMD6hPr7CD9kKe1wW9/kvsayVfiabIfq+ki
         9Qi/ac5qRpOfmLjwlEFhvece263x/iKuVw8Xo2j5OphNFoyWZxIjF4WkUogCBTb0mfIi
         eiLyem4CHu9DfZ/NG9YlPWPJ4Vey5ABeDzRkseOrd0oI6clXrjaAL3b6bDZB1h4xpWU0
         Xezw==
X-Gm-Message-State: AB4q+uHrKEH/+vmckm88H4SxVJK16lv69ILNvzJmlOgeDBgafqFCOTIF
	Ej8oLMZsywC1wUwbzcYjtaG/fUHyQilSXSaiykIp1bBdWauWMChh5vYsxfzisQZ+FQxUjuVPFH/
	6F7T04DxDYUfpPPzLmUVr9PCYBOo9YXo=
X-Gm-Gg: AZFdTZf8CGJ2uoSUjvoHsuCfwtHFGlcfi1pxKoxNunB7ufBMvUsoJkq5zRGSmU+2LhF
	1fNJpzOR640j7aX0k8qBg5WxHzPejRHaGnf8m331oWOOHtKSlaeoibkCC7bOjqm8VCPXGUcIRhN
	AJVPK/eCC3qq6C77sqZ0I7SnH6y7wgxahlACr1x3KWuhd8PaPla6/f+CqAo3JqIMxpTBWSyjSrv
	2XC1ULbu6vwIWmjzHhovZ1guIuNu2sY9Tmdliu3AmOnscmf0BmUj0odBBC/zhcNMSUDmmmz10we
	QhtFoTUgKxkyy7djnx3rk6CnwPvrYkAZWD7bv2bdenTA9SX6cU65oYXzu49RHQwJU6XJm0CLBON
	Bcc5T6nN34zQfrgr4tKDNQlEAn5ieCTD+DGT+kMrcmeSijUex6zgPnWA+T42UuAmPNBVvovJY9H
	k4oRUlNtoiXRvzGDpZ8AuUw9D8zRbjZDIlQcBmt1LnwvYgS8qIsC5rCvYsx/XbjsmFBjN5anw9S
	bs8LLyR
X-Received: by 2002:a05:690c:e3c2:b0:8b3:2d65:2c83 with SMTP id
 00721157ae682-8b7775f79famr28260277b3.17.1797274286623; Mon, 14 Dec 2026
 10:51:26 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179726285193.1837000.7501490325389337581@gmail.com> <CAEjxPJ4SaiiwfDZfnd-oieFTD6vnnp2ty0rUn=tELHhD7x1CZQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ4SaiiwfDZfnd-oieFTD6vnnp2ty0rUn=tELHhD7x1CZQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:51:15 -0500
X-Gm-Features: Aa3M54qrXLWz4SX8WPdE7GCAgubetYzSkVE0xCfjab0CcsYuCFWbO91E9UIO4TA
Message-ID: <CAEjxPJ50vnGi8RLLoYrNSPK_kLP82LdYDenu1t81Lxe5vvZjZw@mail.gmail.com>
Subject: Re: [PATCH] libselinux: wrap glibc IEEE128 asprintf and time64 fstat
 redirects in tests
To: Viktor Pashaiev <w.paszajew@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:51=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Mon, Dec 14, 2026 at 10:42=E2=80=AFAM Viktor Pashaiev <w.paszajew@gmai=
l.com> wrote:
> >
> > On ppc64el (-mabi=3Dieeelongdouble), glibc redirects asprintf/__asprint=
f_chk
> > to __asprintfieee128/__asprintf_chkieee128, bypassing test-label-init-o=
om.
> > On 32-bit targets with _TIME_BITS=3D64 (e.g. armhf), glibc redirects
> > fstat/fstat64 to __fstat64_time64, bypassing test-restorecon-errno and
> > test-restorecon-xdev.
> >
> > Wrap those redirected symbols in tests/Makefile and the corresponding
> > tests, and call __real___fstat64_time64 in test_restorecon_xdev.c when
> > time64 redirects are active. Verified on amd64, arm64, armhf, ppc64el,
> > and s390x.
> >
> > Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>
>
> I had to run make format on top to fix up formatting issues but can
> fix it on merge.
>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged with the formatting fixed and
https://lore.kernel.org/selinux/20261214175951.190153-1-stephen.smalley.wor=
k@gmail.com/
on top.
