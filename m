Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649700;
	b=pNZjW/yJN9/DOlREJiuW+BsWlne/szxpAzWfPWvArF4pmEfbc1DnyC7xtiKOm+EkxWBL
	 z7UgiiaBfzFFbzI3k320UsiPWltasKf6p7oJctyh2vSK+qBGakPyMlywZLOaAd1I9aiMO
	 2RFdsyQ0yvGM0cl4vAd2sEl72btBc92VzAOPCRgzSPQxvg8fM/jm/VMxoCZgxJxxnibwy
	 xPP/gwjg2NdxP8G6K9hh1SP1e2FKyuNafW/Ohn6TcVMyGW79i4ojq0hHaAp2+oHz2iKlq
	 ppTDdkJ/ya4zL4K2cDM2AXGO+98Z5YYenEzTQghgE9SmOAiCcIVGeNflinMforNUzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649700;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=qxp6Qw5n+SBm4k+Rp/P2Me0H6BzEezG81mxxs03QBws=;
	b=w4LsHHsEWJxTLnll+qXjVFLyvo2Gm36DwQOFnvWpS9TGg8BpUMQaMTjBQ//sc6CJCDPq
	 Q7MRuWC331h5apVi3jXMiweIgQzKgeK0ncZ2BTmGpjFjQS2YhPmFSYFLv5SMRc1dK6HeX
	 NvxyxS7iPjf51PZLKU6Vt6RqmWTkXA9WEUWfX0WUPShWB+BT0mJbCgoEGn1l+dUKaLCJ6
	 XlfKA+1HomlgWUccqghPUwP/aYzvWvor2acyv3cho216RtGfTlE8JrQoOT8j+Ol67QIWZ
	 0zzMCsSsNFBES7HhNdAhAok3fAn1RZn3uc4bGiUQEJ/Nm42hjELc/P80KLdPepwWPMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHGsFwNq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD12B606A682;
	Mon,  7 Dec 2026 13:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lHGsFwNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44B391F0093B;
	Mon,  7 Dec 2026 13:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796649700;
	bh=qxp6Qw5n+SBm4k+Rp/P2Me0H6BzEezG81mxxs03QBws=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lHGsFwNqVqBhJiUNimOTyBkKYWwhRaePRiAjHyXI1eEkJc3b8bmWCjf6Z6MVZuS45
	 QfFe+ZnduvYpfYbgLVJG/+JFOYRGT8fMD7aStWzB2G4SfkiM/W72Xerf/pFDetZTcN
	 3kCem2cBvGO6o2H0BGKULuMhqCkpMbTgw93/n6z/PFXTRNfwTm5xnsdMsJ9kZLQhY9
	 Bgl3YjbaBG0spTeM9wHSAJEJHkY5Kf0M0DUHj0EA4sI8BMbU4kduAy3fuTm3xJGMET
	 Vs5kJjSglz1V3rFCo4jAl12jW74E83PvViMGifCtFpGDo8WsGjVE49iqMZNYnhi/00
	 wL+UeikkGdtUQ==
Date: Mon, 7 Dec 2026 14:21:30 +0100
From: Christian Brauner <brauner@kernel.org>
To: Paul Moore <paul@paul-moore.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, luca.boccassi@gmail.com, andrii@kernel.org, bpf@vger.kernel.org, 
	casey@schaufler-ca.com, daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, 
	haoluo@google.com, jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kpsingh@kernel.org, kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, netdev@vger.kernel.org, 
	omosnace@redhat.com, sdf@fomichev.me, selinux@vger.kernel.org, serge@hallyn.com, 
	song@kernel.org, stephen.smalley.work@gmail.com, yonghong.song@linux.dev
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
Message-ID: <20261207-vornahm-vorenthalten-schnecken-a2527081eb13@brauner>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
 <axNi4aU78yaigWx-@google.com>
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
 <20261205-wimpel-mitmachen-wachsen-c767aabe9f96@brauner>
 <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAHC9VhSzO7e16yPdEVRP20ZcJ08zy9v=YJeV0L5ypT4Hf4On1w@mail.gmail.com>

On Sun, Dec 06, 2026 at 09:28:57AM -0500, Paul Moore wrote:
> On Sat, Dec 5, 2026 at 6:42 PM Christian Brauner <brauner@kernel.org> wrote:
> > On Sat, Dec 05, 2026 at 01:21:47AM +0000, Alexei Starovoitov wrote:
> > > On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > > What has been changed then ?  Any context ?
> >
> > What I objected to last year was that
> >
> > a) only having lsm support wasn't good enough. We also needed to be able
> >    to turn this off completely without it.
> > b) fds cannot magically disappear or the fd list cut short as this
> >    messes up the order. With -EBADF in the slot, an opt-in and a flag
> >    the order is fine and it's transparent.
> >
> > > bpf lsm can do a part of this filtering already:
> > >
> > >   hook                 runs in  socket types      limit
> > >   -------------------  -------  ----------------  ------------------------
> > >   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
> > >   file_receive         recvmsg  all               final fput() in receiver
> > >
> > > unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> > > So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> > > unix_stream_sendmsg() has no such hook.
> >
> > We woulde us it in at a bunch of cases. Two immediate ones that we
> > already tried writing:
> >
> > (1) System services that have to accept fds from unprivileged peers
> >     but must never end up holding certain types of files. FUSE files are
> >     an obvious example but there's an a lot more.
> >
> >     SO_PASSRIGHTS doesn't help because we need ot receive some fds.
> >     Filtering in recvmsg() doesn't help either because by then the
> >     receiver may hold the last reference and has to put it.
> >
> > (2) Request filtering. A service is sent sockets or pidfds with xattrs
> >     set on them and wants to reject the ones for requests it doesn't
> >     want to handle based on those xattrs (they can be read locklessly).
> >
> > sk_filter() is a good place:
> >
> > * we're in the sender's context
> > * we know the receiver
> > * the files haven't been queued yet
> >
> > The crucial part for is that a file we reject is dropped right there and
> > never makes it to the receiver otherwise the receiver will be
> > responsible for cleaning it up which can be abused for a targeted DOS.
> >
> > So file_receive() doesn't work for this. socket_sock_rcv_skb throws out
> > the whole skb so it doesn't work either. We need to be able to filter
> > for fds we expect and want.
> >
> > The receive side has most of the pieces already since we did a lot of
> > work in that area in 2025. Ever since SO_RIGHTS_NOTRUNC a file that an
> > LSM denies in recvmsg() keeps its slot and gets the errno instead of
> > truncating the array naturally preserving the order and thus allowing
> > very targeted drops while leaving the array itself alone.
> >
> > So what we need is:
> >
> > * a per-file verdict in sendmsg() for all socket types, after
> >   unix_scm_to_skb() and before scm_stat_add():
> >   - unix_dgram_sendmsg() next to sk_filter()
> >   - unix_stream_sendmsg() and queue_oob() for the skb carrying the fds
> >
> > * the file needs to be dropped right in sendmsg(). It can never show up
> >   in the receive queue, the inflight accounting of the gc graph
> >
> > * recvmsg() puts -EBADF into the dropped slots and raises a new MSG_*
> >   flag so the receiver knows fds were dropped. It can't be MSG_CTRUNC as
> >   that will result in an abort in userspace.
> >
> > * receivers without SO_RIGHTS_NOTRUNC don't expect holes, so for them a
> >   drop fails sendmsg() with EPERM like SO_PASSRIGHTS does
> >
> > Given that last time there was opposition to the idea of letting lsms
> > modify data there's no need to pursue an lsm implementation.
> 
> While removing a portion of the data passed, e.g. dropping a passed
> file descriptor, isn't something we want to support in the LSM layer,
> but reassigning a file descriptor to a null/dummy/EBADF/etc. file
> based on a security configuration is reasonable for a LSM and
> something at least two of the LSMs do today; albeit not quite as
> needed/described above, but I see no reason why that couldn't be
> added.

Silently dup()ing the file descriptor to /dev/null like selinux does
during exec is not enough and it's also a cause for subtle data bugs.
The reason selinux can't do this during exec is that it is not ok to
just silently lose a file descriptor so dup()-ing to /dev/null is the
best shot.

For SCM_RIGHTS it is the correct behavior though because the caller can
learn at _receive time_ what fds were dropped. It must inspect the
array. After exec you cannot require a task to re-evaluate it's
non-cloexec file descriptors.

So for SCM_RIGHTS dup()-ing the fd to something else is worse because
instead of the other side immediately realizing that a file descriptor
didn't get sent it will end up using a file descriptor that is a sink
potentially dumping a bunch of important data into /dev/null without
ever realizing that.

So we want to keep the array in tact, inform the other side that fds
were dropped and raising -EBADF in the position in the array. If that's
acceptable that's great, if not then that's also ok and then we can
proceed with a bpf only solution.
