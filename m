Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031845;
	b=UGBMtz8mI5umzJBrIZpCQd8ERXS8m0/SfmBA5W0pIzSXqnleWmDOTfRyEi8TkLkWxDms
	 1UZQ2ArO33sADh4gOQg+7okLKzkPpXNXYik95iFVa5DvEfOAPS1IJENwnV6cyHcsXISj1
	 YdZtfKUMJ6KQZ7eKekvnPNOlY9e5oPvqVOyWR3MXMAOo7tdo0lmUAvxX7WJ4eOGX/aO8y
	 ePZEV8+U6qhQZ8k6Q0G84ej6EytuZQau3eDl2puw+5UdOmsToFnNuF5mFZJX+81AkaxUR
	 5/dku8r/SIOF7XKldjI0ry1uIVTh3hW35yK7+S06Vn4nO6y3yZLuKHxYfiiIqdDaFlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031845;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=CvBxZUiPPtCw8fPiecFKGM3yydwkLlIP9LwzhTfIkrA=;
	b=XXFxK3kHAMYMjeOfVVliWf0ovv62h/+y+xSx76o/bjLNVaSFPu2DUPHpwlDRKdl6rach
	 pVzrrXcqRgg5yvNjJMiMVz6Z7o5EviImQPpY0+OB5POtEEvN9TrIdBf3Pz3S/G5RJspn+
	 oxuD8Yq4uBGXk00fEXcXlZTcGwBcJFqdJLvhayllUvG4aEOCChj4ZXMejNoMs5VFXJOob
	 rkqvdVXYRro5P0rOPW0BwU1D/BtI9Jnt6Pju4Hg4wwb2xP+qn9FsA5W7xp50nhGZOcPkH
	 +/sPPTfxYI32JulASnPd18ZFyuI9iCcRZDIk/TyB6xd09DIvePI1H6ALDEcTqdcVElA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npu9BJmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDFD606A327;
	Fri, 11 Dec 2026 23:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npu9BJmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A421F01562;
	Fri, 11 Dec 2026 23:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031845;
	bh=CvBxZUiPPtCw8fPiecFKGM3yydwkLlIP9LwzhTfIkrA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=npu9BJmH8pzsGW7hzhapaSQ4BRur6V1yqL3ok6ossmYyeYq+QAYaVeJY39co0JwyZ
	 USJ+6T1vOmKQBqLpVpmLoDHMojHlLBiAOGNu1ZmADXFsR9CpqAqp2buZQBh9p3U0Xn
	 mUN2JglnMSkc6c3FiHuZPfHpUabVkO+C17RlpFcbOYfMbHUlpft0s1B20LKjQYv5NB
	 RLLaRCJX33m05PHZ7mf9LV2YOWrK+i8QDEEU4Wlb9awrLqnyqoD+FKmWHSVb6DI+2P
	 R6VGcpGLVCYTM60HYQuW3QLxLE8jmmByDOWZYvIIa+cmozoHuL8KiSjJAsG2wQAjcz
	 2M5Dj6IpEhdKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 599F43808236;
	Fri, 11 Dec 2026 23:30:45 +0000 (UTC)
Subject: Re: [GIT PULL] selinux/selinux-pr-20261211
From: pr-tracker-bot@kernel.org
In-Reply-To: <dbbda2dc395444b9d61ce9743eac7dc4@paul-moore.com>
References: <dbbda2dc395444b9d61ce9743eac7dc4@paul-moore.com>
X-PR-Tracked-List-Id: <linux-security-module.vger.kernel.org>
X-PR-Tracked-Message-Id: <dbbda2dc395444b9d61ce9743eac7dc4@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261211
X-PR-Tracked-Commit-Id: 8dfe78633ca298f3917c927019fbdd0d6381d431
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9c5f627889ddf7b06431fb8ab99e35749466b193
Message-Id: <179703184400.1012652.8537381825044918297.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 23:30:44 +0000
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

The pull request you sent on Fri, 11 Dec 2026 17:25:24 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261211

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9c5f627889ddf7b06431fb8ab99e35749466b193

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
