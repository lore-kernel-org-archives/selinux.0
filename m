Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856661;
	b=e5+3xQF3sxfPUwxt38ycKMEVj5dAcNSOCWL62Dt7Engk+vMXYXFHa9ADnkMxpVmvwYpl
	 2/N5phrwfgbc4Mm1T1Au8UqdlA7nolQELX47KzQdSe0C6WjUgKom+6H8hDFzUDd+hxkZa
	 nyf1c+kl4++kPc7HCQFlNa6SFyMFda6yqJosM590GwwjGuPmkJEWKH+/rd8EWMyvfn3ob
	 R28a0NNVbF+7ZbisqlcTJ6hppo47seLDDsswp4TOPVJZ1YSCwLaQJrGZQDx2RiBf2EZjQ
	 sa6HQNUZj5iexgzOyw+a6/KrzDEAh4rAQNyzfJfF+zgURFObSGbfWoWhMAXdxKsVdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856661;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=YB6cLeQZbSYQB1W9SZIRYj/BMkL3HzlU3x8nX3rHeb0=;
	b=IiWC7Ocs+ybS79asSMphCL7KtYO2tI7KeIsSTD+y1MKy9TVa0W2nzs3Y7lhrMoObRBBQ
	 A66DKRF4Y0SxGMA/zyEG8FK1NuA14yMK7Xr68uwUalS40IRatYwJIJgFgZkI3MwKJgEi4
	 dZT7lhmDwaMcV7w/Y4ZjPQbZQ0dHWDdb/V2JkU4oSmBKyRXMUBH0tG/tzfag6Ukkcmf/Z
	 UGO+z3OVOEVadGF7lzivaqJ34P93QOHAy4BAgdMHAWrX8vuRwSD1fvfRqGYXqxMkSkxCR
	 NeCFZsXE0iv98U/9DGR8rq/nOf7arWvQXkgarDoYB8WSRicrGKuk8NUUiCMBygO3vew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=ZDuK4tYU;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3583E606A31F;
	Sat,  2 Jan 2027 02:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3583E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=ZDuK4tYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798856650; bh=5pfdZSqyuhQOUm5TpYOw51DtFrz4dJqsvyx1/b8/S08=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ZDuK4tYUeqDUm51SEOEp5eGoMUSD9g9nJQuGC9yjRbDpOxTCnBuv/MLrA+ejb44gY
	 JiViH6zstRGdmuD2AiB2vz3MNwf0BN0FjKfEGE4Df2axCUEdPS1Cid7fu+qDmo3fKG
	 jSS8041hJU5xbcd9wJeIGrDnXDZtFUI1D4g3Ctmn6cvtQ5rdxegQCgCOHuI6XD0zQd
	 GnSvE3BNqveFN0b55a1l7zh+R3ZEgmeQ1TFr5KQOui//DBd/h2wAW9QoIOeGPzZsJz
	 oxBunZFwt23BTU47fygb3AxPIGuijh6StQ6u9C7FD62k2r5f10hSFbF9C7aET0PIF5
	 oj257wMS8nFEQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id A456510B0; Fri,  1 Jan 2027 20:24:10 -0600 (CST)
Date: Fri, 1 Jan 2027 20:24:10 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: John Johansen <john.johansen@canonical.com>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP
 snapshot for mapping uid 0"
Message-ID: <azhfyq3Xn6RrHeP2@hallyn.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-3-danishkhateeb03@gmail.com>
 <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
 <azbz2NP8DM9r5wCs@gallifrey>
 <cec5251c-e72b-4df7-9578-c2aa8470c403@canonical.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cec5251c-e72b-4df7-9578-c2aa8470c403@canonical.com>

On Fri, Jan 01, 2027 at 04:39:59AM -0800, John Johansen wrote:
> On 12/31/26 16:31, Dr. David Alan Gilbert wrote:
> > * John Johansen (john.johansen@canonical.com) wrote:
> > > On 12/31/26 11:00, Danish Khateeb wrote:
> > > > This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.
> > > > 
> > > > That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
> > > > created, and if they deny it, the namespace can't map uid 0. Existing
> > > > policies never had to allow that. In Fedora, xdm_t can create user
> > > > namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
> > > > two of them, fails there:
> > > > 
> > > >     bwrap: setting up uid map: Operation not permitted
> > > > 
> > > > GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
> > > > there is no login screen.
> > > > 
> > > > This reopens the gap that the commit closed. As in v7.4, a task can map
> > > > uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
> > > > Fixing that needs a way that doesn't break existing policies.
> > > > 
> > > 
> > > 1. There are valid reasons to deny it. Mapping uid 0 is a security sensitive
> > >     operation, and it should be controlled.
> > > 2. LSMs don't have to deny it. It is determined by the policy.
> > > 
> > > So why shouldn't this be done at the LSM policy level, which is possible,
> > > instead of taking away the ability for the LSM to mediate the usage.
> > > 
> > > The argument for the revert could be applied to almost every LSM hook.
> > 
> > I think the argument for the revert is it's broken existing userspace
> > and it takes some thinking to figure out a clean fix.
> > 
> I get that. The point I was making is security systems/policy do that
> all the time. Some times the correct solution is to fix policy, some
> times its fixing the kernel.
> 
> In this case I do think fixing the kernel is likely the better solution,
> as the new CAP_SETFCAP check, conflates (at least from the LSMs pov) a
> previously existing check with this new use case. So we already have
> existing policy that doesn't want to allow CAP_SETFCAP and that is being
> applied to this use case.
> 
> But I would like to hear from Serge on this. The specific patch being
> reverted is a fix to db2e718a47984b9d71ed890eb2ea36ecf150de18. being a fix
> I don't think a simple revert to just 2397c70f76451e3d6b8f85458229b8f93b1f5cb7
> is necessarily the correct solution here.

Well it's funny, because my reason for thinking that 2397c70f76 wasn't
all that important was that noone was really doing that (mapping
hostuid0 into a child userns), but as it turns out, it's being done
precisely as a sandbox :)

Ideally, bubblewrap (bwrap --dev) and its users (including glycin, the
gtk sandboxed image loader which I gather is breaking in lightdm), could
ideally be updated so as not to map uid 0.

If they really do need to map uid 0, then the "correct" fix is to add
cap_setfcap to xdm_t: The point is that mapping uid 0 into the child
namespace allows bypassing cap_setfcap, so if it wants to do that, then
it is effectively getting the ability to get cap_setfcap.

> > > Now if the argument is lets not conflate CAP_SETFCAP, and add a new LSM
> > > hook for this instead. That is something I can agree with.
> > 
> > I don't know the LSM detail; but generally if you're adding a new check
> > you can't break existing (sane) userspace. This is of course a pain,
> 
> but it doesn't break systems that don't have an LSM enabled. That is the
> case that can't break. An LSM should enforce its policy, and that can
> cause failures.
> 
> Its easy to have an LSM fail new checks, and from a security pov failing
> closed is the correct thing todo. We tend not to do that as it is painful
> and breaks people (and annoys devs).
> 
> Breaking existing (sane) userspace is something LSMs do all the time. It
> is just the nature of having a tighter security policy than the system an
> application was developed on. As for what is "sane" that will often depend
> on the use case.
> 
> > especially with multiple LSMs which interact in random ways.
> > 
> > Dave
> > 
> > > 
> > > > Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> > > > Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> > > > Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> > > > Suggested-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > > > ---
> > > > 
> > > > Notes:
> > > >       Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
> > > >                                             before    after
> > > >         Fedora 45, SELinux enforcing:
> > > >           lightdm login screen              missing   shown
> > > >           in xdm_t, as user lightdm:
> > > >             bwrap --unshare-all --dev       EPERM     ok
> > > >             unshare -r unshare -r           EPERM     ok
> > > >           in xdm_t, as root:
> > > >             unshare -r                      EPERM     ok
> > > >         AppArmor, profile without setfcap:
> > > >           bwrap --unshare-all --dev         EPERM     ok
> > > >           unshare -r unshare -r             EPERM     ok
> > > >         Landlock without CAP_SETFCAP:
> > > >           mapping uid 0                     EPERM     ok
> > > >       The root and Landlock lines are the gap that this reopens. The namespaces
> > > >       setfcap_test selftest passes, and the results of Landlock's cap_test are
> > > >       the same before and after.
> > > >       An LLM was used to help with this patch.
> > > > 
> > > >    include/linux/user_namespace.h | 5 ++---
> > > >    kernel/user_namespace.c        | 8 +-------
> > > >    2 files changed, 3 insertions(+), 10 deletions(-)
> > > > 
> > > > diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
> > > > index 370961fde45f..91232053775d 100644
> > > > --- a/include/linux/user_namespace.h
> > > > +++ b/include/linux/user_namespace.h
> > > > @@ -86,9 +86,8 @@ struct user_namespace {
> > > >    	kgid_t			group;
> > > >    	struct ns_common	ns;
> > > >    	unsigned long		flags;
> > > > -	/* parent_could_setfcap: true if the creator of this ns could use
> > > > -	 * CAP_SETFCAP in the parent ns at the child ns creation time.
> > > > -	 */
> > > > +	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
> > > > +	 * in its effective capability set at the child ns creation time. */
> > > >    	bool			parent_could_setfcap;
> > > >    #ifdef CONFIG_KEYS
> > > > diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> > > > index 46e0ea2bcad0..7491dc4c05b2 100644
> > > > --- a/kernel/user_namespace.c
> > > > +++ b/kernel/user_namespace.c
> > > > @@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
> > > >    	if (!ns)
> > > >    		goto fail_dec;
> > > > -	/*
> > > > -	 * verify_root_map() relies on this once the creator only has
> > > > -	 * capabilities in the new namespace.  Let LSMs deny it, but do not
> > > > -	 * audit: the creator may never map uid 0.
> > > > -	 */
> > > > -	ns->parent_could_setfcap =
> > > > -		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > > > +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
> > > >    	ret = ns_common_init(ns);
> > > >    	if (ret)
> > > 
