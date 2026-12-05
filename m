Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466308;
	b=Z+18zV4sHPnMbZ1KjUWY/AZR5BXiwztVP02NLVy/fjLg0hpTdpiBIvNFighDscblGXE0
	 N2rNY12ECDtw6piq0MYftAgImryKV0Q4j0bd+lyZzfvmWzpmrnLDfOJYOqs2f97hMGiMc
	 YJeMWCWZ7LqyL1NCALES8zf+3KX5rew7t9y7wHgRBPVlOLntPLitxJUj+Wd1CbyXZYzmu
	 uT2rGV3/BFK6Sz5mta3jIzs18/WiWk/aHyA7S7stR+BxT8jeorbDx9C259jtqdBvlDN+c
	 6x7lYqudvKgLjPkWaYOjt8BLnk2CgwXvMxADi09YcPdtZo+jnZVj9XHVLW7frPFHNfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
	b=GBZy2TSCn8G6Bx8Ef1f361x28JInAHS2TNtUpTr0cvQtEoHGkEjaNnZsyIvoppA42MW9
	 LDSyt8j9hX8OwEOiNNZzN6TbMUvtSrp9+yS6DDbMw2MdtEqWaoYPUkVmXaqCj6gGZw0zD
	 uZpJhtrL7U3MUrFN/g+qQxpFhNPcZsPRsmCeNc4xxMuWMwvVzP34r18EmJb6VNVhFAM96
	 VtOizJKCjtASEKAp4I4XIsavPLemR+tc9SVWCKtae0JMbdlpGQ6bys8/zEQ62sZmmpGd1
	 uKwqC26d6YObkG6qMnxzunoI8CmcvbYwSvCuSauGqA9ujseCOqvVU0OXaBXejYvdhdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0131C606A330
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0131C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d6981c67so11598727b3.1
        for <selinux@vger.kernel.org>; Sat, 05 Dec 2026 02:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466307; cv=none;
        d=google.com; s=arc-20260327;
        b=Xs0C5r+iRvhMKep3dwEexpmS/ZH2ycUqV6mTRI84jUTVsxQaM2EVfBuxcAWUd2pM5H
         Ba+OENJwbC9FRRN6beud5EGTHZs8SrbJeGdsjWed8Mu3kJ3MWyTyXJ1D5D/86ETMc6e0
         3uXHGIQmvyEQNFtkXd7NByWTOsR0wK2VxudlHsPALyVCzA6+TFdT2fD4NOuL0/3/ML9c
         8OTcgqRgrA3WRxH72TDWbBUK+bMF0YS3oVwZ+2yahMB87r2CIowE8SAlG3NptLyobvhB
         UPvBlThGkccq8smD9jThW+JgH5gGbGiV5hI2Cdy78LbGFBlKy1GMZsNpW2XYce9qfDSQ
         axAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        fh=zZQtNhJIYyJnZ2poX3vzrk8gphxejr73vA/HjyOSor8=;
        b=e6cJVDWA4PYvMJqsa/kMEtbSbPZBI8V6hzWj9cheoRbXxq7gBKeNF97oT8I3gI4lRL
         MnwkGmBYSJfuJ2kCMfg/1HN0QpRDk+f3dGqlITuTZTKuXRclA8gNp5Xv2Xn5OisCOtn2
         P9dBAtpS2gMyEXAxW6BnSHj5vsn0KudY/cBK6K/arSFktR6jBBdwCm1mooDGF8IlJ4O0
         havB6s9O/+AeQS9JoAms9VusS1Pl6txFK9hlKPNghqc98441Hu5Pkt0DBha1S9BkHbbi
         dYSZ51gLf3yC4/w44DL0OJoD4nuyHKgueW1nBW8U3iYUQk4bMdhsLSXPLylkyj+MIDT+
         ma0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466307; x=1797071107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=C2tjiQWO2DokFd2lAUv/W/tcWuqZf3SdPF28aVOVlLKCRgwqXW1QHH/6nkImkR8VwJ
         QZajAxLmn9ubCOHXgOwqyOrbB/tEFhVQuE9rOZULWGP4ZZYBC4y1GyAEJyTIzJP73J1D
         jsYMkr073GVQsSdBelLzqLK8dHujuK9kfvpqHcHArU3Jve2YE41X1YVZlPZybSblOTTn
         oFOeEhSIbsn4A2fFKCSPuNU8Lt7FT47dftQd3QhpFvkmM75fz52G123ch4cRJZQyAWXb
         v+229ycgSfztQ0atxd6ipxjXNAjUyVpfLzjEoKnn0IEO2DKYzFXZa17YPP5avH1phn21
         k8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466307; x=1797071107;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=2iGW8G0XGxEkJ5zVVj3VxCI+leoBJ1YnSCaTQ4u3/wt4MzkUPlJLSywHcRFUDc2Vtn
         u8y5ckd2LyRVtWcEMPFS+L0Fsj7mzXDZKXBkyJzpsIqcvk8/XGC+30ibuqZ9WlhQaX2S
         K8xF0m99COTrg5IqXG4lB/AbXYJMlZjFPmtwpjLrepSTRIUJbO7o8OkMVfVmnUd5B+3x
         7GAE1r9qTxABfuyWFvLdXs9gpAUOKxFE+BopylqhH/3My+j7ox5y0ANKVcOPK1y/IIxD
         NCTo56xVjYRMnyflKsL1iHeViFeyh8q9d4OtP0celNtuzPFzDbpyQIpPTHFK3hGud1pw
         ijHA==
X-Forwarded-Encrypted: i=1; AL+hErEaMWGhRGjbhQYAVDykvbm2HATXlBlVpbX33M7rf/S/cYdS9yhs6PXo1haoBpoK0iw4+LGp/s+l@vger.kernel.org
X-Gm-Message-State: AB4q+uE86au7Q+QXSN7nzYGW7PQJt1sDZ3Vokxh/5wlrr4yrrQTeH+UY
	/VjpS4DkQg/s9zlJ+lbA6bF/m4RMthE+4H+XwXA0A+96/lZVir54TUlFfUBkhZ6WbhCZUm1yWfl
	WaSWAjeH4h/FhuFq/UaLcyDZP8uPasXs=
X-Gm-Gg: AZFdTZdMo8yod8tcIv1wKJMi/oc0Dc2u7eHvLo6sY5eI4DNWIqWOJIup5akWpP3R1aS
	lwC3tL8DLANyyVi/+EDAeqQBEaYCuDPOoLgw5qTXXgkUhAkvozVugSoizDWZI8b0+VrG2MX9jTK
	0AIb/i3S/ZJp1/glRffRQYcn/DC+HJ4wbiASjcSll6JIcfL42SwdXRwsMEv65kAkeFQ4sksicI7
	8TnPgwqzYOOCjS4YLiRYi6oaqZfJTj1WnfrPvsmlkqGicmF1HubdkD1OHRn6upzDzpQfR4mTg3g
	tbJV13GR5MibZ8IVCiT4VH4LJfvYVymo5AMBHnY5pxQsQxZzTsiLb/eMJOKsTpEk2Hl8vP2+yiI
	McNmKyJ/XIHs7Ed8X/AJAgegrCkYoafLAoNxwdyzrZAyZU/O8yrFeBpQ5ypQwiFqhSr7r8tg=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b659dc869fmr27087597b3.3.1796466306864; Sat, 05 Dec 2026
 02:25:06 -0800 (PST)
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
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
 <axNoQfXHYj0K1nOl@google.com> <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
 <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
In-Reply-To: <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 10:24:55 +0000
X-Gm-Features: Aa3M54qiCyb7UR69X4gC7FX5PYVx3eFJ3TUxOdwsw-N_KoyJkhVcH37JYwtHB0Q
Message-ID: <CAMw=ZnQ055NOk0iiSqO+x8=h47so=dkimfZseU7eLW=4DsHG8Q@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	ast@kernel.org, bpf@vger.kernel.org, casey@schaufler-ca.com, 
	daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, 
	jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kpsingh@kernel.org, kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 10:14, Christian Brauner <brauner@kernel.org> wrote:
>
> On Sat, Dec 05, 2026 at 01:42:24AM +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > > > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > > >
> > > > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > > > Hi Kuniyuki,
> > > > > >
> > > > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > > > >
> > > > > Hmmm ... ??
> > > > >
> > > > > I remember Christian and Lennart didn't want the filtering
> > > > > capability with BPF and rather preferred just a socket option
> > > > > for all or nothing.
> > > > >
> > > > > What has been changed then ?  Any context ?
> > > >
> > > > I wasn't part of those talks, but what happened is that AI tools
> > > > figured out FUSE exists, and our security issue tracker is keeling
> > > > over :-)
> > > > So we really need to be able to install sender-side filters to stop
> > > > certain types of FDs, like FUSE ones, from being sent in the first
> > > > place...
> > >
> > > What's the preferred API ?
> > >
> > > e.g. the app wants to preserve fd order, etc.
> >
> > Given the typical way these protocols are constructed is that an index
> > of each FD to identify it is passed in some custom format in the
> > message buffer, which means it's unrealistic the filter could do
> > something about it, I think the sensible way would be to preserve the
> > order, and if the Nth FD is dropped, every (eventual) FD past it is
> > dropped as well, and the FD counter is updated to reflect this? The
> > in-band index is typically checked against the received FD count, so
> > this should work out of the box.
> >
> > E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
> > are dropped too, while the 1st one still goes through, and the message
> > has a FD count of 1.
>
> That makes the API less useful. I would also like to use it to do
> request filtering. Say someone sends me a file with a socket xattr set
> or a pidfd xattr set - both of which can be read locklessly - then I
> want to reject the file descriptors for requests I don't intend to
> handle based on that xattr (and not for security reasons per se). They
> can be in the middle of the array. So we should simply set a -EBADF
> sentinel for the fds for the files that we dropped. Then the order is
> preserved naturally. We should probably also raise a flag so that the
> receiver can see that fds were dropped and said flag shouldn't indicate
> failure.

I didn't know swapping the fd for EBADF was possible, that sounds
indeed better yes
