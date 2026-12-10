Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914879;
	b=C3cv2zP0Gzj3RmSfHOm7AeW550XBPjei4kauNhSKarO7C0Crk0V8XDqeSvkznfbiyeh/
	 vMlMTjwEeIuHHKE100vV7LBy5sq8VVWHMlVTRd5FVrYraPrCrn+Rs6czgnvNXOr3QnkT3
	 n5c70lH5Ju++NTrcQkxt52qupdqhmUjxgXjsSTtk4ZCltsbTKsaSUzkdhjzicSdGVZoFT
	 NXV8fFKYLG9G0agAm23qO/3EYMxAYITttkDRt7jHavhsVcZvPgrzKIjor5j2XF4sBMUX6
	 fOZklFECI1Xh4VDhtuZ1isCZAlgeQx9ZsyAW29gsIfBR3gNUNUznPAJe6u0Fl+mPXxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qC/YINyWM/el2lqrOtntJcjGhE4FGIXB66TXruK7zs4=;
	b=JG2jjQV04L2viM0gG/RFCbkRjqBk3VjNn7o9eQejJUhNCb16lgoilUF9x33a6Z5mUe/p
	 RfXW/kOzkf+K8ofuzFlXphkxTsU2UVbBfH5VTBRCTjBkV0r6URQPb4Nbyorhiqgp2bqiq
	 h2wU4s1tKCkEQtjxu8D3ATFGoM2Xm4rFemhXvgerfT1VAHQfBrs1EchSKC8rzlxFzotqj
	 RHAx7bpMXYDJ14+MxU+0wLW0gtI6q6oO8O6lCg6nYTjNfLqptHYndyXM4rekOga8eIeH8
	 O3PJnC71R4Ks9IVVwSp8kyzQ+khmsvLKlzrt6VCffM1U/WQmJBDG+DjYBrQFfH+FRcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqnwyzzS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC5F60A260E
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 15:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEC5F60A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqnwyzzS
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db763cec7so2113235d50.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 07:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914878; cv=none;
        d=google.com; s=arc-20260327;
        b=O+OnmzPxZFjSfLSsBwFs0yOBwE1/+k/um/IpKHV5vWIRnpCQ9MQrrsCmHQ77ysQ5zK
         vNJlb01wFWYQ9ZBzuyKbo4Ge0JPikTfRQ8x87yaZfj0KvmqD8zEw5dYDcPmcRNrdxg/x
         8bZoQdCl7NzVJ4U62cHL6bHg2eD0U+ogX/B80jiSa4ZmupSY8remOt+t2GN+0VvoG2WN
         cx9MjT4h0iafrRJwOmS6DLYOZ18dJit9PNj0MAgrG3AWLxSLJ8kMnIU2yW42/UguGvIM
         vIvi4ukBiueBh+7e8ZWegkwVq/6nzSziH9Zcad6d7Ym6/sAhPVgrRre+QH/cLl+2P1Hb
         20Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qC/YINyWM/el2lqrOtntJcjGhE4FGIXB66TXruK7zs4=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=XjUstcklVGDRD7agQJGcNfWWjD78p/DgGc/BwADHVlnhdd33R66E1MA4qR0CRCFd30
         Esa4bKTee7ZVcKC3/OU0nfjOp77s62V845QYsjCLgYYyeivwM1MmSrMt3lJDXYffbfN+
         UpX4jSV6DLxJCrsuvf0nuu7UYJqFFpaGgIsgX/M6e1OQ7UHNz7jeh+nxPlZdQ43Z4Gxc
         H2q39ksx6UypyajSmhyLdu3KL8Xo9OFK2g2PhF0PEazTGD2ngxiR+R0E69xMQbzSIjET
         YUpVlzi5TGndq3pHHyy3fMTSM6mZExStWuExx73kf6ZICy4i2lf5bo3EQbhWhzG7klMk
         1Kzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914878; x=1797519678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qC/YINyWM/el2lqrOtntJcjGhE4FGIXB66TXruK7zs4=;
        b=QqnwyzzS+E6ZPXeXQOCtlc1sX77faplHOLsKZ5KjbMkYq3C3kRIpsbpKbbEQJxRkCZ
         FAV5nfLVVxmgfIdDWlEq7Kkiav9bNDgtngOmP7DvP6+pwhkbyLBBg2pkDQgZ15GjUNy4
         hUlUAHdqsLGggu11ScqQfNn9FoYRQMkCWmvBdq6g5s2PfH2k+IkUDJHRoaOP24hdOxSf
         sWthEWRnw44ctG7Tb5rYkwx9H9wH0nO/AajFvJyIV3iAVCp9VoWBVSDZjsKkUk5lsIKI
         45c4C8Sp9BH6BWijFswu+a6Tvoxm7mOW0odhVxstj66cxGb4ildqCI6nVYu5mrQE/56s
         Xesw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914878; x=1797519678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qC/YINyWM/el2lqrOtntJcjGhE4FGIXB66TXruK7zs4=;
        b=x6jBQZchdTKQuSfexga+D1r3K1veijeeWzTqCdU8KEvI5MBmlhxVYC6yOv4TBrLiRV
         gB2jisdeo1OTIfiLd58m1Wd02zUmTySb8J28sYpA9l8Pv3rLzb40rngc4ztmictDHK0B
         yFZswU4i11+DHSBqaAZRu9hfA9KZdpvSZ0zXebHYKafQkEhxVXCp3KaaOotm5v2TUYbs
         aqsvBT1Wl1jnFZ7h9epMsQevoeEoIbfd8d6zveCYOuSBDesDmGwQupRHAlqhWwt+K/ri
         xFQsCPprxy3w1rP/5IUa0w4sUo9LmwVU6TIV0fv6n0b0Vht1sxjusAW3DZDGKZLnuR0g
         lBRA==
X-Gm-Message-State: APuU4Z+23xGl4/afm9eHL9m9pEqPNg/xAUOJyYWwH2+YlBwr/FPbotEp
	ZVuq+2qjAkBrmqEp1e4j2+gUe/ae4NNVQ27VpPMQgcdAQOY6TELqllVBTt9bOOmcRVC7KwnooWN
	h6OZX3r74xI57rpwEA1Uv6uPW0bcnDQCmh1C7
X-Gm-Gg: AZFdTZejDFSEIAk6yTUpEAgUws9ZLn/OAs29Aa75jhBFi7ttzLgztu0CRYRdP0NHbI6
	oHyzd/TN660GzRxzkp8yF9X3grg3ucBk5DlvVZF8pY0bwe07qwrJ+z+owvtn0VQLZ6Vj8jIpQ7z
	c5PP1Q2mk+2cvlGJQk/rsa+sRnBluEweTW4ZMb4aoqjE0WcgpVjkZO36aE0x58UinmBUF8VYT8/
	7+FdgDyaNg/g3y+rVwTkwl7wx/xmNA5JERG+Qeh0+mYU3rN+smf50Ydb86OKK15kaxCzlmlGGsz
	acUM2htC2zfP1+sKdyvVIJV0YtQn5lW9yUxvznNlCZkfJ1dCg780ia51NZ8nLeLmVExeiQ2cmRK
	Jt8x6XVnOIleQLF9OndQW3tD/PCGF84kmGznSpkRe88x6tnBIXluz9yAuXMK3Xu9lJ35Xf+GBnI
	e/ClT8rJDsLyz/YWM2iwvi4W5i8FcKf4oF8+RlaiGiYk5JwNkNLYayAO5MKg==
X-Received: by 2002:a05:690e:4087:b0:67d:e4c3:d835 with SMTP id
 956f58d0204a3-6802da8d374mr2874438d50.38.1796914877597; Thu, 10 Dec 2026
 07:01:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210143301.23609-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210143301.23609-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 10:01:05 -0500
X-Gm-Features: Aa3M54qffeZiTHtbTckei3DWzXn80eBGyqgevIwApZEpPVtxwljVj45XpMjKBek
Message-ID: <CAEjxPJ6=JUVA3qvVGWSCHZOEbP-TQmOsZ6vcYph+afHTLtoQcA@mail.gmail.com>
Subject: Re: [PATCH] Revert "libselinux: load customizable_types before the
 restorecon walk and fail the relabel instead of resetting the label when the
 list cannot be read"
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:33=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> This reverts commit d7165a88cc812cf88d74c37a0fcb0f4bceca8192. As is,
> this change would prevent restorecon from functioning if an error
> other than ENOENT occurs on the very first try to load
> customizable_types. Will follow up with a subsequent change that
> retries on other errors and does not make this fatal.
>
> Reference: ANT-2026-NYZBT40P
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This is merged.
