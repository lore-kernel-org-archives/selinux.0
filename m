Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677144;
	b=rYHxZaEEMNEsu6YqF9qH5fuRVr19j1/Scj+rjQgJv/k1w/Vzbp0CIt+0+3AebfJspUVq
	 e/7v1DNE06ZcLMgaPEKZHxCOP5ea6kTGOh0j21RQevF19+4v94N0T2+kI/0QvJJFE/LqX
	 Jc6WTioae4WfFm8Gm6S0CHTvgis6geZyKv4sHsbNFGvKfLsnPzNeBBvkXgEViMd6kgma3
	 oeNv4h1paRjVRS5nckBa7TmTFCdvvyrtyNho7K1RCGZPe3KiYJWf5ktDEDTf80eV58s9x
	 BmHicDpoqvZjADuoeSCT2VrG/XQ2apuA+ZIIUV7pS16LIsVDsV5EYstog3OIdCN+Ikw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
	b=5cpo5ikSBRny0QaKWpWRxF9SCk2n6PiQLgmIj80ili3dBIVmeiwz4RJNxjtqbd2DK3v5
	 yaIiNfGQsmcdfPXowt6o0CLP2uvQtHcfCVZa9rmmRZOYxJskZ1TDYZbF+Un4vvoOyVlLy
	 0fqPJEJaYJ4Ru8gp3oba84EJbA1gtB6t8Cv1CKJ+/3rair3xqd6gHG67ARJaqsJNeR6DV
	 mcCEfT1IHW9zTixhH0FLs/NV3HDNQqk4u5KpXkZAf/s/4QCIuo284juYqL9MWyLrh4YQe
	 WmB2SaikkVcKE24vx6BDnFz3XX6nzleafo9l90E5b1+C+ayN9AL8XeSVRAqk4jJVbXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="C/eKaKF0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF4A606A32F
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 20:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF4A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=C/eKaKF0
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso173304b3a.1
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 12:59:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796677143; cv=none;
        d=google.com; s=arc-20260327;
        b=CpJ8PPoctImQFlhghXUeZf9pJt0pAyh5kodYeZ9Qv3bnlebi5e78tDwhGgJHGNgxR/
         elbntVlWs4RRSJ+Z+uINDlvRLWSN4nQn2D6gm1eQeK+b3M4KS1gyejT3gDfPi2lm6VD6
         xrse4tROy/tKPhKbwJPVZVQzkYZjjVyePHKwhjhAuU1wTEL9t+Xupnj0V6GPmmdqYc9G
         0KJK4e2mrYB5zBzGwSf3hZrizxj9pbgB84FLgXgLOiDKR5VTce/V73lB13Sz0k4wq5Fv
         3PBMFM7o81MO88Yg1bM9OX42hE9uwPeHkh2cXC8okA1eE/Qq0oALEz2FXNav4hm4POf/
         t0ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        fh=cIFkdGea7uWzWhn+c42rDl0A0QqB5b0zQHGS19eHREg=;
        b=c2UtgV3VHdw//x0Bl+08EMCJKy29KFFbsJ1aMVnvjB/yLoUBQ7dk6F650M0zY8BlsT
         +iUpZUhjz4jrgu3k7DO3rssUNnG4kpQOq+YMeEdmTXphF59wsr/Grw+d7hSBtwmguDIZ
         kprwhXm5si1Xhns6o2uExO9EMcJav77KHrBvvuQtVGPKE7nc36GJpVw0SUdsTsmv7Zxu
         4R+wwx1qxSLaXqV5n2uEtzhqJ7oHM0XzN1PVUHMGgNQka0BvLABeC4B9CSZaBSNjpkd5
         JUzQC435xywAdzNTE/nJCz8YLz4wrNy2sF2196/QOirt89dx2fTVAzNWapIG3aBkep/0
         3/ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796677143; x=1797281943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=C/eKaKF009PYfWgucZM/ZwTZniF5/3UDTCG7jgaKug49ODZQSdFfrfwFjFM+8y0NbB
         XAgQEi6YRMEecQFpMxsuNv1uNAD27WuGboy+fLyhnaxC6CTSt8d3GcVflzdaCF4tcGj0
         TGlmg0U6CSdIgMuoSm0RQiyu2PrNoT6M9C4bJD57zUC7pWuVjKNkKHU2pW5rVUHPjnqD
         Lr8vmDLIPzQvW8zKx4c+VCDPPUXoIwhn0QlnaEWygt/FIquNVpSgYhGXZuvNGEqdUqE2
         vPEE2yWBcl+BjcwZ4zsduQltIz1cII4RFkIQv37Z4V6jlaXnoDu8OOpjYi/+8/b08xFA
         gkkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677143; x=1797281943;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1bPqur4k+bjfXZTfUvInQ4qOJ0UkjgfxghIbraSFTw=;
        b=uzi6WWKy3wXQBYFFAiyV3pqPanQNpQt0o2+OcVJzWScWHlPN3znXIAy58JK90TdGt1
         KbIDn0bIZwmV5vF8DeKKsI23l/BphldkmCxRBscPmYow5rNyRRhlPolJ3Mxju3VXhqEP
         K3kOfmV32srySEX8zQnF8HPenexaQCuUz5UhXju+GV5sRHBXdHiwEbeMnlk9somog41v
         30zZLDnRn5vECg4B6OvffwUrP8JfNBb7NcJyvBcjDWKQNvPweVR5yQDAX2rGvkx7XuC2
         CBExJ4BZiT44JErwyKeNvoUfOqjAFdJlfcY8nZjBwiGiYY317y2tDEAWiPHiPVOYfgy2
         ceNQ==
X-Forwarded-Encrypted: i=1; AL+hErE8aEeBjL9EU1cZ7R08HrwgR3j4IAC27YVyeE9v4jDyRcvk2E4NQNCU28GUxVfcXws5FjCUnH8g@vger.kernel.org
X-Gm-Message-State: AB4q+uGH9vwRIAvvnzAboDE2LiRdF2q4A/LD5AAiVmtvHxn/WroSaiOC
	Gc1C7VI/wfpwD+2uUpEOqmKratCs+1Esoqdv2HJz4Si0TnCu52GTw4FvTmhnU6oTHoFN6zEUEKC
	h9vGmFx9sa7214jHVXZDooGN2sKV7jhG6ZqLp+tay
X-Gm-Gg: AZFdTZf4O3UcCESTEM34ESzI+xEN8yrITMA5GCeI1s+vIiXZgx0KhhjSxXE1z3yEs4c
	jCTxvpDezPWPbFoFiOvRyitwJZKXqQi3AncPK1oU+MCt3fNQxWquTYLAR8laj9HGbN7Lowq4Aiw
	Qgr0LlkZH9cc5ML5edetSThIJnwmJnn/9svxk8F8BU4m78B3+wdSmgKxrREKg7kIg+NpFECxMhC
	q7Fb0EoQVjhOhPyucIhRWKkoQb0ub5sVL7GDgwejq/EJHY+87aUOzQwi68yLUrH2crXAKPXMSZe
	n1sxRZ/IXSrPWGTzgtpvOu5sL5M7OZsp1hYmZp7PaRRxWtq92dnPy6SK2rHSTnx2nnA16Ingnem
	xSYPKW6IDrchMuuw89bnyT7oCFuzZcpuWxkbEDhEpkA3RmM1pQOaiX0QAshX/FA/yNaFp
X-Received: by 2002:a05:6a00:4c13:b0:8c6:37f1:16cb with SMTP id
 d2e1a72fcca58-8e3a07cef35mr411739b3a.47.1796677143116; Mon, 07 Dec 2026
 12:59:03 -0800 (PST)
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
 <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com> <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
In-Reply-To: <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 7 Dec 2026 15:58:51 -0500
X-Gm-Features: Aa3M54pV3H5V0NEvtzLfwkWlIWSsr14EgGz2wLOxpw6LEHhmQDN6b_XEeNHOFQ8
Message-ID: <CAHC9VhTQmHQ7jaEKzaUG5fAeQNQZaqsxjt=A7OcVUXNqw7enKg@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 8:21=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
> On Sun, Dec 06, 2026 at 09:28:57AM -0500, Paul Moore wrote:
> > On Sat, Dec 5, 2026 at 6:42=E2=80=AFPM Christian Brauner <brauner@kerne=
l.org> wrote:
> > > On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > > > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> > > > > What has been changed then ?  Any context ?
> > >
> > > What I objected to last year was that
> > >
> > > a) only having lsm support wasn't good enough. We also needed to be a=
ble
> > >    to turn this off completely without it.
> > > b) fds cannot magically disappear or the fd list cut short as this
> > >    messes up the order. With -EBADF in the slot, an opt-in and a flag
> > >    the order is fine and it's transparent.
> > >
> > > > bpf lsm can do a part of this filtering already:
> > > >
> > > >   hook                 runs in  socket types      limit
> > > >   -------------------  -------  ----------------  -----------------=
-------
> > > >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of th=
e skb
> > > >   file_receive         recvmsg  all               final fput() in r=
eceiver
> > > >
> > > > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > > > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > > > unix_stream_sendmsg() has no such hook.
> > >
> > > We woulde us it in at a bunch of cases. Two immediate ones that we
> > > already tried writing:
> > >
> > > (1) System services that have to accept fds from unprivileged peers
> > >     but must never end up holding certain types of files. FUSE files =
are
> > >     an obvious example but there's an a lot more.
> > >
> > >     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
> > >     Filtering in recvmsg() doesn't help either because by then the
> > >     receiver may hold the last reference and has to put it.
> > >
> > > (2) Request filtering. A service is sent sockets or pidfds with xattr=
s
> > >     set on them and wants to reject the ones for requests it doesn't
> > >     want to handle based on those xattrs (they can be read locklessly=
).
> > >
> > > sk_filter() is a good place:
> > >
> > > * we're in the sender's context
> > > * we know the receiver
> > > * the files haven't been queued yet
> > >
> > > The crucial part for is that a file we reject is dropped right there =
and
> > > never makes it to the receiver otherwise the receiver will be
> > > responsible for cleaning it up which can be abused for a targeted DOS=
.
> > >
> > > So file_receive() doesn't work for this. socket_sock_rcv_skb throws o=
ut
> > > the whole skb so it doesn't work either. We need to be able to filter
> > > for fds we expect and want.
> > >
> > > The receive side has most of the pieces already since we did a lot of
> > > work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that a=
n
> > > LSM denies in recvmsg() keeps its slot and gets the errno instead of
> > > truncating the array naturally preserving the order and thus allowing
> > > very targeted drops while leaving the array itself alone.
> > >
> > > So what we need is:
> > >
> > > * a per-file verdict in sendmsg() for all socket types, after
> > >   unix_scm_to_skb() and before scm_stat_add():
> > >   - unix_dgram_sendmsg() next to sk_filter()
> > >   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fd=
s
> > >
> > > * the file needs to be dropped right in sendmsg(). It can never show =
up
> > >   in the receive queue, the inflight accounting of the gc graph
> > >
> > > * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
> > >   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC=
 as
> > >   that will result in an abort in userspace.
> > >
> > > * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them=
 a
> > >   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
> > >
> > > Given that last time there was opposition to the idea of letting lsms
> > > modify data there's no need to pursue an lsm implementation.
> >
> > While removing a portion of the data passed, e.g. dropping a passed
> > file descriptor, isn't something we want to support in the LSM layer,
> > but reassigning a file descriptor to a null/dummy/EBADF/etc. file
> > based on a security configuration is reasonable for a LSM and
> > something at least two of the LSMs do today; albeit not quite as
> > needed/described above, but I see no reason why that couldn't be
> > added.
>
> Silently dup()ing the file descriptor to /dev/null like selinux does
> during exec is not enough and it's also a cause for subtle data bugs.
> The reason selinux can't do this during exec is that it is not ok to
> just silently lose a file descriptor so dup()-ing to /dev/null is the
> best shot.
>
> For SCM_RIGHTS it is the correct behavior though because the caller can
> learn at _receive time_ what fds were dropped. It must inspect the
> array. After exec you cannot require a task to re-evaluate it's
> non-cloexec file descriptors.
>
> So for SCM_RIGHTS dup()-ing the fd to something else is worse because
> instead of the other side immediately realizing that a file descriptor
> didn't get sent it will end up using a file descriptor that is a sink
> potentially dumping a bunch of important data into /dev/null without
> ever realizing that.
>
> So we want to keep the array in tact, inform the other side that fds
> were dropped and raising -EBADF in the position in the array. If that's
> acceptable that's great, if not then that's also ok and then we can
> proceed with a bpf only solution.

I only mentioned the existing AppArmor and SELinux fd dup'ing to show
that there is precedent for the LSM manipulating the file descriptors.
As I mentioned, the existing manipulation isn't quite the same as what
you are describing here, but I still believe there is broad precedent,
and I don't have a problem supporting that in the LSM.

As far as the SCM_RIGHTS fd passing access control is concerned, from
a LSM perspective it would be preferable if the -EBADF fd substitution
was done in the socket/SCM code based on a decision made in the LSM
hook as opposed to the individual LSM hook callbacks being responsible
for the substitution.  Not only does this ensure a consistent behavior
for blocking the passing of SCM_RIGHTS fds, it also opens the door to
granting visibility of the SCM_RIGHTS fds to all the enabled LSMs who
want it (of course this would require the hook to behave slightly
differently than the typical fail-fast behavior seen in most hooks).

However, if there is no general agreement on how to handle the
rejection of a SCM_RIGHTS fd, e.g. -EBADF, then we would have to move
that code into the LSMs.  I tend to believe that would not be the best
approach, but in this particular case it isn't something I feel strong
enough about to raise an objection.

--=20
paul-moore.com
