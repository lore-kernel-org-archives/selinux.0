Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487137;
	b=e59ouocqGycAhajkNOPbT+6x5RJdZ2HjahV6vpkaKp3qyk1Bna2/98Wzi0DmKcx8yND1
	 wAIuxz3F0xBCCiKKrNavlXJCrbiQrisTjiugCF337IKi3QxyR29qtP8dcXVn9+aFVb0Kc
	 MNxATe6R46B4c9EqDzneHU24gL2yuD4dy9pJwAfUSBIFrKuxoJ3f+HgAloRwVzGLyfO6s
	 yATSQjcLLMZfvSKEyHKswxwNloVTFK3ULqn80VkGhox3i9iWXr0xD5TtXH0VzouKmD91l
	 8HjkI3rTI+sfWv2k+N0AlJhzKZO1SQ10U2pRhhriPs5JHiGSKAFsHaR4/IbYOzv0c8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487137;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=m7vBEqljnCqm5msyqteUYlviIIsofITnqp5lGYVQBk0=;
	b=xjVs/+qXRDbD0dgiIKi0kvrYLPy7+vfRUj1cA11/a/GJsLSSngxXdGn8nsDsestZdlZ3
	 cOEKdKBIvqFVYH2pqsbmwiBtTa3zo3fyEqD12Ohr41gZK5kw16Pk/LIdY+mHAUVJvSu97
	 aAvfV0RQ5WS5/eFI+gcUMQoT96nSzZm2Xsj2aEVAzAKJqIV49XUU0jR5GkdH5596zqHXQ
	 kRCrHxf1umkzpEHIHdRLtNJUfGFbHoaIUvFrkZN2tdbzf4pb7wLeUo0PxKSkj9gM+ZK9c
	 x9GLny65rYtSPAcvIyq0Zq5t44nEuqThui6kwIUxnCBvrkFVtUNURfmz6X9qMOO5UWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=cWF2gm7z;
	arc=none smtp.remote-ip=185.70.43.101
Received: from mail-43101.protonmail.ch (mail-43101.protonmail.ch [185.70.43.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17F8606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 05:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=cWF2gm7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1797487134; x=1797746334;
	bh=m7vBEqljnCqm5msyqteUYlviIIsofITnqp5lGYVQBk0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cWF2gm7zvIGCN4MOAwKQRumjYbD+KlkCCzg9MTiYVgy4FOggZ28V6/IV3lAsxP7vP
	 y9PtdlKCtRWn7ngbF2tneArox+jsDRyIS3vS9LoToGslNrEO1+lCAMVTAhUgub/Zpf
	 BVH6e9QmNvsRRpSfYqP7KPniuzabImQJSzDFDLPahRf3iTeHYhHDmGm3aKK85c/5eT
	 fyj4znvxTVcpr2PY9CYMNhX6q2NVcmArQcK4KH0U7tpD370bsC3VqkuxZdoExYz39D
	 9drmX2GSJE+k5uEAIpqfwmJe11F8qOjwl52emNYrcDDUb8mBFLq3A5RXnW1CgvWByJ
	 5MFq+Wd05xNyw==
Date: Thu, 17 Dec 2026 05:58:51 +0000
To: Stephen Smalley <stephen.smalley.work@gmail.com>
From: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
Subject: Re: [BUG] semanage import fails for a login mapping to a new user
Message-ID: <kgVJMwCKJrHSsXma20Hz2fvwl7FntM1YoJ33sWuoTtCY5-tJBpKdvn-1mBXHXOxNVsOa7CLSjFXOKU7FW2xw_Avmg3EZzjJ11IA7NV2hNU0=@pm.me>
In-Reply-To: <CAEjxPJ5JmOo1Pjh873S5pccegOoEO6g723Fw2c-+4bn9h1-e8A@mail.gmail.com>
References: <VYtPgNi_zp1Ew0SbsK-8B1xOYPFSgbAwgJM3poy-hLJiacj6bGbIMgva8HkCQ-LzL8YVqcYZ2CUqTfTTUeOOUIixBoayxXp4p2-EXjpFM1w=@pm.me> <CAEjxPJ5JmOo1Pjh873S5pccegOoEO6g723Fw2c-+4bn9h1-e8A@mail.gmail.com>
Feedback-ID: 144620015:user:proton
X-Pm-Message-ID: 6eaa37e7e18c493f46b24697d60fb1ded1af87ff
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable





Sent with Proton Mail secure email.

On Wednesday, 16 December 2026 at 16:16, Stephen Smalley <stephen.smalley.w=
ork@gmail.com> wrote:

> On Wed, Dec 16, 2026 at 3:23=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> w=
rote:
> >
> > Hi,
> >
> > semanage import fails when a single import adds an SELinux user and a
> > login mapping to that user:
> >
> >   # useradd probe
> >   # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u prob=
e' \
> >       | semanage import -N
> >   libsemanage.dbase_llist_query: could not query record value
> >   OSError: [Errno 0] Error
> >
> > Neither probe_u nor the mapping is there afterwards. Putting the login
> > line first, as semanage export does, fails the same way. Importing the
> > two lines one at a time works.
> >
> > I hit this with Leapp: after a RHEL 9 to 10 upgrade it feeds the s
> >
> > The error is the same as for a mapping to a user that doesn't exist, so
> > I guess the login check doesn't see the user added earlier in the same
> > transaction.
>=20
> Thanks for the report. I can reproduce it on current main, and your guess
> is right. seobject.py looks up the SELinux user in the policy, which does
> not have the users added in the current transaction. That lookup was adde=
d
> by a0e538c208e5 ("policycoreutils: semanage: proper auditting of user
> changes for LSPP") in 2012.
>=20
> There is a second bug behind it: when the transaction is committed,
> libsemanage validates the login mappings against a cached list of users
> from before the transaction, so the import would fail there too. From
> reading the code, that one is as old as semanage transactions.
>=20
> See if this series fixes it for you:
> https://lore.kernel.org/selinux/20261216150852.895593-1-stephen.smalley.w=
ork@gmail.com/T/#t

It does. The series no longer applies to current main (ca48666e, patch 1
fails in libsemanage/tests), so I applied it on 29419cc and ran the
cases from my report in a Fedora rawhide container, targeted policy:

  user line first, no range:   works
  login line first, no range:  "selinux user p2_u does not exist, could
                                not get its MLS range", as you said
  user line first, with -r:    works
  login line first, with -r:   works

A semanage export with a login mapping to a custom user, imported again
(login -a ... -r 's0' before user -a), now restores the mapping, which
is the Leapp case.

> With the patches this works if the login line has a range (-r), which
> semanage export writes on an MLS/MCS policy. Without one, the mapping get=
s
> the range of its user, so there the user still has to come first.
>=20
> Until then, importing the user lines first and the login lines in a
> second semanage import avoids the problem.
>=20
> > semanage export to semanage import, and the login mappings to the custo=
m
> > SELinux user on my test host were lost.
> >
> > Reproduced on:
> >
> >   Fedora rawhide, targeted: libsemanage-3.11-4.fc46, policycoreutils-3.=
11-2.fc45
> >   RHEL 10.3, mls: libsemanage-3.11-1.el10, policycoreutils-3.11-1.el10,
> >     libselinux-3.11-2.el10, libsepol-3.11-2.el10
> >   current main (29419cc)


Thanks,
Dennis
