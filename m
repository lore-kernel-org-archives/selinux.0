Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517140;
	b=uR3T2sPkSmd8Pi497nnFfym1tGNEGmV3owPHs7gOTryhgZtrN28tFpqjHBWL5w64rl1L
	 +GpU53yZb7RLXy7tYYQRGbG2+qRCmXXT4Wo3tqqsrdIkbVAj3q+z25mO19FeVeX07E3y5
	 ErocXI4/ZULfMLLQE5O8zrdfGolas40Gee9/6lLtLtSxIRliMGCE5jQ8WLunzuNLfHgSk
	 sHRZ2nRLKy5e9QMDvRIPdA8p+Y3BpwCo+4aX4YEgScXBGOUmRDGC+KrRZ/MmXjKsvG45r
	 J1oiExFbBaGrEJLtmUQYjCX2+QaVSMJkVhCaui4Blm9rlnrvwfwZWtsVGRjuNHzY5Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fGiGRY6ewjJjjy/PUBDqmH0eKIch/Q7TvI4UiVD9Vjs=;
	b=cA6c6lAzPccTC6pUIpy1so0qA0gBR/rb87LGxzv2iDlRdXhTslNlT7jiE1u70IKw0/nR
	 znUsC8frv1vxB34So2gXGmG+5UZ1nisgAK60f5fK7L52CpMZkpqgMoBedsxE6WuvXN0Av
	 0KCITPGcOd7q556Gc2bl1b/IUUqe+J/IGx9BpN4ijZgO8lyb8Ef/sq1vEqs81CCJCMZqu
	 beq/uhfuYDm9V1yhHLzjbnYTBU3KAo35Y7fBvoF4xOKX5joBflaA8QeItZkzqziXtF31g
	 6rvbbpSP8xu1WhSJsEsqs+fZaYyUm8BiTPKIUi6ENjggrgKz62DpCStYKOEjJ/UWSQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJYmnBjE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6A2606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 14:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F6A2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJYmnBjE
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5c0d8a835so6954577b3.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 06:18:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797517139; cv=none;
        d=google.com; s=arc-20260327;
        b=q3o42HVqvERPV6QRHCuTzYqXCuiB2/eWT20FQDTLHq2jVZ+r6rjg8EE1t7bLQXfaRa
         g/Ow1J7VllYsgwRBxPwC+1AtCSHZqJz+Lic+STCnzGXRy490h+djpz96TK2II7psBYQF
         2U866dAA5hBkIAg7XVtII32NeEun47ZeSTjmsTSmDUUHi6Z3nHBPFvlj+1sRaGxGapGg
         Ij2nDoPOHUyPaNjX5GIzJit4WaxbFubTR7bR/mzCzbWKh+LXSsqvf1pl7GaTpM4Nv3rI
         CG235z4yxIcbZH3Q78nz6VZjITz62LYNwAxCWxFxWbHUV+LkniOfasFImYfMOuJta9UZ
         7JqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fGiGRY6ewjJjjy/PUBDqmH0eKIch/Q7TvI4UiVD9Vjs=;
        fh=wOpRchjx6/pVT2Lw1enCA34JTwS0J4u52TpHsLHU8tE=;
        b=JqjhPSePDPTvozCmeMjo8GUz/PSMvMqsK+yRjgj/z7Jw8isrMI+02oTHgYxR4NgZ8P
         tXLyxpo6RhMovAF+fo2PlM6wzLwwDjSMFZdg42IiTmm8jLygEbA8P6isK9Mzew95eFdx
         S6im0sSrHYFW1PbG7rrSXI/9KlZMC+o08L/sLLcBouWcrBPaRx29q+he5Mo+Te0qUixd
         zGN8GjrPNPPevdJ5ecxPwwmmt5LcMwRTJCJqBZ+iafn4eXzldO1tLgfXAR6C3svKDkIj
         HybwqJhxzxjAKVodnrpdWPINZqB1bKGey8IrwqFEnvc2qIc5Ff2t3fP5G6byVisDJV+V
         PnIw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517139; x=1798121939; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGiGRY6ewjJjjy/PUBDqmH0eKIch/Q7TvI4UiVD9Vjs=;
        b=zJYmnBjE+onEd2zcbf6pCU6uRoi86J2jlIoZgSoJEN3Mam1WjJDENHS5M6f83Of4Ss
         RWc3J029KOhGEdi/yW/SMZXiizMJ4kNJRPLE7LZMQoFcsXLOOeJrRM6f7IPUEEtaRYxY
         wVcUClkie8nONZmY4AscMhYYugQBeF0R/SQFkG4nRWzqjE/6LFBwDvdeAaAWPV7DMB9w
         u2WPRXqaZOT2QYec65X1D4BJMi2ScW6kFK7e2txsG1qaCcap7TttquH/Nf1vg4yADNjn
         CHqwHoiWNeOafeideDm1raAjna+OpQY6FFmWxsKYZ/omJIhxSKdfAnUGDRwSUNqjmrJC
         1LdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517139; x=1798121939;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGiGRY6ewjJjjy/PUBDqmH0eKIch/Q7TvI4UiVD9Vjs=;
        b=HmgX3PBGOFz8bcgq37jId0LTOX7PIAvEm8JkZ77TYhoHydKy6qe9ky2lUOpMDKpryz
         6laO2aaTmV1Ez3HvWWoOfpHuWLRdEN/cTYJRvBFQ+JdfgIHYW8dJBecwXOA4lDsbio7q
         Pf+UGf5p8zx17Vf/BDpI50WA+bbGvmXKCepO441qwpn4cPH2iPuXRpMPaJe/R9p7Q86O
         Snhsi4BvtutyosWsHAVe4wUwwfs0W0knn18606ymyoxMTplRchsExh3NkZcoxD5R2U64
         1/k/kz3MVS7Z8xngim5scP7IcU8Ai57cKiYlx9PkiUI19oV6KfV6vteVGvOyGCyExdq+
         JyUA==
X-Gm-Message-State: AB4q+uHro1k6/JPr9Nxn9PCAYAgy+wS+gfB36cVhM4Xr73WiBNbVi7wp
	WT1prcFZMPjjl8cXRWzmHy9D5C9wF8kdoTp4TGFyb6whT/GCKzGaeozMezRIwZewcVENESyrKIu
	2fW7zwDGRcI/XwqBDChZSYRKjmcxlT0ZqW3+Y
X-Gm-Gg: AZFdTZdnsIWlfqhAqqvS+YriCJhvnAEpTSSp+eU+qggasHWa4ctpDRFVNzM8F6uABy4
	SL40eV+mXZBL49oHlKa6IR/83O8vcmacob2+bIaD7BW9pWSSWRSxH8fBIud6hdIrQQV4zrvGWba
	P3hW6qY65/iKTYrCkcY1dvHdh1qKSKCL6aOlfk9sqCFxEGA2HNlR+3WjBUh+VHSO+pwFdbkMQjw
	eo77Th2kpWirDjHvsGdcJHsVojhA10hApY3L94FRTsIV5Rw3oU0oKwc0VHa9nCmmU+WRlflQgsr
	UF72nyuEz9YSd9CeLG87jysQJZHtrZ/rWTX0ZK6QrC8zuodPyp9SWfahH8ggmEjiRLKrGP/RoB5
	77FFGr/WKTqviUL3cF87lMlq7loXD7TqJ+N4sWYNjuah6jm1BKrG1Se28COIHoj4uHaN2Q8ftoe
	kFqKw2ndB6Duez+feB0sdT5/g7KMCbYMegQfNGH24HCt3COaGCNQrIktnUXXwkX1ZFKuaGGD8dJ
	XSNJDx+
X-Received: by 2002:a05:690c:e193:20b0:8b4:dcac:39b4 with SMTP id
 00721157ae682-8b7d89f45abmr5812067b3.38.1797517138928; Thu, 17 Dec 2026
 06:18:58 -0800 (PST)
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
 <CAEjxPJ5JmOo1Pjh873S5pccegOoEO6g723Fw2c-+4bn9h1-e8A@mail.gmail.com> <kgVJMwCKJrHSsXma20Hz2fvwl7FntM1YoJ33sWuoTtCY5-tJBpKdvn-1mBXHXOxNVsOa7CLSjFXOKU7FW2xw_Avmg3EZzjJ11IA7NV2hNU0=@pm.me>
In-Reply-To: <kgVJMwCKJrHSsXma20Hz2fvwl7FntM1YoJ33sWuoTtCY5-tJBpKdvn-1mBXHXOxNVsOa7CLSjFXOKU7FW2xw_Avmg3EZzjJ11IA7NV2hNU0=@pm.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 09:18:47 -0500
X-Gm-Features: Aa3M54rP257Z-jxLrfhxYb8DNE-Hj1Ni20bFxJwQg_5CSQ56_xCypixgximeuOI
Message-ID: <CAEjxPJ4-ShrsvD=jQZR5V0RbjvdheFUa8a-HpReno0bMSWYQGQ@mail.gmail.com>
Subject: Re: [BUG] semanage import fails for a login mapping to a new user
To: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:58=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> wr=
ote:
> On Wednesday, 16 December 2026 at 16:16, Stephen Smalley <stephen.smalley=
.work@gmail.com> wrote:
>
> > On Wed, Dec 16, 2026 at 3:23=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me>=
 wrote:
> > >
> > > Hi,
> > >
> > > semanage import fails when a single import adds an SELinux user and a
> > > login mapping to that user:
> > >
> > >   # useradd probe
> > >   # printf '%s\n' 'user -a -R user_r probe_u' 'login -a -s probe_u pr=
obe' \
> > >       | semanage import -N
> > >   libsemanage.dbase_llist_query: could not query record value
> > >   OSError: [Errno 0] Error
> > >
> > > Neither probe_u nor the mapping is there afterwards. Putting the logi=
n
> > > line first, as semanage export does, fails the same way. Importing th=
e
> > > two lines one at a time works.
> > >
> > > I hit this with Leapp: after a RHEL 9 to 10 upgrade it feeds the s
> > >
> > > The error is the same as for a mapping to a user that doesn't exist, =
so
> > > I guess the login check doesn't see the user added earlier in the sam=
e
> > > transaction.
> >
> > Thanks for the report. I can reproduce it on current main, and your gue=
ss
> > is right. seobject.py looks up the SELinux user in the policy, which do=
es
> > not have the users added in the current transaction. That lookup was ad=
ded
> > by a0e538c208e5 ("policycoreutils: semanage: proper auditting of user
> > changes for LSPP") in 2012.
> >
> > There is a second bug behind it: when the transaction is committed,
> > libsemanage validates the login mappings against a cached list of users
> > from before the transaction, so the import would fail there too. From
> > reading the code, that one is as old as semanage transactions.
> >
> > See if this series fixes it for you:
> > https://lore.kernel.org/selinux/20261216150852.895593-1-stephen.smalley=
.work@gmail.com/T/#t
>
> It does. The series no longer applies to current main (ca48666e, patch 1
> fails in libsemanage/tests), so I applied it on 29419cc and ran the
> cases from my report in a Fedora rawhide container, targeted policy:
>
>   user line first, no range:   works
>   login line first, no range:  "selinux user p2_u does not exist, could
>                                 not get its MLS range", as you said
>   user line first, with -r:    works
>   login line first, with -r:   works
>
> A semanage export with a login mapping to a custom user, imported again
> (login -a ... -r 's0' before user -a), now restores the mapping, which
> is the Leapp case.

Great. I'll re-base and merge soon but if you want these fixes
included in any existing distribution, you should submit a bug
separately to the distros to get them back-ported.
