Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847336;
	b=FEM2r/U6GGdoWxs+4XTL8C2O1csG10ysZt3561rBIvxnhKMJrIeWIYYZ/4IwBAeS8HPc
	 mjjRnps+LnPFGmBjIJnvth3v6kyqiM95YQG7CseNCQwf9nhXpJA6BPhduvkxAANua4Y8V
	 gFug49WApbFf3Wr6Ry7lQPL0uvNoSzE/0RSHwyex7DdvhW1sNup1NKiDhSGXJpTBGYwZK
	 BZJpk60JhNp1VCwQcl1xAlNdQzFZrtnNHvbOpnIWwqeNYd2Fn9Zl9WlWNF1+qfT2DdMyl
	 gNICp/lcKEbtga1uKOOhkftiuZEL0GbwkJkuC+H6aq10iV8tiejNm3luGAY9D/Ybrmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/WU1x66d8yYDP/qnwrrQUO6pHci82rzjYtXQzsqeJ/8=;
	b=R5OJpfE2/p0baZEADKXPNeXKVzZLEirSvkK0iKQuEqp7MWxo3TlQohEeaFPtDQj33uVf
	 Vm8Khcpw0v1U3/krsjOCGkb9SGjtv3gcjBLEMNXD0+pjiPx5gMmjhqQr1xhb1aKq7XZoY
	 SO8wzfeDcNG1REfXCx6/2xZ9UzAJ1c6v7WB/m4/3+bBpiKxgzmVlZlOzB3zcwGY3bUggZ
	 U2u8u3RjMAiess2t4sUsTw1bWJHoWiLm43zdaqNV1MUznaC3z52oZNGGrmZA5G/HBLwEj
	 NrYkrbXjhl1/Fb6M55+qQIibb0QuFGaJfM7hgJ9bXw5rbs5jYbr0hqvg7ikUWIyIE0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP9VVcky;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F662606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 20:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F662606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP9VVcky
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67da69e7c31so1609310d50.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 12:15:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847335; cv=none;
        d=google.com; s=arc-20260327;
        b=iAJvFi6Tb6WFG+MkpE+ZTv4OWCYP5l+yQfqbrpyjEE6X/BqO7ZutwyBQh5kqQriZz8
         MB7LNhp+c3R8eQOk2bv+t4xEGCgCEQnPbsXx1qmfghA9hhtzQIVZUHq9/RyOf1DmlHim
         uyBqyOJasTNrmqZkQc6lViRfvsGhstcFnVHrGKoHanQYMEYUTv3cW8UTi1mqqNeQYahT
         ZLnmyhsxzznwfTNg2cg/B3HrgMymhdm4QMRZEsZlJ9GkBqUiHqZNaB6hYA3GRGWPFUER
         HS0zhzx2diKjornumGEAchhdO1blo7PPwIDOgpAJKqzGNz3Zp+XV3ah355btU+2s8o31
         luag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/WU1x66d8yYDP/qnwrrQUO6pHci82rzjYtXQzsqeJ/8=;
        fh=+fJ4YpyVVN+NfnxGddjqvrUrzm3iYnGubHwMGNRULGw=;
        b=V0BgjTEMrGPDiHNrvp3tAd3B6+kHOwLkYkEEUxBG/Jv8aeGGClnCUYJ21UKqCMpoFe
         nNlXtMk3jbk1COWdq/8snl5DmWJGR5prhhr8j9lEg2Eqa3IUeC+rFy1mpunuWpRtxXaG
         wIAiZggfE032SauJh0ZbfoOoHZuWCFvpFEooM/jfRjvYAAdWfLLH8OJ3OKub2sGzjFIv
         4i8VGWh9mFXNKC2wpAJSPaQOIdjNimwRsEnH4WDdy4f9EEJO69O97lr1z7FTf0uMUTI5
         JpdmFwOMGzpQ455vrZspcFit9T6eQwt9yfXNH7kSuajiS/3adH9MrxAWPsHqJifkWOys
         bnXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796847335; x=1797452135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/WU1x66d8yYDP/qnwrrQUO6pHci82rzjYtXQzsqeJ/8=;
        b=FP9VVckyeqgV3MAVxXpygIuX93r/NuezuQwoJL1Sv/QvdkGV+BSB3Zd8DKVsm2bpyj
         0S+21I8I7sEWYg8FKOR5TdWxZBbyp6Yxd2k7Z+oZLj/MvGftn3jG8B6nKdC2+4uZ7O5x
         zvMi2EPZUYeNxx/8xOw5LjhU79Tqay7DDoJZqePsymB5WTBI9JL9OfPU/YzCOrpfrRFa
         lxSTBejg/A7FzBoc6O1mCwDhcMnPfIAty5odNL+8cl41QbV4/oJp/W+kn8CWUMxxJuw2
         xE/vtp9m9aI4lxM+SmP5/CJUKOo0+sqQ4bsyfjKTUaPlozoDA4wCIXnryfj9Bh3bN4Wn
         pu+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847335; x=1797452135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/WU1x66d8yYDP/qnwrrQUO6pHci82rzjYtXQzsqeJ/8=;
        b=WSi8pISwmWDVnTmkssYaHNGpu4qUwBccHhogO2eYDOqwEv4/IJL/E28N8xK80xtE0b
         IF3j5aB+GBNjs21JkUFo0gzuSab3ywPUaXSIjW7VTt6o366f17KVOM243SzEi+q791tx
         TY5WiQikb2IzCrgbL49Er7fuOkReKVkYP577bb5cHz/yUfj/13s4rxX76Ngo9HSxzpxD
         nvNB4UTieEN0JUCpILjityXesM0mVmapnQI98FPiGtlhfXINV85QMZyIxHGieO6W4F+I
         r/WOAigr4o9PaNPWO5RsN23MfAAm8/qeyA9E4/VGjd3h8VkW3UZ9z31XQFVYNEvutatH
         LvYQ==
X-Forwarded-Encrypted: i=1; AL+hErEaRSobc9xZWG/grA1Hk5e4ZLRVxoqpIECdGJmYNLkyne5MkMx0YHsrKP4iHhTCylm1O1IvpLQ2@vger.kernel.org
X-Gm-Message-State: APuU4Z/H8ufY7jsX94tvueSug1WGBun7FSiMAWlMJlHMn8Q709Hreil6
	xuMEVEFRgRjf6MzphW0LKtTSTGxg4VHRNA0+vl6bDUBHwZdOOfAbrmvVU6dkvCOc27NmJL/bTIO
	KQXdiUbliBFLrjKwp3sJtDTY9ZeIEylE=
X-Gm-Gg: AZFdTZeIfpctF/1U5JziM9kk8It2E5ITHSOWao5J3hlPp7fRcOJjVRPEg4Sbs6clld/
	r7YMgZ6oPJiIr9S75mSHezVA/HSZzWclT4YNyMpy4QVFu2tJAewSMSX2LbiH8kfF+39fSnfeU6H
	tJW9rqOxw9mL9WZYgpag10YK5ewoSLNSn5BcpaI05IH97dRN6BoYQqjcjyWivZu79Z+T8D333ym
	ts8qP7i6bcRjoA4joqAfzmDbzYWYxRb/xi709qLw9xCXi1ONLTcm+5zQJYzb2/dqMCatmXAo84S
	5boXICeOM9aT1ZjRcXR0+1TS5chhLsQqAgVd2eOyFwHrF4kCr0B2b/ooLmiBB7btPmb/oWlL7/p
	H78fZh8neHqoY+7sKbAvSLGydO5sqxJfOml0svtZ5ncmpCPpatoQq/srlkaMcChxNqUUaH4id8i
	YEZHt0XcH+WLu5AWYdxiS0S7VZLcglit3CTdWkSYbsneT/Xmgj0RQuEGlb3w==
X-Received: by 2002:a05:690e:1185:b0:67c:2350:5b81 with SMTP id
 956f58d0204a3-6802da9acf6mr1991679d50.30.1796847334761; Wed, 09 Dec 2026
 12:15:34 -0800 (PST)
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
 <CAEjxPJ6to7jnaWZcVBRHsc7JMXgQznoVrfopQKCPtzuP920okw@mail.gmail.com> <SA1P110MB16615BA66DDD78A3126CCE87AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <SA1P110MB16615BA66DDD78A3126CCE87AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 15:15:23 -0500
X-Gm-Features: Aa3M54rMlQ57NCxofNmNfi94F1sIsuP_CLRLUtDw3pH85oEOvpopONRpj49Yhtk
Message-ID: <CAEjxPJ71DdXD5u512L+JNJ4ThomRApKLupCP3GnnRedG-G2M-Q@mail.gmail.com>
Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permissive mode
To: "Sloane, Brandon" <bsloane@owlcyberdefense.com>
Cc: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:06=E2=80=AFPM Sloane, Brandon
<bsloane@owlcyberdefense.com> wrote:
>
>
>
> > -----Original Message-----
> > From: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Sent: Wednesday, December 9, 2026 2:02 PM
> > To: OWL Patch Submission - Brandon Sloane
> > <bsloane_git@owlcyberdefense.com>
> > Cc: selinux@vger.kernel.org; Sloane, Brandon
> > <bsloane@owlcyberdefense.com>
> > Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permis=
sive
> > mode
> >
> > On Wed, Dec 9, 2026 at 12:00=E2=80=AFPM <bsloane_git@owlcyberdefense.co=
m>
> > wrote:
> > >
> > > From: Brandon Sloane <bsloane@owlcyberdefense.com>
> > >
> > > In selinux_check_access, we first check security_deny_unknown, and
> > > allow unknown permissions if that is not set. If the permission is
> > > known, we proceed to invoke avc_has_perm, which handles permissive
> > mode.
> > >
> > > The above leaves a gap when security_deny_unknown is set and the
> > > system is in permissive mode. Under such a configuration,
> > > selinux_check_access would fail on unknown permissions prior to
> > > invoking avc_has_perm. This commit updates that behaviour so that
> > > selinux_check_access treats security_deny_unknown as unset when in
> > permissive mode.
> > >
> > > This new behaviour is consistent with the Linux kernel's behaviour,
> > > which allows access in permissive mode for unknown permissions, even
> > > when deny_unknown is set.
> > >
> > > Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> >
> > Unfortunately, this collided with a patch that was just merged so you w=
ill need
> > to re-base, but see the feedback below.
> >
> > > diff --git a/libselinux/src/checkAccess.c
> > > b/libselinux/src/checkAccess.c index 3cdd2413..9894a193 100644
> > > --- a/libselinux/src/checkAccess.c
> > > +++ b/libselinux/src/checkAccess.c
> > > @@ -1,9 +1,11 @@
> > >  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
> > > #include <unistd.h>  #include <sys/types.h>
> > > +#include <stdbool.h>
> > >  #include <stdlib.h>
> > >  #include <errno.h>
> > >  #include "selinux_internal.h"
> > > +#include "avc_internal.h"
> >
> > This is already included two lines later.
> >
> > >  #include <selinux/avc.h>
> > >  #include "avc_internal.h"
> > >
> > > @@ -47,11 +50,13 @@ int selinux_check_access(const char *scon, const
> > > char *tcon, const char *class,
> > >
> > >         (void)selinux_status_updated();
> > >
> > > +       allow_unknown =3D !selinux_status_deny_unknown() ||
> > > + !avc_enforcing;
> > > +
> >
> > selinux_status_deny_unknown() calls security_deny_unknown() on the
> > fallback path (if we fail to map the selinux status page), so that woul=
d impose
> > the cost on every selinux_check_access() call. Better to defer it until=
 we know
> > we need it. Note that security_deny_unknown() can also fail if we hit t=
he fd
> > limit, and avc_enforcing might not have been updated yet since the firs=
t
> > selinux_status_updated() adopts the current sequence number without
> > processing the change. Consider instead computing it on the error paths=
 with
> > something like:
> >       allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
> >                                    (avc_setenforce ? !avc_enforcing :
> >                                      selinux_status_getenforce() =3D=3D=
 0)?
> >
> > >         sclass =3D string_to_security_class(class);
> > >         if (sclass =3D=3D 0) {
> > >                 rc =3D errno;
> > >                 avc_log(SELINUX_ERROR, "Unknown class %s", class);
> > > -               if (security_deny_unknown() =3D=3D 0)
> > > +               if (allow_unknown)
> > >                         return 0;
> >
> > This changes behavior in the case where the lookup fails due to hitting=
 the fd
> > limit rather than being unknown; before, the
> > security_deny_unknown() call would then fail for the same reason and we=
'd
> > return an error rather than allowing it blindly. Better to leave the
> > security_deny_unknown() check here at least until we resolve that more
> > broadly; we don't need to optimize this code path.
> >
>
> Leaving this as just security_deny_unknown() leave behind the original is=
sue that permissive mode is not respected. What if we were to do something =
like:
>
> static int deny_unknown_with_permissive(void)
> {
>         int rc =3D security_deny_unknown();
>         if (rc <=3D 0)
>                 return rc;
>         if (avc_setenforce)
>                 return avc_enforcing;
>         return selinux_status_getenforce();
> }
>
> Then invoke this instead of security_deny_unknown(). I think this preserv=
es the original behavior in the case of errors.
>
> Looking at the surrounding code though, it looks like existing behaviour =
would be to overwrite any change security_eny_unknown() wrote to errno, so =
the case where deny_unknown and enforcing is set would be indistinguishable=
 from the case where there was an error looking up one of them. That is the=
 existing behaviour, but I'm not sure it is what we want.

The intent was to use the logic I suggested in the earlier portion of my re=
ply:
      allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
                                    (avc_setenforce ? !avc_enforcing :
                                      selinux_status_getenforce() =3D=3D 0)=
?
in both places, or introduce an inline helper that returns the above
and call it from both places.
