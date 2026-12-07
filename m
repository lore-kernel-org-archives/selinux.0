Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796673259;
	b=MR9MdVGEWFxh+WTXziuoQ/wXjb5Yqdnqzlevk1NEaRiFOV+SJEIA9PEVWJyZ6sgzsb5Y
	 u4zU//l1w+cSi7N1s5Ua+cr2RpntfpTy6c9iwlJYf4eFDza47K7n6S/ulfTghkfP+zFX/
	 3Yuac8ukOkaNjDpy20DgL5ShEA8Dienu/a9yoJlVG/3YrPAf7eAk4Xiq4Xw+PWUA3latV
	 BEIb3beq6GNmGOP0k4uJFewPCr+8CgFH9ZsvbVnMmc3DoioIZCUI2rO/cLrANJs/6TpoL
	 vWsn8rLaPC0Xh4kFXD1Uf4xiemC7tYVIsjvh8AAD/uIl5XkLmgGjPimk0LtdyYByxdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NzOpko47uhol+hcT14csuIbzYNgAO9AO03Cz2l5XeCM=;
	b=LT61jpxPu7ydKNG7e3mxZwJJ9pciRUFwzgUpLzQX1mkBoQ1EVTTrqzmzjiXt0e3yk5vt
	 LsLG0eWZnBsmCmZ5NZzGqi4H6htLXQUnjbgAimQ1bSrtx0AjNUao9A0y3htz6WORgbePs
	 pAy0zXy3UZKeTxx4XlcI/SNHI7JHAO6tYk+EIA+WiAqeFNr86D8hc3I0hMblOmontjwQk
	 WsYxgmR+KWzoKMSRXeVlwsAYVK7LlzSHFtq8H6RtzW91o9AQ9JcBneQsMUvb0U8YJrYM0
	 J+DCGU6pBS/0SKFt2LI0XCodq9dMD1aPuFxCJWq2+/Lh5CsxiHlZVsZCnK0ZWc0QFRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnkVuwfv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7E7606A33C
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 19:54:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7E7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jnkVuwfv
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso3890015d50.2
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 11:54:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796673258; cv=none;
        d=google.com; s=arc-20260327;
        b=WS4XJBPCawgxUKQzhAwWM+8anY7EjIO/sRNUQPGRyj3I7cvls4Y8Ro8jTpHovZ8VSj
         A19Z2ltnZ4bCTSCQvpHqUEKrTafhPuaImwTO2MD84n1YqMgy5gUZeKKg5H5Xo0i8JDvN
         uUKxifBxOa6EvOEfc+KA2CBKcp/KbXXXiN0WtmMDIhuUcgpZDwY89b20/5uCDZ8INf3g
         1RuS+B4kpSIWTn03ylkP+GkhAkURh3tWQuQCIN8vUy5cZYwtQvwRvl9lUWLEWoqIZ8Tf
         zdPAbnzcy5+YigFGmW50BRme+kJJnYnbRNM21thY0GeFj1YEaHBE6ey3dmbv8XCvPHqr
         bfoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NzOpko47uhol+hcT14csuIbzYNgAO9AO03Cz2l5XeCM=;
        fh=lK/wuLawInAKTMUpGo94HRrgVaFX3EaoPLGtudJlIsg=;
        b=Yl0PIr1oxYA5pvRitu89QAFJ9nGCeZQUEm4E2Arn9ugKS3UZJ4Gk/kkAgUVtaN/psU
         B9+4rQPQZpYUIn7mYzmRQbeU4zO7nJ1FHdlPJTh2n15IlczY82xjPE8oe9nV99I3aWd/
         AbCWTtbZ95CzClCcCan+x5PRZ3D+m547oXamJVT+EnNSCGJeLt2v5lhBE5kiDWgO00i3
         ehHTRZoav4Qyzupl76TKPFZiRlgP5NLFeie/OgNlx48gHV2tCndCq0ieSEDEYpL9i92D
         CiDxcA+5RIRoN1jI1v8to1BM7kFnWORvNVZYMs2FTebPcQkIOClWq6iS3ZI2DInOi6O7
         0lKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796673258; x=1797278058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NzOpko47uhol+hcT14csuIbzYNgAO9AO03Cz2l5XeCM=;
        b=jnkVuwfvFNDPCmNtSwsffopMZchat2fXkJPDf2Jp64t18uFRlfNSUeCLqTFlzkZm6p
         XlypLeJ+QcXBX68nVDZi17N5wk2vsUES+c0Y1cAhTy4l+FvXLrdD9MR7ynDHxuM5UVwR
         jYA+W6bz1aPB90QKlKvkrc6myN28DMISaQKELvVpj09vR5yQxBVfPY3OCjBOOh/AVyFi
         wCF58tfo0TPqCufOMx6w7HJ8zxvKJ9SOcgposiz0OS3WhLTB9kVIleR+Ux1oYcxGg4NA
         /Wi+l3fVnBlgWIAW4KYD6YKC/Lvscu5YESDvUBJFm2zTQi+j1k/uxGQs2GMpal8uOYqp
         Tl+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673258; x=1797278058;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NzOpko47uhol+hcT14csuIbzYNgAO9AO03Cz2l5XeCM=;
        b=hCIVZIiPwn5DfFmXY52KbBe6pY0q76jviWFC+7SifSSxj669XzGG7a4BvctO+FyVZq
         IRfygJxrkhUSXDKnfZbrjGwRjEQoWD9y46by9LQzBObWqFVb4q+U1xk2XW7evSOAt6xI
         NEFLzHBfALsHEACdilRz6civpVaPkufiFvd7jnfTnyGi2bKUMRg0mCAQ6mwybq92ij5w
         n10cLajeSnN3TIv3/0+me0pvREQ1gNQs75UjcnlRODj0Fx0N2T795s4N0H2xDfUu+ykA
         3ZPir3JXdxWUvDyedo8DjOFtyFqwLvSJTMIsqALWhfh0XQkkZvKUSFErFmvppWuSeI41
         6m5w==
X-Forwarded-Encrypted: i=1; AL+hErGTt9TbOxEK3fOW0yAfeGBZgb2SgljvUBoxPrS/35x6FUvCuCqr9tcmeBX8XTsN44GiMChXBqlo@vger.kernel.org
X-Gm-Message-State: AB4q+uEEtcHk6bsy+/vuwJUYb4C7a8JVjZlPc1ksyfTN4PKKOSktlYlF
	2qfpoBiwzpLaoTGGhSzCBrFPQsXtKSoZUJn8qGM0vSkPRn9c+wTd7qgHDpw8kTx4GIPDo2GF7gh
	1P1Io8BEDjYXaxFVZAklZauEtDRV9ixE=
X-Gm-Gg: AZFdTZceipy5aWs4nEg2bsn0n0qMzDqVl08jO6U7/9TQNENIfJSbgoDcMjL5w+Nrsmm
	/USNFinMGb3CJF+y9O0uot31O15medltgiDxWlronsrjBQEKi/W23rPncRIRpn5VMMgBCg6eCUq
	avv0HOVpmTU6J3/aq4OtdJ1AzOiuS95mvw5+VjXEBBIRp3qlOdj3fpg8GLjkR9ke9KX7ZSfIpDa
	5bfxKlO6yL78Yh4P3JVAVz1SG2IL6EhtJyxtkkzn2cxsfzNDDOVX6Eyu6PWtgf9KJ/vAjD0smuB
	3oW41ft90j07uH0ZOUyHTmtEzEH10/Kkpc+bSe6QQVkGYHssQBnel4Hi9Pt4doRpiLfsYWkZQQb
	j0StBCNVQc7QuFGNifUu5T03c7tqXUnoHekN47YG9heoojk20mAceZ9tfCUG1/lw9Ipz364rsHH
	PJR/463kHBDGYXvsm1xLF2sG/gyz6Ybu1gglJYQ51ImJkrypGtwQvgucP6fA==
X-Received: by 2002:a05:690e:144d:b0:67e:ccc8:bd4 with SMTP id
 956f58d0204a3-67f6ec87c28mr4588402d50.68.1796673257694; Mon, 07 Dec 2026
 11:54:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179216341681.27711.14564271122957760636@gmail.com>
 <CAEjxPJ4A=3_Wx74deVjVNjt3NLK291BqR8v6X_DUXNJnVVkN0Q@mail.gmail.com>
 <CAAUqJDvLLerV__ihp3AMtbrEuiOafTDs+FQC2S1RUs9zz1-q1g@mail.gmail.com> <CAEjxPJ6jVhOCFBrwREKZs2BvZAmTtFV=9mXK36b01-GwfZA+KQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ6jVhOCFBrwREKZs2BvZAmTtFV=9mXK36b01-GwfZA+KQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 14:54:05 -0500
X-Gm-Features: Aa3M54ptadm1wfTwvPTQlfIDxy3Oez_cKQJ0VFT6dh_4_L4AJgym7ya4XJMQ7ew
Message-ID: <CAEjxPJ4vDTAM=9zEbzgYBYwyJ8NOxR03zgcbUrxxMomSKroXYA@mail.gmail.com>
Subject: Re: [PATCH testsuite] tests/inet_socket: test CALIPSO over the IPv6
 forwarding path
To: =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>
Cc: Joas Antonio dos Santos <joasantonio108@gmail.com>, selinux@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 21, 2026 at 10:19=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Oct 20, 2026 at 5:24=E2=80=AFAM Ondrej Mosn=C3=A1=C4=8Dek <omosna=
cek@gmail.com> wrote:
> >
> > On Fri, 16 Oct 2026 at 21:13, Stephen Smalley
> > <stephen.smalley.work@gmail.com> wrote:
> > >
> > > On Fri, Oct 16, 2026 at 11:10=E2=80=AFAM Joas Antonio dos Santos
> > > <joasantonio108@gmail.com> wrote:
> > > >
> > > > The existing CALIPSO tests only run over loopback, so the code that
> > > > rewrites the IPv6 header of forwarded packets (calipso_skbuff_delat=
tr()
> > > > and calipso_skbuff_setattr(), called from selinux_ip_forward()) is =
not
> > > > covered.
> > > >
> > > > Add two subtests that build a client -- router -- server topology o=
ut
> > > > of network namespaces and send traffic through the router:
> > > >
> > > > - the client labels its packets with CALIPSO and the router, mapped=
 to
> > > >   unlabeled, removes the option;
> > > > - the client sends unlabeled packets and the router adds a CALIPSO
> > > >   option.
> > > >
> > > > The first one catches the payload_len bug fixed by "calipso: update
> > > > payload_len when removing the CALIPSO option": without the fix the
> > > > server drops the forwarded packet as truncated (Ip6InTruncatedPkts)=
.
> > > >
> > > > Commands inside the namespaces use nsenter(1) as "ip netns exec" an=
d
> > > > "ip -n" remount /sys, which is denied when running as sysadm_t.  Th=
e
> > > > policy now allows unlabeled_t traffic on the generic interface and
> > > > node, needed for the unlabeled packets the router forwards.
> > > >
> > > > Tested on Fedora 44 (aarch64), as unconfined_t and sysadm_t:
> > > > - 6.19.10-300.fc44: the new removal subtest fails (udp, tcp, mptcp)=
,
> > > >   the new addition subtest passes;
> > > > - 7.3-rc6 with the fix: all inet_socket and sctp tests pass.
> > > >
> > > > Signed-off-by: Joas Antonio dos Santos <joasantonio108@gmail.com>
> > >
> > > Agree that we may want this to be bracketed with a kvercmp guard to
> > > avoid breaking testing older kernels but otherwise:
> > > Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> >
> > If we assume that the kernel fix eventually goes to stable kernels, I
> > don't think a version check is necessary. Tracking exactly which
> > kernels have the fix would be tedious and hard to keep in sync with
> > reality (esp. if we wanted to take various cherry-picked distro
> > kernels into account...), so I think it's better to leave that logic
> > out of selinux-testsuite (for backportable fixes, that is) and leave
> > it up to the users to work around if the fix is missing in the kernels
> > they are testing.
> >
> > I would normally just wait with merging the testsuite patch until the
> > corresponding fix is merged and shipped at least in the Fedora kernels
> > we test in the CI, but otherwise I think a kvercmp guard is not
> > necessary here.
>
> That makes sense to me - feel free to merge it then once the fix has
> gone upstream.

This no longer seems to be passing for me (maybe I am missing
something in my kernel .config) so I will defer merging it to someone
else.
