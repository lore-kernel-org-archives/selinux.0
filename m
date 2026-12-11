Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007411;
	b=KgLK34B/HhzugBIEoy2gbxVly+fPVoaM9yV0/fDdVv78DDsE7bDakiYCPvr9ROx9nh5Z
	 ri0b+PqW8h4oMJUNOGhzYRSskUCuT7X/YF2yzNkAhidUU537Pff4csMVDKf3jjcPDZkJU
	 XwEQtMTwgfCPlA/d+R6uoTjy3F/1zxKp1Imy0ChFyK8UzJ7PEVnPKnhdhvMKE/O/+aXwy
	 T2pkk99Wp7KUjJih4HuPIEFzg8DPGzYlSqmOGaVtN+/wJvL4WUQPzBEy3QULb8G5YDk78
	 RI41i8po+gU4FC/zYeX21bS6ODMi2lg8i8ac7cll+jgrAyoP94/X/FZauiUVAF8SQcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007411;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Y3ZXLkQ0TPkJW0Nx5rV1feI5tnXdROUlhoy3d67iDbg=;
	b=3vI12/1yVh6OHnef2OtPr4tdK1VBsU/dzGt7UGptYYGnqoXMCF6peIARmfFmIHPp0V9P
	 YQNjKQhoG/h8rfqrr7g2NYOKdwQmptNYjK5otb3pE7w3086tkbv1yjb5lTGZfkZYvdIT9
	 c02q/qydXqDj/EZawjs0CrWNyNAzM00nmioziV28IuP8R3fsUdKvIN1QDDJzyI8he9YFw
	 1nKLai037COKYOrVj6kpMkc54mbE8EwlGrtyP6XbbqxZKGL+tj1vFh58Sa9zB0vtnNB8c
	 xGZQMU05P3GhueQ8z3m7cQ3mEgPRBlEP3RNohNBpZh2QpSyT78ik2+Rg+7mBThHESqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=XtPXZ9a4;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C09E4606A329;
	Fri, 11 Dec 2026 16:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C09E4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=XtPXZ9a4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797007407; bh=pJWst2mzbQsYHRYr5Gh5HscjteMqXoptbKeM6Kuk8QM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=XtPXZ9a4WMKssNwlTrZ1B+3hizy5WUADALYAJmfi7mkFgQqLuC2zdqtTGkqDOEHQP
	 MQZpBbdph6WvZY9fNP7ZAAXJsVRoZ2b2ztmA29CBKKmlkAPlqitUbiQ7Lk2xVKsGgm
	 UVNcZ8ICySifcb6HXydXDbTOqSOeycduZTXx4pnDlFyVh+HnmKqhpCrEdvmZ1i3y4x
	 odSpcCtgcmEKGWoWx3CKsmY5qDySN7Ijrpf/ydOGt8LUry4ZguOZrKT6Z8JAMXP4WC
	 CHmgc2UjwLCbHY3tpncwZa0CGfOAFHJ5hz/4upn3xqRaO5+icpt7xc6a5laSg+V9Ct
	 3wiZh5BAIiKWg==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 96CE91177; Fri, 11 Dec 2026 10:43:27 -0600 (CST)
Date: Fri, 11 Dec 2026 10:43:27 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Paul Moore <paul@paul-moore.com>
Cc: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Casey Schaufler <casey@schaufler-ca.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	James Morris <jmorris@namei.org>,
	John Johansen <john.johansen@canonical.com>,
	Ondrej =?utf-8?B?TW9zbsOhxI1law==?= <omosnacek@gmail.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>,
	apparmor@lists.ubuntu.com, bpf@vger.kernel.org,
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
Message-ID: <axwoL9x/q2WJSkvN@hallyn.com>
References: <20261117101845.2523770-1-mic@digikod.net>
 <20261117101845.2523770-2-mic@digikod.net>
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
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
In-Reply-To: <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>

On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> On Fri, Dec 11, 2026 at 10:47 AM Paul Moore <paul@paul-moore.com> wrote:
> > On Tue, Nov 17, 2026 at 5:18 AM Mickaël Salaün <mic@digikod.net> wrote:
> > >
> > > AppArmor, Smack and SELinux check the capabilities that guard their own
> > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > > internal check.  They use cap_capable() instead of capable() on purpose:
> > > other stacked LSMs should not have to authorize these capabilities,
> > > which may mean something else for their security model.  This also hides
> > > these capability uses from LSMs that restrict capability use in general:
> > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > > from managing AppArmor policy.
> > >
> > > Add security_capable_lsm() for these checks, and a capable_lsm hook that
> > > it calls after cap_capable().  Only LSMs that implement this new hook
> > > see these checks, so LSMs that only implement the capable hook are still
> > > not asked about another LSM's policy, and the calling LSM's own capable
> > > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > > the capability guards, so that BPF LSM programs can tell these checks
> > > apart, and so that an LSM calling the helper can recognize its own
> > > checks.  Landlock implements this hook in the next commit.
> > >
> > > The new hook changes nothing for current users of the capable hook, and
> > > only adds a new BPF LSM attach point.  Calling every capable hook except
> > > the caller's would not keep this property: BPF LSM programs attached to
> > > the capable hook would start seeing, and could deny, these checks after
> > > a kernel update, and the other MAC LSMs would be asked about another
> > > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > > the same effect on BPF LSM programs, and would require every MAC LSM to
> > > explicitly ignore the flagged checks.
> > >
> > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > Cc: Günther Noack <gnoack@google.com>
> > > Cc: John Johansen <john.johansen@canonical.com>
> > > Cc: KP Singh <kpsingh@kernel.org>
> > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > Cc: Paul Moore <paul@paul-moore.com>
> > > Cc: Serge Hallyn <serge@hallyn.com>
> > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > Signed-off-by: Mickaël Salaün <mic@digikod.net>
> > > ---
> > >  include/linux/lsm_hook_defs.h |  2 ++
> > >  include/linux/security.h      |  9 +++++++
> > >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> > >  3 files changed, 58 insertions(+)
> >
> > My apologies, you had a couple of patchsets in flight with similar
> > names and when I was clearing out my review queue I mistakenly thought
> > this was superseeded by the patchset below (based solely on the name).
> > I'll try to get to this today, this weekend, or early next week.
> >
> > https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@digikod.net
> 
> I'm quickly skimming the code and descriptions and I thought I would
> put this out for a quick sanity check: this patchset allows any LSM
> that registers a security_capable_lsm() to enforce policy on other
> LSMs when those LSMs call security_capable_lsm()?  Is that correct?

Yes.

I was wondering whether there would be objections on those grounds.  But
it's what landmark needs (well, wants).

-serge
