Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053620;
	b=Y6RF3FA7V6tPkGKBRBHNaHh6yY1wCXmXcpqygI0El/m/3s29HdvS496Xa8jQX6n/95ze
	 5zgLffocfQrG+Jmm5m9B/62iqhJ877Jcbl+hFpLSiDNAz0xozxk0yWgMj44W9u/47tSnZ
	 SeFiwhxst/pfpbBeVLocYUlerUovUgdYPq6sDs2S8ekkKOo0RJvLyqhEpdPbLTN+HT+g4
	 vA+rqfge7F/IRy+evfHcc8U79HNwo/g5Q94emrSK4t+od0cSWzxFiboCyRaZCWI4KqKg8
	 vw58wXBFkuBmhzm7bfCsjSACRW9DzFWyakKjgcqjymnz1MZ7ACgk+caEQ3ALySOmUZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lvbTtdqEsC51A1xHpaejC/qkfP9N4g39U6Un6pO/fmM=;
	b=IEHv14Rwj5YTKqEjcU07dx6ghIvZRdamY8Qv5on3DkvtifC9tNUiJe1/gNom2B9zXBm2
	 oQgP22sJ3uxXpb8QxTLeOG3iv30wWFjgTi33IpkVgrHvW0hPcj+ijTMbebrPltRLhQ0H2
	 BdflV+KO7Nuy7wl7TtLfktFpa3ZgXTuzNhaElzFyPXsP/kX1YkTmEpE2uFXU7SWIhZgH2
	 CGAIAa5wh70aKo0DUWaIxz5uDqqaXiiR7TO7+jz7ocuxV3RsuDuQk+rSUMCsdYLh4MAkU
	 4fSQ85d22VfsNTWa9wItADM9F9wHGJHLFpMHrszEKHYVEyzlh6hcLpI3fLnlvXqxRKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+BT2BK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CCB606A329
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 15:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82CCB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+BT2BK
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db89857abso10961717d50.0
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 07:47:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053619; cv=none;
        d=google.com; s=arc-20260327;
        b=F4n15xVGNbuR1eX1SxETHAztTvVHaD6RHkIYfXSKsHuSsoTFEDw9kUz3bjlclVGNjT
         tPf5i5Cb6e7oihlIMA8snF3fxrwIXF3vASHvbC6WgKwooGQ7sub2T0vqvxv8d1e/21+Z
         YouGs59D3buRHR/lEhy3twX5V0bIMBfOnUhVeZoOBOXrU2t6doK/YBS0Dt8o2SskEI8P
         rZyePbdJyJLvwfmmzS9Dy4wB5kRWBfkaLMiZXJ0vrHpiJ/3SXZhKOWMd4NwtckoDShZ2
         hp58V90z9x7NCVwrD2GloQIrRCPV/VrOGk2sZts2bJGls+afXw4HHzQ2hu/l99PWT8PX
         M4+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lvbTtdqEsC51A1xHpaejC/qkfP9N4g39U6Un6pO/fmM=;
        fh=Azb1aeo7jiM1V6gGKo+nKDE0PN6fIpDuUIvA+O4LG4M=;
        b=riGazls+dpC3qdrUBZyW5QU9/o/1KFlhYESakS0nigoDKnTugv7kGSvNCqjOJ7sR2u
         RfHrvtx25bL1W6/cNRV6/dC3/ZrGuyCTZIaZ+34/jgZcfUa55ZDbrS5LhFu7ul/9i5zq
         KjwNOzLDZX3laO9tMuk1sxSQ7hr+hDJW+gLW71LF/W//Mk0qUh3HZx7LISIJBLQwSNPI
         iXKsGxHTgTsgPDzd/JwbY37OXQu2AGzFrEH9AsjmZ5sQBq6ZV81A63TNS9rrAXoTMspE
         lIVbvXTjeBUjQr/6QwT2mgZZ97pc6wPBiBiZccvAHrLFn2/5s55raJvxfRRENa4EGlJK
         HO3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796053619; x=1796658419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lvbTtdqEsC51A1xHpaejC/qkfP9N4g39U6Un6pO/fmM=;
        b=jK+BT2BK0bpO6P09w38Wv1gCxlQR6SafRnXP28Xn+tk7LAlIvRDNuwSzGoi5UA2JS6
         rDmk9WShqaLtufQzPdBKTLZlI3u65lopEUCbpQec/dhM3HCiySUas3LjzQpHMhWaMxYF
         AouLC+oBBBeCZhxWBebQPP9dACBRq/l0SmXgyZQNFjpnbleAZ3Gp6BXcxcKr4evJs4KN
         7gHiK1aK8cDcwJ+ThdW7T8zCd1xdffoxwHAz1PbY7BcsDuH8vLqUqWBUWe9E0qc/Wj1b
         e4ZRpUOwBQ0joSplIJx+r3FsmIZ1mIMpkD4yLQUGcVWIG52hHDCGxhwH2dZMfX7rz78x
         DxZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053619; x=1796658419;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvbTtdqEsC51A1xHpaejC/qkfP9N4g39U6Un6pO/fmM=;
        b=iLREPFTFt9BBL9ysxU02ocMbwuKvrID9/6ghXVVR7n2mj18KMCkN6ovtDV/uUUVwAk
         VAezANYPWjg46iE53P8wxv5mCv1/1ydLuLP+KZ+Mrjh7Ky848P67XLvVgACZyyeYNLKk
         ntFRU//aCdb3OqdvtELR4iPfLWX6q5jXu5EJBQREEf05/E01Wkcs/VzEUCOOaHTo5jzR
         P6BxkNE9m08/d4kIW55LLD1D0NdqPnGc+MksRxvvYN1zFFMFgxgeYDWxQQlX5k4juN3g
         JRMID8/VAJUUQRKWHRvTNmj4VAT3Qpge/OZlClD1KHqUNgqcXvpKEB2MZkoTNx2Rp5lc
         Ijwg==
X-Gm-Message-State: APuU4Z+tD+5o3DPeCBFV5VVAjPoZeyH9Y+sC8FvpM73chFNcQE/GcnQr
	+D6cXn2ACZyytD8+ev3PGHwhcqO5vPEKKwFxMq6DUKMOd0B2I0c8o+Zxw7PKbpBvQcIQSs59OU5
	Fq0RkSjZOG/YNN4xF1ZEjiOMojf4bO60=
X-Gm-Gg: AZFdTZc3M8q1SN3byE6LFQj8q3fO0uvNHMr3H5P8j9Aw+mnQzXb/P2E72z08/qHdoIy
	ZIbGsbLKYwBvnKsBzazTBlcxI2apogOBhFnEV678zk2vtie7htIMW0XHHutRCxRzNx3nD9Xzi7s
	/Ojw7mSuAqGwBxwbxbBnen5UoVCEW2SmOOjPNklwCh0qNvf38ftqBlzJUqPSBc1shu/n7pcjyx2
	eEdZWoftKhS2MyVWg9tG6+g2iUVcN+QJbz6a3Fi4y02iwsTe0TYWpW6qljgSmtWnr1L6HEcXTJR
	nEmhTGEHeSQVgYYccyzhQj2HXHiO3I+9Ufdte+KVg+HpW+1n+QDfnVs9QTLaaJPNGPlCnpbTJM6
	7pxfsEtNhyfCI7q4s6pTb6mbXs+dJJ6gMgyGhppxtPmQoQk1Ws4XS5P9V04JXI4ikSdGHpY8w60
	/E1EF8ZqXLVGI92OiUQjVIoA/S/+CzyKEQ3nu7Vhvl0Vh+SaDKRgPzn4YQbw==
X-Received: by 2002:a05:690e:4508:10b0:67d:adb1:f150 with SMTP id
 956f58d0204a3-67df42cff46mr7325790d50.4.1796053617048; Mon, 30 Nov 2026
 07:46:57 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126032924.1868720-1-tweek@google.com>
In-Reply-To: <20261126032924.1868720-1-tweek@google.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 30 Nov 2026 10:46:46 -0500
X-Gm-Features: Aa3M54qJz8bBEps9tNV6vxdg0gX5kw_E2k5bH-SCftOaT9XmA7U0qZfzIxwXKNI
Message-ID: <CAEjxPJ7Qp95NBNPLdpOT77Ku1oYTZYH46yHbW1-arqC3c5RQ5A@mail.gmail.com>
Subject: Re: [PATCH userspace 0/2] Fix and warn on negative-only type sets
To: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 10:29=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@goog=
le.com> wrote:
>
> This series addresses two related issues with negative-only type sets
> such as "{ -TYPE1 }" (and "~{ -TYPE1 }"): a semantic divergence between
> libsepol's expansion and CIL conversion paths, and a silent pitfall for
> policy authors.
>
> 1. Divergence between expand.c and module_to_cil.c
> --------------------------------------------------
>
> In SELinux policy language, "-" performs set subtraction from the
> positive types listed in the same set, rather than set complement ("~").
> Currently, libsepol's monolithic expansion path (expand.c) and CIL
> conversion path (module_to_cil.c) disagree on how negative-only type
> sets are evaluated:
>
> - libsepol/src/expand.c:type_set_expand() computes (empty \ {TYPE1}) =3D
>   empty, so the rule is a no-op.
> - libsepol/src/module_to_cil.c:cil_print_attr_strs() omits the
>   "(and ...)" wrapper when the positive set is empty and emits
>   "(typeattributeset base_typeattr_1 (not (TYPE1 )))", treating
>   "{ -TYPE1 }" as "~TYPE1" (all types except TYPE1).
>
> Beyond causing monolithic checkpolicy and checkpolicy -C / semodule to
> disagree on the same policy, this also undermines checkpolicy's ban on
> complemented allow rules: checkpolicy rejects "allow ~TYPE1 ...", yet
> accepts "allow { -TYPE1 } ...", which grants nothing under expand.c but
> grants access to every type except TYPE1 when converted to CIL.
>
> Two related edge cases in cil_print_attr_strs() also diverge from
> expand.c: "~{ -TYPE1 }" emits "(not (not (TYPE1 )))" instead of "(all)",
> and TYPE_STAR with a non-empty negset emits invalid "(all)(not (...))"
> instead of "(not (...))".
>
> 2. Silent pitfall for policy authors
> ------------------------------------
>
> Because "{ attr -foo }" is a common idiom in SELinux policy, authors
> occasionally omit the positive set and write "{ -foo }" when they intend
> the set complement "~foo" (all types other than foo).  This mistake is
> easy to miss in code review and has surprising, silent consequences:
>
> - Checkpolicy accepts "{ -foo }" without any warning or error.
> - Under expand.c (and under CIL once patch 1 aligns the two paths),
>   "{ -foo }" evaluates to the empty set.  In a neverallow rule (e.g.
>   "neverallow { -domain } ..."), the assertion silently becomes a no-op
>   and provides no protection, while still looking like a valid invariant
>   to readers.
> - Previously, the bug in module_to_cil.c masked the mistake whenever
>   policies were checked through CIL, while monolithic checkpolicy (and
>   tools built on expand.c) silently ignored the rule.
> - Similarly, "~{ -foo }" silently expands to all types rather than foo.
>
> Warning when a parsed type set has a non-empty negative set without any
> positive types (and without "*") catches this mistake at compile time,
> while leaving standard cases that legitimately expand to an empty set
> (such as "{ empty_attr -foo }", "{ foo -foo }", or "{ -self }")
> unaffected.
>
> Series overview
> ---------------
>
> 1. libsepol: align module_to_cil type/role set handling with expand.c
>    Updates cil_print_attr_strs() to match type_set_expand() and
>    role_set_expand() for empty/negative-only, complemented empty, and
>    star-with-negset sets, and adds CUnit regression tests.
>
> 2. checkpolicy: warn on negative-only type sets
>    Emits a warning via yywarn() when a type set has no positive types
>    (and no "*") alongside a non-empty negative set, with regression
>    tests.  yywarn() is used rather than yyerror() to avoid breaking
>    existing/frozen policies on upgrade while still failing builds that
>    pass -E / --werror (happy to switch to yyerror() if preferred).
>
> Tested with `make test` across libsepol, checkpolicy, and secilc under
> gcc, clang, and gcc with ASan/UBSan, as well as `make check-format`.
>
> Minimal reproducer (expand.c vs module_to_cil.c divergence)
> -----------------------------------------------------------
>
> Given the following 11-line policy (poc.conf):
>
>     class CLASS1
>     sid kernel
>     class CLASS1 { PERM1 }
>     type TYPE1;
>     type TYPE2;
>     allow TYPE2 self:CLASS1 PERM1;
>     neverallow { -TYPE1 } self:CLASS1 PERM1;
>     role ROLE1;
>     role ROLE1 types { TYPE1 TYPE2 };
>     user USER1 roles ROLE1;
>     sid kernel USER1:ROLE1:TYPE1
>
> Before this series, compiling directly with checkpolicy (expand.c)
> succeeds silently because the neverallow expands to the empty set:
>
>     $ checkpolicy -o policy_mono.bin poc.conf
>     $ echo $?
>     0
>
> Converting to CIL and compiling with secilc (module_to_cil.c) fails the
> neverallow assertion because module_to_cil emitted "(not (TYPE1 ))":
>
>     $ checkpolicy -C -o poc.cil poc.conf && \
>       secilc -M false -f /dev/null -o policy_cil.bin poc.cil
>     neverallow check failed at poc.cil:30 from poc.conf:7
>       (neverallow base_typeattr_1 self (CLASS1 (PERM1)))
>         <root>
>         allow at poc.cil:27
>           (allow TYPE2 self (CLASS1 (PERM1)))
>
>     Failed to generate binary
>     Failed to build policydb
>     $ echo $?
>     255
>
> Thi=C3=A9baud Weksteen (2):
>   libsepol: align module_to_cil type/role set handling with expand.c
>   checkpolicy: warn on negative-only type sets
>
>  checkpolicy/Makefile                          |   1 +
>  checkpolicy/policy_define.c                   |  24 ++
>  checkpolicy/tests/test_negative_typeset.sh    | 245 ++++++++++++++++
>  libsepol/src/module_to_cil.c                  |  69 +++--
>  libsepol/tests/libsepol-tests.c               |   2 +
>  .../test-module-to-cil/typeset-comp.conf      |  24 ++
>  .../policies/test-module-to-cil/typeset.conf  |  34 +++
>  libsepol/tests/test-module-to-cil.c           | 268 ++++++++++++++++++
>  libsepol/tests/test-module-to-cil.h           |  10 +
>  9 files changed, 653 insertions(+), 24 deletions(-)
>  create mode 100644 checkpolicy/tests/test_negative_typeset.sh
>  create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset-co=
mp.conf
>  create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset.co=
nf
>  create mode 100644 libsepol/tests/test-module-to-cil.c
>  create mode 100644 libsepol/tests/test-module-to-cil.h

Thanks for the report and patches, but selinux/main is currently
frozen for the 3.12 release and only taking medium or higher severity
security fixes and medium or higher bug fixes for bugs introduced
since 3.10.
I don't believe this qualifies; if you feel differently, let me know.
Otherwise, I will hold off on merging these until after 3.12 is
released later this week.
