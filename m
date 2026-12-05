Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441356;
	b=rShp0eZ88mQ7q4MpsdqQZUipA7lcZOet6NRnwmJYwFwdTZox3p59PSOapGmALAJ3AtqQ
	 EY4HvW4KehcanWGTU9i1nHAbFM0LbCzRoHmdaU3xslgnmPW8ZrkyqpSe0M3a0YI8GzkO/
	 HvOerRjTSonU3goZBDDPKIMqHTYCkKHxnbo5vS9jLkZVRVqBdBPDz1Zir30QlhFPjBd2P
	 tjcxqFEvtvS2lCSRzwvwlvvGpElRkEbmkTZxhhM3Ge+Dy2bQs90l8NBBAFKDCCGgiF82Y
	 U0d9zHlvyUjR1+cyD98Pa5ZPcwCyrIe+L83MsnjEeQ/woIwy49RwShBRl4ZsYC5uBJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=i8eCx2nI4nwaqXfhuIjKlOwfGYdTr6SgHJ5M15a7VXc=;
	b=fcfAwmTHOBc1xiulXcj2TBaeRdncu0+cRyhoSsTxaDgvjSzWuJlhcg8KmSLPG6TWaoKn
	 dMO4cKaytOMRmEQVH4kITgMBdh0WQVcyts+00u1LQ5Lf6WQuERTAvPPtN2bHAOb7pRQJv
	 XpBDgjIZoxRYeJkzCxRTZ/QWgcqXsxj3LchptuhKyOyFXubZUm+luBSLspEqVBkv31fSi
	 y+cEk/URml9QH2cLF7CaH5K/Gzr2aOzNFuGCzl0y30bNvTBRXvaktJNFmvmGZCxiatjt2
	 upMFGlOAXQUNJtXItSfXbdNO63Xul0pNB6rJyopXFU5hjFHUhxXcsuaM2Vjh1Bw0TTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BhUaJeaU;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1AD0606A334
	for <selinux@vger.kernel.org>; Sat,  5 Dec 2026 03:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1AD0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=BhUaJeaU
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94999a08973so138886585a.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 19:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796441355; x=1797046155; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i8eCx2nI4nwaqXfhuIjKlOwfGYdTr6SgHJ5M15a7VXc=;
        b=BhUaJeaUtEnG/OWr16Hb8uRqWcv7+kWRP5oIP+jMwndQwWRvKnbhC0bYZ5ALi3PxWP
         3jadvi5vmI/SUxIvJ+8l6Bm0wHckRV4oeiBVgULDm+qe8UQC3UxzsPfRVz0pZzjUFs0/
         tL6O+39eDcvL9x7UAguCakdz9W+f6SJU+G1vyMzuRQ3w9UoVAbf24Mt/UN14npwggmmh
         DMIQiSe8npDLA0Ad+XEyC7g/7Low6KI40LQFbmOSTYtFzivrEVTc+d/yw5eJ1RQ/W6MR
         LcPc01EWLB3z9LFe23IUqjOPH9wIog5Avz+rILqOCTPGuPGSMj3BCqPoBWaX6QcHyelX
         I6lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796441355; x=1797046155;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i8eCx2nI4nwaqXfhuIjKlOwfGYdTr6SgHJ5M15a7VXc=;
        b=SzJLq5kmTYqw5ocjJiZW7f6v021c3aHTTAVojk0yBhX2/6qPAj4z7zHsbuzDX7GGMT
         39/zx941BNtU90UdqSsxrJzJiQAQAQl75ZVywzoJ9fnw6M0597dEDSJFC9ZSidmyXqTf
         DGL/saNGPw1YcfeAo+MnTkDOU7EjnxESw+q8RH2PIUF73kF9SIH8/Ghowo8eFqeQg026
         /IWOyB+3Woya+VGKLHmmMd4VKFNnKuZLNSv/T3WqBUEisuRmyEdEOQ62uo9sQCW098Y3
         uGMgadzJuk3xWMboivDocrq00BBK4ROh81ks9CuGC5A2KRvWv9m5w+ueH58q7diCtism
         A4iw==
X-Forwarded-Encrypted: i=1; AL+hErEuxW+d2ttsjzOkN7vSm40sdxa4dn4pXzjbeVHUZjR9siJEggq8DvZ0BJv9aGbxFTxMPVUHiVlO@vger.kernel.org
X-Gm-Message-State: APuU4Z9qhFTDNJLfvuX6TgvGrsZyALFlxkQuM2UFXX8vZVIPDym/jSXo
	IKKQwxnirw4I9X4EjZ+iYOZlFBf+nkjZxhL/aKghCAHuwX0fHCihmupqCxADOYuB+w==
X-Gm-Gg: AZFdTZc3wrLiGccVz4gjNrMGU9ks6oagz0bgBb9lKH4AhfHtgGLR+/JEZT2gdbrvfUZ
	953Ycb2Eq2OUQDnR2Gh/FVT2RxdAsdkLyPF/0Bag5vGUnVhzrFh8yZI3FelXcLSLrc5MXwXk//n
	xbZXL9UXQhO3tlyUY+tREv5S8tx1LanVv8LuKMy2RIeeL04sJCo7fbh0UGCLSpktGekZkJMopzf
	eUX8O+qFEoGFCDakYtlOJURr2LZUedck8m3gBEvyprEo7DK9eZs/eG1zA58x1nm+dh1NOwbkGaL
	GsoxOTlcEOmtnLJ6Pvpy4pc94C16wCK19vbTDSb1W/tIBHGKbZehFhuPCHq3TQfgiLf6wV/B1JO
	sx/Ow6lbWFBfyQGUsVtt9axqy2OcoPf+N+7r8Sf6FXav61QmjhWglyKIU52HplVeNa8G60HTFTc
	/eyQqW33DtzJtYGbJGerNlUicW/JG2m3+165zv8iuvWuFyfGDV0M+BA+QQ6cjrZAMpL8FyhVCjT
	0VvLqAUwKd7n5/6rX2zecUAOoBq5BcXHY0RwloAXGeGbsh4ci1a4OIEkiKZjfiZHyVeZzELmX1n
	H7B6NYsBCqfGzQf+VP/TYTAolzNodiB7yO0dtQoFv/mTSAekcMylPNfaL6+zVMzJv8vg6aMV+Co
	DlBi8GH4HaaB7+61OSLdTt7cfQ9Hn/ZwtLUky+JOpiJVInCDOsRI=
X-Received: by 2002:a05:620a:4614:b0:93f:5593:5750 with SMTP id af79cd13be357-94a82790e92mr691377485a.17.1796441354769;
        Fri, 04 Dec 2026 19:29:14 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c0492sm385111885a.22.2026.12.04.19.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:29:12 -0800 (PST)
Date: Fri, 04 Dec 2026 22:29:12 -0500
Message-ID: <ce3aa007bf92b066b2f6a3221f3cfd52@paul-moore.com>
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
Subject: Re: [PATCH RFC 26/32] selinux: drop page_mkwrite handler for the  policy mapping
References: <20260928174643.2458710-25-cgoettsche@seltendoof.de>
In-Reply-To: <20260928174643.2458710-25-cgoettsche@seltendoof.de>

On Sep 28, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> ->page_mkwrite() is only invoked for write faults on VM_SHARED
> mappings. A shared mapping of the policy file can never become
> writable: the inode is S_IMMUTABLE, so the file cannot be opened for
> writing and do_mmap() clears VM_SHARED and VM_MAYWRITE for MAP_SHARED
> mappings of it, and in addition sel_mmap_policy() clears VM_MAYWRITE
> and rejects VM_WRITE for any VM_SHARED mapping.
> 
> Drop the unreachable handler and with it the FAULT_FLAG_MKWRITE test,
> which is only set on the page_mkwrite path. Write faults on private
> mappings still reach ->fault() with FAULT_FLAG_WRITE and keep failing
> with SIGBUS.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
>  security/selinux/selinuxfs.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)

Merged into selinux/dev, thanks!

--
paul-moore.com
