Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004072;
	b=YiHCLfFSQ0OcC83DAOBw5SwD4VWbKXFglYcwVydOtvc3LSlNWGPPTQ34gV2NqSEsNaiC
	 bzY0akUGaGR8shocqVcKIO+oToWJGMCqpk2RTxyuf0kCCb08lzlYEZIyDznG030u2AYwb
	 Qx/JyuZhXU/Rm3YVCCacxi+iRZb3fVNjJ8d9O8ON2qFS0cMCEz7mGNrvUjCYvPfmCNEdV
	 MEBeq4HGBB5/m+3LMRyK3QGQSXnRqfAu4lKf+5YHIYpR6avL2wMRIo7CD8Pb1CyRiad/C
	 jhnQJv5MP4ulILgR8vhpyXqxixoe7JGIuCxquzOGRbMHCgP/MXgpYXFiuLwq0N0NyTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
	b=Arcws10fCLjh3XdfhAFwHG1Sc8DQ6zILQJ+1hf7DUdX4d+69eKe79Dyk1f7niXW9YSRF
	 /6KqeevBpkuGFxvNNY+qmWtUp4Sfk1kSV+7hzzDvzpOIG8iwWWp3aR6o/uth9raWVYMiP
	 wm1kv5rBAoUsm1VCOiyNkoK02DDI+nuLHwMOGfvTjcS6tPFRj1K/zpSus/+fUSeRFU+bP
	 xLNxM6ebQnEU2gOGSexAYaMe/YHPyWJPzz8CK/m73apUif2/nXbRyUCnysfHHKNsIwTog
	 ovsHSG9J/uE04fxiaLa9pH9qeCKli6lsfD6qKbi78gfP4SG70iSopLAVl53ODL16nlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BD2E606A32F
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BD2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so944906b3a.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 07:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004070; cv=none;
        d=google.com; s=arc-20260327;
        b=Uhv9YU97/5SkdIFfpaqHdsbodEqeMei0HScLs4/IRYOuYqvrqrD81aUK0jrEZF65IC
         oW7jg1jttJ9sP/7ER/NXd1emwAXFWeeQUxnhMHEsWz1rgZKs3BJVZ3HznEX7xuGuF7YD
         FiEwStn/p8nW1M1PLZFL4THcSLZMyHmBvWQwYTXSgCplyr+Ilz+ED7/krwpxrCTtAGR4
         Wn9++jI8zyytfkr7WJY49Fxudsh7TGXMnqhqvn+isV5bomoxGB2ODk5Sf54hjWIK2W/V
         XC3dUrL2K58D7H5pU4VbyscRJyH6F3kmZfIPWhWFGWCuFUq+F4HyZ+YTShEEOneZpfDt
         NoyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        fh=NlMyxu9ZGdBxZ1EwiQSADA9yue/s4eomFcoOd8CPg8E=;
        b=qdKhvZ+ER1vCUL/DmWmzFYkuPsimL+QTMD2i1339WjFjMC4sWlYvNMDUF5xdCWlk5Y
         qWKjZf42CUjoCt4XSwIBkf6GErHPhUB1Hks4UPJiaJt+AMuehGKbRC+Z5BqYMXyXSjuj
         zBHPQBKwnK7ZkVaBA8Gjw5a3Fmdp2Omwtr92SFuxQKXbH2wfBlUb+17xF5hjxqG3GJMn
         etn5MhjxvLUWCwcmLudrtSzUyyYHYJmb5cAvgzYckyrn3AM002aI9leOvEiLZ2uJIK3Z
         3IrHXA4/MmJVK6GaF60FrCMyBMAAtKc8zDWy329JUeddsQceVLAbWD+zU2GmRRECr9ki
         71Jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004070; x=1797608870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=IxPDTmShBv+GgAZQ5iVVIfaoYlEbXtl57A9mleB491YoW+luUBlaAsmfJpSMb0oB3d
         DpE8OcmPqBUP+31/YqohL0hKMpva9ij6i8PLWs06COGpuxu1QmgR1KuXpcE8M9ZyOrHH
         5fss6wHWvgTLUccG3FRoLHhqu6dSLBA6poNAnaJGP145f3J16bVC0jjaOTzJoW5IsQTw
         ejZvEjuJOW/EFTiqBIuucJwsw9JhP62e3wwiYFAl2oKiKVDrQ3KnZLkoTn97lSVs4H6D
         bZY1oOc17nTkdXiXK0Z4gsv3CF9/nlb/UFpfP2WR5NEfZ/ugFKNMU2CBjkixrWmNfCPr
         ynOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004070; x=1797608870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=COVtxObc7ZQ0DqFulsTiTPPS4nFMwb7TjIvfytvnwZfmDUGzZZKWTtybSzh5VdxZGz
         pChEuGik8xcPQ/8IQTGFQkxCW0R/VrP1ueMfTBWRnNBpPZBYsEck4C4LfDeIMIDFRzwC
         o7eIDkTfUDbETmdYSSMEm04zd/Tx6cUpPUKLnm2t8wFG1zz+P09jEQ6Bqt8FpGqTafHi
         8akeRMKH2njScwUPMfkGUanuoLSgtJkt43Tl2lg93mP/17682GVarTX6IGRPD1G33df6
         jsjNUQJId6w99iiUYT69D481KoD2jA8+sccNfNe1cRXSdYf4tBERnoMWZzenNkWONadD
         2oDA==
X-Forwarded-Encrypted: i=1; AL+hErE25l/1FoeJ9dniA3rY+I2InHj66BCmsaqBTUFXjw7A/dayyEJ+eXM58uxJ5P/U+CyuQdMxqcsK@vger.kernel.org
X-Gm-Message-State: AB4q+uEPiQCV/pwMXk0Vz02YuVuDdSXCBSSGuQO3sELb22L0Pz8NTpoL
	bvtyGCzFsraV2PgKRlUJPyDRb46Luo6ov+SHdOhqHFfU26TLNy/4YgjuSftMxlhGjQMe9luPfdw
	enyvcyhM4fJBAou9zrTMm3KpLcLyuRAlgof/QhQ/n
X-Gm-Gg: AZFdTZdRmUL35LPwuDEJ/zVX/NRiLFVfV5Slw7srW2eA10yDQLjdNUUKFZrp4Y+b9oP
	GQ1IYU6dJhG0/ggC7ptm0MroGtYywulqqayh2WKDQAmW+RlXR0Dmq3Geio17GeIepmytYWLujGK
	AyOD3ZFH01Fg0R1PO3jy9qLBrj2OwrOuz1LlFdmqB7lK4PTDu6Fy/ugw2uHFjJ+37VoFDRs2RKc
	S/pRutEkW232LadilW0LKeqT9UKBOh7idgM/BTqRu7Yd/IeeEq+Jo3uxrSgliHqo2Ivw9VSVeQx
	zDcOZTXKPitHORRaWMiP4Za4qOs6mdVhYsgea8mje4SdHQTfWp+S3SOIjbCyIyyG1a/jK1qf6hL
	Rr8AONuTsJNqT88kRtSctNT8yG2Wt0PUhEsJUsCQ1KuxhA5eMgCk2rxyDnKsVJz//6zVZ
X-Received: by 2002:a17:90b:4e86:b0:3b8:4e7c:ad7c with SMTP id
 98e67ed59e1d1-3b8ba80dae5mr2424124a91.33.1797004070455; Fri, 11 Dec 2026
 07:47:50 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117101845.2523770-1-mic@digikod.net> <20261117101845.2523770-2-mic@digikod.net>
In-Reply-To: <20261117101845.2523770-2-mic@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:47:38 -0500
X-Gm-Features: Aa3M54pSaEM3sO4FW6rFY4WC4yu50Ga0-mLL2htDWfsC3VHvWhGDakFkI5vf2G4
Message-ID: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Serge Hallyn <serge@hallyn.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
>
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
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>  include/linux/lsm_hook_defs.h |  2 ++
>  include/linux/security.h      |  9 +++++++
>  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
>  3 files changed, 58 insertions(+)

My apologies, you had a couple of patchsets in flight with similar
names and when I was clearing out my review queue I mistakenly thought
this was superseeded by the patchset below (based solely on the name).
I'll try to get to this today, this weekend, or early next week.

https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@=
digikod.net

--=20
paul-moore.com
