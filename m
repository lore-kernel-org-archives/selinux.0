Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441348;
	b=Vj0bWHZ2nCFcszzYq/lC8oAB/FIBycdQiB/TNjZBgeAgKRY5czhZ1eS2g/WdvswjYBn9
	 9GJ6sPsYvr+oaT5Dx7cA25S/g8u3PaOIVKoV7W0i6V5dFyAqrwzbPZF/c5Avoz5Z3nBIe
	 Z4Cp2SAqixLk2Ny3oLBqa8jV7AwgJMelgFGuHF3ZLkAunjW8Rxc5C5zMfm2JsxTqQ1Bvu
	 +IyOXo9J0nbgkCCZU6n20uMYO7uFCipqx1FbANaX1GwxAFw3Ksx2J/Poi8U+Tb30CwkRK
	 mwf/TvXNNbbUPR5/YeCvzcnQD7g51GVhjUKxPf4Ki30XRKhV1D6Qk1A3fr+mcIVCTuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=/sjpL1ZuNdL/OYk7s18Nsy9NMy1iuFb4Gc4+sscSSBA=;
	b=uiqlyVulsE145iYVrkDJ+0Qp02ZUcHZbjAcY+yyf82vy0acqU7KIhhNlsygH7y+rNHC6
	 ME39k92ReNhO/jdT9zD45MjVGq1rXWx/Kgo/k3SB1m7vP0HIpd2ZHbPzN2TqDbJC/R0ti
	 yDNhTRsEaRCONI92ftZUs2JuptdeMMnaKYMHP2OGYGwIhslPc5iLazYDTWgyYXWjOSDy4
	 oRvUuT+vVvc05FNbKlKlB3ziWkCGlp24h1kFj2qUGkXKg5cGnW/Z1WBJvZWgBXAYZnxJJ
	 Q0ntqLcDSGLNOcSxgA6eq8oB1NLV3pnMuBeFpjCqTK4PB39psHnyczObLB+dhOZtQpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=aiuiOu5Q;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060CB606A322
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060CB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=aiuiOu5Q
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-945e6d9ceeaso155374485a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441347; x=1797046147; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/sjpL1ZuNdL/OYk7s18Nsy9NMy1iuFb4Gc4+sscSSBA=;
        b=aiuiOu5QHqy2ZWDjNI4RO4AoZQHVKcfmIT3JnRKVO8CpPxXaXv0QjncmFEl/xuXsUa
         slTooqWdRO6ckOFtN087HeqRdAELGfpdXtrOJ5oVPyT6VA/eG5VTnG0tvJS1S4oELGml
         Yg9GKFsiS2R2Q3ee64MEE36wX6HLuFLai5gfVoLnpbTIesKPZ13mygqrah4+pz87/gcX
         4LeOPfEKlEgXxyrLqHkdf5/J7ncnt3/4PjXMvVwKOP76o3EHmVSwGrDapAOgD5NJh1EV
         OLsPNtola/wks+pIEzyjTC7sC2Kr/WdiLhG5dE85zSMBzMmpwdWeZLqIu80RmPzGapUY
         qtRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441347; x=1797046147;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sjpL1ZuNdL/OYk7s18Nsy9NMy1iuFb4Gc4+sscSSBA=;
        b=jnG5LidNu9AxdNTY4ga6ozdROHJXIHLaLZ/sql1hg8R8mW0Ypwu5r852cK+0ACo9qi
         +Jrlm59OPVc75b9ZhYWU5F9z5Q2HQiqaqdSiuuX/L9PVaGd7eCKxO4HEy4wvYZtCWzK0
         3Gyg8TlFzOQX/ImIpCjZV/htkOVkzwzY/5DtzdXHYoiWwehHnyq539Himr3er9vh6z5E
         S8XXlFC7GPRXTIYSYb6b+4NxP3/dXm6+9KCw+DbWvzfgx3nKskxFA27ae5V1Hl4XkOzt
         9L10u9UQGf9ljmJdjkSHFRYl+bXfXwzvv948C3XyyXDC5GWe0KtMJNEGNmDQtfAy3PBx
         lbwA==
X-Forwarded-Encrypted: i=1; AL+hErHgmZTPIjwlGTeevXV+d7gQxMVK3xGNe2waPoxVw7vTk250OwYwsZ935+tpjCJS707kOPdhnMY5@vger.kernel.org
X-Gm-Message-State: APuU4Z+21KQdm0cNq+/NMsk2M4pca2sOWc4NKfIA1m4s2at+xGS0nC2I
	SHqLqY1+mzPYbZIU5ZgaI4BMZx6txAMB6tKGkoar/wvqgbwidM1dxHMiLEL7n2bLXw==
X-Gm-Gg: AZFdTZcdBHrQEJjD82nduTW2MIrpFOqqJ7AoL3w2wBwRRI1Qnta8si0T5Hf/newDWWr
	enNNcJ1sUeQDlml8Nu3xj3lylMx0tRj2Aqn1rvp/ZfQSPcuew+HgULPQlGDIDzArY2Bb6wR+468
	uBeCTeJJqXUHnzikTNdAiCnzEWNKP2S1rP0LN4YRhq+p2MpAOd2zv6GUpKaGujWiiSLv+RaxwUn
	fFeE4dj7NcWJFAxqKgYIR/FT579nF6us/r+SrrLUPhlEu+DvKROqKvHGfP2WJZY4btknVcjjwgj
	SK0hGGyTQZgI0SiMBCyJV4yn6ePx5Ttre4JXKnvQm11NSIt4LnM6MHiCqacNO7Piz7+7y9jxgJB
	kYvOmIFLpV74b+bzO3Gwny/7zPs7Jtjz4qhWIWZxCWxX88MaqoXg7uZtXP9j3r8dzj7ZgLvNL3p
	J/5k0U3VWQVvr9SGjnNpxcaHtWD2otVH9/B92sV/DFDpBIW9NDVYAHGU9iWJ8fyhAhZVq611mII
	iF1c5eUAKev+oq1dZMOoig/hk3CwfpB34Rw/4xohyjve1qJQyqL3JaMivuCvE4Vjwy+snPhEaq3
	7vrItkJS4mkz+KFRxAOr9R071cLsGhIqZ3nbAOOJNErnFuqi//XdkcX2TihK/Jz2hSzJqW49LkN
	nkCcj2xNbCF7lUb92pHdxmBviEjzX8g==
X-Received: by 2002:a05:620a:480e:b0:949:7de2:fe29 with SMTP id af79cd13be357-94a82de66dcmr668172885a.62.1796441347105;
        Fri, 04 Dec 2026 19:29:07 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c613esm381214685a.24.2026.12.04.19.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:05 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:05 -0500
Message-ID: <0c3086b84ca2049b80cd3e277b663f12@paul-moore.com>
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
Subject: Re: [PATCH RFC 22/32] selinux: factor out constraint_list_destroy()
References: <20260928174643.2458710-21-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-21-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> cls_destroy() tears down the constraints and validatetrans lists with
> the same code.  Move it into a helper.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/policydb.c | 47 +++++++++++++++-------------------
>  1 file changed, 20 insertions(+), 27 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
