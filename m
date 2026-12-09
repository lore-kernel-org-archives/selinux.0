Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796848916;
	b=a6UWXTme2ZkMy7UqcvXDc2FDYqFfrNdqHCDmAY2fiDwaIpImO0MTg2wT8LpDy8hjcY6k
	 Wf+UwGhhoHxYuVdkcjUE4wpmufwmsjNeNANknqIPJhUHZ4DWXZ1sMwet8cJHjgkTjQBIT
	 +dyG2cxvjXodvuaJZz4GRVI7czYp7uaCQgmpoBeQ9cTLyJFBTLXND2lNWDrFhZzJLdmp3
	 QNevPEGwKLpePZvVbOFv3KXnaeAyikkMCZU5qfuHLllUKSm241TR7aem5huqvQoPXlByb
	 utquQQo7IQT4dc+EgvEETYSTuPLTY11T9u735crASYXpwS1fbPgtGiB/dh4l12X3SPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1daIrEycfFEV7eh4/ppxWhSFlFB9ID8r43bFX1aL8Vc=;
	b=3Ib+uU4dJcigmrkoW5/QhdOiEfBVKhzQFusn5uh8PBP7a59EtWPAmLmLyu+kghsZKaJo
	 Beh0zm6gESttHveENScU/1P+ZHrSD641DLkW61Jx0E2c9W6EPdxkXNAYlkODw4yF/53KB
	 DHIPom6Io1G0fJCfc11T98Bz9bWcfDT7ymRc4Ly0lodqrkVTEPjcPa4IA6acjFim3X4/Y
	 ebJOvYgJsxPsTTOVS0CYQoK9rBE9u1yqxk2SpnDVKWNJAW/aYWcZ7dHU0JP/FBeOWtvT+
	 JqPuF+c6wSngYSYDHYjJC+Dzccx9Z+q4kTuxM0M8VDUkIdQ4GjkEP2FAQRLneUYiafA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJR7PGah;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AE3606A31A
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 20:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJR7PGah
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67df3b1ca06so1733619d50.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 12:41:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796848915; cv=none;
        d=google.com; s=arc-20260327;
        b=oKKn+D7ncPFhrJsRXaHqkIXVX6Jf1nXFxMBhzrACEKVLX67/IaSkdxeTsPyVcfaWDG
         K6ZSTvZEcIWK3OVmDIzsh8l0BwYxHeAS4bfE0TIpf5Zkm9cu6eocN5UNiYv+EiBlGLNO
         7lKDe7aFYGzTGEMLxmXne+I+NLPrLSXXYQJLmubNsOQiVV/RUzl5fwvVSAERnkolUEPq
         gh04mVddCbKIXbExTDB0QM6S5xRCPVB4VocsUSoTmLJgiVYCvAnWPYeojPgTkCnHUgxh
         V8WmvgDKghT6NH1hqCesI1r1hmeEdQCwKgHrhcfqEQ09QoJsfJd+wKI7I6RaClmXu3up
         C5Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1daIrEycfFEV7eh4/ppxWhSFlFB9ID8r43bFX1aL8Vc=;
        fh=1NEaawutAjyyIHdIi/MT0cRng9m5BX7dahCPlMUla6E=;
        b=PmpbIuJE0Rv2InHncBvJASMbBmy9GC/7VxFwnJiUaRVChCPlC+37SgSMUzlSDceLS/
         purP8cblN9pE7yGOwx7Pm+97VYHffLSjtzRZzI1klKLgQoxGHGwidF81KE9bCNKTCT7Q
         YGdD72MHcajuzIDIQSfHqYUxuWk5TiiTw/8X0uRVzBf32MsFHRXsJqUNISOOAwarVPk1
         IPKinb4s9QRDjj8T18hWc7WaybNwh6rElSsvPhefDYkS43hzXZNGvEctmAl9oDv25n6h
         9wBrkFBPcLme62mKwoDNoIsS69SnQ7hCHtrgrjaE3oCGg4UHt8yPdSC3PgRsof3M7sRo
         ss/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796848915; x=1797453715; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1daIrEycfFEV7eh4/ppxWhSFlFB9ID8r43bFX1aL8Vc=;
        b=QJR7PGaha5v7uJKpLuITyAzAlIdKAlDWE8/L+ajwdIZJKthWRVEgx1aleADgFyrDBh
         irGlL0OCrUx5Duw0MwPmJFy4ENFbSe2z15vwxdfLQ6FfTvw1boyLzeMigDH5Az64LO78
         88UQrx9vVmLST7GF7UB5I6y3T2OnVewN6bvyDjkaat6IgJOoH6PJDVcKR9yTxcy+EQAc
         i21VCMI0e7s4WNxFbLiUsVBWYC9P0OO9iMudmfuEgFPiWko/Mp/L6DX4cW1jLef1SMxE
         m3ACrcci2mEd2EA5gqH/hidfrMB9ndzjxChW6wDdwea+Kxnvi6Ahr5Stf8jE+4GqdFR0
         V5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796848915; x=1797453715;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1daIrEycfFEV7eh4/ppxWhSFlFB9ID8r43bFX1aL8Vc=;
        b=DVFkXE8lP8XmlnuG1D+LoZoZaXI8nWubGfJnyucuB9JXjg2OyHKuKvOVKtmAySyqqJ
         mZ7OcP3xxq/jeyn7hsf1itH4FZcjZZLTlJ6+NQANlOJMviponKGJ8fn1Bik7KFyQJb0X
         SHKzMJLpzCgbN60527hNZbi93h5j2O8BmzJgr8LEKQDc0ZXnkp+ldoAhoOmpq9tN8Mdf
         lW0waXZie2wf6X/uNjYTQnZLIRMvC0AJMKNL2CUGimHp3SI7JosvWkvBTkPM8+tRXtuA
         6UfGg9iC35XYh8eShOUR2Z6AaX1FfP7iMf/k2csr6yr9vlUEr9OJQAVhr+XAj4ddaWJY
         3T2g==
X-Forwarded-Encrypted: i=1; AL+hErHTAK51UeIZ8g0pxgl2ft8EBXRebMFOzthM1FLtIYxO7RZox413+dZyXFlLT3XaMwF+vdpmmo7n@vger.kernel.org
X-Gm-Message-State: APuU4Z+dIXlN427dvYzIPSyqsRy/PXzjRr/j6IpXxdfAXe/gyBc2Okt2
	4N67D8Lk1Ckfu6RDbGOaXNC41+k3u6wARRZzH0+Db4nHAzEx5NuyyPuQjDfdFyKEvNngCbBU5lW
	P0gOrmiPe8Afqgkm7/d9DJC8mTy0dr1E=
X-Gm-Gg: AZFdTZfv7syXwfxOTXLPvh6iGKejF8APGxjfn9SkpimA/1/eXKVOYWEYQyE1oNZH4LX
	C3TBiXb/j2bwTv17XXGxKm8sh4hEGrGCcej3qZPSMayyiJkVKhFfv12Zv3LyO9JTifbI5zR6odP
	WSZGnzzcPEyYtx+tl+ladPiOyE2rrxRU3rXRweuAaxTXBr4l7uesaZaN6HVtS9bzpzSMZ6B+p4D
	V9Lp6bVs0xqYnh+qcqv28t4rfMBBNM95iHW42SB9nxWE+OH9WXguxOcHclvxDNFoIUMuCRtb75y
	HXX0/rg5VvFEZWpMfVvn2zvgU2LwS+ZH23aPvUDlPl4E+L7/F3fcn9U1M3Rso8ul3oyMKb/Lysc
	5AsnO3TeNebysU2eYvLoe7eAlUlxMV+br19suKqs9v5FdBoUaiO20t/o5PH/iG2elyclZIKOKox
	yB5puO7bDaFeu+sPaij18JP+0nXl0xPHGW758jDt1fHIM2eoJ++jBejNcXdw==
X-Received: by 2002:a05:690e:4005:b0:67c:f0d:82cc with SMTP id
 956f58d0204a3-6802dad9801mr1911195d50.25.1796848914822; Wed, 09 Dec 2026
 12:41:54 -0800 (PST)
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
 <CAEjxPJ71DdXD5u512L+JNJ4ThomRApKLupCP3GnnRedG-G2M-Q@mail.gmail.com>
In-Reply-To: <CAEjxPJ71DdXD5u512L+JNJ4ThomRApKLupCP3GnnRedG-G2M-Q@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 9 Dec 2026 15:41:43 -0500
X-Gm-Features: Aa3M54q6J7P1ftKBgoQ0cPy1Q6KbWMyn9g6XNomN2wVnSPhaVoBlBoZoNYjJBfg
Message-ID: <CAEjxPJ7pH+qicLT_mazOOmOV8+vLR9UZGGgFHRjAR3rV1YgCNQ@mail.gmail.com>
Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in permissive mode
To: "Sloane, Brandon" <bsloane@owlcyberdefense.com>
Cc: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:15=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Wed, Dec 9, 2026 at 3:06=E2=80=AFPM Sloane, Brandon
> <bsloane@owlcyberdefense.com> wrote:
> >
> >
> >
> > > -----Original Message-----
> > > From: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > Sent: Wednesday, December 9, 2026 2:02 PM
> > > To: OWL Patch Submission - Brandon Sloane
> > > <bsloane_git@owlcyberdefense.com>
> > > Cc: selinux@vger.kernel.org; Sloane, Brandon
> > > <bsloane@owlcyberdefense.com>
> > > Subject: Re: [PATCH v2] libselinux: Allow unknown permissions in perm=
issive
> > > mode
> > >
> > > On Wed, Dec 9, 2026 at 12:00=E2=80=AFPM <bsloane_git@owlcyberdefense.=
com>
> > > wrote:
> > > >
> > > > From: Brandon Sloane <bsloane@owlcyberdefense.com>
> > > >
> > > > In selinux_check_access, we first check security_deny_unknown, and
> > > > allow unknown permissions if that is not set. If the permission is
> > > > known, we proceed to invoke avc_has_perm, which handles permissive
> > > mode.
> > > >
> > > > The above leaves a gap when security_deny_unknown is set and the
> > > > system is in permissive mode. Under such a configuration,
> > > > selinux_check_access would fail on unknown permissions prior to
> > > > invoking avc_has_perm. This commit updates that behaviour so that
> > > > selinux_check_access treats security_deny_unknown as unset when in
> > > permissive mode.
> > > >
> > > > This new behaviour is consistent with the Linux kernel's behaviour,
> > > > which allows access in permissive mode for unknown permissions, eve=
n
> > > > when deny_unknown is set.
> > > >
> > > > Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> > >
> > > Unfortunately, this collided with a patch that was just merged so you=
 will need
> > > to re-base, but see the feedback below.
> > >
> > > > diff --git a/libselinux/src/checkAccess.c
> > > > b/libselinux/src/checkAccess.c index 3cdd2413..9894a193 100644
> > > > --- a/libselinux/src/checkAccess.c
> > > > +++ b/libselinux/src/checkAccess.c
> > > > @@ -1,9 +1,11 @@
> > > >  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
> > > > #include <unistd.h>  #include <sys/types.h>
> > > > +#include <stdbool.h>
> > > >  #include <stdlib.h>
> > > >  #include <errno.h>
> > > >  #include "selinux_internal.h"
> > > > +#include "avc_internal.h"
> > >
> > > This is already included two lines later.
> > >
> > > >  #include <selinux/avc.h>
> > > >  #include "avc_internal.h"
> > > >
> > > > @@ -47,11 +50,13 @@ int selinux_check_access(const char *scon, cons=
t
> > > > char *tcon, const char *class,
> > > >
> > > >         (void)selinux_status_updated();
> > > >
> > > > +       allow_unknown =3D !selinux_status_deny_unknown() ||
> > > > + !avc_enforcing;
> > > > +
> > >
> > > selinux_status_deny_unknown() calls security_deny_unknown() on the
> > > fallback path (if we fail to map the selinux status page), so that wo=
uld impose
> > > the cost on every selinux_check_access() call. Better to defer it unt=
il we know
> > > we need it. Note that security_deny_unknown() can also fail if we hit=
 the fd
> > > limit, and avc_enforcing might not have been updated yet since the fi=
rst
> > > selinux_status_updated() adopts the current sequence number without
> > > processing the change. Consider instead computing it on the error pat=
hs with
> > > something like:
> > >       allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
> > >                                    (avc_setenforce ? !avc_enforcing :
> > >                                      selinux_status_getenforce() =3D=
=3D 0)?
> > >
> > > >         sclass =3D string_to_security_class(class);
> > > >         if (sclass =3D=3D 0) {
> > > >                 rc =3D errno;
> > > >                 avc_log(SELINUX_ERROR, "Unknown class %s", class);
> > > > -               if (security_deny_unknown() =3D=3D 0)
> > > > +               if (allow_unknown)
> > > >                         return 0;
> > >
> > > This changes behavior in the case where the lookup fails due to hitti=
ng the fd
> > > limit rather than being unknown; before, the
> > > security_deny_unknown() call would then fail for the same reason and =
we'd
> > > return an error rather than allowing it blindly. Better to leave the
> > > security_deny_unknown() check here at least until we resolve that mor=
e
> > > broadly; we don't need to optimize this code path.
> > >
> >
> > Leaving this as just security_deny_unknown() leave behind the original =
issue that permissive mode is not respected. What if we were to do somethin=
g like:
> >
> > static int deny_unknown_with_permissive(void)
> > {
> >         int rc =3D security_deny_unknown();
> >         if (rc <=3D 0)
> >                 return rc;
> >         if (avc_setenforce)
> >                 return avc_enforcing;
> >         return selinux_status_getenforce();
> > }
> >
> > Then invoke this instead of security_deny_unknown(). I think this prese=
rves the original behavior in the case of errors.
> >
> > Looking at the surrounding code though, it looks like existing behaviou=
r would be to overwrite any change security_eny_unknown() wrote to errno, s=
o the case where deny_unknown and enforcing is set would be indistinguishab=
le from the case where there was an error looking up one of them. That is t=
he existing behaviour, but I'm not sure it is what we want.
>
> The intent was to use the logic I suggested in the earlier portion of my =
reply:
>       allow_unknown =3D security_deny_unknown() =3D=3D 0 ||
>                                     (avc_setenforce ? !avc_enforcing :
>                                       selinux_status_getenforce() =3D=3D =
0);
> in both places, or introduce an inline helper that returns the above
> and call it from both places.

Sorry, the trailing ? above should be a semicolon (;), now fixed above.
