Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=JKkSMyHeCYYWpuD9aIjsPGf2t0zHnTq6wysGXBgQsbtV2scfqU7sSK9lz26Rxr2kN8ne
	 Wn8mAH+lTe2ZL4PKks9TO2sCRQjfBum+PMrvT9ogFQMvrniKN21r/U2Ba/Ix7vNLUJg8e
	 ouyIlhNjdWqgihQStN0YltcIu9Z39v6ZTs129bCxoRNQwOEwtr/F/eqQfJQlnZBmhS/uz
	 5T1ySqotSYFcL1XwEsD46MSSKRKi5Z0UU8LcMipycExBJoiG+FDUnUe3o3l65JdOKTV/h
	 BGRI7D7UocXpQ17X+Qtjp9De9PqMN4BuIYmcSSncxKUKOy+3xE2+8DL/mGfSBNvQ01w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=0Mun9fbeDRDy0MILqKvNf7/Ljiu0LLQB9O3OOM8psj1nBXyvFw5+Quc09mGvAu7HkSOz
	 SrRxVF7dG1pk/M7rpmOx7xkpwXhXuHCY38dW+2ikDpXOzmGvcq2i3QaVQ9oynfRGbmsdZ
	 4Jr9iMlvODO+wo9XmiJBTcUS3P6RCw91/aGoi9lAVNG6UX7RKjmHwBlj2FMAziVpkJtDN
	 9GiWTKKOeo11bazt1Veg7E32sGH/ZF8FgMhFFQqK3cgazUwJFlSYHRE/yNCsEXg9icSC+
	 t5it86DLK1Y3uR45kaOhEut64VsPLhPZoWQnJhgyCunhqUbZLxGC+GSwatWeEuIQccA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC93606A331
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFC93606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9215934a14cso22624306d6.0
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=cHsrutaTaIeyXuYwt0hXPEp82x9KYcRl1q7pvKgmKQDsRGQMd2Y8Xy/G7WCMAEEVX1
         mROkYBQqpDWIt6+jX9r/jQINFt+t8sCTGnC0j//f5D0bgIuEHCcfGACpDOI9zk0ckJQT
         +P5Gyi+ogfJgoEyUbgPe7cTYYWAOBdX6QFMZKwWH1QnWlo1+3p48QYuX6PuX1pFny6Nl
         k/a3F8vjmVJjHOWVDmetMTupvftgps67j4q/pQLyywuMMGTl5rOa4Ouyyu/1kxww/dDu
         UYfwbPvLmOXqyikHMLHwTCv8MqmjQ7GTknz8QuxHxEfhls+Pd1EyqRIRH7qewd8CMkgz
         PRDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=2rYlgN9yfdHs3QQPkN42vhtPmg310BXX+BNzab8HGa8=;
        b=hfE6Zq9kSuNRDKNZG+k6/837gXiqQMHEkF5RQLe7GEZwQTdFKJ7+yD52mpGUqdlPS0
         Gcrcc67ZlQ3V7F6E7JR0oa1LXloxWUagFP8Hm9PkoRKlpam0DDcGan2Or68T/7Zj5rv3
         M6A3GhRZGzwvR6dmN50wDaSnMVW3uNNkvdloz74Nb0aKNZhMWJDtYfZnkNagFksOtYnx
         Gd5/cNel4nUfX7zXNsnj5So9m8MmPdR+DSotRG7IWFniiaUeMmY9IkfsVBMHo738bb4E
         ydkMseB9iqSjVRW5c3zsN0x13VUxOHPoCsfEmMoR9Y/A5++iBN0Zt9wCejMlctDCPe74
         oCvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=vrZHaO67XPzW1Y8MmAA1hOY6sf4I478z6noHDcqYwV+StPqDpyTtQw/yWdD75UYn2S
         jJO+nzgNda0odI7KuGuF2tKuh8oNvfE/n6/zrZBrCpzjgG4j5r8zYOTCOBPKHFVEzsw7
         jjKR9+pCtN8GdvKWqIKF8r6CAoT2uM21han4dHtlgtKUKI/flaGRoMTB8EEh5aYoJQ8Z
         HINCTXOC2rd8aekXqWm9g05dZ0RZ6PfbMs9f0eZZDoQWni+r2MXGGr+f2eVvnyHnhS0f
         K/nv/w36DONp2zebXLtlx1r+tj+buNlNZzYyBiBYcLejwAmRFDpRbR7RZjKLm4OkR9By
         hY3Q==
X-Forwarded-Encrypted: i=1; AL+hErG4pkcqRPZN43XHvvE0gLT7zMoALCym0kq8ZSOGUdhas3BH6qqcOoYKCzVTowBzE1+loSa8DNXv@vger.kernel.org
X-Gm-Message-State: AB4q+uE76ePIFKPAh/REpu12Jdb1RP2jmVYjEcif049DY8N4cU2hbDJI
	JxH1jgtGbQ8mwKu/FJW54IJMh7Mfvo+hmz+l1IsusTOkuoAjkNjuF0GMHS0cAq3TUGlbdhAVSyp
	FcQmCbxQD29yoN4o7BfAOFd78sIMAtZ3eMMHwh7XT
X-Gm-Gg: AZFdTZcXrYC2rCyyOqy0JVN1Irt9xDoaM+FUXpeCs8UlB8RNd7Qaf+drBeJyp1Fxff+
	ZPbqpI+JaqOjNmDLapM7KuusgrjTD0gaUCeRog2Du6AJDSZIkJstKnwNnrGq5zZh8Hao8KphMmn
	zxmM2VIQoyO4AXvFK7WYbliaVs5PnjvYjtWb89cW4HECGkNg9TUM+iRl11dCsrwgmfauJ6sawxk
	1JxIl/r2/nV9WoqpEmkraOvLU733yVUpgYDPfJp1Zi5EP3F5cA/6uiLZ66ma9xlE+NdO4RXGwjg
	MyWe/ofBgTrGsPCxE10lU/YSdMMWPPrV44VzgFSzey6YBSFLwZSCR01kxm2MrVytwTS/T7FtPVq
	p19l9q2OE2z45YJRY7QXGpE7mg21bKQSQ6oh7vD9mr96BQy2pN4r/ObkWXyxuXJV5QFoF1jQoS9
	Ih
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
