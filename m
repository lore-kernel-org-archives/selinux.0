Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006434;
	b=Hz4H4MYLLmZ+ToE+ZXvm7aHUP+K0EC2B30ELpPetphKbcb4O953oGmRPF26s+YzX0PJn
	 4uQSddzTdNvlqZKOVAiXvK8iWMNldGeANbr8ypHZ14Rr/RVBmlFU0srmp/tnVtd1o109D
	 vrsX2rrx9kGioBR04ow/HNrAjuaTpQNTuFEV0kaB4nytOcqth11yAA+1wGW0+Gwi5/JcN
	 pC/t/z78ZQbDzwROD/bDchztg5OIwh9rAn0v4mT80ZbdIFzpOnN6nfnJaoik5bQYWfDZF
	 xwllAWDZhwLlRVtCTkk1Mr3CDeQKgXzQICZ87mHEFqPZXsPkcPYK0hRuZWVk11bv12A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IMwh3FsWohEXx23zGq8BSKL3hzM94YJcoQg8XlwFhis=;
	b=QAUkvmQ8QeaCZrsqOUm+gQEfbMgMJKrFE2l+f+RJHBLqhXkNZNgdz/T08XMEn34nh5S6
	 TApx7Xp3tvngQB3aeCVDB8CGho3HmFKPQHzjkpwXns2AP0mzIotpeZwOk/fiGNht422fg
	 h3QkAMc2tReb7AfMhH4hUCw6QYoh/sqbvTwhzzcpjRIp81tXr03h8J6Pb5zww1mfgqASM
	 F+LqdDovbcPSRMhCDWWBUWnFd16o4Gx5Ap3msbtZFN3hmlK4VAtdKufkL7nvXVhPJFIti
	 D7pk9tGdLFNnsxQvUaSlFDHKu4nibftT7EkvrmDC8RdcI5pQ0tEdpd1Iz9jMkmtzMmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uoVV/zaM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19596606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19596606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uoVV/zaM
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4e04eda5aso6056477b3.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 08:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006433; cv=none;
        d=google.com; s=arc-20260327;
        b=Ckqz2m+USvAaaGU4P4FrrHzhhco9KHPXjX6djcHnkJMZPRhXoqoRDd2qNW2qxvMORy
         xhyk4+2ab7A99xFtTTMiZeCtXf9l368htMRXhHh02Z5Zn7cmkp7rC6o1JY1Zua1tdBsL
         1TYQg8RceNl9GOpF1MjRK8V2Cq2IZWxeSh7Q8uSee8C7KdQBnHDlOgNMi3yB9oFuN18f
         8hKDI2muDme+Gu17r3unckhlydayF4+Uk6E/yBiDEfsgSUvCOdSRM9E/c9oa0+gmMJH1
         NLg59u17VAD54a8mTYS0ZRzkxO3UYsODHAfsLYvRnnPQvOFdiJ+pRzpsZcf4GWIzvlFX
         Opxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMwh3FsWohEXx23zGq8BSKL3hzM94YJcoQg8XlwFhis=;
        fh=c5mgvEOH1PyQL95koPxTxeEhCzDJQeFi5M2l4UWohXU=;
        b=HLkfl1hJZ+IjqSud8tAn2KI/pefha8OxFGBzQ+cw+aSWXzvo4/sAgLds/4kLQcrD49
         tkrjUKu3oRLH6ejCBh4tqCDtSpZEGYMUDkUZTc8H8QRLvYJG1aTVtO11E+vEBdWThMYX
         4TbLRb5Q4T11WAr37PvozVX7fDaF8RuMjaNXLXnfoCCBM7FX2IHjDmSjjOPyzj5QBGzI
         ySzPEe1kcgSImNewA6w5ib0ktfFeKxt6ud+1HSfeoK1YHTjSiWJxvP/0WnY8mLzNEmRk
         xk8mAdjVde1OwgBUqqjp1Hqw7Sj0hMOVpjca55jbShdHilq6e5ftUSoM1XOvDHKdVl6Z
         5XoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006433; x=1797611233; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMwh3FsWohEXx23zGq8BSKL3hzM94YJcoQg8XlwFhis=;
        b=uoVV/zaMCIT+zCDlwQTF/l1EtOmIE8Jtj1x3GcNi5QET4Fa8SRXxYC5vh/PACr+PIK
         cOUDoYaCM22ivozhPQotsdH+3JX+YMPlQZ10npOlq+Iwns4rrvhYWC24ZvfO/SznvjUd
         1pdJvCtDBdAqGiHCKykmNL5zBcU/t9vLAshD7HyIzfhkWD8R6ronXRFOE2Q/Wn6I2Ask
         N7kptxFkq6nffuqZ6rvBd18L+8RSQ3omQJrEY2yra9Gu7C1ANc36UTWmQ2V9+k6bms/3
         ppUCLkWltse30gjf3YOOEWTok+bAzJtTu7Pvstm8QInNpIq5+p6UWqJgTj7jJplPFV+f
         +bvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006433; x=1797611233;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMwh3FsWohEXx23zGq8BSKL3hzM94YJcoQg8XlwFhis=;
        b=jz95UVSYqqn3HajMnX04E1bBtj5PdqCr8buLkI9yELkXqkP5rAKgFB0iIWpZRUmTIn
         J3LqoAhsuBcDm3k2s/KZwhfvmKDFAgP7gkcjDBhczqrPl7Ltpi8MEL6pyWNrx9dAJl0O
         UQY9Ztfs3DCWgmWb7LJhF72iePMv75OzuQGqi23gIkEx/M5OLOctV4YLGRTnuGdxmPi1
         U9Yd19BWjmQG2w/dx6eJCt5Ly0oxQ+tEw7lOHdmlIcNLlMFLCvc1Ra04kaAVx8RdeHa/
         /OfgrLqlba53FBP7EK2yXTbpqRl0uELEu870xIhu/i6nHtFyuQXBhmwzFgguwKetmW8a
         5SOg==
X-Gm-Message-State: AB4q+uGqTc0CZxhUPobk1hdRd+A2H4prDFvcfmAcsg+pAkVNgL9p8TCO
	Y2+dYkNIIoZquhlRd1f9G6bCkqvjW8+PzSFCMDxjsaT7W03fnSv/NIVwfVMee39naQti2IkIX/J
	5MuwlReP56OCi/8peJL203tZyLEVR7COsjhAR
X-Gm-Gg: AZFdTZcKYl0eemNF2w1/LVzchhyrP25DlP8hGug5EuWq30/EJyunmVQbmvJ7NXaLXFy
	GoXDDD7FkUefhG2ddmcvFLO6IDAhSeVjclzJW001SuDt1jv+yl3jSR9iQkA6PBqkCund2tKXv+o
	mNXvLsNo8W35zR9+6Q4S/uNFnLrRPuAi9gC6l1PG5WQhfg/IK6fObl2V4R00QO2AZPK0c4WvAY/
	GBCIf7Jgb/tSaHRPumuLPvTJFp6s5i4k6IctB5w0wLa7EI6h/BQ/hPi2RDnAgiNTcYdL5hg92ww
	3DyMdZvyDG2d8Dwolc7mpPmHr72yWzKbk+9FsrWsXxYuV4T+WDRGpUjo+RSGGlEOuT1srZPdZAK
	cLMdDO9klNy1kWJuHAzx9XkPb4RgvH9co7fDmBiC20RojCbP144JQPnaach9sYqkzjfwxLp/GHC
	dawkPDdE3FS51iY8Gh7RDspQmhY1tA/7/OgEOmQSeNhUcRn0LNrh6CXPrmPKTVv5xWsgGn8e/ik
	72PU3aKRU9K0vVxoqNUZWKYtPAsUQ==
X-Received: by 2002:a05:690e:1486:b0:680:4e58:eacf with SMTP id
 956f58d0204a3-6804feb7b6bmr2047336d50.8.1797006432865; Fri, 11 Dec 2026
 08:27:12 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
 <CAEjxPJ74hDiTBkAfUfOrS3Qkez5MdVt8WsR8oxNr1=mNf=9obA@mail.gmail.com> <SA1P110MB1661D012DBCD603544F02FA2AC53A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <SA1P110MB1661D012DBCD603544F02FA2AC53A@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 11:27:01 -0500
X-Gm-Features: Aa3M54rUP0iy6j4tZYrQSKAFNxjNyzm_NcJdHqhEGMB69m9Z4PHYYB0b_sl6y2I
Message-ID: <CAEjxPJ7zudjfJh3eG0DguUwC+y0-VnEKXzfRcX15TGzP6+o-iQ@mail.gmail.com>
Subject: Re: [PATCH v3] libselinux: Allow unknown permissions in permissive mode
To: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"Sloane, Brandon" <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM OWL Patch Submission - Brandon Slo=
ane
<bsloane_git@owlcyberdefense.com> wrote:
>
> You can apply that on top of mine.

Ok, I'll queue this after we cut a 3.12.1 release with the recently
merged fixes.

>
> Thanks.
>
> > -----Original Message-----
> > From: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Sent: Friday, December 11, 2026 10:03 AM
> > To: OWL Patch Submission - Brandon Sloane
> > <bsloane_git@owlcyberdefense.com>
> > Cc: selinux@vger.kernel.org; Sloane, Brandon
> > <bsloane@owlcyberdefense.com>
> > Subject: Re: [PATCH v3] libselinux: Allow unknown permissions in permis=
sive
> > mode
> >
> > On Thu, Dec 10, 2026 at 11:36=E2=80=AFAM <bsloane_git@owlcyberdefense.c=
om>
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
> > > ---
> > >  libselinux/src/checkAccess.c | 13 +++++++++++--
> > >  1 file changed, 11 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/libselinux/src/checkAccess.c
> > > b/libselinux/src/checkAccess.c index ea5bb20c..8f8739b5 100644
> > > --- a/libselinux/src/checkAccess.c
> > > +++ b/libselinux/src/checkAccess.c
> > > @@ -1,6 +1,7 @@
> > >  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
> > > #include <unistd.h>  #include <sys/types.h>
> > > +#include <stdbool.h>
> > >  #include <stdlib.h>
> > >  #include <errno.h>
> > >  #include "selinux_internal.h"
> > > @@ -18,6 +19,13 @@ static void avc_init_once(void)
> > >                 avc_ok =3D 1;
> > >  }
> > >
> > > +static bool allow_unknown(void)
> > > +{
> > > +       return security_deny_unknown() =3D=3D 0 ||
> > > +              (avc_setenforce ? !avc_enforcing :
> > > +                                selinux_status_getenforce() =3D=3D 0=
);
> >
> > Apologies for not catching this earlier, but there are two more cases w=
here this
> > can end up returning true for an unknown class/perm with deny_unknown=
=3D1.
> > An object manager can call avc_open() with AVC_OPT_SETENFORCE forcing
> > enforcement before its first selinux_check_access() call.
> > On that first check, avc_init_once() calls avc_open(NULL, 0).
> > avc_open() clears avc_setenforce before avc_init_internal sees avc_runn=
ing
> > and returns.
> > So the ternary now uses the system mode rather than the caller's mode.
> > With your patch and a permissive status mode, selinux_check_access() wi=
ll
> > allow an unknown class or permission even with deny_unknown=3D1.
> > Further, selinux_status_getenforce() in netlink fallback mode is a cach=
ed value
> > rather than a fresh enforce file read.
> > If the netlink receive buffer is full and we end up losing the setenfor=
ce
> > notification, we can end up allowing unknown classes/permissions despit=
e
> > deny_unknown=3D1.
> >
> > A fix for both issues would be to update avc_init_once() to replace the=
 current
> > if statement that sets avc_ok to:
> >     if (selinux_enabled =3D=3D 1)
> >         avc_ok =3D avc_running || avc_open(NULL, 0) >=3D 0; and to intr=
oduce and
> > use a selinux_status_getenforce_current() helper instead of
> > selinux_status_getenforce() above, where
> > selinux_status_getenforce_current() is:
> > int selinux_status_getenforce_current(void)
> > {
> >     if (selinux_status =3D=3D MAP_FAILED)
> >         return security_getenforce();
> >     return selinux_status_getenforce();
> > }
> >
> > You can either re-spin your patch to include these changes or I can app=
ly them
> > on top, your call.
