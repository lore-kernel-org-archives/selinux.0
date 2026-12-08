Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763690;
	b=dXsIbC62u/1EqUA69Mpk+j2VF3GJG9PbgLWwWcWpyBFXBUZTclPe98kTO1goQTcRYaIy
	 e6BKlAOqQppBy0bkgyMuG7TSYhufciF8KFfQSMQ8VO9MD7XFTAagnOFv8/i7T07Jg/Dam
	 NfQ5JQFUoh8Fa7yOOyqTBjnVIMQK/8f/irv7/A+e+L9ZQNcT6q5qj0sBlBUZ6HHhK8pC6
	 LuMiqxCYfks7eIoiIlDwcTrhJr0GXDk3FRSXUcYaJHxCXWG/8zyL6WSa2BmhxYkDCIqpK
	 2pAYPlIDrFrDViT7cn4ygm7cIB371081PantdTbBSRZSwDrkgHSWa2yOhJLWTBjPJUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=6cs7EBaGcGA/Vi9o/YlseZ0lE4m4iOS+aYCszRGqndw=;
	b=QSOtQwREacc6hQSDPwBHj8CileWObxlZGwjInfI45IlOPSZ4kucGl2Fz6Ek88DukqZi7
	 Jk0oPfvWrBgb6Rgo8j6S+TT8o+7e/Zxx1yhgQArxM+wJuNgo3/fzCWdGIpZlubgQOsbhB
	 6wlnd+OQLfofDsgvWqOZmg7nCDdtn/zN+/6Nzs0+J2ps1ePiM0bOePMEsd8NDBqo8Ckow
	 ceHvjCczPICc20HPVhC5Lbk+MHCPrHfW41dtUnoufW7NC+pcL3Ad2cAP+JO21PaNNNsrs
	 T6/1LYUg+AdHwQ0RWEUa2nJpDsrgqTSw6yq2SBFuOh9H1LPB5LCN/XrajjWez0k8PtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnxk1qJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3A7606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 21:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3A7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bgnxk1qJ
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-675617e81f9so257917d50.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 13:01:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763689; cv=none;
        d=google.com; s=arc-20260327;
        b=Wz5vOqZmeiz9wu6qEca/J3+kbTZL7Cj3uwEeEBSIR/yr6IaeDc+RoArmYjQSHfnuqT
         3HwPH/gPG0b+gk+i0/Iin/QyZBu3eThXSqLfx59+n8Z1xZ89MwAkQAZy4I05cLVRng7Z
         QGIqu84slRVXz7mcfujrdatV7IvnbSELxe+f+wznm1ZaG6MtHzSVB6c0I6ITyHTE4M3W
         xc9zbhqIjawdwh7EuxmCCLMTZdfxl54gObXp2mdLKc0L5LpwDmZusjC6QxHKp2xjVQMm
         Bw0CesCM3EZXLwrrX8LS8y0lffkUtK/EJXuXvtEu48LX5X8BFO+jxQmOYbDnTuVw7/E3
         Jg6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6cs7EBaGcGA/Vi9o/YlseZ0lE4m4iOS+aYCszRGqndw=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=kjPO7duidEFiIRQCOyUPGWn2TbGnwswxM3uzckhSY4MfNrAPhfsOKWCpIy0kvbFnSg
         Z5xRo5v6nXgf1K3a2/ATFgYeNf8/rm/gOdXNiDTsr9y5BofpkFClXQYGu5L2FhVeIeJ2
         NnWGYlbTgKCS2zOEkugcn0XRDkAie8m9II340t8eMOJYPiG0AJ9jxp8QzIQ3LDVOddSC
         dyQRCffo5f3vHiTVRz3ts/OGC37Kiidm+dHbXQsphcX+Hy7McuvAcQMbWFFQq2vUV4BY
         pVt0QDSay7AMPSMngH37hdY10gx7itPESIk6bjD5W8ti1CBECDmJHuV+SG030lcgK/aU
         X6aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763689; x=1797368489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6cs7EBaGcGA/Vi9o/YlseZ0lE4m4iOS+aYCszRGqndw=;
        b=bgnxk1qJ8nMRVSP18p0BizwKIcPX813BNpIz03yQk9mFZn1wVjFsEtUEcC1tdOsCzG
         HuB7K0OuLTg6s/B21YB3xeKdJzSDhintG8jXoR/6I39lttPXtfa8UePSp5IfDs//WpCP
         QF+0+Xx0/QXHwwVVsBWT7Ju4EwkdzZ/3khtpExMHBWZxuAESH4g66l3lw2ekDAcbUziz
         wRckjz24OuyVOq4ddl1jdRsDjr2ubI4n4a33N8icUTnIeZOgG+EJoo7TbR9gZwtoqgfm
         XlDcKgH68SRMZC7ueEVimXuulcyp0nblH4xUoSZGwLwt3s+Txcm81hXsnFhUL5l3xxBf
         xgbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763689; x=1797368489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6cs7EBaGcGA/Vi9o/YlseZ0lE4m4iOS+aYCszRGqndw=;
        b=NEVpSfeGc8p21u5c42tGm4L6gG53SBDTfzGCy/iYqJ62rrLAE6mw6dO0rPKvLwkcpv
         bW4Hj3drruJptcpLKjYWOM5C4xDFFz/1yH03SCOvEHqNQW4XNFdw7Ge0e5eHclP4d9QC
         yn+tN0kLtAoaiTGLJYQkrmqll7yCFVAtCMHvWsjUOsVasirEpSVWjVI2W2loTpIqDPu6
         nutVWHOmGb38to5WCH5SrgTy2A7jxWOUvZEuVuY3TXSnh+w2JxrGTu6YzFLUptLw5BZl
         iey4pBIPAXt1ZNIIGBMCbJNu74Cm8y4BQS80SU14ExUyrMVCFquOI12V1EqInWSqyEE5
         HwMg==
X-Gm-Message-State: AB4q+uGwCuI8CG7qdCLYMSlA25YCNmUykFinfpPi4AdUb9HPrD6lcJz3
	bdy3uW/7Y6tlAZ5ZSAAjczfTY3Za/HJzPtP9FAqsXIYNelmqvURcp05ftZf3zu9jKgPu8tkfnoK
	dhdrMZFrqCbafpcNubekO5zpogDXuq7LvY+L1
X-Gm-Gg: AZFdTZdSVX0dY9/HZGNY10xWwZd86HSpnj/shCth+cI8CORipl5C0yXUVjNpeeo5QWf
	GSvprTxHI3L6FCxKDw8olQX46PAXpFxCK2lerPmxOhQ2eOo244aUQFgj3/Oo7ho2BaRK+WtTZgc
	cd2/RaXFny1Y2y/mI/FNaDKtaHaEfyAxZNf7zCDpDdcVOFX8jfFSvwfPHNxxuNpiIzF8mEIiE/O
	LR7gPTqFoompi91rD3N2Wbu+0bug0MaEDgAZdMaq2xeYm2vmMVNXVA5XyHfOr774MKps/zPcuu4
	xAZ9THC8WP4tUgU+1sxORs/LbFKWgZ/4p/YVkX2C4QZOE5CDVvJBXOeo+oR5QUkgDN2qgptOyk/
	cDr7wd+bMBtIcOnJFZrMKz9wbYvguQ5IIeOmLbw7pZI0LfLzYGW2xMA7cxjDrR/MgNvbRbR0lwK
	ExpTw1bBc+GU+HiVv+TcVIxWEVnKZQ9veqBx3WH632xpbUnoFWBCAq+I0wq5E=
X-Received: by 2002:a05:690e:4843:b0:67d:c29e:9446 with SMTP id
 956f58d0204a3-6802dafb0c6mr88693d50.47.1796763689300; Tue, 08 Dec 2026
 13:01:29 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208193217.31338-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208193217.31338-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 16:01:18 -0500
X-Gm-Features: Aa3M54oL5K4LeNj0-_24ZVCXUtJ59TZmfi4sgW1OgX1v8nEycDiswUpU_3yfwFQ
Message-ID: <CAEjxPJ6S-pbywgzmGXtPdBn36mK=sbR6a++arrtgydNAWZ0_KA@mail.gmail.com>
Subject: Re: [PATCH] dbus: reopen the file contexts for every restorecon
 request in selinux_server.py so labels follow the installed policy
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:32=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-DRZP5PSA
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This has been merged.
