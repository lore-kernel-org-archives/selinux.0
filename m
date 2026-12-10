Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915701;
	b=0wnX/bbO5L+5+W7hfTH82Jepckd5SUzV2wiBxd/KLHYCdGjGXjMWr69SUPa4Raq8znal
	 bSmPAWeTS+UFGz27fK5abjk+l6a5JQkOQGwrgVSGcJY2emWN60wtR/WYXPyO56KbQfNS5
	 UzvEJzRsXmNVKYsffdmo3SC9DTpX7HOvoO2iV7r9yaWnVG3aAy0apq1BcfUmDSzHkmDOw
	 9SHwbU0jRIZmBS70MMlHRsEvoeYZ167XJbinwgoOgRoKNvHjVfa2qK/EgrxNeGnfILOgh
	 PZufovL3LNgFfFB2S049bl9Q6GxD96p4ObCdgnytlKTHcWHRsKLiwZqM82iZVn9tLvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
	b=cWQrFFMUc1daVg1rUQH59f1Cu0t4Uk9/6UjEZBn/WDrTaqY2c+ADFhNYAWv0iG6ZscqP
	 x+huxLgjVtYJMGdYFizbX1THvww3L7Iiex1klLT4ljbbSA7f1za8N0zgUH3aWmkJTMq8k
	 gxdU3ggPvP0qiOBCd7Q8Yn5r1la3nRZfDbWgkgVqZhbsFHSSi5Az+AKrNOgRw88aD2gqc
	 1Bv7OQJPJVD8XT5DH2DyWYhwijfoo+iTM5bwu3IBHFwx9ZB7oGqEeuIA2FLEEGslorzkq
	 PTHUKAtlrxv2oys+7VQ/Ye+bPiUIhnDZ+z69/59HaxZN/rfY9e1tl1t1+0KiZXArN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="FPS/IHv7";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D1F606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 15:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FPS/IHv7
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1844470c88.0
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 07:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796915700; x=1797520500; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=FPS/IHv7I5SGbolSCzUWlMeTIeSnwDWagZSO7Ib0MLzwCcUGLQf4MgQ1vsY7n3Ch5Z
         Qtdjfn0ey8XuiVgOBFuUibJsGrtWNzp17V4a0FSgu9H+EGz5fyXoZlXQZV/MVB9o0OQ0
         BGjWjTPHKwVMN5yg7n7WfGAzpeFeEwhAIQFTEHCETgOMpHYZEafPlwAm2QslobszE9AE
         ZfcIJnDRchSA3IG3SI5zvvlIxyWFgZ6FTnxINdHOyOXuiUmtMF7EFrDs+NYLHZUsbgHQ
         qdiuFauipl6nDDnYBT3pL0HWOk0xq4H6I0dg8H82zuXpX5yDKC3ZcoM3aooirAAyeFnw
         V3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915700; x=1797520500;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGtyjevCA3w6GRUA7a4jodAyioHl1y2GvuEMcruzt9o=;
        b=iBdiYxV8MYbIV31yMxElBpLy+4klbFNJ6Q0ASoF3dW6NNXYvIEaUbFG9muiZ909fqc
         N0WNfvHber41AxpAcKt0pkAxbG2dD3xOYYspaIS/fWaJDTAsEGzrYacPvtYJgyqkqrY1
         LdkHQGB8wwOiFWsYNVGRxATrDuSVjJBQBZ8b5Ua827WjnLxq9NE8nKLbj4OQh7h/EoVi
         9ILh+r/t5LTvHhJdez49OCDelHc3R/QMHNYi2Te2E60xLXYh7z3WtGOtAFELHihpHYwL
         X6BaSxP7/aoxuJOu2Ifio0+MgHOBaWH1RBvLpKOQTXhVDfh63GlQkRw1m3sOKoWS8gGM
         7Lfg==
X-Forwarded-Encrypted: i=1; AL+hErHLjbkLkLH9n5iDTOQnMjAdBAuTDYXeZFoPyGVUzUhFsjdJyUV2A2csKLuSwE/yYIFKuVN9mhDk@vger.kernel.org
X-Gm-Message-State: APuU4Z/ITPRnfXQwz2Kcsv3LmpvapUMZYaVyh4nQ8z3InXWgR3bWlnaw
	Cwnf+ILCNlWoDNz2C+cNkP2Tc5JyGYZTA3sJw1R574y1Utx97d8W5vGpmLGxcFT4+w==
X-Gm-Gg: AZFdTZcZ15yV28qX83NbVhUNeJe511+1jSnySiyCkkkX+lfamMFCKIZ65xIlDEB3U85
	jb4anTRZtec/xm/i1bILsyDU9pRB3daPscEJuUVexN0pKxYpXPDd7Rx25n070DcsgdAKFdVUNJA
	yYEtqWH6q/AYsmZHMBXGNIJYx5yP7q5iONiRIuf+fg5XdzZkIQZ+wbLg9KyOPUSJ++qjxWax3WA
	lKpxJnGKbs+nSkNQPv3CH8wXqAR4rbf/5Cfj65UBAkk/RrCt3Zqv9b4wLQJJyKAdBAz/PLzpvVf
	mg9irqXShDhoxRiYMiL4Q4wL5YepIEt0U1WZoontmJ5W6/e4ySR84MHcTmx0EeHQwIBv14gTvFh
	jWJrrx5gfkwYreh8pbpChSdv9eAtAIQT+kmNEGrSXUdh5dHBqLo4Nxrvb2cSDRLl4q96s4ZKu7Q
	vBHT4jC9fBS7ThDmBN/XEUxnmZvvCjKyE1J1QIwF3yeVVn+hs+urYWyYO2MLuu/aE1eP5fd2y+p
	gV7ZtL+PdAz4YoSjjiu/WnWxxHF/qm0P3WKF1dHjRlV5lNBYoAmRcWR5d1oOCLBhSb4XrZVY54O
	T27386j+kbgw6qEJkh5/7nwTqTMSztwNlR1AZ5X5dGNGvdOsU6W0BMv4Gnft4Nmp7mh5aA==
X-Received: by 2002:a05:701b:4246:20b0:15d:fb47:4268 with SMTP id a92af1059eb24-1b5fe8a361emr5260446c88.21.1796915699610;
        Thu, 10 Dec 2026 07:14:59 -0800 (PST)
Received: from smtpclient.apple ([76.14.8.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm18680157c88.6.2026.12.10.07.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:14:58 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability bounding set for user namespaces)
Date: Thu, 10 Dec 2026 07:14:46 -0800
Message-Id: <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
Cc: Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>,
 =?utf-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org,
 "open list:DOCUMENTATION" <linux-doc@vger.kernel.org>,
 linux-kselftest@vger.kernel.org, LKML <linux-kernel@vger.kernel.org>
In-Reply-To: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
To: Christian Brauner <brauner@kernel.org>
X-Mailer: iPhone Mail (24B156)



> On Dec 10, 2026, at 6:27=E2=80=AFAM, Christian Brauner <brauner@kernel.org=
> wrote:
>=20
> =EF=BB=BFOn Tue, Dec 01, 2026 at 02:38:33PM -0800, Andy Lutomirski wrote:
>> I'm thinking that this isn't a problem (except with LSMs, and I have
>> that covered).  So I actually suggest relaxing the rule so that
>> CLONE_PIDFD_AUTOKILL | CLONE_NEWUSER | CLONE_CLEAR_NNP is also
>> allowed, mostly for consistency.  (I'm less comfortable with it
>> without the CLONE_CLEAR_NNP part because that would bypass LSMs, at
>> least the way I've structured it.)
>>=20
>> What do you think?
>=20
> Yeah, that sounds totally fine. The caller owns the new user namespace.
> Which means they have CAP_KILL over everything. So they can already
> kill(2) whatever autokill would kill.

I feel silly :)  I came up with a far more elaborate argument that the calle=
r could still kill the target, but yours is much more straightforward.  I=E2=
=80=99ll update the comments and such and send it out.

