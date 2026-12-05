Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441334;
	b=n70Z0q9H3Um9BTXBogYCHMfOa35VSMlc26u4WA1f6B0SWSOsAoZgELB3g6JyPNCjvw5g
	 lmV8ObmN+G2SQYj5g0Dai7ERB7Mph26oYGHHM0M5hvuqjoKQMcmsrLg2lx0eHnejeRPMS
	 eMUWWK495wdGFR+CR7mJfZ/m7xZrwimCrd158TDgtJA07TspDyXe1k/tg9UR9vGtPsTkQ
	 wX/8ExSf1pJshfeSjLtJ62i9L8h8aHTa0UZZnnF41nlyp2J/Ibp3NjHPj13RZyK4C3FbW
	 YjL/N7hwLwoXH+/FnuMVK8hUGYU421YJqmK0fmISns57FIullQ9T7cpaTsXTGUsORrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=pVSJroeV3aEzWr9gv1nwkZuMnXXCcyW5nhHdkiWwkVA=;
	b=d+qswiaaW80NGw3r6vatMC9/GCgDGwl3fo6QfGF1tQVj8vV4V4tyrgAmuDEuNFUEwrPq
	 oRwpnxDsdn63//wm2HB3v5BfTQLjfjPuwvLepCWqeGyEe+MGY8XeqHtS+Mo95v4GvBtY1
	 I7+Vhol7ZsXA7y0BIx49dblCJDUGmhMOUQKr0aZPtBGGiWztEKdQsqN96JPHtzvxthNWw
	 avllaAwfaKnlGo5Z5dsekyjVaXmSua6qr21DkEpHZbCh2JwfLIlj5NcSQlwORY0JCie1K
	 5TyMUfieKAYygKf5XYiaAHUXgscxU6viKp2d1ew18cwA9soiv4fgnIZkOGoxf3+fZwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=P1AGecDJ;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81EE606A698
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81EE606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=P1AGecDJ
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55bd96affd2so34157141cf.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441333; x=1797046133; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVSJroeV3aEzWr9gv1nwkZuMnXXCcyW5nhHdkiWwkVA=;
        b=P1AGecDJr5kITx8bIG/kk5aDo2MugKJUpfUwfEroB/wQwqYT/IPbgcEDPfOJBB36v8
         qsnxJHcHBikBosSl1aDtnw2wih18RKg+T6RLqtBajQh4q/6BMMSKB8hI8W1YSAyis4Wr
         Okr70wrsR6cexvob662slWUcUsxQpTRBf8UwwzbaIpYF4w+Q0AfwFweIuv3a3zxBN6bo
         GeJ9LyBTDp6U833B7610SPrtn2/+FRDML3Pl523xzEcDAzUxyTP6WYh6FqNGPS0qMV3I
         Htq7ThOg3a2hfC8ypFPz8D4y/JA+mM7fEOfMo3RI+u92S4C6l4yDOA/cYEN9YMnsv0z2
         MgzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441333; x=1797046133;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pVSJroeV3aEzWr9gv1nwkZuMnXXCcyW5nhHdkiWwkVA=;
        b=WKKdrj6vCYalOXYAXMnHnfnSc261rEEr9dWRvAg7ZxfpLrLB05voGLr0Id2ce2sqzn
         RgSqIf940zafmD77dHaxH0pDDYgG+IMAlC/QYqBUWTyaFGPJT2OeYnUchhnI67NgMPPy
         Y6+uPHjlyTephU5GK1cVsvUa+g+cQWnqVhsKpenbIYw/slxDrTyv6z75VgLmFuCcAEnE
         y78CsOTjKrCzWglstpmdFVlHLlmFaR7+gSvT0oKMDta7mYe8z5kJfa/hYzeXV7xNI9C7
         /E5IB4Zv1lx7H4jzSD0thR2YbrMQhtCXXyXgys7NzABjL4bfmcjbS/e/oOlknavLr+t6
         i0BA==
X-Forwarded-Encrypted: i=1; AL+hErFpfKOnPWG75fq1eeVBQZI5i6TWDF6CaWxI9FYYmPBvV0JNw3dehQyVw2ZArbepsUJoNWoyZPkf@vger.kernel.org
X-Gm-Message-State: APuU4Z8xSbqN/ZUp5Bk1cEmZ5LueckQmzigLRMaMUW6RwiEx7l0dhTQY
	ANwmZ8uHF+39lgNOm25PJH1AiHsiZMlerbNVX2RInaw6bLwxHSi7IZZkXiwNHniEYg==
X-Gm-Gg: AZFdTZeMEVAR8/ORnfNFm53Mt5rpNIMjHQMcjcVjzjmV3H8wXDYOXRsWDcmcziDNz13
	AlPrVWJjTntRSNVRzdcaLEqlZSE9huLmkDLf9nlsVfnQdZihd0R/jZkB+GqDEd0GlSwKRnMCmKr
	Ddfn5H5AlzfS4HKUb28591nfclhultXlTo/JNOoGxlejjnaWPV9kVr9bg+yOOhcrewIsDzcLqDl
	tEDYQ0v1tmTsWomfiGahUudomO0NTmBgpQI3fvTF/q6StQu1NvujOkYhu/GvkBmGnN9Lhs32jv+
	3Lc/17+/xabudJST5FV6VViQvHe/zajGFynaapSLN+c4Hwn+Ed+xKiyWwvGscvaJzmyM7Na3uSE
	WN6rdgOGkeJWj7EVmHH4sLwoVHCpfVrAwMWgPSYEsgSx6zsBS/V4g6qGfgSAibw6WuDibe8Mv9A
	aWIy58F+dHK1wIO70AHgBHBIX/S3m2Ng48Fs1KczOxL2gIG4c/lHHzjgvCpkEGmDrzUv8Cd9GNk
	9wKJ/In0bVRFhJFhBTxd2b2RcdPUp4qP9bqANKkvmodgNzGmm0PGzEfo4OZG/Bpt2OD+ex8yHf5
	TTU8+42LQbwUDlLIOp9ngOYy62jtn61qj5+jL1zyRsHwxQF2NmaKVZ2iwXmYadzNLKmrA1rIUlD
	bJbjAFS2RmVCZp/0bFaOJA+Gjr3ImFw==
X-Received: by 2002:a05:622a:2592:b0:55a:eed5:7ba1 with SMTP id d75a77b69052e-55e3897619dmr59222801cf.17.1796441332950;
        Fri, 04 Dec 2026 19:28:52 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366710d8sm35522781cf.21.2026.12.04.19.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:28:51 -0800 (PST)
Date: Fri, 04 Dec 2026 22:28:51 -0500
Message-ID: <88d4efeb711b54e621c93d0a52992d6f@paul-moore.com>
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
Subject: Re: [PATCH RFC 15/32] selinux: make mls_level_isvalid() static
References: <20260928174643.2458710-14-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-14-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> It is only used within mls.c.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> ---
>  security/selinux/ss/mls.c | 3 ++-
>  security/selinux/ss/mls.h | 1 -
>  2 files changed, 2 insertions(+), 2 deletions(-)

Dropped for reasons that Stephen already mentioned.

--
paul-moore.com
