Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441364;
	b=2iFeU5auhdOCocqYf3oc5NZhJJiGHvkr25xDqVDZwkt0FgXVPT11AcykUkAYncrKyZA2
	 lk3oe6ew3K6Ly3GC2kn/22OFm/+DDSYihyN3VVXtriQYNxrMPDU4oYItVfIqQDiHlkO39
	 nUvP57PX4RQEe8RsWkpm+sZ1sFPmVGSJprIjUd5ABUSbFrnFTGgBaK5KNKfDEaqi8+vLi
	 qLSkNiz/5N6Xx2gm5UHfVKWNBuz4SHyvytAuyWDFeHqimLFj0dpPXk0sDWnfWyRM30l1H
	 Vpx5ogVlrw3I22Se3v/TwoWxUA52AvMdJ+ejMbesNbG7MitvdZ1udDD0Rt7BjbyTveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=A+mPgmrGf/5Xq3XzKeCdn0DklFW6rC4X6+sX+CtsP6s=;
	b=EQek052l+w4RP98wUXfsdQezX+n07tX4nE3bDD2hijUaBCLfgBz9eMx/hjpuzRbEIhlP
	 UUrDNg6vhAPO0Rbgzwr0lwAEqc8dHV5wrUfzLhEPhInGJnw2FJt8U41xTfFpCOPSeP9hy
	 AmAo9ag/Wm8xaLvWwK48PRiDW7GcniO+0uLM6G3H7nez/RsQEbyOFOAVxWwajUQF1fhLq
	 Uife32k/7e2TS1wMVz4VbIq1Vyoost9X/w6vCCHyPfUa0SAnob3hDIO4RZ4WNWwQkZXtr
	 3mklkuCo66M4Zy8pyx2Vb9i6o8NKO50fBxxheBhbsyW9wCxQr0U/BxEHE3SKFo7NW5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bfPdM83F;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7B8606A684
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7B8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=bfPdM83F
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5363316fa0cso17991331cf.3
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441363; x=1797046163; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+mPgmrGf/5Xq3XzKeCdn0DklFW6rC4X6+sX+CtsP6s=;
        b=bfPdM83F1W4hYyeerRE1nHU0IPLTxSV8ojYh/DGmI3aqk7TjwvXcPHHnUH65bZYNkn
         GnUU+Zv8nqQAxyb6i6V4fclfHTXcOjo6CFWsisnrqFjWDQLtcfXaHbeStsXgMcLwi0+B
         rgleRFO8X1WKJmSKsAxUT/aN1CGRvuz6bDxaak+u1ikrTkIu0K+JqLN9GU22NwZWRHAS
         TzPSeJUFDCbdq77lFdat8oYeqlgjQJzt3BFdQUMpYymXXQp2vQUmV+/2XnV5NgCGv0UF
         rGDTC22wGjnUm1qqcr05QtcIVPU03MVlP8M8LMl1BF8N/zly/cvOFOPqwR4OUwxR4nJC
         Ch4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441363; x=1797046163;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A+mPgmrGf/5Xq3XzKeCdn0DklFW6rC4X6+sX+CtsP6s=;
        b=E0wpYSCyxhnUqOh/BB6fKR6vMQ6UQQrOx0FZU5Tgnm4JKlqEyJbZ1t2MscI5dpuc/i
         OxB+bZwEt40Ht2Ch6wGwvmp/hfBwGJE5XEKjd9Mk/2TKC4Dg9CYX99Wtr7Bhtdqqs94A
         8E/tHcBnOyaetjRQwRBboc05AdAJYPKl7BeKxnggI5+4BU2DoTZ6vWsaIKutiK7JR1pb
         s+mkJRE1MFCohJHJoDP/nLUOgNJJBSWSdksGCNwLKA74X5E6d0nCJdUZZCb0KBgMR+Gi
         EMFRDdlEKIIzRmGdGCmkmVr4BY1d57jIcDde+qB0gpkIJWDsz7ASfkr+fZ5geg8f+Cb4
         lqRg==
X-Forwarded-Encrypted: i=1; AL+hErGhAcYJWXq8+Ow9p3KoXcbpOlUnEz6I083Af0ClJygDfHjvvHP5h/6zpD0PSapAuZviY8pn5gC7@vger.kernel.org
X-Gm-Message-State: APuU4Z8Oh2wNgCxAnUvU2GSQDzj0FtKoCZcZeunkCmRotcB8OOR1QXP1
	Ogx4qq24ymzBwvbj+sebsfr+s7g8cWuLm+tUBrHYMR8/MrBTXqYCn2KUczgNVqOeDg==
X-Gm-Gg: AZFdTZfMXYwvbTdderxOBAbjCqXzeBQbQxrasf7fe8MwZhFL+bhgbZ098oSeUfSKkm3
	ZppYIeJdav1eMPV06YfZ2GgQmsoeC9Dejc7/L6tPITJKzHI7VkCUiln2vKnZlUnLH7DR+8QefEv
	Oe9IjMlDRJBlFw1TSWYaiIPhenDPOmpqBjNULUGAwr7oZYWjdEBUKFP8PB56waZsGxrNDnkyGGX
	fZQ/u8K1EdQUwGKIVoC4B2x+kscpLWbf6xA3HO6dCMKRo/ygNYxJYto5IGSreQOdT3SjnMd3xSd
	3NUY1XAXgz8OPQTW476mGXOh/n0LZmWm5AmLHNenjF8sBmAm77iYhVyaI+Y1O2P1eeGHfK0c2bI
	S20TpuYGd00NHbKC60BqIA2jhUgZO3h7M14QAiQ3fe0JMqHg/o67eXfzcX2GYM4zshLObsnUsn7
	Z0y1ZoYj+i1aDFBqSl7PtvYqFocAYPbK4ZiQ71YLbfAA4mji/Sj7ouGlkt32UhBZcSZiszlCcz9
	SRpVDSr7NkS1H/k9F4xtQ+eSzg29MD8jx3wjWBjfNElqeciK0D8AXs6/K+fKgPZhiXdeu1E68tP
	6O97OsbOkFs6pAYzZyF9bwYy7D5d+V0k/jxhZ6DGKgQMimAr8bgbjB9Eei/Ii1wVRgAtpt5Jz/r
	7er1AJLQQNuzDiKrSV7uoJ4SPdmE7jQ==
X-Received: by 2002:a05:622a:4d96:b0:536:5938:bf98 with SMTP id d75a77b69052e-55e3895e83dmr66867321cf.20.1796441363594;
        Fri, 04 Dec 2026 19:29:23 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm37583426d6.13.2026.12.04.19.29.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:23 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:22 -0500
Message-ID: <6bd85166a2adfabd6bcf18cd5ac83f01@paul-moore.com>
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
Subject: Re: [PATCH RFC 31/32] selinux: add policydb_class_datum() helper
References: <20260928174643.2458710-30-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-30-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Five sites open-code the range check of a class value followed by the
> lookup in class_val_to_struct[]. Add a helper returning the class datum
> or NULL for an out of range value, and use it in
> context_struct_compute_av(), security_compute_validatetrans(),
> security_compute_sid(), mls_compute_sid() and string_to_av_perm().
> 
> Each caller keeps its own handling of an invalid class. In
> security_compute_sid() the unconditional assignment makes the reset of
> cladatum on retry redundant.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/mls.c      |  8 +++-----
>  security/selinux/ss/policydb.c |  4 ++--
>  security/selinux/ss/policydb.h |  9 +++++++++
>  security/selinux/ss/services.c | 13 +++++--------
>  4 files changed, 19 insertions(+), 15 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
