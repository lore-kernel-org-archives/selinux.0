Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807207;
	b=JuQ3dneS9edQfEAA/gab91CPt9qEaY3lezKrylL7wXJfOzHSbyfeb1OusWFk4YuQXzio
	 4a9HtkCAEgHqEe2zT6UJWzxyLl4fyNafAwFaO1RpUGCj6e/TVB7Vk03jHySB7AGFMEWSm
	 brbkFrTCaVaHOSy3EXJ4Jdkuu8sheg8Jiwd71yfvBkLx4P2ODP2A0SeOwVD0BE3//D4Wt
	 IFq9itKtIVzG/cCCJFePuOwGEATaorWGKjwNoTNNPTlj0g1tE0T3TBUd2SNMnjhRPT4y7
	 eP9AItddPek9K79EtGWzDu80//Mj+T/qRKojBbDfc5ylO/mows5MUB4misUv1L2QFeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
	b=JZXFCWywo7TrN0BT+vLyejcLKDUonyJX9Fp7yLWLqVVQrRY+VNCl0xcgQ00MqH+4NksB
	 48xNyI8+NAT1C5PqyhdnVt9z7A7jUEL52SvNCqlIb/MJiTkr/a3tVuMho+yKBgGfBXax4
	 Q8j4pj2wZjaQXcRzJ+UPU15e/KVPW/pkQeJEmn18VgrHuoJeFaHZNoyRKGn9YmGN58ymK
	 ug8LhB529YryuhjYPjrl3qazcyXfNhoOL6sA7SNup8XplaZcOZPtqsGhLcXD92u01K7ym
	 5HGky+132xw5P+SxbRG98fMicCshKXKP1GP2sC+FJguQrcuhs0IO48u682M9PU9GQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=dtgf4Gkj;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9136B606A686
	for <selinux@vger.kernel.org>; Fri,  1 Jan 2027 12:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9136B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=dtgf4Gkj
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C7CE93F205
	for <selinux@vger.kernel.org>; Fri,  1 Jan 2027 12:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798807203;
	bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type;
	b=dtgf4GkjiWO+Rc4Of4x2kCC3WJlcWZCjW/EFl4ZjYDeimVGz57LBfHknSWsCqaVWc
	 ZFn6GQ/Rr8qs1nydhi+qhHbLpoMJRiWV25tydqewujOnVMZijRyVLt/Ha3u3J5X7+2
	 6QDfhRhYhXLW8RWEv4I2H1X0ygJenHrQ/vT+zLlzlgIVMh8cRAkF6Vg8GXRDTxDrZx
	 M2k3B9EQ5ugtQs/R8wRPcFpytPtoM/SUIUZ6cQOMkhBXSo50ilq11+ItcM6nRXM4Zy
	 UDqppq2gZk/CxqGN9K4eSJ+AtYRYg+jTjeGFI7V+9gJdLrQkd9O4Ejr0dt40DSaeyR
	 soaEKwMjI1YWVyNX/FpgwuIH7656YFAGmlXp0glnZAOa3fQmmkBNrnaouss2zT4Bbx
	 fV9miIvQeMvVSQkqQMVeGfNcB9NpT9MieL4Fou5gyu4CJ76hKghRp0z8T8tyeKpwJz
	 lft8d6BTCYTwHVpYh/JBaD8+toX5qpXtwCT75ZJ3EMHWptWxdsuyvx6U0jBOULsirh
	 GoTQal0Spz/i6x1HUSWpgP2nFA+WXvwZoqoAKWXc/kmsBm9oG4cH3OQbGamIo2/+t5
	 NaGDS+aXPJE4S56YDTgdoadRyys/h4MNXVHyvvf0lVcTkwWX4Smv0X2VwsQbA5LY1t
	 35Bdu+Vgs8v4gycfMUosp1FE=
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so9790191a12.2
        for <selinux@vger.kernel.org>; Fri, 01 Jan 2027 04:40:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807202; x=1799412002;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
        b=1jqUiRfMDW1G45GrcSdCmqr60queUOfK8SjSq7cQgDDgDykgKY0a3B7QFMjvOLL0d9
         7nmzPZxjdHFW35w3BlbRRZT/co98x/7Z8eX07srRapk4+9y1zp9L8BTzO0QCmcvGBAt7
         cIjavfi4sDCTgu2OK0+dFcemqiwqTUCLULoG/7NqE/9dR1r0/s5PfQHCEJzKxkzOQAub
         yzjlUyWAftpuTtrtMOu/5dnliaeHxiSqbF31rS5pUuTYkegEkYxCNRQZ8JFe0sS467pV
         4966BnEIMlcux53VjSdhM41Qbqf99uOvRrxyHc510fgmgVlmbH2XQuqq5bNaj2donNEV
         ReJQ==
X-Forwarded-Encrypted: i=1; AL+hErFP7x67/BnfWvUwXo8t67tsOPl0OU408DdgXAbji+sUXqJ408HwsJfwMvgwsCf3JUjpu+ebcstA@vger.kernel.org
X-Gm-Message-State: AB4q+uECf6wIukiD2T+mmm/R6NjgAtuarCVFnUM1eNEWzm2paKYgkViy
	R5OAO5Nx4v+mhh2fDg31h1YLtPHAO40RJb5Po/C2Ql/5xPSfwYsRQaHWzbnJwuR6XVLEjegt5t8
	7GgUIUmVxVJ7P3d0z/1og4FaYauAKyx67D3VnwiAGxWnIFeLp6y8g7jgc7SOhycJWB+7I6QmpdC
	c=
X-Gm-Gg: AZFdTZfAJsPa2SSFKXSQ+LW/Bu5+CVEKOb4ytbiEJ/xz/oUzu/+1RGReK6+Q8Uro8nY
	AXNfWQH3jJzTUbxAus3KMzFg31xRYEOLBBRzrwLjuFb/B53dsd8ug9uCrECmq+m14iLlnI5lghr
	0QbCOSUmY3bFbfOLVZgya6ixxvpdAu2EjQjj8QafYUsf7GPrPdd570xsnCXBTADxyn4TQrRp08g
	zG+v4/HDNOmV87rd5WJ2sgyJ0zzsD6NImnQfZDEe96tDQ7HdNFmjBuUpgqZJ86hhRqRz79jLEgF
	Obc7oNIUN2mjT0mGxLWNX3a7pm0ZAQMHwmpD5jou9SLKzSoC0Ezp+NJsVNw1tniTyTpDlpkHbRt
	w0Wc0Fg0jgVkRnzvHdwsd1VFoMExPW+0tShUCRFPg4udizgYBPaf1SpYltki2rgDWnEP/kyxXdw
	==
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr7101101a91.0.1798807201863;
        Fri, 01 Jan 2027 04:40:01 -0800 (PST)
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr7101086a91.0.1798807201428;
        Fri, 01 Jan 2027 04:40:01 -0800 (PST)
Received: from [192.168.192.72] ([50.47.133.238])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm36087928a91.4.2027.01.01.04.40.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 04:40:00 -0800 (PST)
Message-ID: <cec5251c-e72b-4df7-9578-c2aa8470c403@canonical.com>
Date: Fri, 1 Jan 2027 04:39:59 -0800
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP
 snapshot for mapping uid 0"
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, Bradley Morgan <bradley.morgan@linux.dev>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-3-danishkhateeb03@gmail.com>
 <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
 <azbz2NP8DM9r5wCs@gallifrey>
Content-Language: en-US
From: John Johansen <john.johansen@canonical.com>
Autocrypt: addr=john.johansen@canonical.com; keydata=
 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 lT9Q
Organization: Canonical
In-Reply-To: <azbz2NP8DM9r5wCs@gallifrey>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/31/26 16:31, Dr. David Alan Gilbert wrote:
> * John Johansen (john.johansen@canonical.com) wrote:
>> On 12/31/26 11:00, Danish Khateeb wrote:
>>> This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.
>>>
>>> That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
>>> created, and if they deny it, the namespace can't map uid 0. Existing
>>> policies never had to allow that. In Fedora, xdm_t can create user
>>> namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
>>> two of them, fails there:
>>>
>>>     bwrap: setting up uid map: Operation not permitted
>>>
>>> GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
>>> there is no login screen.
>>>
>>> This reopens the gap that the commit closed. As in v7.4, a task can map
>>> uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
>>> Fixing that needs a way that doesn't break existing policies.
>>>
>>
>> 1. There are valid reasons to deny it. Mapping uid 0 is a security sensitive
>>     operation, and it should be controlled.
>> 2. LSMs don't have to deny it. It is determined by the policy.
>>
>> So why shouldn't this be done at the LSM policy level, which is possible,
>> instead of taking away the ability for the LSM to mediate the usage.
>>
>> The argument for the revert could be applied to almost every LSM hook.
> 
> I think the argument for the revert is it's broken existing userspace
> and it takes some thinking to figure out a clean fix.
> 
I get that. The point I was making is security systems/policy do that
all the time. Some times the correct solution is to fix policy, some
times its fixing the kernel.

In this case I do think fixing the kernel is likely the better solution,
as the new CAP_SETFCAP check, conflates (at least from the LSMs pov) a
previously existing check with this new use case. So we already have
existing policy that doesn't want to allow CAP_SETFCAP and that is being
applied to this use case.

But I would like to hear from Serge on this. The specific patch being
reverted is a fix to db2e718a47984b9d71ed890eb2ea36ecf150de18. being a fix
I don't think a simple revert to just 2397c70f76451e3d6b8f85458229b8f93b1f5cb7
is necessarily the correct solution here.

>> Now if the argument is lets not conflate CAP_SETFCAP, and add a new LSM
>> hook for this instead. That is something I can agree with.
> 
> I don't know the LSM detail; but generally if you're adding a new check
> you can't break existing (sane) userspace. This is of course a pain,

but it doesn't break systems that don't have an LSM enabled. That is the
case that can't break. An LSM should enforce its policy, and that can
cause failures.

Its easy to have an LSM fail new checks, and from a security pov failing
closed is the correct thing todo. We tend not to do that as it is painful
and breaks people (and annoys devs).

Breaking existing (sane) userspace is something LSMs do all the time. It
is just the nature of having a tighter security policy than the system an
application was developed on. As for what is "sane" that will often depend
on the use case.

> especially with multiple LSMs which interact in random ways.
> 
> Dave
> 
>>
>>> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
>>> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
>>> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
>>> Suggested-by: Paul Moore <paul@paul-moore.com>
>>> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
>>> ---
>>>
>>> Notes:
>>>       Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
>>>                                             before    after
>>>         Fedora 45, SELinux enforcing:
>>>           lightdm login screen              missing   shown
>>>           in xdm_t, as user lightdm:
>>>             bwrap --unshare-all --dev       EPERM     ok
>>>             unshare -r unshare -r           EPERM     ok
>>>           in xdm_t, as root:
>>>             unshare -r                      EPERM     ok
>>>         AppArmor, profile without setfcap:
>>>           bwrap --unshare-all --dev         EPERM     ok
>>>           unshare -r unshare -r             EPERM     ok
>>>         Landlock without CAP_SETFCAP:
>>>           mapping uid 0                     EPERM     ok
>>>       The root and Landlock lines are the gap that this reopens. The namespaces
>>>       setfcap_test selftest passes, and the results of Landlock's cap_test are
>>>       the same before and after.
>>>       An LLM was used to help with this patch.
>>>
>>>    include/linux/user_namespace.h | 5 ++---
>>>    kernel/user_namespace.c        | 8 +-------
>>>    2 files changed, 3 insertions(+), 10 deletions(-)
>>>
>>> diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
>>> index 370961fde45f..91232053775d 100644
>>> --- a/include/linux/user_namespace.h
>>> +++ b/include/linux/user_namespace.h
>>> @@ -86,9 +86,8 @@ struct user_namespace {
>>>    	kgid_t			group;
>>>    	struct ns_common	ns;
>>>    	unsigned long		flags;
>>> -	/* parent_could_setfcap: true if the creator of this ns could use
>>> -	 * CAP_SETFCAP in the parent ns at the child ns creation time.
>>> -	 */
>>> +	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
>>> +	 * in its effective capability set at the child ns creation time. */
>>>    	bool			parent_could_setfcap;
>>>    #ifdef CONFIG_KEYS
>>> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>>> index 46e0ea2bcad0..7491dc4c05b2 100644
>>> --- a/kernel/user_namespace.c
>>> +++ b/kernel/user_namespace.c
>>> @@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
>>>    	if (!ns)
>>>    		goto fail_dec;
>>> -	/*
>>> -	 * verify_root_map() relies on this once the creator only has
>>> -	 * capabilities in the new namespace.  Let LSMs deny it, but do not
>>> -	 * audit: the creator may never map uid 0.
>>> -	 */
>>> -	ns->parent_could_setfcap =
>>> -		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
>>> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
>>>    	ret = ns_common_init(ns);
>>>    	if (ret)
>>

