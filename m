Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666240;
	b=b3UymUlwExANGFKUyaGg9HvNm3PJuTjdOYUtJqDHudV1PdXhiQaUFKvmLq9kehVZkCGg
	 3DSg+stXoRaka6upjWGG0rcUWdNHuly6B33a4oC5kiucLe+yM5MSbgqTaxZxgKH63mCBf
	 MdOlspUFi04je1M7iKohyIASeARE31JEuKKTCQwt039csDsfTTDXj5Ob/JeFby9Z5gARj
	 Yk2TxS0EK2pYgZFb9ZQUo0MoDrD34dH+Edi3+iq3dJbXpm31nBrbKaU2SlM6/FdwHGVvI
	 dx+W/OrHfkbNSqHSAojwzKm39FEYgbiMIL6GWFIQIHDqvOOeik4NBaxgmCr3VaIecEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666240;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=aFcrd8n//wJLXasQK9en9ein87Aks0HewVyfXIPZA0w=;
	b=tseDIJuJKLmqroPtucIHU19bbzh2xxqTkFLpDmZ/7/zVu+t37tc7w1MDVAw3b5dgzIZD
	 Zpso+yHnt1lI3WkFKsazaQQGx6Yq268Vi5ibLC+724Kcf8A45X8xeBuw5aWsBGatRu4IT
	 +DYEhu7G6Fw/GzzJBJlyP8HYEp+RNct/yh6xHUVmPR0oGF9/VkcJVLQH6a/I9ZA/d7Ujn
	 QFmxmCTptRF9QTWP4wIKzP/PDzx2hlWRIRSJwsdVnSVDNeuDVnj8Oh2yiQwaBkSejsuqe
	 s48VMk8gnEKYRVT/6CmzTE4Ucj5PX7RpXZEVMD49LV6OTZ3hTn1c21tD1aRs2sIU/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cepl.eu;
	spf=pass smtp.mailfrom=cepl.eu;
	dkim=pass header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=VOMfI5gg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Y92Kc/Wt";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9892606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cepl.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cepl.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cepl.eu header.i=@cepl.eu header.a=rsa-sha256 header.s=fm3 header.b=VOMfI5gg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Y92Kc/Wt
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfout.phl.internal (Postfix) with ESMTP id A107FEC035B
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 12:57:17 -0500 (EST)
Received: from ams-imap-15 ([10.64.2.35])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 12:57:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cepl.eu; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796666236; x=1796752636; bh=aFcrd8n//w
	JLXasQK9en9ein87Aks0HewVyfXIPZA0w=; b=VOMfI5gg09biKaQTMD1N0sJ0qJ
	DNA6mnrDEmxFcTtBClHsMwHfjdskW749N89wlK5aGG4q7oqyACYSP0mZqSp6kOBY
	1T1pUjJVbTxVZtt0EwZB9Z1H1GJ14FYDsItGNnLRKXQhpko+6ukqEJ/wFigl1bMY
	En4fZwmAW8p74lYNs9pfKqvF1zqEO4TZC+NzAtY5DmoAss5H/thLm7Bm9RJyixhM
	1PoioKc6bUhmCOanuqkpCDwWw3P+mBJkNGZ4j22lyUxACaYzVBnL03INK8dr9WSV
	3A42AGF4nGF1GIh2MThdkDS525kyzn5IEsxLkJtA1YXdz4lYTWcsX+SmAe+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796666236; x=1796752636; bh=aFcrd8n//wJLXasQK9en9ein87Aks0HewVy
	fXIPZA0w=; b=Y92Kc/WthggnZu8y+ReiJJ82HbeZQz8w3ZCi3V4j/7x2dh1Y0v0
	1Mx7Ia6dn8oezyWsPRuTBIk+uP7+hi5HpK+hdXVQUt6Ufn29p88KeLeqSRdRg67a
	L2snSuEB1xNQcunVPz4G0RPoGE0T36Gq1ENhef0OkSTuOO4Qbeq75IBB/RRmnAHy
	pLxhEB4I57vu+k6hzpI3DbvWhQYv/qo8Qlxg0rP+NIasYMeMTrPUd0EUwiNw6+k9
	OZmJ3A05mmMlO/oUgOjTBXTKskku97vnMSOhtp6d4y9U7A9Xn/spsTEl1/Q2nvBW
	m/p+JhwKrGCD/GKVSgvqKOcBhMynM+U8/4g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=cepl.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796666236; d=cepl.eu;
	mf=PG1jZXBsQGNlcGwuZXU+;
	rt=PHNlbGludXhAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ez6rgph5f+oVFiD2OZoZ2CfMSwRc+30lPBae3m7de6Kcjpg
	aFgtOcRTn06cwfM0cSX+KJYwsnh8w6VaZLKovIkcn4P8QBbs1ExfBWSehf6rPg8z
	HJglEYrnfCc7Gveur6NRKcVRMZBDqIhxXR1sgh9IFQo7qwjEivfzV9/LCtlMal15
	f6DXuV7RuI1uTUZ/NqPCudtlZ+HvlAwNprV8k4FkyxL7WZLpjnh/LeFrmOd89CxS
	/PFPPCwLa2g5xzBWW0OjcDptPeuhH88MAsBbYYxeFuabYpIMBrR6sekj0g1/0FzB
	Br3fkoIVR8sGIkwB2VgTWqlhimp0PaQig4P48pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:x1xoeUdYkEsA5y0h57iobP9UciKxsGfAUeJeqIDVfJY=:pMijOVyHz66rkRIprBlyWI8FVixj87XAHKacK1e+U+E=;
X-ME-Sender: <xms:efMWawsHdDfgvh7-CdYf4M3017q3vmMTY8KAB6MU8a3kwpUnRlxIhg>
    <xme:efMWa4S1bb6GQnyTCeXShY_MYqZJyjQCjDXdn6rt1qEFPinGyBVcOlG1SHDh2dAAj
    4tc5HubA7kNIV7nDZy8W2XmmfwtHXBW570zEdkS3pbJUoLTZ_H0HVtq7g>
X-ME-Proxy-Cause: dmFkZTFx2J5nLaSneTlmudbnwH4Hk2OaoRCDOh0sUfcFuUne0UlkrUCid6w0wnwtlfPvbl
    vhFVFH74JeADgBJMMElpquKro9hPv053/awM9cFy2vHLfsUNVLxysOun+fhLXZ0QfdPE4y
    E1Bhn2HNItwhHCe5AkEZROU0AbCBu9LYPrTLMtckG+X9aQUK/yIHSV8yErGUht12FExlOH
    li4bqh8UGgFEaBBKjZDozBhUewafU3Gh3g9fJmYCIgvCaneHNkkVF9H8Uuu/7cvzEYQjup
    /p0FOKFV9rZZ+LeaGFidDlBRAxbbhx8Zw9cldrN/wQqxceJATbknjmpPYqHKuVjZvzxMiC
    gZ31HH9bE1IEFmP7MbGCubfNkZ/EgRgVmypiOReWjvgnAb0fLyBlK5/eiL0H911Wthx6Z1
    w+YcreG6mncZ+fG9sZO4b0UW0vVQhAI8fferDAtaF0bLBoa9QioEK/QVAFFTdLyf/w45vz
    ckM+uPD+kLbNG4tpDZyunssyreR4X/aQANG77Tk9XDt4R648nSgMC22bAYRU+Am2zALRJV
    OIQgpee/EWsiq3JUI6tTESLGws9jLjX2p84OXKw/H40Oes8XRmqfWdJKWYNmd2PUWY9rmb
    jFFE0tXqpl5cROQGzuQlN/0OIxdh9V2zwAst79RK6WgrN+vFgy1zMIWXCdGQ
X-ME-Proxy: <xmx:evMWa8qGpUNKEUky18eNnYC-Z0Zois6CIpQNtNNxjTMcKlVxQP2Nrg>
    <xmx:evMWa6ZjltvqNmOgQ0cPGtZvjjwuZWczcMNeJ9YHp1HC_Iy7dHzBDw>
    <xmx:evMWa0QN-df6Rg-yqSTR8aaN0RYVHCgK5-kfj8h3_Vy3Y1lQ2gayqg>
    <xmx:evMWax4_N_TGAg4uuQHji0s20JNhHl_4jkA0vSqgk-b4LjBuUPjpNQ>
    <xmx:fPMWa2jMBrqtqTo10bCQZstJyAVpE1y7p78QdtulgjMDXQFQEXdTxlux>
Feedback-ID: i8c5e488c:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 4173222C00A4; Mon,  7 Dec 2026 12:57:13 -0500 (EST)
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
 boundary=f3814b145f335fb608737b7905469458325ebe91c85635153dae53841422;
 micalg=pgp-sha1; protocol="application/pgp-signature"
Date: Mon, 07 Dec 2026 18:57:12 +0100
Message-Id: <DNEP0WVLMDSD.3HFFYKXGF1XVT@cepl.eu>
Cc: "Rahul Sandhu" <nvraxn@posteo.uk>, <selinux@vger.kernel.org>
Subject: Re: alternative to audit2* and semanage without Python?
From: =?utf-8?q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
To: "Stephen Smalley" <stephen.smalley.work@gmail.com>
X-Mailer: aerc 0.22.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu>
 <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
 <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu> <DNE0JT74HVON.22EH58BTIE6MM@posteo.uk>
 <DNEB2VV6LN7X.1Y15J7DDHHMXG@cepl.eu>
 <CAEjxPJ5-zQvNOceVrA0O3VZPObP8fimv3+PDuiHK6AuQcUJvKA@mail.gmail.com>
In-Reply-To: <CAEjxPJ5-zQvNOceVrA0O3VZPObP8fimv3+PDuiHK6AuQcUJvKA@mail.gmail.com>

--f3814b145f335fb608737b7905469458325ebe91c85635153dae53841422
Content-Type: multipart/mixed;
 boundary=aa89968640d7c7f855e8273cc16303c7abf930b0b2d3f0e214fc36265c57

--aa89968640d7c7f855e8273cc16303c7abf930b0b2d3f0e214fc36265c57
Content-Type: multipart/alternative;
 boundary=80f589a936ca61c7faf00c2588bae2b6f5c656caad9577a74511bf036360

--80f589a936ca61c7faf00c2588bae2b6f5c656caad9577a74511bf036360
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 3:47 PM CET, Stephen Smalley wrote:
> For an established user-visible interface like the semanage command
> line, I think re-implementing makes sense but am open to the
> alternative implementation approach if that ends up requiring
> re-implementing substantial portions of Python.

I will try to eliminate most of these and replace them if
possible with Golang packages from top-100 most common packages
on https://pkg.go.dev/

>> Yes, I was thinking about now so fashionable Rust, but I wanted
>> to write it in a language which I have at least chance to
>> theoretically understand.
>
> I agree that we should write all new userspace components (and
> reimplementations / alternative implementations) in a memory-safe
> language like Go or Rust.
> I too would find it easier to read Go but won't take a strong stance eith=
er way.

I will let you know when I have something.

Mat=C4=9Bj

--=20
http://matej.ceplovi.cz/blog/, @mcepl@en.osm.town
GPG Finger: 3C76 A027 CA45 AD70 98B5  BC1D 7920 5802 880B C9D8
=20
He was born poor, died rich, and never hurt anyone along the way.
  -- Duke Ellington said about Louis Armstrong


--80f589a936ca61c7faf00c2588bae2b6f5c656caad9577a74511bf036360--

--aa89968640d7c7f855e8273cc16303c7abf930b0b2d3f0e214fc36265c57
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
--aa89968640d7c7f855e8273cc16303c7abf930b0b2d3f0e214fc36265c57--

--f3814b145f335fb608737b7905469458325ebe91c85635153dae53841422
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iIgEABECAEgWIQSJ70vGKIq/QxurJcPgn+8l2WSErAUCaxbzeBsUgAAAAAAEAA5t
YW51MiwyLjUrMS4xMiwyLDIOHG1jZXBsQGNlcGwuZXUACgkQ4J/vJdlkhKyJHACg
ip7MudPx/c8WYFJyJ7iEkq/OjvgAn0zwJzq+Ijjg2oq8gzHu/R2E1Mos
=U2Ha
-----END PGP SIGNATURE-----

--f3814b145f335fb608737b7905469458325ebe91c85635153dae53841422--
