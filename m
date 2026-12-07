Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682120;
	b=XZvmXkhq6q2ETzQ8sUZ/2XPZ9+vnXt+yFStGa+/2VWC7RjGyQlw9Ze53rTSJWPTu2HLE
	 SBXA1ek/KGZDZ/5fDU3LUsgpRqePENAJcD0PKBFIdGDIDAcRljPlIuCVtaGqIqYIx1bXB
	 vunvCLdwSTkcpLs2IQm8GSfsq5LlzlyKjEUbGoSord6BzQKEptiTTNP2WURdueQDgcR2f
	 ZgqV0Aunwoyww9a0YBL6TzsCajZdcb7/BhMzITV4U3NYuW9d8qUA21JdttH3IISlbpIOZ
	 7tCAfu6KDX/AiYKk+41pSE91nTm0HtOkB0bxX5MlBe4AAKP9ub4D4EXpisC8Q4hX/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682120;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1EIvQfC79eXEc1uK7bhxDX4zKs5Ne3/FvqQZLjSQKqg=;
	b=VL/F1ZeAFi0V0jVlFxU+r9/JhNRRZLrpbwaZTVcriz9pTypTYKka9I8YXo7mBnPi7sC4
	 4bKc1sCoiTfJZ52YT50mIlf3Ej1DyxOAEXLEpEA42oS7UbPECn0SeMgKF5hleGoydZ9Ui
	 P1BM6qNvVxyklR+EOYBnxzJNnOAhdTilInI5cwEsgS4XRTX9RNt/oO1wUPmjmfDc4NLc2
	 7CKP5uSEtoFQuV5mIiQnXQ0Y8v49KW/d3t1ET5dImS4y4+dUpI6zyHbjf9oKZ+f1q50Lq
	 uD41gmV2jApIhjgUorDMOHiO1C7hEKMfN1v4CfwrulbcurEXbVGmi458QNs3s8opk7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyyRGZET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5FA606A336;
	Mon,  7 Dec 2026 22:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyyRGZET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 549041F00936;
	Mon,  7 Dec 2026 22:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682120;
	bh=1EIvQfC79eXEc1uK7bhxDX4zKs5Ne3/FvqQZLjSQKqg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=nyyRGZET0tL9qvNiQXj8zcPqT7CSGgJrwyBdKmcQpIKa6adQ8s87VmaxxfC6HCMaK
	 oUwl2xB4KGVVx/zK0a7xVIBOg2dDmbypoLKq4ZweKgXgkgCxhyrdq8yksQaXU9WnQo
	 94dMiyT6s7KQwJRHqG1Vk8m7YF66mzVhX0ssMtMuOBcAq3p73oaxmfZijCeHTNBkA3
	 D69RsU/cZmCO8bWZBtwX4YpfNUDuNRyp2uAJ1RzVFx/xdEtSiiJ98IO9pCH/fW2+1g
	 OVGGHIckwOk7lwFc3PesGhaslD3Uag/snxVjtaDZqfQN75mTdtnan7Up/WpRBLUhP2
	 jQ+EwIPiZNG4g==
Message-ID: <sashiko-outbox-255273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org, selinux@vger.kernel.org
In-Reply-To: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:21:59 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 20-patch series:

- Patch 1: no issues found.
- Patch 2 ("module: Introduce ksys_finit_module()"): 3 potential issues
  (2 Medium, 1 Low)
- Patch 3 ("fs: Introduce the Integrity Digest Cache"): 3 potential
  issues (1 Medium, 2 Low)
- Patch 4 ("digest_cache: Add nesting mechanism"): 1 potential issue (1
  Medium)
- Patch 5 ("digest_cache: Create digest caches"): 2 potential issues (2
  Medium)
- Patch 6 ("digest_cache: Initialize digest caches"): 1 potential issue
  (1 Low)
- Patch 7 ("digest_cache: Add sysfs interface"): 5 potential issues (2
  Medium, 3 Low)
- Patch 8 ("digest_cache: Add hash tables and operations"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 9 ("digest_cache: Allow registration of digest list parsers"): 6
  potential issues (1 High, 3 Medium, 2 Low)
- Patch 10 ("digest_cache: Parse tlv digest lists"): 4 potential issues
  (2 Medium, 2 Low)
- Patch 11 ("digest_cache: Populate the digest cache from a diges..."):
  6 potential issues (1 High, 4 Medium, 1 Low)
- Patch 12 ("digest_cache: Add management of verification data"): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 13 ("digest_cache: Add support for directories"): 9 potential
  issues (1 High, 6 Medium, 2 Low)
- Patch 14 ("digest_cache: Optimize digest lookup for directory d..."):
  6 potential issues (4 Medium, 2 Low)
- Patch 15 ("digest_cache: Prefetch digest lists if requested"): 9
  potential issues (1 High, 7 Medium, 1 Low)
- Patch 16 ("digest_cache: Reset digest cache on file/directory c..."):
  13 potential issues (2 High, 8 Medium, 3 Low)
- Patch 17 ("digest_cache: Track digest lookup results"): 6 potential
  issues (1 High, 2 Medium, 3 Low)
- Patch 18 ("selftests/digest_cache: Add kernel module for selftests"):
  10 potential issues (5 Medium, 5 Low)
- Patch 19 ("selftests/digest_cache: Add selftests for the Integr..."):
  10 potential issues (7 Medium, 3 Low)
- Patch 20 ("docs: Add documentation and admin guide of the Integ..."):
  3 potential issues (3 Low)

Detailed reviews have been sent as separate replies to patches 2-20.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com
