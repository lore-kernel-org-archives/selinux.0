Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797453513;
	b=c4y4GtAvbXHmb9XnbYxDXweo/ZONg3MKJ8K5/nGTlPElAFfYL8BNNvFKz/HEUsFVmPo9
	 grX5CfsOFhRLPz5FCCzEL8K5Gwov91iUYXJLCydkmMwNjxwQruvKekQ5ZmuzdL5I8A01j
	 aCbVGDuOhcfhEaanujT9cKAjXd9AQnw16CiRVh89MNTKZLHtSb1NHgXqeVHfCGI6b2y6V
	 nruSVKFiHlUGQOwFp44yYqZ5SsaN1hy9F8TwRw/xo3CrJytWIJoTPaO3tvNZ9QvxXEZ03
	 +O8WmUaB5CrTi/h4460qCN5w7EUuXhV8/hXKMkqiaS7BUjKJRoWZZAVkSgc/GcpaOJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
	b=jO1oI+/4nry2dray73UA2OhwYc2mjKmka8N3VBEtRi4dK3oSZVbi3+el5sw6P0EyMzNK
	 3ZzZdpV49JDE3jxVx3TREJjWRSU3yJa4APT8bCFcASWnbY4NaCuhXuMwb79QbGahO1liI
	 Z2IgBSedR0AaYnwCtYKxhq//zqQdajEH3Wd62K/prQY36WLcouzK3doiLbeGp3CbUQKzA
	 QGaatHXlsKw2fZlCxc+3nG2aW7PnzCjqw5m+K7A7hvkX1JGRXlodF8c6RaCUc+DPFGkyT
	 VrcKOG2y4VpyFJEvugxKJ0xxDaK0LsN2CWyB2kyMlGGnbBKoueU0vcAos9DjLIqGN6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE8D606A6B3
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE8D606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXcwLc8y
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b2d14968c9so26594597b3.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:38:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797453510; cv=none;
        d=google.com; s=arc-20260327;
        b=GebaJ1MJu+Dsb8m3wupK2jtLxOqkUw7L8SrIjEL722TDm1UwghftR/rHpAtSYdGRoR
         RLCDJbWjGtlGlixw8ddVs6pBg/k9aiG7WyFTy40VB7C8spO08T8gQnJJMrTXLRGUn91t
         9Hvh3INifrZNIbF75oOgcK9FS6/Cr/YHKIToo0ZOgjhoyMWVYZGIsq6H6dq8zld87mIK
         Sv6fk//j+mKETSkypeoGrYhgVQbblM6vzQW1NicqM9csBM89vYXNb2YCHHmC2VjAE76y
         aS81CrzLRMB6nQZWIz7mro/6aJoRRqjxTuceW3xj5P4eZyDg0CwlHYgDxVycPs+je88J
         yLLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        fh=rzYTdnd7E+ruLxAk8u4uP27kGRW5HT2Lzj29mxv1Evk=;
        b=DV0ZvqAP87gvgLpJ2LGcOLHe5Tz9lugKTw+hxQaxY0ef85vl5lTQEFULhTMi51Qew+
         emp1OUU8H17GkDI7Z87tP9Yl81pXso4d+UYVc984LX0e7CLZLVFM5qEFT0lr5sul7lHB
         KVs5KpX2TeAZcDcM+FhxB9LKb2X4dC9XqfiXxDt1yrWuVVaNRht8FhCgdZUChUgv8guN
         cPZGQql2slRpFnNZ/pnigA410/DcjIH6Qe7pzetR4Pc8aNemLWbi43F6oabdbIkpyKLX
         QaiHo2RLFC8DvFrMPSosZAgclL/afVtByPGfr5uaR5D5UOt1T4YwVEg6ao2DOhIiaMYB
         NHDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797453510; x=1798058310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=PXcwLc8y3vxN/Kf6J7ddSD8Q0InkryRxLV/XgemFu1Pzzd7tylTa5Egaf005r7y1k9
         PdOZzwp0Q5p3c9QqmzCvVpDlvJLzI0v/u//gg0ZK3uN7KAZHpJnhNXq3Jhi9Ayq0oa7d
         XMzSR6QbvZcDNPZCEfdMTMkIpXHaAVUVX77p0rSQdb0aReVe/nV8yprjU3Rxptalcdwx
         ZC6WVuMxwXKqc6TGVi6LfPbJ6Cl8whsciL7gsHuQZSALcHjpz1HPfu2DXy9bDNjn3FBl
         XtFPTbKl1qVf8pSGW2yZEzWBiMkBnfTVtgSVnRK4Cnd4A/OVbyjNv3PmHDN9+S65vWHJ
         iyyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797453510; x=1798058310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mgbKx63/iev4PDeTfrs5/jM8d95K/5TwmeJMFIEcx8s=;
        b=K11Y2jOBpYDnVlksvpnF8Yz+H7B+nMhQFkKj5O/W8C5vodH2IoU9/Nym2Fo4BE6bJF
         uS/eATSuYQ1hm8zA6BWt9WX7vy6m2ZGydVVSEwZE/2TRdygdVQyQ1LXvwLgEYK7bCOxF
         shY22XTkN4Tt2hEpg8TeA+Y/bKFPF3VKwLkO+Qgf7FdopWKaTKuz8/FWh3YL4atqwRMZ
         HmtEJ9K6ezb0MeEuWcIZZJMsZCw45HPjwYsyUqrKNey3WxaVLeqwv6EMUg6ny+3OYBv4
         hZkwqVSK0ijarJLGCmJB9/CluWW7lQ37KF+mYJsl09CGIl6p31YOLdbDFcml1KXOks3o
         WM4g==
X-Forwarded-Encrypted: i=1; AL+hErEC6Bi2K8WUm/mXwW6MnH2SAMYMG9LMlVEHe1NnUvj01JfZMrTDUL47d8TIkmXse/76PxfeyXJM@vger.kernel.org
X-Gm-Message-State: AB4q+uGShiaiPVAkAEqxcIkx/WZP4JBHoPzGIl+AcXZG+YjkqlSnVTiP
	spP3aWTSVqK/ZWQgeDozcRqzxLkA0sRN+zt25Ze9M1ETWbQehIcW63NwSPMEKex3HrHVY6lQLTr
	Vf803o8qLdGqphs5LvGk7LhaJULxAs+w=
X-Gm-Gg: AZFdTZfBLjSvjj1Nw9b47hC+dw7Mn1jGfrZRiB5eTgN0g+ylzDXFNExoguiwprNyfSq
	wLqnkrcym1Rngs2xo3HOFjurtgOFeY//1BFrjhwdcor7JR8yC3rIvyx0luUK760gMU9kmje2F0z
	y74Mdw2upM/e59P5hDZ8cJ1xwF4QNtOXRn3vY7Sgbm2RBWTWWlmwafAVQPK9XyFkUC8/lLv2cFl
	qo6qk+lz5Q8BjoX5tquatamIEwKExJI+y1tup0I4GfMGMdMva8X7ivuGug6S8IozSU7B8o17GBV
	vPAj445mxo/mBItYjez68PJvwvOlmjAIzfNUtNp3S1cA2M18I5zzrbX7sTpm2p1tUGkbVZQfOIY
	EjuHqCnXryb7YGClkHi/yTAIUiPCdFU/RO3KG3FQgK0xWIVg3EGsMvkoY2tC2G8f7Jk2O4Fc6x0
	384YBXWMjjuSDF9jFEGhnuNz3JrsqSIq9+SMAvNM6FI2TCVMBKnY+2tftErssPvvDYqViDyUnKH
	jI3sJ+P
X-Received: by 2002:a05:690c:a206:10b0:8b7:a371:193a with SMTP id
 00721157ae682-8b7bedaeeb7mr9240927b3.1.1797453510669; Wed, 16 Dec 2026
 12:38:30 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203120210.2-1-kim@sondrup.io>
In-Reply-To: <20261203120210.2-1-kim@sondrup.io>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:38:20 -0500
X-Gm-Features: Aa3M54qWItUFe-gbmag2K1V_wYuEXpKUEeK24bKbrBs2suF1kRM3VC29E5gV3yE
Message-ID: <CAEjxPJ6hyWRTDdritUpRCNzq=_pxU3N861Sy2H3r4+CxOVy4rw@mail.gmail.com>
Subject: Re: [PATCH] cachefiles: Use the cache's credentials for reads and writes
To: Kim Sondrup <kim@sondrup.io>
Cc: David Howells <dhowells@redhat.com>, Christian Brauner <brauner@kernel.org>, 
	Paulo Alcantara <pc@manguebit.org>, Jeff Layton <jlayton@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, selinux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:02=E2=80=AFAM Kim Sondrup <kim@sondrup.io> wrote:
>
> When a confined task (such as a container or VM running under
> container_t) reads from a network filesystem with fscache under SELinux
> enforcing, every cache read fails and data is refetched from the server.
> Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
> collector to only use one work item"), in-task copy-to-cache writes
> (such as through memory mappings) are denied as well. Each failure logs
> an SELinux denial:
>
>   avc:  denied  { read } for  pid=3D... comm=3D...
>     scontext=3Dsystem_u:system_r:container_t:s0:c355,c657
>     tcontext=3Dsystem_u:object_r:cachefiles_var_t:s0 tclass=3Dfile
>
> Cachefiles opens backing cache files with the cache's credentials, and
> Documentation/filesystems/caching/cachefiles.rst ("Security Model and
> SELinux") specifies that it should switch to those credentials when
> accessing the cache. However, cachefiles_read() and __cachefiles_write()
> do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
> revalidate access against the calling task's SID via
> security_file_permission(), which gets denied.
>
> Switch to the cache's credentials around the read and write operations,
> matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
> access checks remain enforced on the network filesystem inode, so the
> task gains no unauthorized access. With this change, cache reads and
> writes succeed under SELinux enforcing with zero denials.
>
> Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kim Sondrup <kim@sondrup.io>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
