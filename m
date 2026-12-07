Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796669097;
	b=V3BIiHHmfMXPbDAp19Q0BVZWE+t+9EDUVTFyGfZ1dfmxBrzltoHVo0UP7lt/og5YA+4O
	 l+w0xToYcGeNW9VAemoSqFy+MMkl96ScpouSwLAhFp6YS2MvetbTj3XrcvWmxKmGFq9g2
	 F5lVePTrhd8wRDZppqTlCWgiI1sTEkdINMUS3NCcN5UX+wAdPhNmw0ubFd6x4VzMrkZk5
	 3vQu2Zex2lAt0NfID/9f6NT4k/HC5wOLo2E9JuuR45xz/oZUu1YfrJXTP9ZW8s76J66J1
	 4Vg8+yzuPs6hWCsVKheyLw1IWPmfP+LvjUgnLT3IFIOPj2vwFegLWipHuzmVRzOojTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bb9KDUieSCH42RZsZzzr2V4c/xoZDBImZRSqP0Y74nc=;
	b=4ixYve5AJihXyt6tAyefyf2Me0ILToVa6was88ae3Fp/oT+XIJImu9B4a7bDGdyTQ6Zy
	 4++p6wsbD285Kw5dXMTr37q7nD2HTEnzS24wEv6tuBp81GwWGHx/ZChqXRZ9jAosPw+VL
	 1Npda0feNiBeDQbxxCptaLTjXx/rW5pF9lcypFs9Mij5GE0qZLqEEYQLQNC0Xjf7p3YnJ
	 qEoGJ35OUobmxc5KbTp8TTDVxLQkF7T/mjM4utMh+YoPE4ufSS4i+ODVx475TqG5s2cEm
	 LgI2VXMlIz2ZPP6pe5Xuiax3wWfKUJD9m8iI+ZZ5TpRDJyms1kPUJtKzmguWGokm07Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkvW1kst;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5869E606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 18:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5869E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XkvW1kst
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67db5e13b0cso3591712d50.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 10:44:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796669096; cv=none;
        d=google.com; s=arc-20260327;
        b=pgx1oEoL5zUkDQxDhWC6YyPVtxV7jmz1we0//8BLvbVVlzjYaEOv7JTR3ofF4wfaJk
         oDCtaEiW2fhTQVA4wjkVqu03w9tFpXJUFx+4JLofyOl5BvOXO5+DoDXc5Eu0PK2iaF+U
         NBro5E714RnR3i8KGvxCAS9zZJ4VebmzWb1IcmTanr+1zz2pIUZP8QFoAkxYk1GQZ5BP
         HF2nFi6l6DtdMoZ0DFVIZ05urthog47KScNAxHfxShSJkXvQT8POAg278bbETKAe9kSJ
         nxJ1C+yaM9SbFVyK+nUmOhmJx8/Wu+ijSmFgS7WTXtxZJJQ0dMtDHC3MSxMgxMN9y3+P
         TyHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bb9KDUieSCH42RZsZzzr2V4c/xoZDBImZRSqP0Y74nc=;
        fh=2kSvFokoyR7P6Kzm73UdicZpH3MPCSagWFj9Uo8DjbA=;
        b=CoCVMK2nS3VEKd8Z3CfvGnBVwJwPbyJruimnuTrBfdcMPvHjmttoKMUrvagIILf6zx
         LrR4l9s8K3QEyZbkzh6Y4f//uy6UY7rnOQus1ZgmXr2l623sj/F6WftaHenoSmU3PRux
         LW1Tko5OeJEr9OBGvyFbpQvO1ol3UDfgTd4kLQzXaZr0MBz2N4Mu3vuYDcqVmf4y1qkl
         5GQkmNPfhrGoKAB3A/+GwnsQN5H03dBOfqORjY0kpDZzFHcWaZkKqAcfLikP56OH2fm1
         4ttT0ALcrHk6a4yjOBEk+Xb7RlRd1nEDly+KEB1nWFwr1HNgoqVRfR4wDh5Ed+iPADcw
         5rMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669096; x=1797273896; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bb9KDUieSCH42RZsZzzr2V4c/xoZDBImZRSqP0Y74nc=;
        b=XkvW1kstgLGMz2EbSEC5DrOEedjlNBhFf277tk4JpyuwOXOJHDPJXDqJ/pf81Z/xLr
         8uqDYsz28HR7RJSPGvGYvcGnnBj56BJlocl8PbYvIrRWNYX+mzo51GvrZ6pHy0fAVTVD
         GwGVDc672cF4mobSIg9oTYyLBCE0KSBIW8LWgpYhqjS6QGbLRdAH8tSpP611pyi9VXZq
         Tl1Ymt/73Cr1hTe4t8TWi0trOb8rtQE+B2asoQD/709q7puYfVOydIhkxLKPjJQX2NS8
         zsq9153fXMiaNCIjaJDA+nxodTzzVUtboQGdtbH/XaWVx6ESrGIYlsWQ1b4Jon79GO01
         vS1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669096; x=1797273896;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bb9KDUieSCH42RZsZzzr2V4c/xoZDBImZRSqP0Y74nc=;
        b=yLCmo5IpNibzGQEPcPLVuy60h65jrv9iPqPx/5goJycBj/zgrj2sK6ffrNl1kg6oEr
         u3k+1a8ktrS1t7AMZoMtK6646cuu6GQbI5YJJRw7mJVkzMEpkEUjY9vVW+Nj/1vVYZmZ
         7sidhplSlFxSX7NvFGHO4ChKyBrtkV/MphA532yjauKlBZcXc4r0PFRLXnCC96/vWZwb
         ZJvgzEAMl28eMgg8IOWJueiyhBYG2lb8HhokYm+zqUdqPZfeRggJD05mSf/w4LdPbYHh
         O9VyJd9f1x7KZaoVZub957NRCgof0ZGu2//nSCTdV6NSWXciWOQtvP8kq+WcJRz1+ho7
         wTvg==
X-Gm-Message-State: AB4q+uEAeOny/cCp+UHJiB9NuldnQF6UlCf/4uAW73tAth0KtXKjA6wZ
	BNd30n4EhRH0R2RlQrnQMm+FMZSwQm4vPCpy6h4st5matRSmcljx32reECZ6a4tWjXbZWelN9kg
	VLcsf1j1CdKqNzfRKWz02NGM0HwYhNGE=
X-Gm-Gg: AZFdTZfC8xEDeMCk/0XfO33x5tUdlM48oeTswW03F/3jt2uZ2PVASr/+zJzHWXYN+UC
	sJqXP/4irsgQRk5TEL9gshnaey+5ZYVXnHDDPJxF1HJcgX5j5TvHAUzudWZaS7iB0QpxfggMfC0
	DUvM4ERcI0zNth4KLa2LKIqhiijqmuff4uyHghnGCruwq0HaSR96TVtOnDAz6IJvg4PYrIpiCVp
	MXSiuzjI/NnLtPcvNksWpKFFgmE5WJgcNMTA+kEhJNFkkfwYs82VFlz01YqD3o5xf5AWGVxOL0M
	VTcqjihrpe3Y/OlBuw2b66YkhkwKVBDhoplnijwbG21MwIZTS0IcrzrxMv3AEfyLpQwaWzApCJF
	3wuoDxUJkeK8unULBKdR5H+r9ycHlJTmzjvOFUrftDHsccERhv9LREuPavlsRb76ctCRAC53I4W
	/8VmIvZS6VnKAQicrS7IU3TTcSu5p9at0+9MUM5MZw+2wud9er8h/fRnyygQ==
X-Received: by 2002:a05:690e:418a:b0:67c:7317:de79 with SMTP id
 956f58d0204a3-67f7249c0fcmr3582106d50.107.1796669096321; Mon, 07 Dec 2026
 10:44:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABqaJzoaJMVNNg+BdKrg0O8NUDsRy2R=YGotTG6c1zHO4ySMNA@mail.gmail.com>
 <CAEjxPJ6v+zSKsPYg4zdb0sY1UTT50Dj2QzXmXpX2KprG9k+n_g@mail.gmail.com>
 <CABqaJzrWvv2k8Uyy8_c8Fc-9dkDegmerJ28nLp2YqLJDoEzLkg@mail.gmail.com> <CABqaJzr3FYC5=JwVftAioh5VEfHEF2xec8iwD5GKAMSekO6fPA@mail.gmail.com>
In-Reply-To: <CABqaJzr3FYC5=JwVftAioh5VEfHEF2xec8iwD5GKAMSekO6fPA@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 13:44:44 -0500
X-Gm-Features: Aa3M54qgE8hFqXoNWVGk3NorMGIuHMHIiS2EKO4cFZ-CB8nu_SkH3uhWdMOYsXU
Message-ID: <CAEjxPJ53uP-sSfr5FfRdkScJmXAx5mnwdWLGRpj3YD1YEzvi4Q@mail.gmail.com>
Subject: Re: libsepol: sepol_node_set_con() crashes on an unset context
To: Daniel Tesfaye <dl@ieee.org>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:09=E2=80=AFAM Daniel Tesfaye <dl@ieee.org> wrote:
>
> Hi Stephen,
> I hope you're well.
> I really appreciate the quick reply.
>
> I am terribly sorry for the late reply - this somehow got left in my inbo=
x.
>
> Yes I agree with your assessment per security file you sent.
>
> We would appreciate if you could handle this - we just ask you to
> confirm for now that this bug is new/and will be handled as it is part
> of our fuzzing research.

First, try to remember that on public mailing lists, top-posting is
discouraged and pruning replies is requested (i.e. reply inline after
what you are replying to, and delete any extraneous content before or
after the portion to which you are replying).

Second, this "bug" has been present since the initial import of this
code and it needs a programming error in the calling process rather
than untrusted input to reach, so it is a robustness fix rather than a
security one, and not a very high priority one for us at the moment.
Maybe when we are doing dealing with the ~300 more significant bugs
reported by oss-scanner.
