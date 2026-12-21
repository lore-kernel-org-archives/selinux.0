Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893579;
	b=UEXehNIy8ewAvMixhXndHOo8S+cVJ9Js4L+60l0qVe6rJ7PN4o2Re+O15vIUTbTuiE5z
	 Oezj3JChBvx/QqoKLmOxti4ViPtdAqEM9PjTCFrrulaoIl7XPGsItBCnPPwOlHuXx0wjn
	 pBGR9N6esvyoWmmeVTBcNvolsjKtl9tgh8MPKfG3s2ueDSOwqiMIIfdoPhgFrjETyfOdC
	 +J//u0+oJp4NOVS/nu7TuK96oNK+99U4A16pcT71mfuJG3YkyTf1lX4LNCNHuyZb6qFNg
	 1J5vSxefCkdqFTOohZa0Jfob287XYoJwc4OnE6gfeQkQfRU+6DD3f8eM+oklL9eSKrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893579;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=KO9pd4GOx3cWCR4nd3NVR/mLd0n+nuUahNnueLpxAYw=;
	b=nrMic3/GG3kcpCBLq4yP+So0Jx0lenqWPQzRZ2wCSuvd4qoEfn+aZBnAnc0/w1XzX6G4
	 bc8kGNHjBf4aQ/xD6eMSZnuxltLRlz/DzqivkcADa2xe2ZStM5tIK1s7X4JHkPiMGWV9T
	 iLBWiAh3p+9FmKFk7ozPXDnVEvzkBv5S/eye0tCzRQphV0bFh8moV3TsPoxZCrtzflo73
	 hd7aUPR9hysdbxLy1qBS8R5lk6mXD017c57yUieYFGv+sWvYWgmSaFgOdQzIFID+5UEIe
	 xHrz4B0Wj58XxLEw1oU6UfMOHeZKHCta+b5w1xs/OAvRCBoVGj17I2hZTo8vyUYOY9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=FPBkbofE;
	arc=none smtp.remote-ip=83.166.143.170
Received: from smtp-8faa.mail.infomaniak.ch (smtp-8faa.mail.infomaniak.ch [83.166.143.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7120606A31A
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 22:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7120606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=FPBkbofE
Received: from smtp-4-0001.mail.infomaniak.ch (smtp-4-0001.mail.infomaniak.ch [10.7.10.108])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jtYSR0LyBzf4M;
	Mon, 21 Dec 2026 23:52:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797893574;
	bh=KO9pd4GOx3cWCR4nd3NVR/mLd0n+nuUahNnueLpxAYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=FPBkbofEJ22HT5GAFiMhHTpBhcuJhbZJxlLgLGSVROX2AK6DJ0ix3LWudPd9F53B5
	 OcDFKP52RpmFkTTzcZhJBEFeOCcrv7gPKCORlEs+FQXYLv3ekdd1Y2I/7W5Ed3m0se
	 WMf77H7FjaZ+13BRYoEvbT8jhEJeofrflJ5Wz9Lw=
Received: from unknown by smtp-4-0001.mail.infomaniak.ch (Postfix) with ESMTPA id 4jtYSP19s4zNvv;
	Mon, 21 Dec 2026 23:52:53 +0100 (CET)
Date: Mon, 21 Dec 2026 23:52:52 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, 
	Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, James Morris <jmorris@namei.org>, 
	John Johansen <john.johansen@canonical.com>, Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
Message-ID: <20261221.laivaiW7eid0@digikod.net>
References: <20261117101845.2523770-1-mic@digikod.net>
 <20261117101845.2523770-2-mic@digikod.net>
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
 <axwoL9x/q2WJSkvN@hallyn.com>
 <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
 <20261219.phepheiYa2ih@digikod.net>
 <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
 <20261221.Gie0aere7fiz@digikod.net>
 <CAHC9VhTQ9kW=x0aW21nBO-ARHD28Lq+bQdUk_q7AA=w=aMzzYw@mail.gmail.com>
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
In-Reply-To: <CAHC9VhTQ9kW=x0aW21nBO-ARHD28Lq+bQdUk_q7AA=w=aMzzYw@mail.gmail.com>
X-Infomaniak-Routing: alpha

On Mon, Dec 21, 2026 at 01:07:17PM -0500, Paul Moore wrote:
> On Mon, Dec 21, 2026 at 9:34 AM Mickaël Salaün <mic@digikod.net> wrote:
> > On Sun, Dec 20, 2026 at 12:23:14PM -0500, Paul Moore wrote:
> > > On Sat, Dec 19, 2026 at 5:34 PM Mickaël Salaün <mic@digikod.net> wrote:
> > > > On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > > > > On Fri, Dec 11, 2026 at 11:43 AM Serge E. Hallyn <serge@hallyn.com> wrote:
> > > > > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > > > > On Fri, Dec 11, 2026 at 10:47 AM Paul Moore <paul@paul-moore.com> wrote:
> > > > > > > > On Tue, Nov 17, 2026 at 5:18 AM Mickaël Salaün <mic@digikod.net> wrote:
> > > > > > > > >
> > > > > > > > > AppArmor, Smack and SELinux check the capabilities that guard their own
> > > > > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > > > > > > > > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > > > > > > > > internal check.  They use cap_capable() instead of capable() on purpose:
> > > > > > > > > other stacked LSMs should not have to authorize these capabilities,
> > > > > > > > > which may mean something else for their security model.  This also hides
> > > > > > > > > these capability uses from LSMs that restrict capability use in general:
> > > > > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > > > > > > > > from managing AppArmor policy.
> > > > > > > > >
> > > > > > > > > Add security_capable_lsm() for these checks, and a capable_lsm hook that
> > > > > > > > > it calls after cap_capable().  Only LSMs that implement this new hook
> > > > > > > > > see these checks, so LSMs that only implement the capable hook are still
> > > > > > > > > not asked about another LSM's policy, and the calling LSM's own capable
> > > > > > > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > > > > > > > > the capability guards, so that BPF LSM programs can tell these checks
> > > > > > > > > apart, and so that an LSM calling the helper can recognize its own
> > > > > > > > > checks.  Landlock implements this hook in the next commit.
> > > > > > > > >
> > > > > > > > > The new hook changes nothing for current users of the capable hook, and
> > > > > > > > > only adds a new BPF LSM attach point.  Calling every capable hook except
> > > > > > > > > the caller's would not keep this property: BPF LSM programs attached to
> > > > > > > > > the capable hook would start seeing, and could deny, these checks after
> > > > > > > > > a kernel update, and the other MAC LSMs would be asked about another
> > > > > > > > > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > > > > > > > > the same effect on BPF LSM programs, and would require every MAC LSM to
> > > > > > > > > explicitly ignore the flagged checks.
> > > > > > > > >
> > > > > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > > > > Cc: Günther Noack <gnoack@google.com>
> > > > > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > > > > Signed-off-by: Mickaël Salaün <mic@digikod.net>
> > > > > > > > > ---
> > > > > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > > > > >  include/linux/security.h      |  9 +++++++
> > > > > > > > >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> > > > > > > > >  3 files changed, 58 insertions(+)
> > > > > > > >
> > > > > > > > My apologies, you had a couple of patchsets in flight with similar
> > > > > > > > names and when I was clearing out my review queue I mistakenly thought
> > > > > > > > this was superseeded by the patchset below (based solely on the name).
> > > > > > > > I'll try to get to this today, this weekend, or early next week.
> > > > > > > >
> > > > > > > > https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@digikod.net
> > > > > > >
> > > > > > > I'm quickly skimming the code and descriptions and I thought I would
> > > > > > > put this out for a quick sanity check: this patchset allows any LSM
> > > > > > > that registers a security_capable_lsm() to enforce policy on other
> > > > > > > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
> > > > > >
> > > > > > Yes.
> > > > > >
> > > > > > I was wondering whether there would be objections on those grounds.  But
> > > > > > it's what landmark needs (well, wants).
> > > > >
> > > > > Yeah, to be honest I'm kinda surprised this was even proposed, but I
> > > > > guess it doesn't hurt to toss an idea out to see if there is any
> > > > > interest.  However, in this particular case I'm not convinced the new
> > > > > security_capable_lsm() hook has much value as it is currently
> > > > > implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
> > > > > behavior in SELinux at this moment (patch 5/6).
> > > > >
> > > > > Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
> > > > > is being introduced as a way of enforcing a capability check on a
> > > > > specific LSM.  Unfortunately, the only LSM to register a callback in
> > > > > this patchset is Landlock, and it ignores the LSM parameter, removing
> > > > > the only thing that makes this hook unique, effectively turning this
> > > > > into another security_capable() hook.  This is not a very convincing
> > > > > argument for the new hook.
> > > >
> > > > The reason for the separate hook is to preserve what the existing
> > > > capable hook sees. These call sites deliberately use cap_capable() so
> > > > that existing capable consumers aren't asked to authorize capability
> > > > checks that guard another LSM's policy. Changing the call sites to
> > > > security_capable() would expose these checks to those consumers,
> > > > including existing BPF LSM programs. The separate hook keeps the
> > > > commoncap check and lets interested consumers opt in.
> > > >
> > > > Landlock applies the same restriction in both hooks, but the distinction
> > > > is which consumers are called, not how Landlock decides. Landlock
> > > > doesn't need the LSM ID, and I'd leave it out unless there's a concrete
> > > > use for it.
> > >
> > > There is no practical distinction in this patchset, and the argument
> > > that this new hook is different from the existing security_capable()
> > > hook simply because no other LSMs (currently) provide a callback
> > > implementation is tenuous at best.
> >
> > Does that mean that you're ok to just use the security_capable() hook?
> 
> Please re-read my response from December 13th where I said the following:
> 
> "If Landlock wants to enforce [spello fixed] capability restrictions
> on other LSMs, LSMs that have explicitly avoided this in the past, I
> think Landlock first needs to convince those other LSMs to use
> security_capable()."
> 
> > How would current LSMs handle their own capability checks?
> 
> That is up to the individual LSMs.
> 
> > > > > Even if Landlock incorporated the specified LSM into the capability
> > > > > check, I'm not convinced this is a good idea, or even in keeping with
> > > > > the basic concept of capabilities.  If Landlock wants to enfoce
> > > > > capability restrictions on other LSMs, LSMs that have explicitly
> > > > > avoided this in the past, I think Landlock first needs to convince
> > > > > those other LSMs to use security_capable().
> > > >
> > > > Wherever the kernel checks a task's capability to authorize an
> > > > operation, that check should be subject to LSM mediation. That includes
> > > > checks made by SELinux. A direct call to cap_capable() checks the
> > > > capability without invoking the LSM capability hooks, so other stacked
> > > > LSMs cannot deny that capability use at this call site.
> > > >
> > > > In the SELinux case, Landlock would enforce the task's restriction on
> > > > using CAP_MAC_ADMIN, not decide what a security context means or
> > > > whether SELinux policy allows the operation. SELinux would still make
> > > > its own policy decision. I'd keep SELinux in scope for the design
> > > > discussion: the goal is to mediate the task's use of the capability
> > > > without changing what existing capable consumers see or how SELinux
> > > > makes its own policy decision.
> > >
> > > As I mentioned in my last response, I see no reason to change the
> > > existing SELinux behavior.
> >
> > Do you think SELinux is special wrt capability checks?
> 
> I think every LSM is allowed its own security model.

Agreed. SELinux decides what its policy allows, and Landlock's model is
to let a sandbox restrict the use of any capability, regardless of where
in the kernel it's checked. The question is whether Landlock (or any
other LSM) should also be able to deny a task's use of CAP_MAC_ADMIN
when SELinux makes the check, just as it could when the check comes from
elsewhere in the kernel. That wouldn't let Landlock (or any other LSM)
grant the capability or override a SELinux denial.

If some capability checks bypass the LSM hooks, a stacked LSM cannot
enforce a restriction on every use of a capability.

Is your objection to that additional denial, regardless of which hook
provides it?

> 
> > Why do you think SELinux behavior would be changed with this series?
> 
> I read the patchset.
> 
> -- 
> paul-moore.com
> 
