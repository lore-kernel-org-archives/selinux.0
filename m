Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962430;
	b=AOaTSqU1pACldk2WdzmYsEL/c/2A6eulj9ZHw4ZNmz5c2MBp4PWgPfd+8X4DvKnUVBqO
	 CRx7WTR2dqmauq+9JV8SufOZFOlXGidT8SNG1fH0vnhTijx2cwOgqSD8jV0/oQO8vnnnh
	 i07Q5lGnMTtVPMXXrFnbUKdPuHZWZ4sMdSCUG5qjpElu52DtQPb8uVxIAx/SH+okmJoyl
	 WsVw6ong2uqE5xP4lsBWqAZN78bnfpoRTb7g9DeXxiM87aKlf4+V1zNUnm+fNKaIWcxA/
	 hAYDEY8sjQnSOLYcrJcUe2ceTK6trQNN50wRhVne3kCZfXkz6uBcJ3aR+Bv5lMkUv3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962430;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=pZZ1jaAeaKUH9FOt3CB1deEuzbw/CL3D76JmMQMMdws=;
	b=K9kxmBTU157wH3vUXmOuP2PqAW1ZJ3yiYUuWeWW2EHjopYu0CJDivAEcjhk89n+Rw2ra
	 WERrR7fqCCyFkhx41Z2OnV8UuEy+Pt+ts7+ypxkGBBr/VEi1+Xb3tsn4zk8RmEWFRkYlm
	 dALC9wc00K/t37GINIQyifEyUSs2p3va23uH1Jiv+yZx2slAWsweBSZYAcWG5KY5UvYPc
	 J78Y63mLs86ulqaiva9yUlUQMWKAAqUdoWzCykYPcnrRG+VaGW/81WVSSVYS23OXE8tje
	 rFoB9XYPbkAuxecPIsUf7CgcvWzC7imgWTbw5PD7vyQLu6nezjJUBba6KHzrOXwM41w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8q7H0Lq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA201606A33E;
	Tue, 22 Dec 2026 18:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y8q7H0Lq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68811F000DC;
	Tue, 22 Dec 2026 18:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962430;
	bh=pZZ1jaAeaKUH9FOt3CB1deEuzbw/CL3D76JmMQMMdws=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=Y8q7H0LqqwsLEuBn/OJl4iq/G3Pqblw53CAMZ+3R54Ts2LKRq8MfuwwU8IV3VIteg
	 4wmHKVJIvdF0HhJAKGZr86VVguC4T8AlPlX6LyvbPG0LNTM5CbMNumOpAYHanAeDIB
	 B8D4YdGA2vDfF5Ui34qpBWus5+lB0XrIRgZgdaItu5dhbxmJ4FyRpxO+weGYdhDrAH
	 9/2qgguS1kqdHuoaP2PZF4fZwXcSimA19DCH2Dt8YZoW1Ddaz42fr/nBWJPCbtWxoG
	 /WcGnFNcqWp0fNRaM6DIInb5GjkTFRhOaus3Aprm4VE/uCrKTFmRhAt4TTqAqLh2oQ
	 SAMx7T9U+XRTg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACA3A3808236;
	Tue, 22 Dec 2026 18:00:30 +0000 (UTC)
Subject: Re: [GIT PULL] selinux/selinux-pr-20261217
From: pr-tracker-bot@kernel.org
In-Reply-To: <cf086648803c0bd5a7bdb6c72b081913@paul-moore.com>
References: <cf086648803c0bd5a7bdb6c72b081913@paul-moore.com>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <cf086648803c0bd5a7bdb6c72b081913@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261217
X-PR-Tracked-Commit-Id: b7bad68a659dea2882d310d48961643f5e8d6c73
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 097b6279d85f515c0ae283e5a9843c9fa4e074f8
Message-Id: <179796242942.1050280.10445099476668850595.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:00:29 +0000
To: Paul Moore <paul@paul-moore.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 00:30:57 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261217

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/097b6279d85f515c0ae283e5a9843c9fa4e074f8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
