Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752493;
	b=lWhfFDjTiU/GFuDfBG4tpk38BAFziDj4mGAEN/md18rD4bF/wyeKjPEZXRUuYZ0BUH03
	 OBt3he+vq3sehHrODO7jOLo3FEF3QYyIjQbWYj4o1dnJoXJCNXqf+u2SHLUFRgWEcv/aI
	 W07g/RqqFkpz6NhR3bd1Adrrcx2yTdrTzd9ACqH2lmF7eEI41CiAhKi83DMCPHFa96xT3
	 s7lnOXAWLMPWM6SmQQyxyJPNRggQzDc6/Ulq6PSJXGnyO9gj+JMvI38pEVOjuWLMgLwxr
	 yXvr9XBzuErDPyANCJU5RcrRa86jk+icb5sfJlKEW0IlL92pb8NR+7IbQcqNyIdea8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752493;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZE1ivmUAoE7RL6l1zxEDljO0/5W0m4hAUcFY1eUlNiw=;
	b=jYLtdy9roacvrGE6EkTDL8XvpTOzxfLk+tXI6sbnz6xO+ABemk2FwQh272Vbaw/wG5ex
	 t9QFL4gSfdJmqiR90XPZ0/DlBcWnFDOwz9fvMHX/BwzzD3YVCdCs0T+ZnEGWj9sxKLrXo
	 5P3I0UhMm08dAt+3jMDsIlLhhGFdnkorajvJ3b5St+4neio3c+ms5UGA1sUOkql+hvcLs
	 zaufQlfCgOpnrd7YVCJf3zuYWeftoXjqTPgVjPaMJMjjQiUtNXJUWtUQ8VKRMb3+CUTc7
	 9il6zoLiFqenmWXa3jotTwPEQsphMXFTP7TpjkYFVBnW/4ymX/eK+8UwI5Acdjde0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=tnvLsB4K;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2770D606A684;
	Thu, 31 Dec 2026 21:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2770D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=tnvLsB4K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798752483; bh=/JC9VVVHd+G9S7lvaatvrT7SMQ4PCqFYV6u1FFS0aHw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=tnvLsB4KtB+VuUtwgUgnW0k2n7CHC190PH50C2QQftq39HEMSa8ioo8K1qdii/WGs
	 NZkKEZpdtm8k5lG3c98CqaaeCLdN+d2tO6syD0Fg8RVoeZAQiZhnPq6Fo4MS2KMkjw
	 5oX1+qIBHojokCaP2/9m8ZrJ4ekcm4xYJRu6IpXrrWAOt0oAvtxba8ji5DZlVa51mr
	 UlFeYONL+38ZhIdgACSjjv3cbYbkS8xMbeS9v2v4mn67i0QtOwnzgC6pTGmWo4tI8j
	 rcSIzK+oyF0n4Mr5iO7AyTbuKjEBVhuHtDoiBUIvb08DoS3vqxrrILJ0s6/zUsfI4a
	 mmmhBUAjj6i0w==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id D166CF03; Thu, 31 Dec 2026 15:28:03 -0600 (CST)
Date: Thu, 31 Dec 2026 15:28:03 -0600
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
Message-ID: <azbI4ydIgHV3WwhX@hallyn.com>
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

I'm curious, what is the goal of this mapping?  Is there a reason why it
can't use a different uid than 0 for the nested mapping out uid?  Because
using host-uid-0 means it can of course write to any host-0 owned files,
among other things, and giving it setfcap means it can add file capabilities
to executables as well.  So it seems less than ideal, and I'm wondering
whether there is some other API we could provide, long term, to avoid this.

> Skip it.  Policies still control the creation of user namespaces with
> user_namespace { create }.
> 
> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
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
