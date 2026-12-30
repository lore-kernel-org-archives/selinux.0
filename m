Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798591207;
	b=SNpQBod/qlh9f1yJRXCSmKb0unZFd0ilUnDgdU2rap/DSN03VNg4wyq9187g1AkIQt35
	 npGnQ3t96yfcSHZ3peq5yysXf9ObdeDyul6S0Z++QRxR6AusNKxhXaIlIyMlbocT0d67x
	 E048BYEAxuMGQSo+x4olOXGBPLORipT3uwg68wy2aNBPWNpOMoNm09XrnWHPdDXcLxUPi
	 7A4plCVuN2GdXGJxOq9bKlYaXeFzkhOk/lOAFc5VTkO6SYSkNbkjS2z9F0XXpidftvLnh
	 8A3LSL6JP+b1ZN5rA02Pl67uC0JbpDIUMSPITe4EnkQwhj9ncNiLffHdXa5XlHo5Wbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=fyqiVYNRdlCeuKl8MU4XvnE8iFIO6p8tXJqPoFSYx00=;
	b=a7w2bktWZMCT+xKnUnI3Qt52xpAU6ckjwGF8dPE5aR9KYwBYMBzfO/NfEUTUItAaYOWb
	 EU49MZnZx66B++EOwNot5o1B31qYvtgQwkX0FRmNfHGrdbD+nFWk/TP+L0Cf52+qVG96s
	 hJRGMgIOZFU2EqVu1QNAGw6L7cmyXsDw4w4ZomsIq98+g0wqiJ51BONxYHRp0DBjVFUqC
	 o90SMTnUggI956rbrEgtn9s3SQknyC3K40slylIzHko4ThFJ/MGoVJi8xtsvHYbfT8Pod
	 tqpEf6ejAHrkE7tuHLQ4svRcr/OWfW6dYw2331fvbZ8lhb/oe3w4mgVfH8qrPeCon6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzcxMbPo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A748606A31F
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 00:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A748606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CzcxMbPo
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f73b7093so63734947b3.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798591206; cv=none;
        d=google.com; s=arc-20260327;
        b=k5OOsoLMdAzJwQMEUDZTJM6EuIYitkgkbQMcPRYdmJ2ExjUnDPwHZ5ltmJ7DAsP9nl
         6CfDLVtAV8ZDqVJqU/GTBPx8ZUmqrjahK4+Fs/ekGHiytWlplgykulBQa/a7WDDEMTUV
         0WddFfZbgrRy7XqUhgmj8RLuw/gdu2CrSNCCFTRAti6DZbk/8tHXkPNEk79YZPksCdE+
         dCZ7mVHH5jd0uZplMG5f/v5MJOZsEjgpoDpdt94N2y15OLnjuJhGqRyX53SpgN18gNIh
         pdeFAaxInGnnryqzzuEMW2bzqtPDuva6ZPuiJfa4jDomhCddxp4RFwjBlSNf2kwn8cJF
         h0GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fyqiVYNRdlCeuKl8MU4XvnE8iFIO6p8tXJqPoFSYx00=;
        fh=nLVoALUFZSrwurvPQjFmXrYPz3Y3dOfHBU72wNgkLVQ=;
        b=HI6oL+duuy14kXdCDrj1DbZGyqPO5sqnbldrMf/ivtnbqnNLb/U8JyjXAtofairzDm
         9LNDuy3RLLahSg9gPFyeGu2j1raivxB8/BR+PBGL1BdpauexNazz6FCabCj6ABg7J0D7
         xOPARi86eXwpqWTgoRlQmtULfs52IrSi+GQupXxvGNsgTiqhIwqP2+o7e5iVgBqXT9Br
         x9dEFBVrMA0uxIs/zXTqAQIdKO22FpXKtR3jiPg+G1wvhWvnplSQ2hYMwef0++uMqEqJ
         WbFxNrlP2clEneEH/kT6VUmWYpi2WQBcmcTcROST0CjqaVmZ/ilj++Y8GKnSlgxY03dF
         QaCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591206; x=1799196006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fyqiVYNRdlCeuKl8MU4XvnE8iFIO6p8tXJqPoFSYx00=;
        b=CzcxMbPoA5MLBpwzEqsSziVbqHgX/6P2nP3ixr6a/0+2b0X1EqB3FgnygiAyuDaya4
         oqUUwKf5fBYvrcUzvTw5NDPNOzKYP10E2vjFZOxWzLSwKjdGsuCFAER3AiyUSZzPos7Y
         +bHbu3cxyeaH9yl8Q/7cseBPDAg2PtbysBcjINDwj2rc/lLc7GGHQ3bklCI/IZ2Hv+i6
         gytGM+zn9Urff5gY25Mz2ffnBtWnbCHIQHBuSaumE7fsfV2A90wdm3jxatXxUBFdpLgp
         T8Q7vB0HJMycDJnx0BX6tlWr6XJZkrdduL4zhYucR/Zu1favQyvbvnDLzh64VRVw4hYG
         hGig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591206; x=1799196006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fyqiVYNRdlCeuKl8MU4XvnE8iFIO6p8tXJqPoFSYx00=;
        b=lNtPyOfm0M6q6eskOB0v81cilpv+QiAhOXCDgR/RIiE46GZRRnv5XaYVAElw9dV82U
         zp+nEQFWQweVahFo92aSePssEr4d9vo9Qewg0cqQab2fFtE6iaKY3w/ln/OFUywn5UBh
         FQOCNRWekL3McUELK3OeIcvhC+MZUSDxn1pFHYNKsHhaODKOk/TXoQSvU+RSZO4OlmtA
         9YCxwk44qpo9ujzbyYQyblDHHidwxXFyi+tKzXLDA1UNGI9CVzGUoWLGtr8U5yFMphTQ
         R6GgCc96PjvA8PGWiwUVKYBgz+SgB/0lffBjsRD1l7HLpr/YP+CEJF65LwkzveN6+RxQ
         0MNQ==
X-Gm-Message-State: AB4q+uHzjlw6biR/AxOc7tj7EWE6B1iFP8/GAkQtwlrht5JI+Exx4PW9
	U7cTK68NVvOHzM3OPYZ9Cw105JtNDhlfQthEKgmwOf7Zgz/el5l6o78iRUhzAA2y6KZEhYckec2
	kN6Pnf/xSCQIcf4yj6achnEOKiJkTf9lTHuCFA9E=
X-Gm-Gg: AZFdTZeepgEwtM5a3BQuYlV3cvON3ytkOR7hDkA+R/aEmnJUCcq3BahCTrlmxAQhflE
	sUTkGRrDgK9/9z5gGFMA8DYgJ6X9c6J0sEhTDXRiVzbtFvtqFss3uv9mL8JLsZN0oGqoGK6qGC/
	O+fzDfKEtOu9PShNm4cT8hFzCuikrumjHo5nL+Qz9aJ3zd/l8K/nhb6Ny9qlHTnjzU4DvzaJG1x
	cHNzOJ4Ks838zDliYnLcn9AcM/NErZTLMBmnn918PK4OwmMovMRox9T+XZxzBkNCF1OpyxUyep6
	xiM/A6DIYOMX5JVqxZhkjJwFwmPzZ33nGXTmD3RNs894M++IGbro8M2WAzwHg6nJNryxxMdRisR
	gLMJuiO4K46cg7pUgX/cnE7zFbJCZ7wapgUu6SGBysshe2WPXZhjGMLNwuLmp0cJuC5uh4/Dw4Q
	ysDp+4/qnF9+sP6Z8JAzLFrQUoyNf1ciX9SK7wS69kcXHr/gxKdlqwPjdPtn2WZBQ2KcF8ECvZx
	6zWS3//A+6EGyH6xaJYOF6ZgUcygyM=
X-Received: by 2002:a05:690c:6987:b0:8b9:9c6e:6bdf with SMTP id
 00721157ae682-8b99c6e6cf1mr3624087b3.86.1798591206462; Tue, 29 Dec 2026
 16:40:06 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <RzX6GChTx22x88vpi3kWYTBgzUiK_761J-b_FESeUZAdAh-EO_Slqtzi6vZ93uNVwgbgSZHi7vyM2cM8JIDjJeOoKq-8udDjdZBjuCzEowg=@pm.me>
 <fcCPUKk7E9fYSYnJ21CCizei4SALJaHzIz0lnQ6A4wm-bZgSHNMZ09qVBbEe4fSGbtRHlZHkrNAc0b9OEazWTjhx1rPQqQn1eoAru7YaYZ0=@pm.me>
 <CAEjxPJ5VanwxcLshaCNdFq+j=sj_ivNrb_Hj=wJ2ORE1wd11KQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ5VanwxcLshaCNdFq+j=sj_ivNrb_Hj=wJ2ORE1wd11KQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 29 Dec 2026 19:39:55 -0500
X-Gm-Features: Aa3M54oaoElrLDNvxg5c-BFvJx7DuGTFA9qxIvDGNoXdNtfXZ2WlnS3GgWlchAA
Message-ID: <CAEjxPJ7rDC90pLZOsMmRZS81V=QM0wPj+nTpABvsRzQEF2TMjw@mail.gmail.com>
Subject: Re: [BUG] libsemanage: failed policy reload leaves the new files in /etc/selinux
To: Dennis Lamm <dennis.lamm@pm.me>
Cc: "selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"simon@lime-technology.com" <simon@lime-technology.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 8:33=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Wed, Dec 23, 2026 at 6:11=E2=80=AFAM Dennis Lamm <dennis.lamm@pm.me> w=
rote:
> >
> > Sorry, I missed that this is already on the list: Simon's RFC patch fro=
m
> > the day before covers it, and Stephen confirmed it there:
> >
> > https://lore.kernel.org/selinux/010101a297cc5886-c0311165-7058-4211-b00=
b-7e2bc32a84f8-000000@us-west-2.amazonses.com/
> >
> > Please treat my mail as a duplicate. The only thing it adds is the
> > secure_mode_policyload case, where every reload fails, so semanage logi=
n
> > and semodule leave the new files in /etc/selinux on every call.
> >
> > I can run the next version of the patch against that case on RHEL 10.3
> > if it helps.
>
> Thanks for the report anyway and for noticing the duplicate.
> Until this is fixed, a rebuild without a reload,
>
>   # semodule --noreload --build
>
> installs the files of the store again, and does so while loads are
> still refused (tried here: the installed policy and seusers match the
> store afterwards).

This should be fixed via
https://github.com/SELinuxProject/selinux/commit/aa12739d which was
included in the 3.12.2 release. There are some further fixes going on
main to further improve the handling and error reporting here.
