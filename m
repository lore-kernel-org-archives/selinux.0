Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796763490;
	b=47MdgEzRklzreKHz85+8KJYNR8sBD21aby16HR26/xGJi6pbIWOJQ8By0O2Gt7hc0rcq
	 SA6UVXVyFAiOQMebhyAwAw4TCF9xGWkqiysHKgQPmzvupSY9mP78GcyNOrzsafLQahtdg
	 a+GD78ElCIKjq0klEjLOTOrk3H7cf5aT1g0RmrfIYS+7co5uSh0tzQzereSKwWbw7gEZ5
	 ncLLyzRpA781wMmqC5j89Js/m689PJzY3MHewGnQKryS7Lds4PQ9nBEZ4qLStNml5d3xj
	 VNiOTd55jKOMPgk2hkF4V+ORpcVBATpwgGpa4TPUT0roKWXlZHrfXZ6TMDwpiXeVOeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=e76gYPKPFwLwUGFxCZTbOJqJEgr1xkbVjJKFFyOT6CI=;
	b=nN0JCvdcqipaheqCh7Kgp8LMs0l5VWQKtCGJfHxTfPk7EWK65ZWYSLcfm19LbbrwPkrp
	 msjmifOKfOwhpMcY261XHqSWRsMs98r8qpFhtTMb4V77NrbOKi/ob9T6bD0AfpSx4A49K
	 oPrGwq3WqrlIbOauitfojZWZOW/DL4ADX016HSNk0v7hruM/0ZQn4lHRl1BYdmqCzVxzQ
	 bzUJVxyA6lBI9LozsJLWgUrEXrkfrSU4vDVMvMR5lukZaVcZ8Jpa0mBfEeHUmcGnjRz+a
	 GmwHS1EXwreE5TA6RZYwX58mAKSa9mTS5Ejhzp9Q5VSSH1Nhwp3riiDMocX53LAi6Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwVCe6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD24606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 20:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atwVCe6s
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67df3b1ca06so304502d50.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 12:58:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796763489; cv=none;
        d=google.com; s=arc-20260327;
        b=OgRcaHNYDAiODGxitjsp0W79QNqfruTDqJo7Oxb7vfVOYWbo1Zr2PXGyXakCObI5Uf
         IOeHUBs2vqJPhqNcxQuAwxPlwAaexig0Lb9oqBClUkRS/pGx9j0MATyNKlczzUDrZ/+m
         O1p1UQjpAv43MtoJPP5vOBZhvWcaOp+NPiFtJoLFVMXzDMsjuqYkzSULqj1zYzHBOzcm
         WXYXMwNXnbHmkVLXARVgt9dW2llziz6ObHY2O81gWcMjYw/Y+zo/HtP9cFlbepHh2Wba
         PjFtUQsR96GZcf4PPJ+CMOstNmtkht/mAkD7P8wIx2NncvWDzp6FXqxipvPQVjZ9q9+v
         lXqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e76gYPKPFwLwUGFxCZTbOJqJEgr1xkbVjJKFFyOT6CI=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=fAGBScDl8kS4xMhTiBitqJaW9tGEamNJA67qHS3YSi9D6/MdUJ26PIXefiFQEpJYxm
         ZORkWf4DnB3K+dnkBmIYNb10h3uAFu69r4OLf7OhTCBroq7JIqS1IrYScS/WRjQ50kXy
         viubcpG8YLkl06wIj+624FmPxW4sQqTq4QNd2M/mpXz1o2LyAF0jDIhlr6zZPOb7Igg0
         I0nkok4ggPZzhS1tiaHLa931xYJ/q93+EvjMY16VcTOyU+m5ak+5HqFmSwso9E4DQVpr
         Et2cxr7xYUYm+pitLRP6z1ff26yfwMY5R9J/gbyYj26SuEq+/5ap26P2CdfhhPxOqnHO
         bZbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796763489; x=1797368289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e76gYPKPFwLwUGFxCZTbOJqJEgr1xkbVjJKFFyOT6CI=;
        b=atwVCe6sNhUkb5azEK0L9288CdK5fhVjQji/LWKQFbXito8229bsc2gMBBJwmUiOWk
         /AZsWCWvd5ZA9FscPlGQF0Wlg39bru/KmJ3UTHF03SH33rhAOJOkWglhdod6JMM/+ljl
         XOrbgNd3fZSS1yoj1SciBgVJq78MPZPoaOWGt9fhDYOL7J7KNvxROh2n3VGtpcMzeJ90
         OLkfKDtdXRRBpn9aRd+rWAao+/lzRHmwiQaAbDc9auuGegjJitwCArPyK2UrfbQJtfkz
         I49gNurNonRt+7mE6PARxoySv5ZbncmXUv/8pSCHKk96ZaJVzJPGOcE1y94nUvfhFPTW
         /P9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763489; x=1797368289;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e76gYPKPFwLwUGFxCZTbOJqJEgr1xkbVjJKFFyOT6CI=;
        b=uyZSx9N2xivNzBmEeOoRHcIrngMv12YV7+mg3fC0tpBe+goX1i/14B9pKRRcvWGZFq
         KyKMM9c9DesrMnoBI4Yfoewx109YlP+Oxuc+84r2fjcF6K4MJVNPBAHWbBgGL2k5TjC0
         XxcONNTo/vJrdEG7b64WwQqSeZTRAWMQ/aMjK16vyf7+Vi5dP5R+CAMpM2el0Y4B4l5b
         cJxxhm5bJ9/pWfiow7bXbGNJ+kHynV2wMptBQn11RP0A7fs2pe8RNBhK1zV0V/TEdJUu
         l13plaISRDbiJz6uBygg4GKkGTGqAYvonRngYDbBql53z4LvKTkGfT+1r1o+RYlOxuuq
         Aa+g==
X-Gm-Message-State: AB4q+uGWWMUUSi6mkbs0htzhePci96IkfaeqohDYoWSvgR0BZf0C5KY9
	2e6208RT++TTYxQTBLI1xd86+3HosCW5Rj+buvP491lizdfJMAnBBMiZjHhVpILubj1UBlPg7I1
	pW/EiV2Uyq3rXHzL54ovrF+SiCdeQk87hDUbQ
X-Gm-Gg: AZFdTZd6jzO7KWPGx8o0RdmW9aqg1M+WE6QIJ4jcKYbp9djcsrL4LqSVddngh0exDML
	VcQDUFiyC+ZUjt65OIUCgO1f4rAYEvSCqxCJrY0KnRSMXmiFG6gX0m0XXLXeVMnc80VvHDeZkV8
	WlK6/pvZOyPHDr5hoqYmcLFTM4xTttQACYQDseLRU8muUvqKCiNfPR4UsqOXO5vHwHb0gkAZayq
	EHzFznagtwOHQEpKGq6f6NbK1DwSrpyhZEAtVTBDKZejLGC0/62DzTSnkvcCuM+o3BgWSsZio89
	TfojvutZ7lIyoeTLXqor7EVMYc2d8Oe0vealGXWoP9BViaYRaVsRkOQTTtuP6K6nzsfkOdwyByR
	fx820B7mCdRgPdkz8I8KHbvbkiLgQgYt4KwQ0gf1xJ1JVjDmcpg4QfAzhvnGR8CA7wTlwASN2id
	uUPxXneTqbynh/H6298EKc9/bQ1fJjVrLXr3mp87gyt758q8wQYR7FiHaN/w==
X-Received: by 2002:a05:690e:4843:b0:680:2929:8061 with SMTP id
 956f58d0204a3-6802dafa2f4mr91401d50.37.1796763488885; Tue, 08 Dec 2026
 12:58:08 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208193052.31243-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208193052.31243-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 15:57:57 -0500
X-Gm-Features: Aa3M54pRUQqnySQvReQdr7_GsnaHXHaEeKhCzCVTIQmOP--DCF1vEfTfK7kieQI
Message-ID: <CAEjxPJ7=VZfy_tA700D_n3ohbEf3mqs5Cj4bifMvTTzVsrxQJw@mail.gmail.com>
Subject: Re: [PATCH 1/2] newrole: send the failed USER_ROLE_CHANGE audit
 record before writing the error message to the caller's stderr
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:31=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-D7LPHEWP
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
