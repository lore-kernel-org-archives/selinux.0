Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077779;
	b=bd1c3GcWDivJrvifHWsJACtQ2ufnRwww5R8R1Ni+U086H22kVYsh7ybJLWjIiyutbkUG
	 f0j0ELVu8dzKeCu1rZpO/3jhg2tSz/6USUE9SvCzehUebU5bh/kAaV1lFOMUWTwtEiPdL
	 cac3ggkX1hpYtcSyK8r2ELhEH5+PWtjrTeKDhgh5lV7YiNsMRyCKzePREaZHoipUTFs/0
	 OrZRne2uxvz+ZvBpfU7LWIj1koAtEFqUhPM9YXKulqh7TxQQTu9P1qt8ONf0/Qa6CnPIQ
	 V7fZXW61ONsWgjbOk7do4zgBTkLSevUHHwB1vsGmofRSITC4KAvUnRt+88MpL7K/QrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:From:
	 To:Cc:Subject;
	bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
	b=hj6BU+0NR54gyxeY1IoYnq+ebQ1L2A9x81Ol8tyYLvH1/M5YGyBEsjMNkJEBGCz8NJzF
	 QZKJ6+4dtpSm2WoX1KSzf9pJFgSMT0/RVG41CP5SEC7dwUMonU86bm93BNiG/ymU9sR52
	 JfeVf2pphmXRc4fwGO4CFRdEVRgGAHQIDtUFKwBQnH4TCzwsvUvgIuc1sKvXjfyOemHNq
	 ZXa5psbZlZ3PovtcqLok473ztPRe9PGmWTKyeHFuK3/S2l3RbqiocWqzryM4jhN2ZHrwt
	 oPwpgUF1geYkl1vqegnoputdR7WAJj5l64h52ZdpLBKrT9+zR/02esBWlFEcWUl7KMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74834606A320
	for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 22:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74834606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921367ef6b3so79529296d6.0
        for <selinux@vger.kernel.org>; Mon, 30 Nov 2026 14:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796077778; x=1796682578; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=QX8rJoIbJ79xfdB33FsDEm7QRxxrXiFgXoJ9iMdypCUQ/jV5sGtKMW97k26VBtyIDh
         mgiInHomguGDEfJb2zBHAVaDaNrQ2SNUkeWSLBE/Vym/ARILQTRWeoTw14sEyuT0CAnP
         Z+5iXrMIrIUO0FaH3jlNUAt2Y+sycaOkQX9uFW3R8sqFpQMA0edIU5shqCzRg0/js495
         Q2N0UoQVLfAP2JPl3d7Zrpxr9CCv28C7f1HTXMzhzK8QTnqF1rh6BOHytAYdBUcnzTW3
         97xB6vrzY2nCb5uwLs/U9mub2UX+7kFLET0KbtD9GVPSmlneOQZCziIJYt+euDam4EAM
         UIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077778; x=1796682578;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=cu2ZTj7BUAWVV5gk+hcxs9VI14JlGXnJUE4pxORLiB5byza6/NigjARS2rke5Cg1R9
         wsrB+voWkngIPuY5Iea/EUW2iZEPxxgVFz0h+nBAFz9RapF3zlXtW5nfSZ7aW6q+zhd1
         2Qf62aONiIscGcLUNDoYcza9xUqYKzJjd4FwWtRid5vGzGe5D0Kd8b9LUHDhQ6UaDO1z
         SYou+tx2Lt1sBCWr/NQw3UCt8+w8eEu3871i6WAhp440uPe7jd5uUEcuMGj+Ud+mYfhU
         tz5ap8dEY50w6htH45tLGfsCjNmBJa6duJVrTU07Ni6gMprZyJcKIcRWzZWWwRZsDby2
         vlOQ==
X-Gm-Message-State: APuU4Z/LWqTbaYOu3mmtRUc2jzem3cEEQF2fkPG8UIXzPnIQS64EKui0
	EO5g+s0R3eNe1aj2CKTo6UXECsaeorac3kMojaiPfyn2BErIiMpwvMRlzv8uzVHCIg==
X-Gm-Gg: AZFdTZfBR5wc2oaiathFRZa3vxxdRPUWet+r5wE2LdDRErMEvZ6BtThO6NpSq82wuPP
	LyTQDo1Ie3P4f0YmEB80LQfLoK/rwKVw4CDW5zIuSroaQdGoGIxwBXomzC7aPjtbxwzrTpnQzzQ
	xOW057ZU4fD3l4Hlp92jfZUqz00JWwLpAh9X9+x8Q0E/8qjLOsxxLUV44z+UxtMaLbaAm9zIBA+
	4ZyOy6BtUVYe30VMsJWsTa6X7ATburBCdvQ3MUXrXT8zgGy84iNZBJ3KRJq4ELsEXzlrXP8xyTZ
	wzetHArOSovf6mxRr6hRa6Q8QA5Q9sFi8nuU36AQHwUQ5aMiMx3oUKy1byxbWvzhwiA9cF6lYI+
	Cjw7qvEvZopKQVttH6d0cc94we0R2SCLEUTgmyp7yjRg9pJgtrtXO/WZzGy4FmUeh0DIC5irdko
	ObOSa5OB1CAXBkEl+Ss18v0TE635xp9Npcof+2kRvPoHqHxY0eVJK/u92wmPFH9s8qbpo/ebejF
	B1xpJrCyQMKzuwqXi5ziAuim6pPEHRWLHJuebI8fvSGRyW3RlCMpAJTcZV3ztgXz7e+XQWF45pA
	wzcskZZPmfs3mXP90JAwlFLW6bxE/os7jMJXOVgHPZyqKG+NECP2/RhS71uVfBt76mucVc05dzb
	KREW19W7aQs6pOUd5H3JmfgZvvrNxRg==
X-Received: by 2002:ad4:5ae1:0:b0:921:55b1:8b37 with SMTP id 6a1803df08f44-92155b19119mr536998336d6.11.1796077778318;
        Mon, 30 Nov 2026 14:29:38 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm305710606d6.40.2026.11.30.14.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:29:37 -0800 (PST)
Date: Mon, 30 Nov 2026 17:29:37 -0500
Message-ID: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261130
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Linus,

Two SELinux fixes for the next v7.4-rc release: one tightens a size check
in SELinux's labeled IPsec code, the other ensures that the source and
destination port of network related SELinux audit denial records
(commonly known as "AVC" records) are properly initialized.  Please merge.

Paul

--
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261130

for you to fetch changes up to ccdf17db1bca87a0a8cce47d51a3cb21290b8536:

  selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
    (2026-11-23 21:19:45 -0500)

----------------------------------------------------------------
selinux/stable-7.4 PR 20261130
----------------------------------------------------------------

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

 security/selinux/hooks.c |    2 ++
 security/selinux/xfrm.c  |    3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

--
paul-moore.com
