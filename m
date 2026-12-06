Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796567351;
	b=KM6ce378jRpOfDae6VWOz60raDsS7UV+4lG8TOnh8tT5SeKsWcq/h6Zy6Y69h0/eY39n
	 D+jzFhpyQHQ6ekOILGPfG7XXrW6lbr+g0HMM/BmG+k9p0uYocRDSIAqC9cf7QDzbkPxq+
	 jcFeztjdyeTBurvoCTe4WLJOWkXhCuutag15kYHiKVsr2dqQb6vDhFKJnwCFtZXsa+/4H
	 XkH48erRrWyGssBDI/rdy8d3hHqsdsSXIME2P0R0fIMURvKL36SJ5dAIDMaAsw5hmtgp8
	 u2JslnRanJPvOkR8LTuaxIMjrOFel/UqN1LlGVulZQP9As3WoRgMwn+xRRT9wRRwEdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
	b=GgGpxumkHsT7a+Ny6CmYzrvhkQ3HfokuLCKNc9XmDdQVoqF4h0EoXmvuSvFLQAzGfX01
	 HBBpbik69GMU4QKyHwwM05QhLuipiimy9JeblgXy6tlEWVvh5adSAqYoQ45N9MFS0TbRB
	 nYMkjoiFPax4NHdQwVFFjJAeS0nc3kRJeE2f79mEGdNM3RBGVGdJFDbxwdJZKas7iDw/R
	 mOtUbsETdrc2IPtgQrx/ePSHjwikUy6WFlagQG0bzmZDYH305BvPzhFu2SsCSJRPgXRIc
	 uo0e96Y6psQiKQYyN8/YOhr351hclkcDr580v4vZYgYjzN1GOGYNxmvzbTmBKgbsoRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem;
	arc=fail smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849CB606A31F
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 14:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 849CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BofJRfem
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0414c1062so14456445ad.2
        for <selinux@vger.kernel.org>; Sun, 06 Dec 2026 06:29:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567350; cv=none;
        d=google.com; s=arc-20260327;
        b=dh2BJ7mqAXy7PxyDsDi9XgHVU30jKUyMCfYjUxvj//W0894U5aLv0+Owivs6nAjy6m
         ZGhu+VHJFzCUCtVAv1d6z2gmXaric+HCnztr3ITys/Mqux2WuSLtq0HJ5yuzpNSsPjXK
         63xeOGjJfwuYIw6ifMZ6Fc9EVKH1H6zW53VQp5M5HET6xCl1cgb5qznp+n79CeaNwl1v
         pTBdGVqdceiP9W70sWTm9pOf8xgnTA/qgFhhBV7jvq7bhBoR8ZAZtiFhJNEdlx6wrurZ
         SYPRnxDAoFOcr84qc6cv+rjhTyqDQBqp8X4U93C6xjtgZAR0O13tJQ4wzuVlLxsHmihS
         rw8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        fh=NsXlplfOBDbMKrzGn9PirwzwEMVmHT28DncFVLgOUCI=;
        b=HwZow4/KVCNfOF0CjhtTA5kk6Km3E7TObMqnuiuDinLqx2A95lY/3H1GGDG8VSDdgv
         6kX16mxlk9+Oa5kJ7kBNe7c9NFwn6G0xb5D4629a7ER8+GzDI9c51oBm6TgkcZxlTZo2
         sDYw89jlxQAJKCeFv3IML5o96jXBXNTpI1KxIH4jm0SXg8sxd09/Sz3WImVyS/uFKv5/
         rSIksww9ao7JiTkMWcJ+8dwb8bMNOQOfw2As/VWb0vKeCA1eBWPHXTHxZWfagskib20v
         ovxcxGG83KKIgZcTrLzsqgnAaydl1JX6GcSV4k6SEk1RFMZKf/7wKdvFAnILZMVwBimG
         aBSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796567350; x=1797172150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=BofJRfem2gw50pghIORXAANQoFyYcgnwUtROmV0IFF5dn673lN9MSne8dyGdhdXAUH
         r3RTYBHnC2N0nlq34XDklJhTCOY6ub3E0ft1QWwnDWal8mCTD4Qg9F1Uo2Z22mkhZNts
         KI3RuzwXSZYbkuMhTLWXufIIdznEm8xdxb1Yj04laYxQv+Ydpxc7j+BWNUzWH9JbCqKI
         3kWKo+KHmuDpKw9PCiInYWqX2YqjcDvGm7MuYaHZCrhWFm6Np/6aHQDWyOkrnQm9uKMX
         ZtWo+P5IwadxSb8jehLEkIthLqfOtI1gNxw0GGhTIhpb81xcH0F+2NFseqZmxOES3i5o
         7fnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567350; x=1797172150;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMz7oTUjrI4/wN4z+Dm2VEYaQHwLBAo1moOYBqejh70=;
        b=FzeKIpDsj8wr+otApBM8aibBFO8nxkjZxeqVHnFrsqGOk0CLsC/spkfsgXI2CJvToM
         AA+upb1aFBheqrOefbUIV4Ooem2FsT1oD+EMHGDOvuWpDyM23ZNwUuU8Qf8Kg0VBljia
         PDzs1kGHjPbF6Ux48WBLL3OWli4UnSibGBaK5jZzFr7UDcgKPj/S9TqwcjRxwIzgS7yB
         p3gML1Aw3LPom98886k/GRu32D0cftJlQ8qlQWNvB2mF4yAey32sZ5SQZ+9LXvPmNfhG
         z7KjtpjwGVwsxYIXw2IZRyVWMiYzL4ztP9xoBOM8nA6f3rn7lBbi1wGSCNzqI2nu63w/
         7vPw==
X-Forwarded-Encrypted: i=1; AL+hErFDsrZkEZ41BBjw0GxLyFKPWSgE7T+vz9WnnVJACjecIaqxq5VnLZMhxUY1ykTu3BthBU+is42K@vger.kernel.org
X-Gm-Message-State: AB4q+uGM8HainkQeltDKwyzoiEDqhbqAZZdnmWeZ6Kyyr91nsUhZZCVd
	qqdb9BUQOivKkVW2AxlJf4Kbodj2Nhs/VovjWlVNPWaGxGZctU2sv7D07Cu6nktRxZtSJxRx56W
	g1rAXCxR/Bi1gXabc7z6ekoXNFj9righmsPL/aihk
X-Gm-Gg: AZFdTZes0G0+rc6eTLuLbw6JA9axm9QaFjKcqDP7Y2P/JLdCfT+oPxA2L/4eepVe7t6
	iyyfhZzHOpnxIXA2inGh5XRdirl+RERcTjPbZ9DQT+dmIug36YbcD3RJCoCW5OUsi5nqvxnEf9N
	Tu7pLexlyAXmVHlcQCBwxdOCgv6hFsL7iU92MjnFZGgK11PSGJtCaR0Hopez9/NypwTr8EBuc5g
	Gw3ZI9JvpW1XDRg0jQUFvOOV+pcUYBLAsTXkr45JUNvZ7lWS7mc8NyTBcPgHpHtaA+QCT7ZaKCx
	MG7ogI6kPHUoou45Gy6FSwzZWADTcTMaf3x9X66PLdC4m07HWKYG/SrmzUVMU7fOb3D1n+I+K1F
	czf1UVElXHkpeOa7r1j0uqHOuKB65jQH6uIs3+N5boORiLOXC8vxh5kJR4i6KN5EU0It6GA==
X-Received: by 2002:a17:902:ce10:b0:2df:9556:6848 with SMTP id
 d9443c01a7336-2f1ba008766mr68037535ad.4.1796567349843; Sun, 06 Dec 2026
 06:29:09 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com> <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
In-Reply-To: <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 6 Dec 2026 09:28:57 -0500
X-Gm-Features: Aa3M54qeG4eAikzVRsXHz-1MfHY0BtZPOHIZ91KlLXtOkBgiy2JtONfcz35I5f0
Message-ID: <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, 
	gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> =
wrote:
> > > What has been changed then ?  Any context ?
>
> What I objected to last year was that
>
> a) only having lsm support wasn't good enough. We also needed to be able
>    to turn this off completely without it.
> b) fds cannot magically disappear or the fd list cut short as this
>    messes up the order. With -EBADF in the slot, an opt-in and a flag
>    the order is fine and it's transparent.
>
> > bpf lsm can do a part of this filtering already:
> >
> >   hook                 runs in  socket types      limit
> >   -------------------  -------  ----------------  ---------------------=
---
> >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the sk=
b
> >   file_receive         recvmsg  all               final fput() in recei=
ver
> >
> > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > unix_stream_sendmsg() has no such hook.
>
> We woulde us it in at a bunch of cases. Two immediate ones that we
> already tried writing:
>
> (1) System services that have to accept fds from unprivileged peers
>     but must never end up holding certain types of files. FUSE files are
>     an obvious example but there's an a lot more.
>
>     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
>     Filtering in recvmsg() doesn't help either because by then the
>     receiver may hold the last reference and has to put it.
>
> (2) Request filtering. A service is sent sockets or pidfds with xattrs
>     set on them and wants to reject the ones for requests it doesn't
>     want to handle based on those xattrs (they can be read locklessly).
>
> sk_filter() is a good place:
>
> * we're in the sender's context
> * we know the receiver
> * the files haven't been queued yet
>
> The crucial part for is that a file we reject is dropped right there and
> never makes it to the receiver otherwise the receiver will be
> responsible for cleaning it up which can be abused for a targeted DOS.
>
> So file_receive() doesn't work for this. socket_sock_rcv_skb throws out
> the whole skb so it doesn't work either. We need to be able to filter
> for fds we expect and want.
>
> The receive side has most of the pieces already since we did a lot of
> work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that an
> LSM denies in recvmsg() keeps its slot and gets the errno instead of
> truncating the array naturally preserving the order and thus allowing
> very targeted drops while leaving the array itself alone.
>
> So what we need is:
>
> * a per-file verdict in sendmsg() for all socket types, after
>   unix_scm_to_skb() and before scm_stat_add():
>   - unix_dgram_sendmsg() next to sk_filter()
>   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fds
>
> * the file needs to be dropped right in sendmsg(). It can never show up
>   in the receive queue, the inflight accounting of the gc graph
>
> * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
>   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC as
>   that will result in an abort in userspace.
>
> * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them a
>   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
>
> Given that last time there was opposition to the idea of letting lsms
> modify data there's no need to pursue an lsm implementation.

While removing a portion of the data passed, e.g. dropping a passed
file descriptor, isn't something we want to support in the LSM layer,
but reassigning a file descriptor to a null/dummy/EBADF/etc. file
based on a security configuration is reasonable for a LSM and
something at least two of the LSMs do today; albeit not quite as
needed/described above, but I see no reason why that couldn't be
added.

--=20
paul-moore.com
