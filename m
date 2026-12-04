Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419875;
	b=pEV2bm1vPXsIGGa6gNhJB6hDeKAIv7i9d2vbxG3pTW4Ue/xD/4ki2mn48Eh+kto/JZs5
	 M8ryeEWvnDDaMT1z51E/QlF8jr92pR0/CJrLmNre1aA92agmquVHIDRh0B7RFNtibfPPe
	 EceYQLaXRG9SJoP9gn/ial1sR8hEE1CoTza6flFW95GUXSHNIiVJ0l4XxMGXcnLWQd+HU
	 i1hfLIa40tLu1KpV2EeGP8p+L9DwSEoABfsMNgNCCvsi3exAkA6XmKr83nbpV/iLCsdKO
	 mCDiYuL+QMPVjmyK0YU/XrpuEr8IUDBbYhe0rDgijDgXFkARoQ3n5mwUD4nK30n9YCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=J4Yn8bomLP0UGLi38oznBoC0Ehmn/LqChdvOgfPcbiQ=;
	b=1LchSKjFuhXzXd+y0lkuHlxRXoh5NLTIdpZ2PnU5SCX9kltwU2qFLQM4UH8J88G5lcfR
	 mqO3p5zbpKHpDmJG/hy8g4ufm+OrnKmoghkqS/KBJR3DkUsGJGs0mugcaBIrL4P1rxXVo
	 fFLhtSWKjQ4lD89WKLRfnsP4eeJMy1oSF7jb+gIZfc207R7OLi3NWWrB2w1uVfhBPEmO3
	 EFvOsyukA8GJ3+uNpvFAy/hQLQAYPV3BpMI5fI/zz3ZyjwML2nQp4is4vzp1ZX84OIojs
	 RKQx1tGgRsQhoAacZN3vckDVgSnkLWMf4td56kzQHfaXA7D8zvn5L78tJaID/xZo0Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPwCRoWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE2B606A33A
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPwCRoWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 509F31F0093B
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796419875;
	bh=J4Yn8bomLP0UGLi38oznBoC0Ehmn/LqChdvOgfPcbiQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=DPwCRoWZeiX6zy3w8Lz9PyY69qZd7ogDLnJLEfTvQ4Sg9v8e7XSIJ+Ohan1IaiDtq
	 Rv1p/3TJDD4ywPZQXZoqHEEuaPhDq3er4gUaiUN4ou340hx3N7UQBiAiFIPDIYYSOw
	 oHodW0bLf03f1K8mhKQGBOsD7Ah0Z3DZu24sNwz1VzmdqogGY1TDVzytRPJYYNQrlq
	 Hr9kbNbDUpb5k9Z6uthyzcuWEzXB24G5XcW6TgbEVoxlmHpT4b6CibO2MqCMSpPGcF
	 G4QS/TNPxMd/dyCCQVhH1kt4jq+4plDVJS0aQnDLy0OkIL8i/z2EF+rw+9b6ocgNq2
	 2Yin3IkZM+2rg==
Message-ID: <sashiko-outbox-250698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] selinux: recheck backing files on
 remap_file_pages()
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
References: <20261204211116.32439-2-stephen.smalley.work@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:31:14 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204211116.3243=
9-2-stephen.smalley.work@gmail.com
