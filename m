Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797450630;
	b=p6qX43aeLojb0g+LqD6cUa+kdzJiLKFgH8AB8AErUZR1/tVK24nR6mpfPdzWmsCV85gi
	 gsZLhVYgIVqH8n1lYZ7fafj/eMK9Xl6X4+Tfd7P4BJmVrNnFgxhZL0WTgGeMercq4ogNn
	 sDvH7LdcCmtBdjQRfx5wEIn2M4OU0dbMDyjuJSz9D4eaYXQXMrp91M8RCU2d750LAE+kQ
	 G/iByMk3jYEb7qdTgYRiZlYVJFQYGJRe1XVIWwO6x8o/vGLJyxnxplTefv3Uf9Nslbh29
	 sDfUsk4rw0JzC8VW06RG1DDD97/acnMgGJyGv3wOTwB58bkWhix7BY0S2ggmv37SQ/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RSA4Ahglsno7+F0oqo9feI3h5O7DrKCjim9lZvw9VHY=;
	b=wDPsor9nQAt/ZD1J3D30E/wGvwSCHLBo0kdswlDYhEiWJbD3y7U9LDlQOab9lNIitva6
	 giAlWijxI+guT0IOXFpq/EvWtOxp0NKvwa9AO7B6EoW6VogSbqF0gvRrCOX7ZYPROY5PW
	 OayytabbNn+1i9LWpSIv0OY+jGB0D4nV7e+8bG9KQ11k0GbTrvtxb9bIy9DYwMcHdMNdF
	 GT7Gs1vBhQWMrkcklFYYvzWwOZKQq7JDmIMCQ/9Bb+KVZYt0agvE3p5asmMKfE4YAWbek
	 R8mNtE8LlVkwm9xYRSvoZ47pJ0+CkH56q9uusukbWfwTzh2/Hn9oX+flrm9ogG7E2oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIK2C6wc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1293A606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 19:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1293A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIK2C6wc
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9244388f85cso4891926d6.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 11:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797450629; cv=none;
        d=google.com; s=arc-20260327;
        b=VT9vA7zhoTNDptbD5lzepP6yZU0IlrM5uA+W9NrUzZ3SzKJCRHjK1vN4cTuyKZ76q/
         B3T4YgqyU/IjbgwuJRJ5RvFs4AZ+t8OH7wS28cT1AfB/fe+r576x2xJoF6ADUA1nM/vo
         ve5UzRo+WkIl+qWsu4i0OOFOb88bhK49Ak5QYcWnc0y7kR3WONU61xaXGr0cIq9LX1a6
         wDhlQcdZR7e7jbrdDY8pg/5kcYJ25MqzfDSaF/WrcuXFN2hYd78c5sob//1r7SRAWufu
         2ckNIf1wb+d7Sy4QljB+NFG4L45gdQN9PjLRnF2IP+Q2tSKvKWOacFNrSWy/N8qGarEA
         v2DQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RSA4Ahglsno7+F0oqo9feI3h5O7DrKCjim9lZvw9VHY=;
        fh=RZg1qVlGLSPT1VNDhy2UOUnqru8uW7d9ECMtvJdfTP8=;
        b=PuzXkAx7jSB9cnSOtQUzFyyMRLesCQk0JCIfmYIRkbQzFFSOl7BSkwNokqbJjRrNZ3
         fWCYKoEqVvkQiArLertta7MHP28c7CSNoSfB0qKC/KnE0TeFhdQ/LcZNrGbhv6Kp40bh
         UML58LEdZg3oatAtqVNEcdHKyGkoFPSXek3lldF2wEa1FhMxIo5cLsG5wmz9PAXU9eRe
         VCrjgQEW9Tiq0VvvhAQwyK1e9T0luxSgpPJVRL2OEyEYHmSxdJOV6sNwhS00pNOm8gOs
         JUF5OtgrRr4WJO5odBt5pWsCt1Z2bihrJSqyJmIVQZrZctIvVEQINH1UIsHZxXyu2K4n
         THyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450629; x=1798055429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RSA4Ahglsno7+F0oqo9feI3h5O7DrKCjim9lZvw9VHY=;
        b=YIK2C6wcedrdrxAKOpOJTyqV1UQUYziaanTkijarHhnRJ6kCO52Xu+MlL40qNxm3VP
         7YjAW7f13Eday28S3uX6qar3j3S6H3/Aif7YbutMiUmFIhsLrSl1J+ikI1aa9SHMbHPy
         +8pDhg828mEoTOZVfBvvsUnKwavU/U615vucLA+DvBy3WS/wEo0DTV5cJIxJoj7aIEWQ
         VBxOQ2hWtsWBNw5D7k7N449NvNbg8fh1XGPz7phBDCDGzYXqzh6kPnvaj8a63vpCPqSV
         UXxAxUsDJVBHE+6UjG6VIcgGGM3KWxoG+UYg9PI6xOwY6FvK5VOz63genBNnb3pkCasL
         amgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450629; x=1798055429;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RSA4Ahglsno7+F0oqo9feI3h5O7DrKCjim9lZvw9VHY=;
        b=qVFBsPyVvS2vgaa0GqLtFuJ5MpaR6BUkf23Ngw6myNuvH5Xr3R7Hy9p3xKRuhCai8F
         PgW1hpYtLahcMk0mPvhIACkO/63yzRsGZEALr0NHRLIAgSy6zaL9mFB4FDBJsFjrt3NK
         H0E9xayfrSLa4b9WDI8qdRKALBec3TVZAmGY7lFyT10iVqaG6HHzpSxTyDT88OXwJIgO
         zPTnjKVPu7BspJDcE5tZvLLJHImJ0HaryBC50gNczRl52dts1FSFjkbcAWMfHwcTmWby
         qgCmdsV90cAiMa05tiQC67XW9Ay0z/+JHOcEzyloCGJ1op/5On0OgF03S0EGgcGBACju
         SFgg==
X-Forwarded-Encrypted: i=1; AL+hErEW0rxkjgV6Va/FVeVj75ZkxI1N9mXTcyl/A4URREEUtrUvfj1vmzx8XK3YqS7lzFCL56qn2mV4@vger.kernel.org
X-Gm-Message-State: AB4q+uFOS7uu9uMiffztfPAG+CVGE+0On9ke+tilegkFXSH35sVpAHnx
	PgNxPOxMYtySBqem8cCti1HBt/wNs0DSozLoyHjsgsm0pq42DAYHf69p3Fc6FMcZQK5Nt9gpiEi
	LEd0lv6kpQXI9Z7+aWKWbmY0dVIS3J6k=
X-Gm-Gg: AZFdTZf2uUevY2PAoAC3enyva4x9GsKJZMzhamzqOBDHQJnVyEZmClJ5QDh/Q2/40CY
	qY7g8t8PNMpQXgd8gVMLWrZj/26SiPjz89jEBaT8a1+bNWCxLAe9eGp5y3DK2x5WNVtnRHWmm2t
	OzKYU8RsW3hjvVUe7JCwiN3061jryPpt2va9yYOps9GOQ4kYzqFhvw0Mqm3Xqert+OopYYaPQtw
	yJwQo8iWnf6YAfboyQPrg3tte3pYa4WOnJn1rBoojq98kWeXa22rcESovfVQ2lzU8N+Z5StMuR2
	AmnPV5BE+Ym6IP3OutZnNYm63FOtmeYX15Y1UFoLAhTKTu1KuxqQyotczOsVmmMcJobk2Q4QdV1
	xuoS6KA+Zq8lNPgdBOJCpwtooTGQMBc/1BAFtUAhe/QvQG5OwcOs86wwHy9t4+Ei5Dpigt7INsa
	pO5r9gSL8mCMrdo+Wgv6MPW+NHPXWHM98vAi0TW4YeKdegdKlqhN78PVh3rSo7iDayp5Um/jkzf
	AonSUemoyNJHdKNVulziZHgzcmyUQ==
X-Received: by 2002:a05:6214:124b:b0:921:2245:73c2 with SMTP id
 6a1803df08f44-92436805f4amr61476546d6.20.1797450628810; Wed, 16 Dec 2026
 11:50:28 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224949.306324-1-jjanasek@redhat.com> <c9d4e65b-966b-41f7-99c3-12cc842f16f2@ieee.org>
In-Reply-To: <c9d4e65b-966b-41f7-99c3-12cc842f16f2@ieee.org>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 14:50:17 -0500
X-Gm-Features: Aa3M54osRXlo-gyU-pP9IQhGXsA3DNke40rWDBBZc2lTFrJtX2CqSJVUBrML384
Message-ID: <CAEjxPJ6sNEr+K6D4RKm9uRHUWzbjqaNU_59o=h7OvHQnpvt7Gw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v5 00/17] libsepol: add public API for
 policy introspection
To: "Christopher J. PeBenito" <pebenito@ieee.org>
Cc: Jan Janasek <jjanasek@redhat.com>, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:48=E2=80=AFPM Christopher J. PeBenito
<pebenito@ieee.org> wrote:
>
> On 12/15/26 5:49 PM, Jan Janasek wrote:
> > Hi all,
> >
> > This is v5 of the RFC series adding a public, read-only libsepol API fo=
r
> > policy introspection.
> >
> > It applies on top of the series "[PATCH userspace v3 0/5] libsepol: MLS
> > category and sepol_user_modify() fixes", which has to go first: it hold=
s
> > the fixes to existing code that review of v4 asked to have split out.
> >
> > Thank you, Stephen, for the v4 review.
> [...]
> > Questions for Christopher
> > -------------------------
> >   - The new portcon, netifcon, nodecon, ibpkeycon and ibendportcon
> >     iterators duplicate the existing sepol_port_iterate() and friends.
> >     Would those work for SETools? If so, I will drop the five new ones.
> setools iterates the ocontext linked list itself[1]; it doesn't use
> sepol_port_iterate(). I didn't look at the patc, but I'd say to go with
> what is consistent for the C interface. Then I don't think it will be
> much of a problem for setools to change over to it.

Just to note my agreement here - I am fine with the duplication for
the sake of providing consistent iterators for all objects; we can
deprecate the old ones.
FTR, it's my fault this wasn't done much earlier in the history of SELinux.
