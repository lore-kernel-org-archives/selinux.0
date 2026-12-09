Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796840912;
	b=YIAYgnX8sljFNHQqvA9mZHgJ+/MjH+sMN+qOIJYFgChESeE5dGITDdQCni7aFeDsYRYA
	 VE3LQ8IwKSPVO8qPCIKukLzkZTC197//6TPMq6CP3Y3l9yf2/9xwWD45BwLBakw9aM3NN
	 JqUJZEjVs36Q+Q5uhvYyOVo1cK/jeFEXNsi/UZpGy+kYJvjhih+FK7mbl46GteqLa11I5
	 BYAQd274SSTYCDUXIQWeG3FrdlRRTIozWHVs427GEF2JD4om8OdhxpfGN4ozEvA3PpUDS
	 Y9kQ3fsLbwmt6MS2KCayb0RRh+PWGDssx/iZbyB+/zhTUPHIruI1ZYCrZAyvf+zSjXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2rhMtbohtfGS4LRRZvotnsFfZ2jlXYG3KnEO3KwXchE=;
	b=1hFiLymnCoC62Pta8fOm6XvjUH1Z9fWe26DEPY8JW896yYZ5xfkxWk57SI2HNNXfTCMx
	 aMffQe1D2tBPgio2pzj7qKaeTjawNB1QS1OyePvbcGNN9EPRr83oUHDA7R4OBEv5nSpKT
	 xGPpAv1eSndaxOoIesuZgzDvwhU7UEjRToQ1RvmApsSjBH9a8VjQkXWrcco7x794nkksL
	 vBRmCdRnk8BCfKerVYv4y9nDWyWldhxr44ACeE0D4e+nf5txWG4BbT2Ha4EDebdm300hY
	 82YmXZPhdK8pqWqpK9bZTQ2om6Fi0lHYHW60+Nt6pY6LCHRxY1Zg+0Ppiyl+VuAwstQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+yTSwxQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E068A606A31A
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 18:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E068A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+yTSwxQ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1273108d50.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 10:28:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796840911; cv=none;
        d=google.com; s=arc-20260327;
        b=UqigyByTs63pVCzo6ZWztikD8/AJrAq3xaeXy1wv1ILZn4w+hb//I+o/VMS2ygyAPw
         cgOGYm28Dyt8yP5A6wqUFsz0pV2DLE+zqlU4YDKBLY41+cxBg3pl7o8x/8xr/mEvHE/R
         A91E0eCWk1jaaPbR3OYTwHVKSi9fi5gMgXVutnqhSj9BeTFmH03hET7H6CPy2rEzmlf3
         vwBTmCsuVns+j6PTr6YW2bhO1x7mUAVYi0Y+dd3x6UOL2qu/PZS2vTmIf3EQ7G1/h/tV
         X7k8ankqy5iL4fA72FpazJ0KAdS9FBNVLPlM3F1orR9YbTlng+8fkbzoWk39uzvY3R2h
         tffw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2rhMtbohtfGS4LRRZvotnsFfZ2jlXYG3KnEO3KwXchE=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=rNWXwi49a3qWdJjeiu2P1h4GTMkjbcCndw9+rG4Vj0w/OQnF8ku3WkXBZAdiCKpq1e
         Qox4u+qIEHQonV3cvHw5FxkivRgWcVpZF4S7KioeJ0Rs3SwQN6+yhLQ/avIBVO7WAnsP
         YBG0JJQLBQ3mxjTGF7dOWE9CENa+Sbk+GaQr0l1B66bP8542vX+OLkIecekc+BeiSjbJ
         UiKvN0ZLRK4VODOFlchtkCO5tyorOgPWVoMMqYtCA/mzD0LL1jF5YN6Y18AuoAY33nHq
         5WxubPUYnkI3WbgOs0CCShg3Kp/9JxS2O+0G+OsEqiSetN9alaxO36WA4C9GhY0+OJTs
         9+jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840911; x=1797445711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2rhMtbohtfGS4LRRZvotnsFfZ2jlXYG3KnEO3KwXchE=;
        b=e+yTSwxQzK/DgOSIgC08NJFMWyN1g9nwFxn+OgSPFbtms4DwwdB3WR6KEuRRTbh2ks
         /g+a5E9lPoEOPX84wJIPhb9cx9OP++fNrg3PW7UCijMWDKp64dL4znHF0iNrIlUK1r2/
         MsE+BhGaGQMpFbyBkrZTDAHmCPfrfOB7wwdHkxegik/153d845D4bB6VFItV9ZsARKCw
         L0LnQS4+jJXMmD1v0JOcMer8D2I9E/Z0f/li3vGCR8iMVPD3BtrB8hVBIAoftEfg+oi5
         q1Y0Lg2sbKBAVVWIfka37WOmQfArYUybTpfop1BGZcgUDJ4Pn+h6zM8j6MR2bMLNDtkY
         Ggqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840911; x=1797445711;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2rhMtbohtfGS4LRRZvotnsFfZ2jlXYG3KnEO3KwXchE=;
        b=D7OWhQp0Av4je/zg+FK490vn5khir0aT9x5I7ls/BnciP8ebnh4vXQvhIA5Er+37Pw
         H9ujwYezn4cFmkae69+0vbMc22LA+ExCGKU2E45vVuV7Ag9ORakN1x5AbB3V7UOeb7SU
         gjmadikdszLdX6A+F5Ie0pxOCTVOBfpIxYR9PHqC/cmMqH7Nn8ea/p85o/Anxhnw9m5C
         +eqaruUl0915dhWq91h4uIel0GuNyhjwpL6ZTo5cAF/u9Q0xdIfHMZYllP0T13814MWE
         dYqw4SP1mGo+CI8dd0xh9cdEvUKevkBGE+5y98K1EAepHkWvxO5jK0/1wr3DeNbv+E7K
         ErhQ==
X-Gm-Message-State: APuU4Z/z5EUIHjAJVdOI4FUzW/XzFICJ74xzAHl0QbBAXMTLdR87jAOV
	ug31hHiX03CXGZDTda1BxkubQYwjxCVbuoLcfPK371fZ7Gzm8p4Byw/WtT+ZYGfcjx2Qb7+RRtw
	0albUkfD4vobQ8LbKF/TDyrhBgO8craBa+zmI
X-Gm-Gg: AZFdTZfazD75tgI3aBPCpC2vWjhRWOt1WskTeztODcVmzmUypo5dcZ3r7ZCRPb0OoIF
	Auhfb28nHrb3kAvPZzrApb3yTce9qI2hbXw4dMAFkre+N6OF6St9+DAzIJOwwYNqt2IDI43Dyjx
	j6UUKnHlE5JftsPRQR8o2H8UoV6XbGmy8lHgkv3q+Cre3hIh3Si39FEqr2KEdl+eK2lb5e1gzpD
	EA5r3dB6Qs0RUq1Bt7rbzSZ851Kw3vBCGK3hd2QLVp85SJRKZA+sUOhfri2eEUNZ4nzjBTva5cI
	6BfdJqzPFLe4bFDSnKNW7JwOQ11IpMApKMqBKYoOK+CT1dsyp4zAL4YafMEBfX/wbj5jgDj7jFm
	Ma0diCzwnQnk+4iR19+brJWF0qxO3SaR1LNuBtQzSgyvWBAC3wABj03SxDvchv3zwP/PLamugsq
	VROYFcWJwFUJap4meKVfK07F3nVyBfoYZ5jKSZCipjBdqPrqyrcHMjlzzkRw==
X-Received: by 2002:a05:690e:140d:b0:67d:d775:3321 with SMTP id
 956f58d0204a3-6802db7c09dmr1553879d50.135.1796840910800; Wed, 09 Dec 2026
 10:28:30 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209161347.18171-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261209161347.18171-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 13:28:20 -0500
X-Gm-Features: Aa3M54oDFZ1ppiRzUrhjg29KQ6oWqORHp7Bw6XsGIMrDbyQIT-WIIx1BLjvNBOM
Message-ID: <CAEjxPJ4ctYKjb=2Tc1WUrG5=7mnYb+K86t57q7D2G0ywfG7FjQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] python/audit2allow: open the -i log with newline='\n'
 so a carriage return inside an audit record no longer starts a new record
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:14=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-DX9YTAHJ
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
