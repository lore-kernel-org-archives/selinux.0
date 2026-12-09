Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777768;
	b=nqwhL8oS4slGYlSJm7zUU+eyXI7T5nzuSk+CNidS8z9ZSUrFARiUpzBV32zcPwALZxBd
	 PM5QSv/12QfkTJBmtLNt1bmXHZkvjMNK+mYGHq1Zz6Csik1+c8/rcpP5weNDZEYTORB5i
	 9tSxA/tI3MDUECd8sXN/Z8LcKTdhGQpPpV6rC1RiVmLB/iOtkirCEmbaL07zU+7/l203q
	 7o3f8KP2qL7ckSJxoCAwtR0WtLaFwFpiRkmyaQhoC+F/8KJP2XPOsdSZA8uMfp46GEpRD
	 iuw9JposxR77k1frzC1Wv2pnwa9NSFXkQ49+mzWChI2l0mvcvxTnbhlw5eLFVoY/+0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=MDCi2J2TfJ87O773k1AxB3pJTOlNqsKM/6+8fk+/9fw=;
	b=IWkNyOwAJ1mMGivUt/j/cq8G+fIpTDWQmRNAr463JRiRoXj1vklAW94/YDGpJhrpcYht
	 PHNN8gwh+qldKS1FV4uZXKEU232WgBqlBXvpjgNWe0Zi8c/NoGWaLdHsl3Q+RazMg/Wvv
	 K1x1gtqrtt9cCTPGTAN3LQWUHnBBS+GUj6CP4nIJCCn9zsQE+UVVBMOIbtrytwRiSn3R8
	 FZ7w0qY4gKnwayJ98c1cbtCV2ntL0m963hI+HnUWFs9QDGKHw9oKu8RpFmbjhZBMIK1YV
	 nQnV54LpAyx0onb7NHKXSf9n8HnsdgQrXUmwHSps69lPXeHaegllbR79ezDyy8QC+vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=dcs3jgF2;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA6B6606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 00:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA6B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=dcs3jgF2
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53644ab1f7bso2679641cf.3
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 16:56:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796777767; x=1797382567; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDCi2J2TfJ87O773k1AxB3pJTOlNqsKM/6+8fk+/9fw=;
        b=dcs3jgF20Zz9n+9CPREVp4kRoDA18UIlRHul3wDHyCe6hFU8la32YpFKbJv++IECuY
         GqsGK00PceUYR9D9hE4gf2iZIMHkiuC/ficXP/bPr/CvSKpA0sRMfPGmByI8VjqUvnbY
         fBvVGkcATESusKqr+/VHOIxhSDPqiq09bxLb0+8BXWCGShNGMuMXCxibBkqym/ksYFQq
         PJzjBQ521mclCr2eahiMUepi/IalrIMyMD3CWdLxl4hrUCK7b6dX+LuBgjEytOW2DTDk
         g1nkYRs9gv94bUVxFrk3nY80CvFSHsEvqEmyddGOgJun9X2wIEZmTRy7Nm6uU1KdOSAu
         oSDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777767; x=1797382567;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDCi2J2TfJ87O773k1AxB3pJTOlNqsKM/6+8fk+/9fw=;
        b=mP/deA0b15oJP3mZ82kHVjfvG7IiDFchr7cBgiEO/UITTBL/o+zAwd4uEwmWFHyl9C
         5S21FpyXbb/zo8A7QSAK5ars4gUjEkxE+OER2rCsed3PJ2IsDiAEyOYAsDkDwJ3fqVUW
         5fz7Lxvd/7+938j01XFrDCXWvFWF800gk3Tf2I6ebLaSprPZzkymsJBidEjkbs6InfX2
         k9zsnQ5GLT51yah5W0VM1OyJR7ZcaIX5IPmblpCk1GdhJw72MYaSaV4aUD8CjUKFVqx3
         TccGYMPRFulNjwePOsZgjgSB+qW0jHellzgfSQHrEpZyTUzq0yP6xJ2MEINnfrIhA4hC
         v23g==
X-Forwarded-Encrypted: i=1; AL+hErG1d9x2GrLeXqlBSxeFJn2soE1vvKDGdUZDI4q8kqjUTUthAF6IiRjTQvk2neTz9pB9EgvbYOUO@vger.kernel.org
X-Gm-Message-State: APuU4Z/lsQFFac4DS8a3QWSyYvHokCAstrz5uiUiX830BoGDi9KjB2gz
	U3y+Peb0o/8qN7cATcha5aHUN0KmKm9YH5W7ADoBUBeYbKR+z/MI0+BLUA6jFggllg==
X-Gm-Gg: AZFdTZdHjqV4k1PrGaESxrW/oUWd5IELDKchD3meLlXWwWg6cPhcdRKJ+otKxl859yX
	KZ1hJmr4BiziUjyZgVGfZ5gEiOmiBpaU6ZBHcYvSevobR6zTH5XasnF84wMq+I9mhJLRS7LclmJ
	wqi4rvPiFgaWiaBnP3mQBfefrJCiO92aVMrocG20/otLdrZTVULZ5ZHrag6K13Y3oHKlh7QEYs3
	NtRSp2v98wzyGcTq3jquTlC8ToBbTe9bVpRoejeGEmDns7fqXJ1SappqwFfo7+QyPY/vFEOf6N3
	20U1RPBFLDZSTwAJH6D1BYvCA2A7mOCMYlM0YZuC0Z1M1DvFxyGgDHdUhW6wgSk9GAFUw/Quga8
	spLxEgpFD8zPVV8vdZJ8A5EdU7RF6RpzZhnPQmEx9v7VbUwX5s0QEQeCCwd3IZW4BlRrJNiYv55
	6zfkhtoRxICbLsaqAVfKvONNCgNW+unkl0K9LWvPJhXmF6ptkJpF2ol2JKCtXZrGf3204/Wc1oZ
	qQ9mGl9hDW25/kWUJP6qVJ9DxilyRM7CmuvDVIAusHatzX0Eg55WvMnyKXYc5qAIToxokN0T1qy
	aYB+unDG/xDg7oN5N8bXdVUEXubsaerbG4q4ruD2QnPk38Ld9IK3+j79rpGa61VU7LOd/sC+TBH
	fCSaowRaXC0S+hSX0+tcDT8EkxsMKBQ==
X-Received: by 2002:a05:622a:4085:b0:55d:3347:8138 with SMTP id d75a77b69052e-55e7d9f73f6mr14358651cf.44.1796777766660;
        Tue, 08 Dec 2026 16:56:06 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c5d6b4dsm8579541cf.0.2026.12.08.16.56.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 16:56:06 -0800 (PST)
Date: Tue, 08 Dec 2026 19:56:05 -0500
Message-ID: <a998ac2be39f721b1bb2317e74cae731@paul-moore.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, Stephen Smalley <stephen.smalley.work@gmail.com>, miklos@szeredi.hu, akpm@linux-foundation.org, 18670333770@163.com, guoziyang25@nudt.edu.cn
Subject: Re: [PATCH v2 2/2] selinux: check FILE__MAP when rechecking remapped  backing files
References: <20261204211116.32439-4-stephen.smalley.work@gmail.com>
In-Reply-To: <20261204211116.32439-4-stephen.smalley.work@gmail.com>

On Dec  4, 2026 Stephen Smalley <stephen.smalley.work@gmail.com> wrote:
> 
> remap_file_pages() establishes a new mapping at a caller-chosen page
> offset, so it must pass the FILE__MAP check that mmap() performs.
> Give selinux_backing_file_recheck() a bool map argument:
> remap_file_pages() requires map on the user-visible file with the
> caller's credentials, and on every saved layer and the lowest backing
> file with the respective mounter's credentials. mprotect() keeps its
> existing checks, where map is not required on any layer.
> 
> Link: https://lore.kernel.org/lkml/CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com/#r
> Fixes: 82544d36b172 ("selinux: fix overlayfs mmap() and mprotect() access checks")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> cc: miklos@szeredi.hu
> cc: akpm@linux-foundation.org
> cc: 18670333770@163.com
> cc: guoziyang25@nudt.edu.cn
> ---
> v2 fixes missing parentheses in the second patch of the series that
> somehow didn't get picked up (note to self: always check for
> uncommitted changes before sending!). I did not make any changes for
> the low severity comment from sashiko because FD__USE is only checked
> when the subject and open file SIDs differ, which is not the common
> case, and the order in which the checks occur should not matter. Open
> to further optimization if someone finds it matters, but I don't think
> it will.
> 
>  security/selinux/hooks.c | 33 +++++++++++++++++++++++++++------
>  1 file changed, 27 insertions(+), 6 deletions(-)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
