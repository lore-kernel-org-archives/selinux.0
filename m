Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.235.229.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763493;
	b=XLxvAb/sW121zZcRSkqiq9M1/pTHwRs84NCD6ShVM6Q7HpuYGo2nkSG2krUwrqD/th0C
	 9JZl/kAS9Mpq1CzA3mJBkucQOjUyYTUu9sfT1JmRU31n2OCYGPQr0PohQsAuj+DkgdmKh
	 uF5GyEkUt5pcKVpsg/s7Cz+lIhZZ5QnCQKQ5ua1XclPRoYikERNC5A2m3KfnDedPbqjkJ
	 3j+RmvDVskPbof/wLLYfGZpen73erLDtYe8MMEo9OPzfMTi0sDC9ReRFujDT4oHX7rCO2
	 KFHDR8KCAmQCVpPXoUNhb4aWCmYUw+703FmP1sbsV7XrluS/iIQys7pI4kULdBJl99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763493;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Chocolate:X-Operating-System:X-Uptime:User-Agent;
	bh=Hck9RnsPaW3FobllPWhZ7x0L1mbbgwU0rgHKql3juSk=;
	b=4nY6NLgihz7pIrzh2f1tqbRQKzClcbiLiJa5UXGPLeskMReouYQ2lwpCqwWv5XoKkG+7
	 kDuk8UgDTK3owAu+J1jA5wG/pvK1lSTDRXgdlILy5CUy8Y/K5/SvAElFaFAtaS90Cl0Hp
	 BGg8KvgCdYN2UAyc3YjkLE8rSqh0FmC6unMep2RKMAJKMdW1GV7e/NIGxq8mn5n1LJZhr
	 0Vy81HbBzJPG6470eTC3Bvnmeb87DJq8X9SxHlcrVQLQgBmRyTe48WI15QtJ8WejPAmHO
	 0LJDuD/GRWQfwmMM7IomWdlarw8UvqE4qTprRB6a9678DPO257GbwZWPG62ChRdi4FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=treblig.org;
	spf=pass smtp.mailfrom=treblig.org;
	dkim=pass header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=WD2M5bmr;
	arc=none smtp.remote-ip=46.235.229.95
Received: from mx.treblig.org (mx.treblig.org [46.235.229.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F25606A31F;
	Fri,  1 Jan 2027 00:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F25606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=treblig.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=treblig.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=WD2M5bmr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
	; s=bytemarkmx; h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
	:Subject; bh=Hck9RnsPaW3FobllPWhZ7x0L1mbbgwU0rgHKql3juSk=; b=WD2M5bmrgJLzzkQ1
	RalAKq8YkwcOMQRfWLKeQZx7ZtC8p4qPUZuXWLrD1eACGlABrh1ngzpO2qlAX1R3MBNcnavQAdwDE
	2OlLDHw2VwQAcbVXcuSqNoO502+gjz4Aa2a4Ac44MVf/tjKUZmCjSJ41ew5sDLHmkirAPVDVnZ0Ut
	J6l0hRXuCiHTaLsKrAv3J2K1AYKqGLb2Gw0sD5GkoGhA7wRWplEJ1rr8xdntL6OmK4ZsoIWRG7FpN
	z0jwi7jchX0Xln+KM8Tio+ECCfYwpgItZ8sB4Zit7dNj2oI2FajulSR+rNFMP5egmKHods15CnKQP
	rytDpq/GQ7hK2Nb9EA==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
	(envelope-from <dg@treblig.org>)
	id 1xjQYC-00000000J7q-3KiY;
	Fri, 01 Jan 2027 00:31:20 +0000
Date: Fri, 1 Jan 2027 00:31:20 +0000
From: "Dr. David Alan Gilbert" <linux@treblig.org>
To: John Johansen <john.johansen@canonical.com>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>, Serge Hallyn <serge@hallyn.com>,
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
Message-ID: <azbz2NP8DM9r5wCs@gallifrey>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-3-danishkhateeb03@gmail.com>
 <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.123+deb13-amd64 (x86_64)
X-Uptime: 00:29:13 up 1 day,  6:05,  3 users,  load average: 0.02, 0.01, 0.00
User-Agent: Mutt/2.2.13 (2024-03-09)

* John Johansen (john.johansen@canonical.com) wrote:
> On 12/31/26 11:00, Danish Khateeb wrote:
> > This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.
> > 
> > That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
> > created, and if they deny it, the namespace can't map uid 0. Existing
> > policies never had to allow that. In Fedora, xdm_t can create user
> > namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
> > two of them, fails there:
> > 
> >    bwrap: setting up uid map: Operation not permitted
> > 
> > GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
> > there is no login screen.
> > 
> > This reopens the gap that the commit closed. As in v7.4, a task can map
> > uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
> > Fixing that needs a way that doesn't break existing policies.
> > 
> 
> 1. There are valid reasons to deny it. Mapping uid 0 is a security sensitive
>    operation, and it should be controlled.
> 2. LSMs don't have to deny it. It is determined by the policy.
> 
> So why shouldn't this be done at the LSM policy level, which is possible,
> instead of taking away the ability for the LSM to mediate the usage.
> 
> The argument for the revert could be applied to almost every LSM hook.

I think the argument for the revert is it's broken existing userspace
and it takes some thinking to figure out a clean fix.

> Now if the argument is lets not conflate CAP_SETFCAP, and add a new LSM
> hook for this instead. That is something I can agree with.

I don't know the LSM detail; but generally if you're adding a new check
you can't break existing (sane) userspace. This is of course a pain,
especially with multiple LSMs which interact in random ways.

Dave

> 
> > Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> > Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> > Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> > Suggested-by: Paul Moore <paul@paul-moore.com>
> > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > ---
> > 
> > Notes:
> >      Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
> >                                            before    after
> >        Fedora 45, SELinux enforcing:
> >          lightdm login screen              missing   shown
> >          in xdm_t, as user lightdm:
> >            bwrap --unshare-all --dev       EPERM     ok
> >            unshare -r unshare -r           EPERM     ok
> >          in xdm_t, as root:
> >            unshare -r                      EPERM     ok
> >        AppArmor, profile without setfcap:
> >          bwrap --unshare-all --dev         EPERM     ok
> >          unshare -r unshare -r             EPERM     ok
> >        Landlock without CAP_SETFCAP:
> >          mapping uid 0                     EPERM     ok
> >      The root and Landlock lines are the gap that this reopens. The namespaces
> >      setfcap_test selftest passes, and the results of Landlock's cap_test are
> >      the same before and after.
> >      An LLM was used to help with this patch.
> > 
> >   include/linux/user_namespace.h | 5 ++---
> >   kernel/user_namespace.c        | 8 +-------
> >   2 files changed, 3 insertions(+), 10 deletions(-)
> > 
> > diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
> > index 370961fde45f..91232053775d 100644
> > --- a/include/linux/user_namespace.h
> > +++ b/include/linux/user_namespace.h
> > @@ -86,9 +86,8 @@ struct user_namespace {
> >   	kgid_t			group;
> >   	struct ns_common	ns;
> >   	unsigned long		flags;
> > -	/* parent_could_setfcap: true if the creator of this ns could use
> > -	 * CAP_SETFCAP in the parent ns at the child ns creation time.
> > -	 */
> > +	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
> > +	 * in its effective capability set at the child ns creation time. */
> >   	bool			parent_could_setfcap;
> >   #ifdef CONFIG_KEYS
> > diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> > index 46e0ea2bcad0..7491dc4c05b2 100644
> > --- a/kernel/user_namespace.c
> > +++ b/kernel/user_namespace.c
> > @@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
> >   	if (!ns)
> >   		goto fail_dec;
> > -	/*
> > -	 * verify_root_map() relies on this once the creator only has
> > -	 * capabilities in the new namespace.  Let LSMs deny it, but do not
> > -	 * audit: the creator may never map uid 0.
> > -	 */
> > -	ns->parent_could_setfcap =
> > -		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
> >   	ret = ns_common_init(ns);
> >   	if (ret)
> 
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/
