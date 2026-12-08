Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763590;
	b=hmHo6eGfVa5259/k4xeeFF/jdFUTS/t+L6SE9FPRwAyc/zre2ohX/7OTwC4Qo6Qeh8kr
	 eFsquLpp6skxTxdZatm8NA7wT5EwDM2P3QZ45n5iQvb9c0k8SoGa1nb23pcxw7drx2KLc
	 WDHBHsxdc4WP/MIN5djPOJb4IhkTiKokmdsZrnRON2pNBU7Xr11wCi3j2rJadkNAZLbbo
	 9/CK2LILu0SmmHjRdgsjAJX0anEqIOBrSIZMjgx7OpZMPgHnHtcCJrj05eG6BkATm+L1z
	 SwjdV9La9VumhuazmpuUYvqMcTT7FMU2cO/q5F6n5Ql4FkCXqHcCjZzvTqlzBgKKJcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=N59Ety0VjZ0rMVzshu4OZ8ZYKiHows+TytgwcRKY36I=;
	b=dwvsmmGhG4OKqoy26OMwO8XBY0fZMzWUbbTsjnM3AIaxDbg8SMBpBWI+oiWQG28oBu3K
	 vnnUe+dkaxTHnLi+Y5mZRIXsB09Z5uJIl0260sKuQwvo7fWZit+AlPGrk3LIh8Slmh8gF
	 Et0qzCKqDGFq6JXd2yz27JfPX4Q9nzi53wsBb4ZFw/Ok1j7wBRJF5aXLgpD6u7WXRR90v
	 SwxU3QcWQedzvbc7oxvFWgmcmR2DlRMKl9j3AvIHmJMBcteacfP4SstzT1XvMveioBiWK
	 EL0hXAS2ApKc2EY/43SYpjh4IEUSE/Y00E16dZ7qZ0BraNSpYBx2kA71SxL4Ta9G6sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcAPWaXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24ECA606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24ECA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcAPWaXy
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db8985419so323756d50.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:59:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763589; cv=none;
        d=google.com; s=arc-20260327;
        b=OxvsH0nchEfBooIo9fg37o/hiMBFbxuRXmGqQaA30sGgPPPB/3wxUVqozFMoI0eg8M
         qq3hTXyaiIoYqnWbwpAA/HGVXbkajdZtxuLCjGNoaCkm1vICrYqdxuLitsaIRW/IvNHP
         j9lCWUw7BYYOSd61xBxJIjj950rqFC+GA0Q59RM90qlGWiiA8Xf5cyXFECx+UK07Og9Y
         js4L56eneGcn5ZuHJGEc3oYctEoKXZnsH4Nc4GG2tVfcZ0yehsI1PH5tcLvFNnR2DnST
         1NcfCnFXpC6YhOw7f2wX9dD4siAJZyhhgG4UZQRGh8ev5yZKucM1WZ0y9cgGoSXeXF/+
         eEdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N59Ety0VjZ0rMVzshu4OZ8ZYKiHows+TytgwcRKY36I=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=QFJ54kfbMu19ysfv+R8uq1lA1v/3ds7f18V5tF0hF0S57if4BwOK4JoW000VB2zJ9/
         r4kB0HEHD3Ni3W0kxEdH0V7XIqLIJg+9/27rdsl+cPVgbZSjB3PlRZLsBRmMkNLbFX1u
         +oYt46yPtZyAV2RUE3XdVGihWIUdY69NJ1ARCEyZZfXaP2zEeN23JLYaC9tmKzcyhE8d
         2S1jwIp/HukSy1bSaXLHit2GYkC642BwCCx1sN0oqZ+qmznoh23ABTAypjlqsHiNn43U
         vG5jOK9HWlYB5dTFajy6jyPcuriL/8iRfMIbwd1iMjV30KsMD+KcnE/xi+VFo4pz8ieD
         9i5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763589; x=1797368389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N59Ety0VjZ0rMVzshu4OZ8ZYKiHows+TytgwcRKY36I=;
        b=KcAPWaXyOxKcXzqHxwP+bGaGm9QFpzBx66sVmxBDgWe5Dp9qwv9R75KZwjBjB3Wazg
         Hml3yA+nAcXLSMSdXR5CkWHSluQBCdwCIzvGRSbhlHGDhxxGo8M2nTEPZPT/iJeYAg2E
         UQVc5cjYSM2JKC1HYuKrF3ngyL3VSXj/2Iu0aRP5tzswFipn8KbD0jfIEKGQlYdxQAnM
         FV4DjuYpwSEWUhMDrnhAdKXvatbXjO2x5x3OUqqnH6xym+5zMJuwn/US//dtUNhUA7jF
         kPgGzO4CyvfNGmJ62zBC5bqPqOSnRInl/u2FZvhhtDYQu2CagVxU76rtnOwyX0hymsVM
         m4ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763589; x=1797368389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N59Ety0VjZ0rMVzshu4OZ8ZYKiHows+TytgwcRKY36I=;
        b=E6Fo8rRuJ72Lc8LzwEVVispC2XZh5MyA25tZiXkagO8Hn8DXK+8qceyphibO0w+g2Y
         eFKHkGpGKKx/J6GQzeGBPdIcdHHNllv+fGI/lkh5maZzenFbsRjs+wCbjFIox4iX1ZGX
         78ilfNtW9LUz6JlkVElvWWK/CJaigOrSqgkHOq1Zo6OEakBHUZH/TkO0hq/3iCwZothC
         ohp89VFOsVULu8JgMmk5//nEDvIxDEgGJZEOqkPNlEEkzxBrjzJXgJrXLqGHOtMybBHr
         PLZ/OWxR99zbtRejTSe3o1y4OKwAEKtXwBCGGlgR8NhbaOYXuDARuLaX1E8Jy+gkt68P
         mc7A==
X-Gm-Message-State: AB4q+uH9wVKOhLwsisy1nJ/4583oVDrVrxNYg81OmFDEwDYBtZCnqvWf
	fp5cjoShbdTF5LXlrzCUJsCdnvmuVuZmrmgZa+JxCgjFjPDMHCNk+J4KpBh1cVUQZlcOxwTmV5K
	pih+aRGRkqdkHLXUZdSk/4jc9Q1Yl/jPVMijd
X-Gm-Gg: AZFdTZdyg5OmRyucMmyr9UU11oxozn+aI2uguwhpcgHgdFJVF4Yb9I2GBqHYW2Qccek
	CsORBZ/G1OipGcCkyq8nhrAeXI4vG9GdfA+fedPO6SbXq2Wv+8e0/a1jmQtmjqcksKH2SjlGY02
	v1t5C+Fgq5jan7CxMubeV0X5KYpU+l/rQeA5cFE+mZQu5mbQg+AhVWz0vWpZ/u0tjjjq4vm6QkG
	vK8WbXwJhz2Lnho7F8xG9CCVq2uEOXuEdewzD6yHG5NZGT34B+wUvopulNvQz9T25KpIx6vvsR7
	HlVihe+xIsrHay5jhSCwA0k6qdpCcx6dD7cskcY9P9SNhX1FHgBR0PL9/9SWIRfGSbblup243x/
	Sg5OQehHnQBq8pBTN2nu+5Jhc/w1lEkTm4H0XkMXniUGGmit5meZUuerted68mxyPrRJZFzJDsC
	hSUP3vsGIc8mF0HUt9sNUzTUznrj75VAlb/IubdAQQwifZj1zcuwFPhrr5e8MDa8AHj7/Ovp7wn
	F5fRHY=
X-Received: by 2002:a05:690e:43d6:b0:679:c12b:ec0c with SMTP id
 956f58d0204a3-6802dae04f6mr83185d50.53.1796763589042; Tue, 08 Dec 2026
 12:59:49 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208193142.31302-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 15:59:38 -0500
X-Gm-Features: Aa3M54oxSsuHS_xl2C7b6Ll35cIsGhow2W2WfaxTazYIPi_rAQRzlx7b1F0dp4o
Message-ID: <CAEjxPJ6-P8RG9epSAv5yfKimCCzkHYf=9vZMscfHSN6ZA3qLag@mail.gmail.com>
Subject: Re: [PATCH 1/3] seunshare: stop forwarding signals before reaping the sandbox
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:31=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reset SIGCHLD before forking and observe child exit before clearing
> the forwarding target. Let the PID namespace handle descendant cleanup.
>
> Reference: ANT-2026-AGBGZBPG
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
