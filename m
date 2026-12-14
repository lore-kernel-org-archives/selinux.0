Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268545;
	b=IwGpSwgBuGUUyzN2HddIdVAEMPCSifY1NzBU/baV4EP0gmDi6TjOBY5VN6vN7XcDCxmi
	 ma6QGTJstNZNMLeAY5hKJ8EgNgLD9cLFnE/YEhJ/PZiNDRV4qYSUQJUC+HnCexzgKf2Hj
	 0TuVQzVOOUVJDZCebsIATa/vfPbZE7U7il+rr+6hVhW458g87RQFuvaAREWs+V599+9k2
	 31PMplpoaj/PYiIV5lqM8InrDBVoGzqzDHE5vV0MCIYOg2wrO9WpSMc7ZZ0cJDkvfyOvs
	 3vLlkSKgc2tZbWnKzkWew/zoNS/vBIA+GGi0loFhNjduyjiqjJrGEgSjpf061D5cm+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=YdYpJcKXfT2mmwJIfkMljSlz1qvKfUFs9i5MYGYxk3k=;
	b=kiHD6CMZstU4LWJBLtWzC8tlvpvYgi8yMbu2HjbBlFmr/lz+qLDhQCffRTE58PZJt0m+
	 12dJeQNQRmABEg4Yi93xHXR3+OLU3+rJUz+G/U++wpEElBoWh3pYlnMlQp+/Ax3Z+pVYp
	 lKcmUohJcJtAMKNCl0+j9LsyRj92E1n42LRs+FZpG7tVMj2nUzQAdH3yGLmxM7CdH8vGh
	 akWs1j3O3+KWflJ6lbJMyBgoYU+wKb4MtbfgT7hAZvV6LeCSDFRHdEqPe/o38vzJQifeG
	 hxZ/EMhPPpSbsQ1pA6ZCDzbjAqj4NN1GKTlKaVCVb3B9lB1E9hK3oIUbv3lD2KdhJLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXICcnHt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BE0606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BE0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PXICcnHt
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5c0d8a835so30270987b3.2
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:15:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797268544; cv=none;
        d=google.com; s=arc-20260327;
        b=X59/PEzqygxBmABw+W7kimOn7DqCcofyGExdSYCZtUqdqSCmNlJwbD7Y5mYdmxoEjn
         Z7vlrCNSSjubvsOww+dNuqAdJKferxOp2832lUX/dnCWswKJP+jlO4vbYuKo4VIWwlX5
         fYZQvPNRWkAtn4BEITj4wuQ6TG0QAw1SobHKiz5VL+GhE+TjInbBC4AR5khKH6x+18u+
         ML4Xkj1cim+vkacPmgaNuCiXryQGgqn0FNf08iGDWoVs2mMiZy7Px2dCswixjbXdO/un
         UCaKON0qIBzQHoK0lTbDZnZb9i5qeth2zvaT83lXwgYp5LQm+RKE9TpSsNkSpKXMdkXv
         5sHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YdYpJcKXfT2mmwJIfkMljSlz1qvKfUFs9i5MYGYxk3k=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=VhPu0ftDl2GLDOyreJKHUMoqEkuoBJyv+GxGwSwvSetzdpxVFe8/o9bFttDhZkA99m
         yluwhqVRhzxL1CkE6tiCn7aum9eNUlaj2w7cwTWiyJoSSWUu/6LLPJ/0l353XDEo8ooE
         z5Cn3Gt8Iog2y7HpG6kCIjgt6qZYnePfWZohhD279I/yLHP0sdsOj2/L48pS6OCS+kW2
         1bu/X6lqDjdz8e26BTKejZoyua7WNiJKT+i9utui2TM6jrEp5HZOdEkUMkeT2e5/o69s
         +Hshxbmg+/ZufocruxYQSFk748udEv3ZUc1dglnHEDBoFqSByVGWUma/KfiOomVBrYYm
         s9Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268544; x=1797873344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YdYpJcKXfT2mmwJIfkMljSlz1qvKfUFs9i5MYGYxk3k=;
        b=PXICcnHtpkfNGlRiL+kf19tI3Ndwv9ZdL9ctZN0/YETRTYbbN/EjmQKkVA34aQ0NG3
         DjPmHvZgummJtN+WHaFtVrBV039E43e6JDrN2M4kD116gv6FlUUoh+5+pihW7IGbbvXV
         HMOpIDYP0beIKK/7viPQ1G8Vu5Q64z/0Ls6jAXk8VBxDSDPV11dvh6BkDIWY2UZK5GwH
         Xk6/Y1633Tku4XH/ufMUDSXgzxQwrV1xCgBjSIX7tbKD2vIHxhNtHxpRk+Wmqx2yE5bG
         X7bCM2cYvG3frxNhKJolUQZ9ErO/LyaxsJIoXqGttXX37BBX54VHAGgVsmFMVTn2XkYP
         NlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268544; x=1797873344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YdYpJcKXfT2mmwJIfkMljSlz1qvKfUFs9i5MYGYxk3k=;
        b=xRoQgh/Se2C+2Nc9gv7/2jLN273Im9JMtNUAJY2uv1VofMc7IkBqfMzAR6KXVz8a3P
         OtnaChdvLEaePya5M/TiGqC8nYDAf5yrBTN7QKr1UXyh5nc+OdC44HKK6/c3G5jxHAVm
         xHMCF9uayqttlqlXb37zF05r52qS4CILmrPb/GAUn9s0MzJ5SQb6C1aQLStx1t3VMrDl
         gME+r6muR3OJwOxgdXfsxpnI7xY3ykbsCS8Bmqpo5XpuxeH2UOvDkeIyukecbtSoDNMN
         F87ie0ZKpxISNf6j1jB18aZEaYumi8SklC6JQQIy70Q5qQqkY4h8IkJIl176vDFlMtzG
         1JMA==
X-Gm-Message-State: AB4q+uENHQPdOtkYGVl4uhm7xzgKBM5H6iL0db9maVRDIvBYMBIIxmD6
	JU0qwY+rWF2mHCDyz7DOAZPiLn96HZ4CsAKkKdEKev0+Lc3i9M8tTUIUHBmok/lftfodg8wjT+6
	rlLHuYOH4B+OxEJ+ek6ZM/A5FJZKuQws=
X-Gm-Gg: AZFdTZemQRjfQ+51npOyweIj2b4LOj3aFrrzIjFm1fKimR4IsOAoejNaD3FfB9cMG0v
	q+Am0FtawBUl/E+atxSx0ybLGIb3P3uYvAXSTlir9e0KTSsxv4lz4Gx+jV9NmTlv5KCbGgJT+S0
	zmMYyfN40LLNh+dXVIWZLRLRMvb/3ItDtqDBUlA9JsAr8O8vgfVcM038Qgc/si2fRuGlQnyIg4c
	a5MmIBr7pV5y3jKFxV07JfXid7vogGyFsjK+XKFlXk9g7SOJ33gn4xc2AxVqzpwl9E1GYRr1jTR
	UiG54NpBFLzTqBf+YdDuPhtCUU8ApJKhSK5m312By8UvAtUvWAQoliNIZ41Oh9ZSkov6vX9QZZS
	oGmbA8OR+vjwC88xDS5aSxjlC3km5a93JBc83YMpLJnzzpZtlduC34qBm164rniuZCTECoCvqBJ
	9OmFC6CidqKYFiwtjzteBOn7vkztNv74Zza4xPwJ0vefZV3i2N7mRVQp/mVYXrzaA3xUt5I40Tu
	hFbo0XIriO6c4rYHKsFuBfOPtgmcg==
X-Received: by 2002:a05:690c:d8f:b0:8b7:6a85:50d4 with SMTP id
 00721157ae682-8b77275a465mr43030477b3.25.1797268544220; Mon, 14 Dec 2026
 09:15:44 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214025941.767479-1-tweek@google.com> <20261214025941.767479-3-tweek@google.com>
In-Reply-To: <20261214025941.767479-3-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 12:15:33 -0500
X-Gm-Features: Aa3M54pxWCgcjrvUswgbu_5_jp66ZN6DkQILF7FERvPtM7Ur5Ed2ayvoXur2Omw
Message-ID: <CAEjxPJ6extfTFNbOYXb_po1B3W6sArcnhLe30YE9VCxcbksgnA@mail.gmail.com>
Subject: Re: [PATCH userspace v3 2/2] checkpolicy: warn on negative-only type sets
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:59=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@googl=
e.com> wrote:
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
> Accumulated role-types declarations (define_role_types()) are excluded
> from this warning: role->types accumulates across statements within the
> same scope (and across modules' global tables when linked via
> link_modules()), so a negative-only "role r types { -foo };" may precede
> or supplement positive types elsewhere.  Additionally, "*" and "~" are
> already disallowed in role-types statements.
>
> Add a regression test script covering AV rules, extended permission
> rules, transition rules, checkmodule -m, excluded role-types
> declarations (including both statement orders), and valid
> set-subtraction/complement controls (including self/notself target sets,
> empty attributes, and self-canceling sets).
>
> Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
