Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796067097;
	b=SXYaxCaLr/j0s1Bamq0nO6gsf5I5ng8djxyo+dS1mkswxxKJNBmlKpsvJFwbAscX9zLQ
	 ahfGZKhTB/BAyEPJHIKkOCXgbDbGOuR1Udu6ITTd89xGvGnCs5imVm6zXWVl+fTvZmWQA
	 7SGw96D8zzr9Uh749/xfJ8vCRwuAomIZTWJtoalEZm84K2czoHKD9/y7FMLDal7yf4vDL
	 RLdO6YNTk1JjCJrqn7m1OrU6LAYfdp5DMVDDmlRdQ+kGE+/yScO+1BByKM0mkCUBYhWCU
	 B4TLeJ3EFqMHOTwEw1cEqb30l/7XqxJXrfDd8YJhn4J1761tDc87IGi2q6Gzn/EnJsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
	b=CYUyCApjXF7IOIxbS91Zegq/Tfxt5Ufn8ChgeeAut4om3RA5IQxscZWyCQ348a02nYQw
	 905LkOhvfm+XtimEnoMAhJ/rUeSyM1A0pYw7Ebr96oE6AFk5ZYPudrk2Dx4E9jJ/QlvZh
	 64QzwWIS6XbPbUDhttiXC4oR6sS+Azc/NhNuVr+gJHd2V64pJXWqNJzDn8o3ctQjyIi2w
	 kJUQmt/sygTKbZVFIRHlDY6JhoNpJPV1KsHpQBrw6Y1puLMdJw1IJxVFpwoAD1/o2ep63
	 eEJPtDuBAe1EqXooANJ0mzEdVr5eT5+8ZNA2WAABH6fDEWtLrFe4/vnBMdSLD4Jynyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B060606A320
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 19:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B060606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PEuEelGy
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso12919281d50.2
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 11:31:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796067096; cv=none;
        d=google.com; s=arc-20260327;
        b=rftjoHYoQBChbBJH0ad45KgbCUaRzeS8P6oWkvDXIYdiMESVi79BPrF/aTdHLZWdA2
         zbVvW/FDVqGXo5I0FWRA8gMCUQm3wzwNy6pf4m7OBtNL7UFlcVyF2T9xfr5yedtiFrBS
         r3EBTKnZtpoEDhKdzNbeg218+lF+oeGNa+Ihm8QJecEi825KkkzuZwR9NxaKPBNuBhmE
         FqyhPfQ+wnwy/cjaIZ2Zp0gCYdELIgwj4s5RJfFdUCPphJw1gIJaXkjMjGHuHyT3B/1j
         H9/tW+lb5jvTTPmIixpK+AcSvyQHvc2A/VwSjw6LQh4J1Au5DbFxQjYkpQbeTRD9Qby1
         DBJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        fh=lXsp/HUfXo2VYC3+GoqpGDsetdOTWIEm776tlI2DmU8=;
        b=i4HLCIQU/1IMLK+Fbt1uX/ffhfZXQ6A5C+M+ios15Qs15j16b2RCoaCnPNmrMd6gn0
         CO74LFGWCDGQ+pIXeGIg18sGs3fQ6GERUe1lBPy1x/clwXywm0uBZO5oQ2qH3/mMmzLd
         dzebF2kfvzvw+fNVjnuF5Ee3oiZo9S62M7S6CnZrCGNia6bntNS/AZmLWFJArJedJiyX
         4QNuA9vOJnu0PrFSN/Qja5uXuYdhvoMo63gZ/Z6QrLfpAxp2aZ0vUUmPcT/bF6fsUDNA
         O8K+LNEEPQbfE2bnfSFbTCMPozgojmFf9lZslDk28oHVFPhVN/Lk/yKoGuodng0OYnN9
         WNeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796067096; x=1796671896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=PEuEelGyXhdRAar8PDfzmPiPpttUiLyIHdESDupTaUaL5FSCegYgYm2BXuecJnMctm
         19aIV3rP4VzftmgFgClKDsH4WZUzlmNdQgdj4xR8ehwuNNAhdIoEBES162etW3e8+N8f
         X75z/JYcBT6QlRW+LcSjPkKatHc+u8TYj7dqjZ9A/1llGxLN/9jzDbxb2ttnvIpDQxc3
         DyAnJKlxFjB4tk+NtX+j8ayDn+nSSjLA1SDTRfcUA0Pqz8NdjKrvBxKeCtsp4S0YXcKF
         D4q3rkRrj8mLH2ph3PSjS++d0ANH8jzgBRxF5+Tj5uNGlMZUiXOBHxHxRI7yR9MfunPG
         KRMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067096; x=1796671896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pok4aZtiqMkroXERo3yq4Hchelj4HliucfIAG1w+DUo=;
        b=Lp6TI/X4iYp3J4T0EfGA1vB8m8O3/8q43dogtPxqXwwHcJhrFglrpcruEKT61l84z9
         zzzN5PItQ93viqp8j17pUjvJ0NQ0rF7VYjp8Rq0KiUc4ZFw9VfmHZS6W9WAKLZxWq/JZ
         kApA3HWWmTwoIFJjJqh+hqLbmcK4hQj1UiZ9Ns1r78YNsRC+ZhVFCbjqLzZvUqJJ6lz4
         IeDK5t2IM7UOsLjhtT+WpRoiN81oyBvFFiR/OA21bDG5SKGCyG30xv12sDaEMNaRlXSZ
         FV2iuwehQpCLQFVw+hIkwiLgCP+jwLKIbujYxfTAkwnKCMwfbKgnHYzQK6ntwH+i78We
         w2nA==
X-Forwarded-Encrypted: i=1; AL+hErE2sWALvsDY3svoEt443nITdnP4uZL905pAf4+A0Ar4Jr1sc6nXAQug5xU6mOhS1VzbIiM1D6WL@vger.kernel.org
X-Gm-Message-State: APuU4Z8eiS+pZccfNNHAzB6+IIiLLabFC/UpJlY9BkVBtIlBPA5ks4wB
	DjXRqi3dqKnKR4jh4YnXtiUz35CHRXrQM2FASBvlVl2XdkAYt71kTSZ53igAYG6k3o91jiPpKu3
	UDq+DvXrjZ2gP3KCQcKAND6sJNikc6d6l8d82OskB
X-Gm-Gg: AZFdTZer2r4EpeKQ1tF7aU6G5yU5uTEIKGfX+7BT3yBf0dd/+0VXiDC6c8zSXm/eGuV
	5MGxKpVCflPKGvxBEoZtXusK1FblVK4S8ybl4aC76yqluci6v80LL6JPsnODlAg6rN8yZdPxNMh
	VawdZ1p2NogoJwhQ//2voRjDzDPWIQJbgMVMa563YtkTxtw07bHIi5VYdAdwT+yI6xQmnkXF5IF
	7575/XaF0al0hwgtEHK21GmX8bHP+7XNiCFx/SXsRjgFo7XvAlWu9JLkRHMD0RmyxIrslAyGecH
	Sib3k+Gb6EaxlnLBiFKMCq/mnKfGtA1DyuHa5nJGVrWtWcALRHo5ax2rQNfDAJ5xn0Adir5DJHj
	BGHJnyGlOZbYILdqBOhO+0A1bbHF5s0ryrXOU
X-Received: by 2002:a05:690e:1444:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-67df43f279cmr12117246d50.30.1796067096469; Mon, 30 Nov 2026
 11:31:36 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Andy Lutomirski <luto@amacapital.net>
Date: Mon, 30 Nov 2026 11:31:23 -0800
X-Gm-Features: Aa3M54rj6RGojO49SgiXSP_2-zkb2g5ubFsZHJUbtaW9Pa2HF2zEsbJU30zucG0
Message-ID: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
Subject: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com
Cc: Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:39=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> But I really really want to merge CLONE_NO_NNP. But please call it
> CLONE_CLEAR_NNP from the other thread. I merged CLONE_NNP for v7.1 and
> it sets no_new_privs on the child, so CLONE_NO_NNP right next to it is
> going to be confusing.

I agree on the name.

I looked at the code.  I think that the core functionality would be
quite straightforward (like ten minutes total writing the patch and
some more to test it a bit).  But there are two messes:

- apparmor has this thing:

commit 9fcf78cca198600b27c44b4e50f00f8af3927f17
Author: John Johansen <john.johansen@canonical.com>
Date:   Sun Oct 8 18:26:19 2017 -0700

    apparmor: update domain transitions that are subsets of confinement at =
nnp

    Domain transition so far have been largely blocked by no new privs,
    unless the transition has been provably a subset of the previous
    confinement. There was a couple problems with the previous
    implementations,

I'm concerned that the whole mechanism is unsound with CLONE_CLEAR_NNP:

1. ctx->nnp is a single label, but in a CLONE_CLEAR_NNP world it's
possible for a task to set nnp more than once and to have labels that
are not logically subsets of each other at the times of both
enablements.

2. As noted by the comments in the code, it fails to actually capture
the enablement of nnp -- it captures the first exec after enabling
nnp.  But one could set nnp, then set a malicious seccomp policy, then
CLONE_CLEAR_NNP, and then exec and change labels, thus compromising
the new label (but only scoped to a new userns).

I'm honestly not convinced that #1 is an actual problem.  #2 is,
although it's arguably a fixable bug in the code.

One solution to both would be to disallow CLONE_CLEAR_NNP by an
apparmor-confined task.  Maybe this is a good enough solution to make
CLONE_CLEAR_NNP useful.


selinux: The logic seems to all be in check_nnp_nosuid and its call
sites in selinux_bprm_creds_for_exec.  This has a similar issue to
apparmor's but without the exec complication.  A malicious confined
task can set nnp, set a malicious seccomp policy, unshare and clear
nnp, and then compromise a label where the policy did not intend to
grant permission to transition to that label under nnp conditions.


The problem is that my proposed apparmor solution doesn't apply
cleanly to selinux, as there is no kernel-level concept of an
"unconfined" domain as far as I know.  There is a "permissive" domain,
but I don't think existing policies use it for the unconfined domain.


Anyway, here's a concrete proposal:

We add a new LSM hook clear_nnp.  The logic that one may only use it
when unsharing userns goes outside LSM (because there is nothing in
the hook that indicates that userns is being unshared, so it can't go
in commoncap).  Apparmor implements it by only allowing unconfined
tasks to do it (and apparmor devs are welcome to change this policy if
it becomes useful).  selinux adds an actual new policy
PROCESS2__CLEAR_NNP.

Open question for selinux experts: does this need a policycap at all
or is the handle_unknown mechanism adequate? Should the existing
selinux_policycap_nnp_nosuid_transition be checked?

--Andy
