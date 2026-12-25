Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798215526;
	b=aDWyogzSIn+ke3LOh8hBQhG0ExKm9rEzZSMJBGiWPwvURTlH6gQai9Dg69WN111k6ROm
	 rZWMzPWztw+zpjQSSz0smm9LCTKY0idMePdI3Q6kmJZXXs7vo5cn0fX1QNgxRDBBUj4W0
	 QtNkQ9V52Iw9eH4EMTBAHtfDAlIxqz7z4DtF/b47LjKS2xHewTJ/lVCFrNx8ys5x2uG6c
	 zQN/bcdzdCjh3rfNc/zem+7wQntdchMka26XUBY24sU0nRoqZRZpuvnDO/kkjs2DR055t
	 Y13QM55ktVZAeL8Arw7Kn3+pOuUVQ+xSnC0rPpgh9FXaMtoUSs1x21gZQTD0JaDavKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798215526;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=5+vxpuNJ2h7YqCxpDt8bnl5LVDsyWdCcZdrWjncLnhQ=;
	b=QFWOXin7bQglaAey6EbrN4mRjqDnhgr4XrZDO360kDJ3L1J/UHN5YGUmVAk9l1ebzWTE
	 CsaQZsFqTiLxv+2GaCf/9oymvHn//EPA2MXUKNukCIAFHT2LV2C9ajILX2IQWBU/CjAcW
	 +XdNMFDf7Gglo2xY5J9xw23FJBnLxlp+kDX13+U8aKPFB+z7HvlUPn2c6Lnkz6u6bdb4M
	 /DTMbIUsANKU0FNvBEMVDKjwflVUq4Xm4LJ2qpTQZglTKHAmhdYfkq1E2cex8av/x2Rev
	 eXz4X5oqGwbcXTJ34GHZGtf5kx0yc0QaresSxny7uSeZljGzI4ShPr23bFxmF02rDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=DQXPWdhJ;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154BD606A31F;
	Fri, 25 Dec 2026 16:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=DQXPWdhJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798215516; bh=uydISGP6zoIkKou2U0imxiaCo4uzc5dRIL0b+8Esp9o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=DQXPWdhJRdzm9xvq893QEDBVJiy8SR1q1w/7RaNYlqmmeEL4IFtR+afyEEujNWQ7F
	 jbkCxNcwQs+kqYJYok6fNciBUceOjjhnxfByN7L6jUSSRlTJMDbxMJIghg79h0Vsk6
	 43QzD2zBFVEXvzFdPBNbmeO8Xg6mngcEjuG7htC5Z2+8N3yNgwu98rPWg7tYCpV/uU
	 pXnl5YOQjJqVrJ5nJtOXnDw6A9VMbSjkSuO9TCzfBsxAiP6DWkDpTiOnsHztp0lPtL
	 IR9HKhSYQvs0+//33UDq5IYuQu3gEGAHJmCHtR+4GSrdi4SR2pdE4aic+pirxSgMPb
	 qbtX8BEm8F7xQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id E00B12A5; Fri, 25 Dec 2026 10:18:36 -0600 (CST)
Date: Fri, 25 Dec 2026 10:18:36 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org, apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user
 namespace
Message-ID: <ay6XXFI9VO0u+lJd@hallyn.com>
References: <20261225024254.88465-1-danishkhateeb03@gmail.com>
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
In-Reply-To: <20261225024254.88465-1-danishkhateeb03@gmail.com>

On Fri, Dec 25, 2026 at 08:12:53AM +0530, Danish Khateeb wrote:
> Since commit 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP
> snapshot for mapping uid 0"), creating a user namespace asks the LSMs for
> CAP_SETFCAP, and if they deny it, the namespace can't map uid 0.
> 
> Existing policies never had to allow that.  In Fedora, xdm_t can create
> user namespaces and has cap_userns { sys_admin }, but not setfcap, so
> bubblewrap fails there:
> 
>   bwrap: setting up uid map: Operation not permitted
> 
> "bwrap --dev" maps the user to uid 0 in one namespace, and then maps that
> uid 0 back to the user in a second one.  It has all capabilities in the
> first one, so this used to work.  GTK loads images in such a sandbox, so
> lightdm-gtk-greeter aborts and there is no login screen.  The check isn't
> audited, so nothing is logged either.
> 
> Skip it.  Policies still control the creation of user namespaces with
> user_namespace { create }.
> 
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>

Both look good to me,

Reviewed-by: Serge Hallyn <serge@hallyn.com>

However they definitely need reviews by Paul and JJ to make sure it's
what they want.

(This is going to be more evidence that Paul was right to be skeptical
of the other landlock security_capable_lsm patchset)

> ---
> 
> Notes:
>     Checking cap_raised() first, as suggested in the report's thread, doesn't
>     help because bwrap does have CAP_SETFCAP in the first namespace.
>     
>     Reverting 2397c70f7645 would fix this too, but then a task that Landlock
>     denies CAP_SETFCAP (new in 7.5) could still map uid 0. With this series
>     that is still refused.
>     
>     2397c70f7645 is marked for stable. If it gets backported, it needs this
>     series and 8db7265b44a2, which adds CAP_OPT_USERNS_CREATE.
>     
>     Tested in a VM with Fedora 45 (selinux-policy 45.23-1, enforcing) and
>     a79543c10b20, with KASAN and lockdep:
>     
>                                       before    after
>       lightdm login screen            missing   shown
>       in xdm_t:
>         bwrap --unshare-all           ok        ok
>         bwrap --unshare-all --dev     EPERM     ok
>         unshare -r unshare -r         EPERM     ok
>     
>     The namespaces setfcap_test selftest passes, and the results of Landlock's
>     cap_test are the same before and after. I didn't look into the HDMI audio
>     problem from the report.
>     
>     An LLM was used to help with this patch.
> 
>  security/selinux/hooks.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 54bec0ff7680..31315f7e5e92 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2261,6 +2261,10 @@ static int selinux_capset(struct cred *new, const struct cred *old,
>  static int selinux_capable(const struct cred *cred, struct user_namespace *ns,
>  			   int cap, unsigned int opts)
>  {
> +	/* Policies that allow creating user namespaces may lack setfcap. */
> +	if (opts & CAP_OPT_USERNS_CREATE)
> +		return 0;
> +
>  	return cred_has_capability(cred, cap, opts, ns == &init_user_ns);
>  }
>  
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> -- 
> 2.98.0
