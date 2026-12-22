Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955918;
	b=lXD38Wc7QdQ3QsJkEND0gvsr/kXs1gzvZkcOkvgAuDaJ1k8xQuD4RA/KyhioymbKox+R
	 j2DX/uIGGomeaTMktFxz2YER9zA2F7pUlipzGHqrGkbZZwWSMzJ9IG2UmFEitXzRJ80mB
	 0MasnnWOiFZCNNOJTS/5Q4+0Ss8N2QfNyY+ae9PsuCJalrs963r7l7//qwOvTVfpDTUA4
	 qWmtTVmFV16VyXmx1sfuweYK9KuL3xytHQx0f1ebcB5kQGeQIxlK/Gjutck8LiZW74njY
	 f6tnhWz2WgsU0E+cKEHsx5jIbK6xPSa12aa8+fGmDgU0xw16jfkMRCNdMLfQvml8b4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=+8rQsLlpy7a4q3AstW4vW0XLWkzts2kZkDSXljKTByY=;
	b=zisvZUVs/74IUJwf1eQ/QYYo06E0jl10lcybsTQwYOPfvdRweeV/7e6joiM0P7PCqYAs
	 ObCCLSnOO7yHYyA2ONGLVe9biSQ/w0EZONymm1+jHbaHEAFmjOI0qLWBrb1A1w/63JgR3
	 6BM4tGg0VpJZ0czNZ4EHAi0jD+8CjfloMB6MPka9JDQ8/Rh4BmARGhk482tsQ+2Grhhu2
	 SHwWH2k155M/0XZbYdCzuzYOfKpuCzdKgMGj7GbwZZJ/PbbaNF2ag81GbOtsOPUs8wc/j
	 ynQaSkRjcTAdLhAbywkng16Kglkvg6qv7qnHoeZza4jj+sUnF5ovwl83NADTgrSv3Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRisKT6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB1E606A686
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 16:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB1E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fRisKT6P
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8f0a24ec2so9016267b3.2
        for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 08:11:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955917; cv=none;
        d=google.com; s=arc-20260327;
        b=Ixz2ySvp6o7S5gx+55E9qCawWOWGI5/MRiq69QDNpmaNu/+ES71Y1ndy5CFv0wQrsn
         8eDFu8OFHj5bQaQ/5wgQimgRNSgfqqVAxfGpb3bCO2AvyQosQ9vbyS+52JPaiNrGCxUC
         Gi+KRyLDHGjpySUEfV3i9nISHpv3bIBxz3HtQfG4OZtJGBLImB13WsNsTamZy9jLQagg
         8fPo4wlIHcxWExvCnw4P5p2F9TgYd53YYO84Gvc1QwYW9CTsv7mhoeyMsQkPSEnAyB/Z
         GsB81PyZsPAjOnmWc2wGzuiGJHHRPbKulr0dIY7hZHyr1h1b/Wgq718IR92uXmQUTKcf
         BUtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+8rQsLlpy7a4q3AstW4vW0XLWkzts2kZkDSXljKTByY=;
        fh=8UTe8aaXoMulMWhQ5IJNfPVhC5R8CDXWkorWGY9dqxI=;
        b=dI2DEACzZbkwK7H2fgAMPUDnxO7n7D0J3qAYmYhL5fW35fuhBsenvqkFYT25/ypgLf
         sl7QhMS2hVUTdXzBlFzusm7B/3vWU6W8ycGnnMAitloHn+eyAULQd3iZx5UpI0r110Cf
         fqEHd7AQhMGbQ+FmaTuHFX6cDt4gF5W7E7YyYs9foOkVrnpEEK+59URWIYgDm3e2351X
         K4dlBPRIfH4EPK46eoDDSK55LBPbwUvesgbRYgNvAaF3+7JHxYMQ5vmE/jXUIHOSdzkG
         DL24PnYi00X8M9zWvEihHKcusS4EgcBUNf+3sqnyYAWRsx0LfGNMo30tfJnKGkV54FbK
         /WIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955917; x=1798560717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+8rQsLlpy7a4q3AstW4vW0XLWkzts2kZkDSXljKTByY=;
        b=fRisKT6PdwQFq7qNxDlSVHE0tUbhISNfOKmEKE6JevCIKrod1LeX8PeDkuhaVP924o
         CF8b1BRMIxJZhCR6SLG5Ydl8hOw7F5C/wNhQjC8DPk+4eAUXAB3990ZBq+mPu08Brk28
         JM+KhB1G9IGOh+jRh35SQd8L6WwMdmawevfTRyZ3rHR1DOopyj+hc0uno8NHCyZoIT8d
         p7Zmtj7QwbLoI+nbw0LHsH49WCBawflUXqaPQ+gkqG0TZhzyXIOExKcsGtH9rVbR2tO+
         jovjzCtmO/qrmuRu+f5oZZxrOi8xqqkNjHK+WmtEyKQDI7nx0X/wvbI43qeCbj7bQzkI
         RCLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955917; x=1798560717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8rQsLlpy7a4q3AstW4vW0XLWkzts2kZkDSXljKTByY=;
        b=Kpw1BNjLvocHGl7yAmrroupk2kcFxx46Br4ON6fZtB4rzZ6LuPz3BdukXwJ+BQdAfV
         Rm53qPgeJNwnLDpuoHiaB/JT0WOa10W+6pIwIDyL/e5jcEi02Cin7ZuQLTYiQy3h3ure
         eBgfRI4KK73kgDDsdrK+lw59jSim+rPU6/OVFHS6FWf4LEvz2Ei8GPN34KWxEn9YNDde
         GTlWAaRoE1hOqWVNqUeHaQjE6riEAPiowu199X623hH8fjdiARj0WvjtW9hJUnfaIdsP
         H8RVKfyFyAj/2LE+tTh/tAfJSXJfwEOhTLh/SKQmDAu9qBskdWNTF6QOn9mDB/L6spaZ
         MVIg==
X-Gm-Message-State: AB4q+uFrfH/IwxWadx+WjlMsE3fFRgJ/pn+hURgoLbSzLCLbok/uwBFU
	DTODps97T0Yh9l3jEavrOaYmvylZoUSNS6giD3XIA4eDBI7rDatMjuGnFLc/vrV4KwEN/7pE9rn
	+AwdTZXZkAKqUXNc5KaZt9/bwMSr9yUM=
X-Gm-Gg: AZFdTZdhY5BnhwzOfolGRCL66e9adWzGw/+2UjNeZytlBHhmt5IlCh+1MgiFYLj88GZ
	Y85dZ4OdbZ6SJgWsQ9XtnVHAZ34TNp96UUdEm0KzO4vcyiNU9bVnGE0NzO1IP8skaVpenVdjt/t
	puL4jcSpm2vEAoTRk6qSxnnhrTfvtrcl5c5Bz7CbWOJqR15K7LSfbJsgHYmETPi53Beq+1dexzt
	3OYux+YuGNVF9AoRGD8l8STEErILKjFP14MF4iU5c2T4aNT0HlAnph1DCMhIQ1AbO4QCubYuIUg
	xW8A4ABmrJPoP53QDHJpvatl89d6EI+hI2f5qhXFdhJ0qDcwNKmX6i3DKGQuKEE0sTF/MHeGddb
	uI3SQjDZ6OW3kL1krqmz2pFQiyG+KiLC2EzkxoUqUgsaknzGqmOZyXIyptlBpWsV1B1Gh9MhuZ3
	LKrow6cg1PzYWvkPff2oR/QubTCGKpbU7rjiIrQW7FpUgR75DIOYakl9J1qlK6Mfw+n5b8I8Xir
	IUUMfUu
X-Received: by 2002:a05:690c:f03:b0:8b3:90db:a822 with SMTP id
 00721157ae682-8b9192d3fa5mr7910797b3.50.1797955917170; Tue, 22 Dec 2026
 08:11:57 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222155546.1767389-1-cahu@suse.de>
In-Reply-To: <20261222155546.1767389-1-cahu@suse.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 22 Dec 2026 11:11:46 -0500
X-Gm-Features: Aa3M54oRkkX-CO4LVWpzNfcMzrcW5pxvAMvwaN1WETel-nzzB3iq0GSfzr8_oTg
Message-ID: <CAEjxPJ4k9ivDPv2vsaLRQ+5N+DTEFnj6b4e4umr5UPO=dZCC7A@mail.gmail.com>
Subject: Re: [PATCH v2] python/semanage: reject an equivalence with a '*' that
 is not a whole component (bsc#1297098)
To: Cathy Hu <cahu@suse.de>
Cc: selinux@vger.kernel.org, selinux@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:56=E2=80=AFAM Cathy Hu <cahu@suse.de> wrote:
>
> semanage fcontext -a -e accepts a regular expression as the source,
> e.g.
>
>     semanage fcontext -a -e /srv/x '/opt/selinux(/.*)?'
>
> and writes it to file_contexts.subs. Since libselinux and libsemanage
> support '*' as a whole-component wildcard in substitution sources, they
> reject such an entry and fail to load the file: the commit fails in
> genhomedircon, but the entry stays in file_contexts.subs, and from then
> on selabel_open() fails for every caller, so rpm aborts every
> transaction and restorecon and matchpathcon fail as well. With
> "disable-genhomedircon =3D true" in semanage.conf nothing in the commit
> reads the file, so semanage even exits with status 0 and the failure
> only shows up afterwards.
>
> Equivalences take paths, as semanage-fcontext(8) says. Reject a '*'
> that is not a whole path component, the only form of wildcard
> libselinux supports, before anything is written.
>
> See bugreport: https://bugzilla.suse.com/show_bug.cgi?id=3D1297098
>
> Fixes: 3340da21a789 ("libselinux: allow a '*' wildcard in file_contexts.s=
ubs_dist/.subs")
> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Cathy Hu <cahu@suse.de>
> Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>

Thanks, applied.
