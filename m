Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441346;
	b=edX6iSAZ0H8it/XAhif8XbfCIE1bA+XlbzOXagMyXjsAW0DoBWwyvvA0WM7R8uD5TQ/x
	 Mn8jpb7Vmfk2yRWGaR/xVI70EyfatX7+TcdgDbBVDpilXd7a1iMeC58+NQj1Yebdt8ncx
	 JLjM84tCSRzXoGO2K+ose4WxT52e63wxCYY7DL8X3woUqTOkU+kHJ8IVZ1gqDRrrmnDLF
	 uigK06k7geGfkYnN2mHWS6F+5Y7pnKkdZx0JhkcZhW0t8dyXmbT87KiUJEw4o/dbHY1Nd
	 VD8PGRH3cZZJ4VP7qzTAAvMvcoUPVWtsjfs/rtGntsmpOaU+1ghzDrXGrgCtWnUp2xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=1oA3trqmXHTVF3mx3oj4a5L/7wzno2+6bf14Dc+e1HQ=;
	b=oe2B4823oiqoKQ2f6AONiQ3s+nPG8IJkYRCWAcahiQKtjTts5mYIGc/1IbyCBXu87n+6
	 wokUOWtz9AsEE3v6jsDJzoZufdp2SK4h81Mv9wiQ4ewU2en9XWx405bGC/1/MHkBtDp1h
	 Y9dJutDAFWU7s43lLVudyBuXx8GwOxCd5DwLi9PDYczQIOjRgEMoeLErVaHJMDcnuHU0A
	 njQCnMlVaLA8bITICix+Uh/xSjKJ/cQrfhaxEGgcjEfyyf9rXOStPBpMc25NlrmDJhBS6
	 3NRDUVC9esSgrVzZbuYc34HHR4IRHj2iEhSNzGgSNfvQmpwie2bkls2/NrKk6mxZiKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CHyjnSYK;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAAB606A32F
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAAB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=CHyjnSYK
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-9495f083657so180983785a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441345; x=1797046145; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oA3trqmXHTVF3mx3oj4a5L/7wzno2+6bf14Dc+e1HQ=;
        b=CHyjnSYKHpCMrvC3j+EV7vhVruTc8rou9EMFFgHfweYTdf1YcnvHRNVMGpkdqbcHLs
         2qT49q+h60sRwx/17O02gldG4H5yBAn+EVL2ja630i8B+yD64gqtZPxZsik7+g9tjjHx
         6go3xDvrKGp9I+A0GCSc/ph9NG8NigvgkhDFGaG9Qj4kdQA61bgqmYeGfJNG3WXQ/+uK
         UB3+dzSnib5JWfkHs3NpFAAy0DRciYRvdF+4zNknI0debyXB4vw2l6SmhNcOV5nQVQ0m
         DhpWof0lW/3AsM2L/ptqVqPSLdZSb85Xxh9dJYUsUa7q7vOwxYtaNxqfTczWekPdAIFl
         QgIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441345; x=1797046145;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oA3trqmXHTVF3mx3oj4a5L/7wzno2+6bf14Dc+e1HQ=;
        b=K7UN0Ka/dkqnMKOZ/d9mVIJEh5AP4OubU6ud+tNglHM7qB0C6ARB0GjzOQCq3gOZYr
         EBfqxIoN9ikxt8/vz3aRqedHf4Kaexur8nlNMvRpMsziEe3/bYvoGRSSRzBMuvLRv+bP
         g522dUXWAPAD/T+BnN0N/dKUoWAyS+a+xm3VQOY2MjO3lifJuFZJXGY2DApBeV0QL9qD
         z2LdxoVnbKgwMU6IpFDrKFhCz1WW14zAXaVEmQ5BJ+au0qQSsDOq9I8WWgZRJ6Wqdm/6
         ezhLj5OVfRLaUstWxKGUJedG6Wuv82i3b3yUnEJn4k48dPn1Bm7669/pbQk/B8H74wjU
         gZ9Q==
X-Forwarded-Encrypted: i=1; AL+hErFzY2cDSIDHpuI8aMpUs0j4SyNxvmSkasxDjCm4PQ2bfV/C7Q6S6U6C/yuLAyhcxMECfA9ZPdhF@vger.kernel.org
X-Gm-Message-State: APuU4Z/83lbOnGTDSLTi7pyCXPDjHtLMrRszzEa0N6QsXqg2zvHGiGhl
	eZbsfA551t0jQF1Bi8V5AMpBlfMihb4T3KdHtTdkosaM0YNrjleHttHebL7NSupfhPKB1L602aI
	fkzbD/Q==
X-Gm-Gg: AZFdTZd1LrYT/BTCgrtAms5Sc0snuHS5o15hCOeMVOafM/rFSb/GFes5aUFDpti8ner
	b+aFiZvsUVH+NXU2/s04qO36KFiX+8VZbc4GXlavSH6Bj0FibmoGNoCvFE23cjylRsOeFkKEK5p
	T5YBOzUwUz8Evf7/iOTo2GaRYF8NinZvhC6KLUEhHy313JQTOOHpR52rwqFSEjDTzQjB7blKTxU
	LUd3mK6Lfb68eu/WxGRjvRN2PRHxbKvvu3VziTVBaLSObSC7v+WUUX6d89PIAua3Pv1cNns4EKc
	9uRWMOHcZOYOWECw66Fs5Y3sHq97J+EQ/2DdrBWSjlhTRnPZCWz62lpAVjWNZMkSiNpQZTm+dvp
	H+aDRvb7IDyyiCGrBsZ/a+oZ4o2HY2lqdB88P62jaBhiMETWeDetPfQNUryYOvd/XDc3CADVrf1
	VPDQMpAFfjsLje9Ad1sWQpKnHjYwXjHCBQDj6JihEX/tk3vFS91SBfKoAE8pDhkbsYOGo9lrfmC
	WyBV0NQAdv6mWHLI2VGkK6L47dzI/mi5I0iGpBr2iB64d+tQaR9U++PJ2CGKqc+2nfr5kk8I3kZ
	pZIPbJTuCGIB41NNVKw01gSgOpEP+aiHxO8zR0JD6L/hQKk8w8kbbv628OEptSlgfvqnP7yD1+T
	X7vQp/eCfNMIkg75spBXGYah2ANYbA8lSfslJ8cQypsswYI54Ckwl
X-Received: by 2002:a05:620a:454c:b0:93f:3120:6c6d with SMTP id af79cd13be357-94a827e08admr649499485a.35.1796441344917;
        Fri, 04 Dec 2026 19:29:04 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4a379asm392106585a.19.2026.12.04.19.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:01 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:00 -0500
Message-ID: <d30efc159fbc5aa6108a6111c58ed294@paul-moore.com>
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
Subject: Re: [PATCH RFC 21/32] selinux: simplify mls_context_glblub() and  mls_context_equal()
References: <20260928174643.2458710-20-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-20-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Drop a no-op goto and a dead initialization in mls_context_glblub() and
> use mls_level_eq() in mls_context_equal().
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/context.h | 19 ++++++-------------
>  1 file changed, 6 insertions(+), 13 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
