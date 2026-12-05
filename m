Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441340;
	b=XQi0WAQtVnD0F26c2i0A42lJ9v80ZeNhzaBnlMVr3CqKp3EeveEkEbE8JZWugK5sPBKA
	 BASd4rm8mieNlkcfTOUN93XHBN0hjbG/Q2LZyR5Z2i0baHTFtDmMHx/pnBFBNS/GG8RF8
	 PQgpqDCCCab3x83C9bvMrVR1/cDy0SE8yxce8zBCadsRB/F161crs92ddW/jC9jTlHX9T
	 mB3dszP7ParymNIarUPu8bxBjvnxJfjkFz2GMnhkWonbsQC2X/4Tf5s1jhT3vJuKVadMR
	 XlJ808rScg2nNpc4M/HsvOiqfIUaDd8APs7e+Oi/d4M9sgm6yB6VGS/fRkNYmPcbucA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=wkoaIk8s+nBKIaQ3yGrIzRB3XzrErHtVc5fC9UuDmYs=;
	b=kh7yeGnGd8PDv/r5Z2LvG82huUfWh2lliEKu+xDLXyIPSnW/LQAwRT3LZq6FjSD2HiLL
	 F/AC+8OWbmibvzFNguFgYU4CwIelsWQmmcK9/6KPQIgwoSn9/7tK8pjG26dnjbth3Wwgv
	 20tJ8QcGv076XCjdKrU7Q3BCpCCZRoLU7QlaWPfJ7h+vMatz1Z4sH9tvwpH4T3HCj3QfM
	 ovWbeR7x746zAe90Idtp2dKiCn8bSv+mAeszKvoD/SyAu+uo1U38JBXlcsgo5Nw5ipIcK
	 5JBZmcJxGCILeidpHSFotIC5hM2JaUC3l9tNgd5WoV44tTC6hZRVlJ8qwZah9OnjAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BhdaN4Vc;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D831E60A260B
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D831E60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BhdaN4Vc
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-930c0f9c1b1so172943785a.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441338; x=1797046138; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkoaIk8s+nBKIaQ3yGrIzRB3XzrErHtVc5fC9UuDmYs=;
        b=BhdaN4VcPT/kPICwrV0AkxBYbgZtGThEph4Kdxa236WsFl75L6efyWZZWKOWoGmlO+
         4g7UaoJJrZtej82VsDwFayIvltbmQK40Cs/O6or0+yT6hkUagJoDjnfbRlYw07gLEjjC
         A575RNUt/q4+jJbmB+iBqniT8F4aB3/vEb7tHD/Sw8EyRp2ZMsGUYxbU/5NroVMblCU4
         grsCFdkYtEcJoQynCfEhSdgAAm3xd03JW1LXOcilMxAJZytJvta60oAjkzcU/qszEYol
         Tp1nlIEzeZwIFRMmjbcjCJk/RqCoNK+oMt+MKKfCNeEC483YE+7QyScuBE27f13XS6Fp
         hDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441338; x=1797046138;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wkoaIk8s+nBKIaQ3yGrIzRB3XzrErHtVc5fC9UuDmYs=;
        b=QGZrNguEqmCxhmUKHvmoY2isl9PHa1S/iX1tmXXyVn0dwIuOrfb14RYNqno6WbTIlE
         G7sKqw9H/jBV8+JKy5iENURIom3XuhxuRDTw3XFdauifWo4rx5NnCYuHevFMRRvEsRiL
         JVlChdOUKNBSAEjO/g4+ch9PYkgTdd4QWtNE24jdFyFSP1oBbJmAvywKrDh/84yv473w
         KO91skHkfEkuhRGkqbyOrjmsuUhCSltzM7IXEHWbozbf8sExHVaeKbXnuzXX6LTad79O
         tzyK017zqvJUXoSo6r2jZOYd+4zMrBjuk1ID5AOgJOaruNEyKsMv0Q9ESpJdxu2W2Oak
         OdUg==
X-Forwarded-Encrypted: i=1; AL+hErFkswVqjatx+0Z/4Mpw5Hm7mIjFG97mRyEQpPkq8JAQ98rzwwdAFFxJW8kjedIi4UDpIZNAyLKC@vger.kernel.org
X-Gm-Message-State: APuU4Z/gVCRrfoSOulVANOhkK9fA1HQJ72S5sU7I9XKAC+nTol8JR3Cu
	CcPp5k6g/PQr492d4cLgujC46wDYEoSgKVXgL9p5G6xA3tsLeioKvB9pDg3KzXEuyw==
X-Gm-Gg: AZFdTZcHzP1hNuRGtNPv5P5lv9ebPERKzSzN4j+bwuv/FRecdgBStunk4q4UrwPkgu9
	fsCz6kRai8Cv873ANlnVlrNq0yePpg0GuzjIx1jL/L323a1P9cNLl7fH913IjZFNYMi/NLGpyYJ
	KfZ+5uTbTMVQK9/DqvPLIsRryFKU4xIi5IXRxppiUzNV8ivq2Hs8KlmKMBbF0Je8BUbKHiDKoh5
	Ot7UAF6WfYV6lE98HdIu2WK4rnjrUk2KyXdjCoGmUhLdOM+lt6a1leTHOt1iQFUVAVCyPYmqzBS
	sYOzUMJd/kbelHEp43Xbf6loO7y59T07Vc/xuk6lAVd6ndbYsy+mbhiZUyFeqlrnlhNiAJOR1kK
	bpSSGH0LgqRwbsziIxoZ8EDFTJ5Qa1vjbBRAPYsEO0XQ2625S/JpKSdgPauMrYTBb8iNXYE8xjX
	eSwW0XgeycTr4Ne64b9Q4mGcdv/ppeeRcx7WkG7idBWspDN8IAQ7WbsS3Em/gmjvpO3cyGxlCp8
	GbL2t5z5zcL07x/ZwKInM8BjOCU4d4qba68bbKg+1XjS5bB8yGslvaP7g3T7VzxGc6eVu8lsSY2
	hkk6kXE6c0YqcLAlGtuq+LGqDh7r9eQVba7hzkQ2FwfBru2H8Z0KU5pD9Xa2OL5QC0Rg95Lrm6T
	GjJli/lZ/PSSAI0KcdUQ1yS4bwOeZ+g==
X-Received: by 2002:a05:620a:489a:b0:93e:592d:f5a2 with SMTP id af79cd13be357-94a8267e32fmr642802485a.11.1796441338675;
        Fri, 04 Dec 2026 19:28:58 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm390700985a.15.2026.12.04.19.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:57 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:57 -0500
Message-ID: <04e80957169e42579bc6197f0d208a02@paul-moore.com>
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
Subject: Re: [PATCH RFC 19/32] selinux: drop no-op gotos in ocontext SID  lookups
References: <20260928174643.2458710-18-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-18-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Remove error checks that jump to the label directly following them.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/services.c | 15 ---------------
>  1 file changed, 15 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
