Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217453;
	b=AZPbt1b5RuocYSjHWtm8GfYyc3hRt2CBF29jDvVJbOeBcRZfFEZHq8kEfd4HaEGC+Y3o
	 X0T3pr3g3zp51Nk6vd2hAID+5nPdq+X7YdXyXYgWv5/1upMKCoc0dkXG3wDNCPBUzGjnG
	 lp4PIgzMMtkUcq0s6lDHin4Yx/3GOpeT8A+tPUkRNnOrOUwqK0oLt6AqoyC1WkbavLlh4
	 0nlji7C3Wh3r1HM1ocfjkUC4yUC6O/plW3x4Q4OqCHjb+YmbKn7fVrIHMml5N/aG7kldg
	 gqWvwLe4f1DAyL4HtDhKyAFouVUJ1OEIZUrr2pRbCTC15dKj0tJWhFplzlVX/crNnkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217453;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=6so2X/dDl9xrkTw2RdSBS7SSVCG84fEzKQ4HgVc1t+A=;
	b=4bV74F3z2p8XOtaf1OpjGThYv8YHAJ7noiTw9kJJe+yknLD2ECRsi4y9Jj1l5syHVipc
	 05atDLfkDySVn8rMR5hsg/XapV3hxlFcZKPZzmQeB/heu6L3MzmbflkvwWM79YMnxTRYZ
	 fIN7UlXCFVT40/Z9PA57wL0U83l2ryiMQo2FbrxTI+wqa56rlhk8pj0lPNinZvkyHbY8S
	 7I2auZp9QSRbMubP9vrbUCa06nEHQm5/px1CtyQp2x+vpEHBeb5S8/AhgBA/1UCz/Xddo
	 YwVK7dWlOci3xq/nZnusi9reSwNMgaOFHGD6JMh1N7+351KZ2bBj5E8jvz/2vsIADvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=kkdkE6dg;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AF9606A31A;
	Fri, 25 Dec 2026 16:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78AF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=kkdkE6dg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798217449; bh=9fqkU52Cc7Y4hPG73tq8HVc4q5gVXc0VLnEypLzd2l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kkdkE6dg1wwW6cgDnC62ciO9+LBPDyrQAuonllfZ5LdLIBZLClRZK1/HESowUgVh1
	 4nMBybIp+oow6ZxZZclt7cDwmH3v660hn+/RAtElF2MkBGsKJUIcduWHoOT7DvYNrC
	 vFDlhus1/OkU9oqsPHg+mZmobLZWx7KY9chdEVrjaAhVmwQ5Y3Q0glBEKt/8wCUN1O
	 NHSUkJg6d1s6HF5TKice56b1lOR/JbEfLsme/lqcUIbFiFLjSESy2rs40HcghuCygj
	 MMF2DDA8bMqIorX62C+T/OPi/29+Xtm79u3NMziwCW5zUtbeh6iG9eqhs2FMrYFXy+
	 Megqlp1KItqOQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 1CF502A5; Fri, 25 Dec 2026 10:50:49 -0600 (CST)
Date: Fri, 25 Dec 2026 10:50:49 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Message-ID: <ay6e6en3k3U+mcgq@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
 <sashiko-outbox-287865@kernel.org>
 <ay6YwhOk965ToMQq@hallyn.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <ay6YwhOk965ToMQq@hallyn.com>

On Fri, Dec 25, 2026 at 10:24:34AM -0600, Serge E. Hallyn wrote:
> On Fri, Dec 25, 2026 at 03:12:06AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] selinux: selinux_capable() skips init_user_ns setfcap check
> >   on userns create
> > --
> > 
> > commit f545f7a5696cf996fb2295486df5f7fdf93edda1
> > Author: Danish Khateeb <danishkhateeb03@gmail.com>
> > 
> > selinux: don't check setfcap when creating a user namespace
> > 
> > This commit makes selinux_capable() return 0 immediately when
> > CAP_OPT_USERNS_CREATE is set, skipping cred_has_capability() during user
> > namespace creation.
> > 
> > > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > > index 54bec0ff76802..31315f7e5e92e 100644
> > > --- a/security/selinux/hooks.c
> > > +++ b/security/selinux/hooks.c
> > > @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
> > >  static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
> > >  			   int cap, unsigned int opts)
> > >  {
> > > +	/* Policies that allow creating user namespaces may lack setfcap. */
> > > +	if (opts & CAP_OPT_USERNS_CREATE)
> > > +		return 0;
> > > +
> > >  	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
> > >  }
> > 
> > [Severity: Medium]
> > Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> > root process bypass an SELinux capability setfcap denial?
> > 
> > When a root process in init_user_ns holds CAP_SETFCAP but is denied
> > SECCLASS_CAPABILITY setfcap, create_user_ns() now sets parent_could_setfcap
> > to true.  With user_namespace create and cap_userns sys_admin, it maps uid 0
> > into a child user namespace via verify_root_map().
> 
> Yikes, that is a good point.  This needs some more thought.

Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is not in the wrong place,
isn't it?  It actually gating the namespace creation.  It's only being used
to check parent_could_setfcap.  That check should NOT have CAP_OPT_USERNS_CREATE.
The security_create_user_ns() check above that, if it were a capability check,
would be the one that should use it.

> > Inside the child namespace, cap_convert_nscap() checks CAP_SETFCAP against
> > SECCLASS_CAP_USERNS and writes a VFS_CAP_REVISION_3 xattr with rootid 0,
> > while selinux_inode_setxattr() only checks FILE__SETATTR.
> > get_vfs_caps_from_disk() then honors those capabilities in init_user_ns.
> > 
> > Scoping the early return to ns != &init_user_ns would still allow nested
> > user namespaces while keeping SECCLASS_CAPABILITY setfcap enforced in
> > init_user_ns.
> > 
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261225024254.88465-1-danishkhateeb03@gmail.com?part=1
