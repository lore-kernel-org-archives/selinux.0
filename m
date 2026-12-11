Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004493;
	b=XSZYICcotBqKiUFSNBJM23tEGOqjrGbEfmtpeB9eeVzxQYPtO3bzZKsaUZHwmotH1MfV
	 exru1wudIow0CGOgrClzjVjGSQB+Sb2XRSRy08Vc71/Opm9lQjTm+1ekTHwtVdP+DFb8R
	 sMrAb2TJc35sku7VAxcoBh1+ffleXdsXFpBRlLZlePO8U+5FuVhyOYCZPQVDa8qqeLKQk
	 aspAxf2AE+nQFb61YYHCu6AX6IBL2Rm2giu6GiU4OuQIWRCavelyHW9t6ML9URb+/cwYY
	 QtJ6cTv/YtDT2BS7u7qQGc2d0wK7BfGtssJvtnH/mRq+yj+5JpB9/UYJmCP3MIKKxxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
	b=ifJfkQtqkf3g+XkpL+7lX0C01EFzh5uUMpinLiSlQhs0uNP0vU4trLjGR7K4Nk/t4m2N
	 gkVFA5ccxtoMdLBy8ZbkXOxhurzGeaR4Acu0DefmGS6Zr2kFVGr+Qe4tvbBmTAflRZ+FA
	 q6gRsAPWbUnpMuHbT9rhu1NO5j0ryYueW57icB9yZ22tFPWEazhSY2SrDAmSVv4eD23ku
	 PRaeLya75oZNUnDdetLLQgUO+jdtbTsh1ZTpC7REkVeg0KxfuhfWpdJW4EAE59E2SThCR
	 nxGDNGtvG2176FFjdqM1zVb6t6QeipNy92UMGXr0dBdXEmrX7TQT486d9axkpKcG49Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53D9606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f402a5e13bso8555665ad.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 07:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004492; cv=none;
        d=google.com; s=arc-20260327;
        b=XjLa4NBE9ppWk3IuW+vKQivxzwj7E+kCK13sABCc18NLEppYHudpYJ4T04anD7IfH5
         +lbSYm80MFI3QSEA6wb1jznQKuvhRB9GBdMFV2dmiyuGVwIe8in9Kv9fq29XUEk9h14x
         lfmlH+ilxYVaq1OXgTXtuaBUJ8m9mmyqTdxmC9q2Cfqokl05Lx334EaTI6sRK5wvzSrL
         HFYtv/5k6DOiLtt2eTdmb3sHNWZbvDFmCEulrT7V/OXsPLTvyjmtzpta6ZIXh/jXfUks
         txRxM7ZGLofD/jOqs7ZJQ6OQAJt/EnJTz/MPUYd3T/RDU51Mf2hjOUPCX4hy0Q3/ybJ+
         eu+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        fh=540VZsrBUviQbF6vOCHyWoN21bl/Fr+2vZ+Yg0P28Zw=;
        b=aP0y4XvoVFZgodhsCG+dpOK8GrAonI/FNC0ndihpVuS8Z1/CPwA9moXU09TekteezG
         xvQezVAYec+CexOzWKcenwxgbDQTLqJ/K38lIB3AbIyI3dEEShxxuecCj+JjHsBARy1N
         pS8WsVjg/O7MlCkHy/kSyQARkbOCmmHnyx9KdE910yeUpzG0Xe+RwpM2hIpTEo5uQUEq
         2TjGOMSby0fT7OkPIU26PdKJKh0+4PxWJ5iLVWYo9KAbv3zBtXpuAysSTIpeDsnTkJwe
         OjvT4hesdBMA5ovwWU49Rd2mcLi32UXW9DIdkaojsvWosZkAX/bOGx5SZbxxv+tAHe1A
         cWUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004492; x=1797609292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=H5XszBH1pIaE6Xl56U4HUIcoGNvtPrb8nVQckIkKqkCXL2JSc7nX1maLgZI6MCAJ2k
         dhBnjNkCaolw72wn/O9tCfVFwPDFOD6VLaG1qeQUFFBXWxENsDjVpLsJCRRRr+Ulg7DY
         mbkZjvc2e2UR+UGxyfiADkfn+dJHfAsRvk0GaCI5b4xQRK7LTRJwNB4Lz8zh6UXAE1il
         h3tTveFrGSHET5dDLq53X4sKaJtxl9hoJ2kUc66R9xU0mWA0NQypw3hP07Z1ovB+evor
         UkLjQ9HU1KC0+FKzW6jswElQbiOhPHK4jyjB82ScVA5Drh/5vCmwHHKTGrTRSwX24pxh
         aU1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004492; x=1797609292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=i7jn2okyGQdHQY84G6Ex5wm+J/pz9of0zUP15oJiX+18xAPexTrBmWKPUimwUgvV6L
         U0m0zmbnr7pusWZfQI0NUoFVr+pzLq0Ys5evBQEpkM9qn+yxt9+uoskvWhMnwC439xN6
         T1XEcLwatl8mQ6W+df5KY1GGq+yaLF1AwPjef7ckbAU2B3VOTNXwXV5ywVzCbhfKtJAm
         DASCRNktbc+sTBcuuQaXiIDLvQAvDv5TzTRFzlamKlN6YFd7BSZrQChl15WxqNBi8uND
         xDLBLC16XjDyeHPaMR34mIGXAZ4Nuu5RnUtYQh5U1oabNwaX6aNo7tVMCoA01+wkHnFD
         NLUQ==
X-Forwarded-Encrypted: i=1; AL+hErFNAvx1hnJxDXcyXsOkgw9xh1m4CZbogdQiulnvJy4OLaTxhhSwRlgUe18MFuWP/N/OQhywABy0@vger.kernel.org
X-Gm-Message-State: AB4q+uHa6VJAheV3QlrQwGe1QYP1foPnUPukAOGatfockm4mPHROt8GA
	zGIkShKLTQR0iSaXNj6mqc+wkbgtosS7a09sKqoRz3/x9tJnpM6buEJmn0Zukuqfb4itIsv8/hn
	1hF6QhiehWoPdy43ogJCeCmNWybLnMz+ZGw1lhElu
X-Gm-Gg: AZFdTZc5Cc2rjOejA1Lxu3YYz7Kj5rEQxFJJ7ttg5kIPgWwSrD9QzWO2RtrBJ9xwONN
	Qp+7m2Xb6r5J/o7kEOnnaaKZLWdA4Q3px0QWYl9fBD0IB13qcS4Y+PCnW4y7dPSjCXYJ2G3mJ7h
	w/I+ER1Na0XvfC1Yw+B7BptOUtLixPHW1GB2DJvc+zUobxRCQMMZvL+gS/tP5xZzbM5cN5+IZ90
	jfugPDLoRUlQJT6bsaf+wWQ6CDSGHbsVXislJwcQ5siMdlCkT8n0UxhXpMt1a+ezpBvAhG4VTmT
	NUwZFdk57E1nl6o2g6JNbna8StnKlOjC6G9sIskiC2XHxoF7z6UhiZHoV/+8Hhp2bhPnOfgefoH
	/JvWDMz8rh/TCY7bGmTitiG5tWMXZb0AhbDWURwPx+5QXtygLx07c/A==
X-Received: by 2002:a17:903:b50:b0:2cc:6018:f030 with SMTP id
 d9443c01a7336-2f47b7e70fdmr32007015ad.14.1797004492208; Fri, 11 Dec 2026
 07:54:52 -0800 (PST)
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
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
In-Reply-To: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:54:39 -0500
X-Gm-Features: Aa3M54rB_kE_K3_y6EvehvWy0w_IstiAc4Myjs2YnGeI-XM7763lmFwU6JNddMA
Message-ID: <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.com> w=
rote:
> On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@dig=
ikod.net> wrote:
> >
> > AppArmor, Smack and SELinux check the capabilities that guard their own
> > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > internal check.  They use cap_capable() instead of capable() on purpose=
:
> > other stacked LSMs should not have to authorize these capabilities,
> > which may mean something else for their security model.  This also hide=
s
> > these capability uses from LSMs that restrict capability use in general=
:
> > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > from managing AppArmor policy.
> >
> > Add security_capable_lsm() for these checks, and a capable_lsm hook tha=
t
> > it calls after cap_capable().  Only LSMs that implement this new hook
> > see these checks, so LSMs that only implement the capable hook are stil=
l
> > not asked about another LSM's policy, and the calling LSM's own capable
> > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > the capability guards, so that BPF LSM programs can tell these checks
> > apart, and so that an LSM calling the helper can recognize its own
> > checks.  Landlock implements this hook in the next commit.
> >
> > The new hook changes nothing for current users of the capable hook, and
> > only adds a new BPF LSM attach point.  Calling every capable hook excep=
t
> > the caller's would not keep this property: BPF LSM programs attached to
> > the capable hook would start seeing, and could deny, these checks after
> > a kernel update, and the other MAC LSMs would be asked about another
> > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > the same effect on BPF LSM programs, and would require every MAC LSM to
> > explicitly ignore the flagged checks.
> >
> > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > Cc: John Johansen <john.johansen@canonical.com>
> > Cc: KP Singh <kpsingh@kernel.org>
> > Cc: Matt Bobrowski <matt@bobrowski.net>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Serge Hallyn <serge@hallyn.com>
> > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > ---
> >  include/linux/lsm_hook_defs.h |  2 ++
> >  include/linux/security.h      |  9 +++++++
> >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> >  3 files changed, 58 insertions(+)
>
> My apologies, you had a couple of patchsets in flight with similar
> names and when I was clearing out my review queue I mistakenly thought
> this was superseeded by the patchset below (based solely on the name).
> I'll try to get to this today, this weekend, or early next week.
>
> https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mi=
c@digikod.net

I'm quickly skimming the code and descriptions and I thought I would
put this out for a quick sanity check: this patchset allows any LSM
that registers a security_capable_lsm() to enforce policy on other
LSMs when those LSMs call security_capable_lsm()?  Is that correct?

--=20
paul-moore.com
