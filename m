Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441320;
	b=Q8aAaxVC8KaLtIFP0Rs3ZVoEf+JU7x9YG/MlTg3mrA/0NLnHP47usXrng8NQfljcNp0H
	 z39d6QTIVMd+RSMS3BBZIAeGBgg+6ovOYtNDN3c+THj7nZ11wiTL4u4amPyRH9ybFtohk
	 GbTvL9WG6cJ4QQO5Cx8XQhNvtRoP21b29S1bP4nrTCGJm6oaJlRHkZPvdTL6k3aaGx0lx
	 JON8iFtG0nJ592P4A3f3I+WFJ4XzTM5fFszwsxiPVhzRTNVFsazXM3s4D7q6dLjwa0u0z
	 QufNnkpBoBL5DAlfvdOxetlIJrTiKGUl3eIp8bjQMPo18wgnd3ZIU0XBpWOe6I550hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=k9lcvHC2SjPXW7DuczRp3Un7HXaokgcITaZYM6KyRSw=;
	b=vXWPMng07tKe+1/yiqa+kfvM1TLDLZkWEe0Wk05utT+2gF0scK9o9Lth3idVFNjlUUf9
	 bXVBflS/rkK0Fe3A7VPh2lPi7X9YqwcxUlyGeimVfRC3lXwuj9uSJpVyKNBvfKxIMr/OH
	 ftvc+EN4LT+MY3qaUivvbKvRrcnMJAgHG31zkVu7RSjUA4TXu+DuRvgWggvSJyf9Gv2WA
	 EbYq6ceV//OiHDRii/kjD2BKoUQT6yxtP5+ukYmtHlrjf2V0gIvgGfNfVWseTJgP2JZBT
	 XyVka8g8GR5hcuyOKC31M7I479S32v5InCf0OS37hS353zuQglW25yTDcEJVfEnsybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CkWmJ5DE;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41A3606D02C
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F41A3606D02C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CkWmJ5DE
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91f0274f88cso24206476d6.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441319; x=1797046119; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k9lcvHC2SjPXW7DuczRp3Un7HXaokgcITaZYM6KyRSw=;
        b=CkWmJ5DEKLiAoCDR9/tWa/ZzHOlJRu+91uxmH3N3Qj37sJANCx6F52QzGXj24GhpsC
         13vJaoowSGwRDaCNk1V8uopUjAKMn2XcyOxz3ZyaUjxx/tPyHt9BEU69IP6Ph8BD9Wmu
         TVNHVLd3N8Xpjkw4pnIOtqxUqX78oAm3WVg93XNQt/hyM7VH3vfSfhPUs/oX56F6+hQG
         lLL78AMNio9Uz0dT63CrSqJIxtsiHdLZ8wuTC0vZOTNbeyVPPEbcLECCqO4iMt+1bTP+
         UrC9XBEjyyvjA7uYo0L7US558Hp9ecEVr3sqj6dZtr+Ojed14CgmFGK1hQUXTx7QF56u
         +wMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441319; x=1797046119;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9lcvHC2SjPXW7DuczRp3Un7HXaokgcITaZYM6KyRSw=;
        b=t/4afxBXzPwgX0awYwUVe+ayahDQIZoEHldI3gFGupQRcnFkZXG2cqa2XQlXaI/uCK
         /YmrjJY4kK2RuJUbvghuSsbCgyNf1N9wKldeCGNpES1MNYtR0K+lKkwD2YFGYz9ydDC3
         PmVtgvSICyQ+bqGdz6BHsEwXR3wCiJM6JywyVPRfIq91pdN/ojvhn5fXHU20oEWTcKyn
         9hnYKoONC8MYNxqJS6g9Tanq1qSGDX5YZSXf6OEsIuB6JewdOlWeLENxbm3VjnZZe4fL
         UvwpOwEfNZirYLqYHJ1n5jaVeh37IkUsJfnQyGjzpDbZH7Q7Pm161H0vc4sXJDDGAXTh
         APPA==
X-Forwarded-Encrypted: i=1; AL+hErEwKznz4Hcyh0yjqhwVtCDViDdrjB2fjg9YX3NB3bbt16JhJMlxSUTmt9mV4r+Bcb+So5/dqkxU@vger.kernel.org
X-Gm-Message-State: AB4q+uFfCudkBwrsL5iRLGy6CoOfAqnofUzyF6fols9wvh20B5taG7Cu
	PCz1jBkWt7eg4OShybYDmHb9nyVJIKdueay4YiUzs4dj07Pptz3ImDIxl1aH7twC6g==
X-Gm-Gg: AZFdTZdeZJg5B3M3NlDEJ2noLxHesRULzfhZmYolevHTWG7szqmvJRDgdZCzsAtqNyT
	aq6tTMCjOevyb8em34YNDdHv+4zRMMgx3lsdTkGAAL2tsWSFhFBayqOfi8wBjssgpG2ybowxT4/
	d9Rm9emnEWuATscKqvtjgBHwNKTIfWLvuRDk4DulD4lTthWBCKM7ptgO8Y6T/Wwk57n9LdpmSJL
	tR6CiwFfO+ATX6kZpC4KGT6TvhQqYwvTcxDO6WVim9oDG2t9rIlneGiuNhxXRdL6FcWeP8RPLFY
	2xD6qT1Q9s0BwSgmEML6eCdnkQfRK0xqfTRriNj4OF7b0Xakub6cUpqZcYfEA9zoE6E2QRK69iH
	t1xbp2h0FZYv0FVZemySkJtPB24inqnHKkMmCBbosBgQ9jJCH5OK8QDvKPPepuyrWQ3DZKMIC/5
	vCy9TbuKxxjOjHbpW5FW9GbEfNAMpZIQgl5MoORGYfpbikWI6CeLkNWo0hw8hznTT7CvSU8WEtb
	LcS1LWXszxbYmXoM8xsIFFgW41FVLi9jFGc6hb96pkXx/F+oqc1ZS2fw7gUhTUjtwKRLk5us1Vz
	q8YQrR2QFfHuillv0XwF1gi+/Xckw7kO492yVme5TuP0YTHtzEJ+GC0KAtiB6tyeijGsE58D55g
	IxSavsRtY1pBZGsg90yshV4R4Ll/Aiw==
X-Received: by 2002:a05:6214:8209:10b0:921:e572:ddb9 with SMTP id 6a1803df08f44-921e572ddd9mr47705766d6.40.1796441319017;
        Fri, 04 Dec 2026 19:28:39 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05801f1sm37079396d6.23.2026.12.04.19.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:35 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:35 -0500
Message-ID: <2311f32c99daced190ffe477c8768246@paul-moore.com>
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
X-Mailer: pstg-pwork:20261204_1745/pstg-lib:20261204_2121/pstg-pwork:20261204_1745
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH RFC 9/32] selinux: factor out sel_make_files()
References: <20260928174643.2458710-8-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-8-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> sel_make_avc_files() and sel_make_ss_files() contain the same loop to
> create the files of a tree_descr table.  Move it into a common helper.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 49 ++++++++++++++----------------------
>  1 file changed, 19 insertions(+), 30 deletions(-)

Nice.  Merged into selinux/dev, thanks!

--
paul-moore.com
