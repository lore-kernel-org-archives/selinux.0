Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797876452;
	b=pvfMpjdT9QH0hOSgXOOXmjUViGibkgstBIViKalIa088NMm9dihSARDcf7zQSA7Uu6iE
	 lmNEtymlNOBF5MMGQxGr/Bv/0lixJpZjC6R7zeMZOxkyCsbMyvQntrPl9lv0lC1luS0Sq
	 WGTnPf3k3xBKKwBGICwrV1SZsHYTAzfDlpCemKfExwBUEstw3RmmOdjtpDu6BHSslRMfk
	 ADHKcmblJstvTJYerX6GpREoTRdE3JOoK+99OMbBuZg7OwSpH2jbWAiIEnqqIi27dclQz
	 +abXPaTRsVg2S6qcYc1ShxLBtEIhFq/YTcTTmodYGSgDdTu2WSD0UpP0QJeqJTCjHDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
	b=Sk1CI32vNsv/Mc3euceCaAx+GZHGBpZgNcRtDVcotjOrRc+MFCoF4SOcTaSitITGJV/V
	 HNP5tcxkm8IfN+d7p/y8t+FqrU677EvQFDVrmkzbT6wEDpUYvWRA9KDlha+m5pagd4fDO
	 bhAaIYleYL27su/vzLCRT/C6DHH0938TkPmzWm2kdHQtTcSXRF3GvEIkv0KXlHWHfUFcn
	 Guk3uiRVH/Olo15LSFtNZS3xmytEbMgP0yBGjYrlzm1F5qlTr/i6pf0NN864FC0YGRgkz
	 9KC231mYCJ51AdFW+sQFaxacV6qR0IPmoQ7o69nAV+/NkxUatm98sK8Ut2LRRiXZg3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Lah3CNTj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F80606A671
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 18:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F80606A671
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Lah3CNTj
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so3514841a12.1
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 10:07:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876451; cv=none;
        d=google.com; s=arc-20260327;
        b=kIiWr0mUbFa5QEkMP/DijqZigyf2gPsKL6i32fy6eT380gCPj6yUo4H+93wBJNupso
         sx3LtoPs4jiGnlAjA77h6yajXjq/VRu8/RsyWQ2Xi+DML2SBSII9lC1SFo5911lvJ9bg
         cVdsxNfpWCpGPssIvMLI6sfDe4Nz/vZiSeBcZ8/am1bM+5sJpSZeGiNrJzNKU683r1N3
         7uS4ZyGeUCmmMVkEI7+VAwHJyMLM2EOer52Fi6ffVaXYg0XpVQ93MPPYiE68lzo1NtfG
         ZA14xXBzYVOdWwYcSrbbeRiIG52VIQeo+TIcX2vcCmHX7rAyuo596fvq9S92ArZCbl2G
         tzIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        fh=XpLPJkW4DSXt6q/ZaQcSCSy663XUMwwG1ScvoMEiEaY=;
        b=U8uohWuFgMc5MbLbW0one5teXeYWO+7UCDYd311Arg3L8AHxBV8Hn+nAdHtgdzm7hY
         vjnujGHxfbF10QK3rUySU+vbwUWfVI+rGyM2jwWZRmZPDnHYcY2UaHv0J6/XTX7FRYYi
         IUoXZK3KWKnDJNYZXbTrz1vaiiYXYPvkTMs/QNZsmftR5NAl6Z84rma/69LSwMuelKPc
         NlSIw8Re9n3Rr9vxpJbpjJebL5mOOaIWvTUo9yhykm7mZ/wbk/63GDOIS9enKajMaqOv
         AfcO+pIyWibV6+GUc8yqSxGYHeBea8UXX+jJgAF9szkc+ZrTXaldEfHHCNDb2+K5kXqF
         jJ1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797876451; x=1798481251; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        b=Lah3CNTju1njVk5Otkz2Z7EEukBG0UBip9W4c/8DycwmaEXlNAbHBNmvql9On4iKHo
         rXA01VZ4mRSguMmYEQOxIHkvkjlnxU4au2uM26NjW+8Hbyx4yDTeFDXfGjfjffkOnIsd
         AxTdCPYR6YVky8QwmcYBR06oNbZwZ6VY0fxw1RmCW700ObIid44HpJnE0f23636MkP7+
         Duek/qkr1adAjFM4PD7mNuHJjXH4LvncR9R9GKfYELglUSGNpkvzcoDDO9/rzYK5+27G
         kUEclB7libs0UKGVv8M4j/J8ilr5YSGArR0YKqGBbnLB0/CNQbVqBi++4IpiuxLMWTwB
         l/yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876451; x=1798481251;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R0GwK5la2jaanSiXltikBC7Eu24PaM0iBXw5/CSjFhw=;
        b=1Eigc6rRNC3ZR80ClUHg+vdQYaLfyLipRFjPQUwYx0VgZeGnN1x47Zi1sVE3PHrDi5
         JqiBeGBzMzBqostG977zgYKieJTD6IoNh+uxDihLSRo1Grir2AqcwPl6lkv/AbRychsN
         GGBMEVM3cfLsKJP5j8kzxK6bBgaryxcRaGe5oSr5otgVaLBS9KlIjZYr9AWYq66Eimpn
         bCdoP7+TtlZYzT9z6+9lbYPfoGfYyHKku00G4ZYawkouRC4NcWKCpENBIFd8zJNgKfzJ
         YBbDcw/I3oLEzfKZ6ZaJ2TUeHCHT+1F81EELzlNOAqlOcJaFv+4ls/5XNlGYSknSo50i
         QFWA==
X-Forwarded-Encrypted: i=1; AL+hErHCluDIJLK58sWRKYgL/amrjtxG/zI38mhQ7rSpiDDHEf5wjGOhR78N8Nqz76gjZAIj+ps5haFx@vger.kernel.org
X-Gm-Message-State: AB4q+uFjirOJKiTYK6v3k2RGRHultMAAzSc7IdAgO0Womjy8LmmFVwGk
	7mhPqTAq04Sexih6SSPUpOt0Kq9WwObCgsNqwTFgUFeZTJLLrR1412CseVFfL4p6h4Eeg/7N/xt
	AIMDGNzGw6TRJJTZ71AMy5WfNlJXqZ69A6LacDYoH
X-Gm-Gg: AZFdTZfD712u9njotWeSPN3eEHnnR7HGQRFIATr4N7LvLj4URWIbcLHG7TYPE6CHk2/
	KaSe6khRE/hdmGQF8kkl6k+HzfySgBiWOoZkL1Wf28v4Pnw48CKwO77uRWCA2Oq2K+dtROBxI85
	xCsWpnJp3WKt59tFWvKVcxOssZwiq8d0PAZSIh+8FVj0OOsNo7oa8BZ7rEFm7HuDsedZOLhXjuK
	K0BVR0L9aV/YqYY9VB76eQKJkhPMrqh43rYQG2N26ASiNCmJrcU3+a22SQxzbFz0V/Unl37+tZM
	odl8QNzYNOXD32Cw8wpVrw7YyNnuQzIk1IlSAyko1reY3qHBfjx05oCD6wxsbzZVUmZJ/82f3Vf
	UVPe3rcOMJimHrFT7GqSdpUNt8+kaxVdUsDaGCgKTHxQAapPWH6wJh4itKZquiK6D675x4Urz61
	/UTg1bjYhQuyYuN8M6rjYSys3UTtgPMxQARD8dQw1zbI7caLMWH8lDQqthpaW/Mu2pJ/+ASgA=
X-Received: by 2002:a17:90b:3d84:b0:3b5:29e:11a8 with SMTP id
 98e67ed59e1d1-3b9b654291fmr5516636a91.8.1797876450607; Mon, 21 Dec 2026
 10:07:30 -0800 (PST)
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
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
 <axwoL9x/q2WJSkvN@hallyn.com> <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
 <20261219.phepheiYa2ih@digikod.net> <CAHC9VhQz0q5i_hBAmsc7V4Pn92wnsaR7LBZfCgVAaUHyWad57A@mail.gmail.com>
 <20261221.Gie0aere7fiz@digikod.net>
In-Reply-To: <20261221.Gie0aere7fiz@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Mon, 21 Dec 2026 13:07:17 -0500
X-Gm-Features: Aa3M54rPldlTaDnYm_g3YtjDtZM35pkPeKwEb-YAdJvsmyWHN5cPdhLlqh_FcLg
Message-ID: <CAHC9VhTQ9kW=x0aW21nBO-ARHD28Lq+bQdUk_q7AA=w=aMzzYw@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 9:34=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
> On Sun, Dec 20, 2026 at 12:23:14PM -0500, Paul Moore wrote:
> > On Sat, Dec 19, 2026 at 5:34=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@d=
igikod.net> wrote:
> > > On Sun, Dec 13, 2026 at 10:14:05PM -0500, Paul Moore wrote:
> > > > On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hal=
lyn.com> wrote:
> > > > > On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > > > > > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-=
moore.com> wrote:
> > > > > > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=
=BCn <mic@digikod.net> wrote:
> > > > > > > >
> > > > > > > > AppArmor, Smack and SELinux check the capabilities that gua=
rd their own
> > > > > > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PT=
RACE for
> > > > > > > > Smack's ptrace rule) with cap_capable(), usually followed b=
y their own
> > > > > > > > internal check.  They use cap_capable() instead of capable(=
) on purpose:
> > > > > > > > other stacked LSMs should not have to authorize these capab=
ilities,
> > > > > > > > which may mean something else for their security model.  Th=
is also hides
> > > > > > > > these capability uses from LSMs that restrict capability us=
e in general:
> > > > > > > > a Landlock domain that denies CAP_MAC_ADMIN does not preven=
t a process
> > > > > > > > from managing AppArmor policy.
> > > > > > > >
> > > > > > > > Add security_capable_lsm() for these checks, and a capable_=
lsm hook that
> > > > > > > > it calls after cap_capable().  Only LSMs that implement thi=
s new hook
> > > > > > > > see these checks, so LSMs that only implement the capable h=
ook are still
> > > > > > > > not asked about another LSM's policy, and the calling LSM's=
 own capable
> > > > > > > > hook is not called.  The hook gets the LSM_ID_* of the LSM =
whose policy
> > > > > > > > the capability guards, so that BPF LSM programs can tell th=
ese checks
> > > > > > > > apart, and so that an LSM calling the helper can recognize =
its own
> > > > > > > > checks.  Landlock implements this hook in the next commit.
> > > > > > > >
> > > > > > > > The new hook changes nothing for current users of the capab=
le hook, and
> > > > > > > > only adds a new BPF LSM attach point.  Calling every capabl=
e hook except
> > > > > > > > the caller's would not keep this property: BPF LSM programs=
 attached to
> > > > > > > > the capable hook would start seeing, and could deny, these =
checks after
> > > > > > > > a kernel update, and the other MAC LSMs would be asked abou=
t another
> > > > > > > > LSM's policy again.  A new CAP_OPT_* flag for these checks =
would have
> > > > > > > > the same effect on BPF LSM programs, and would require ever=
y MAC LSM to
> > > > > > > > explicitly ignore the flagged checks.
> > > > > > > >
> > > > > > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > > > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > > > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > > > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > > > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > > > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > > > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > > > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > > > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > > > > > ---
> > > > > > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > > > > > >  include/linux/security.h      |  9 +++++++
> > > > > > > >  security/security.c           | 47 +++++++++++++++++++++++=
++++++++++++
> > > > > > > >  3 files changed, 58 insertions(+)
> > > > > > >
> > > > > > > My apologies, you had a couple of patchsets in flight with si=
milar
> > > > > > > names and when I was clearing out my review queue I mistakenl=
y thought
> > > > > > > this was superseeded by the patchset below (based solely on t=
he name).
> > > > > > > I'll try to get to this today, this weekend, or early next we=
ek.
> > > > > > >
> > > > > > > https://lore.kernel.org/linux-security-module/20261118145217.=
2551053-1-mic@digikod.net
> > > > > >
> > > > > > I'm quickly skimming the code and descriptions and I thought I =
would
> > > > > > put this out for a quick sanity check: this patchset allows any=
 LSM
> > > > > > that registers a security_capable_lsm() to enforce policy on ot=
her
> > > > > > LSMs when those LSMs call security_capable_lsm()?  Is that corr=
ect?
> > > > >
> > > > > Yes.
> > > > >
> > > > > I was wondering whether there would be objections on those ground=
s.  But
> > > > > it's what landmark needs (well, wants).
> > > >
> > > > Yeah, to be honest I'm kinda surprised this was even proposed, but =
I
> > > > guess it doesn't hurt to toss an idea out to see if there is any
> > > > interest.  However, in this particular case I'm not convinced the n=
ew
> > > > security_capable_lsm() hook has much value as it is currently
> > > > implemented (patch 1/6), and I don't want to change the CAP_MAC_ADM=
IN
> > > > behavior in SELinux at this moment (patch 5/6).
> > > >
> > > > Looking at patch 1/6 and patch 2/6, we see that security_capable_ls=
m()
> > > > is being introduced as a way of enforcing a capability check on a
> > > > specific LSM.  Unfortunately, the only LSM to register a callback i=
n
> > > > this patchset is Landlock, and it ignores the LSM parameter, removi=
ng
> > > > the only thing that makes this hook unique, effectively turning thi=
s
> > > > into another security_capable() hook.  This is not a very convincin=
g
> > > > argument for the new hook.
> > >
> > > The reason for the separate hook is to preserve what the existing
> > > capable hook sees. These call sites deliberately use cap_capable() so
> > > that existing capable consumers aren't asked to authorize capability
> > > checks that guard another LSM's policy. Changing the call sites to
> > > security_capable() would expose these checks to those consumers,
> > > including existing BPF LSM programs. The separate hook keeps the
> > > commoncap check and lets interested consumers opt in.
> > >
> > > Landlock applies the same restriction in both hooks, but the distinct=
ion
> > > is which consumers are called, not how Landlock decides. Landlock
> > > doesn't need the LSM ID, and I'd leave it out unless there's a concre=
te
> > > use for it.
> >
> > There is no practical distinction in this patchset, and the argument
> > that this new hook is different from the existing security_capable()
> > hook simply because no other LSMs (currently) provide a callback
> > implementation is tenuous at best.
>
> Does that mean that you're ok to just use the security_capable() hook?

Please re-read my response from December 13th where I said the following:

"If Landlock wants to enforce [spello fixed] capability restrictions
on other LSMs, LSMs that have explicitly avoided this in the past, I
think Landlock first needs to convince those other LSMs to use
security_capable()."

> How would current LSMs handle their own capability checks?

That is up to the individual LSMs.

> > > > Even if Landlock incorporated the specified LSM into the capability
> > > > check, I'm not convinced this is a good idea, or even in keeping wi=
th
> > > > the basic concept of capabilities.  If Landlock wants to enfoce
> > > > capability restrictions on other LSMs, LSMs that have explicitly
> > > > avoided this in the past, I think Landlock first needs to convince
> > > > those other LSMs to use security_capable().
> > >
> > > Wherever the kernel checks a task's capability to authorize an
> > > operation, that check should be subject to LSM mediation. That includ=
es
> > > checks made by SELinux. A direct call to cap_capable() checks the
> > > capability without invoking the LSM capability hooks, so other stacke=
d
> > > LSMs cannot deny that capability use at this call site.
> > >
> > > In the SELinux case, Landlock would enforce the task's restriction on
> > > using CAP_MAC_ADMIN, not decide what a security context means or
> > > whether SELinux policy allows the operation. SELinux would still make
> > > its own policy decision. I'd keep SELinux in scope for the design
> > > discussion: the goal is to mediate the task's use of the capability
> > > without changing what existing capable consumers see or how SELinux
> > > makes its own policy decision.
> >
> > As I mentioned in my last response, I see no reason to change the
> > existing SELinux behavior.
>
> Do you think SELinux is special wrt capability checks?

I think every LSM is allowed its own security model.

> Why do you think SELinux behavior would be changed with this series?

I read the patchset.

--=20
paul-moore.com
