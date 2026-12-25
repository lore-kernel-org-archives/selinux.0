Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215879;
	b=wtbci76YiSfvq+U9dyRKfFjTvZS5+YQ9g32BcarCqZTTE4Fh4phhcbuZld3mV17Zi5zg
	 Jnro3pPNcke7fqX/pZwDHkc8NZkznbgOfGL7k1MLdwg3cQES0DNouUejaQrCk7B/Zyo6j
	 nWiZYuA2gDil1ggYSotQJWlKaMiEEMUCNM9XmQYLfurtVg8N9304tEeCEBazprTxZJAGL
	 t+Gv1e2bNKhoJGD//cGy5BVjOXgyLT9fbgh5XAqioTjFxEh4ZiDxYIoELbhFOTsiqzKvD
	 jouPQ+xgM4OLrdeW5HrjoqjcdRitfvfhIilbvwo2TU07hbTtxXhFrnkecM/SHdtEpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215879;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=1iXjWrTH4d6XAXlWk/Xlu7b7ooN98+JO9gKjRSoCIOA=;
	b=SccXcsPe2tMpYu9ilAHFt7X7pCImUtKEkZMHBGnEqaznKeJcc3Y2DEnUgCR4HTqGgpc9
	 AxQhawGvq7itzL+jaV8g19I9yDhCXnhBw/Hj5xAdFYmDGuksgEV6wix/KJ/VoUUr+Ghhm
	 B7wptdrAT+EZ0AyjLnunOrrL+wuNqoCmiaBOOKpO/U4ClNU3e/Io8kaFqozxbwW4MP78z
	 TMMFbs9nyJLBMgPhoLwwel4Hq8rbm/Knk3vK2GTPBlG7A6xIH56XqGeCJClK5kuyOcAqC
	 3YIP+Rmk3OfaaYk+8oNb66xXj4F+RTXprpx9apz+VJm8iCSjQqZ1f1WLJodz5pDwxWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=PdKMHLp+;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4D7606A33C;
	Fri, 25 Dec 2026 16:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4D7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=PdKMHLp+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798215874; bh=zwd7DbM1B1h1Hb6gTbBC/kldMX1q1nj51mSXVTvasIU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=PdKMHLp+YWH/JxH0A/Qqz68hndBUGy0S5oOSeaFyrF8VAiu7B318Tl5EjyE/Gnz0N
	 OznUSrjwwWyJ5AA2EaIVjwjIYDDGwsTmPsLj61GjlxO5j2f2HoRMO/VCDfHeymhTSH
	 vU3q5mtcgVAFWZ8rLLDIFK0fFLmRL/xobklTmbVqgzSGnXxqMgbbvabIfKvKxmH7G4
	 MGiw8KHvWYvPRkr/wbzstAFIDrPGUA6Ll9RPgdRqH+XgV80/BZjaUEkGcWProue1hl
	 bn9Mxq46jXBbD0XD53lNfHwc0meGKSBwsKXeGcKCdmCzzDt6C60XTeRZiJVF4YkhKO
	 pCPG1uyW8/SPg==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id C377BB4C; Fri, 25 Dec 2026 10:24:34 -0600 (CST)
Date: Fri, 25 Dec 2026 10:24:34 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Message-ID: <ay6YwhOk965ToMQq@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
 <sashiko-outbox-287865@kernel.org>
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
In-Reply-To: <sashiko-outbox-287865@kernel.org>

On Fri, Dec 25, 2026 at 03:12:06AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selinux: selinux_capable() skips init_user_ns setfcap check
>   on userns create
> --
> 
> commit f545f7a5696cf996fb2295486df5f7fdf93edda1
> Author: Danish Khateeb <danishkhateeb03@gmail.com>
> 
> selinux: don't check setfcap when creating a user namespace
> 
> This commit makes selinux_capable() return 0 immediately when
> CAP_OPT_USERNS_CREATE is set, skipping cred_has_capability() during user
> namespace creation.
> 
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > index 54bec0ff76802..31315f7e5e92e 100644
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
> > @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
> >  static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
> >  			   int cap, unsigned int opts)
> >  {
> > +	/* Policies that allow creating user namespaces may lack setfcap. */
> > +	if (opts & CAP_OPT_USERNS_CREATE)
> > +		return 0;
> > +
> >  	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
> >  }
> 
> [Severity: Medium]
> Can skipping cred_has_capability() when ns == &init_user_ns let a confined
> root process bypass an SELinux capability setfcap denial?
> 
> When a root process in init_user_ns holds CAP_SETFCAP but is denied
> SECCLASS_CAPABILITY setfcap, create_user_ns() now sets parent_could_setfcap
> to true.  With user_namespace create and cap_userns sys_admin, it maps uid 0
> into a child user namespace via verify_root_map().

Yikes, that is a good point.  This needs some more thought.

> Inside the child namespace, cap_convert_nscap() checks CAP_SETFCAP against
> SECCLASS_CAP_USERNS and writes a VFS_CAP_REVISION_3 xattr with rootid 0,
> while selinux_inode_setxattr() only checks FILE__SETATTR.
> get_vfs_caps_from_disk() then honors those capabilities in init_user_ns.
> 
> Scoping the early return to ns != &init_user_ns would still allow nested
> user namespaces while keeping SECCLASS_CAPABILITY setfcap enforced in
> init_user_ns.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261225024254.88465-1-danishkhateeb03@gmail.com?part=1
