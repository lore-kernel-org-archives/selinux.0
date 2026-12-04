Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405374;
	b=e+5SuHgB9kbqiRbSMnosD/XEY65TUAgvt6S29pmuIYyMIm7+fwT2Jq8QzeNIDGcUB7lz
	 OjZZfLA8FvT9RWt+FyHx+Uoyry3AjujW7d9q6X2MpBljNQrcTH7AOPm4+cf1Dw1woIJr8
	 HWEDngkj6MV2ptOXo4kYsqnZJrOK5Gc7/Yx84FnxcZEWFTRlpVMEGBGiujLmCeZ5Cl0nB
	 sXdIFevPwcLjA8LAg2fbMkFF9u0IuXmeomxtyB9xVd0sT8XC+OWjciE4EoIFR4G1Hd8WV
	 QwS6WRT+f1YsfbHuM11alyRwhsSJ7jWVVVaggu1Stbk7oFBnaTBqNv2ibfe4YLYVWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:From:To:
	 Cc:Subject:References:In-Reply-To;
	bh=9/eS7jBb4kbRBpuPmlznnGEqE7Y4iku5SDq6ULkfFyM=;
	b=uAogyexFH4Dc1FaKjDTfItdWi4qIRFScUsfN7W1sjIgF6Avne0f8EMFXAfM6ebg0SH5P
	 t7X1WhLEaXex7pyWAkuXYlPseQpuVAhIp57+ciHOvxfwwncUuhViS9Z93qMGtav9yYvc2
	 qBJ/6pASxT1edOTV7bpzME2Sgre85239AMqwKl3bWty4YoccMltW1/VVmYDrcK9MgGia/
	 ZkBv5S1Mow4TrBZyr1ngnRowwqZM6LADirlMytDOy9Leyoa1eoFzMPP53WdMoKgqUER64
	 lLD03dHdV2WKD40qAXu/Y9yn30Rp9s/uI3AaEV4vGNpDJ7Hr9phyymVvzO1GKAh348Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HL2VdL6K;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0D9606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 17:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0D9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HL2VdL6K
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a7c04671bso122728885a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796405373; x=1797010173; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/eS7jBb4kbRBpuPmlznnGEqE7Y4iku5SDq6ULkfFyM=;
        b=HL2VdL6KB9F6pvIUhdmym9IRQhdaWb/SdHs1TKQ0eBlwQgJmOkyrYRWjuCd+YVvmtu
         48M4IZSpAgy67+gFXH9gOQ0aEcLDLsU6gi1VSNtDc2RukdHsQYIMCuKb6odYYisOApXM
         dEvX+6xdzj9YKYoytX67ZAyBl9jEaI9+oXPy4FnNpyUXO/ckJZpsrRCBzPNc5HSpkDCO
         bQRHccIUxu2k9iFXx49MKOEvZtC8lLebtEs6qa+1JNzuxaXCyWm+rHmL+1RG+czdQaYt
         N0E28rfIEAxKy6LH/CjI3kcCyoGIkjf4F2ZPkLsB0hbTyKg13pi66sI4TE5R5kaNzzd1
         tBwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405373; x=1797010173;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/eS7jBb4kbRBpuPmlznnGEqE7Y4iku5SDq6ULkfFyM=;
        b=HNaa9J6spQPfF1Y8w5UclSOsEVN9e82e6+iO3oQzWGoIH483/w43EwQKeQxbg6fDJ9
         7+1YwffS64t+8wyH7HvFiUnDeqgFP/IEYFekVVWhnF9/TH36EijbIPThNhq0rumEGgtl
         9QlxjSdRtqZlXZWsbhQ3JCUmNE44FnwR32fyCfLqYMiauOHtC7m/zE5dPeEDf2t/dEhD
         668eB+y+6ppMy8q4Y3ASanaGXfaHsEePZY5LbfJ5N8xCTIiDhzqoGSMNLLsiGcjkOMga
         66qJF1hJDzzViO++MocwbqtcoE7OYxLNMHrL9O/WyuuVmAbkJI4Faa7cRCAT1VnaVDFf
         espg==
X-Gm-Message-State: APuU4Z+AC8G8GVjXu6z41A0e5GjDkeBX3Emu5Fs5dvugs2lpmh9OUC4h
	OxHF+6b8KzqeXtCa5XFYfYU//F+BpHH9TzTWisLZ0DcKCi6FENFyF6dmZYycQwl7BA==
X-Gm-Gg: AZFdTZd2tPzhuACkqbnVyGZANo4s82JyzzRgItKSQs1PQMG8PNAOBjv7UUZgp9/3bhq
	gB3djqRJGeteaM//IJTDIMsnBHHwH/iTXGFbutwmqdchj6GucVMQ/9M6HiAnK61u13IierOrmkI
	cVIcmQIdrt1FYjPsmONybBPyYQFEKGp95kjb3850nv4QCPMhj69IrOeJmL7WB+k2sVSEIqtwOI4
	N1tvBGZh5r5LTtGwxqZCwR5jgPIjhhZ8+4OdisjqCElTGyfGPT3Y+1SkGuZFdO3Kl3zP9yo4u4+
	0QzuIpItdRuAH50egAdpSfKv+TcMMnewItI3e+MTnfnlADqaQ/vFb1rWLl3Ryt8xNLKqtaZDzgM
	hsbEYjaH8oBLSsqmqecKebgJldR8vG/TA4UlqAKnfuTFYuxnjD44UNTLQa472Nz1fHQBG6dr/so
	sWNCXXjdggGV+wpxqoD9cwYz2Flt2c1ByYJri/fpz/PRGZ36AN+oT/K1X5+GWVaNHsu3hs5rtkK
	GlgB7zrYEJMcDR5M/iSrBQkD3wgMAeAItSkWiPyZzmg9D0jWKdRNIPnCKBqe+z4x1J8i0ilv7CD
	JIvgIF4MW/+ERXIoX6XQJC//Sjp9ZE8+/qCvFfAWLUjW5liyU2xLrBXTBa+lo+OJtOy7768arkE
	Nxtt7riN51By/UfWpv7NsFmgHBd1cVg==
X-Received: by 2002:a05:620a:4396:b0:949:ac14:d94f with SMTP id af79cd13be357-94a7234d6femr1013174685a.38.1796405372830;
        Fri, 04 Dec 2026 09:29:32 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4cf03bsm277461885a.26.2026.12.04.09.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:29:31 -0800 (PST)
Date: Fri, 04 Dec 2026 12:29:31 -0500
Message-ID: <63fafa6e13d713cec26f287be2e96046@paul-moore.com>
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
X-Mailer: pstg-pwork:20261204_1226/pstg-lib:20261203_1754/pstg-pwork:20261204_1226
From: Paul Moore <paul@paul-moore.com>
To: Haoxiang Li <haoxiang_li2024@163.com>, stephen.smalley.work@gmail.com, omosnacek@gmail.com, cgzones@googlemail.com, hexlabsecurity@proton.me, jmorris@namei.org
Cc: selinux@vger.kernel.org, Haoxiang Li <haoxiang_li2024@163.com>
Subject: Re: [PATCH] selinux: Free MLS range category bitmaps on load failure
References: <20261204050408.1459808-1-haoxiang_li2024@163.com>
In-Reply-To: <20261204050408.1459808-1-haoxiang_li2024@163.com>

On Dec  4, 2026 Haoxiang Li <haoxiang_li2024@163.com> wrote:
> 
> After mls_read_range_helper() successfully initializes an MLS range,
> range validation or hash table insertion may fail. The error paths
> free the range structure without destroying its category bitmaps,
> leaking the allocated bitmap nodes.
> 
> Destroy both category bitmaps before freeing the range if validation
> or insertion fails.
> 
> Fixes: 2f3e82d694d3 ("selinux: convert range transition list to a hashtab")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/ss/policydb.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
