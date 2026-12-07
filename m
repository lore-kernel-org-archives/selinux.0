Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796663728;
	b=PLhGg2BrApLc9DMFHqsnkFePmUQhzoszmaHzmY6CP6dyj/tuHKhW+isOKBJ5/xJ0eVAQ
	 wg7H+Y6lgQW5mHHa45RzdMiStQBcY8dhFBCwjLvDYY/zxMuEFhOnytjSDsW95xtDWVPw3
	 Dd3p1ZPNlwOV0toi7Pwdwl1jGVI4km2Vn3D1JiO3E86VYseiuAzcEL7YL+JU7ixRGnBfs
	 P0O/9mxIYZJYiLA4lar67GsSD1qyR50mjpKOATs3002IDz424OQkuEl+vK8d5VaOXukSr
	 0d3BXCwhEmOJDiWXxjaQmiCUwrKdEaWQcMVLetAvvntD+xXCGkus1/Pa+ykhFP6rv3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FYeOGHUpfJ+6pxFCG/9uMTXTRL6SNO0z8XEwPRRRC0M=;
	b=HM7Y1pADypvt3Uq7/T29K7ENku0cosGT8uIiGTakm/5AoqqWdpdYWsg44DkMe4vZQ6LB
	 f6Rv4/HMYIpjlJj3KXgYCdAdYxAz1h6ygN7V/9cUFJDvtClt9bvfsFqUP8RtDpJmVw0Uf
	 RzsnscQpH/786oLy4g+6D2nKiY6z38sZp6ZVMJiqabO5Fczh4ZXuvKp2ABDI4gwTRf9EI
	 LoF7kX1TlMSlnjszr12hVGObPEynbJBiLx98WfHmQUH2vud1A6yV/Nt5NYmmnrj2W5hkq
	 Wf/UQifxzNF1QdogokLWVaZgHWl2KzJFBoQIiUEgKz/qT+l+UbD/s3JFl8u5pZi27Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A10hYoqS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64107606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64107606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A10hYoqS
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67be9601f31so2797388d50.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:15:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796663727; cv=none;
        d=google.com; s=arc-20260327;
        b=e6RLixzGuB9gj00CQxSG/GIcmDcOnGL+uinDo0wbSuNABvBCWj2zS7ANHrWGqn3uLR
         ox6cWNq5elJaJr6qNMVxW+HDaQ1k7Mf+ur5e2kz9gEHQtn6UMIhAESV083Yzf97HS3XA
         B9Ha1pe1GwRBZFVTy84yvkyarzXUd9SmhxvROLfmpTbiu73RsIjBIyxFxy0IRW86kKbg
         87swi1wRZ+9l/JAYcBtxMPVePq3d9PZkuI3fMmG+VnSxAdKjGA8AsyDVPmE4sqKoAnpJ
         5UFBYY3k3dah6v0qyleF+QuhE4HxSXePn3AmMa2Iw9cSQyRQcKYBqE90lIEy+geEhcqg
         FLow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYeOGHUpfJ+6pxFCG/9uMTXTRL6SNO0z8XEwPRRRC0M=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=QXGJsPN9zyPGEgkEXoykeTXkI//Ux3I1W0XYsDVGzHGi4FonDib44sTKS5n3OH2i11
         LuwaAIXdwdb0+V2kvXT2TA9+0VU796Q/dODqlbNyy6+wTAY7XrOgivJVPs/igl5ed+um
         ImLshyQKVOYl4CELvFLozlZOLS47lUNt1d5dYcg+qJI/nD3FAf1vLJuTxQ0s/48bRJwm
         Ec9SQ9jSHUtGBJtpyAq40GBTx/r1m+QWYVe7xnc3BtaT/h0nYndhIbcIq5UJxtcTx4qu
         JmdJFjzUR/1auqiRd5oP5AWFsG5b9xVuIhYH+faABI86f8xF9QAYkdvCVlnrrwHsCMqh
         R/zQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663727; x=1797268527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYeOGHUpfJ+6pxFCG/9uMTXTRL6SNO0z8XEwPRRRC0M=;
        b=A10hYoqSqrPB4Vw9gPYuE6ar2e6AdcjC6QcB6aQZBqO4AQZw/JFzJS9auCGP4zPDaU
         XbLTt06B7keR5hBTFTr8wn2zkgwjhiaBj85232FkSNdKn8kmWQbRpGnwwBkwGguTF3gk
         jwx/grOaXFHrtuG8lg2BgRofk8chptSgJi4wZdQ2tTzAJLViiv7dxF1sE3CDxqDOpnPV
         DWj4c5LBhD3c7zL0Hgm0xRbiJC+/DuLlcZRG/eRLAxNUqWUxBQTP0j/rUfcoPJ0Yzcaf
         TLKB/bmtVp6GEGv6dchYPqwrV/27kV1yU1adqaKhoERSKHscdTkVeHOY/2sSiGau1W02
         1d/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663727; x=1797268527;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYeOGHUpfJ+6pxFCG/9uMTXTRL6SNO0z8XEwPRRRC0M=;
        b=VwtNkDAZwyiQLc+q3FjBbT8EGxyiy6IFWi9f57qyGSCxecTAX/amfj10HP2ZnoCNXG
         9Gb8kkoSGFjsAbZhvYdIaAzN+ncvn0psvDk367T5sBBaRMHA0kRCGlkK9pV0HNNoVZq6
         o0zw/ENW9WDvsKmm/mRM4d/THkUds2WcxIKy+lA+I8KG5WhhTAB6rGLtvy479rOS7WGQ
         UTrf/3sw+X7CvX2uaAt59ZzWiqIxGCPBLZlBDQNRKoJQTK0gPMg90FH5k1ttthbZq3C/
         a3E9Mo+pxvvRLTH0jiPRyoQ2kakJrXRT9y9Q9k7M0nRJepbEqxFXulsEdguB8Hzkj1zz
         103Q==
X-Gm-Message-State: AB4q+uHGwHd5n7FMKs8q2RCCX+bZgsQ/Ouvyrn3MUJdt1FP08tQdIuv+
	o68bNAaRAXEFz29rWYQUIm22pagIooD9TWYbWxSkMbo/Uq0MwkgUDIODb6cdsC0iRJv0sJQEY3G
	CZV5qfR5XRq4pVulPwKcUlKdLoVkCHTCcqrZD
X-Gm-Gg: AZFdTZfcXiZglyOwCP6IpQodJ+42l7taD49GhRERcJBRl0ekSLTv/8Kl+zo1oBWsM2g
	l4NDA44ZY+uN2OaDRQzRh8EYjVMDmiznQWB3VpdsDsogcEN77Z5EYOgKqMVvFdVAn3kp/bRTXZM
	OHs/VYH+LU8uHZ1hcIyA3tzFjKcGKwhujx7fQ3Wfn7Wr/xZBieiJOBSNC2jvqy6NznuE+ICiGBW
	C0i8BFA6PIyizESHziAK8W7MN1G1xJAfKBhRdnqyk5FxRde2UMs2omPXovUFcVGXPX/hI5lIo5+
	SScKt2YFQxUJQxAlUNO5qRNoXk2C6Yklw6cAZNjddpSMSd/jaNn6TjNIymZW/QbmiIORK7dlCQT
	/Z42bFhi0Tac+BlMkatGpPSXSwCPnu/IYdYAxVGwklLdzPCnCLO+7V2KJh+2nNTYzq44O0+6Xry
	XUpv6qveWLDGpFNWnDKFHxF23NJaU2FCQZuW6L3G3MdNeXEcjCCIX6OZHVyw==
X-Received: by 2002:a05:690e:4885:20b0:67d:e36c:6bee with SMTP id
 956f58d0204a3-67f6ecabd7dmr2472219d50.51.1796663727439; Mon, 07 Dec 2026
 09:15:27 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com> <20261204222139.1488541-2-vmojzis@redhat.com>
In-Reply-To: <20261204222139.1488541-2-vmojzis@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 12:15:16 -0500
X-Gm-Features: Aa3M54oEPAFU1Cu9LYjkwIjpOB5vJ7NynQw0Xi8_kUT-yYf-jf5N3sf9j0TcqA0
Message-ID: <CAEjxPJ4Vu1TwUcfYjV-WDJLasbO71k8LQ3y=0aStNohGV+xOaA@mail.gmail.com>
Subject: Re: [PATCH 1/3] libsepol: resolve type aliases by their last
 declaring block
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com> wrot=
e:
>
> is_id_enabled() checks the enabled block's declared bitmap to decide
> whether a type is available.  That works for types and attributes, which
> may be declared more than once and are made available by any enabled
> declaring block.
>
> An alias is different: it cannot be declared more than once, not even
> with --multiple-decls, and its declaring block is kept at the end of the
> scope list.  The only bit the current alias lookup finds in the declared
> bitmap belongs to the primary type, set by add_aliases_to_type() when it
> passes the primary's value to declare_symbol().  That records the
> typealias statement as a declaration of its primary, which is wrong: it
> lets a block satisfy its own requirement on the primary type even though
> no enabled block declares it.
>
> Resolve aliases by checking the last block in the scope list, the
> pre-5db3451844f4 behavior still used for classes, bools, sensitivities,
> and categories.  Also stop recording aliases in the declared bitmap in
> declare_symbol(), so a typealias statement no longer masquerades as a
> declaration of the aliased symbol.  symtab_insert() keeps the declaring
> block behind the blocks that require it, so the last-block rule holds for
> the required-before-declared case.
>
> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling =
types")
> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> Co-authored-by: DeepSeek V4.1 Flash

See the alternative patch series from the oss-scanner-provided bug
fixes related to this bug.
