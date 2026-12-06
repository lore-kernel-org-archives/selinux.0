Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587380;
	b=FTmksLMdl0arNyVPsTUhXobU+EoW7HlNTyI8GlpcX990AoTK0aDyc2J9X8qVj5b6POq6
	 3WWKeS4k4PGUOL5+SGRlU6TUaIcLSuWwXnVU2fK3WOfl6xT1ZXulYwhAtJ9jfcH3Q5/cE
	 /v0POtR7FStGt7c4Y9zvePYWbcoA8CUIJp/03zrKa7agpdyP2h/J8hfTjpqdb+yS/iFCG
	 YBpjRrWPRqdR/eghvnc4bktjGP+TRgDyn+4tx34Q1Nj6VCYeHR0N+F+V+CuMH7HwOxeVm
	 oy306ifZFyi2vTlOtTukH9quEwsMGrx4PkaxgxWU5Fw3ZCgc4+Ej4H2HOn8aZnzQWLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587380;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=nPRa+4nM5CvFUc3nbLuxwM7GKNKSW4jOZF6TJZQKyys=;
	b=LSoP/FQmPQCaxRZ7Gpgt4tRgE5Zu7nNdCke6azIO/K1W+i3iWQz/0OCMV+XTIZCnCNbo
	 y0nmu8yB2e6EiAI1Fr5tN5SMmxexHixKan6oetNhskUbtjXrwej6TTQAiRuKrqPqvaWTh
	 mIR/H1POfIwjMc7LDa/9sj/R3+2ivh/7yVEvDrNkg5GFMb9Ckd/HQC7F+myHi9j9fpM83
	 igb6kPmFvQ3DAmos/0MzyGm2yDhtL9VTwfl0WMxB4vo7zPkKMcD1zeUWFzbGtnpQOMZ9w
	 zfstJPgS/DkABJscQCFIPCroDblTsHqz18tTsQ3VKkbaTWOo9zS0KoCINwHJiOZLBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cepl.eu;
	spf=pass smtp.mailfrom=cepl.eu;
	dkim=pass header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=gkdCU02D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uNmK4GLJ;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE5A606A31F
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 20:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEE5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cepl.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cepl.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=gkdCU02D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uNmK4GLJ
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.stl.internal (Postfix) with ESMTP id 58F671D00167
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 15:02:57 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 15:02:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cepl.eu; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796587375; x=1796673775; bh=nPRa+4nM5C
	vFUc3nbLuxwM7GKNKSW4jOZF6TJZQKyys=; b=gkdCU02DvuMeU8cLVZ8fC42V7V
	2YxSKdmfNkifwvVM1xJrLN3yeIc6XZSHDKEPoMgz/94uZqwMzpdsKPQbZt/dqma6
	SyhOmYCmDIMQTGPywtTFQAY4kaw+LUQnOkeDRdIGRHpFgnZivrolK/HU4pC4R7Ko
	eQg7vfFCTUtnCbjlQ8Eaibh8BJrI45w4OtM/a1o+FAWjHy9n1/OXl8VA1In65Wdf
	d1z9bgWOK7UKR3bN9gQikjBhUIA9BLJcMUg82gsXEuwtUzfSte55SEwG18QCOUyt
	2GqQPFQO16KLj/zS4dY7S4z66xkryGgqWWGyZJAmLYU+fP9F7hwBr475dssw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796587375; x=1796673775; bh=nPRa+4nM5CvFUc3nbLuxwM7GKNKSW4jOZF6
	TJZQKyys=; b=uNmK4GLJXhXhuEFfhrxZ74iRK1O5BXSaFtNjr8eclGwybmVYtI5
	DZqgf0hDGbUp8zRlSk8SEo6AWKkm/ZQ0U+qet341Gyt6UpAY3xEJGBqmdtgtGJ5t
	J8ry9PJGUVYPJ24EZ0ULxN5U3wFsJ5FraihydgWh+p015/SXQRKFRsN90NAt2egK
	1AAMlB13TFeUDfgJRDNKaeyAaDL48tlcLxDKv27OnSO4YcZ6g1NxpQHlI1kb7czk
	dHUtjQEUXwhETb+tb+t4Ybk/WsJ0QkGftTaQLmqsSY3Fy0h/AYUKhgkjG6Sgk1EJ
	rkB9S942kywlv6WJwr9KXkw3fuGYCcpZmaQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cepl.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796587375; d=cepl.eu;
	mf=PG1jZXBsQGNlcGwuZXU+;
	rt=PHNlbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:V9KEHxmHwKZvIYOf0C2OWlAWZzkc3Mw+YjWyPkFpZQh579L
	DlJLNIW3DhQ+DDmou4XU0RVx09X7pCHOwsMfQJIdMqiOGXmxjFn4qVIzOLVvzl0P
	70x6rS/QRKWYsLUsgJHvkNvaPy4ogPYNAFS6Nz7aUgBmh6VWa1vDU+uWFL8wyGki
	6l5iTjZs+vr+nYBaEzR++nTkC2Ro5uEMjETvATbdF7mu42BWIe2QTxT+yixc32Jh
	56PCShyecaXqd45nMsFBDZT4+QtWLjYM0Q+PaBIhx3td6LhW/mcrIlpDiyS6oVdw
	f4ZQrFbM+ZioFm360ckrknpzcj5HArZaTMjgsDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3bNMsjygwZsDy8uQj3m+Vwn/L9Y0RAer3Nl9lInVIxw=:n3Ym0EGqCJ3joNjqKwwPniqVPBoq5cr8nLtFaUjdWRM=;
X-ME-Sender: <xms:bb8VaxKnxZ39LJntwzkl7pEe013prP_uTm7vGPWuqruZTvMTlIKJdA>
    <xme:bb8Va38iaT364t5d9-LT8xo0oIrbyPGzHjFMnZP0gh8vzkt0EHadrM1Jzhc4gyBSB
    0AFtquTvoDsqz3QKPMuCm2QX5caCNpGYc6ekl0mruezWXGqwzJ-p64>
X-ME-Proxy-Cause: dmFkZTFxsByGGoZxUjQNtt4pbvst2Uls8FziNxk1QJ5YD7DeAkM7rGJzwPZ6W6rsu3oPwz
    +2JCsFBSjsOS+KsNkA0mZt2ErB2PbPXZwnUTrG3TB6E4wGd3RsXXnFsvDhCYEpFpLMpZhE
    WeG254NN2UR8v1yx74oh1oGFnk2141jchm/vnK4cZb7h8ivxtamsPsxuIaztC5DTdtBKxV
    Ih6RYhyWnvsIh8IQRpTsG7Be9SVZLSaK407d8KeDA1/FTFwCPfAaQUbC2P0UZ6rnuhU6D4
    wdTrIgwtyBSDrAaFF1scn5E+BOrdqpWjipixGh1CRJmUXf1GESa1Svajm82zzMkgmKMAtR
    PxWyXSvqOC9W2gadKJE3+g4KULwUi6bk3+s3MfzY1Dqg8gH1X9a6Xa9yOXWtrAN4lEloFc
    ROi7NBNIODI7PWcCTmfqrbAVi+G3YApu9Bp0B8H2tQTEUsxiDfO6/wCx4EQF5PF/h5Cn7D
    9qE9sP3zJy7hjF0qlr45Spa/wXAKGwID3zuXuhkYgRa+AKMYBfj9IgOGP1J46pyChtHrzu
    F0+msoig8lNpz8QFTz4OrJt3L8cloGGBb5hYv26JcqEHoVb0VTtQKrIStE5ypthNWuVHs0
    XKb/oTpVo8zwjuso843e+wke5DmTfq5e+F4vobfgAFNEWlK1UlN2jE81oo1g
X-ME-Proxy: <xmx:br8Va7327wnpL5chLUkcb7Poa0bqLFHsI6QWmu1RG9p54ZYjc2Zw_A>
    <xmx:br8Va4Al8Fa93fZ7jO7aXPxDOCEaKxtBVeomRqKt7M2R7ZTpW0V-MA>
    <xmx:br8Vazd1t0Hhv7jyBHgJ6_qbUhOwqbQTssFKMAtPyo_A0FYbxgfMuw>
    <xmx:br8Va9g9uCxh7n1S0-cdtAxt6w0dS_4xgWfF0a_OKTtFkICnU7txWg>
    <xmx:b78Va4tXNG4JNMM29Zt3MH4hM39g5Gseniz4mgoFvK58Sy2NLNPO4sYT>
Feedback-ID: i8c5e488c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5D08022C00A0; Sun,  6 Dec 2026 15:02:53 -0500 (EST)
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
 boundary=ebcb899c4195385a011106864c01b0ad80e5d60e8b0b671223d2a0076207;
 micalg=pgp-sha1; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 21:02:52 +0100
Message-Id: <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu>
Cc: <selinux@vger.kernel.org>
Subject: Re: alternative to audit2* and semanage without Python?
From: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
To: "Stephen Smalley" <stephen.smalley.work@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
 <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
In-Reply-To: <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>

--ebcb899c4195385a011106864c01b0ad80e5d60e8b0b671223d2a0076207
Content-Type: multipart/mixed;
 boundary=b15d27659da2bbdad20cba12ad1d0e74dd14a9aa4d8733ff1bc8db50c1a0

--b15d27659da2bbdad20cba12ad1d0e74dd14a9aa4d8733ff1bc8db50c1a0
Content-Type: multipart/alternative;
 boundary=63ac044454873c24fff98ed4489de76775d2070ced977265474cc5e0fd4f

--63ac044454873c24fff98ed4489de76775d2070ced977265474cc5e0fd4f
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 7:26 PM CET, Stephen Smalley wrote:
> On a production system with a static policy (e.g. any policy
> customization done off-line and then pushed to the system already
> fully compiled/configured), I'm not sure you need any of the selinux
> python utilities.

I understand the point, but this is an desktop system, which is
slightly different from your usual Ansible-controlled one of
thousand servers in a rack stand.

Best,

Mat=C4=9Bj

--=20
http://matej.ceplovi.cz/blog/, @mcepl@en.osm.town
GPG Finger: 3C76 A027 CA45 AD70 98B5  BC1D 7920 5802 880B C9D8
=20
It is difficult to get a man to understand something, when his salary
depends upon his not understanding it!
  -- Upton Sinclair


--63ac044454873c24fff98ed4489de76775d2070ced977265474cc5e0fd4f--

--b15d27659da2bbdad20cba12ad1d0e74dd14a9aa4d8733ff1bc8db50c1a0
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
--b15d27659da2bbdad20cba12ad1d0e74dd14a9aa4d8733ff1bc8db50c1a0--

--ebcb899c4195385a011106864c01b0ad80e5d60e8b0b671223d2a0076207
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIgEABECAEgWIQSJ70vGKIq/QxurJcPgn+8l2WSErAUCaxW/bBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIOHG1jZXBsQGNlcGwuZXUACgkQ4J/vJdlkhKzRaQCd
GGlUVngB1kjg+MQVq2Vq8K7rRIgAn3UdrPNZAfixJytTBKmkYw5H3cEV
=pxmE
-----END PGP SIGNATURE-----

--ebcb899c4195385a011106864c01b0ad80e5d60e8b0b671223d2a0076207--
