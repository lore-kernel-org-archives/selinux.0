Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757127;
	b=ikpvRm9quGIWA4xgHiHT1f+Ybg7uy4N5uHIm9kYaYSPnokQI/PW5HUT+Y9RUshqmGM2W
	 9X1Vrk4ml+jNw1h5jQIA/Bsdt4gehfDwfYEbI76Y5Lh6+dkZDdWkPKF73NXlN0NrhUOu6
	 2H6wSQiYqMVc/Mnxg8G/qpSJz/xvYNyiXlEGLf2lyVQNAhk5tk9eX07RAXl/CVnacM0v0
	 L+/o+aejoQ6dFV2UcQBsu3bwRQWA3g5F80FzEOhniH9GvNIABtF6H8D+PW2XJn6HAsyhc
	 7xUS6yG48IaziVSnVBpSs75TMqrlHMzR7FZfj/j6KCUlPBwsonAJgDmEsPZ8cUn1fSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=usBbflRc/v/yFHtme04SaolVXpjQ14lvfHs22eytCgw=;
	b=gKE9EtgeBnaDROHpPPCA7J5ute1by57ZK90adZpEadz4b94XkpRin77+UjsjO+4yQKV0
	 7onBI+oLGUR7v+NigG8Ldd6+DmnbAAvcap9UIewpeQ3BIXi8T3DV8irFFJXWdDB+u73xz
	 hatQldnL0wH4kUVGLMq0BE+EmvPO7JogjjsJuxj+Zcmr6J1JHeDJcnZhXzY9Mo4wVy1Jn
	 x9v3cVL8weX9QMyzEM9Q6AW6jhKBjBmvztZSWg/rHsSPda6EvyucJSG+E/uH2FVZGz3T7
	 7NY9UwcULqlRQPuntcyHlt1BJckxV3ZB4XJ/7Pif90hSjXBYmje8JV5MLx43YiPhJ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBxPQuOr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5145606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5145606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBxPQuOr
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4f4095a7aso2340927b3.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:12:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757126; cv=none;
        d=google.com; s=arc-20260327;
        b=WcqhIsEUu0J4tIGi7Y+SQiPIDAmRT4rmweyE5nErOsJuGc0nYY+5pZmICRsrKHoK/N
         +1Dj8f32sbh60WMLBnWzf1yILVUhNQCCSo2Mpj2iO7T+JUj46qgz3utWwq44+XguLwjR
         Qt23Noav5rG9VVZk1zV/HtM3rmxpFCizHM39agKGM/YWbWydizB+gmKNRFiAD3nFWa1+
         SWGvhCjOL8Wpxrlah6vWIPX8LpQIgbRVHXhl3WqAIt+Dcj8/Y/mulmNjk7mqq2NfO/kh
         u9g6P89+qpKfeM4n/d3w+8Di+1UqIof6tDJwE0xvq5LeKmNkISO9Y2KcK0DKnpmvsSO/
         NuNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=usBbflRc/v/yFHtme04SaolVXpjQ14lvfHs22eytCgw=;
        fh=9yQovwSYMC8YVd/kBGrgxgkuV86jO/zD6kTcZbsSuoQ=;
        b=f3swYKLVDml7y+pvlWM9G02Avkn+byjitvuPlWnZG/7x2PdPzHJKvv4ZkgZkZoTNW8
         rzxMA2svSz/clpYYBdwcwlJsSG1/dGlBTI9z21zAvUWjNKvLnNx7PAoeS1bb6js1JORz
         yCi5nNi9kyVUBUMvJwbcJXctnSmVb4CXYlyiiEzITILZ1VXQVrn4tfA0v3wsipjs+R3l
         K/gR7VcelAsu4Nix8pfGnn2rEm0h4nXA0R6FKk2XZsyJ7fwiycANcIDvTtQ4BRnNGJZs
         1i2ZOJBofJhCovbQSjVB6aavtzoXnH69OXms3znJQt/uS0Y3HNczVIWUbd3o6fnt5hI6
         oGXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757126; x=1797361926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=usBbflRc/v/yFHtme04SaolVXpjQ14lvfHs22eytCgw=;
        b=RBxPQuOrnahLec+aW0WhanosojtFQ5hubQoCpAX6zirnoStB4ouuumNOVKDjHe+pEH
         BFfKAG+d6ZEaYjct9N0WiTChop63dBFmgjVILl++tl3hRX6Bf7NgtWRI1dVYVBURvJ7q
         4aFFLNffoZB9N6ZA9s9LX+RXbPhbe3qu81ZVU+Gix0LdSBmKFr80JN4zgQoJGk2MwPHR
         vbJOY67/ajLNkvBFxoTLpOrNLY4fa+BmEnccth+pRf81dZVI/qE9jTjTj34PiCGIU1g3
         oTv58T22AfISeFwjnpwDqgsUcVZJevn7dd+tAziz3z/fNPr3BvaEkJLqfLSbYuhxX1vy
         j+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757126; x=1797361926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usBbflRc/v/yFHtme04SaolVXpjQ14lvfHs22eytCgw=;
        b=1R83BP6Txt6nCDeNGAJxBCHGqgXeXdQToy7ZvHYhdQe9vD0FfluC4go9IHLtKjzz2+
         cSP9GltFLhxQ3mWybb+ygMRoL3/EY55AP+o8hlUMRHo0igGvt+ijrN6HtjZBq4go8rsE
         1z+WuapUrtrUW8RqJ4Y2AVmFiqU8rtuHtriEPiEQXF7XDVH3j9VDx6DsZex1Im9y22vy
         R360s3MF4dFEeaRkPdBU0z8Kdz4RZFJf+2/8Wi3pNDUAc3niQ6inHbDdiZAtkBIrhTvS
         z85IRQkPjDmSsKmsdQUoSEjQfQskQFM0ujNRUrbbYHxpgdjjHJkunmyReWc+9kWHw+O9
         wx0w==
X-Gm-Message-State: AB4q+uE/wKXTOKprG7WuEd9HfwLSLLpJmb6jUWC+1qv8rbJQS2Gs02Kw
	1ATEU7Lym2ntODMfigQtMd5w4z7iBIfEOPE1IHS4D8ASmAHsAxPRXxlCJm3m0KSyKNaY1ryVH/3
	efEMEklUbiOeGarjeiB1uJfY3DkTm9bBuHWSU
X-Gm-Gg: AZFdTZc+14uaZbGOJ7jVgPJQFWowB45smNIrPyApSmGmmO+KFkXX8Hr+z92pp6iLmTT
	MdlL6uYVZ8tDmEcbmCZnbobxecRvcj/b59lMyQFJtZCQavXTPk11hlSeePFoEmZGv4QHl8TzoJW
	vDoFYqJsMFtyMHfUGWdv1CrqO1JKhZG97L/4PA3fH6rzX2StuokDaQvCG6Y73OoqBZK5IBaujhq
	u8cvB7+7WNegRMkrXCnHdvR0H9cgDJfBTYB0mwBBVJYZ78tUqZoan3x+ywFXvPeP/am2H+K5nBh
	y9NVe4kOJsbtEIPKB+d0AfPYG6hlFXih/GsBQVaRP5kGkO3iUA2nv7dd93X9mDfYZSEb6xceFFo
	kZ4tfCX+EoFY5Xgnh1YQNTeYl9eX0zdkPFG8pymyPXepbpzb9yHPW9VVTF6MOAhwV3AQ1SyA+5x
	dFGKujVxnfvzwR8ob3IXmu7mvKcM9rMVA5Z185HzpXX3kjfPQw0zr9+xxlVLE=
X-Received: by 2002:a05:690e:1447:b0:677:b7a7:ba38 with SMTP id
 956f58d0204a3-6802d941e44mr40271d50.14.1796757125698; Tue, 08 Dec 2026
 11:12:05 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208164252.26358-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208164252.26358-2-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 14:11:54 -0500
X-Gm-Features: Aa3M54qqNGQ5WQy83423Dq5plNC4jxObLZooEK0K0sLkDI5U0M4hSkieT1_MeCM
Message-ID: <CAEjxPJ7JrPatk3ah9=w0L-Bt_zJbS46DJJsYJwe1cLjoE1L3ww@mail.gmail.com>
Subject: Re: [PATCH v2] libsepol: preserve base alias identity in module requirements
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de, vmojzis@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:43=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> A base type alias can share the numeric value of its primary type.
> Using that value in a module requirement loses the identity of the
> alias.
>
> Copy requirements after all rule operands have been mapped. Give a
> required shared-value alias its own value and keep its primary type in
> the existing modular alias representation. The normal reindex then
> makes the alias available for dependency checking.
>
> Populate the module map even for an existing alias with the same
> primary. Leave duplicate declaration checking to the scope copy.
>
> Reference: ANT-2026-LNFBDO9W
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This has been merged.
