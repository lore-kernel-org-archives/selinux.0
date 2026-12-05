Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434958;
	b=v580xbDNTFXHkH7dNEBquLDOQr0+gh5FHgEFAi3+7PIJNJ4KxLtGdX+CSy5fDFnQkMg9
	 XdQ3QV/e4niZTFZMMICjZJmtg8EcQlvDmWFkxlABZn0oawB4b+QmImo8XZxWDvhGrcyqI
	 FlhcQs2hgVfSJ3u1eCJRqxSLIosNnhD1onKTBK56S3M7KCIP7FuxdH9Wxic6UWGp5Tm9X
	 6s3GQhbsH5EXppb2nyK2bwa74jExeb7AgKHzgpSDbuJFWK94HTfg3YXA1GGzDXNFvjUZo
	 FD2n8HmzQN6o4m7TLywOQ1vvRaVwXZqRtHAyXuvkeJGDV9P4xFMejMRf4NiUi/KMSIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
	b=J8VxaaI4O2SGRF+mXMy9633OCWhNTUC9wE2Kjs40z4DU0EcER4bMNnV6CD26cLKwRoGY
	 8C2V6RdTpx/kLBMq3rynT3LippY4Sv+Gwi7G7EfLWnDPHvLaaJNim1jsQYmMLq6urVUuD
	 yOOyxHbNP9sjzwuwv1Cg/I+B3NZ52ttFu8xc2mm/wWwDgcGbqV8O3q2SMTHb4bwdE8DV5
	 oxrBm3rlbIJ2hofRaOZn/uafYh/fXItESAga8jMjU1RrorYNg/hw/UcI5w8ixMOcd/tP+
	 UnbbviUFQdZboTth4WU1RPh4xPwfC2BhKQD5So1223zGp1Gu1z7ibQGDyYTW0WZLWCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F970606A32C
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 01:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F970606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5363316fa0cso17359081cf.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 17:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434957; cv=none;
        d=google.com; s=arc-20260327;
        b=kY+7sOG4GKub4qWfDhuAgQr3hTi61XIWnJZtW+Sg0663uyG1Mu5whYgIgz+Ia994aj
         TGtGvEQkzq2duv553IRosOpY7fZ64pHBaNEq6G2viNDEUydFjcp6mfZyHj+yJNtG5oOR
         Py35xU0YsF03Sqmmlp1YJKnOvLXdRahoC8Eno8B0MVIhXy+2RwWfvOrn2KEqx8fkB4KB
         F2QI75iT+JdBYgh1ZcuFpeQdD4CG0+Mo2GAKG9JLe3ZZQdVap6qRgA/0WuFlEUH2RyiK
         SFjhLkSNPOtabY8HdiwNqmcjhb4lud9jTb0FD9wd8G7ImsckkGsYlJCYfulBiwoUHN33
         H/wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        fh=w6ifSGRPdioYEMzDxD8BMCCCPGsQHrI0kYoJQ8OBI1g=;
        b=gMGx4xHibHs6eazkyr9E538rb80vtLY/JIe0aVcIPvPxghi0407peEwp06lpi+hr+t
         26Fh1WbWp7irvkxEkCpXHsrdzO5XPMOdXqOzYVxzXIBrtFG5lLm5NhQWvl2gzfUmOdgy
         DBWhhDp+6D6k/2mMjvzCoX2ZE6WyKe3cGdIU/smekseZrZDNKx7TqOY7dtTsjC3vyfNq
         r5YLR/nrfU93epy+ezpSESTkl6j4wD+tBCaFJK8BdCA8OYMvLV9F7lJWDcYVAdJ6K5k3
         OpBiN1C44NE97TcALDs3XQ15FLQUDpiEkT+0hfnhdBuHX5d9kY4gBKsqtXcIeUvEvuiI
         1w2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434957; x=1797039757; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=AeBkIVJ7QItTyaBieOB+I6062IbZtEUXtuoszdNCA4jffpybjelCDktzIoGu8Bczvq
         u0KppDgpgHuso/TnTc7fNqX4OPLXjYiNl6Se6iEdBTYfNik/TsWLxwIG/VoBmIJGWKZm
         7Q/I5erta6A+oo/+VdNO5JcySXV66mFsQES3MZnx33NJSyhJTJ4Ome5oXbgtwshCxeg0
         SQG0RGsv00pFYdCwUNx3bA0HKRxJdNL/O2aUEivnYl4k7neiuPiAHovxQHzjbwrg0t5c
         DkbA+fwxAHRsrwCf5Xmf0kucdWyXzzixAI3jiH4DrD7Jlea98AieL0H+MYVJE+6jeZTi
         E0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434957; x=1797039757;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=lpMDhAaPm2XWSfWWg4CaodJeUo6QZyRXR2XqXp8lWiuG/y44AmgumMi7f84tT0pV+x
         KFUdwmWrKue9aqxQQCyJcIRqivqLTeGM0HU0xOvmC/M+ZzivUcqoUmZleBdUlI+beBul
         9MmGC81ZFZbsT2Y74PI6rt9910AAge7I9DTCwyYjbmG3zTyDdwx7+A7Mws7q1gXBAEJO
         kN+BxhqXcjU7gvnnDNfhIeeUWuI3ztnrPWa6t3oA+kE0oWB+qTxi/fs0Ic3c4ZPXP+YI
         Ed+hIZQ15UBCDPyEEEtMEIhJ4AV9+hVsasSo1I8alTIiYcgAY7cZDLCzVJ8zn7HaY8zK
         5dqg==
X-Forwarded-Encrypted: i=1; AL+hErGpr9jArLjsd8PsuVqD+IfnlECFMl870S/AcpHbS9K9/I5Fw8vSmuzGPthkE4AeB32oFzNcvdLr@vger.kernel.org
X-Gm-Message-State: APuU4Z9xFmzjocdT8q3vkUrQNyL5v25QUxrsRt9d2Vff0mPASGHN8hYV
	ACle/69rNMoZJ3Zz7kisKXHdYFIk1FerJTKh6/0HaJ4re6HRSib7NWH4SROzmklXaSUiYqQh1Q6
	zBTGhSs/vlVFsML4/l+89MGV3NX2t4mc=
X-Gm-Gg: AZFdTZdx8Eg3vV5KwtlpbUGCDhLHMmR45OiyT96E3J6t+rF4Tb70MlY5Kn2jGqZoXcK
	ZB1EpK/pPp4dHTmXrZQyMMF3VyqdadJJMkNbjfW04dArOPm+QYXTmkzMl4O4Au4BezgaRtXzQ0I
	gY9zskoXydnp9R6N367F7f5auZiUpeK+SVJ2wIlEhRLVeyrNNS6AlkU0g60dj4YTKfj2AOePd1G
	0/IauS40uMWpQSjpmkLMMl/bvK7x9Ilg+azHJ2nYQjNtPlIyBHmjcj6bguIzu9H707NvxaNLGVV
	PFEOGwnXxSNeyRDx34gCK5xOAc5o+wvAyr7BeILmPqGHAiLdwVD5TsLx1Tn7nSHd6bLFgmyj6AQ
	Hvmey1fY2wB21hNZQv9XvYxDO/BTytZ7FiV9qAv1XbpIuZnfFu+BfBRY95d7OoXwY1xEo5tk=
X-Received: by 2002:a05:622a:2512:b0:536:5ee8:cca9 with SMTP id
 d75a77b69052e-55e3895e0femr67628151cf.12.1796434956652; Fri, 04 Dec 2026
 17:42:36 -0800 (PST)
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
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com> <axNoQfXHYj0K1nOl@google.com>
In-Reply-To: <axNoQfXHYj0K1nOl@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:42:24 +0000
X-Gm-Features: Aa3M54oTm1QkpgUGI-b90ZDiiAJYirAH1B0gT8C1oOkXCrm1oorDi-hDHk477OY
Message-ID: <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > Hi Kuniyuki,
> > > >
> > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > >
> > > Hmmm ... ??
> > >
> > > I remember Christian and Lennart didn't want the filtering
> > > capability with BPF and rather preferred just a socket option
> > > for all or nothing.
> > >
> > > What has been changed then ?  Any context ?
> >
> > I wasn't part of those talks, but what happened is that AI tools
> > figured out FUSE exists, and our security issue tracker is keeling
> > over :-)
> > So we really need to be able to install sender-side filters to stop
> > certain types of FDs, like FUSE ones, from being sent in the first
> > place...
>
> What's the preferred API ?
>
> e.g. the app wants to preserve fd order, etc.

Given the typical way these protocols are constructed is that an index
of each FD to identify it is passed in some custom format in the
message buffer, which means it's unrealistic the filter could do
something about it, I think the sensible way would be to preserve the
order, and if the Nth FD is dropped, every (eventual) FD past it is
dropped as well, and the FD counter is updated to reflect this? The
in-band index is typically checked against the received FD count, so
this should work out of the box.

E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
are dropped too, while the 1st one still goes through, and the message
has a FD count of 1.

I am not a kernel expert so I do not know whether this would be
expressed in the bpf-lsm program, or in the kernel code itself.

Christian/Lennart does this make sense?
