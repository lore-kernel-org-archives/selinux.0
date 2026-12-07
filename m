Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657379;
	b=vc9xSRRwKa0XsaaA1wqWFFS/wqoJEfb0hHesubK7HNmgyH2h3q1qrnNOmpO8TW63fyTI
	 gm6lpzhbsUc+oQEh2+scD5+VTXK5jjvQpigEm4mUACzsHEnYb9/6HZvFmTDLFQ1h92YkD
	 NgCXEg7QR6Ti7U98etDYEzqFhltFoTlB/X2NSFAAgtvuBwH0SDP3Ua6EmBEHfDN/O1GPX
	 Xxas+PxOk9cUdopyiMShp1RXH/mO7bP/Zu26UNLta5ye7Cz040e0dtVccNDVGXfnaJpUI
	 4UeR/A002nWo7DGb5RMY6VabqRH14QJ81Y8ELJlvy4cDPGLqSJ9t3VF6tMkZrIfk9Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eYVmUHNzdHXo6CSKKon+WQrfy1qoSPwiNz+yq/FlKyM=;
	b=4rGtgMpxvwB6PDboArYLkbsFh0mkmQkU8MsOSrz9oBlizWTYlX6eajoYZ5zOHKJgf2Qh
	 zlTjk6RkB9QuyeQOFiVYxFv4YjewUjSElwc8Voq5h6xOEHGWBFSQnlxkHikMioDvfq/o6
	 2DSOzBMT9iPBb9kQyqXj6AwMjPtVR38bEi8lBiV08JFN5wPNBpyLwB2ZUNlraLdUY2vJp
	 PC1tzWVNOQSr9d7JGkGWxsYqbYazr7Elc+I3pJSehgTlx/duPMjPs5VSXnkDyXdUq2aMG
	 iMLLN80M5gpSCr0nEdt9JbHfCqqhOWEKhA0qbGwwLiw1xM5UDVfiLMzN9/1giBjclTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfAVVF92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6552606A687
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 15:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6552606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfAVVF92
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67bee1f693bso2145686d50.1
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 07:29:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657375; cv=none;
        d=google.com; s=arc-20260327;
        b=oYsko5L4fMgLamK7LLpeZBTnSFWmBVlfQz6ba3vFeG/u4qmIkFm1QDnMzugvQQAvUa
         0djDuam0BePK4LT0nyb8fbevpWLwHD3iFpBmM5NHTbU9NRgqUKJDbOE/3FOMWcoVOGKM
         5BUpSizwKbfbfbMJ9R9IO4GWyu85awDa8vRKcYZd6s4v/zzrxtOHUIrdY5swB+UWEazr
         sbzNMjp2qUUS/W3lZxnZ37u/JKE4A/0CNjIXHWTS3oN3qVrXi0V3kSLu5cpZSTJ6oFEw
         a+0TT7IlP+mdjOVjdKPSbgHaizZ1zqyDorDbkEs9xnsChG91pxnS+VSAL5uMwzVWjenH
         BaRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eYVmUHNzdHXo6CSKKon+WQrfy1qoSPwiNz+yq/FlKyM=;
        fh=m742izxfU+gfuLZs7npES3SvQPnGwY3v+XXCGi1awJE=;
        b=jEP/kkjYvUhxkgjc+azs5o10QqLEWwo/SpeSqaa572uNVq7Xuc93y+X4mBHlb7N5hN
         qhb3R49dRIt5GQNUkz8NSXUaYS/HwGQ3KPtJ/Oi+Qrz4fY6qxFo581Yvc4CMpcQezpDZ
         sc2SC4Uyi7wmDhVL6QU8FbPZG/r+AmFjLD6AWpvzwEg2nWg25HbIWctlJOlUcF7SgKc6
         Ax/nhiLmBmjICiNEjXWoNTpXVKXlHIPfeUXmtOmzT6T5VsO4+2dd8dvUiShEdH1BfGTt
         F33SJ+ouRZKxxSz+5mJFN+znUrnbOQ/KYOpMIJfRdwk/T/ACIx+lUz5USxQJ02EZR9F9
         dTAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657375; x=1797262175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYVmUHNzdHXo6CSKKon+WQrfy1qoSPwiNz+yq/FlKyM=;
        b=lfAVVF926eHmh39akUOP8e45USxG8ykwEXUxGsZlaq7g+PxKCpj+34P2AdjX5Nh6nT
         FkbjhHAWCm0QZHL7+OUBmfM1efc/GGlo98eaqpGo1cpKEKE+MJ6R2xtgCrwCH2UZOoBZ
         v3wiRzxn/iag8lrWaah40oFsCd+qSpr8nL+ouJm7MkGnCU28RfqioTccBtG5qTM9KFuU
         1fx5aPU2bxhRGsun6GuGqA90qyPFHjb9d6FUQX5n9PaHeWqd5zpA7hhujDMJV7uz+tXS
         MzGpunJFPlQQGmrXKFzgMI2XF+pckWPEzf2uNhm1uTu/sy+KrugBSNKVPRBBa6hSQbYJ
         l74A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657375; x=1797262175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYVmUHNzdHXo6CSKKon+WQrfy1qoSPwiNz+yq/FlKyM=;
        b=OcKGF7x11/b9W6OCbt0iXsW9YELvv8R4RI03QpAMsFGRgh1R8dMo46PvpaPiIwKzST
         D63H3+oCHv9sd/1AtVjL2JY+BtaS3ozWToRaSNjxz6nJn/JC8JEfz4PUyCUs+tb8F6ba
         7AnESyQrvhh651lBkZnbT01UIqJNmsy1unybCLGJKRjyR/IjAaxwRfUl0ZBHhqMVAQeP
         kbWY0dZOHbpFeuK82E8WCZWtzm1+CfIgY71vgrOrGfVN+6daGLsubrQ1Dem5BmomyO1D
         SrX6zA1NKujAE3SWOG9M+m3loz2UJ7PLdofswlD6jAEJc3LFjgYt5BDrD1GjJB0M04xQ
         O8qg==
X-Gm-Message-State: AB4q+uFk+MxCHcXKC8Bb6NxSCC4x3RA3Flw/AuwUJ2Htoe/Kp3nYma7L
	zSqYpCL22JrcUlFXpJxJknJu0PudwCC1z6lqCzpUhEbxYdJ8dBQtXb49is28cZoDazdqsAH63e6
	9/EBi+2ziSg19Le1Yo/OyQQzq4Hi2M4Q4GbOa
X-Gm-Gg: AZFdTZeFqTZTGKLwU+7s5/jhaildnF/lrgrMHJTHl5wAnwn21pRksj1Jw3rboHScGGw
	eggGJ8W/EGvvOGi4S5B7+xJyLAyqk3We2d7UMMzwp2b4X4oPtLin2kvKMJF5mMlDpaBIxXxTscF
	/+JAiid5kzVHYsak5Qu/bOeDAcAj4y6TgURH1iWcr4NjiIdfNoNE2e9zqehAlE5H9eqExgOe58t
	t1Yk1Xxjx6ei7TRgR5quu15UEBp22JOhV8ZmclQ53DJttgduvyvNeFRuGjFtwBN3KdMC10oYxvh
	/GIBqXrigFuPW1fjhmf5xRRTnOH/ASCb6QX2EYCG75eS+tsyoa3kFQHM5oPAyE3Z+Yd3IwLBM7e
	Axu/LpTmUUmWLZT51NH7JWfLVgVMzVxuxlodEVWb3XoqLphBYQdnagQKDfoosqhUYj0OgBdHWGD
	zOFPUTajijM8zacCuuTIsrudrLpygFU0VEsyZhsa+5Y0A2djcdPmZsk4sLya/J/QN76aTwrQbhn
	QOfmVQ=
X-Received: by 2002:a05:690e:4093:b0:67d:b751:6523 with SMTP id
 956f58d0204a3-67f6a3c1b87mr6050687d50.11.1796657374856; Mon, 07 Dec 2026
 07:29:34 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204185849.18343-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261204185849.18343-2-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 10:29:24 -0500
X-Gm-Features: Aa3M54qkxekCfakhZC3czoaLK9JwMvWy1UZhEOKL1RPQOfuiHSY8A7F1I9nllp0
Message-ID: <CAEjxPJ534QaTd2-3JYwtZhjWn3Q2o+5B5M86zwr=b9s0wowf1g@mail.gmail.com>
Subject: Re: [PATCH 1/2] seunshare: abort the rsync file list on a directory
 read error
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:01=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Build the file list in one pass and distinguish a read error from end
> of directory before starting rsync.
>
> Fixes: da73a40ff277b ("sandbox/seunshare: list the validated -t directory=
 instead of using glob()")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
