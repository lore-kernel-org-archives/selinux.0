Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676465;
	b=YsJYriWhqBPIp6qQ+RIHGesjZpzrTiDH1YoD563lcfmeq+lkxCpXbVbILVujtIJCQy+9
	 bN5gWqDvblh1Pq/mkcgj4VIsmz0iN7nVtXf0iHRR9Ty9ACIPmesRF3ZLn6WsdncsA4u43
	 nJM+gwkdorTQIIbQb4ilKSuVJDO0BFJSqpLDucKC4JlJJM035V5XFb6UBIChkdAzzozhc
	 ENxAMSIdFmNgAAmp6X8+7TZuhU+w7tK9844kbtGIjWlWN4/yA7Cn3h3l+X0IDhrAG7pGV
	 b21ws5nD3dtt4iAXutyKYOCncNLkmBTIEWrtzLYnjcxRKcirXNnpoLOtE56l4Zg9BGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676465;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wqnBqtVGko13xJY7dYopdCrL0mk2GepYPdAH2lY8Oww=;
	b=QuKAg97zA9atwq5M7KhNLpUK8X3D9JojkTFABpdVDMkQRTNAiKdP1G8N/52fTkiAj0OQ
	 zlscyMD0jrLsjjWN5fRLcyGWEzmbx5M6NR8tNwk01+fE+qe6WEa1AnHVafcOEz4ZBOSTB
	 fF8gRBKBLki3obXmXtKFj0n6h92+OZsDCygGiKjueatWwUd53rUiS8bpNiVi6rAs/b6Gy
	 pjLxcHgPm1XKNQC2KPivjVgjmdQP0oi1FGvNagxVw1kqdUg24BvfeyoXVNByWypLD4IX8
	 fHzoVRrWACSoiYVPCos1RWsU0/pvFp7Q6Gvq/REDz8xTdN+uCNtlklHi4NOhi6yMbuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=v0lbvqX+;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=k0Q76uYu;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2993606A682
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 20:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2993606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=v0lbvqX+;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=k0Q76uYu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796676457;
	bh=3/2ILQReYRq/F/id8qfulwqYK9DENiih87TF6+Lxxlk=;
	h=From:To:Date:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=v0lbvqX+AmEqA8k+0gkx7WFf+FAk03dGDb7hmwYAf+Qfdm26wkCxo6e3J1Y4qE9PK
	 tBhnsmjMPL6nXOXRCoXF0ijoTN42bzzGPgDSroV5/0vKQGsAaLTA0MrlkvyGIbmEkG
	 2INNZyZ7IpRshqYA/ciA/fs/U1VQFVdiRza4gX/Z6nKeC2Ep+Rla/3XEtfDA8Hpoif
	 Alku7ZqzjAldP1gCpEcP29tqEkgGgmOD9OTOK00BPVsBDZ0dv3vrPFJnmQCyq+awLn
	 89X4ClZmCdVYztqt7HPoUrk7orPaOzS0GCHRK5FYJ9ijk90b191058AnWsi/dAfQS6
	 PuAzQBelNft9Q==
Received: from kr1-hmac-real-7 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id n5+cieJ-Ru2V4-HLRfjhnw
  for <selinux@vger.kernel.org>;
  Mon, 07 Dec 2026 20:47:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796676457; bh=3/2ILQReYRq/F/id8qfulwqYK9DENiih87TF6+Lxxlk=;
	h=From:To:Date:Subject:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=k0Q76uYu2Z/89R2tIKFzA+rYO438i0VbaT+Y7vue4TIAQmMxg2XsnjU5KGsvtqhkU
	 TBt6R38i0a0l/MesBxQcLLHFloEhC9twbxuNhtfDgDoRPV6VGSGlNqz2t/KmAzAjwE
	 VoengBDol3XiimEFBWulSN4zS6HUHwaEfHOwgnqLR0tbo7IqcbZyBAzzBY6ewtdTJO
	 hv7muTSeL2WoTJKHzsyASn+1Qmwh8y1Y8XWrwP1Yg8ii1nEQvMqNxEPx/iCsrcKljp
	 +3klMWJNzFIPBoTKETpMcnOY84QktV2QFc7xgybXGc/0HPan7/p/IOzt3BrcfLJOud
	 lJ/xX0pqBBFng==
X-Session-ID: YDz+5f2+QIi+MynDvZ-Dgg
X-Works-Send-Opt: w/nXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAkYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZYdFoMlFqJZ+HmrFxgd+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id YDz+5f2+QIi+MynDvZ-Dgg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Mon, 07 Dec 2026 20:47:36 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: Paul Moore <paul@paul-moore.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 selinux@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 04:11:56 +0900
Subject:
 Re: [PATCH v6] selinux: validate primary symbol count when loading policy
Message-ID: <179667071634.365787.10460622387940967829@skku.edu>
In-Reply-To:
 <CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com>
References: <179658091337.2387411.9246076824763501981@skku.edu>
 <CAEjxPJ616H4d7kzWYRzKBc8UK=QKuX8xXaxKgSCGLsjYj7Smyw@mail.gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Stephen,

No, there was no reason; I missed it.  p_levels.nprim is bounded by the
remaining policy size, but a policy can be almost INT_MAX bytes, so the
pointer array can still exceed INT_MAX and make kvmalloc warn before
failing.  v7 adds __GFP_NOWARN to level_val_to_struct as well.

Thanks for pointing it out.

Kyuwon
