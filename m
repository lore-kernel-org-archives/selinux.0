Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217674;
	b=nNF8xXTybrKkHBL3Ny39a59a8xaWN6GRWw6a3ywvxUkK25tfU0r6lYQM3OUxQP/c3D/g
	 ieS0dWzthsRjiIjr0TN4jEPjzjBBNN7GyR5pnYX9UhZVTtF9uc03vvU3brjxWXsmyvETK
	 4zmxSV38ZnuW0dRY25H92CBwqhbCSCrx9/Jb49fK2Q8WYP4EF6b4EEt9QdD1JWjwjX4y+
	 cZpUbnleLKgDyYeleZEJsG278iFGmUs5ueHbv38iGrdHrrpCl0dfyZqKb8BrKtUsIroum
	 VIZGzjDL4LQJr0l+tSHSs48xzICAi7nfqBY73M9g29EWe8vynyoZAqTiqAeuTnpeq2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217674;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=nM6ogyMRIndz4P8N4E/pndFmROH2rlzasrFhGZQ9pjo=;
	b=PM9RdcvcyEHnCvUf2vlRp0PQ1RZjMgY64QZ+Ytko3eh987gATGfDRBLWkhmILqvjwAsL
	 O5/GR4mLgikdrhNFfS50aU3CbdjaTw7ngMKkelK1dKXhQhzF4iOBPYdGojgTXcpqM4ezw
	 ssOLfeQhMKi21X41TRnRgndsNTFuB/gaZzAbpUc72e+SpIYb9hp9rv/aSnN1Bed8LZJ1Z
	 7I475MQEO67dpGlwB4eSmekKaTAtFU2p0dvLsULPbJIIVepjeOzmyYWHQCW6f+TnYzI19
	 B23m1eKBMzbxnr/DX/ymyQTRhUEUnuvHVvX+a53Q0m+hO5/sS6t0wbvOQSLW2LKEYiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=uHhyLNqY;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33F7606A31F;
	Fri, 25 Dec 2026 16:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=uHhyLNqY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798217671; bh=XhCdLGNNreFFJYCe4H76ODPWMaFIRDMBa73YbxdmNKI=;
	h=Date:From:To:Cc:Subject:From;
	b=uHhyLNqYGWvHwFB57TOe/8OwTatS8gUZI2kYNK3IZCkDUw0cA8h+kkySjJqncZtjH
	 8WGbCXQuCr/Kx/y9Mw/zr+SpRMcG/sGgJ453Ge1HVN6ruTZbOgbI247mx/3iEm0PX3
	 3RysJjrACF/TSl/xxMVKhHj1wiNW59GW8TcjBhzMa4w57d7Y9MNfF0RK6BgGZP33GL
	 ln+ot6o2sXJCCKiys+P29uXlppnVdgnKRt8jUkM2ogvSfKSAcKqhB86CzNrEHUbrxX
	 jba28rNUYAVngzIcnZZSfmUyCvw0x9T8OGtsrl/UweZqxy14fYF1XuEBx9qpVbmB3z
	 jKUmQ10Vi31lA==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id D521D2A5; Fri, 25 Dec 2026 10:54:31 -0600 (CST)
Date: Fri, 25 Dec 2026 10:54:31 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>
Cc: Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Serge Hallyn <serge@hallyn.com>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org, apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [serge@hallyn.com: Re: [PATCH 1/2] selinux: don't check setfcap when
 creating a user namespace]
Message-ID: <ay6fx9dg6zbMnvzT@hallyn.com>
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

Apologies, I hadn't noticed that sashiko trimmed a lot of the
to/cc, so forwarding back to the original list of recipients.

(oops, also adding an in-line edit, dropping the word 'not' where
it was not intended, and clarifying my third sentence.)

----- Forwarded message from "Serge E. Hallyn" <serge@hallyn.com> -----

Date: Fri, 25 Dec 2026 10:50:49 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Message-ID: <ay6e6en3k3U+mcgq@hallyn.com>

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

Yeah see this is weird.  The CAP_OPT_USERNS_CREATE is in the wrong place,
isn't it?  It is not actually gating the namespace creation.  It's only being used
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

----- End forwarded message -----
