Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864928;
	b=Fli7aa7hcXxmetcjKzlrR1tNqxt1hflmQpJgIHSEyw5U5Cn1t1i9Nry+rts9AZC0yLhQ
	 EejRHo75kqc5OlgoUU+wnb/rikHZfedbscPJbxSOdPQ3dmTVIT/XU0rVXO1gz0qdeWW9+
	 Pi5HMZWXcrYeOCv8nv6Jhbg4LfuKa9Wu2ZFdG5v6Yxj4jDFufMG+xqjPOaGEAVNbFKf2k
	 PIdyoCUUGTrLUvGBiTNWylZX3YuuEtINqUvwzROkF/DJSbMc5XG6ko5eC8Gn2yjEEPAqG
	 LNBFTK+gX/AY1VHkHLKBdPofm2EBR85u6cmNqCqR1cwzncNxji9XTsEqZ/+yIlOze5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864928;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i8uBKlbmNeCenRpZIky+Y65tKWg+Nw2EhmGEdLGBGyI=;
	b=eJW7AEkKb+QmIPMaV5Pehc1+hqHs2TiGh118lbf2Yeb3fWdRP0AO4ak4iSxnfwZX2cuw
	 4Yww73SIk1OknodktJjDd6jP8ZIdiZ6LykjAmGclnjo92dcepcYwuTjEFpLHkfNM6jGQ9
	 iPBIcaePBmYTspEGT21UbfhP2ag7i0pdHwWYa4y9UtMdNNNw+dZW3GDQITVxYKI91nywa
	 NAjBlwdhzZNb79XObKhVN7jDhdV86+tubZ/Hl5RpWqQD5lmCrh1ksWszxqcxA0yq4Uu5/
	 uqoSQUTXE5hsBXw7ncaXh+B7gEt2mibL4FHWk64083Mi8Ma1S2NcatU6tMg3Op+kh6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcY3zeoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D94606A685;
	Sat,  2 Jan 2027 04:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcY3zeoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6681F000CA;
	Sat,  2 Jan 2027 04:42:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864928;
	bh=i8uBKlbmNeCenRpZIky+Y65tKWg+Nw2EhmGEdLGBGyI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=JcY3zeozLGOzj28mVJ1KqAS8p2azi2q+GklW48M2m6L2RzHxtM6cu4XBz/Bz6Fc0n
	 mSqrOHZhEnuKkeOOr8S8u9rxBL597m+m3i8cTC0+FAN3vOCn48RWrxGD5h2NLauiX9
	 pnSVtqqllaqojeVbiGDjGTh6/bZm26vecdCkMVwFqiDYnthvPud/hyVUS++2D8aIt/
	 LXqF9KM9I3Hmz5D5ilRACC9X6jggLx7nvOdMjhXJJ0D6BFBA8KQAgf+uAS+U1C0rLY
	 OcSzR2Zr98zkEq+CF+bRz75cQPDB4/dtPRoHYMsbvVLnIFpAE1IpSVr007hQs04bDf
	 dOtMRGZtKNHOg==
Message-ID: <sashiko-outbox-295172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ceph: don't treat every LSM as one that uses
 security xattrs
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org, selinux@vger.kernel.org
In-Reply-To: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
References: <20270102-ceph-security-xattr-wanted-v2-0-6c0a568374c3@clyso.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 04:42:07 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-ceph-secur=
ity-xattr-wanted-v2-0-6c0a568374c3@clyso.com
