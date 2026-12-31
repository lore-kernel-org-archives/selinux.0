Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744437;
	b=HP1k7o+Mt0/uybpGkm/xCepwiHOqFwovNu/NsSQTYfZuFMf9fP9LgiY2ZWXGT3foedOq
	 RwaINTKylm2GLyV6aYWiG6d8I8b3YRlazenQIvCa5a8yFnlwqHKwNEXd/kyHP7aOb+SNN
	 wWNHRh8ZvjlU8M9GKf6XAJCG/0aHdEApaq5eaawAGZAuhYzYyaHMi2QriIEbP0OvRnpy6
	 r84G0SGAbtYy5TBqQfSNwMFCb7SgxxkrryhtAMlAMuBpZqfq9213RfOQFDp6nNlsQZKzR
	 zy6sI/9YUcXhtDjxguCY4c1bDqTh3Sxs0F1aFn2GMRFNPn5G9THhSOLGT3xcSZ9lOHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q+cYq3Fe49fsUOmWpakbwsnFaohxTIACQn6VIg1I7Os=;
	b=Nh8neIskAWuXXHorfBgiY3nTubO5Bwtfy/rIMSh9maJjPkGLeS2jUcTWo2mo7kF+QDZq
	 EVP5gKgiJBTtGFsnSf7gopUg6tyDOmi1YqlyU57VKRNd+tHr6/7YHPzy4cZ4OCSFqtfGM
	 tpv3Ptax1VkQ7rqRfFgpVIV0//Xe6V+4vY1DDdPyts/AFq1kNm7VGvDyMEZc4flJjaIjY
	 tyQWC9UhTvKFUQyH6G8Icv0k40RN7kTi/sWOAxLuEIYM1++gPGMRtNsy3DiG/DjGV8Bcm
	 Xp97CCOD7BWRYVvdFdSoeIqhs3e3Y1u0xjFrqKaYujddLVntMM8k/FEThd6Pf0InNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHUjmmaj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CD5606A68C;
	Thu, 31 Dec 2026 19:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHUjmmaj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FA551F000C4;
	Thu, 31 Dec 2026 19:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744437;
	bh=Q+cYq3Fe49fsUOmWpakbwsnFaohxTIACQn6VIg1I7Os=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=WHUjmmajgiPB4ckDE2PMpnbBxnMz3PfBT1e2gX9o4droY/Jju0CL/IwXxwTY1Wyug
	 Ugd0Jue/A5l2r1EurHimk0A5J/5A3VsZx72X8ZPAxGBOp7vg0DTNtFtj1ThztobZVz
	 9bqZNQblUKV3kIROsQOu6pykw8LdE2HgKL34Ra4HUzDM99Qa7Fd0goSJ+jMjVoO0go
	 7l9CYTTsnKj+/Wp+Y5+gbATAPEYCXXWClBNLqVttYUh+e+WRd8XxN/FiEWrNU+4YZR
	 qSwnB3W2nkaIAIfyHdBdIkY10P2Z96/hvpyL+1l3w0j+7kF3aaa9Eu5rl3y4fLPLRW
	 b0uIk/W4F9YGw==
Message-ID: <sashiko-outbox-294171@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] userns: don't ask LSMs for CAP_SETFCAP on
 creation
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org, selinux@vger.kernel.org
In-Reply-To: <20261231190023.147890-1-danishkhateeb03@gmail.com>
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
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
Date: Thu, 31 Dec 2026 19:13:56 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231190023.1478=
90-1-danishkhateeb03@gmail.com
