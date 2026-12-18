Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797617466;
	b=QcdvsxaV/23nxXpiTkUNZ9ULaj7tzSeUikzp4QuKqeYwI10s8lHYH7u4tKWJhxpcgjX7
	 JUK7XiJmxDyGN6BwW2iNhZiz3Sv8mFana0Xax0SD1BYi0Z5kpna2PLWk+Nfjj5J4qQwkW
	 ahfmD1fPkmrl9dWu7mpc7IyucqVGwGIQgFm2uwxMgrvysyf7jic3njPlT7i629pJfAcq4
	 WM94PDe2p+ofAiPnuCpKneihb9ZVuRuxh3EvZeBj92KXIU70J/rnal2w+Ey7Ws3mYE+Vr
	 rKxUYgGu+JlCviLHUT0diLkJE2tlKqEfDq0KBQy3bosfnSkBDFdqvOBf5WdIYIXI3GQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
	b=0pjUf523GP/Tn1z5FLgRtJJe/FxO3wUKhRLlYCK9S7ViOD3T21kOZC3RMf8Bwuk6cusx
	 HB2M1/WkSzLzjkEH8aZXD3jm17awLxpVKr3MmCsYiTbrd8ObKEeusNLxu+4lJg+t5Pugz
	 VZ4qs/bZEnkYd3kjBcMIV+rpGam7NwTolQKn6dLKq+GQJ1hjY8wr7QGcHVJVLGMePIxxP
	 at/TFlw/LVUCWfnRpffk+AjO/SRCMkickcsANjIJz2CHV4LWzBCZPuyN1035XjozLGc5P
	 pzrR3QW3XXOZUXMzMAC5h7MAyPivp+x1exvNl3SJPvqnUfH8b7E5Mm50E8kE0ypjM5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4;
	arc=fail smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14AD606A332
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 18:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14AD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=a54mOCL4
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1627324e87.1
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 10:11:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797617464; cv=none;
        d=google.com; s=arc-20260327;
        b=Db2XK2Xg+MxxZAo6uADRNNHTALQ9Z1f/7ubRyV/LSqBXVaZgGaK5y3T/AYPZup5YI0
         DsPRph4n9uv8/89oiDhVDLbLbkTvULo+7qv7WF6BT84N7fNjXy/hyPXgXVuIT4M8XJrx
         nB55Qc0nv8777JpuNM/+ty4bgDAhUsXbsLvm2RXfVAjji+gxzQn13ItTT0gHysMO6vRZ
         ZQpclmZpBuHEZ/JftfNi8AYBY2N+N/sVk19aKQGWC2l2A2V3C14Lmkv2i8RH5Lr0AipQ
         JEmdoWGiUZ0yPDQJ7MA2OKkU97GOKOK/+Mphpyrj8s7FdKj3a8rYKIPTelk1XtK4Ko5t
         HmHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        fh=1p6Z3ZtOx1ok8D7FTTotQ33KLeAxLuhNDg51CsOiNUw=;
        b=EgM7K3rXBzt33YabF8NDkGYkWlaoOljq5QLWs0l6WTvNsm/6c7iuNHMuFBzUwZYc94
         khcLMBJm3NQiqnf7aP4hXcJ5WaYyrnt5Gi5k01TWSbPeM/hMXSQLifAJdUPC01sRHIk0
         n7O4bzQgsraMepbaZMOzXo0XiAtcW0WZDSM6UeMGHsljD8xFIfmQN9ViZLTThagbv2qb
         quX66K+C8intFK0jieDAvYUXgz6t9niQQhuo1BXpH/ibkJzBwJdVF1WusDyQBq6Mrj1t
         Ts5+yigeGEbXrCr86U6ZzijwziladUGknMIpPUICxzWFdbDxLcQaxeXOHPDRP5QhXZN6
         YXqA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797617464; x=1798222264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=a54mOCL40CMb7juMpuxsH0jbf+p7rnuE0D/bqJIfo/WfCHmAoH9SHyqopPaTtJVfrJ
         /MoVS+R25O4ZKX0tRF01Q84Xd5Lr486mQB260MOjsybZ/k2SBAyAc2DoOzyFxLSaVdTw
         QWYFpSMF/K9tAJOIp+GvYoI5P2TZmmrqAmRsCnUPyg7BGwFyVQOH3+tjMBvNoeed0eg8
         +kyj1vrt7wZuaPw6yRTH6kR9lM9C+j+Jqdk9Hsdpactloi8ZxtNRsLUl4QphgoSUzgJK
         BmYXnRT+LxYPuXr2/WmI+ShYvlXqjaqoOmdOgJIlg3Rug8QoVe3vDucyNaOZves5R2oB
         UnNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617464; x=1798222264;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTDnO3gv8rv28Dk9/ONpNla58RErFl7SArji756p8eA=;
        b=O18gRUwPPsBW+XQvnOYEsdY6sbTQ/z6EgJy766rIMEVyd8dxrIDK6so1BPSXBOSJa+
         euSIUzwoK+8/1PTVtWCKtKPImdil4r/I9j1Xe9CFFISLJrPU1cGDSgji2s2bR8BNrE31
         WitiMEYSl7fI/FmRmaMDOGrAL7LVeOW2QCyCXWwcehfTxt7iLvcEOgCiLH2b41uiiX0U
         7oZVG+jxHKAAtpM4ZeiwPPuXTsM28r/kPO4+f/olYt0qF/zi9BK4EqBBOTGXZEvuiVd6
         FsFeZjDZYIsx6pC1ZJFbvu8RFd7hcjkwuFcdSnXk8WNAsgYMbqkxcPbn4JKbe5H6eINw
         Veww==
X-Forwarded-Encrypted: i=1; AL+hErG6T3ddcbrf0fo0OV8XEDYlkOiSRM2a7MKt2ngGER3TD62jGamNNvTRSR1x06KYEDIbtgso/bEI@vger.kernel.org
X-Gm-Message-State: AB4q+uHbuBmIs20R/ZKPOnJG7HR9AU0nLUmWjbQsZmpyzlXCRxWr+6ml
	57zlSiAg9PTQ9Mu6VbP+/9M4zAb5ZjWuEegIkIYXcWRCBGcDpnJTgw4czg4DcRxfgAlpMZ0whCY
	ocq2YIWqN3zEFb4SB54z/Z3V7ac+PieFDrOFi4g23
X-Gm-Gg: AZFdTZeizwggbMcz32VbFtC7zHtEI3oSpHfD5lVpocXpJSMEywm2G4UNiilmqR4JGZT
	rVW1ouk0wugExIfN2XodKC1ft1OvH/J8BuBVaOW3p+ZUruspnUeyHUtrFeACbDoyZHtn8XWK1zN
	/rDjnX2FHsKb5VPXRTSonIt7JvoEqGcK7IX9EOHZa+Xb894aVmCFDJxdXbkvsrrcw27idm/WDGL
	aFe7xjQxJ+LYVS6H1meHzvWimYTnL5B8e6g1/ZhVfzycejMRj9R7dB3bZs4KHjIuUjgolqQm6Az
	mE3OxTxHZElrvGRMf4P8W3SbV2HJTPv1YU5+0jptcQuJ3XZ/WruIf4hcwpYN+vpIx5SSawgals4
	uQgg4eW0KKKk3WQJYqeft32dGZV3Vt0PAf6DxW39VuHTgOUJol4fcJE9C
X-Received: by 2002:a05:6512:65dc:20b0:5c3:b41c:dbdc with SMTP id
 2adb3069b0e04-5c55aef5cd6mr1405640e87.17.1797617463787; Fri, 18 Dec 2026
 10:11:03 -0800 (PST)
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
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org> <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
In-Reply-To: <1797613639.94342a57146408d7@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 10:10:51 -0800
X-Gm-Features: Aa3M54phYbgC_XV8kvwHnpgMdhO1iN39LHQ1Wjmxa7nRzzptm7g2pBqcb4QKuaE
Message-ID: <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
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

On Fri, Dec 18, 2026 at 9:26=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>
> On Fri, Dec 18, 2026 at 08:16:21AM -0800, Andy Lutomirski wrote:
> > It's useful because people want to run entire host systems with nnp
> > set but still run non-nnp containers on them.  That needs an escape
> > hatch.
>
> I'd really like to do this without an escape hatch. What I like most
> about NNP is that it's easy to reason about for mere mortals: once it's
> set, neither the task nor anything it ever starts can gain privileges by
> exec. Nobody has to know about user namespaces or LSMs to understand
> that. It's also what we've documented since v3.5 ("cannot be unset"), and
> others build on it. systemd.exec(5) calls it "the simplest and most
> effective way to ensure that a process and its children can never elevate
> privileges again". With CLONE_CLEAR_NNP, all of that gets an "unless",
> and I really don't like it.
>

I do have mixed feelings about it.  OTOH, loosening the rule a bit
might help with adoption, which is a good thing.

> So CLONE_CLEAR_NNP isn't even enough here. Docker and Kubernetes don't
> use user namespaces unless they're asked to, and "docker exec" would need
> a way to clear NNP in setns(), too.

True.

But giving Docker and Kubernetes an escape hatch where the whole host
*except the container manager* has NNP set seems even worse than my
patches...

Would it really kill Docker and Kubernetes to get with the program and
start using userns?  Could we find a different solution?

>
> What's left is rootless containers, since the user's session has NNP. But
> setuid programs only matter there if more than one UID is mapped, and
> newuidmap can't do that with NNP, because it gains its own privileges by
> exec. So the session has to ask a service for the UIDs anyway, such as
> systemd-nsresourced,

True.

> and a service can start the container, too. In the
> test, a small socket-activated one did that: it takes the UID from
> SO_PEERCRED, creates the user namespace, and starts the container in it.

But that requires a sort of outrageous refactoring of the whole
architecture.  I think it's entirely reasonable for a container
manager to delegate the uid mapping to a service.  I think it's not
especially reasonable to delegate the actual creation of the container
to a service.

I wonder if there's a middle ground.  Some ideas:

1. Have nnp-light, which is like nnp except with an escape hatch like
in my patches.  (And maybe this doesn't even need LSM hooks.)

2. Add CAP_CLEAR_NNP_USERNS or something like that, and require that
anyone who wants this feature propagate it to their process that
starts the container.  I don't really like this.

3. Have an actual nice daemon-based escape hatch.  I'm not quite sure
how to structure it, but I can imagine a daemon (with nnp clear)
issuing a token that can be redeemed within the same userns to,
depending on token type, either clear nnp or to create a userns with
nnp cleared.

But I'm still not convinced that my patch, with the smack issue fixed,
is actually a problem.

>
> If it turns out that we must have the flag, then Smack is
> still missing.  It also refuses to change labels on exec with NNP
> (smack_bprm_creds_for_exec()), but only AppArmor and SELinux have the new
> hook. With your patches, a task labeled "Sandbox" that runs a program
> with SMACK64EXEC "Service" gets -EPERM with NNP, but runs as "Service"
> after CLONE_CLEAR_NNP.

Indeed, good catch.
