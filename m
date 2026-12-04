Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390031;
	b=RPlFgKRMhpiid3Nmg9hRa3/sW9Fxh5gDyFHMcw4R8EBGkD7KbrTjCcmrrsYCnyhpzNqo
	 tNkcJpGdP0L7pwM+pEOl8f/fYBVgDLr/pJ/xDDcO2kglIodZ+wX/3mID69Saqxw3Q0b5p
	 hNhdvjxPjJaZr4B/myW0l44APtsN50H6EF9kcXo11ux+O65sBFymeXk5pffTDRV/MwQZR
	 8c93J5acwbmO98/5LmHLkfPA5WpwdYWyTJ4pt+cjw0RuJNBcJtSbDr+PBI6WIb4Q5tqjo
	 qLol6QuUR+UqnXCnSxg3CmRZbYk+4Wg3Dela/n11mlAcxWftEHySLQk8gxtchQ5m1Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=J15Mt8e8YE3oJsgRZTmGM6V5U1uPX0fJ6FhcbHF6M6E=;
	b=APyfjoHXa9Uq2wYgPUjhYCyvq+7GCsnrw2Uh7AO8RzSeKkx+wWY0/uexFsay9gy5Mw6Q
	 1XFCR9T5KCiNsu8uwBK6nUiAJ1d1nZAVFMmna9n1rbJqq67M/vh8davt11Q12qczX/2Lo
	 yUvR46u0yOW07vjMPwl8RLrtzOm2ne35MMW+3KEdIn713KJyqtmDPh7jT2VxA11b8hqRQ
	 gwdM1PS8mZlPIVm3cm7OY0a4VEQUBSp9ioBv3PQz1KoeLTUZ50o2j4igav4x2hHWsjqdp
	 74GR/KuKke0kT4rOYh8t08llDU9b2Tf2KP9k+ZjSog1/C/kGf0LGtIIDdxCF3OH5l0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tejT2A/P";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07F8606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tejT2A/P
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67df3b1ca06so886988d50.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 05:13:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796390030; cv=none;
        d=google.com; s=arc-20260327;
        b=ItXFH7/JFN6GVFL9mNCktpsO3E/gvBN/u3eX4ymd8LvzpeJmRPtp2FYAKf5torZ+/u
         MpsLbEk13mPf8x7a1++iYvBRA8JWk0Oewvz6ZwnMxZRlrWXOnYwgUagbkwqexAqjc3n6
         V9Jq3LgIkldOypSeyL+drJiTicUnhf5bI9m7gxkLAGpDgwKO+mZjySTH/3Z5u9mRVtLV
         Hov+qsvm04v7JOtLmt333WUe93Ve4Ol5yrBQz9Ue6b/1XpJt5n5opxGUMOhjplJmjFE4
         u31TXC6r2nHBXIh7q68CSOags3hjzxTlB61MwaSZ/XOa17F9OTYm6ttAecS/CvZ6Nu9j
         Jrfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J15Mt8e8YE3oJsgRZTmGM6V5U1uPX0fJ6FhcbHF6M6E=;
        fh=d8QGsxO2jtd8xcFWRfl7wxVp2RFnJvsKs3RKxXmWNEE=;
        b=M3Doz4W5mDkxwER2xxaNI8mPcWMCIAzXkmL8G1o/j3QI4GfsUspqsDiDoFWoPcjRi8
         wAzVk4i2/sRY2plN6kWeUS3tIpQ5R22l706qq5IQK772T+o7cNw0vqM8vXV5U8eGs9+H
         o7OyDG0SixKuCtoe7p6r1SNXX2HZo+SZoeHvJ3/4djlMxVjymBb1gt01j8f8L0s5YI4w
         tQKARg6HsWads6nNXHrgdLtCi9HS65I8p5uT6Ffu1bCaeqNHMzJcnLo6J4v+bjDqrYHr
         tlm5Rdjmy5WJnCKx2yZJl5NrhctmH4rwCKI5Ju0smaFUhaLeco+qu+P53vXWCiMSQ2mC
         +XcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796390030; x=1796994830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J15Mt8e8YE3oJsgRZTmGM6V5U1uPX0fJ6FhcbHF6M6E=;
        b=tejT2A/PWJplBx32vaXNVmqTIQFzOJbrVooZyjCJb/49AKnqseKyROVGNXE9DpJN2B
         CxKOYpYdTZkR4bXsRycG1RVSxX72ZsyeLvfdlp0z4ceKMk7bdLSPNDtR2Iv2ba03VJpA
         bjTJenn6O5YrXciKulgT/aNcBc7X9jb0KkfcNiP/YVLeuYFqh7Pjtqj3VXfd+3FHOyK6
         mRROOd9aN3VNWQYMrblAbBXrkOjRIc4oJmKLXvnWZEFX6hm1hkSCvVS4RpSDdigfOD/n
         Ggup6wHGv5PoxAN19hl0rkiG+FzhAn0T7hmMav0k73JoYKDe2ff3EsBn49ypYlPbTPcA
         xRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390030; x=1796994830;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J15Mt8e8YE3oJsgRZTmGM6V5U1uPX0fJ6FhcbHF6M6E=;
        b=xM53AIupkUZA8EJISOSm9b6tZ3ndqd/qtbAWRLjBzcuW4TkSRLGWtciJxzVOy/j4jX
         xgG/eGNnGMIDdiu4cIq9Mi804tlnxjq+omO3YKE9Krc/pMsITPm+xJb/xJ1VGsXKwLZJ
         gnD+0Z4Rh+zggUO8D6NYs2BuWeBXyP3j5avbs5vQytiBdlkopCeFxYUZXmK/Zmnbzryx
         rv2YtwAU5GCrMHFoIsGGUPyWOGSK2yyNabi6KE17//OVdDA9GF3E8YqmGQqMksd1vcJC
         O0/f5xTwFxW77hSHalbJW9MON84+8MriCMov9Ts3lAjAo6BYaIEC5gYow8PFGYWlSzjp
         moBw==
X-Gm-Message-State: AB4q+uFqZmRhWGTX2SbAT1iPh5FaAjaGGVrA5zglFrmz6kYgusZzMYNA
	6ysjiiIPZ1TbKmXWGeNKBW/MPQFQrAm9FX73zKFWvFmKmv03mZZmzEWQpSyGoFleDwo9b3reD7R
	dua3vaSJ8cq61j3WVMS0N6xHdVtvPBiM=
X-Gm-Gg: AZFdTZff7R8/mbW9h34l05zhXdZiStdq4N7ebOcHPsEUW+NyQyG639n8+4HbijKAJkV
	wH3zGsqVKgg3NrsH6ctNDczRYgPK5iSJ3M4nA1VNIC/5FHQSu2tea+v7+rd6YYVwRWYfMI15D+G
	Hy1/GbDu7DajggP4qRSvit6Yrcrc8OEJxXrFaLBmN58tdyQjpB0jCW6QPKAJYi/6HPlJuU1uekb
	EtKPouAQvLSmoU3ktxresVfEdKjyrveM+dcHt6ERosENAwB0S+OQwyKAGo/OE6h/am38g5D/FJH
	TjPN7xsLrNTq+q1ivIS51kD2gLYVmGl/EWDrcBmaCy7LqOnwUnHDyOSu4Aq4Y7zW+hYWxG/lnj7
	sCMSE31s8AIRzCL4W8s3OiETLZtgv5AZAvhw7Bg9jZMc8ydesI6OvxzCgHs3JdF8R7KYYHcKYQC
	vzFaqodmEo5YldUgzxLJlNcCig3vjF/flMEhwt8lCTReSE7QWW7gAqaXv2Y+H2Xyjl+N8iUuYmv
	UyeOjE=
X-Received: by 2002:a05:690e:1446:b0:67c:257a:cba8 with SMTP id
 956f58d0204a3-67f6ec583e9mr1364567d50.15.1796390029652; Fri, 04 Dec 2026
 05:13:49 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com> <axKrpnVB8EM5CuAp@00-E0-4C-68-00-17>
In-Reply-To: <axKrpnVB8EM5CuAp@00-E0-4C-68-00-17>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 08:13:38 -0500
X-Gm-Features: Aa3M54rz0mSRgJJ8AA_QBmkGyo2oVtfnA_i2y2vkBZzqx5bDqgjeLi3FTHrwiLk
Message-ID: <CAEjxPJ7H15VVCfEat=eu5dP5OwQHVCkQ==dHdhRquzxtn_-hkw@mail.gmail.com>
Subject: Re: [PATCH 01/19] newrole: re-open the tty via /proc/self/fd
To: Kalevi Kolttonen <kalevi@kolttonen.fi>
Cc: selinux@vger.kernel.org, plautrba@redhat.com, omosnacek@gmail.com, 
	jason@perfinion.com, jwcart2@gmail.com, cahu@suse.de, jsegitz@suse.de, 
	tweek@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:01=E2=80=AFAM Kalevi Kolttonen <kalevi@kolttonen.f=
i> wrote:
>
> On Wed, Dec 02, 2026 at 08:25:30AM -0500, Stephen Smalley wrote:
> >       /* Re-open TTY descriptor */
> > -     fd =3D open(ttyn, O_RDWR | O_NONBLOCK);
> > +     fd =3D open("/proc/self/fd/0", O_RDWR | O_NONBLOCK);
> >       if (fd < 0) {
> >               fprintf(stderr, _("Error!  Could not open %s.\n"), ttyn);
>
> The error message on failure still refers to ttyn.

IMHO that's ok because /proc/self/fd/0 is a reference to the earlier
open of ttyn and using ttyn in an error message to the user is more
meaningful than /proc/self/fd/0.
Regardless, the patch has already been merged.
