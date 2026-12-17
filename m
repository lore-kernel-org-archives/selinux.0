Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534958;
	b=D02K6P+sZLtIyhxwt67ssmR/TxyuKuBnfZX5E0QQccVvVKOMfjPNbGNKQJfStAzYkKFX
	 SBzH+kNWhQJkpQTvd+eV6srE8oK7q7POdWS59KK4du1J0CHYaOF1dSz6UVCZrRqruq4DP
	 De5UtHX53QHwhyvTu6lFa2l2ZdgHX/dLoc538exVklZe2y89Zc7IQMt4rg4+hc73qX4Z8
	 1ChlvWkpdV+0K0XgBdUsl9SH/DNmCfM8JhD87Hdgp8rlamuqDka6JXncxhhaZfsea0xRv
	 vLtjgSNRJt4zH8aEoEbt6eT3comVnhkBNU0/9dfozEzE1MG+3m2bVXsDde30VZTg/GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=U+chPLUpsLEJST96MR8jWOT7M5nV9ge+r6dZRk9OXAs=;
	b=KDXREHY4rDVFs9QMvacTe8UVgrK3mbzB6i1bGUPk9tPE0GfKYxqdsIYsUWM7WSyStlp1
	 qhKokVV2KctQcspq17qCJXYFOtJ5NRWoaU0NhL0eRaWL39W2c7wtuCxDDgFq1EHGpbxp7
	 k5AlVQAD5VjqUvUlwqQHcqR3mxJUymTDqJ0Ru22wa+gDpaA53YnvK603bpKTgNT+RV/PR
	 c4ufp0M6qDfvaH2cuQhb97xprynCLPOGI4E4tx0hg6DqrUukO4dUrIlPdh8ncUZwO+nzU
	 1srszrPtSM22rhpaDRZr6vKLFirmYwnhRUfnDqaC2297jYQWEpDIqp6O+OkSzjRJanw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Qe705J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3EB3606A32D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3EB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h6Qe705J
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so10607937b3.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:15:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534948; cv=none;
        d=google.com; s=arc-20260327;
        b=WNMYzKchY7uwNnaIi6q49MujbxprAg0nGB1M+slat0RuUmvChxes2dtqcdu8pA5tN4
         kQ7nSB7YtTAOOD+CV8il/zddR4cslrLkHBBw8uEdYbAAqZp92t2nns9DO0c/EDVZELb+
         E516K+sWPs95Y2jBzUJn0aJOcI4uwSNIR2KGv1vPaqNDmgL2H8mn+/paCTM7Md4vDc8T
         dwlFhw+QPo5hwKdhyNC8jUck+lWLr/VdrnvGu+gV48WMLPtND+wYrf2Fl7aMsNZGJC0W
         OhaGgZpp88jKcBGyXv1BcfOg97ZVKESZPaUeQ/6qBLQ4Lg53M43tEFgNWDeSPkd2BFZI
         mJCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U+chPLUpsLEJST96MR8jWOT7M5nV9ge+r6dZRk9OXAs=;
        fh=wOpRchjx6/pVT2Lw1enCA34JTwS0J4u52TpHsLHU8tE=;
        b=liYq8If6wlXTg2WoPMPy9d/XFPcFJ7u0RUQyV+MgUSLKB4KGDBUyAkdCXY4V+EmWi1
         Dv4ZCg6Wb/CrJsrUDisvtvAH8RSdby7JrzWBVvEne7QFHws2FhFMPNPwk/ncVDVaLHhX
         MEF8FYnmQMHJx7e6ZXFFRkT1rxG9s25pRIohDreSTpHy+f5SelgWBsa6KBWjySkDfSX0
         q52GBxp9TC5HlUNvttxDC6uWj+CAyIothtbdocWIVXHIUtJHQI/L1fyzOhXjA56vHuyW
         YZG0woqDmtHyj0uhsAnyvl1yfU3XGk4lz20557qbuik5j087vCqSBqLsUSOTlNMCdGFO
         bDSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534948; x=1798139748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+chPLUpsLEJST96MR8jWOT7M5nV9ge+r6dZRk9OXAs=;
        b=h6Qe705JyURDqlGQ4/9pE8VQo7ECIdZagJurpzepC+iqn4y+Tr98MApHAmXRT9hRZf
         UKsF64xvRsZ/4WyGVLaEUsw3MoFdMJhBxD2pfYih4LMQaAiTJp8A0UA6DjZw5B4xmmrX
         lxZnRX30DoK0/K+XpwuB5d5klZg4paZ9XjcSTrqnVjlnYuSv51H1J+xb/5b1GevQmE2E
         Js0sQFGqvb0PkH9QD7PuDCYE21Kvwq760ZopNKzBF/XkJuPh+nhEfJaGydGiD5/hdPOl
         wDVzodQSv2px31u7r0pPpmdDweZBsIRDyGJ32vv/IhD+K1hF5DXknlC+oOTqPn8IMBuI
         EZeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534948; x=1798139748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+chPLUpsLEJST96MR8jWOT7M5nV9ge+r6dZRk9OXAs=;
        b=2taYd9xMN+QXEPx3+CTXLq+tLxQY1prchWa6JANjtPwpszUdQ/xg2N/h6m3eufgtsc
         Fv/6O1ek6ZuPchATO++IJa5gjgXOLjT8Fg7Yum3rP9cJJNzS6mQctFvTeFPxaBru+m0z
         WPsOU2eelPS4aN7GBSo86fYXDZtZb70gXM2iKfLgSpnY/HqZnAt9G8RN8D+KDJdk4ySD
         5AwvO42aIP+76+63d67926V6w4JxGOvvaTICEg85KGrRAnlzAg3GwdzpzyQVOICqGDBg
         Cj52pEI0hh3eBrkNV2DkhvJtP9cswb0iXnPAvRUtQKCgFPFDd1dCM6eZUeELEpYNl+xo
         18dg==
X-Gm-Message-State: AB4q+uGP7aVlhH/1gCw8LJEMiVUcha/e3TL3j8vkbglYpfLMH5svgzb2
	sB/RsNc2yo9pub324z/4PHsLWcFw3MIiMJUyGRhAzXitiQhnJQdTdRT6uY/5s6hoHh1qfWqpb1s
	SfDnib1d4U9Hq3JvCre1e39BHytW/uCU=
X-Gm-Gg: AZFdTZc8SoBv+PK+v+6d9yHRJgFbSlas0+YufFzkgkPG5MB2m9BKOdNARxsvXdFcu4A
	e4fl8ZV0U6T2T2NBM62EL58vAfdMj8ZjnkFPwwOSPbIdxgbLbcBKdNwhFp9Stecv6LHfgCQ3aOD
	pgkbe6KzsujqzqAr+tf7/smwEMUaQdMq9G0KkYeYh9gEceJNPVTGeqOqf9gHGD+vcjTDYtB400+
	maOU65T1K8YqYdrm/z1/ZG7aY6kya/G2ZMZFTcMBKs7ZGoRhy+opTuyLftcBUNUo+5e3ZrWCdz8
	CANtNGr9SEZvIwYg0OjPD4qT1o5lcFPydxPH4yAgmk8BS6AsXqbNMZsaSzVApkKuiC28mNWFDMT
	rGoBg9iE0Ll/JavIKgmRlI6BUOq5uFhFN02bmFc8qWvO3q9O3SBxCwVQ5AYkhNFzu4bOsFenk+a
	aV+ozrUu/+kIIhfUTKzfj2KHQ9EoZOMuK1MfvWmWgRfCLsGJAROEBv8xfYKVl7bHWgVN0dsU4lY
	hWttYN0tg==
X-Received: by 2002:a05:690c:5303:b0:8b0:a352:f979 with SMTP id
 00721157ae682-8b7d89a8307mr7644077b3.29.1797534947616; Thu, 17 Dec 2026
 11:15:47 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me>
 <CAEjxPJ5JmOo1Pjh873S5pccegOoEO6g723Fw2c-+4bn9h1-e8A@mail.gmail.com>
 <kgVJMwCKJrHSsXma20Hz2fvwl7FntM1YoJ33sWuoTtCY5-tJBpKdvn-1mBXHXOxNVsOa7CLSjFXOKU7FW2xw_Avmg3EZzjJ11IA7NV2hNU0=@pm.me>
 <CAEjxPJ4-ShrsvD=jQZR5V0RbjvdheFUa8a-HpReno0bMSWYQGQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ4-ShrsvD=jQZR5V0RbjvdheFUa8a-HpReno0bMSWYQGQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 14:15:35 -0500
X-Gm-Features: Aa3M54o2LOj3wsF7CP2qmtpIu2xF0hohCZW819tInib-gs5UPVAWt6Yox7-CCss
Message-ID: <CAEjxPJ4D4yhLrBN0p5rcgWkm+yvTZdXNBrpj7iUQLD0b+bKqow@mail.gmail.com>
Subject: Re: [BUG] semanage import fails for a login mapping to a new user
To: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:18=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 12:58=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> =
wrote:
> > On Wednesday, 16 December 2026 at 16:16, Stephen Smalley <stephen.small=
ey.work@gmail.com> wrote:
> >
> > > On Wed, Dec 16, 2026 at 3:23=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.m=
e> wrote:
> > > >
> > > > Hi,
> > > >
> > > > semanage import fails when a single import adds an SELinux user and=
 a
> > > > login mapping to that user:
> > > >
> > > >   # useradd probe
> > > >   # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u =
probe' \
> > > >       | semanage import -N
> > > >   libsemanage.dbase_llist_query: could not query record value
> > > >   OSError: [Errno 0] Error
> > > >
> > > > Neither probe_u nor the mapping is there afterwards. Putting the lo=
gin
> > > > line first, as semanage export does, fails the same way. Importing =
the
> > > > two lines one at a time works.
> > > >
> > > > I hit this with Leapp: after a RHEL 9 to 10 upgrade it feeds the s
> > > >
> > > > The error is the same as for a mapping to a user that doesn't exist=
, so
> > > > I guess the login check doesn't see the user added earlier in the s=
ame
> > > > transaction.
> > >
> > > Thanks for the report. I can reproduce it on current main, and your g=
uess
> > > is right. seobject.py looks up the SELinux user in the policy, which =
does
> > > not have the users added in the current transaction. That lookup was =
added
> > > by a0e538c208e5 ("policycoreutils: semanage: proper auditting of user
> > > changes for LSPP") in 2012.
> > >
> > > There is a second bug behind it: when the transaction is committed,
> > > libsemanage validates the login mappings against a cached list of use=
rs
> > > from before the transaction, so the import would fail there too. From
> > > reading the code, that one is as old as semanage transactions.
> > >
> > > See if this series fixes it for you:
> > > https://lore.kernel.org/selinux/20261216150852.895593-1-stephen.small=
ey.work@gmail.com/T/#t
> >
> > It does. The series no longer applies to current main (ca48666e, patch =
1
> > fails in libsemanage/tests), so I applied it on 29419cc and ran the
> > cases from my report in a Fedora rawhide container, targeted policy:
> >
> >   user line first, no range:   works
> >   login line first, no range:  "selinux user p2_u does not exist, could
> >                                 not get its MLS range", as you said
> >   user line first, with -r:    works
> >   login line first, with -r:   works
> >
> > A semanage export with a login mapping to a custom user, imported again
> > (login -a ... -r 's0' before user -a), now restores the mapping, which
> > is the Leapp case.
>
> Great. I'll re-base and merge soon but if you want these fixes
> included in any existing distribution, you should submit a bug
> separately to the distros to get them back-ported.

For the record, these fixes were merged via commits
https://github.com/SELinuxProject/selinux/commit/af2d5675b4e68e6f437e2bb0b0=
ce31c8955b75d5
through
https://github.com/SELinuxProject/selinux/commit/89324a884e6da15a21e09fecf8=
e2bfc93b06e254
