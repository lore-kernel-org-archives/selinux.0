Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541103;
	b=mtHe7MNxCn/lgF7bNQ53zpDlvI0JE1Qkhl9tRLxChkK7aKNg8giQTPKd8ZE+9MwUkjYn
	 rfnXTqcflM1eDUNOvOaVHXw4tVsHKIZZZAJb+a7+kdh6+Iaw/pykhfZLwhJ8cK16/pbqI
	 LSlzPpOzkDOUmLPtyXR2rIDhV+ACrhCmGQwWQikbO5mZj5bN2mKrAHgSxFUPsgh3WMaxy
	 ZfZdfF/PmesEFhYOsFMmO5mX15WIrVr3m4aHbRpQplvpDXcuCRs/LB5BAL8ImQkqMh3sR
	 6HDi4BHC8LSBYfBQm/yPzlstln12T1P3wUId1XHjJFSM/caCthmXv+xhIFiP5CrtCAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=BizpQ7OU3vpY3sma/BZUmYq+lzfU+Wjl3ZmHCGIRBYE=;
	b=f+67U7I4PBJvgjgTPBO4ILHsp28PIEj4KUFVy4AgHRNmftMwKxU0o66b/qOOfrYHNOKU
	 Jgl6u8QMHq/IxCMUD3HIlOVemOpaNftsUnStG26OSPVM9SuMLAt7YMCNsGqXXOFVaAwDj
	 /uOVkzBtJP4AXZpoM5cxMj40KxTNwEEs+j/REX1I1005prfgGu8DjQXKVQBGaaPNiApTX
	 aqOuPnqLuZhtTmO3RbhP0GsbFpFyTm/RokUGISRBfAAdGCHoHyox091/l9BTnskFGgJ8L
	 k3vuXTSumhhDcMihZUssz6dU7+2sEwWN8MuwdpR3Awe+FPlt3iMWuU8S8Mb5OnhY13w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAHh5XRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF833606A332
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF833606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DAHh5XRV
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-680b930cf8aso1158273d50.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:58:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541102; cv=none;
        d=google.com; s=arc-20260327;
        b=r/2gKnygA9YwWLXsK48OSPFEdD00RWRmq7nZDVjaobDk43N4iv2EbgrdgoJMy0r3P9
         1F0JqwUV9c4fBuYKlBI6IxwvxzIHbBjFmP0UXHivwiQ28N/T9+A4OKmx7tSe71S1rS8o
         NQMssx//kcitYBDsCa3uEiqd0V+gfRNmZPCtVlf7Y94tAyivbmEmfm0DJY7RakzOgW43
         gWzPGuwyVeWH7BmvDThsWAJY0SynHlWOXoSjFHA2s2SrZPNoKidj3TaAd5seLmywxzu2
         RjDJJgLkMbIFbRN2ZPbvCM1TVacgYf5MKvyAkDnXYILp+p2M11lsPIoXFt7E5/mc93j+
         PDyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BizpQ7OU3vpY3sma/BZUmYq+lzfU+Wjl3ZmHCGIRBYE=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=V9O8ahrIMiPFXfkryfUtcLIrJxz1CNGmOAnbx3yFlepKzZwvsh0UJH63J4yvdsuKjO
         K8yMpTN/n3CPf5ITwTaZhv76oLdECn7zwhr2d4hEocGKre508WiXrC8iNR+3oUqn2eWk
         xa9AoaQno3y5loxph9fwtvc3Mj2Ct6RXdAYMXxxXdN3wjOBPf96cGA4rxX57l2WIvHFK
         Es8AC3HRpovKj1KkFdlaBzaAVKz++UVVYs+HyuhAcD/oFlh4ZxNvamfjEr1vE38hfqpW
         GsIL5xtcZZ0HyV40+O6ODX7zTPxcX/WOT+8Of+dsiWqWd7bfm9vjOyFVURgIs0vyMRQN
         oMbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541102; x=1798145902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BizpQ7OU3vpY3sma/BZUmYq+lzfU+Wjl3ZmHCGIRBYE=;
        b=DAHh5XRVmUD31VgYrgITI34B3VYntMGmVXWvwVUicYjIgMDjT3o1HYNM5sLWKhowT7
         aOOhggnW28xGYijHS3DyTRrWy0GWfWbg2U9LRTt9QOdivLC2F/6VZLyE0RbJQfUuSolV
         0IdfzmY5iVohgzkIdv8DKgM9Sw6sMTgkeq8GopUbyWt6TfOEHFzASVADQ6moxT9xCO/M
         NOpY5sO8SLkueS/RXYKT4xt4ZbFO27PSYC2efYfAwkSocYlF1ccEx1bf8FS6vEtIxo/+
         nnQaivi1iUiwuZdSSmdZTfMiqM5S1XhIcMnj7AavG+yzakO8/5ss6LpB1CttuM2Q8Wkk
         LqcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541102; x=1798145902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BizpQ7OU3vpY3sma/BZUmYq+lzfU+Wjl3ZmHCGIRBYE=;
        b=Tc9TOqdEouXGeKiD+czM+97eW/0hXDeF0EenY08t6xj3RvTS2AyHxEQRZ80ZMIakC+
         YNu//p3AANR8Cdn/GhPUUByNjh/jzrmDE/I5r4cr3NZDpKfJpIXJ5MKDc3pOE2qOrG3b
         p5dWio0qNB5Xc7qEvXL+7TEfJIzQpypMgqNqgoXllPpm1MqfMwkPAM4ntpqQJLt5DYll
         b1xrWu/bOBwghaO8v2sha7IiMlB2maNKmhDH46A8YXB3jwB1d+xRv43jUiJNY8dhp+R0
         Gg9IAfljjRxI7CIF2ZIG4NaQ54esF0zVvrWpxTTuIYwVsozHeN3tXvc5ROXveo6O4Gjq
         jXfA==
X-Gm-Message-State: AB4q+uEK4Gnc9qlt6ZI41x9Y+oiXNoeUgYwzJ4tS15A81gxuYMBvRGYv
	SLq+IdKEj6yiHD8ZK+Ddtpe5P/PwqhtB+eMaEa9mqojXlu/Yw2MYK9uHLBjNzwZJUwM4whUsYv1
	eR/f57tRGPA3yGkX2niJT4+sRTB/TIwiElvxP
X-Gm-Gg: AZFdTZc5mrAMBILeljVViYpftQw/uTY21wuc86zR7+ABt5Jq+U3iZE5Hx3sFSTuOBCo
	7ktmI7cpEn8A/NWjtGtFQHaCDu65cA3K6Lrkh/POcCCPGZlmqDb4sL+rl5y/Z2tw9GCiQiZV6Zb
	ho+10GuqOrTHG1B0CHJ5Z6IipIraO9z3TuChIIO5ugk2k75FZEvSZNzo/N2Wlon1jTHyh9wlT6s
	Fpig/l24pfhXnsUSxsq7ZOy3+JQF+mUEEsrtRiXrjsaG59Q8YNxLc35E+D605/TJEistl9zzVA3
	ODw367PmUF/zsYZrliLklFqHq3+M4POf2KXjEj5V4BeStjbqL+kLLowQdL6m3143kmRKfQHHgUy
	kEsSgqJ6um9DzmsSzEt5f90rAZKZMDdplsUSojQ9T9oc0yTtCUjmI0+5RfcOdNnEAouTNCKI0By
	Ld+IOWzNebHMSEH0mnYY2wsRuBwb2XBZ8H4WRbh8niusM55cixiDcBhFN6Jfvs/pg/lwvCcVdtQ
	l6T/I3D
X-Received: by 2002:a05:690e:1348:b0:680:4e58:eacf with SMTP id
 956f58d0204a3-680bd3776d7mr1542232d50.8.1797541101926; Thu, 17 Dec 2026
 12:58:21 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214191913.217882-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261214191913.217882-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:58:11 -0500
X-Gm-Features: Aa3M54pUISdaKRc6BslJ70OlnLLuDyaZQ-87q-kw9BVWqmv0DmXtR-c2RqPc69o
Message-ID: <CAEjxPJ40MS8RqYLDD3cwcyt-nBvs9qNqtaUt3oPVBx4a-RHL=A@mail.gmail.com>
Subject: Re: [PATCH] libselinux: do not advise re-creating the class mapping
 on policy load
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:19=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Since commit 784b029c3ffe ("libselinux: update man pages for userspace
> policy enforcers"), selinux_set_mapping(3), avc_has_perm(3) and
> security_compute_av(3) tell applications to call selinux_set_mapping()
> again from a SELINUX_CB_POLICYLOAD callback, in case the new policy
> changes class or permission values. selinux_set_mapping() is not safe
> to call while the mapping is in use: it drops the current mapping
> before looking up the new values, and restores none if it fails, so
> access checks in other threads during the call, and any check after a
> failed call, pass the application's values to the kernel untranslated
> and get a decision for an unrelated kernel class.
>
> Policy updates do not change the values of existing classes and
> permissions while the system is running; a policy that does so is only
> deployed across a reboot. So the mapping does not need to be re-created
> on policy load. Document that selinux_set_mapping() should be called
> once during initialization, before other threads use the functions
> that take class or permission values, and not from a policy load
> callback; add a THREAD SAFETY section saying it is not thread-safe; and
> qualify "no shared userspace state" in security_compute_av(3), which
> does not hold while the mapping changes.
>
> Reference: ANT-2026-35UAFHO2
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged.
