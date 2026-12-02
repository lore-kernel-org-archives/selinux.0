Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244850;
	b=m7PMgbwxt26h58QAKTL2tpaC5Vb0N7XC28E21/uL14Qccqaos1jA9nF6XOiFy80X7iiu
	 h3vcr0e3zdrpRFBbk4ionCx/+1VdzieTbITZwGDZ4S4Be+AX8YaJyRdFwYzohNHpYEeYt
	 xMOZYdpP/44CJx0Oeevql1zEcdgTHfrip0uZ6YSoIjzBZrc6ynHSqZid602vWdMdfu3a/
	 bh++QSDQHonL884Q8pndVv08B+qdXhFTKQ4MqimJ1qhoQEY5cNwX9owNlihRkJYut9G1a
	 OBWIugwNK6Z9eahh9Vtn64Re49JbZAwLBukrEs4SuzQTg+tVT4oHts4RmcSKvqrhu0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=4ikig3bShGzG6i3wKIDA50kUnybSkE7kL+LsK4BkZOQ=;
	b=P3wtTQ3K+ljEw3BzXG3p1SZmThg2JdPEDtzVEMhXGOu4n0dM5UOqs7A3Hz2MiKHYwnbX
	 BYQjmXID22VR905QrFHYGP2DffS+YEkZlS+8BwzTqTiGMZFvhkM6nhm3sM+QYpjcwmN9H
	 0akDVL3vuEesNFDLrvgAWBgUCRVLfLoY27wRje6s6JK82Vnt8YU13OVGUEFpWauSygZnq
	 imGDAIeTxtz0xI8SjXpkrggu2vjvTcHcthW1ikcloGuyRKxsmZifFvgAOW4IzyYVG2QeA
	 l+bMnab/ewIMXQgFsZePyGYagP+Pbch4eJhhJxAhKZd8VsKx6JVdEbriK+bGd4CsIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=D++j1bFM;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DD1606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 20:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DD1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=D++j1bFM
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-943e8d35f74so1307164885a.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 12:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796244849; x=1796849649; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ikig3bShGzG6i3wKIDA50kUnybSkE7kL+LsK4BkZOQ=;
        b=D++j1bFMLeScOZuHFs4Hio4RGmpO81uJK+MJdbGjjnCBhmibgW/bpEKHfDT7LXesB0
         rZFZ4s8LPc74cMk6aBXeHNCEHEDmWPYwWer3kQaJ+kYofIAcjYi3SZWGBrEk9iE25r8F
         J5l4EoqmdVW3ca3F/w2TrcFs2kM7yLfrp0SQhrYLBpqhMlrKruJYb0SFnfm3fN4nrKD2
         iPGfmRkSnHg3w1RQnNpKnMfLBbdHx+/iI5WJRGkqcV5X9cEQ5gfYxOPNvnPcSpeZ26PU
         YeprL1jUH/nBWNTxEQDN37kn2Iu9AmNwbYfo3/v9SmnDgid/6/IDumxJuEEHlnbQGivJ
         PwvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244849; x=1796849649;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4ikig3bShGzG6i3wKIDA50kUnybSkE7kL+LsK4BkZOQ=;
        b=zpV4Pd4um7nZVqhPzTW8P3Xwz1CLOrGXMsKtGJKSk3kIeEvHMncYWo0ECjQVYANXRM
         vUTPp/TAr4kyfo0iYcfttx8hQNUeMJ6OMaoIaYEkeaEnWbxC81etWerPPZ13eWyJToEC
         27NgCq2AfOLWay7egA8oIa2Ydwr9D39mJ/wa3uGlOWbhGvNjDig8+lfHqBc+PASN9cAA
         sjOJnlekPlohmM+BDmemKhsJB1u3aCypbYcUC7s3jA0DGRYqcWZ7N2TiENewN2t4qD5i
         uV+EukAO8Uo9CWzHOIIERmkpPDO2COlfDgh4TcdR1iTZrZi6jo6gpMQnw40VodrJMtVV
         TFvw==
X-Forwarded-Encrypted: i=1; AL+hErGc54CXa4ciLLv3iHEDv33LqvJPop0nNzD3OOOwZ4Q55NCe98lofQ37XmNEJN5DVKT7oeaZNGSv@vger.kernel.org
X-Gm-Message-State: APuU4Z+qiQvr0FCJUc2aPDQfmhwofrWQ816TalCErfNBs3T3qp77h1WG
	T0PbUcargBZ45lH7F1rii0D15zQbrN7yHWm8gXhcrjGxZGAwkxaphp1KXtQnne/pWPjwNxul3C7
	iXtzU67z8
X-Gm-Gg: AZFdTZcUse0e0k9bUZTbzFoEqx3RLaYKTMLNmgiGBszSvzybi+/9fXZVLmOKF7WNEFt
	mf1v1YDXJJrWUEUAL28/MLfHMTz3EtFCOKs/K1AwcchPtYkhMMYNC1fswBCNlPMq+6TtpSfwPpq
	Mg2t37LY6dXt6qgwDnZFi1EyzPPUAJ/72UPqdX6vkRsvfFC8P2J3xb2TiXAteiyEztm55x0JZll
	vaWf5eHWgan+Q+ZXrCanVPh6+rBPraix9pxg5sVqVjt/2WQJsI4cU/LlR2pbm21MOVM6HN5IZ64
	yTRs8w9+aSavZJDcCNFfaVLmqX6MbW18q2n9RY2U7y6RkbPJW5X0wk+QZaxvz2EmBfY/XZpSSlb
	wiq8gnKQMMlUAd3Czhh7KnuY65N0zfgeU0xMvKzaUccR6pSsXxIApqH7am4A+myGAfLKBMu+Ve0
	IjsgLLZ2l4s+LtkHW7RReSRmZ4OQOE88LOWBduyRyjmwWg08PsF/j4jI650AAPzYTnSsEPdpYm+
	Kr0XSzrwoanpBTuUKin+hbDbTNkPXkXRGCgd5Pgyho0Tl6bIKpgmeln37W07EiidLztmqk14K9O
	ecJ4XNEw9ekd62lXH5sJc6uWJ9LHFHM+RMrjH1QvWq1rliZVG7WDbwlT8hO7MS+zjJjSAZMXlYm
	dCJCnHwDuzreN7fH/xz5Uu8c4ZqXv5mg/BVi7EOS8u0qGORSnyOI=
X-Received: by 2002:a05:620a:2695:b0:93f:3120:6c82 with SMTP id af79cd13be357-949bab41ad0mr7380858485a.78.1796244849397;
        Wed, 02 Dec 2026 12:54:09 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb38322csm3182706885a.17.2026.12.02.12.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:54:08 -0800 (PST)
Date: Wed, 02 Dec 2026 15:54:08 -0500
Message-ID: <5371cef8558350835381a05718bc1e42@paul-moore.com>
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
X-Mailer: pstg-pwork:20261202_1348/pstg-lib:20261202_1348/pstg-pwork:20261202_1348
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de>, selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>, =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgzones@googlemail.com>
Subject: Re: [PATCH v2 4/5] selinux: keep pending boolean values across policy  loads
References: <20261109153802.76176-3-cgoettsche@seltendoof.de>
In-Reply-To: <20261109153802.76176-3-cgoettsche@seltendoof.de>

On Nov  9, 2026 =?UTF-8?q?Christian=20G=C3=B6ttsche?= <cgoettsche@seltendoof.de> wrote:
> 
> Setting a boolean via selinuxfs takes two steps: writing the pending
> value to /sys/fs/selinux/booleans/<name> and then committing all pending
> values via /sys/fs/selinux/commit_pending_bools.  A policy load in
> between recreates the pending values from the committed ones of the new
> policy, so the subsequent commit silently drops the change, while both
> writes report success.  With concurrent policy loads, setsebool(8)
> therefore occasionally loses updates.
> 
> Carry over the pending values of the booleans present in both the old
> and the new policy.  For booleans without a pending change this is a
> no-op, since security_preserve_bools() already transfers the committed
> values to the new policy.  Both the pending values and the policy load
> are serialized by the policy mutex.
> 
> Signed-off-by: Christian Göttsche <cgzones@googlemail.com>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> v2: drop Fixes tag since Stephen mentioned this was not an API guarantee
> ---
>  security/selinux/include/conditional.h |  2 ++
>  security/selinux/selinuxfs.c           | 23 +++++++++++++++++++++++
>  security/selinux/ss/services.c         | 16 ++++++++++++++++
>  3 files changed, 41 insertions(+)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
