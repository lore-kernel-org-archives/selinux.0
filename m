Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905439;
	b=CAWM9IFvlkaNBpTLsx6MMhSu9YBjzgiyu9dvgqrExJbZmaNXgyjVNFAkUxO8wAWdPsOF
	 XJZrrIvBT1lIphP2DXfQD+APdpAU0x6uKCz+dEbpt7Vns8/mDuiWeTW2zxFIfwzx5Q02n
	 a/af+4tPQP04F3mNINZAqksO0y7AyrY0+JQzvBTG4bUZ++JbbJrgkPVhXasmYDQRPqhUo
	 g8Xl/7HQLrBOH8HOfasd142FOY1oO5JYa/L3DUCfQesc98qgD8ECrgscBuAXXkaZdb/Ms
	 yZdartduNvPRHea1JmCH/vkAjKYUbi71nLH0QvJKm/dhglSj9wPuEnFDzD57qjEVPEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HO3ZnVaQ57COdDbRpLEJMSaZGroNULg4DZIBeWKnTs0=;
	b=PlSv5YPNXM74c8TTO9Mblv7wJYoTQFST+sQJ9hJCCmPMu7qTRfW6xskxDvg9jPYDwnsB
	 Oes9u547Kl+s026TVIPD30Lp7zOhJKtD86gqdIqxOv+FoNKz9VVb2IJBKLJGZrxb8Kweq
	 W03/fjV/2HU8RMeAdQQpl70E3vbQwSe4mX1Vs7YU3J0pOlX9LM+kBWuwGjaaesaZQtP+Z
	 qWCFjL08rOadHeruwPBtpUCVWivUVdUKrPWc33T1wErqJfccGkSA52uvrcdIFlqA70Wfp
	 jzYMU0JFNM5oPT5TRTRZnCOEWgie9t8EWaoG4uK36M4Zcb3192bq5eAU1iiHFxZUfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fEx0/bNT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FBF606A31C;
	Sat, 28 Nov 2026 22:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEx0/bNT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA891F000C1;
	Sat, 28 Nov 2026 22:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795905438;
	bh=HO3ZnVaQ57COdDbRpLEJMSaZGroNULg4DZIBeWKnTs0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEx0/bNTfnDtODrcUyevBJLmN5aibJaPPK91hWL1WSCYzjHXc4FiiimWDAkt7WzVj
	 +TsoeHFxzrDV+HlkQ7oFN85JDBxB3ygjm5BrrOxcy2kXnjTPMVFzxDE9dqJdkAq7XK
	 B2ZY8BJZwmxfVMPVUYFYMgqZ8YTdAPKkK9xVyBsM3EAjhzh34BztFkuNmmsTp5JWtR
	 EvEa+A8y0lZsoIGRs+F3JrFmGWuXy4k9eDD3FB3wwnZV5+LpoKj/XD7EN/GhO8R3Tx
	 sjE7+YFT5FdXCC/Me47xMMagl9WlUHTy15fSYQL0T+E2QjqG+tim99OmVUIt/7Ne8m
	 yf/2kZEUdFc5Q==
Message-ID: <sashiko-outbox-239107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] mm: don't leak PFNs of CoW PFNMAP mappings to user
 space
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>
Cc: linux-perf-users@vger.kernel.org, selinux@vger.kernel.org
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:37:18 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-cow_pfnmap=
_pgoff-v1-0-ad3733299f24@kernel.org
