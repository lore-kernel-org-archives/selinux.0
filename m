Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796757064;
	b=HDuqUdnbHgarL8e4hyjPcIG0cNyH5EycPiwbR+E3u18a/tMOMU+GN+6ZJQRXO2llwayd
	 SLIrtwHMeG/Jg/a+OuBi3TnCyYDOvIfH37yuHrf9svZuAzv9Ti1MjNW1nomWxmMRYJy56
	 C/c18eMEpFE7O2S8urTFemQ36g5A/5JCT/7LSHkedGAG5zJa0fshNuPfQVipl+i4fObQp
	 lyI/jQSfkCtP2K5MEz2tA7xKcMo44Rbrv/iRTYDR2NkgvvN8Eeg+81gKFUlAiffU7cS0C
	 pSeuQkXP65OkZT5+lNbAdu+oEu7qaaEWGCHUj8/X7Y8t9rh+aVHG1M4G84HnzhegkUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=d/Nsg9R7n2nolXAWWEmr+PRaV2B5zIQhYelHR3Am4vs=;
	b=cqyY1VUcuI/gr+LOx3fftWx0esU5MG/ZZCfyz28ni/kQGQGb/UvM70rQ1nhfMhfn/z0+
	 Jg/vYftFOtg53lTNbovbrq4g0Iq6R2Zd3YgPDozwuiINE6/t4p+Oj5lEiSRFstb/5yAXn
	 oNHsDzgnO+RNaIEJQh5gc88ftzDs6F0+3DjhCPcteOguDM6HXfdT/9xe4qfIJio3GVdSR
	 4CyIihOc/9hcoK80LPBp0m6UViOMN5ubQFecl6bD1pkaf5la2e1IQ5N0jCVk8MH0h0yMv
	 AosnjsC1377175mzfSKtJNuEK7mEzvnBs/GEUrnZK/ZGMezZ9hby2kmAuDLw0kW3R/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+Cio12g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CCD606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CCD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+Cio12g
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67583c777abso192275d50.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757063; cv=none;
        d=google.com; s=arc-20260327;
        b=XrvOfcwZQnnilVE7CedeR+y/wKFGhWK5ClRhN/jyce7FRW4FoCSYhlaDvWozD+jAJ6
         n7zo9r/UpADJavalBMb3CVcW4Yt7lJpNeXdCK0T0v5aSVIzybtmIZY8+26F5QoNx6N/P
         PiI83SdTRiKtff5+j5JsxtPEcc382vb+mFlWlPLTYKouDrhpNlPldCvcBieqMxtYCt1m
         8JJY6DxdPWO/I0An8zgZbRWu9VKq9pAOjBguL1uhMTtQFBtTZoKcWoqnN51HuRROqP7K
         FsJ2DiLga2RbxhiJ1rGxYhOJWXsv5bwxd3iYyCI68X5DzQQmWe7N2pNPt1jmuzBOUS84
         6G9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/Nsg9R7n2nolXAWWEmr+PRaV2B5zIQhYelHR3Am4vs=;
        fh=9yQovwSYMC8YVd/kBGrgxgkuV86jO/zD6kTcZbsSuoQ=;
        b=AaW89M4OjV2IEdmlH+AzkxnPcV7Ak1MDt0BmL19deVypwSgk5NAZqKp5s7cPv+TZnf
         IH2hOPuprYpuro+5VVnl1gcgmLFpA2sDYqrUPFaZHHUJayth8RmPuC7JECMDTqCNLRPK
         TqCOJ59qFw6KKLqPXvWCQAGFWgRzNl7bKVoZiyLxPfEPpmJ3qvBMp4lPgR7I7e2IYvAR
         w2iORyfpOdb86E6YTFYaqoKxv8WGQjHa43DVpTJQTpNK/CBV5YCOqbcBgugD3Jfm++UI
         Lnhe0tD1VL3vNcPPkiMuMc6hD5+hOzVcDCYDtH1k1wN53qmylprifBT23ue3DDnrYfWM
         GxvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757063; x=1797361863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/Nsg9R7n2nolXAWWEmr+PRaV2B5zIQhYelHR3Am4vs=;
        b=p+Cio12g4A9D9bM5x3GXlaEsoGkoR9760P9nkG5Dw9FLTv/Nvc77EFCC47ENefT3E0
         feba+I53RC11wl9VTzw+Ytduf44ti2vNk+I5v7qZ9YhHZhXs6vLlrSAIi46iJ4yZ0gDC
         wauyreaQ4eFGImL4UUSnAHC9oRSmQWE8fm1vnlXXouXxlZU1yifBQbwmmGxgDAiYrX3o
         AxUY+3IPRt6ZVxZj8mmb5cWWoVMObzPc1jsVCAt+kBC9ACXHHLe2fMA1Ua4ohOdMjPVd
         iP/teo6bTtN8lNVdYDurjcW9HqOAIZiKF30xJoiKBQKZkQYPswz3/g2xslw5ZSkfPr4M
         g1wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757063; x=1797361863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/Nsg9R7n2nolXAWWEmr+PRaV2B5zIQhYelHR3Am4vs=;
        b=e/zqffvpuHzotPwJKvnJf1Wf8gn/V4q/fHpcgWzwOcSmBwZR9mn8HH7x0o1yFleNFb
         ei7vT+UVb7rW2FOLovIb1qgwurtgI3NKheIuE6BdyJmZq8t7tKsJW/aFTJnXyHSiP+k0
         TzKrtrDjsDNhRgkoHcLxGJpD4o9in191TdwoN1r6Q0Zz8b1+UGmHLoBWpSi5Srd6NJLM
         2qCjlGWphtXT6JVcHjSiyxwzTtO2A8TrtM5r9CQ4lCkyxYQ3GlgW3VwRUVI/1tTNtC13
         6B2dACYFaaFeby80Z5tPwf14Sww0rI42DEal66a3DRiy2f18P7mJ53sCyhIbkcddg7IR
         4/6Q==
X-Gm-Message-State: AB4q+uHW/aTW1v0IBdUjm44Hufvres4dNqkUfoOxwWZpx8sRJGcdXoOr
	AGy7NN8ZbpKRcpg+4IVhAQsRgggXsk0RmuAbseMdQ5qkCkQE+8XOfgLnyuBg3e9nUav+oA0+SLD
	N3s7R2cU5Li57HGe+2Y5acaLZBOHTPGJzSET6
X-Gm-Gg: AZFdTZezd/CPRK7g+TgPYPG8rvuH6OfuvQOBmmcFrTORouiQMJ+Pz1dQQKq5Q+E9FAC
	IQ//dL3bFt9avZkkiptJs6tcDZ9/+Kk6KRrTJlDE1mYi8qISivMyFrYqmf72ZQZekv8zpRMcD4d
	TevgZMjTpZxTHY25JfdN/WsAhIlt44XtDDgSKfkK0gKjzwBdtRfdyIHBhXzvCCibJm01GnFOU47
	nUEAPTdno5X2cfnORQk/GIiAAQFdY/DbnOUGxPYdfh1/+8pvPjXHT1X/JPg7JCbsUAWqGLEpP/0
	NUcEMCQHW+XvN4DOtb/uBOYlgJsAx2j1G4lNG2QoYN85/2lPo09oIe3OaC35cENqhcOFmo2x1sB
	xV+NZxO4+ImvDqRL9M1BZIzCa3yeAm4YPHRoNgQhtzoncO0IR+Up1F9GmWu0mugNxWUEZ+MZFat
	8VytYGdDnHA5Z/1trhxwUhNMsHbg04GuZinaSVI4HOe8oq4yiLuxrn2l+TcA==
X-Received: by 2002:a05:690e:bcd:b0:67c:1c81:fe59 with SMTP id
 956f58d0204a3-6802da9b718mr22043d50.12.1796757063434; Tue, 08 Dec 2026
 11:11:03 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 8 Dec 2026 14:10:51 -0500
X-Gm-Features: Aa3M54qnUgLl1VNnjCbazB-9UE_wMtLw_CC08GlIYP3ou2Iy1wJepio1xSq816A
Message-ID: <CAEjxPJ6UvsKkxMe06dqxhtFaxsoWJkrure9-13vPxEOYj+vtwQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/7] libsepol,checkpolicy: do not count a typealias as
 a declaration of its type
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cahu@suse.de, vmojzis@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:39=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Keep the primary type out of the block declaration bitmap when
> processing an alias. Check the declaring block directly for aliases;
> regular types and attributes still use the declared bitmap.
>
> Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling =
types")
> Reference: ANT-2026-TY2RQF93
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.
