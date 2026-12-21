Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797869055;
	b=EVkA62t0olNY61yQOTLBmu9pgwHroAlhLaiek2PY03wI/7czES3NQfZlVEOtpw9VOak0
	 yLkgNLQ4MDrRYlwq9lcmSbh+imo9n4yazb/YESMJL4WmU/vER2fiKGsf8URxAiCgfWrRf
	 4SucjaoCJQARA9D74f1Fw6MfGVtIdAjaXmEHnl19ZKTJ7WpNfvl206V0POWXVGG5k5WyV
	 8+3STOy/thGxY4LQAM8SHobl6oufn2WGCOFGzAs7CaHjee7WFSndffpZ1tVlmAMxMIUPm
	 c9Y5CWPA8xX/Y0+Ln2628LwhFEfA6zpXfemzeY9RyhJpVb/VhX7ELLx3qX1CQ0yHZ1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4MKy7C1MbNyim6mezV2eJmFDq64qmh/fEqicnbiObfo=;
	b=Y1/hklcXBBcGShC4V+pA9uLrEsoKa52UDQU0LfACnD1sfQy/t3nHUFY+Bj42vMzRir6G
	 1DVPAWePpSMNULn+3eLLRNbrtpXbs7s5qIrIDtcq6jSGXOaZCYiRRhbfsHQ9hChEmLw7L
	 w6UVQ7BpQ+mBpJboxxPnTHM/y6nawzSZoU3/HgqtI865qO9txm+aecU7qQ2w6nqVlbwem
	 x0+6/DVRyCnQU42zi5r9p8Is5VD6K+n9YgWAEazSv1gIxnsBN4On0GNzmGRB3k516XXkn
	 mxrtiKJ1LudhjXuQDC6GMtrNsfI+YSY+joGS+Ei7AQzMT8nLaitdDhwCLpZUh+MMfcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvDEYEkv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890B9606A69C
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 16:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890B9606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uvDEYEkv
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8ed09eaa3so14562537b3.0
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 08:04:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797869053; cv=none;
        d=google.com; s=arc-20260327;
        b=kvG79reiaNvoGpWZP3bo5xPk4298o5G28ky5lrHkla35zZGARIilR91ZJxkn7F4tMf
         OzLwQ9Jhts3BzgiYliggM/egfD/HSVPITtEwNMSVKoKpnYxXIrxfjX9e2pqBlXxHaTNl
         FHSGsuV6k0bwcZfE1vO52HgVz/IIvn6R+GquTuTKMTrpfXSIu1SVsSPQXhr14+HeaBGf
         f6UgwH2fjUcvhJEf0Lx2z5btm4NIUoIAxger9JSGJ7L4S9L2IhLljJ1YtS1oC0Gd/cbY
         BW4MZiW5J49dZWyjPhVpFVcngPeWZrjPKijQ5t98BI2g4OcF8EVEqtg+MYrBFk5ycPD9
         Lvfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4MKy7C1MbNyim6mezV2eJmFDq64qmh/fEqicnbiObfo=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=eqtimzGspMH8SQuVb9ubrdWq82VR3KEJ3ovXZOa8Blp8E4GTwHbyWGhAZVuLC9R8VH
         18cPrPFRup34j6MyAYhClq9Iwm3fS9ee//EJy6haeU28iAnO6hVqQ3TQhLG5DPwOrMuG
         ce8muBEHv7u58YJyojOMdISIUNdxlqycOJcRcCyyMu2IxuCNUQ/dsYIttlgtThYFF187
         VphjjyGImdiJLdx4TQChiml8xvFbTcxpN3EAAdbNYy4fbnZKf3Bf5nkqv3jHucSx8su7
         2SGghVghqw4sZlADj8nnwtqi8EU+ym4/4mqNDxqClj8g2fjaRPCQY7vSogbJZpT6ie+t
         DDEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869053; x=1798473853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4MKy7C1MbNyim6mezV2eJmFDq64qmh/fEqicnbiObfo=;
        b=uvDEYEkv5XuykWtgup51pzE+4D6rjcFUZxSW3x6q82yPK6dA2WgKyxbc/9nXJiWTP8
         oiihERgmNakoevKzrQ7j7+VowCJUlXl/oGJPsRUWiscJBA/Vry3BAk7AhBdfUVdk1ZxB
         nXJHhizvoO1FE7Nj51Dc8NI7Ldtp23Kliomie6xHEa3n1pjaooQekaQ4fVarvXZ6zJO8
         HMCEOBEOsI93fJ1FlyBRsN/coBQzIAL/DES37ulEgu+a1J8TYRA2gyP0ry9MF5OKdtYo
         sttnAq0Nwii+N3uyPviDYQMj8SYABKv3bZRlXEYZOsSfXjE3v4EOzyLfhaLfzcoYLrrm
         VguQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869053; x=1798473853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MKy7C1MbNyim6mezV2eJmFDq64qmh/fEqicnbiObfo=;
        b=PEPtU84as6nRfcCpiY8GYVSDv/5ZzBtGMmqkUT45Z064ywzyc6e7yMraxr+XgalGkC
         zfN6gULL0xwr6OAyOvCwG6WEDNdmwIVre4ImDT+68JwX4fWocpjVI6Evqmbp3WPvWtmq
         8t+7r4AYEH/9rYZvuiE+F99r+z1lnGJ3g7uR8j1LCiCJKmKMOp2sXwRydsgH0PZ+XN61
         vgaMB+DOu7iBGADbiSIUpDIRb1xBb7KO8LG3X2OgQQpCWSDdH9PBhmbyf93U7h7PxDNw
         h9rU6bviKfkcdya6bSafZFjbblH7DNF/PKKGCsvRkGEdKZARaOa+GJLzBlZJfPVOAv0i
         57OA==
X-Gm-Message-State: AB4q+uE4wFhg1XQR61np38YsVmqB2WNIduRosWx9C1IPBo/vJm8PQcpU
	mHAGzfUHTonIkOJwGcp4NdaFACcFQIUI1/H4icYVYSQYehmDQnS2QuRpy+nypw79Fy20TLcm+Hl
	6Crtm+Mr8KnxNLcekz8OmWyVVGdapO9I=
X-Gm-Gg: AZFdTZejDiUVindY/rfLjhoiVv2Gd/rY2pJgDmE0kLpC8r4u7Tfi6s/fVMWdVUwOcJI
	7bg8MwC8aFD8MVGhO/tXOhYNclWm1e7ha2kVFU6uyZPleeJljKgEkhjFCcq6TaiCtJCeGeyoljM
	fzZC+s20SGVTX7aasz5meNfl58p3YTZC3iEwd8ORz1DNlQLc4TrVc72AWOrMd12c2bkOGLEWpnl
	b81h3aLperSZCYggeYoLWSc0Z9bDc/KZaWy4eEqIeZoJmn5p8lhB3cRDJN5WwrzEkPtKNXb2FYG
	9Xb3z/PEXpTfnU2o+H1Vo0mt7ujCJtmXKXjIaJGbXBAEu+9uMKQGysBSY6pUJ96gYo9ofyTJtDc
	z6UJWE8n/blPGjdkaREaeueOpvuvLGpNjwggl8iR8blNQubtrV8IjXWsvEIebGUn1pPQCcftHOH
	GNIhatyYVq524ZKIOsGheKbFi6S+HMBSmYlVD8vcCq3uCpA8VCiLlfXlczyLXb4Q/PWazT3nxZn
	mt40ItH
X-Received: by 2002:a05:690c:6185:b0:8b5:104f:a602 with SMTP id
 00721157ae682-8b8e4d9853bmr30099837b3.20.1797869053256; Mon, 21 Dec 2026
 08:04:13 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com> <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 21 Dec 2026 11:04:02 -0500
X-Gm-Features: Aa3M54oF-HcMMzkw7otaxtp2AsSfXmoslLqqsIp5OES6xWYClStAgBXLhqKSmiM
Message-ID: <CAEjxPJ5y5Zrr4mAKu9oV1CGB2ov0zsLTDc8fTh+w9Fe419aD2Q@mail.gmail.com>
Subject: Re: [PATCH v4 userspace 5/5] mcstrans: Support relative includes.
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:24=E2=80=AFPM <bsloane_git@owlcyberdefense.com> =
wrote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> When parsing an setrans config file, we now attempt to resolve relative
> includes relative to the location of the current configuration file.
>
> There is an unfortunate interaction with the call to
> selinux_policy_open that was introduced in cf7f7f16e92d "mcstrans: search
> fallback configuration roots for setrans.conf and secolor.conf". When
> the top-level configuration file is specified as being within the
> SELinux policy root (as happens when mcstrans is called without
> arguments), but is only present in a fallback location (such as
> /usr/lib/selinux/{POLICYNAME}/), then selinux_policy_open will open the
> file in the fallback location, while mcstrans will continue to resolve
> relative includes based on the original path at
> /etc/selinux/{POLICYNAME}.
>
> This issue only comes up for the top level configuration file. All
> nested configurations go through globbing prior to selinux_policy_open,
> and so cannot be found at the fallback location.

This isn't quite right. glob() matches names, not openability. When a
nested config exists in the primary root as a name that cannot be
opened, e.g. a dangling symlink or an unreadable file,
selinux_policy_open() falls back on ENOENT and EACCES at any depth, so
the vendor copy is opened while the code anchors its relative includes
to the nominal primary directory.

> diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans=
.conf.5
> index f63ffd0c..14563c31 100644
> --- a/mcstrans/man/man5/setrans.conf.5
> +++ b/mcstrans/man/man5/setrans.conf.5
> @@ -25,7 +25,8 @@ creates a new domain with the supplied name.
>
>  .TP
>  Include\fR
> -read and process the contents of the specified configuration file.
> +read and process the contents of the specified configuration file. Relat=
ive paths are resolved relative to the directory of the file containing the=
 include statement. However, if the top level   configuration file was read=
 from a fallback location (e.g. /usr/lib/selinux/{SELINUXTYPE}/setrans.conf=
), its relative includes are still resolved relative to the primary locatio=
n (e.g. /etc/selinux/{SELINUXTYPE}), so a file installed in a fallback loca=
tion should use absolute paths.

See feedback above and below which affects the description above.
Either anchor each file's includes to the directory that actually
supplied the open file (see selinux_policy_resolve(3)) or keep the
nominal path semantics and describe them as applying at every depth in
the commit message and the man page.

> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index 1064f9a3..60310cb9 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -953,8 +994,16 @@ int read_translations(const char *filename, process_=
trans_state *state)
>                 goto end;
>         }
>
> +       dirname_backing =3D strdup(filename);
> +       if (!dirname_backing) {
> +               log_error("read_translations: allocation error %s",
> +                         strerror(errno));
> +               goto end;
> +       }
> +
>         state->lineno =3D 0;
>         state->filename =3D filename;
> +       state->dirname =3D dirname(dirname_backing);
>
>         int fd =3D selinux_policy_open(filename, O_RDONLY);
>         if (fd < 0) {

selinux_policy_open() can fall back on ENOENT or EACCES at any depth.
In a two-root test the primary top-level file includes sub/mid*. With
a dangling or unreadable primary mid.conf the parser opened the vendor
mid.conf, but its Include=3Dleaf read the primary sub/leaf. Opening the
vendor mid.conf directly read the vendor leaf.

Please either use the path actually selected for the open to derive
dirname and the diagnostic filename at every depth or fix the
descriptions to match what the code actually does.
