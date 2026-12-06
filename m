Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580259;
	b=AgPppe71gjh8p9IdfqSNcYdyGL0TA/6MrSPR1icsdFXQHx8N7OpvfmXUFSdRdBJc2LdI
	 JrZ7VfcRkLaKFSXSLd5BRpdCZ+IIdVqio2Z+eK5OQztRDrLrJu/20HOMOMXnR3VFrjiAO
	 mTkHgTzzghfuevkej5qMWPuhwvOpppdmOAboQLb8w/utp4EI+F8OsTfidyD3nzvfynP0U
	 fuP3qCq1lhOUMCDnxXO9RrQ6HUwJiEC3fi+XEv+iXQ8aMFb0Feq31HRiIJHt0tt/HTVIM
	 ch2NQUXuRTRiefGolamEnHeBEWngrZ/bTel/n4F/iYbrVloWTBukCyZRyJLZy7KRK4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580259;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=0X2QsN0Xv73eUYNwfHbTbkihAsvCIioW00Eyzkhx0Ec=;
	b=c8qTYw6yAKIAm+wFjUHWB8A9ZpMen80gaxlJ3rqNYzoAdhO/ObLH39q3NCo1IdCH+cwr
	 6HoZpSG3vxlKoFr5WJ8MaUbt9HGZHrZhD07EMYJHbCl9WSZsCYbFTbnrjcXYJ5d4AWXgi
	 fIuEIqQnEs+KGHhsocLkIpIJShdFyPknlTcDizwO1Gq2WIw8iGFPTc5KetAgUVNWfMszl
	 XoPtR3YrN87tECAS+9VffPM77ZQmnsnLbRzkRnu62LjT6xfUao7U/WxAR3KDLueftnuJy
	 p0T9TLuebjEV3mFaIjuzS/gwp2bi4yja5pARcJ3gZwXi9SKvoFeBvgSzopnp35+zv6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cepl.eu;
	spf=pass smtp.mailfrom=cepl.eu;
	dkim=pass header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=njoYmCM+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pPowxK5s;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9F1606A31F
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 18:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A9F1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cepl.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cepl.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=njoYmCM+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pPowxK5s
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5926A7A0142
	for <selinux@vger.kernel.org>; Sun,  6 Dec 2026 13:04:16 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-02.internal (MEProxy); Sun, 06 Dec 2026 13:04:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cepl.eu; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796580254; x=1796666654; bh=0X2QsN0Xv7
	3eUYNwfHbTbkihAsvCIioW00Eyzkhx0Ec=; b=njoYmCM+F3nz0oAbljjFCCmnDO
	6syXn2sj1CgmiUEFiBG6RFwP5NgNshCKSvNxkH4hZi4ZEl78kQwx/0NYZWJIp5NO
	miF8sPMZxFySX9h533Pucr0iZGwUdv7/YBCUkqJHlEdzCalqNh7pGColDwAf6+lv
	MwRBhLltP25zraL6/dgqlLpuuIuRIa3eRYV3kxA2DRXQq4dzTrghwwayrHR0eqrl
	kZ58Kf0G5jOtWE3bZichLuHodK2TkRWJ1OyTOEZWsjwqj2p68w4lEknViKsZ1G8f
	awaM5sHACxe86Fvg18/6s+ZcEX/5Gom2kZYXByP+oOXgtQbhxrrCLk5qm7Xw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796580254; x=1796666654; bh=0X2QsN0Xv73eUYNwfHbTbkihAsvCIioW00E
	yzkhx0Ec=; b=pPowxK5s+Qch8W8j/NPW0XSAZ4cdRKUrWh7IJV1Rntbnp3gxwgX
	XY/2FfFlFaNW8mXQGXuDFEX3gYJfwKaqZcqp5ThlJHtmNbjUDamqbfBM8SOjZdzf
	gE21I3ivunk5YJiKMIqUmvH3zZLIHQay8nLhcORGQ05j29tScuXirksvrVj7nYMT
	X0K+7i0pQdX77xFRGKYBn2OzK09+E68gYm94HIR747SkbrpQAGeEWlxyD/8b7Vuf
	3aQzTIF4yafSBjgP3OGqQ0Un/rGzxHz9zFDYsLdq8gpiuDaXvnJ7WSSiVEZhqPcj
	pxIMJbVDsIPVBc2yumSFz5WeYqrR/Liwt6w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cepl.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796580254; d=cepl.eu;
	mf=PG1jZXBsQGNlcGwuZXU+;
	rt=PHNlbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:NnpfhTbbIRgi5ZINOMxcKSTAYBzmvOt4RyKLJuN/EAxZxfd
	G1n4O/QxQpq4MLTk/ez2SVqXkIh4ZoHLE3Xc3tH7/F12KV2eqGhZBBybRqDtJy2E
	OCf57wlBWbgJeaO7RoeplohpAozAvwWrKd5YJQ7SUgexXkMMmd8OqcqdU0o0rsfz
	DQuPBO1o+Uem46pll0/jjiO+treodeth5E+2RMpUMQhEPH0ApvGGC5rFmAHxIkPN
	1rTek3GhRuGxv/r/8bXF1eSgtkge0aBIoCaz+WGJZGDKBLPYF9keyBBN8gYbPNfI
	OORNgd61dVjlKIXhV6TTkjhZHb6hMJGxGruz1Sw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P90K8Qfbi4Zy1gMKeS7pVE7GURnMTQ/Xaj5w7xaaqRk=:9tnhFKPbeGU2y1xvfgAm4fqqnVevnjd2e0a59NzC2kc=;
X-ME-Sender: <xms:nKMVazvXVvFz8eot3cA8XJjctC1ryVz9SVTz1S8JaVTJz5ITOO-Q1A>
    <xme:nKMVa_R5Szf_-Epq94y_mLe-aqvAr4br4Jk-a0537Tl_3T8LB_jfafE5Afk_8mZZM
    uYWHqaiiHwnVymXRO3c0B51YhliG0iQ4xd0NVc_XtRfdwk-AND6FkE>
X-ME-Proxy-Cause: dmFkZTE9tuS+jxkRe/fKdiQRYrxSPa2QnNdK0/n9IGRAHXvdC/suyq39RlnwLyvY5pYOqh
    bewr3Aea/qW5BEHBL72Po+1s/PW+J7HiO0eEby/mUjLflf16baew1ug2YrirWAZvGt6MWg
    2iVnDxPRs8R0ZyFGP5CYV8NBWghhdwYaquXvr8wzIew2m6WBs5dL3EgcT4UApbptt/ipyA
    GTU9zz4KztE1S5dVhAhwE30ITP6YQ1wf3H6KqYHonJD70fyAtTJ0uDz/0DS9uRR3mt2c3O
    ugn+A328S9bJUA7F/vMNESE3ojcj/7EbLv16faDyDEvAxDZhSstDy/BurG3OZFnMyHIFgh
    l3QOV2/mptE4/5thq4bmUBkg6beLkOOU8NaW7l6ecye7gmsmifF97RwKBry5ebZlOMgSOx
    EckDUNylKzAYR/KsYAUs+WGKZmDl624/5hTiHRx9dymVMk9wJM/MgK/A4CpW2p8KRtc7A4
    n4GqadywzrqOpKITtwoATN4aFyDBjMc3ydwDz6a7kt9vNMgondWhXwXPslFxBUlErAyLmD
    WtjuNuz+cWfTn0NS8Bxf/geGkdLKn8aX8zl7RIOJOK94h2MCgppAvMYVDCzeLAjKlYbaNH
    Q09NhMiM2RZWhW5Jvg/oLeTidLXNRAB1mXmbno7sjTZpKD9yQeIo3Boa0MiA
X-ME-Proxy: <xmx:naMVayaDwZZOwUk-Dn1JFxQeY5YOweCZDO0iYPpSQS_RFvwlLTOylg>
    <xmx:naMVazVEGw_rVusN1_OUNAoPwwzTbcZYjbjk-25fysJwLTgC17nKgg>
    <xmx:naMVa0gmhq4hRSASPDIps6vh1zUrTjdpAeyxOgf0SK2xO9KFXlH7fQ>
    <xmx:naMVaxXoei1-7liJL_kKOSJjiQ24LL80yNHxiYTOgxMIrUhmOaA8Qw>
    <xmx:nqMVa0CzDe9BeaQmE7tle3hw42h1AhyivszCbdHWWwIow8pziYB6g94T>
Feedback-ID: i8c5e488c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id CBE4A22C009D; Sun,  6 Dec 2026 13:04:12 -0500 (EST)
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
 boundary=7fea5a88e76aa4c90add6e52d10785f3d5802d3ebac0f6af3846c5638165;
 micalg=pgp-sha1; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 19:04:12 +0100
Message-Id: <DNDUJQ1H6FKX.1SHY4QW6XIQGE@cepl.eu>
Cc: <selinux@vger.kernel.org>
Subject: Re: alternative to audit2* and semanage without Python?
From: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
To: "Stephen Smalley" <stephen.smalley.work@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
 <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
 <CAEjxPJ7A43QwEU+cZGuDZUonW-3yEj1F1JH8uzxAXe=QSMgF-w@mail.gmail.com>
In-Reply-To: <CAEjxPJ7A43QwEU+cZGuDZUonW-3yEj1F1JH8uzxAXe=QSMgF-w@mail.gmail.com>

--7fea5a88e76aa4c90add6e52d10785f3d5802d3ebac0f6af3846c5638165
Content-Type: multipart/mixed;
 boundary=3e71fd85dc200bd77b592991632f8978d0250ff101ec940ac2abcc99edcb

--3e71fd85dc200bd77b592991632f8978d0250ff101ec940ac2abcc99edcb
Content-Type: multipart/alternative;
 boundary=47285d6df8aa0a3cbeb827f7aece2526ea4649d2fb454fabf9cd56be0db9

--47285d6df8aa0a3cbeb827f7aece2526ea4649d2fb454fabf9cd56be0db9
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 7:47 PM CET, Stephen Smalley wrote:
> I also wouldn't be opposed to upstreaming a Go or other
> compiled-language version of semanage and perhaps audit2allow.

The first draft, which requires more testing
and analysis before I post it, is on
https://github.com/openSUSE-Python/selinux/tree/go_rewrite

So, far I have tested only `semanage fscontext` and it seems to
work just fine.

Mat=C4=9Bj
--=20
http://matej.ceplovi.cz/blog/, @mcepl@en.osm.town
GPG Finger: 3C76 A027 CA45 AD70 98B5  BC1D 7920 5802 880B C9D8
=20
For a successful technology, reality must take precedence over
public relations, for nature cannot be fooled.
    -- R. P. Feynman=E2=80=99s concluding sentence
       in his appendix to the Challenger Report


--47285d6df8aa0a3cbeb827f7aece2526ea4649d2fb454fabf9cd56be0db9--

--3e71fd85dc200bd77b592991632f8978d0250ff101ec940ac2abcc99edcb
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
--3e71fd85dc200bd77b592991632f8978d0250ff101ec940ac2abcc99edcb--

--7fea5a88e76aa4c90add6e52d10785f3d5802d3ebac0f6af3846c5638165
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIgEABECAEgWIQSJ70vGKIq/QxurJcPgn+8l2WSErAUCaxWjnBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIOHG1jZXBsQGNlcGwuZXUACgkQ4J/vJdlkhKzeSQCf
XICF/daT6i+43KpeHgQX2PqcrOIAnRhrrgcCtk0ftN2tV9SBSHTFjbti
=1Lyx
-----END PGP SIGNATURE-----

--7fea5a88e76aa4c90add6e52d10785f3d5802d3ebac0f6af3846c5638165--
