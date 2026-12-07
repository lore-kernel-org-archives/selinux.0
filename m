Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626899;
	b=PcHlpSyUqAR9ISatyA4aJjqCmMN+jQOMSnBWtCbPG/G+gJcyC0Ji+475ZZLdBls/FNQF
	 L0teGTJH8YNRj3HsTM8nvZhxky4FDYUXxsfOym6B7J0KkitknCCg5ZVYB/xVdLMHzEAbN
	 raQy/Xgw/clE1WdXJQvjj7x8qWCbGIjB0r1Mq4tS/ubzsQVKKIAinNRl/kAGe+6366xfO
	 zd8kskpPpz0O5aGQMqL3mb7NFptOTPprb1nr7e7FA7S7LLKhjddv+nt4ADvR8Y1xGEuLW
	 WeMLyFLwyhbLB74Ed7WTM5whg0vJOQIAMb9U6emgWFrwLvWvIcjWGVMwf5ibrJDgF7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626899;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=a3owdWsukgtRFWwJwClYonM/mhoEXHB704dbPHsDrFU=;
	b=shxHEJE36cVFICNlWJlSBu4927X5v85xYTh+DkUiFqEgFiJV3Um4HuQBQjdFO3LyKqnt
	 NK3ZZ/HAPi1gHtyfVU4u2fmwnl1dBwtqVqJ9qyuz/dhAsBO+iSqHWqXJBu3iZyseu3T2L
	 8whGVaoFpPxtDQNuG5WhBZlt4oM5vlns90lCni2aYBReEewV7Hk+kIi1HV4L0YSXlQuLS
	 5W7QnKOhOVRfGVamcSahPegNK2poEp0hOZp3IkepwtxsJKrGP/hx7vEOlQvpimIBRNf7Q
	 ZcWMIdwdQbBMpPezO7Gi7B3zfinAN31RIgFmtJt/q3vMqzzPtnSL748c+NUXV+DbUYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cepl.eu;
	spf=pass smtp.mailfrom=cepl.eu;
	dkim=pass header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=VgxDPqBA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GulvyMCY;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7480F606A32F
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 07:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7480F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cepl.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cepl.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=VgxDPqBA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=GulvyMCY
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0CF6F1400035
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 02:01:36 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 02:01:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cepl.eu; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796626895; x=1796713295; bh=a3owdWsukg
	tRFWwJwClYonM/mhoEXHB704dbPHsDrFU=; b=VgxDPqBAQUro/Jy6kZAw8k5x+Q
	TNqSXEhFtunXWTs+ZwybnLXKjkLo5YyrfunjAkNHD1a6r1ueNbpE/W6y3QENlPwv
	0eEYK/5adsEznWFxuuwamavmGAll3nKoanH2muGJJCN6l83Byxch9G+OPLWYHSpJ
	0LE8s/l/dbGvu0FcVXADhXqcFB+j67IBIGtrV4yVEOJ8/sQc0M0nweg/1ZTPSD5p
	lkag54P8gACrXCGUAK/ULYBBwC7E7lSBGV4gQmLSyAwhg7S6i73MKPkk2wgTsxWK
	FUsa+dJ6emwzbpwm0heq04ElOQlm7k2oKtNEnDe7YvqMpGjWlHxJ8jXxMrHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796626895; x=1796713295; bh=a3owdWsukgtRFWwJwClYonM/mhoEXHB704d
	bPHsDrFU=; b=GulvyMCYX2OX+ykBk5b2d8IALl8hk+h28a7n7kWuuxqX7fKpM4U
	svizipc0DaE8TB5b3eteSP53Vfp4GqEzW/ZCw69XE3b9YKP6jLfVsph0hYW4/U6C
	TxPuDH7/liBB37g6Ez6NH0M7T0nIVYG1bJQpC15iDk/OuqKsxPSsw9unFO2xRX2b
	CnCu3N5/34wZakG5iArnr/uz4cbjVBYp1aodBZEPsPRz7zSlhrj9Z9mCroE2yYJy
	IkOrH3UhTcDoU9wWiKuAnK8zDHrl2FK5E7A7NT0Dz4Us/9pIp78ZJ/VnhzzWKuiK
	7jzYh6J/px4861ko+B9hbjnXCNwqzQFok6A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cepl.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796626895; d=cepl.eu;
	mf=PG1jZXBsQGNlcGwuZXU+;
	rt=PHNlbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ajmjBtDDa8TBJk4qFVTj4Mv9vt5PfXbWI6tKtcXaX/O/iKv
	FzlC6SpLcHpZXQ/bbKEdMfZln2vFwqx4m5EIiZyHbwWWtYfgnf422WtLqpJr1Fqm
	ZJW5aaoELXoFg1jtztWW2w0y5oH4wLiDi0GCdzbV/3RtavyyTg+fnodOCPycrD7d
	yc3imaMkcX3pQFPceec+P8OMWDb7LHALfTRcuEmi8FpFD533zljiCJ6OI7+EHo7q
	CJPiZ87i86toJY9J+0X69SnNsyaHf7f9mVNwkJaQA5dSFB6B2i4MCwuU4/flz6eC
	oROrvPWspBBrje0dyqcqo2mWg7lDcM82AbmPPcQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IAQdJCPyXVqdhZHydXd07RAHw7ImumKPSt7q2ncEk7s=:bzVXHm+sM7qp/2xgkTjqlieOYRkIW9SBmWXMS9uGBdg=;
X-ME-Sender: <xms:zFkWax7C5dEyMRWkhXkZ2Z3PJxIaa_en-f8TKrGr3P_YG0e043FIdg>
    <xme:zFkWa5tucZ62b1ddoX-ypg0Ai-Y-VrPlqu-Rhk02PtSnN2VSktQJNS1tFZFe-x-PM
    P22Du4B1B1Ztlf04mmilImL6OCevP-je21Axgz_Mdao-tcJFXg_Zs_slg>
X-ME-Proxy-Cause: dmFkZTGw7Fj4Q74KZlgKxH3BGxe3lBOz4KrK+bO1kph2BVJFaB+6cA2dOsai+RzPgd/QLS
    qGcZU2ktglvLUKnOF2PLQDBJRfzOznVR8WUnRJxY6LiUSnD//vYJw7YNpGhoT8y9nh7kQZ
    bjmKw7Yp/3NIHsAdi1Subobu3zcInuI6Esq+SQs17+7RKWeYxM9K7q/083TDOi4G0xW2xc
    XZzGgvrKmElC0bguMI9/cekP6zcZasVYpbLHULV7jPVPWfkN6eQjodsNGFpaq8HGx1Fpgw
    dUOeMRiMCBI1J2lBMGAgtJR9Jm8XDWlBKRMrq/r5yF3S2UaIS0MImBib3LLmWrY0n7CIgj
    ymP4vJizBoK5oaVW7q+o9RpFThUW2U6eW+s2PmYDQLq8udUZwRokq/Q+gPyI41Vy8S3gzs
    rVlUO/E02MIW+ry00c0oA2bjP3Vp/+xcTqUEZ9fDj58ZrA4V51v1U6Oiuq30TRW5+9xkK3
    mHJmM8PO/zhQ6c0gFz0xw83skV8NqoL1Lo9uueo1BBXSVbAub6TgwZF3iqKNGS+NcJ66QH
    5HYg3LJFZGijVPF7K4vQJ7NC7lKMIzkRklh/s6xftJaYNDiDK2MRsDySris+2A9H6kt6Sm
    fvkqJni9XAzFfA/HZ/HMlJ/TnNUoHy+6gUA48xIDKlUEvk4WSd8IwDx0shsA
X-ME-Proxy: <xmx:zVkWawV2ACa_pxOep73iE8kaHc9Kn4bhbl_QSf-Jn1WIfMyilFxftg>
    <xmx:zVkWa8VBoaMqYvJsbo00HHvHNTNBaWwUJw4PcBJS_xHcU2ZIvBg6hg>
    <xmx:zVkWa3d6vW6JJJMwVXjVTST8rS8V2ai86BF8aeCXUmr2aNscxOAmYw>
    <xmx:zVkWa9WP-YRCAqEmb9nPmQuATF0Lo37dDZMlg3SX3TXibKnBzMF-OQ>
    <xmx:z1kWayWgEKYFWV8hxsprEGyqMWPsfGw8uCXHGDNcyWR_rZgVY_pMHv-M>
Feedback-ID: i8c5e488c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 303E322C00A8; Mon,  7 Dec 2026 02:01:32 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=44f9f73b5bc2f4d304d838f0c9bcb2c3f9920033f41d53d63442d8a839fe;
 micalg=pgp-sha1; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 08:01:31 +0100
Message-Id: <DNEB2VV6LN7X.1Y15J7DDHHMXG@cepl.eu>
Cc: <selinux@vger.kernel.org>
Subject: Re: alternative to audit2* and semanage without Python?
From: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
To: "Rahul Sandhu" <nvraxn@posteo.uk>, "Stephen Smalley"
 <stephen.smalley.work@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
 <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
 <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu> <DNE0JT74HVON.22EH58BTIE6MM@posteo.uk>
In-Reply-To: <DNE0JT74HVON.22EH58BTIE6MM@posteo.uk>

--44f9f73b5bc2f4d304d838f0c9bcb2c3f9920033f41d53d63442d8a839fe
Content-Type: multipart/mixed;
 boundary=c5161eed1fc27c484d8bcba9777c03696e71c80ee642282a69f7a75541d5

--c5161eed1fc27c484d8bcba9777c03696e71c80ee642282a69f7a75541d5
Content-Type: multipart/alternative;
 boundary=d5b6e87317d234dce33246376aa40bf7170febd3cbcd59755ef6a1e382da

--d5b6e87317d234dce33246376aa40bf7170febd3cbcd59755ef6a1e382da
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 11:46 PM CET, Rahul Sandhu wrote:
> My biggest concern is with the potential for regressions, especially as
> semodule is used in a lot of scripting, etc already.  I had a look at
> the link you posted on the ML and to be honest I have serious quality
> concerns.

Concerning 100% compatibility, I completely agree with the
point, and that was the reason why I was asking for alternative
implementations of those utilities first. Stephen seemed to be OK
with reimplementation, so I went ahead.

> The diff overall is pretty huge (10,000 lines) and appears to be mostly
> LLM generated.

So far, it is 100% vibe-coded, yes. I plan to do much more
testing and reviewing before I post it here.

> It seems to be an LLM attempt to "reimplement" half of
> python (more on this in a minute) instead of attempting to seriously
> architect a new maintainable codebase.

That's again back to the reimplementation/alternative debate. I
was torturing Opus and Neon hard and long to persuade them to
make it as compatible as possible, and it is all documented at
https://github.com/openSUSE-Python/selinux/blob/go_rewrite/go/README.md

So, yes, it for example, basically reimplements `argparse`,
because it seems we haven=E2=80=99t found 100% equivalent of it in
the Go-land. If I didn=E2=80=99t try that hard I would switch to some
standard Golang standard command line arguments parser and be
done with it.

So, back to the original question: do you want reimplementation
or do you want to kick me out and make me to have an alternative
implementation?

> Then, there's the problem of regressions in platform support.
> Indeed, golang is less portable than Python, and we run the
> risk of needing to drop support for platforms we currently
> have no issues with... so that the python interpreter can be
> avoided? I'm not really sure I see the upside.

5.1M instead of 250+M size, not pulling complete Python standard
library with its many security issues (I know, I am a Python
maintainer at SUSE), not enough?

> even using golang instead off C is frankly incredibly
> questionable to me. Not that I'm married to C (indeed, a great
> many critisms I'd levy on C are... very much applicable to
> golang imho), but that we're adding in not only a _whole_ new
> dependency for downstreams that risks dropping targets, we
> _also_ now have a huge set of bindings to maintain.

You propose to write a new end-user non-system code, where speed
is not the highest concern, in C in this day and age? That sounds
strange to me. Really?

Yes, I was thinking about now so fashionable Rust, but I wanted
to write it in a language which I have at least chance to
theoretically understand.

Best,

Mat=C4=9Bj

--=20
http://matej.ceplovi.cz/blog/, @mcepl@en.osm.town
GPG Finger: 3C76 A027 CA45 AD70 98B5  BC1D 7920 5802 880B C9D8
=20
Do not pity the dead, Harry. Pity the living, and above all, the
people who watched [Harry Potter and the Cursed Child].
  -- Philami on https://is.gd/f9VMaC


--d5b6e87317d234dce33246376aa40bf7170febd3cbcd59755ef6a1e382da--

--c5161eed1fc27c484d8bcba9777c03696e71c80ee642282a69f7a75541d5
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename=E09FEF25D96484AC.asc
Content-Type: application/pgp-keys; charset=UTF-8

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCgptUUdpQkQyZzVUMFJCQUNaZG5H
LzlUNEpTMm1seHNIZUZiZXgxS1d3ZUtQdVlUcG5idThGZTdyTllNV1ovQUtjCjlWbStSdW9WRXJt
NEhHc2IwcEw1WlBubmNBK204MFc4RXpRbTJyczhQRDJtSE5zVWhET0duayswZm0rMjVXU1UKNllM
emQ4bHR0eFBpYTc1QTVPcUJFQW1KbHlKVVNtb1dLakFLL3ExVGo1SFczKy83WHFXWVlDSnpBd0Nn
alIyRAppcnc4UVA4R0NvVVVYeGVOcElPVHF6TUQvajY2VlRsbityeFlUMTJVNGp4TGxzT3M1WTBM
VlFmVWJwREZFWXk5Cm1rV1g4aU5UVVpzeCttNnVoeWxhbW0zRWtOL2RXMGIyc1E0RDNvY1pla3Jp
TFBEUi9YMFAxWFBVZGN5MjhhNm8KV1pvVkFLTjI2WCtQd3hTcTNKQ2lRRUpnUEplS3hpTGlFeGgz
bERpdE55QVMwV1VEL3hRT3FyeUVGYjlrc0d4TApSOVVDQS85V1VRTXdnUXZFVWh1VkI3cVNuUkVv
MytrczM0S2x0cDcxdVVqdU1qTGszeWtTcHR5bjhvVitYWmd4CnJ4UEFEK1dPSm41MXlGeGJvK09Q
TmRINndHMlphWEZqNDdyWDZHUTlXNndJN0swUWhkeVFUcHM4S05sc0p1RFEKcHo3WE1FOThvYjhT
c3pzdmtQUG0vZ1gwb1dkT0lxSGlwSG5NbEw2ODRqUkhDV0hWanJRZFRXRjBaV29nUTJWdwpiQ0E4
YldGMFpXcEFZMlZ3Ykc5MmFTNWplajZJWUFRVEVRSUFJQUllQVFJWGdBSVpBUVVDUlNvV0FnWUxD
UWdICkF3SUVGUUlJQXdRV0FnTUJBQW9KRU9DZjd5WFpaSVNzcjVzQW9JQXFzTmNzMVNsOWpybXF2
N3ZKekw0UUc2OFYKQUo5KzMwTm1CQ2xRd3BtcW5BMjZuQ2E0K1dTNWFiUWJUV0YwWldvZ1EyVndi
Q0E4WTJWd2JDNXRRRzVsZFM1bApaSFUraUdBRUV4RUNBQ0FDR3dNQ0hnRUNGNEFGQWtVcUZna0dD
d2tJQndNQ0JCVUNDQU1FRmdJREFRQUtDUkRnCm4rOGwyV1NFckFVTEFKb0M4eXJwdE9nb29KT3pM
em1MeERjMW16ZUdEQUNkRkJ3Wmx2RmNqMVQyZG1DUk5kbjUKY0VyUnlCZTBHMDFoZE1TYmFpQkRa
WEJzSUR4dFkyVndiRUJqWlhCc0xtVjFQb2hpQkJNUkFnQWlCUUpRaXhwdwpBaHNEQmdzSkNBY0RB
Z1lWQ0FJSkNnc0VGZ0lEQVFJZUFRSVhnQUFLQ1JEZ24rOGwyV1NFckJNWUFKOWVRRXBpCmJMNlZt
N3NVT2h1cHhEL1VzSGlXbFFDZEhZaStVTnB6QzFtS1l0RFNXYTFvY2ZPMVE3NjBIRTFoZEdWcUlF
TmwKY0d3Z1BHTmxjR3h0UUhObGVtNWhiUzVqZWo2SVlBUVRFUUlBSUFJYkF3SWVBUUlYZ0FVQ1JT
b1dDUVlMQ1FnSApBd0lFRlFJSUF3UVdBZ01CQUFvSkVPQ2Y3eVhaWklTc1AxNEFuaTZVODdoU1VY
RFUrM1pUYURSWEl3YXNUdHRsCkFKMFFXaGpTbWFKVGRra3BmcW1SQjliUmk5cEFRYlFmVFdGMHhK
dHFJRU5sY0d3Z1BHTmxjR3hBYzNWeVptSmwKYzNRdWJtVjBQb2hnQkJNUkFnQWdBaHNEQWg0QkFo
ZUFCUUpGS2hZSkJnc0pDQWNEQWdRVkFnZ0RCQllDQXdFQQpDZ2tRNEovdkpkbGtoS3dCQndDYkJP
b1RZNTJoWWVLbkt1VS91UmpPVHNVTWczSUFualRUclhZSEQ0OXh5THM4ClQvVnBzdWs2WlAvaHRD
Rk5ZWFJsYWlCRFpYQnNJRHh0WVhSbGFpNWpaWEJzUUdkdFlXbHNMbU52YlQ2SVlBUVQKRVFJQUlB
SWJBd0llQVFJWGdBVUNSU29XQ1FZTENRZ0hBd0lFRlFJSUF3UVdBZ01CQUFvSkVPQ2Y3eVhaWklT
cwpraTBBbjBHdzFNalpKQVR0VnExMVN1MG1qZDNyRFFDaEFKMGVlUEUwYW1Td1lWR1NwU05iMjY0
K1hqVW90clFzClRXRjBaV29nUTJWd2JDQW9VbVZrU0dGMElFTjZaV05vS1NBOGJXTmxjR3hBY21W
a2FHRjBMbU52YlQ2SVlBUVQKRVFJQUlBVUNSU3ljaXdJYkF3WUxDUWdIQXdJRUZRSUlBd1FXQWdN
QkFoNEJBaGVBQUFvSkVPQ2Y3eVhaWklTcwpieVFBbmlxdzFQWDI0QmxiQkQyMnpOcVl3emZJUERo
d0FKNG0vM3l0dUp6c2Z4ckVhYzF0U29FYjIrSDl2clE1ClRXRjBaV29nUTJWd2JDQThZMlZ3YkMx
YVR6UkdNRXR1YlVORVNHc3hkVTFLVTBKclVXMVJRSEIxWW14cFl5NW4KYldGdVpTNXZjbWMraUdB
RUV4RUNBQ0FDR3dNQ0hnRUNGNEFGQWtVcUZna0dDd2tJQndNQ0JCVUNDQU1FRmdJRApBUUFLQ1JE
Z24rOGwyV1NFckFuOUFKOWJPME5VcUxuTURUQ2NjaHRWeks2eUVPTGtDZ0NmWHdrdHkxdUVBelFJ
CjVrdDlHZWM4eVFweERsaTBHazFoZEdWcUlFTmxjR3dnUEcxalpYQnNRSE4xYzJVdVpHVStpR01F
RXhFQ0FDTUYKQWxyNjVDc0NHd01IQ3drSUJ3TUNBUVlWQ0FJSkNnc0VGZ0lEQVFJZUFRSVhnQUFL
Q1JEZ24rOGwyV1NFckhqTwpBSjQ3eUY5U1RYL0VzNHFzSlBqVzk2MUhlOUgzYmdDZEVzak9ndDdj
ekU4N0d5MEQxS1hXV05UZFR0VzBHMDFoCmRHVnFJRU5sY0d3Z1BHMWpaWEJzUUhOMWMyVXVZMjl0
UG9oakJCTVJBZ0FqQlFKYSt1US9BaHNEQndzSkNBY0QKQWdFR0ZRZ0NDUW9MQkJZQ0F3RUNIZ0VD
RjRBQUNna1E0Si92SmRsa2hLd3NRUUNkR21HWFc3M082UTNUQjBWMAp4UDl5THdNakR0RUFuaktX
RFc4UEtPOTBueDhJa1BvZHhyMW5DdkpidEJwTllYUmxhaUJEWlhCc0lEeHRZMlZ3CmJFQnpkWE5s
TG1ONlBvaGpCQk1SQWdBakJRSmErdVJQQWhzREJ3c0pDQWNEQWdFR0ZRZ0NDUW9MQkJZQ0F3RUMK
SGdFQ0Y0QUFDZ2tRNEovdkpkbGtoS3lLdFFDZEhEcG9sSGcvMXFEYXcvNENReVV6QWZOdkhrMEFu
aUVZTDZCRgpyZHlvbmhnUWYvWlh6WGpuS3pTZXVRRU5CRDJnNVVFUUJBQ2Z4b3oybm16R0p6NnVl
S0hrVGVYY1Fadks0V3pLClROL3VKSmhFbVN1UW1PS3ltYklrR0w2dkJRYitXNEt4dkxsMmxBYk5s
ZklnTEdETENzMVlBd2ZTcEo0dlM0bXQKbGlQZ0EyT3RaNWoxV1NPcXB4ZWRRUEdWYmE1Z1ZvN0hO
U09NVXRaS1R6N1ZzQ3ZSOTR2MDVjb21oTzFHb2s3NQpaeEh0WXlWSHVrNVY4d0FEQlFQL2Z0K1c0
RjB0Y2N3c2x6ejhPL2M5L01qOEtaRFltZk15TmI3aWVsVDJXZVEzCmlGRjlBeE1UNk92T3hBUWJE
SnZ1cmZLZVlseWRjWExzNmN5NGxLY2UxaEZhSjRpK01PRkxWVjFablpERENoUlAKcFE2S3JSQ0hM
YittTFkrU1lEMzdPN3Awc3BRQSs5Z3NFRS90bW4rNXNXN0xFOGhxU09vUFZkZjdZNXlVRGo2SQpS
Z1FZRVFJQUJnVUNQYURsUVFBS0NSRGduKzhsMldTRXJFVVNBSjQyVDFsLzJURnlrYlVMQnFxQXRu
YkM2a1IwCnd3Q2RFblJsQ0dsdm5PNzhSMEZnS1hsdDNSeXpHdUU9Cj1zeG9XCi0tLS0tRU5EIFBH
UCBQVUJMSUMgS0VZIEJMT0NLLS0tLS0K
--c5161eed1fc27c484d8bcba9777c03696e71c80ee642282a69f7a75541d5--

--44f9f73b5bc2f4d304d838f0c9bcb2c3f9920033f41d53d63442d8a839fe
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIgEABECAEgWIQSJ70vGKIq/QxurJcPgn+8l2WSErAUCaxZZyxsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIOHG1jZXBsQGNlcGwuZXUACgkQ4J/vJdlkhKw+eACe
N9BeWNHlZCNdJV5CN8qU+kWECDMAni9a6gtMVAqONx9DcCOgAj8gBcDD
=7Nks
-----END PGP SIGNATURE-----

--44f9f73b5bc2f4d304d838f0c9bcb2c3f9920033f41d53d63442d8a839fe--
