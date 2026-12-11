Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995967;
	b=oZornq9YJIWGxWHwtuXcaPZB16ffkFC+A8JdBmjka5Gv2136QgKfbVe6QAKjp/dLfXCd
	 l6BQ49TaF7ZkXySiXjmIrlGY88Jbg0fCO5+CDmYcRVtB+gpdHA1dBc/I9g6JxJhkM6DRa
	 KCYccxYuhTmPFxHDZzhjf9RWNCsxhvl3r62Q+r/U/SGWzRtr/y6LH518Eu0hlGXH6G6qb
	 g01I/kC7+b/Sl3im8Ymo+WoYW9SMoOVBeUxOlhPzMNsynaD2hZBEfZDDHRvopU14jcVf3
	 ZDKSU0VVfc4JHuAnoB3QO7WdvwqOnV6coaPbFbbHRNCNm+Uo3R3hXF+D7kf+cx3cbGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995967;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xK4U2QOhAXw42HMxTVFtmVpfj+c3IukCqXjFsbj5AnI=;
	b=xCd0jHPd1zR58RVX0F8H9qXoqazCjhp9xko0h9zZeU8m+40KG86ZKRfkif7wbyxFVbWn
	 bSAWS44ODB/sOqzNZ7vlwL2L2fjo5MTMwjmTHNC1fXSXk4u9rkNhPh1LRrYnnphnFvBR/
	 OjbHmb01UeHcPT+adlFg7tymWqlmLhc83m/2IZ9x/KXYra7TfgP+yrrzjs+ig+gl3jNTS
	 vX+dcwbq3nFGfAhUwqhXGmhF+O4bdUEeGYUmueNef/LX6nM3CNPkCTXxMlz+uohide3Ys
	 vE05byc+JC5u3e+V7cw5jfzW4Iq0HiPsHtfdtOK5fvbYYVbR9BITHbQZd65ILHs7u2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSt56VMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DFA606A31D;
	Fri, 11 Dec 2026 13:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSt56VMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4A71F0092B;
	Fri, 11 Dec 2026 13:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796995966;
	bh=xK4U2QOhAXw42HMxTVFtmVpfj+c3IukCqXjFsbj5AnI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VSt56VMz3A5Sq+NWujXKeQc4ou51BBDnZzgC4Dz0mkwMjsjqK49c0uFWHjGokmeIN
	 2v2BhhnSau4VKDQTBG0AxEOT0nNpoACBJJ4prvKmD/oToFdNnuewrT8ObMQ7/Y8GR0
	 V7HsS/XOXqMtEWWa0tWJ/E6bKjJZiQgHMkFTyl8h9+dMbWAEL7grwOtSHtiWA+094u
	 Fmw+gbXSeM2eAhHM/FoaRJBJGUkRzW3EY3remqMPB12o/uPfCG4MT4zkfI91cgUukb
	 2HmqiGFiun9C/fbJoCBZiuAxAgvDvdkNRcq5BXeiKxmIXQgqIVDmtodZHwpQhYBMs0
	 LGXfpNjKW5zPw==
Date: Fri, 11 Dec 2026 07:32:41 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: Casey Schaufler <casey@schaufler-ca.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	James Morris <jmorris@namei.org>,
	John Johansen <john.johansen@canonical.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Serge Hallyn <serge@hallyn.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>,
	apparmor@lists.ubuntu.com, bpf@vger.kernel.org,
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
Message-ID: <axv7eWPSk_vGAD6_@shallyn-amd>
References: <20261117101845.2523770-1-mic@digikod.net>
 <20261117101845.2523770-2-mic@digikod.net>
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
In-Reply-To: <20261117101845.2523770-2-mic@digikod.net>

On Tue, Nov 17, 2026 at 11:18:38AM +0100, Mickaël Salaün wrote:
> AppArmor, Smack and SELinux check the capabilities that guard their own
> policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> Smack's ptrace rule) with cap_capable(), usually followed by their own
> internal check.  They use cap_capable() instead of capable() on purpose:
> other stacked LSMs should not have to authorize these capabilities,
> which may mean something else for their security model.  This also hides
> these capability uses from LSMs that restrict capability use in general:
> a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> from managing AppArmor policy.
> 
> Add security_capable_lsm() for these checks, and a capable_lsm hook that
> it calls after cap_capable().  Only LSMs that implement this new hook
> see these checks, so LSMs that only implement the capable hook are still
> not asked about another LSM's policy, and the calling LSM's own capable
> hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> the capability guards, so that BPF LSM programs can tell these checks
> apart, and so that an LSM calling the helper can recognize its own
> checks.  Landlock implements this hook in the next commit.
> 
> The new hook changes nothing for current users of the capable hook, and
> only adds a new BPF LSM attach point.  Calling every capable hook except
> the caller's would not keep this property: BPF LSM programs attached to
> the capable hook would start seeing, and could deny, these checks after
> a kernel update, and the other MAC LSMs would be asked about another
> LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> the same effect on BPF LSM programs, and would require every MAC LSM to
> explicitly ignore the flagged checks.
> 
> Cc: Casey Schaufler <casey@schaufler-ca.com>
> Cc: Günther Noack <gnoack@google.com>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>

Sorry about the delay.  Minor request below:

> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
>  include/linux/lsm_hook_defs.h |  2 ++
>  include/linux/security.h      |  9 +++++++
>  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
>  3 files changed, 58 insertions(+)
> 
> diff --git a/include/linux/lsm_hook_defs.h b/include/linux/lsm_hook_defs.h
> index 87d9d06710cb..dc24e19f7eea 100644
> --- a/include/linux/lsm_hook_defs.h
> +++ b/include/linux/lsm_hook_defs.h
> @@ -43,6 +43,8 @@ LSM_HOOK(int, 0, capset, struct cred *new, const struct cred *old,
>  	 const kernel_cap_t *permitted)
>  LSM_HOOK(int, 0, capable, const struct cred *cred, struct user_namespace *ns,
>  	 int cap, unsigned int opts)
> +LSM_HOOK(int, 0, capable_lsm, const struct cred *cred,
> +	 struct user_namespace *ns, int cap, unsigned int opts, u64 lsm_id)
>  LSM_HOOK(int, 0, quotactl, int cmds, int type, int id, const struct super_block *sb)
>  LSM_HOOK(int, 0, quota_on, struct dentry *dentry)
>  LSM_HOOK(int, 0, syslog, int type)
> diff --git a/include/linux/security.h b/include/linux/security.h
> index 40831fab5470..1e89bc1fec17 100644
> --- a/include/linux/security.h
> +++ b/include/linux/security.h
> @@ -352,6 +352,8 @@ int security_capable(const struct cred *cred,
>  		       struct user_namespace *ns,
>  		       int cap,
>  		       unsigned int opts);
> +int security_capable_lsm(const struct cred *cred, struct user_namespace *ns,
> +			 int cap, unsigned int opts, u64 lsm_id);
>  int security_quotactl(int cmds, int type, int id, const struct super_block *sb);
>  int security_quota_on(struct dentry *dentry);
>  int security_syslog(int type);
> @@ -710,6 +712,13 @@ static inline int security_capable(const struct cred *cred,
>  	return cap_capable(cred, ns, cap, opts);
>  }
>  
> +static inline int security_capable_lsm(const struct cred *cred,
> +				       struct user_namespace *ns, int cap,
> +				       unsigned int opts, u64 lsm_id)
> +{
> +	return cap_capable(cred, ns, cap, opts);
> +}
> +
>  static inline int security_quotactl(int cmds, int type, int id,
>  				     const struct super_block *sb)
>  {
> diff --git a/security/security.c b/security/security.c
> index 4727b8347fc4..36365fac5801 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -664,6 +664,9 @@ int security_capset(struct cred *new, const struct cred *old,
>   * credentials.  @cap contains the capability <include/linux/capability.h>.
>   * @opts contains options for the capable check <include/linux/security.h>.
>   *
> + * An LSM checking a capability that guards its own policy uses
> + * security_capable_lsm() instead.
> + *
>   * Return: Returns 0 if the capability is granted.
>   */
>  int security_capable(const struct cred *cred,
> @@ -674,6 +677,50 @@ int security_capable(const struct cred *cred,
>  	return call_int_hook(capable, cred, ns, cap, opts);
>  }
>  
> +/**
> + * security_capable_lsm() - Check a capability that guards an LSM's policy
> + * @cred: credentials to examine
> + * @ns: user namespace

Patchset looks good, my only objection is about '@ns' here.  It should
be renamed to target_ns, and the description clarified, e.g.

	* @target_ns: the user namespace being accessed

Since all users so far pass init_user_ns, I was considering asking that
it be dropped and assumed, but I suspect that could actually be more
confusing in the context of other capabilities code.  And I have a
vague feeling apparmor may one day pass something different.  But I'm
fine either way.

Meanwhile,

Reviewed-by: Serge Hallyn (AMD) <sergeh@kernel.org>

for 2-6.

Also,

> + * @cap: capability requested
> + * @opts: capability check options
> + * @lsm_id: LSM_ID_* of the LSM whose policy the capability guards
> + *
> + * Check whether @cred has the @cap capability, when @cap guards the policy of

... "Check whether @cred has the @cap capability against user namespace @target_ns,"

thanks,
-serge

> + * the LSM identified by @lsm_id (e.g. CAP_MAC_ADMIN to manage this policy).
> + * @cap is first checked with commoncap, and then the LSMs implementing the
> + * capable_lsm hook may restrict this use of @cap.  LSMs that only implement the
> + * capable hook are not asked, so they do not have to authorize capabilities
> + * that guard another LSM's policy.
> + *
> + * Callers: An LSM uses this function instead of cap_capable() or capable() for
> + * a capability that guards its own policy, with its own LSM_ID_* as @lsm_id,
> + * and then makes its own decision, without calling its own capable hook.  This
> + * function must not be used for other capability checks.
> + *
> + * Implementations: A capable_lsm hook can only deny a capability that commoncap
> + * granted.  It may be called in atomic context, including with interrupts
> + * disabled or from an interrupt handler (e.g. Smack's SIGIO check), and @cred
> + * might be another task's credentials (e.g. a ptrace tracer or a SIGIO
> + * recipient).  An LSM that restricts capability use in general should implement
> + * both the capable and the capable_lsm hooks.  This function calls every
> + * capable_lsm hook, so an LSM implementing this hook and calling this function
> + * should ignore checks for its own @lsm_id.
> + *
> + * Return: Returns 0 if the capability is granted, or a negative error code
> + * (e.g. -EPERM) otherwise.
> + */
> +int security_capable_lsm(const struct cred *cred, struct user_namespace *ns,
> +			 int cap, unsigned int opts, u64 lsm_id)
> +{
> +	int rc;
> +
> +	rc = cap_capable(cred, ns, cap, opts);
> +	if (rc)
> +		return rc;
> +
> +	return call_int_hook(capable_lsm, cred, ns, cap, opts, lsm_id);
> +}
> +
>  /**
>   * security_quotactl() - Check if a quotactl() syscall is allowed for this fs
>   * @cmds: commands
> -- 
> 2.56.0
> 
