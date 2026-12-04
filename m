Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407333;
	b=Xdw++r2jzg/0BJCmzjgQ7x9RgbI2RrrkY0CG22z20qOork+7fFmpOdhLYsea9Zaf0Z89
	 z5lroeJ4nd3VgKGKw4zJ38ZPxEkYoQIPBZPYO5SbA2oEKi8GSGSAnsXdBYz2jFfYs0017
	 YFCXVubyeU1RgED6CA/07RBKRn52FzaOtZkJrYPUXpKc9CPmksuaEMG6IoR+Hoiwa/k+S
	 x6PiXktc+ouTw4MphFhcR+gG9Pg65oc1ORiWVhX2FT4xxoMjUm7vz2OO79XfeveBz/I0X
	 AOH95SgJHH8xdICS1Zo6cIpyjy6p8/4sQecj/7B0s1x5/EsSGDepqQuwZMSb0VXzlKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407333;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:X-Mailer;
	bh=mDT6m14lyo//RZuOGjmo8uecu+o4pp8a36ZTe+n3diE=;
	b=DGg6iq264mJvwkTXPfpGm9y8qgIS9jLzuMyVxVYKZJuR5X0Q/reOpnO93q2ugKUGq0x/
	 zv8x3cEsiNSNxCIXHQeTGTZ8WKvf7gbFOShReXvXvdc550sHnFnKF3EXcqhzqyiiJHesr
	 pO5xTPhMBnXcjrVGZg7/AtcVcYsobjz/doRVh4ujE5xL0BRPPW3OGMhrLdpwLDu/B8TmI
	 4zVRb4Hg2SAN43wWWiAnf1gkW5s6FhjhBgvC01iDtA7kgK7sG3Rskk5j53NERP++YxxwD
	 e5cB2mMU4Ys8wMreCsrk7jD3lVN67KIyqmh3rkhJYdOM3xf+4AGGMMnbzOWm6nv3W8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cepl.eu;
	spf=pass smtp.mailfrom=cepl.eu;
	dkim=pass header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b="Xeaj//2z";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="aoC8KkT/";
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F64606A336
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 18:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5F64606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cepl.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cepl.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=Xeaj//2z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aoC8KkT/
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id 777A2EC2BF1
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:02:10 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 13:02:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cepl.eu; h=cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to; s=fm3;
	 t=1796407329; x=1796493729; bh=mDT6m14lyo//RZuOGjmo8uecu+o4pp8a
	36ZTe+n3diE=; b=Xeaj//2zz1zZcG9kBAvafVdaqitnxS7sxf8KAkxQpToRWpAk
	oBZpckoRPRFKrYcsh+s04yCJEA1f/cLPmXImSQSpFLuaihs0Eh49tTBSEpN4XhrJ
	9HiMz2kV6AXP+reJFN8BEA8CLT4nCn4Hxouy0mess2Klu3auPcWFuAON8q+IwHvV
	sndZZF2BQL/13lQ54SSAvNKKxQqy67q96LxheL6NuAeh09POZPnOj3fDIKRJifpO
	tUd8Z5T7EUTYsRdSYamHoeI0J5G1Ftbr6HItGLXAK7T3wg2TGFvghxFxKpXvDT5m
	60EzV4Kf3DVnvslm/nMeXddZqbdSdfpxYNYbgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796407329; x=
	1796493729; bh=mDT6m14lyo//RZuOGjmo8uecu+o4pp8a36ZTe+n3diE=; b=a
	oC8KkT/pjFub/Zh3iSu0gbOvpkwJc/TG4v25UNabQYQODOzDTdL7PfYhr8DxJqFD
	i7Nwis0tBbZaDC6fD6kCNMcFkXdXk+en90PBI3lrPWkZ4FLZE8tuKANlZ18v39IO
	EOX1pZjsEvgb1gUW9VX/Ecj3l6HYMwyOyaB8/NbCbLjukwfrmBdGX4MPaapT1FP8
	GEL6JNfCVyP964WFwWlB/8OXyqAVcfItqK3Eymf/4otg+IM0ZaXuTpbfciOt9Q/x
	Jg/JomPmAZy8C+QMjRFPhYTNzMeCS8cAafk5cCF1sL2oMoqG7hwYqnKVOqkDv3Ri
	JraFKJxmRjHAairyfClEQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cepl.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796407329; d=cepl.eu;
	mf=PG1jZXBsQGNlcGwuZXU+;
	rt=PHNlbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:iU8t3HdsmXzYoUbLEXF4UrfYlFsLRaSZ6UxWWk+k1SAe/Hm
	NL8EjnBEC0xt6FnyFcdGJ76Omm4WfOAVIiWoAESIageEQibuzhc3Gj3qy8TGHVbo
	eSar8+E3rktRsUcfcuc9oO8271NKrxH+R+PLMY+ipUTh+FGzutmTqBED69T1ktJL
	pQQ/2Qu2rQrnxDZIKU35OdR1YOi9MaDtD24wHE7G6aisz64xhIzPNLfHMbka/cNZ
	n5VPdq7RBFaxH0PbuMwJ7L7ZdnIiS9lUQQ7OZTWEzyFhDTLENAJd/A8MVHHHmtN2
	JGkLu4pUm9TQdxQIArSL8e/Zv+WmDyVbdx9SIpg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-type,date,feedback-id,from,message-id,mime-version,
	subject,to;
Message-Instance: m=1; h=sha256:Rfhjt2fEZ2zwzBiK1g1eVmgBL8anWk2/RfTxkjzV3Bc=:t1sWTPkZ5GU80b1Qvh1S0l9yzLhfkGMVZqdkyali4sU=;
X-ME-Sender: <xms:IAATa9U51FDY8XpiGglX1a1Zfr6U7tHFaqydYcKsn4LWWQ8YgrOSmQ>
    <xme:IAATa4bRPPg2PMMSrsCeFubXx5wqohqijxDO7KtlESlmEIsoNSfFjFFwi1Le5M02o
    87Yesu-D4X0myNfr8IYvdKdGhBsxyJWGD7T7FsVXgGc2Db1a7EHUbaI6A>
X-ME-Proxy-Cause: dmFkZTGZ6qBY8QpA5L4nVuLpIp9eflC+w/Ic7FtFXDcYNUbXw/So20R0O6B2lR5mBYtbrL
    0GYBC2q/j+IqkcfEZUn0hOvuuO+5saQ218eKpfEH8pGpqxOMyVVaL++2S/I8wxe04ufWnj
    XnA+GHjY/jEwjciuok1oqjKO0DYBFDEjytfdPQt7TBSvSyNKrM6fK22c6swNjkMCzg01Lu
    hYSEFgfB/ewK1NOjfu4koOIjulnqa5qUiBaHH612fvXzVKUcWglO52dEsghuQdLNYCJQUd
    sgeAaXA0jElXd68+PiqQ3gbBMajZ4l1LNYxrI0t42D6znkwA2MKMxNvkc0cBIeIDxnLppA
    xApxv96BRl5jVUULtAwGnIlbrtomBiheSMt2UvloY7JASSm81WayGsVTCPhvS5RihhcKav
    HWJ8bnFZVt+Qk9Tl0FH1e1Oh+28qC2PIYAm/lDQNXCzRdsPoTRh0sTSnW4SpQg7tQVLyTK
    JNTzRFVnPUxnJNW+iXflXrkAlLjeoqHjZzaNB43oMxpwlPZEQd3i40uTZWDFB0ptuIlxmy
    uDjXTu1CTwFKXqNVpphDDyiYI9jlkzkPvULNvVck0dLdbDDSdtPdo7EtpEYMiNAQ1cuEbK
    vAvMyJaeE851TOAm/KYERJl7Ja17KqIg97xaDH+5nRiJIlrpG/P6RhtkGI8Q
X-ME-Proxy: <xmx:IQATa9E5lu1jfnetTlYu7xSPuKvyATjKliK9fzETBWaBH3aC88prLw>
    <xmx:IQATayTlCRTjuNk81_i3sh0KRUsWtWApKQJGaHsFqwuCTfFH_e41pA>
    <xmx:IQATa8DdaYLxTIEyEIfkzSW6GM065fvHIphSIeTgasivhNOe1_DeKg>
    <xmx:IQATa63X-FIP1_NzJSzOQVtdwfpdXdQmaUWZqD-eXR4gd7CYT4hgFQ>
    <xmx:IQATazbS2RCJjN-BRUV6j_fsL8_bicmNZ3XcExvsRwH-ZcaxqkbLlB98>
Feedback-ID: i8c5e488c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 3542422C009D; Fri,  4 Dec 2026 13:02:08 -0500 (EST)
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
 boundary=5878618a12747b0239421a11637035398ff3480d84685614b586cd1c0076;
 micalg=pgp-sha1; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 19:02:07 +0100
Message-Id: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
Subject: alternative to audit2* and semanage without Python?
From: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
To: <selinux@vger.kernel.org>
X-Mailer: aerc 0.22.0

--5878618a12747b0239421a11637035398ff3480d84685614b586cd1c0076
Content-Type: multipart/mixed;
 boundary=9fa3051667e33a0fde0af106482cf4f82474fa016a3b5dbfa54b8695a853

--9fa3051667e33a0fde0af106482cf4f82474fa016a3b5dbfa54b8695a853
Content-Type: multipart/alternative;
 boundary=b22a2d727617ef072dc926fa7aa80f916cac04ede4de5d7ec5e40d8f2c14

--b22a2d727617ef072dc926fa7aa80f916cac04ede4de5d7ec5e40d8f2c14
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8

Hi,

does anybody know about an alternative to user space SELinux
utilities which wouldn't require Python?

I am using a minimal host distribution (based on openSUSE
MicroOS) using distrobox and Flatpak containers everywher, and
I would like to eliminate Python from the host system. fwupd
(where fortunately Python utilities are used only for management
of firmware uploads and they are not required for end users) and
SELinux utilities are the only ones which pull in Python for me.

Alternatively, I can ask a friendly LLM near me to rewrite
those utilities in Go, but that would be only the last hopeless
attempt.

Any thoughts?

Mat=C4=9Bj

--=20
http://matej.ceplovi.cz/blog/, @mcepl@en.osm.town
GPG Finger: 3C76 A027 CA45 AD70 98B5  BC1D 7920 5802 880B C9D8
=20
Scouts are saving aluminium cans, bottles and other items to be
recycled. Proceeds will be used to cripple children.
      -- from a church bulletin


--b22a2d727617ef072dc926fa7aa80f916cac04ede4de5d7ec5e40d8f2c14--

--9fa3051667e33a0fde0af106482cf4f82474fa016a3b5dbfa54b8695a853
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
--9fa3051667e33a0fde0af106482cf4f82474fa016a3b5dbfa54b8695a853--

--5878618a12747b0239421a11637035398ff3480d84685614b586cd1c0076
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIgEABECAEgWIQSJ70vGKIq/QxurJcPgn+8l2WSErAUCaxMAHxsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIOHG1jZXBsQGNlcGwuZXUACgkQ4J/vJdlkhKys5wCf
VNgGw5eP8RQFduhllJzyy7ZeaqIAoIVueufPQN+DZZSYQf+1D6Xiz/Or
=ycFq
-----END PGP SIGNATURE-----

--5878618a12747b0239421a11637035398ff3480d84685614b586cd1c0076--
