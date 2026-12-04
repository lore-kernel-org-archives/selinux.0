Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410030;
	b=yM7zij+AXLgFbhZaA/g7t2h1grDXtp0b/Sim/nLWHakBjo3aUS8VBBQWl3p2BROhcF1x
	 tQB6h/W+zd9DTwy7+qKrTOUFbze+M++pveUYilRG0AraKKJ2DJWTUP3RDFkUpr6YJxBf2
	 H0OnsIT9LE8T6xrep99NxbNtf53MdE2hVRVhjkM6PaTM89pP6l4aoh5oLLvVSXwgy5FqF
	 Xj3Gl+ovpJcJQZSRxW1dX83KhNVTAA/A2cTvLAbHGVSioet3Mh1cyChqjKuR+cU3/wLU3
	 3zy4SQkuZ4sMP7BlE+TPdg28uh+Dwl+BnQdAwGaAwzSq62qmTuYxgfNDCqi1UVGJv2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MGQHCl2l04x7Yn155ZB/kzAtWlix4v2XtO1fPAcIaTs=;
	b=I/jMkdTr9WT9qqCsVMVUAnlkPZDCeU3N4ZUy6ERFAZ8dggs/sCa6SJK7Fvo2xYePFM7J
	 RhgK5PLWs/UAheYYmzIRdg9DNg6jWhsbfM2bHB4qApzRjBT2CEGC/NKDQfKD9SVPLWXor
	 GrtonFNXT0N1mo87uEI6PrxHnWp1bOsbnuHNnJ+vGMdXn9hs19ZtR0LkKdZB2OPdpaU7k
	 Ds4yCE8mEl8fzXhIar1nlaHcG50DfCh4jX3aBeU5WlqrFuifSpXyA5pqUbiqYCHy+2eXn
	 4QkmFnSd4Aj+Fn974hpFa/jj67YgrxFnkLZd973F67JOHSGqw1RbReBsNghhztCWvzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZv64AxE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8673606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 18:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8673606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VZv64AxE
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db35e7953so1185382d50.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 10:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410029; cv=none;
        d=google.com; s=arc-20260327;
        b=qqMLQf+qZv9F2seLxvMvm5fB3QoYI+diMOIVzwXmPbYKjxlar5wq2fdG89G0JkICXf
         SpzXaPNEJCtAZWIwnHYVYleP0lkBiOpN1ZFNoF30yG6n/XI9LVb4oPaVdtxqZ/zDf/GA
         +JD6ZMAy0ABHxz2tDFW5Gb2MgPFUxUJCDK/JGpnXNkovq+6WXEeUm0GvlbNk2o+nvWZK
         yeODJujrNhnqXD0+0KWVelH/1XYs0ysuPc6ku/l7ow0RMv4B034s0Lx0YZO+7BbAnWmU
         Tv1ztAj3NIv7InxCsquicNfVp6hzeg9L/qwJyHvWAEXwaSvVjmjldzAttcIDmczLRjk1
         biqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MGQHCl2l04x7Yn155ZB/kzAtWlix4v2XtO1fPAcIaTs=;
        fh=ld79FUC8ZpuLrVgCu5hr/HRc7KesE5UCLwUpwDwdBUg=;
        b=P7msl4D5T/Ngi6G6xxzNlP9rQAH9nIEiDaGTdaq9B813ITs7ndvvdnd+DRELX2UKkM
         T1NVyZDIJEeAUDWsMMmlb4i0sEyP2pJCRV9HDpE5IY71aCT0xPuTU9ULIxd/mrFbhXLJ
         5SfmPAox7OfjhP1+JHZsS6DvXi57DNoosRiWwohzIWOG2uKMo52VdV6+5+DoSsfT8TTh
         1ipAEPP//5KPJZOjYiem3wYdaiYsiGO/k2Tkeo6xekzYa85VrGtAAhDdFucC79Q3A6Ej
         mpZGPaoG9ydh4hZi4aZrMAMqtn/65vo1QESC2BUncplbw4+Ez6fRMs9wSmezxTw9Cr4s
         7ZPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410029; x=1797014829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MGQHCl2l04x7Yn155ZB/kzAtWlix4v2XtO1fPAcIaTs=;
        b=VZv64AxEonD3XoYj/8bIYKbLVVhmM8orIMle/+UXbvWT7XhKVGB8VgVm65UsBri2mt
         SxTmVeBkxeARNQdh8DpBb3lKK17RG3KSbnV+Qb/8mwvCDVVIeioJNhFqBKs2hz1mU2V8
         IhQgNLEzUROXRlBPrd6RwJp9zH0u3aQnKFZZbHUps8TkI+K9BGVL72jaHcNVkBHaUQND
         q2Vz0l24Lkfj1nyJta7NehjFrXoWd/1mkbMBN5GP76cJUglYqgKLMx9KdClfnRWw0N6t
         QJujFVGmjqdneAGhgKI/ck0uvQatHSNqZXKneFFZ5HK5SqgCh0fOgbyLsIhJsyuG/5Bc
         bM2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410029; x=1797014829;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MGQHCl2l04x7Yn155ZB/kzAtWlix4v2XtO1fPAcIaTs=;
        b=W4eLIn+odwt2gfRpYZM+n3g4yvdzc8Y9Ty7Es2eiq5A7z8Ry2Kfcw3WvjMc3DOSqvw
         NyWo1utQu2fxCo1REzkHGdXv2SMT17bMG7UEkePEkAkF4gQZDJn02+4vL9NifQKykuVU
         B4cDMpViso9h7Ibr39hAa7kh4S1XTxsEYvj8nrN46wt2xsGADXJyyYBH+5oW9QS3GPvK
         5rUsFmqDkFrmDSmkLWylhYmiN90YcXc9so8ggSCv2xDDVARIKrWcA2GcpkziBWuAgcau
         OaT+N+UY+0sePlcGC36B6ulejk+rNU3UrPkIGYtFSOmUvngZnmGOhj3YDqg79xib/aMS
         AD/w==
X-Gm-Message-State: AB4q+uFPuQmhAbmUdpCjEGzKmoHBdsiK65gFd5fhx1duJ2V57HbxHrsE
	Tv+BqEOzk1zXvuZPkPj3R+o1B/YLpFIReGmv6OuFgF9Z+VNnHlWAg2l29DEqMu0OMrZcyra9IXi
	iVaA+nAZodWJ9v3OvgbYkes+fO69Ii2YeGAm+
X-Gm-Gg: AZFdTZcDr1uAXiJQtPhpFNREZF6tQBxe3QjRnr+OutZsEGa8X5ieDkFTCD2q1Xk+ZR9
	rwy0nhgtzKBgnHCt/8tZgFThPl/qVF/OwsQ9gRsOYF5aP7PHji4PB7N7/c4PqTDif+eNzaRnxmF
	s7GXfOS067W3uODcSIXO3bWCadyCeTd0hdvK01IEUATT/4jS53lpTAJCVdlMJuHztkdB3vR1+Lk
	pA4zbqEOz2lsXr8VDAMk2yFyA7gIJQk9EGUHZsdLtpPUS57do+q3lv/Hc6ekbsvQvhx7YssQk6U
	ePoX0iHVQWdlWs7PQ29YoD87TysPuo3XOTN82I/KIK/ZHlJOUReNSIf+ZNwj35oAYRvpmW+E0dt
	FlCMxrS9nAMrHJufZxKcMxjMsgPb9FFzQOlSbaoyFZMQTZikQlyoR/a3fXnO2UvgT9m5W9PlaJ+
	OFqPP7mcvAFeR1H/XDJpxINdAgp9F2n30rNWxFwWicDpek0IphlZCazT8VYw==
X-Received: by 2002:a05:690e:190e:b0:67d:a73e:2b61 with SMTP id
 956f58d0204a3-67f7248d98dmr1127552d50.99.1796410028896; Fri, 04 Dec 2026
 10:47:08 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu> <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
In-Reply-To: <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 13:46:57 -0500
X-Gm-Features: Aa3M54o53zC0gZk3T-5TaspsFtMudeIBUScMvNcJAuMMGm23-mbO6Ze7WIMcR5k
Message-ID: <CAEjxPJ7A43QwEU+cZGuDZUonW-3yEj1F1JH8uzxAXe=QSMgF-w@mail.gmail.com>
Subject: Re: alternative to audit2* and semanage without Python?
To: =?UTF-8?Q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:25=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 1:08=E2=80=AFPM Mat=C4=9Bj Cepl <mcepl@cepl.eu> wr=
ote:
> >
> > Hi,
> >
> > does anybody know about an alternative to user space SELinux
> > utilities which wouldn't require Python?
> >
> > I am using a minimal host distribution (based on openSUSE
> > MicroOS) using distrobox and Flatpak containers everywher, and
> > I would like to eliminate Python from the host system. fwupd
> > (where fortunately Python utilities are used only for management
> > of firmware uploads and they are not required for end users) and
> > SELinux utilities are the only ones which pull in Python for me.
> >
> > Alternatively, I can ask a friendly LLM near me to rewrite
> > those utilities in Go, but that would be only the last hopeless
> > attempt.
> >
> > Any thoughts?
>
> On a production system with a static policy (e.g. any policy
> customization done off-line and then pushed to the system already
> fully compiled/configured), I'm not sure you need any of the selinux
> python utilities. You can pull the logs to another system for running
> audit2allow and then push back the regenerated policy, and similarly
> for anything you might want to do via semanage. And most of the logic
> for semanage lives in libsemanage which is C code, so just rewriting
> the semanage python to go shouldn't be too large a lift if you truly
> need it on the end system.

I also wouldn't be opposed to upstreaming a Go or other
compiled-language version of semanage and perhaps audit2allow.
