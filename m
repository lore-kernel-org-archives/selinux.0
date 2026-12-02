Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182758;
	b=F+uPMQQALtOyBpJzhBDzifAyg5CznTLTmOKqoFwwkbf/cOK8FNCdhd0LeOgdmhwvh3Vq
	 Cc3mK26qEKcUVAdRUodf+ZTlsPR8UTjZu3oTRz3gLfOct/1JDdG6ZPILNfIQZJKG71ni1
	 d0nuFTgOjPySHZf8Io9+UgDtnBiXnary/uTEkLzo4IG6gSziwHwt30Y4EEHYuf4BgUYIr
	 CxK3WdhwTX5QP94iVLWntmVDawMd5FBJXGnDE7odteP5s8P4CmZr1ayI7w9d3bDHcWWcc
	 vkHIJwo+vojhvkqwc1j1cvKo98mkFnYO5mSFv9238uz/7VDekRn5+zL7G98lNk0T7ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
	b=2ZrXCh7YZou5TPQESrcAV/RcujwisopFYWFD+yKvMfAfr9+ZQfad1mZX6LF6tsbn9ZiH
	 Pd0477oiUljjbrUrRd3RgAlhjHs5UT8wtuRTXqaRyw8+pGWh8OdcpKGnJQ5MrlkRoivks
	 PnssJDK73rrP8oLvJr4K29xGFASzL3Xib5watN31bFWVK699AEH8yoD+8aT+q2dNQTnvA
	 on9SiinObVsK/QnUS6u8iFL2fM6TwfCqgyoLz17P+mGknTsy8YSHJcxG2BHTDRyUFUZDB
	 BI8jWZDk8dm50eBPNyqy/q8dfOpBaBuJq7xqERykP21CfzOHH77YW97Q06tm3pyGFSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QkAO+LQX;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAE2606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 03:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAE2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QkAO+LQX
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92107df3f13so118137406d6.3
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 19:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796182757; x=1796787557; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
        b=QkAO+LQX3LspaAGvs85GWDtx6Nw8q14r7EFhF89eRuGQ2UDb46hx19TwoysdOhgvA+
         E7OIaUiGXDbpo3BBrWM6YflmZIsQChuFhv9m0DeZZUyW+FatNPV5VsUFZ/7jjSUE8yjA
         xWI9TVP4wqkG24OEZG2YTtTLJsxDw2qbziogSzpcFanMwFRzzO0ytZRjDAutPzuoXLvY
         xzOF2ecfAMgAmaW0ykMEaF664YTDOKtpZo+Fn5Wuz8do70+tZ6qqiU+dMUwZDsHU85XU
         ShsCGIYeKRdxY6bCv5UvMphqq9C8lxiObAC4qgYzDS++y4kSd6Gmt56oSvgJltt12QPs
         vZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182757; x=1796787557;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FEuaRhX/LsJRwUF0D3ku0BozVx+K9pbYwjBT/FORh84=;
        b=X0ZhIZj2mZnEMiGKZZy9DIDOr9d9ZAWUE0N774JIXrcFFpGP2mC9QRfM0vAiefyep2
         ftUv4mCKhaHHmPsX08qpoaL7MrLKyCJkNl6s7tzVKfZm/5y70ub1ok3k72c6BpO+2AWc
         6J+Oi89NbFanzrppFDrL4/CzoovuIHG9IJXGYw5fUVzP9/gvox6e0T4bdP19wSb2W3mI
         hw/NhCK6w5GXyrbbH2U7FTsigg0EMF0gAbNc17meP20KWIBrHSW1GsWokmA/TgYz5Le1
         finkfdqsNpRo+xljxd09zL0Dfg1gsykrvFZz5qwfX3jZQf4l+YpIxkgEcfSJmLy+T5Bs
         csEg==
X-Forwarded-Encrypted: i=1; AL+hErEuviInh/MWrOnl2XsklZgeM1alX9ihgkvRznBwUATXJDvIb6NZYHbGgSqtmKdXyHMzkn40PcBB@vger.kernel.org
X-Gm-Message-State: APuU4Z8htai9zR0txuJtbL3Xpj0/QdGH++3c9eIYOo/MHka6FnUeCNlx
	f31qSomm8qJQiwvj4aUK8VAG8zShvwVe81cLyMbpRW5OP9qnpYXpzRAecbEsT5Ly6A==
X-Gm-Gg: AZFdTZfi194sorhno5lYOT6S89iaEx2ajp6r6LCIVSPtcHsMWGIhDbVZVyZzykrSRVf
	6Rs+JbzBjfR2mJ90vSkN8VYlgEz/sZA33PsYJGhRC40XpQgy4JtMp98Q6pK29LkbXrkpqlp7ojI
	Q7DjHSkGKy43QP2Lck2HR/TkY66t/vQKjkEwRvJa+4ZTvUWvvpSVn1a83K7puzBpVpNlZxR9ChS
	1nlBDENcDRCBClfiAwQ3hw8Pjl2PmeTwmAlSKk1jodZd/lN0/ov6eXsBBUvFPzoez3c1MtP3ohv
	Wb3WoDeGQHjBvrIoMSACoq3yaCPAIF9aPwiRgN3HHok5nYfdzjVR7+u5pysXJSg65i3hzN/LkOL
	+EmWsU/Pi3vXd3ISe3y2EHAFBQC7P4Ax15hIlVD391HqJH1bAC+K89oKXilLhdulAx+pSPnU2rc
	9H96AGjRBwYaoLYkOsH1mJyIn4wn9cFfnXsLO6MvM/CKAoloLLAVennJZWZ1oybWrAjTnQWnanP
	Jof95BrerVtY4DrJs4l1XUoLmWM/siyxvO83omAftM3MOcKa1e0Jr/WGxwuymypY4EMr7u897uK
	3KfJkv9s/PZ+2ZrHN5JYZnaeMvbkMD9dfz/s7m2sXnrRUsiqj2A7HeJbMxGbKHBJVVPCuDjb6Gc
	K1gr+edhoSkzoxsSx9khsT2N21dpmyw==
X-Received: by 2002:a05:6214:4a83:b0:921:1336:7615 with SMTP id 6a1803df08f44-92134bc6c38mr728342986d6.58.1796182757058;
        Tue, 01 Dec 2026 19:39:17 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349cdfbasm341872996d6.17.2026.12.01.19.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:39:16 -0800 (PST)
Date: Tue, 01 Dec 2026 22:39:15 -0500
Message-ID: <4a2b9a8f9ce820ae14135acab35c6da7@paul-moore.com>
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
X-Mailer: pstg-pwork:20261201_1910/pstg-lib:20261201_1337/pstg-pwork:20261201_1910
From: Paul Moore <paul@paul-moore.com>
To: Petr Vaganov <petrvaganoff@gmail.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org, omosnacek@gmail.com, James Morris <jmorris@namei.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] selinux: fix uninit-value in  selinux_socket_connect_helper()
References: <20261130175134.88024-1-petrvaganoff@gmail.com>
In-Reply-To: <20261130175134.88024-1-petrvaganoff@gmail.com>

On Nov 30, 2026 sashiko-bot@kernel.org wrote:
> 
> During fuzz testing, the following issue was discovered:
> 
> BUG: KMSAN: uninit-value in netlbl_conn_setattr+0x3cc/0x5d0
>  net/netlabel/netlabel_kapi.c:1144
>  netlbl_conn_setattr+0x3cc/0x5d0 net/netlabel/netlabel_kapi.c:1144
>  selinux_netlbl_socket_connect_helper security/selinux/netlabel.c:569 [inline]
>  selinux_netlbl_socket_connect_locked security/selinux/netlabel.c:597 [inline]
>  selinux_netlbl_socket_connect+0x23b/0x320 security/selinux/netlabel.c:615
>  selinux_socket_connect+0xe8/0x140 security/selinux/hooks.c:5052
>  security_socket_connect+0x83/0x130 security/security.c:4708
>  __sys_connect_file net/socket.c:2049 [inline]
>  __sys_connect+0x19f/0x270 net/socket.c:2066
>  __x64_sys_connect+0x3e/0x50 net/socket.c:2072
> 
> Local variable address created at:
>  __sys_connect+0x94/0x270 net/socket.c:2061
> 
> selinux_socket_connect_helper() does not validate addrlen against
> sizeof(struct sockaddr_in) for UDP and RAW sockets, unlike TCP/SCTP.
> A short connect(2) with addrlen=2 causes netlbl_conn_setattr() to read
> uninitialized sin_addr from the kernel stack.
> 
> Add addrlen validation for AF_INET and AF_INET6 before the TCP/SCTP
> block, folding in the existing AF_UNSPEC early return. Drop the
> now-redundant checks from inside the TCP/SCTP block.
> 
> Found by Linux Verification Center (linuxtesting.org) with Syzkaller.
> 
> Fixes: 014ab19a69c3 ("selinux: Set socket NetLabel based on connection endpoint")

This doesn't look correct, I'm going to drop this "Fixes:" marking from
the patch when merging, but otherwise this looks good.

Merged into selinux/stable-7.4, thanks!

> Cc: stable@vger.kernel.org
> Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
> ---
> v2: remove redundant addrlen checks from the TCP/SCTP block (now dead
>     code after the unconditional check above); consolidate AF_UNSPEC
>     early return into the new switch. Suggested by Sashiko AI review.
> 
> Link to v1: https://lore.kernel.org/all/20261130165425.79011-1-petrvaganoff@gmail.com/
> 
>  security/selinux/hooks.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)

--
paul-moore.com
