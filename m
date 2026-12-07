Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796665482;
	b=nf4dz2VoiEH6VuAXJ4VqsXEdzYzaW2cDeGnwaewb2ZpAbfmZitfTrhyFcYJK2MaLuWTr
	 ZND0fcqpzE6kro/cVUzRFaWmqGqqwpgU7HrnhsuINwCxUK0X9cjI847V2mgZI3sVqEG0r
	 0Mk897J8507AnfdjTHpJdOm+trQT/OqyOX7brLSzUxXgpuE1JBIusQB67EzbjmqkDd+Dt
	 umdfDpkHxSG3QVwClka+rawkqqv0hf+DHwL/secOCDCA6iT8KsVxpczt7xBiclVPmLoK7
	 Bl4yn7UCDKGrlA+bRzc6PFL3j2hymaID0fi+c6g1ylpZ9sxtHG0Rim/S2IxRzC+ShDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=925c6cbYG9cJwvAU/xzvi4mNvME1k8XjyFRnotXO+rc=;
	b=iEkX6xYP30lwTmRUXiQRf/SM5VAvWXm8bC7glh9IVYP4SpdyC/PU1AwO3ixPPtKYec8I
	 XjM3xJ3I8tD46iIfPO4n6oeT+ICbg3YzLmfc6zP2jb26aTFhIXUGO0GRdqQjXyavaasBU
	 uIHvj3uO6KjtId9Z8MxMDxF2xDv20i7Dwm7oTlfvHR9qC8Zb5oof3K9u52ZPw1V5A+zQm
	 Hj80nMWZI4nez+o4Y92aD1NIv0QPZ/BhtR6yrwy5MFdFbsqxfzYHLgNoDEgDT+SrtklXF
	 s453T+tKeOWPEHfX7fy7zeE655mOTbkm80znLl2JCIX+YWnNpYVxCrwlLen/5gcRX1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uixMCRg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2714B606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2714B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0uixMCRg
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db0791748so3746746d50.1
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:44:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796665481; cv=none;
        d=google.com; s=arc-20260327;
        b=GIsVoIaE2ouhddlWJVKm3SDxrGQxa1dKhvCY+qGe5pngZ2q55qg3zyB29OG5oAqIzj
         ffAjpKxRV7npzoKkTd43+UbYNyvp2/e+1LIggCQaBypGA/hSivCpETwmEZdIpMsEeEQ1
         DRhygm2u9BKcuzRAwfhU/ajoi1kwyjVLszuQMJvgJYDQZDtZ3r8DdvCa35yNXs4bkqpm
         ls5ZPer1yIy7pIQvm/6R+Wt0y8UKiRCxLgvwqTeVS4Hct0ShXh7kz8MtW0Z5ZV6QWlDU
         QxGZIJs2nFvnkZRKthAsDIMVTTy9q6szKKqj06EKrvkPL+8piLil0Z/BwUMvyOX1mO26
         LM+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=925c6cbYG9cJwvAU/xzvi4mNvME1k8XjyFRnotXO+rc=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=MgrIzkX6TcgwX85uOOHx7s98WFxyTwTf++lOWzEA58lCu7QCYgICxNYjpfZzmBJSkY
         b8yao7hCrv535TQXqJ0EmeiRLGPEzZrb098URvEJHyirNdRwIktKvStw64kWZdEZZEv2
         KxK9jnxC8SGnZzrRa6cmnMrhK/2IOHh7KizXR/DRJMLdB00nJBUCmJPJVDKUUA/tmLAs
         kFsLvrXSpx6XYqSXsM5jtKSomwwWeR/vrgnQoMlDeEM/We7Y5sn1qxHrNhesuV1I22zT
         wBOkS3WP4SYsBlg2KxynJgSg5Y2clKKpyd+Pw+cs0tnW/IQvVS2VnYS7hcvGLYLCGRMT
         ZGkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665481; x=1797270281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=925c6cbYG9cJwvAU/xzvi4mNvME1k8XjyFRnotXO+rc=;
        b=0uixMCRghAKFuiZDJPwgUm96mmglzHXnfVKJOXdOa8KkolKp8TBOr9GLNbjXxy1FBF
         SxXCwGs9lRvOu5C8QNT4q5Q8kGQIG2lgjCtTMImsNCJXe2mmhpiLJdP2Grke4Nyr8E6C
         9jCHnlAEo98HGHkLbhVY1YBXVCLa4dGh+3JOfsSB9OaywYgadHbVzGEIt64OQWpVq5zz
         sNIO+8mkiG85WX6O2bth3X/knzdJGy+Viz32YciH+UdqD5SVgPjLnX1ztSrvW34IYRh2
         Exeki57UYcAqyBq+uOKsy5qGmZayYT+MIVoj3aKqlaq+RgcCRlIiDMl7Sv/xV1ZFHOFk
         1SQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665481; x=1797270281;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=925c6cbYG9cJwvAU/xzvi4mNvME1k8XjyFRnotXO+rc=;
        b=gkQ0m1YTCKnrKHirxpm3948XZYw3CUssUcPlQgUMDKLUfn40F3vtgbYt1aChyIu4Rc
         WJUX8XyZ48KFA/8uhQ+PkVdAJZLbZjNgJ6BqzWPfVek3AlzZPaEwiQ6o6OJZ4uNxDTWn
         0QOnN6SPjbyKqINSSrSztfGYcfXD2ByJqdpMfpT4Hn0FjDoaXS0N67ebF3dHe4QsooeB
         pkPiWO5kORvNoAHFhc7Y79QHMl9XIRUYWqorZpMqUwC5DkDscDYNTRtDhdUIiHxQaC5f
         Mk2QcGMneAJRC0+hfxgsUxdJP1SM2VY2k51TWexZLap1EX/7HEl66ML1OvU/PkBwGsTi
         ymRA==
X-Gm-Message-State: AB4q+uEKt82mloMOZ/PJ4dH0fZCdsxd+VU8nNu7WZnjgw+DKbtYwV1V1
	PGAEUo0xTQiyw+1Be4Ou0+EqhHdbRC616/TTYqCsh32DO2xWBSJYxelm7rhyb2uwYrJ2grDLqYR
	vSH2j2o+DNIqfdDKF0SG2+zsWeCR5D9dcsT0l
X-Gm-Gg: AZFdTZd1GaWoTE3gLVpF1+TeyeBJyHWzMvTljQDyZNsKNil88iZoY1spY6HDNz1P/K0
	YBrIQs1IcS1ygsKs6Ul8SLJRhqSwXmhlUvYL5o8nbrvBT23WBpXqFxopuEGz4sLZ9ewOrbt2vzE
	3iq1dFfH6tmlZmzHxCSEnHzz2joSN2bVMYjggBbg4aYj6D68Ia1+TSAYVWNu0rkw1EeQgMDwh/4
	YzNMubGlJtuaTy60ouCl0N1o5M/b156ji3emgyj5r3j2+Av4q9k143tcjGdZEpjOSDhjF2IsY2F
	l246i4IUmAdPbgWa2+VST/fMestaQIQf7AO+7yxo3w5g57enBocaocYC8et7DBOJagDI0EZ+BrO
	nPutTuMSdytbFHwwawSExcF9W5XuHwZtU2bjGvzMcmEIKs0KgOB3ub++v0uNtUTQ6Vh8yLuXmdk
	tIDEuHtJf5kkSsdLIZL6EXWpOsnPYOWXje3EKcwwF6DjF0kLYR2jmJLBPPBA==
X-Received: by 2002:a05:690e:4105:b0:67d:c045:d0c0 with SMTP id
 956f58d0204a3-67f6ec5a4d4mr5433559d50.28.1796665481252; Mon, 07 Dec 2026
 09:44:41 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207023744.597805-1-tweek@google.com> <20261207023744.597805-3-tweek@google.com>
In-Reply-To: <20261207023744.597805-3-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 12:44:30 -0500
X-Gm-Features: Aa3M54pY3CgL1NotOOgrbyqvpV2Op8jaMJZOW1ABWJP8wJJ-uQp4v6kWbc_kRIM
Message-ID: <CAEjxPJ5-b5rSwV9Ge7HQJ3f=uBvu+RR7xSX_Hf8c+Nf7R4YOnA@mail.gmail.com>
Subject: Re: [PATCH userspace v2 2/2] checkpolicy: warn on negative-only type sets
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 9:38=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@google=
.com> wrote:
>
> Policy authors sometimes write "{ -foo }" expecting set complement
> ("~foo"), when in fact "-" is set subtraction from the positive set in
> the same expression.  Without any positive types (and without "*"),
> "{ -foo }" evaluates to the empty set and "~{ -foo }" evaluates to all
> types, silently turning rules such as "neverallow { -foo } ..." into
> no-ops.
>
> Emit a warning via yywarn() when a parsed type set has an empty positive
> set, a non-empty negative set, and does not have TYPE_STAR set.  Using
> yywarn() avoids breaking existing policies on upgrade while still
> failing strict builds that pass -E / --werror.
>
> Because the check inspects the parsed type_set_t bitmaps before
> expansion and takes the rule's self/notself flags into account on target
> type sets, standard cases that are non-empty or legitimately expand to
> an empty set are unaffected:
> - Target sets containing "self" or "-self" (e.g. "{ self -foo }",
>   "{ -self -foo }", "~{ self -foo }", "{ -self }", and "~self"), where
>   self/notself is recorded in the rule flags rather than ttypes.types.
> - Empty attributes (e.g. "{ empty_attr -foo }"), where the positive set
>   contains the attribute symbol and types may be associated in other
>   files or modules.
> - Self-canceling sets (e.g. "{ foo -foo }" or "{ attr -foo }" when attr
>   only contains foo), which can occur via macro expansion and already
>   have identical empty semantics in expand.c and module_to_cil.c.
>
> Add a regression test script covering AV rules, extended permission
> rules, transition rules, role-types statements, checkmodule -m, and
> valid set-subtraction/complement controls (including self/notself
> target sets, empty attributes, and self-canceling sets).
>
> Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
> ---
>
> diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
> index 349cd355..b99666ea 100644
> --- a/checkpolicy/policy_define.c
> +++ b/checkpolicy/policy_define.c
> @@ -3092,6 +3113,7 @@ int define_role_types(void)
>                 if (set_types(&role->types, id, &add, 0))
>                         return -1;
>         }
> +       check_type_set(&role->types, 0);

There is still a false positive here: role->types accumulates across
statements. For example:

    role r;
    role r types { -prime_t };
    role r types { anchor_t prime_t };

With -E this fails ("type set has no positive types"). Swap the two
role-types statements and -E succeeds. Without -E the two inputs
produce identical policies; both decompile to r having only anchor_t.
Neither completed role set is empty.

Please diagnose the completed role set rather than its partial value
at this call site or leave accumulated role declarations out of the
warning. Please add both orders alongside the existing positive-first
test.
