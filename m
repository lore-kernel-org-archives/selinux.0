Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842949;
	b=YaSEigRmngO/LOcCweni8+hDiFVlRnGreaqhkDJKCgrN87nBsoYLtr/800JwXaUJDA3f
	 L8ewp51Vxir9CMBlgozJq8D+PUmHjUrG2kkHK9dk+E4mJnsQdo7K3t/8auty+qfw2Yi4g
	 5nn425bt331I/euIpPbX6CxImXgVzOs/2czSEGOkYHKoRhvcbFLPgt9DwC143/NwlL0f8
	 1d0eYNsRBadDpGlWEPGAIT8dSBqkyZ9NGr4BWKkBmdwxcf2z+df3yj3osDRWpe/LYKTdq
	 I5wEhRbJnK0Th8hweqXYpbuUP81a7ZH7VlAcuAcg7jnOKa5NstKIXVKIdCKKzI0jYvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FxOQF06NMxKo+8PoZfjTPRAJRtwmL5EbB1OzauR1zN0=;
	b=WLNzUKBLw8cYcsMabZ7DwsGjmchara5OkbIZHOB/dHPP0Dx4zINDOH6zRDFdvvTf3dUb
	 7y72x6e4ExILZjwLDbiZikQGKCiEg5mdgKOVX7aiP1sR+51ehtgZBLnuSsxUx+3GP/QYF
	 Hx12/7yVXghtj37vuEP8I/mQwPKXA3U7XrUvgiJh9reIqCfbyTQXTkO7Uvb5NJyzCkIao
	 D7DU3+25gK7+9FEndDqgvJnn7jlzh4E4FxYpil/SUBr1J/08/qA+wnz0lLswGBLclOiV/
	 U3bZQiUFhztdEiWBUkgnQ9V/aq9B5ykOJ7xRsYgvHccVtoB63zc//wWNkzVOvpjTyKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUgU8giA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A82E606A331
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 19:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A82E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUgU8giA
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso1316715d50.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 11:02:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842948; cv=none;
        d=google.com; s=arc-20260327;
        b=MevPOcZFp/F+uVvfbPCClzcLUAT2rTYclk+ji+Z8B5g4n7CyBrZAjx6eKPbIeyT7BX
         Gu/SgCI+1btqI0TGKS51l0l/vduVxWkFDvoeN4nKq7fqhykYFFBBvqrMHtIdyGanwAsy
         RPYahKerqIddy4yToYVbcQNGJt4oV3mIKA7ewHHqsTM7GRI683QaI2SA3aUsNfVaIXEN
         q2Fuo5yKsv2k5++GsGlFxTo/U4zjtWJ9ePVgN+IzqhoDimD8LmlklfsdtUZyBLFROLVC
         jP/Y6KsvHTr+l9dSvQFZiX8+dkC1NUxUDqsjCWwiYZgW5v0MFjda8oC2jJmdqq1CP3MQ
         M9Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FxOQF06NMxKo+8PoZfjTPRAJRtwmL5EbB1OzauR1zN0=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=bJIkdXMZbrv9iRRYD9AAt2aEG2hp7FDEdbUi7I9iMeQlMYKirxhoXeAblbZMD/8TJ7
         W4DzRi8BtKuiRkguhBWE6dJzqYRC63erJCCXx7SXxAlYt5fYHNZoXH+rOsdQPBmc5wqR
         /xj9/LymzfAq1LK4LhbzZWiEeIk3u/qzO5IvWqIfS8syhbk237OA0WecCqa089AeIzHX
         YGLQ6bcsxglJlvapL0NDFTTyGYuJ39ipX7lAQofypI1vk1s9OYUcwEBdqqoj+4/dBSyU
         CDNaV24OYUbj5DXvkrJW9KAk2oQmqnWyfhLEJxl90LPTryS4338DJNKdwVFBtPOtnxvC
         5pIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842948; x=1797447748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FxOQF06NMxKo+8PoZfjTPRAJRtwmL5EbB1OzauR1zN0=;
        b=AUgU8giA6RqyeU6OaJwdiD4W9maW1Hu46GdeTpB3FBT3YR4pPq+YxzPzVtrMP/IZei
         Da+7nGFdmhZqjtzvg/IsycVIhB3kf9/vHHXnyAORDcn9o71d5SiGL3BkvNXG80sGlmFg
         RsH0wHSYdQVwUghfFVh2rfwyaiKAI4ldSz2PXb/1IoBCUnrxyubK+9MEH1oHU5914LJQ
         toxXgzI/QTOcyHJxRzrffmIpxUepdIbjp0b7dlsw7Un22XbMPBtKaPhMzlwtSK2EF/7X
         aTO/Hni8yTvxZLqarNl8tYqL7UK3CMgMo3ABYHtLkoa1PbFKJypBuF6CoEsDzPlRorUA
         X0hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842948; x=1797447748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FxOQF06NMxKo+8PoZfjTPRAJRtwmL5EbB1OzauR1zN0=;
        b=UBRhfAeNNC9Pnk1ZaGJhvElTsh2n/lz7PCFbvqD3eN1Ke6VL/tkPV/mDupG8NfInYP
         NVSsuXaXmJzftE8s9xe9SdpbBNvrjY5XevyOgwRzRqQbcwv2z1lm065mqsHsI+UMCMbi
         HiJRai2DFGg5b1OhpRqMnJhQhtAGvuXe7qspaQM2We4AEWXfm4nk0E5RXBsNSaIvQX7C
         rlHH8l1L3/rJZBbzkl67WnyQzJC2y3kgeefUVeMgom1PNREbDd4j+XbTfJOaYvFAZ2Jk
         u9eiowEDopNpLcJe7oldXqFqWG0nvwax8dc1d/K47VfBGa9vwmKYSRID8soW5y6AC2zJ
         8FWw==
X-Gm-Message-State: APuU4Z99KgI13ZZ1V8aujaY1rtYYIgNTirWtne2CdSgrsfjKBm4fbZB7
	kzsg5ubWpduTGlPY6cjWqPYlz7iXB4GdpyR5buwAkFYD5guOmCQ81bCfrrlSGq6/yB8lQnjXJxe
	d9yZLm6AdRv1Mtut81Bj8g+RWGsiwiE8=
X-Gm-Gg: AZFdTZcHAmHfpmTE8MGN6DZyns3iL+evs+ueMuEJZtoHYYYir2yrM4K7nUQ7o2OkZf9
	QEOSH2nE6AmUP0T73ln46WhvkwWaBQ5LQbnR/LsJfeV3SWX+4xjriFL1LnlhVPZPalmjMGixcPT
	MqK4UF9LUuabOMjg6kJR2Yx+lCUja48Xwn6YreeOA9BpzugwcOoXvDBg8IUgBxuZ3v1iO1lVvq/
	sAUWfRTY3u2djM3GluftPrzG9gcVIpLaDvbhp9IoNtZgdNQKypkuqrJZSW6kCfAuo0Sua6Lk2nT
	8S/icw+wS4iM3/qnrEOP16+vBvHRBmMM1jcyvzrBqmxJuJFaQYFVzE3ThHs7Kt4HAdc1Ivaunxg
	siC7NbilOdh54EhCqFgONxca7x+HrwDg/wALPX14vxIs9WZSN9/glBPDMu+Dm/dxthZEr3V6upj
	zNXW1guq+QUcn0OXi6F/zyMgKtgyoMbeE8SzEDFMCnJsXdZMdRP3GR4EMBmhJaMVCGDajIqbMzI
	Bg7/nQ=
X-Received: by 2002:a05:690e:4797:20b0:679:a03c:3cef with SMTP id
 956f58d0204a3-6802db4cf4fmr897934d50.102.1796842948052; Wed, 09 Dec 2026
 11:02:28 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209165237.2178-1-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261209165237.2178-1-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 14:02:17 -0500
X-Gm-Features: Aa3M54p6TvOmgm7tXaXbJ8dLqdsRT-1mGOCrKM8i1ip7rec8vV8HiUcBGbtJ9ds
Message-ID: <CAEjxPJ6to7jnaWZcVBRHsc7JMXgQznoVrfopQKCPtzuP920okw@mail.gmail.com>
Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permissive mode
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:00=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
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

Unfortunately, this collided with a patch that was just merged so you
will need to re-base, but see the feedback below.

> diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
> index 3cdd2413..9894a193 100644
> --- a/libselinux/src/checkAccess.c
> +++ b/libselinux/src/checkAccess.c
> @@ -1,9 +1,11 @@
>  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
>  #include <unistd.h>
>  #include <sys/types.h>
> +#include <stdbool.h>
>  #include <stdlib.h>
>  #include <errno.h>
>  #include "selinux_internal.h"
> +#include "avc_internal.h"

This is already included two lines later.

>  #include <selinux/avc.h>
>  #include "avc_internal.h"
>
> @@ -47,11 +50,13 @@ int selinux_check_access(const char *scon, const char=
 *tcon, const char *class,
>
>         (void)selinux_status_updated();
>
> +       allow_unknown =3D !selinux_status_deny_unknown() || !avc_enforcin=
g;
> +

selinux_status_deny_unknown() calls security_deny_unknown() on the
fallback path (if we fail to map the selinux status page), so that
would impose the cost on every selinux_check_access() call. Better to
defer it until we know we need it. Note that security_deny_unknown()
can also fail if we hit the fd limit, and avc_enforcing might not have
been updated yet since the first selinux_status_updated() adopts the
current sequence number without processing the change. Consider
instead computing it on the error paths with something like:
      allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
                                   (avc_setenforce ? !avc_enforcing :
                                     selinux_status_getenforce() =3D=3D 0)?

>         sclass =3D string_to_security_class(class);
>         if (sclass =3D=3D 0) {
>                 rc =3D errno;
>                 avc_log(SELINUX_ERROR, "Unknown class %s", class);
> -               if (security_deny_unknown() =3D=3D 0)
> +               if (allow_unknown)
>                         return 0;

This changes behavior in the case where the lookup fails due to
hitting the fd limit rather than being unknown; before, the
security_deny_unknown() call would then fail for the same reason and
we'd return an error rather than allowing it blindly. Better to leave
the security_deny_unknown() check here at least until we resolve that
more broadly; we don't need to optimize this code path.

> @@ -62,7 +67,7 @@ int selinux_check_access(const char *scon, const char *=
tcon, const char *class,
>                 rc =3D errno;
>                 avc_log(SELINUX_ERROR, "Unknown permission %s for class %=
s",
>                         perm, class);
> -               if (security_deny_unknown() =3D=3D 0)
> +               if (allow_unknown)
>                         return 0;

Same concern here.
