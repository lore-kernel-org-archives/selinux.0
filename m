Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434184;
	b=CO7CZDUq5yVOZR9Wi6qWXOxWBaOW+Y6Cau+DDUgSfLwdXHZUVnKpnJGW8tl6P/z87chs
	 hcS4ZfExk/bq3sLBMbTFOX6bJwuezjXIJE3s48XHEHilzVwgdWWfR6Mz0UvlZzaOux441
	 QsqsLJ+cqS+wfPv5e4XMRCav4CHP+LltSscIrzpQOFjJkRiQvtrcbOyO78CFTiE7WC7aF
	 9HDuT5zrJISKJsnyxOjhWigakiqL4MyDGGAGYhAyQx12Eip3JPDhCcyCb16OYGjbkoSF7
	 et1GvZnLjx1HDgdKYBjzPpvx0CEkte2yDrcGGV5A3N1AMiLE9vYoXp9MTJWZ0yazWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qMyC8JHt9gzC/YJH2UDQyAfrcs9wD0oB3djuKSaNERo=;
	b=u1vgGOO+q+ElRjyRGwoOBl4kl1Nx6zGjyz5O3oLIKxxEEDBVwy2n13Dpd16c0UrxU7mH
	 UcsxF06ujMBH/BGvdPmPPLsUktuKTywzBuIQXvN+YYJPzzeoVpPmke75slyJoRADH4lLi
	 eWaAwBvUiuvqmb1uVPZPVeN3C0FhzgjT/gLJhH70cFJ/XDoLpBbYVE7nCSiZRryP6I613
	 Ek3nInQJf+l7z/KIrjH0EJXbQ7Q83+lcse8WH7EshA+Vuy0f9juWN8pz3rIm1b0OnFMr7
	 zf2werQQcLo9a5hECPlh8aYE1syC6+bhheGeAED6mgnJn1INbavwhu5GxiHSDmuFK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="biy/Dzqk";
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E1E606A322
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E1E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--kuniyu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=biy/Dzqk
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1822701a91.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796434183; x=1797038983; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMyC8JHt9gzC/YJH2UDQyAfrcs9wD0oB3djuKSaNERo=;
        b=biy/Dzqk/nFjJv7Lzbb9y0WauDqPpjq+awUJbnfi0IhnpB3Qznpj9xYhxaTQPqsqHW
         mtHCE5WknMSszEMIiK+Sd5q2nnARgCnh2aGhmQEmBYCTZfeX1WM4ajhPwtyQ7lzD5zD3
         B1sFuiG1vRb92/BsYVWunIFKFa1jFW6aBiDgGGpEnu68jHTkvscvuQcTdRiIK4Qepg0J
         gMAN8ieod7xGY/+Ed2FgDff/SdZJU2iusFQrXeTQcV46sBKAd4DAxOflpBJhNKmSQ8da
         Qi2WWe17AoHNHA312ZLg59cnr/jlmDLpCKN6kXMBRvcnnEM/71JzxNUZS6j4E6e7JiGM
         eBCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434183; x=1797038983;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qMyC8JHt9gzC/YJH2UDQyAfrcs9wD0oB3djuKSaNERo=;
        b=ktdFal/k7HpaYuKTupb/1y72KNp1mwHeEDD4kqXNWx/qm53xEDyiKZKx2OEsBNNmNo
         +rvm+vqlRegCgrz/0g9c/Wi7FGQOAZP10USS84wgl+ZqxXSywO+fCiG21l7lYgNKaWzC
         8wNKlnDvKThWVVNxmihEonKEnzPFwTRoL5rPGgaWAb14C9Sbn8gTbbFK1jx0TJpO4H/t
         xCT9FI4ZYmQQt3497TidkrlLIhGB3EC7I3mmqkJaLWz97NhXI6vOOct1rvYkjnwW7mq0
         JMregQG4kZipO2PLQcq611D9aFvh9ONqaTgFblrjrOU7Q/OLHAmTeul9tM577PAhm5Mq
         5zYA==
X-Forwarded-Encrypted: i=1; AL+hErFTnMwUg+cQbSlbIe+fklefXcN+rX9ZwbLf3Vp+YZivi44iVKWkdENSG3Z/SVtzGIU4reMPvmet@vger.kernel.org
X-Gm-Message-State: AB4q+uEU+Man1ehp8oyRrv6hNbpKFpLynWJjq1eplO3a0eikljVRu6Jp
	PzpnoB0GQXGlWsznW3+G0WWRZa95RbzNvTaioaPbZ3mfXYA/1Wg4F5ut0kzWKXhu/DJS4BEopqk
	P+CW/RA==
X-Received: from pjzb18.prod.google.com ([2002:a17:90a:e392:b0:3b5:7923:2a2])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:28d0:b0:3ad:aa1a:312e
 with SMTP id 98e67ed59e1d1-3b5e05493f2mr3406620a91.3.1796434183407; Fri, 04
 Dec 2026 17:29:43 -0800 (PST)
Date: Sat, 5 Dec 2026 10:29:43 +0900
In-Reply-To: <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
Message-ID: <axNoQfXHYj0K1nOl@google.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Luca Boccassi <luca.boccassi@gmail.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="us-ascii"

On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> >
> > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > Hi Kuniyuki,
> > >
> > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> >
> > Hmmm ... ??
> >
> > I remember Christian and Lennart didn't want the filtering
> > capability with BPF and rather preferred just a socket option
> > for all or nothing.
> >
> > What has been changed then ?  Any context ?
> 
> I wasn't part of those talks, but what happened is that AI tools
> figured out FUSE exists, and our security issue tracker is keeling
> over :-)
> So we really need to be able to install sender-side filters to stop
> certain types of FDs, like FUSE ones, from being sent in the first
> place...

What's the preferred API ?

e.g. the app wants to preserve fd order, etc.


> 
> Are you still interested in this patchset, or would you prefer if
> someone else took it forward?

I can respin the series but need more concrete examples/context
to justify the feature to avoid going back and forth.
