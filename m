Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265536;
	b=Y/dlbibs1PukynAktu1QtAlXfL19htmbBbB6mXFp7EQVdMYOsye+Dd0Lxfk5wzJO7Ip4
	 WTZ5zGfieLXg8Mi5ueoqegXpIaZBPnVTe1bhSUsjOtNBDnMkxZ6Y3r3pzGKaT7q5JJNXt
	 rxRf9hAA1WUPD2yRChRvsZt/70IcX2FY15SJFp5X7RiyNe5kyy6Nt6oBqEbhczCXngz7J
	 WR2QTNG89S8ggQliDoatvlcr0qT0uulDtrH9WLJKq2IJ5e/jfPNBNx/mQqSq5yGQ0pNC7
	 8noik09nSKRyAk1Jts+Wn5+NZfVLHCby/m2GDJ4uY++Xj4nJozzL9VnudLCcGz6getA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
	b=ZET4f0bK7BLoCP5H9ZBQCSm3b7OeWzS7n3c9t4ZLYp2U+0yUTdEIQzDPdCCM4AzDM3Lg
	 DlBk66J0QHp3NLMRMXxs3XBmbdslFQ2hXnyNH/igwxTq+TEchyVZzTyEk4sgW1Khodd0G
	 iu4531NKzQeAl6xaaN3G88UimmVdaUG0nZB46aIUrOGW9LG3hNs2jqZLNdEpSL/CeTf0O
	 OcHQLkcbiPH5M3pR1bWpxKcw/yKawK8lUb9zcPYwnL8/kA9TBHdHM9pOCrbu5L0/lMygl
	 R8ARjnf6QCPU8Zm9D+lu7tnNNE4hUhMnkn5pgF839peKrpoMjrcnOHb9SD7x3R4uKgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XfIyXJRO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23477606A333
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 02:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23477606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=XfIyXJRO
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so7426616b3a.1
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 18:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265534; cv=none;
        d=google.com; s=arc-20260327;
        b=PGb65qlaQ2Sex2bIEh+hrs8kYOk+f3WoszSzIpXWLScB4PojIomgfMcgNp59M9cWat
         GbQ+Cx2NnH9E4V3oh5jJbnOwu5+V7ezCyIGu4G4Re8PyZeXS1J7Uv/w/rbznp3w9FPs0
         4XeqzAkQwYNDaQVMl6MgGfBQz65cvcnaVOe1CQ3273ghE7lUU+4wGpp955Xx+s/w1vt/
         YX8rdVcUgfVeFYG3o3wejEOeHjEuv+wQPOA7SsXLU7OMZUc9iXbt8rhALkN9shPjsnAd
         UsggVN3G9pyY4tmoHWL7CIvkSQZ9YUpx3a1sqIRnWJmM5gu5E2mB2Ym+VXNqa2vxItn+
         MvwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        fh=P6GFKZYqBY0vUePYUQy4qQoXh7sYpHn7cBQUjfGCMm0=;
        b=cc9DZzGc1wEw7hzZwVXty/qd1J8JwgAJBVOnIeNvqzmKmqxqPnv6Gg0K2sTSFpwGJm
         RKCpMIGERV+jzJyOuElpUUMmyvXcAAOOpXxF5Ehoa2R0KFyk48C484cf67Z5KjttB7z8
         VchNmvc7bAbY3HMNzWq5StASghBpG/c9B0P4ffiKbxYhjKuluPG1D1HN0pa5Jx9LiXNY
         wx/di47PhA0IVUCgqcA/RASxC7SWavdo0N4pOrrOAmagBcktSxRjBItAC0NrdzQYSrxQ
         Ay1GFoaj0mpqKw0kT4/fXZZi9O7jsxbpqU9uMU6MJiDBTM6xVaAeY0vmhdsZSwMzYPDm
         pufQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796265534; x=1796870334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        b=XfIyXJROeMU4JueSpCjq5xmgOIw223jwGa/tJIo70ZFyvtDDF5GqQoWjBQ3/5KgzXZ
         lboEzt9M7ubZyQ+3FFvTCYeYWm/OfeZbORaNwum39y09WiwthTLhmnZdReAhYDUEyY0K
         PbANRuxGmS+vTCM1PDbrAOZrGhXSe/9nUQtwNzB1tOEhnKmCLufLNd8a7E4ouCiYkoLM
         OOrVS6szX+oWxz0XDxOWTXloR8i8XJ3eMFod8LggiJ0OgzGci0AB30XQGvto/HA/BH/o
         h8ZZljzCeA/EdVB9/dwJffe2FUDdglzCPadf59bJqBt4qVaeRWjdr2m/pqz93sp34G4Z
         Il9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265534; x=1796870334;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rqCEcwARz+iELWpjUi0YqLk39O9ZS4GHUZKpvRMpjBo=;
        b=bwWZSyi8G0Fn3OU9fnTAOIWU4IjctZFKgWG5s7gLf6RaVbQvMIIdgx867Y6rWrAiVB
         68rLDqTUBk34q7KeJyBO3Qfm3cE3TT3PjrBVcYZmdkZ3tZt3Usg8dUiCExK30fBMK6Vl
         rnXGeJ0smUXMCYmOaK2IYH/gh3wqoq64PwkrvYQjb7k///cAsK+Y+rcC0JYw5nAzgDgN
         R2Y6Ag2mVB5scrcoMS1Kkoe1YVY9NrtRUD8978B7fsADp0RhBeH8MMJ9V/jCa/KQqWAp
         tx0oKS1eMgnBxyNuolyAhbrYerWJKM8AIeqAGQPNE6gC9k9YuGMc/OLlvG1aCVm6OutD
         uggw==
X-Gm-Message-State: APuU4Z8aak8b4HmN0trrC2uZCiqp6TfjPXlbHV384PNaEY44P2FFDyOp
	39AvZr0fnQCbl+AP+8pTwHGU/vn7R8KJQpVE/zKx99fS0l7UstLO2qnOUGPlvpp/KOrbiOscASe
	efVmr8J+mzDLPMKhPDCeyVsISzdM2wpMLnOD7l87TxUZMlbkzxFzw6YTnRXY=
X-Gm-Gg: AZFdTZf/9QrcXTswu0byH/gWMkchsJZlRYS/dfq28Nl2g4BSq5Jo+llnAOMeVLHIIzs
	A2mC/jtEUXKmhcHDkXzN5SdxuKj6IjRonXVE4MUaT7lpTPgu8+GSBmD3l3NaxrzE79uFhrNdujS
	3nkZkd7L4ckeqZbtrWCO2wlPOdoy6OD2Vz86TSsECPKHF2qm51HjeDAQ6ufjg+cVWVHTpAiiu3x
	W6t4BM90YLSwMH75/Tx5K8ciAQ3DGZJ7Sx4cPQLSv7fqW8zNUuGI49axHP3WwAAjTy3kCIZzrbz
	YzTD2D+RIHA+cxeWtZc303fWKX4MhgDVKi40KtOCC9ddVI9V960tHikfDF7f2Zta5y1GSJXH5ak
	IWybzB0mXSL3n7d2VXrsgKUX2IlcZTTm4q0T5UAfdveERCpacm4VbZuU/qkEjjbiJSq9t1yRR43
	KwNKnRColLmyW74g==
X-Received: by 2002:a05:6a21:920d:b0:3fa:c1f3:5406 with SMTP id
 adf61e73a8af0-4014b56428emr43516113637.12.1796265534287; Wed, 02 Dec 2026
 18:38:54 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260921133145.17768-2-stephen.smalley.work@gmail.com> <20260921134830.ADFE41F000FF@smtp.kernel.org>
In-Reply-To: <20260921134830.ADFE41F000FF@smtp.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 21:38:42 -0500
X-Gm-Features: Aa3M54pm-wRk1Tiw9z7sE_zAwg54HhhyARoKiZ_Xlfq-tknliCPpVg3-PzmimBk
Message-ID: <CAHC9VhRKkqfZNPyti3zryYN75=+hYxyp=QetqJH0vmTFmbSz3w@mail.gmail.com>
Subject: Re: [PATCH v5] selinux: implement namespace_init and
 namespace_install hooks
To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Sep 21, 2026 at 9:59=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential issu=
e(s) to consider:
> - [Medium] selinux: audit log records ns_id=3D0 for all namespace creatio=
ns
> --
>
> commit ee58aea3229beb02443b58cad2bfbb58dd22830b
> Author: Daniel Durning <danieldurning.work@gmail.com>
>
> selinux: implement namespace_init and namespace_install hooks
>
> Add implementations of the namespace_init and namespace_install
> hooks for SELinux. Corresponding permissions are defined for each
> hook (create and setns, respectively).
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > index f2394cf6646e5..cd7ec2c90d1d0 100644
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
> [ ... ]
> > @@ -7184,6 +7211,41 @@ static int selinux_inode_getsecctx(struct inode =
*inode, struct lsm_context *cp)
> >       cp->id =3D LSM_ID_SELINUX;
> >       return 0;
> >  }
> > +
> > +static int selinux_namespace_init(struct ns_common *ns)
> > +{
> > +     struct common_audit_data ad;
> > +     struct ns_security_struct *nssec =3D selinux_ns(ns);
> > +     u16 sclass =3D ns_type_to_security_class(ns);
> > +     u32 sid =3D current_sid();
> > +
> > +     ad.type =3D LSM_AUDIT_DATA_NS;
> > +     ad.u.ns.ns_type =3D ns->ns_type;
> > +     ad.u.ns.ns_id =3D ns->ns_id;
>
> [Severity: Medium]
> Will this regression result in the audit log systematically recording an
> ns_id of 0 for every namespace creation?

This will be fixed with the patch below:

https://lore.kernel.org/linux-security-module/20261029-work-security-namesp=
ace_free-v2-4-65591dbba7b3@kernel.org/

--=20
paul-moore.com
