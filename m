Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798757608;
	b=WKw0kjf98OG5095OiX/jee0GXHf4amLMoXDu8xeHY0S+fe57uJGBqXC716t7P6A7vDLF
	 k/5gmAhKEOOOc5MW6F6OIs6AgxMxlpqif+zigb1wv/Gj2/kaJY3dgxeZ6QtUGr5NSbLFG
	 vELkVO5CwvfxlXDJ5uAmdRX2BKZ1Te0cw//NrXZ3ERJOMkn2MaRI0V9XPfZhH+IEKeQtO
	 hbAMOa0x1T5ls/frSImArH1FxM9goAJpML2xUnvupwm3885E0cErWt+D2M5N0LZOUrpfV
	 Oic4Sw8nryZsgpSQSVNpMtW3GsPDm5JOMEmxS+WcW03TOUN6VJSybmTdOVCF2FKWQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798757608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eMFzq2/LVWHQjWme+bUax4jCE7ZGTNJPJjFSshsXZbU=;
	b=w7CX9YRweoNQmrmcapdY9Bzt1qIHQV7UyQD14bhRI70ZUALCfME8HuhFkyCAwuMz7NgT
	 FGLJvTZsbQ4z95sesACYj/RBr/JKCbOUKYlhKNk1PvpfSCcYgYbb81wlSn7j2NLOELMVQ
	 jPwX2F7f1ktSyXxp0IsmkJOtkNT54ZXVJ9Fw4gDVt5AVHdi1LvkDiaNB8hEzTRpgCbm4E
	 fD3LdR2+bBhOcR8CDa0MfB4Jyg/F46hQSKfTHiQ5ftvodAFc51X0A+DoKBel3Z7bcrVe1
	 NQO2xsOlXQuXalD34cdGRTiXiePJCmv2FpZUoz8AzfVjqCf8Fe21qRhD3KX1L/jwGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=KxYF34+f;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE918606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 22:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE918606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=KxYF34+f
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 5E7503FFD1
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 22:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798757600;
	bh=eMFzq2/LVWHQjWme+bUax4jCE7ZGTNJPJjFSshsXZbU=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type;
	b=KxYF34+f3HO06ylEt4w5wbYGjkgVs/w5vvuftUnHafMFXSuMRVVDDlCueQrYf5xf0
	 81q5k3lSctoibVByVyugcoRuiBdT/8dPgejMKs8Q1ijAotTHZF5xaEWP7It5ewkzmt
	 yTTgrmeC7KAczamgi6RoiH87G6NMCcWjlLgJqHiUfSb87dfSa2n80ykdZp50yXDy2p
	 wik4S7QQKxihAYliGhMt6R3Je2Zp9aDzB+qxd0qWiGL9RpAxTfgK48QdeH+5zZAPCl
	 1BVInD7/IDt/uMNeWGYmCjCga35j1FEurQF/VjqoSA9FA4rQQ1qkDsCnjR5Q+qxhjT
	 xZURb+Gp6xtuRqKactersmWCU2Q7euUG4HotPGg/jLNHkyfUTxV+zd814NBVCUCwjR
	 gyYBx9bGmWZtAf1Av9i8OCx31+4YcygX38CduuV423WNhY3ZmZqN8ZNbHIzrZnoKhT
	 zGit5otVu/r+p6WrjIWsj479G57W8q5wKCXQAxMAr2hPnOadtPpllD3UYGAM2zxaa2
	 URWk808Hl6TakUPLS7WJZfwUJk/m3lLf8BqEir0DuJoC7siGd7mcV/ZUXM2Jj1Vemr
	 BHCu1xSyKlayLfOEo1eAQoxukJXyBQmKLaTHRQXamG8Szz0T+Npi6QlHFlmAHlWE4j
	 zy1jH3s2WfB4d6t6Jq2sRWjA=
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2504af745so7027152b3a.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 14:53:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798757598; x=1799362398;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eMFzq2/LVWHQjWme+bUax4jCE7ZGTNJPJjFSshsXZbU=;
        b=a1s+RocakcvMudLwSKp5hSgwlurbNncmbJ64MVKILl6rtl0ieaPdL29Va/rLUKRbuT
         ql05eDHUvhpeiP9Dq0DzL4VMK6Xp37xd9KkOsITUJBJ1I3BAJkUEM8wGqKNoDJsTkbik
         qXBrJZ1RXAAv0JHwd0DhgH7SJEg8MI9GsE5zwfVhvZySjS4wVZy84AOLsBVXmy+/AnsC
         vIxM7RsGHw+c4/V5yyVBkIMCLyrHzjqty0plo2femYdAG6b6sRdYrKH24E7GR0Wx/VzV
         O7HXwEachB+nexPsrMzv/2nSXz4FYEjnJJPFNt9UY7zXUP6b1gogQaJTEh+ermNBG/ya
         sGDQ==
X-Forwarded-Encrypted: i=1; AL+hErHEBUqc1qFl5L2Bu6+E0qru918jvlCajMV1dX/ArmH6g9vRIgTUSD0MF3IfwvsidGkQ4pmax7vw@vger.kernel.org
X-Gm-Message-State: AB4q+uGnrrP1ln9x1XOIULkOx6T1+OnwYaRFO0tTjmph/YM/jUaxF/tk
	PBuKyNhr+ilSPAog6jMkM8iGZ86xM79pH+QGQUd3FOrMeUvdRq+OPPBdYQLcioYrvarXWBytTe2
	Rd27nXf653n6i6NUw5kc+01M7o5udfNEAEAle4OYphK7Rt4lzYHPngIbpbH2d3jQL0JIw3WfpRZ
	E=
X-Gm-Gg: AZFdTZcAA/3ebJgItJFwj8Ize3KKNs17t+DHc5DjQ4dgviH35fHkNyyKyj18ihlMhHt
	kQ0+jF6+/GsJBeZ1q30n1Mx77DMFUeLpWhk6oafdVPPogfQEqWg6AiXxEO3Hqd0kZjmvK3EWiq9
	74Wx+n9jfs0eyruIMNGvgi9jwO6qbfXU/JoBNxO8APEdR+dzPWDHzGCJ8uZMDK3OyPkNuBuJxkh
	9ekUwWApmjJQcaPkbx0dAmsLZCQgCk6PmRrZBrh59Vf8KAT0zJxtKkeE7Msrm1fnensKEanHw4l
	3JHKG+EBECsNLH9jJR/MRjRqKLYcCzOUmwNhL2TR28npwPNNAPQ3gSt5RXbCXcfx/S+GXOuRCEf
	u/f5o+6QNpiqGbY6Rf/AknYE64+4C4PkqySg2WD3yDhEE4XZUXIc2A7cb13wOegzZJlcky4/5Lh
	U=
X-Received: by 2002:a05:6a00:430b:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8f274e393fcmr22623742b3a.46.1798757598656;
        Thu, 31 Dec 2026 14:53:18 -0800 (PST)
X-Received: by 2002:a05:6a00:430b:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8f274e393fcmr22623730b3a.46.1798757598099;
        Thu, 31 Dec 2026 14:53:18 -0800 (PST)
Received: from [192.168.192.72] ([50.47.133.238])
        by smtp.googlemail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm27504253b3a.1.2026.12.31.14.53.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 14:53:17 -0800 (PST)
Message-ID: <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
Date: Thu, 31 Dec 2026 14:53:16 -0800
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
To: Danish Khateeb <danishkhateeb03@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>
Cc: Bradley Morgan <bradley.morgan@linux.dev>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>, "Dr. David Alan Gilbert"
 <linux@treblig.org>, Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-3-danishkhateeb03@gmail.com>
Content-Language: en-US
From: John Johansen <john.johansen@canonical.com>
Autocrypt: addr=john.johansen@canonical.com; keydata=
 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 lT9Q
Organization: Canonical
In-Reply-To: <20261231190023.147890-3-danishkhateeb03@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/31/26 11:00, Danish Khateeb wrote:
> This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.
> 
> That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
> created, and if they deny it, the namespace can't map uid 0. Existing
> policies never had to allow that. In Fedora, xdm_t can create user
> namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
> two of them, fails there:
> 
>    bwrap: setting up uid map: Operation not permitted
> 
> GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
> there is no login screen.
> 
> This reopens the gap that the commit closed. As in v7.4, a task can map
> uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
> Fixing that needs a way that doesn't break existing policies.
> 

1. There are valid reasons to deny it. Mapping uid 0 is a security sensitive
    operation, and it should be controlled.
2. LSMs don't have to deny it. It is determined by the policy.

So why shouldn't this be done at the LSM policy level, which is possible,
instead of taking away the ability for the LSM to mediate the usage.

The argument for the revert could be applied to almost every LSM hook.

Now if the argument is lets not conflate CAP_SETFCAP, and add a new LSM
hook for this instead. That is something I can agree with.


> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
> Suggested-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
> 
> Notes:
>      Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
>      
>                                            before    after
>        Fedora 45, SELinux enforcing:
>          lightdm login screen              missing   shown
>          in xdm_t, as user lightdm:
>            bwrap --unshare-all --dev       EPERM     ok
>            unshare -r unshare -r           EPERM     ok
>          in xdm_t, as root:
>            unshare -r                      EPERM     ok
>        AppArmor, profile without setfcap:
>          bwrap --unshare-all --dev         EPERM     ok
>          unshare -r unshare -r             EPERM     ok
>        Landlock without CAP_SETFCAP:
>          mapping uid 0                     EPERM     ok
>      
>      The root and Landlock lines are the gap that this reopens. The namespaces
>      setfcap_test selftest passes, and the results of Landlock's cap_test are
>      the same before and after.
>      
>      An LLM was used to help with this patch.
> 
>   include/linux/user_namespace.h | 5 ++---
>   kernel/user_namespace.c        | 8 +-------
>   2 files changed, 3 insertions(+), 10 deletions(-)
> 
> diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
> index 370961fde45f..91232053775d 100644
> --- a/include/linux/user_namespace.h
> +++ b/include/linux/user_namespace.h
> @@ -86,9 +86,8 @@ struct user_namespace {
>   	kgid_t			group;
>   	struct ns_common	ns;
>   	unsigned long		flags;
> -	/* parent_could_setfcap: true if the creator of this ns could use
> -	 * CAP_SETFCAP in the parent ns at the child ns creation time.
> -	 */
> +	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
> +	 * in its effective capability set at the child ns creation time. */
>   	bool			parent_could_setfcap;
>   
>   #ifdef CONFIG_KEYS
> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> index 46e0ea2bcad0..7491dc4c05b2 100644
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c
> @@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
>   	if (!ns)
>   		goto fail_dec;
>   
> -	/*
> -	 * verify_root_map() relies on this once the creator only has
> -	 * capabilities in the new namespace.  Let LSMs deny it, but do not
> -	 * audit: the creator may never map uid 0.
> -	 */
> -	ns->parent_could_setfcap =
> -		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
>   
>   	ret = ns_common_init(ns);
>   	if (ret)

