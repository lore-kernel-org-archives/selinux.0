Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796325032;
	b=SiACBbLzwUDcnDUFl8IZFYPAMQdHAS2rCS/frlC/TMpkLQtihqqx+d3wEyAuaBZrByS7
	 AAMp/pgtv3nImBiZyQ6roczxCo/sdH+8VWVK6AtjICd5RmpUg8oOPEj3SsxtuA4wcSzQZ
	 xXU0lfauD/g3xTfz30t5HWamiZKL9zMtYBCQ0W0w7jq8SQljxsJvsMtePW9++VLTn7PqS
	 CTXEjbZaHOkLbnuVKNlCNICGc+vWgHac4A2fKkE4bd7VxUj3+gErdxKfl4WXWaP6VWpiY
	 hZCkWq/J9+bgeaF+Pyml+wlVONR8HHZVKRlaO589SMxaWqOP2PXWr7ORXwVlAY9VRaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=SaSeJ5PFaQkTNEB7xohBkKNNWf4LmAnpt3RfwRFmEgM=;
	b=Ek+E3epHFX1AkDyyDrMuwHOqDN83fD47BIkGivBhvt/nRwGvK7kcGC9+m8ByZB3xVMMN
	 kU9yXQVLIQLh8YsmLVR/+3h5zVgr12mQJfJUPj8XWav0slTFkE62ezMCKiUEUqscaytHX
	 ajIHzoGI614XXXnWv8cR6iO14fchwuS/cshTljKOfe2JUq2tCQiQX5RkNqRcH0MJC1sTX
	 9PXvxdn9UpLiAWfn9yvc48ftlQJegXwEXmJDEfrd2NOWA9rr1zd2Z2FQ+B3+0nUUkz8ML
	 ir9Bz0WzMp0h+N79OUKLfqzYa7YAIlpW+jJZSTw95HTG8h00BzKfl4HQnlgi+fir4AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGfYPU2+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC98160A2604
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 19:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC98160A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aGfYPU2+
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67990a45e02so125334d50.3
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 11:10:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796325030; cv=none;
        d=google.com; s=arc-20260327;
        b=RiUioQ49Lzfk9DJXNPyNYBil/+Jtx1StBUwyUvbToh2ceBjjSWPPb8+krstrOTdQpX
         X4CpeYYa2Tkat6sfywKPVihULLLGZxi+Sd2IG6tFxex0cZcwiNBCah05GvyqLnWpfIiU
         7RxkLnDXLhjSefuh79G/v2xtDa9vSdEDMRW/YGCI11Cb3djS5tIZn7jbDqqO4qdtuUJs
         QBxtsefrBs2FEGroCnGFiSXMT3LBzeDrFrJAppUgpd2jQKEZv02behRVnL3fU871dak2
         s9kucEKWLEHOlntiRUauTXZccjpLGKjc35i6cIaPcYHpGfo162XAJWlRKNuKcHJaWj7q
         GaXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SaSeJ5PFaQkTNEB7xohBkKNNWf4LmAnpt3RfwRFmEgM=;
        fh=cUiKe1LXJPHcBIOis+pQGV8QlxfAz3mamk6PCgzA+mY=;
        b=c+rntdi5u7e+DaiOD9fY4Ezn1uDvL6ujvAK747zM/R1uAhY6ZYxSGO8WSYVTnjjrNw
         ggGz5GM8VookE5vGgQRu+AhwE0+F48ecDve5fTPNzqHeE4D5+OVSgL4guhYE81FKYIIs
         PxRk8vk4kIGHuFpd9E2m0KMg6XyJUj6pwK2lEuQjJri7JK94BxeobV6/ZSYRlbm+yCqz
         yJbG7ZEAOD5Nb2Q/GXV/063kK/iUblM9J9Qv4hzuWAShd+eB3j7FIYJkapTZOr3Sq2rt
         8MxBHCbMqs52BVizKq6sHUrB17uHJaYagaoLe22HYvOYY58L6+IgxckJJzr1cW296OzM
         ByZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796325030; x=1796929830; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SaSeJ5PFaQkTNEB7xohBkKNNWf4LmAnpt3RfwRFmEgM=;
        b=aGfYPU2+CRcPQ+wJKVKDTbxifoE/L32IIwPDw5jA8Nj6vNRR+tfL8aEjBSKNng6Law
         t7goyr9zHCRr0ZNnV1/386gMu/caKfh27ksWnB+GwP5b28LvlF54mo/C7fN8HQOwLmoD
         GjC7uqUzHC/qRQJAyQKI9hrukpQCC71BBK277OKF0doNkG7uktEkBB+wieXrB3Jwzy4q
         9z2/YBQ/np+ZD+yuZvmvUKGf04xAcnL7mV0Kf2zEddyOnWupzdmQnQxnUUf6HqJ9fu0n
         55mSoNcmkcF81l+BqPU1g3VtfY4oxyr1Z+JwzgE89MSVDEymGUzlhGVGk4rDcGmNMQkt
         j/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325030; x=1796929830;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SaSeJ5PFaQkTNEB7xohBkKNNWf4LmAnpt3RfwRFmEgM=;
        b=Hz6NN8AEF1bZMo0QMPwAY9R3d74CyHCxAohZ4FXRJQoUu7vYgL2csD7fXa454agV7T
         aPr+4iYKnyr5VgmxhRB/D3E0g4LAhXaiPJ6gsLT1PJzARMhbruwsXkdrNKoaDO0v+Y3p
         c3ihERIDWGKDH+cB5SPjYQl10zw0O7FB+SeoSRBFj/dtomefjUPBGcG3layHQZkjDFTp
         XatZq7sE0WQcqb01WOEgMiYKhN5T6NVVSZiG2JqxXQoZEP89eeXJneGI8tjfYwyBGxjx
         lU+/JSDSjEdypSEdiRcWSfFKCfpYtMKvKsWuOg6jrdCxFcxdpwB8IYbe88JCuV2KKb8G
         eA/g==
X-Gm-Message-State: APuU4Z8DpngmSKMUL2wxntSrdTKKUjh81oC4Z3At9ibAXk9w2yLtHDLD
	XkafuH+jqb5nxuDXusJBuBBXUNP2DWXeoBTsplsYj8GchlnqlVuhz9Cqo26TwQw6zyKqOQ28fnR
	BgAU84Q83reuez5L5XWuZbCnWSesd/hotL4L81/c=
X-Gm-Gg: AZFdTZfsRMLWwYh5oo2Ib2CLnrIWYdY6cyD632ATvxwf06+o2FEPzTz0XUj+gBhZtPh
	+RqhUj32bycJq+2S1ZpYlJ5wC4d3OBMLE9tBUInjuceXIQpeasZw/eVqpIhoL4b/qDPFsPqOh2B
	O/iY7zAJwVkxiRNlmVPC1l2kI+B3Hu+TsYFvcV4hVfCNOA9cxcrgPDexep0cCqWjcitOQTXaBvj
	8NDaZ7csTHnOixuACJeT9q0FK097v3gbJRPGtde9TPbjDeSHRbzvV5/6A32w70ZwUn+loz/tEVM
	0fPPzBubePkhjfepeRLRp3MNK9L+46tHth0mQjB1lgMp0nBg/7YvUoJDZDdJDk3VSBkA+GUmXid
	Z/C9N1J+H/s2253Of0oQ+elq0sXXWJsLAffJNeqXFLVRPqZauBpiqixn0bSIZk4i/YfOxPjb566
	K1RWMQtdmVQKUTUe0CP5O8bc6mV7fNoJhoksTL1e8yGR8LJtiEDSF9Go7cPQ==
X-Received: by 2002:a05:690e:b81:b0:67d:c61c:f435 with SMTP id
 956f58d0204a3-67df441a442mr23708653d50.40.1796325030532; Thu, 03 Dec 2026
 11:10:30 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203172115.9176-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261203172115.9176-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 14:10:19 -0500
X-Gm-Features: Aa3M54rOXQh3Y8MOY9ZQE7cYWAsHDRV5qfQ0yaeCntTQ1MPe_5VcDVXEGk8O0eY
Message-ID: <CAEjxPJ6bUEuU3PDAqpEcvXSB4iy_YqPkzAp3AM-8ffD-GsNv5Q@mail.gmail.com>
Subject: Re: [PATCH] policycoreutils: honor fixfiles_exclude_dirs for fixfiles
 -N and -B
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de, Abhijeet Joshi <abjoshi@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 12:21=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> From: Abhijeet Joshi <abjoshi@redhat.com>
>
> restore() returns through newer() before EXCLUDEDIRS is set, so
> fixfiles -N and fixfiles -B walk and relabel directories listed in
> /etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
> directories in find, and pass them to restorecon with -e.
>
> Quote the timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and
> the unquoted value was split across find and restorecon.
>
> Resolves: https://redhat.atlassian.net/browse/RHEL-279400
>
> Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>

Changes requested on the original pull request, see
https://github.com/SELinuxProject/selinux/pull/550
