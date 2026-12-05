Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796465647;
	b=n8sd2vMC6ih8SD2dGREOBczPzEB2vuwBGf47plwTAYuYcIl2WGfSc+hpV3w1wBwZt+TU
	 1MRk4ZCGR3+XTjpnH9rbUF235uA3ZXZdRPPkKb2QWgMuKoQYlNpcB+52wmICYO7zr4ib+
	 9dHVQoPnTu6f+XC3zVs1Glz/8sU7F9Mbo/mLkJq/piuxZWWUmsZy6ghLvBXH/eF5rUWVY
	 FLSYm36bZR7SLdO8HQHcDeBo2dJQLpF6wW9XsQ4lv0EjwLIdDHcisVbOwNXel/4inodNA
	 Y+fhnuSlQgxrKVstxlGY30hcba4pLDCC3TRNSa8/P+kQt6CdLKKLufVmAaritUbLP9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796465647;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/cR+Bc8au/Mx2/qjNhZDTBvi/UTyPG5qfE7u8Dk5auM=;
	b=w0nQO2toKunMMaAD1XPrAdUadTcIwao0A7br4eWWHc+ehWcrSGV0nwM7sIDByoc1DCLw
	 HUXCc+zcFPgFGjQz5RyWiHTxqVgbgyW38BEAPNDe3vGxP/PX/5KEQrf41SXycqdgYU8HQ
	 IJ7WZWDuUMB9CNi8hp75WDd0BwqETY6B7Lkal4+KNHy6WLBp4tRueKHu/bxf38z5JlB9B
	 QOEGrFNrqwxGhFkauGoj49H9dhamVs1Yg4oNj6HDOdd7qO+aJHImNpJ5TF5aJslESQjp4
	 2buepjf/ZGPdpaJ7Fex9b32jhLY7Djek5sQF3wBkTFTvdQuT+HBkkU9ckOBQ2VlPtDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxtfW6wo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3CA606A330;
	Sat,  5 Dec 2026 10:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxtfW6wo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18451F0092B;
	Sat,  5 Dec 2026 10:14:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796465646;
	bh=/cR+Bc8au/Mx2/qjNhZDTBvi/UTyPG5qfE7u8Dk5auM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bxtfW6wohr1Z9B1BYv//XwFMXla2Bm/JVObX63lmc68axENq/nnehnFY3iELgt/6I
	 4jlItMvMeRYGzeg1u7oF/5dxZcij8S5B0UyYG5wb8TIoFnaYkWnjCnDlKMXWKzkxZ4
	 3OC24kAP1ZdI0Rt5uKASrvKTUqW8ctwjvgiDwT3RtSmKVV37qfWdhDbQ2rQKcoz5pr
	 WCBoQeYK0SiU/mSjPKEE998jViCh+hKYkrdaXOOR8OjZfCpkBMZHwECf7DXBlk3WVN
	 9HRPY7a3GCxA/wptCB9Lk79ZP8zyu/PK9ECkFFGfkWxhhFa1S3cXB+Np9vGq2H8lK5
	 uWmgnsg3ROhdA==
Date: Sat, 5 Dec 2026 11:13:58 +0100
From: Christian Brauner <brauner@kernel.org>
To: Luca Boccassi <luca.boccassi@gmail.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, 
	andrii@kernel.org, ast@kernel.org, bpf@vger.kernel.org, casey@schaufler-ca.com, 
	daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, 
	jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, martin.lau@linux.dev, 
	memxor@gmail.com, mic@digikod.net, netdev@vger.kernel.org, omosnace@redhat.com, 
	sdf@fomichev.me, selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, 
	Lennart Poettering <lennart@poettering.net>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
Message-ID: <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com>
 <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
 <axNoQfXHYj0K1nOl@google.com>
 <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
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
In-Reply-To: <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>

On Sat, Dec 05, 2026 at 01:42:24AM +0000, Luca Boccassi wrote:
> On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> >
> > On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > >
> > > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > > Hi Kuniyuki,
> > > > >
> > > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > > >
> > > > Hmmm ... ??
> > > >
> > > > I remember Christian and Lennart didn't want the filtering
> > > > capability with BPF and rather preferred just a socket option
> > > > for all or nothing.
> > > >
> > > > What has been changed then ?  Any context ?
> > >
> > > I wasn't part of those talks, but what happened is that AI tools
> > > figured out FUSE exists, and our security issue tracker is keeling
> > > over :-)
> > > So we really need to be able to install sender-side filters to stop
> > > certain types of FDs, like FUSE ones, from being sent in the first
> > > place...
> >
> > What's the preferred API ?
> >
> > e.g. the app wants to preserve fd order, etc.
> 
> Given the typical way these protocols are constructed is that an index
> of each FD to identify it is passed in some custom format in the
> message buffer, which means it's unrealistic the filter could do
> something about it, I think the sensible way would be to preserve the
> order, and if the Nth FD is dropped, every (eventual) FD past it is
> dropped as well, and the FD counter is updated to reflect this? The
> in-band index is typically checked against the received FD count, so
> this should work out of the box.
> 
> E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
> are dropped too, while the 1st one still goes through, and the message
> has a FD count of 1.

That makes the API less useful. I would also like to use it to do
request filtering. Say someone sends me a file with a socket xattr set
or a pidfd xattr set - both of which can be read locklessly - then I
want to reject the file descriptors for requests I don't intend to
handle based on that xattr (and not for security reasons per se). They
can be in the middle of the array. So we should simply set a -EBADF
sentinel for the fds for the files that we dropped. Then the order is
preserved naturally. We should probably also raise a flag so that the
receiver can see that fds were dropped and said flag shouldn't indicate
failure. 
