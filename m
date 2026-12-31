Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753336;
	b=ocPjSIULpZ/1+9PR1UeEoaMsE7S8Hp7pEC0HZUTZfUr+lRLIANUIReqLGWnaBlZ+Rw78
	 VTinogut0/IgqINBDK2v+iIi0+rkhvCpPyXeh8IVXtzAfMu4w9mnGGlNR36XW6q9gB0kV
	 mY2jNvLCIGH5MwP8h9y5lkpjbtqr9Q9Pll2r0blu5DCWEJGafHxwH6NDCpYplrYTnefAL
	 qvB8yoCE3b8Lm062weMNsHgn7kxUDfnPBitXURDJWy5e+VPeyWPK+giRVZcCvgpRHjm3U
	 E8vfjHrorP86f7e5FrCv9wknnCe9F7zO4go4zExB5nb19CttmQpj14mUUIeIFsGAKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753336;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=wzFEylZPLs01bdfdliIBqj8MVw/mH07b8+uUnp/ZTIM=;
	b=ozcOTtnmjvrNBNXWCqR27dvPu1yUmZVNZEIUUqZ80hL1KxXewc4XYdh+QdOS5XUXiZpO
	 9h7fCGv0EfHlOuJjZDv1kpcpHKJ5DPZ4+9Ao+yrqQ3NQ6/1R9hRnhWUKsHKWKUOu+YBR9
	 oCbpZgqpXe1xlklyAdZRROrYL0ACq3LfyzPZ/R9UyP0RweYyJF1RIm+lX8dtfc8AAg5l/
	 ldMOCDR7CuiCK8A5jLCWqgB520twuyRuhiB3xGprKLMK0rOY+wXdpvm8oj9KiVpoqZ6p0
	 Pmstu0KC28N3UbQTiq3nPAE/JfacEIf0WTZPifBKia8sN0UivMQ0xyxF1RVn0U+ObTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=fMcXEcPV;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5BD606A683;
	Thu, 31 Dec 2026 21:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5BD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=fMcXEcPV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798753332; bh=V4EfZKM1lnI0o7TvQmMDLP4/LmRJ3assk5hRK4drU9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=fMcXEcPVXnHduZ24qD4l3Gtm7wSMwvti5BM9iAwoupDejjO+xUVEUEtU1awC0IWjh
	 WLKrX0e9rNdUWID1GUhvRv7E00ufuzW3x47oTPocX9Myz2csd8eHWcbw5B7c7AaL+i
	 6cpI+O/rza9EUJ3bgXH9yUZ7dpLpdQgxJqdRWDbu7Ql7NRGZn+eR6uSB+K4yT+Buxb
	 4VbaSeoWkjgi4JA0+3lMt7KNtIKS9VEU5FGonrU2pWqQ0UqPCDChTXrl2SdKed22yR
	 85bXSWkVY3NVoqWmYgbqFP//mK7HlOVgpfEF7gv5WsAw4A1BWdVqtRmsAVMY9V3x6G
	 vyVqYHmqpH0IQ==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id B39B8402; Thu, 31 Dec 2026 15:42:12 -0600 (CST)
Date: Thu, 31 Dec 2026 15:42:12 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of
 capability check during userns creation"
Message-ID: <azbMNO6vczfN6FR0@hallyn.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-2-danishkhateeb03@gmail.com>
 <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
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
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> On 31 December 2026 19:00:22 GMT, Danish Khateeb
> <danishkhateeb03@gmail.com> wrote:
> >This reverts commit 8db7265b44a2fcf613aaf0666573b256bb94520b.
> >
> >The next patch removes the only check that passes CAP_OPT_USERNS_CREATE,
> >and no LSM looks at it.
> 
> Huh?? What does this have to do with the bug?????? 

This, nothing.  Except that the fn it adds a flag to isn't
used after the next revert, and that is 100% the cause of the
regression.

> Unless I'm dumb and this is a hidden cause
> 
> NAK. This will have a user later
> 
> >
> >Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> >---
> >
> >Notes:
> >    An LLM was used to help with this patch.
> >
> > include/linux/security.h | 2 --
> > kernel/user_namespace.c  | 3 +--
> > 2 files changed, 1 insertion(+), 4 deletions(-)
> >
> >diff --git a/include/linux/security.h b/include/linux/security.h
> >index 16483d552be6..1b58f53cce16 100644
> >--- a/include/linux/security.h
> >+++ b/include/linux/security.h
> >@@ -75,8 +75,6 @@ struct nsset;
> > #define CAP_OPT_NOAUDIT BIT(1)
> > /* If capable is being called by a setid function */
> > #define CAP_OPT_INSETID BIT(2)
> >-/* Is capable being called from the user namespace creation path? */
> >-#define CAP_OPT_USERNS_CREATE BIT(3)
> > 
> > /* LSM Agnostic defines for security_sb_set_mnt_opts() flags */
> > #define SECURITY_LSM_NATIVE_LABELS	1
> >diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> >index 2a5ae7f338f9..46e0ea2bcad0 100644
> >--- a/kernel/user_namespace.c
> >+++ b/kernel/user_namespace.c
> >@@ -134,8 +134,7 @@ int create_user_ns(struct cred *new)
> > 	 * audit: the creator may never map uid 0.
> > 	 */
> > 	ns->parent_could_setfcap =
> >-		!security_capable(new, parent_ns, CAP_SETFCAP,
> >-				  CAP_OPT_NOAUDIT | CAP_OPT_USERNS_CREATE);
> >+		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> > 
> > 	ret = ns_common_init(ns);
> > 	if (ret)
> >
> 
> --- Thanks!
