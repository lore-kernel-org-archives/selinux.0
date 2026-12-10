Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908396;
	b=Nt6ooBMdkKXACh06WtUdptzEwGHH/V3e5S59Ht+DAZ31AbeXmFVGkqrrKlqGLrRI/UKB
	 3yfkad65TdgHZHNmrDLv07KA08ptgp/F2XA2PmVe3Fme5THBBvcjCWFQeWdlLT+30pIZR
	 yiLWETcg2UP/RQzMFULb3Bk6uF27rZ5cdidVgWZisw5MWbshLDiUbqc+/kgq3YFQwBvGz
	 lmTpD9iOSnMzgXlvxSLFgdwN2O/TDwBoC4Ry/9vT1sHazKDd3okoDeesD+fvi+pPRpCC+
	 KIFnbMMdaYEWDTy4CPmHgp0rLy0UcgHzNqu1dK7m1nKu5fp0MFGaFqtY8o2fu/yTtAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4vSFS3flPUZOpJe6UmQvtriA2wiErzxNDi3LB1gIflI=;
	b=kEMswe5q1HHF70RlX0UOHHGTWjdEFv8vGpL/XuDVabhDUcO+Wo5RLFL21tdBdrZfvhiu
	 kuNkc5YWfOX3O+RXiPT0nR+v/hV0nNKthHg9AjAys+aBhUQmhSCBR0F0wEMSsKITjioC2
	 Il44TgkmWLXrmsjicLNQWUJDb2ypUgHQi/CBpztjssuI/9TVj5bAq/TbOzrSD/OfoWkhr
	 QN8mxmi2vYVufqv3Ya0r8RIr9Z2jvNRZC10IhUMYE0zIt6O95k9UhSdhn0FJr9/LBkcm7
	 xPH9Jl4ee+9gC1tGO9YYRO0xcWsmNWosSJqvOoovtFOZVfOhjeWhQCo5++CcIGEthUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ws4HGKV8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BFF606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 13:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ws4HGKV8
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67bee1f693bso1728756d50.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 05:13:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908395; cv=none;
        d=google.com; s=arc-20260327;
        b=oFiW0bL3o3Y8U+7KXpi11yD1W3zlEK3xI9pkB79He6u81nkXTbdwN1Kznpj3YCiDUX
         LyDzyKgx0/Rxum8hR5eBrTF4CNyN78Geiv5PIS51qXrB8nomgyunIxvWX2XqbScbITat
         9ABCRcoHkSjfXE9sDToe1oHaDG/lWx5NzO5FCv4G/XbXztWAOj32UrRX+vLp5axWjlSn
         qVpztSuWqYfBH73iNwy9VM64XbB373FnxSMtHjYaQNyDBTfQxraWZWxTs+1ZKoXol1sd
         csKZ2xM0unmWmx9gRZMPrKQy+iGQgk88yWbclL42c0sRduu14wm0OGVfif58zcfMwN0z
         s4Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4vSFS3flPUZOpJe6UmQvtriA2wiErzxNDi3LB1gIflI=;
        fh=OlH8ny0Cj7HGMmGfCPM/RjzGyQGKt1BnqRIgOPLciI8=;
        b=pZzL0RdRI3yE2n4fs7hrgly650suWH9wcu26eRlV+Q7f/xTGS71Pd1WvTvPnQHiXIU
         poV5fZkjPDZBvLkyYgOLXvTfP4/NzACRChcDvw5BSXJuSPF3ZTjJnyuKd5zmjof7PnQA
         +cGKwcmzGLi/YPZXSnUHOnMNUte7wRkgm4rO/UWH/mhLiZyLlwr/+Hz7TtsL4qvU0bNF
         eUZSOOxUftOgjBvhRCgGxGSGsnsQJREqMOcLGSotgp3s1QtUS2jLC5a5zd3OLJbyf0AK
         HpF7kVTHQizjDbkgo5QPwBOsNztJy5iHqVOj0RbHgBY3fbCtuOiPoH0EoKTPlrK04eB3
         Jyvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908395; x=1797513195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vSFS3flPUZOpJe6UmQvtriA2wiErzxNDi3LB1gIflI=;
        b=Ws4HGKV8QX5yt4igQAJrviGdE5g81PaU0lnQAXgdwd5ImdFdyLTk84s9aCT4smWWiO
         D8n9kZRdI7VfJILsIFrnC3IY3SJX3X5AHCJeUaPgj/vzfNCfJ0uRaFQt3p/agGPrBQum
         K+/p7t6zQtHmIGBZkHVIEQmDtEImdvf32yczvSwh8T84PIBJNEPep6FxtPKdnkSdtt2U
         N/yG9ovEGeVMha1HxR5XpANbM59bfgE92vgSwcR7kjfUZ3JbJi8m1UMAHvtJKlAUtEd1
         w0vTZ5tKCHllaPXtgjcvJUadWUPtI0M3+pRP+hUwA0ukual+RFDUFlT+PU49j9K7UCDG
         ColA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908395; x=1797513195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vSFS3flPUZOpJe6UmQvtriA2wiErzxNDi3LB1gIflI=;
        b=MuwAteaNUQOznG2uH4nfWqP3PuJ43A/RCJMcodlod+fal2Fw7QssNmz/QrJwPGPjJL
         1Tw1NkukjA0ZUBZvs9F+SU6YlvNfu+Dz4lO6gK/7H7oojSteSlKnivlnrzHXVxjh+M1R
         npenZ8EMdW1N6rwuAS47NGzyxGmQ1hJ69lPVQEnfFaNINnvYqo6ebpZg7FJgmBdhlSN2
         XLBMtE3IHquF9nO/hMcSKg+NFQMgW7JQJ67gtehjAUrgPsNH0N9eg1x4uHNMp+M5OmGt
         FiFIlBiFZ0AUILK8rfRkEIoa7IuDiRJ5L5nZH3BrOWe15D3XaynvAxCaPVr7GMz6tvwx
         v03g==
X-Forwarded-Encrypted: i=1; AL+hErF2YRVfJfLCObN51t4gkkcfgaEysKy8/7srmkdWokvABISBDrruiRB43ZgV3H5lZT12oIB7cnE+@vger.kernel.org
X-Gm-Message-State: APuU4Z+hN88ELj+RhXxJ9U0nGWiaPAmT6xwvnJXPna5aWbIHZPKNVD0f
	c+Yfld/6BTPXXWv6KMehE+QoUBFVjTE8+M9rSKhg/QYYredB8DH2MX+2cmRYWTmkqANmUb9RXAA
	hAmqGZUWLbPaMxdPejIvW1oxcANtuM/Q=
X-Gm-Gg: AZFdTZcbZqOCFR4zE+4gV2frAHiWzJdJ9tNsUFr+H/8AuKp5DC9y+Vviy4fKNVFE/86
	sEkSjXdklkxTtOgX0QTXz1jVwFoSyTAIFaTw2nnwYcyBeQvQAFZPzT+jN6yok+UEFe2HdVYSpM3
	r4BL1etf+NwrKWoGXz0lnCidxE7hkjUwB/q+aC3yEwEex/pv4uKDcl4TgVYtSC/qNUu+6bf1eyW
	2iiTl1NM4gO96axegqIH3eO+a5FQgrpsR6CxQHV6YtX3UJa/9rXvwdLH7Xgv6b2jk4SwWMUW4l/
	L6pxAUm+OEY8+f92JFJ80NpGZO4cWM+aWWeLc76127gVvkYHZkQi1ecQO7Mn16pnDL2t6Kjr1qu
	VvBVqJYGG1QoAr1H8sYcSm+IQRTzHE+C5kALSwZhNFDyRpNbkHrcpxHrfdp8QUaNdwWRut/jhEf
	dBDPS0F8pzW+6ZNlmbFuaL+vJG+dXIetXjzkr3eYn21MZ7QyKL3bLjxDKSLg==
X-Received: by 2002:a05:690e:43d6:b0:67c:864:5982 with SMTP id
 956f58d0204a3-6802db4eedbmr2000417d50.76.1796908395295; Thu, 10 Dec 2026
 05:13:15 -0800 (PST)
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
 <CAEjxPJ6to7jnaWZcVBRHsc7JMXgQznoVrfopQKCPtzuP920okw@mail.gmail.com>
 <SA1P110MB16615BA66DDD78A3126CCE87AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
 <CAEjxPJ71DdXD5u512L+JNJ4ThomRApKLupCP3GnnRedG-G2M-Q@mail.gmail.com> <SA1P110MB166117487DCB5AEE82969D00AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <SA1P110MB166117487DCB5AEE82969D00AC55A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 08:13:03 -0500
X-Gm-Features: Aa3M54rtWPigIjoEj-HdivkwCDvjQAt2eGQ1pryauexswrDdooODo2WbTkClllo
Message-ID: <CAEjxPJ6Htr2sAdp_c6-r=ONOa_p4jCanKLeOHxFG3edUN_UFiA@mail.gmail.com>
Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permissive mode
To: "Sloane, Brandon" <bsloane@owlcyberdefense.com>
Cc: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 4:50=E2=80=AFPM Sloane, Brandon
<bsloane@owlcyberdefense.com> wrote:
>
>
>
> > -----Original Message-----
> > From: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Sent: Wednesday, December 9, 2026 3:15 PM
> > To: Sloane, Brandon <bsloane@owlcyberdefense.com>
> > Cc: OWL Patch Submission - Brandon Sloane
> > <bsloane_git@owlcyberdefense.com>; selinux@vger.kernel.org
> > Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permis=
sive
> > mode
> >
> > On Wed, Dec 9, 2026 at 3:06=E2=80=AFPM Sloane, Brandon
> > <bsloane@owlcyberdefense.com> wrote:
> > >
> > >
> > >
> > > > -----Original Message-----
> > > > From: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > Sent: Wednesday, December 9, 2026 2:02 PM
> > > > To: OWL Patch Submission - Brandon Sloane
> > > > <bsloane_git@owlcyberdefense.com>
> > > > Cc: selinux@vger.kernel.org; Sloane, Brandon
> > > > <bsloane@owlcyberdefense.com>
> > > > Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in
> > > > permissive mode
> > > >
> > > > On Wed, Dec 9, 2026 at 12:00=E2=80=AFPM <bsloane_git@owlcyberdefens=
e.com>
> > > > wrote:
> > > > >
> > > > > From: Brandon Sloane <bsloane@owlcyberdefense.com>
> > > > >
> > > > > In selinux_check_access, we first check security_deny_unknown, an=
d
> > > > > allow unknown permissions if that is not set. If the permission i=
s
> > > > > known, we proceed to invoke avc_has_perm, which handles permissiv=
e
> > > > mode.
> > > > >
> > > > > The above leaves a gap when security_deny_unknown is set and the
> > > > > system is in permissive mode. Under such a configuration,
> > > > > selinux_check_access would fail on unknown permissions prior to
> > > > > invoking avc_has_perm. This commit updates that behaviour so that
> > > > > selinux_check_access treats security_deny_unknown as unset when i=
n
> > > > permissive mode.
> > > > >
> > > > > This new behaviour is consistent with the Linux kernel's
> > > > > behaviour, which allows access in permissive mode for unknown
> > > > > permissions, even when deny_unknown is set.
> > > > >
> > > > > Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> > > >
> > > > Unfortunately, this collided with a patch that was just merged so
> > > > you will need to re-base, but see the feedback below.
> > > >
> > > > > diff --git a/libselinux/src/checkAccess.c
> > > > > b/libselinux/src/checkAccess.c index 3cdd2413..9894a193 100644
> > > > > --- a/libselinux/src/checkAccess.c
> > > > > +++ b/libselinux/src/checkAccess.c
> > > > > @@ -1,9 +1,11 @@
> > > > >  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
> > > > > #include <unistd.h>  #include <sys/types.h>
> > > > > +#include <stdbool.h>
> > > > >  #include <stdlib.h>
> > > > >  #include <errno.h>
> > > > >  #include "selinux_internal.h"
> > > > > +#include "avc_internal.h"
> > > >
> > > > This is already included two lines later.
> > > >
> > > > >  #include <selinux/avc.h>
> > > > >  #include "avc_internal.h"
> > > > >
> > > > > @@ -47,11 +50,13 @@ int selinux_check_access(const char *scon,
> > > > > const char *tcon, const char *class,
> > > > >
> > > > >         (void)selinux_status_updated();
> > > > >
> > > > > +       allow_unknown =3D !selinux_status_deny_unknown() ||
> > > > > + !avc_enforcing;
> > > > > +
> > > >
> > > > selinux_status_deny_unknown() calls security_deny_unknown() on the
> > > > fallback path (if we fail to map the selinux status page), so that
> > > > would impose the cost on every selinux_check_access() call. Better
> > > > to defer it until we know we need it. Note that
> > > > security_deny_unknown() can also fail if we hit the fd limit, and
> > > > avc_enforcing might not have been updated yet since the first
> > > > selinux_status_updated() adopts the current sequence number without
> > > > processing the change. Consider instead computing it on the error
> > > > paths with something like:
> > > >       allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
> > > >                                    (avc_setenforce ? !avc_enforcing=
 :
> > > >                                      selinux_status_getenforce() =
=3D=3D 0)?
> > > >
> > > > >         sclass =3D string_to_security_class(class);
> > > > >         if (sclass =3D=3D 0) {
> > > > >                 rc =3D errno;
> > > > >                 avc_log(SELINUX_ERROR, "Unknown class %s", class)=
;
> > > > > -               if (security_deny_unknown() =3D=3D 0)
> > > > > +               if (allow_unknown)
> > > > >                         return 0;
> > > >
> > > > This changes behavior in the case where the lookup fails due to
> > > > hitting the fd limit rather than being unknown; before, the
> > > > security_deny_unknown() call would then fail for the same reason an=
d
> > > > we'd return an error rather than allowing it blindly. Better to
> > > > leave the
> > > > security_deny_unknown() check here at least until we resolve that
> > > > more broadly; we don't need to optimize this code path.
> > > >
> > >
> > > Leaving this as just security_deny_unknown() leave behind the origina=
l issue
> > that permissive mode is not respected. What if we were to do something =
like:
> > >
> > > static int deny_unknown_with_permissive(void)
> > > {
> > >         int rc =3D security_deny_unknown();
> > >         if (rc <=3D 0)
> > >                 return rc;
> > >         if (avc_setenforce)
> > >                 return avc_enforcing;
> > >         return selinux_status_getenforce(); }
> > >
> > > Then invoke this instead of security_deny_unknown(). I think this pre=
serves
> > the original behavior in the case of errors.
> > >
> > > Looking at the surrounding code though, it looks like existing behavi=
our
> > would be to overwrite any change security_eny_unknown() wrote to errno,=
 so
> > the case where deny_unknown and enforcing is set would be indistinguish=
able
> > from the case where there was an error looking up one of them. That is =
the
> > existing behaviour, but I'm not sure it is what we want.
> >
> > The intent was to use the logic I suggested in the earlier portion of m=
y reply:
> >       allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
> >                                     (avc_setenforce ? !avc_enforcing :
> >                                       selinux_status_getenforce() =3D=
=3D 0)?
> > in both places, or introduce an inline helper that returns the above an=
d call it
> > from both places.
>
> That still leaves the concern that we would swallow the fd limit error. U=
nless the thinking is that in that error case, both security_deny_unknown()=
 and selinux_status_getenforce() would also error, so we would only swallow=
 the error if the application used AVC_OPT_SETENFORCE to force us into perm=
issive, in which case maybe swallowing it is ok?

If we hit the fd limit, then security_deny_unknown() will fail with
-1, errno EMFILE, so the above logic correctly falls back to denying
access rather than allowing.
