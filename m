Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532340;
	b=iDf9GDkB4rq5j4+gStoI28u1MlMp5gYXwd2XIT/m8OICgK9eJgWQBOyJn2DzP6LXc6zk
	 0F2ofN922yaQIKMbSqodWwK6QACAiJY0DeKiZEuFphtRM+DSWkluw5Oa3LpoJ2/hZ2y2T
	 42v59LTmihgVENyLofmHbZsGL/I3gM3dmQeCa6VO9R+x0LFVDJNrDMU2bh7KIThf6sQtD
	 44kOv76I31JGq0w0R1k1RL9jF3CGfB1DqhWwInkhyBovHkz/IqedFhP48u7mWcykuf1n7
	 9AJXdmaUAclB7dMYS0hEOlXds2Ik324nYtxzWHO3dKUzJgE0D7tMiW1Xufg9abkVsaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=uukF2Op9cy3PDyoXrIeEl3omlcgxdBbH/BX3qD5SbNQ=;
	b=FCqLqUT+sXvLJjTLN766pCyIHBpg8Sdq9d9ts88XRjkH25m6OdEuz/I62RglCzEyoSEL
	 rUjB1soDPBTLVvyOYGBAattGSncFhEtNR16CpHn+T5peoJ5MtmlIsjHkI+8h73UK2oAOb
	 4DkRbDrKzOO/OYZktdII1QsB6/RdyidTIhMBrYzU/fIE/+VaVcEeCMmi19Og1BscyFlsv
	 uGivAXgXRzLXK59fTklnkFiokZstxaZ6sZmOojMEleno59rVkMXFAyXrbMgw5Zlix5qOJ
	 PLpcBgAY6oz6bTvlzJ2StE+XLSHuLg3IU4bH8eSk48+vDEudXKQCtPqeeIJ9LVE/VFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2QVhFh6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B8606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2QVhFh6
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4d26094beso9929757b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:32:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797532339; cv=none;
        d=google.com; s=arc-20260327;
        b=TVKjMSqk6cJOwSjpXNbcEAYNEURQBN/70qIyVYrTvMBXWK5eocthkWwLNC/mpCNs+L
         0ntWH/Tg0hYKvWCX9fvVUqcGxPgMNyUKqnZxxhGF+go8R9Dz/kbXEX/OeUiPq6sr9uTc
         bMt4mFbfQwsG/yTh2IHJu54GsZj9OWIsSOYWb0rtUolhIlzJCrT+M5ntm2QXIB/DYP9P
         MxaniHZIdk55ussDGIw3KcxSeqnnzb+J8tzHgpXYcci8t3C/9OlY1WQWOhMwCPwVaIaJ
         9kfRT2Wh7UiqBkmwNBiCvThBdVxxsZhOeDDmuywzezRfvynB35yTiOAucFvEr3uL6UJS
         HI7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uukF2Op9cy3PDyoXrIeEl3omlcgxdBbH/BX3qD5SbNQ=;
        fh=I2n8hkiMZADqKm8RjqTGT6MUNl4LJeFlDeqCI+1PPkg=;
        b=SQABzCSEczZNUHvoiednYhI0wgjAbricc2N4Yh+qiw7H2HEHf5shVXd6y5x8TgHcjx
         0KpiUCdwiynBOz7GPyR0tfEPCpxY0KNOecqbL77yq3ATRypvvyY7vICl729Az3RF66OQ
         KOB0JS1AERTx3/wCbQzV9f2xdx9QlDONumZ21i8erije4fp+7BREKPy4VRZ7ted7Rosw
         6GLC+rax1omKo1hWWoBxxAw6djx+lgVp04dM3zFqBM0MNfYfIAN6h1PhYHW/F/+bHzZh
         znVr3i3x7cnVCwgkEzpGvdBHCAmK8S2q22GEowEIM/NWK4vgrCv0KCQ0s0hNp27wo1Qr
         DhkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532339; x=1798137139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uukF2Op9cy3PDyoXrIeEl3omlcgxdBbH/BX3qD5SbNQ=;
        b=S2QVhFh6K9hxmRrcUYTAfImJfXBtMCaz5weBSFKoagcE31MiQe7s2qEYddHN14beOV
         SU2lrmwy9f6PbE3NBJrDLHsI/SjpV+vCc1fa6jeb8xrJ0ziOHTC+c4+P22YxMlKYW/2z
         ZDu6iP9BY2UZmsGXtGfWwk5VCSUXfu8SUj08655bB856euSwC1LsKtErLOsTJhcdeVpU
         aIMqjxizJuRuzqnfMuZCwIrxOCgiYLuD2RWcOQyOweh/zTxOHIGg7O9/kgz9Gu63GVC4
         8KhzXbmySQBXJsZPr/lLKpfNw+ZJjEkzc88MYKUBienDgqxRzHgYu6TSw41lz5mOuSOM
         k/EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532339; x=1798137139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uukF2Op9cy3PDyoXrIeEl3omlcgxdBbH/BX3qD5SbNQ=;
        b=bJH1OwEuU3TuhpRihYZM0nZ0Zltd+IYQAg++urGpQvMgn8KJ3P4MirTkvOETV04X3D
         GDVagq1092Bx7gfTzulYw3EDSbyv3Z1Hs9h2A4a9TAwzQpcwq1GX5uvGYBjgnrHjCRZn
         rhggINM3bddyEjTe9WZGAtEijitL3wbAFgHRxJfZuEHyB/jxhuxOeRMNk9ZgBSf50yzp
         Aej0BLEgQXMdMZTl1lohoAXvkOEAFkZSsk5aDgGUl+IrDxgS66X6fRj8jko9wbfCo7OM
         m98zjIinw8ra4FZs5TKrPPYR8JwWXL/vM+9uqrJmDJusC75XILSWNlng7ZxG8GJlYqnD
         Ly3Q==
X-Gm-Message-State: AB4q+uFckaNudMBRU07zfDAr6fw52KVPzA421pBOVHYCx+0YqA+GOSl4
	ruPT+OBVoIvXlp3kd1a9Dq6BgzgBxk78iIBAB85cdU25/o4qnvVBMGscknREDjz52tuRPJ2RuZG
	AyEUHVvg4k93HmDNWc3SYGDCUNpAO14c=
X-Gm-Gg: AZFdTZdn6x6sVYp98NfLIryQyYMrRubmUnZ/FdtEcpIZt66CYDIfnfEvdE3nFu78jxq
	PAkMnSdAiy9wmvUr9sOSP5OqBj44DHTQwtaUXLlO8IpfsR7jFJrJl8qP1f/UEarJa2vy8fs9m2T
	UMahnmrmIHu3fHZXjFiDlFSuidNzenyVxSdPa+M15TXl44B63UlkUnPZ3ySOkuGIAi4pLO1FCrm
	c4+1dMesmzP47fcwEU6tcOWnQcYJzxBqQeivyxk++i/BtfKxXZ+3fMOeot4azlUB5ycrRVHJfBD
	oqxb5k9y/QbR/ySV9NbCYd4r9LwC6bzlojkzMyr9r4tnj1YjzccUTyuiYF4lyo20l8vmrIMC4+l
	VXY5/qcZgiWXU1IKS90btdrxiCthyj8ves4qG60dlzMe5enxpmODJdBXsCeQ9qp6+Rc/9rXVB1F
	15NDPGP9lsFtfcDK9y2i3LI/h4clsXA4fFkC2unhP8ccq1dN+apIKbQEpX9X2PJwFGpt+9nDSt1
	9YXIaC1
X-Received: by 2002:a05:690c:fca:b0:8b7:cca9:1318 with SMTP id
 00721157ae682-8b7d8a046aamr10592987b3.48.1797532339023; Thu, 17 Dec 2026
 10:32:19 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
 <20261215205317.462-5-bsloane_git@owlcyberdefense.com> <CAEjxPJ79zwwe0S8XiKccVtYoffBE=HYiaWSx_FHc=Ddgg-cNRw@mail.gmail.com>
 <SA1P110MB16610A9265742893EE3911D5AC5DA@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
In-Reply-To: <SA1P110MB16610A9265742893EE3911D5AC5DA@SA1P110MB1661.NAMP110.PROD.OUTLOOK.COM>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 13:32:07 -0500
X-Gm-Features: Aa3M54ruybTpODVoiI-15FON9Cy5LC5Y_hGUsHJxJvlwQIioHQbU8waHEVVf3_I
Message-ID: <CAEjxPJ53ynTM30VL4DJZWcgDfP8ezVkYAdcLQONoo=U+DHdXkQ@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 5/5] mcstrans: Support relative includes.
To: OWL Patch Submission - Brandon Sloane <bsloane_git@owlcyberdefense.com>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"Sloane, Brandon" <bsloane@owlcyberdefense.com>, Joe Nall <joe@nall.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:17=E2=80=AFPM OWL Patch Submission - Brandon Sloa=
ne
<bsloane_git@owlcyberdefense.com> wrote:
>
>
> > >
> > > diff --git a/mcstrans/man/man5/setrans.conf.5
> > > b/mcstrans/man/man5/setrans.conf.5
> > > index f63ffd0c..9edc498d 100644
> > > --- a/mcstrans/man/man5/setrans.conf.5
> > > +++ b/mcstrans/man/man5/setrans.conf.5
> > > @@ -25,7 +25,7 @@ creates a new domain with the supplied name.
> > >
> > >  .TP
> > >  Include\fR
> > > -read and process the contents of the specified configuration file.
> > > +read and process the contents of the specified configuration file. R=
elative
> > paths are resolved relative to the file containing the include statemen=
t.
> >
> > This is not true when setrans.conf comes from a fallback configuration =
root,
> > and that is my mistake. In my review of v1 I said that joining the incl=
ude to the
> > nominal directory would also get the fallback lookup. It does not, beca=
use
> > glob() runs first and only looks in that directory.
> >
> > If only /usr/lib/selinux/mls/setrans.conf exists, selinux_policy_open()=
 opens it,
> > but state->filename and state->dirname still refer to /etc/selinux/mls.=
 With
> > "Include=3D./setrans.d/x.conf" in that file, I get:
> >
> >   /etc/selinux/mls/setrans.conf:2 Could not find included file
> > ./setrans.d/x.conf
> >
> > and mcstransd exits, even though /usr/lib/selinux/mls/setrans.d/x.conf
> > exists. If /etc/selinux/mls/setrans.d/x.conf exists too, that one is lo=
aded
> > instead, without any message.
> >
> > selinux_policy_open() does not tell the caller which file it opened, so=
 fixing this
> > properly probably needs a libselinux change. I would be fine with docum=
enting
> > the limitation here instead: relative paths are resolved against the di=
rectory
> > under /etc/selinux, even if the file was read from a fallback root, so =
a
> > setrans.conf shipped under /usr/lib/selinux should use absolute paths f=
or its
> > own fragments. Commit cf7f7f16e92d already recommends absolute paths
> > there.
> >
>
> I'm fine with documenting the limitation for now, but I wonder if there i=
s a bigger issue here with how fallback directories are handled. As impleme=
nted:
> "Include=3D/etc/selinux/owl_test/setrans2.conf" does not search the fallb=
ack directory either (for the same reason, it fails at the globbing step fi=
rst). As far as I can tell, the only time the fallback logic actually works=
 is for the top level config file, as that never goes through globbing. The=
 fallback logic also interacts with the ability to explicitly set the locat=
ion of conf files introduced in this series.
> Maybe what we want to do is move the fallback logic up the stack out of t=
he recursion, so that it only applies to the top level. As you say, that wo=
uld probably involve libselinux changes, and may introduce some TOCTOU conc=
erns.
> If that is a change you would be interested in, I can add it to my backlo=
g to take a closer look at later.

I don't think it warrants libselinux changes unless we find another
case that needs it besides mcstrans.
There is precedent for individual components handling the fallback
directory lookups for their own non-policy configurations though, see
sestatus and newrole for examples (and there are more). I should also
note that the original mcstrans developer has stated the intent to
pivot to a rewrite of mcstrans in Go, so while I'm willing to take bug
fixes and minor improvements to the current mcstrans, I don't know how
far you want to go down that route if it is going to be obsoleted.
