Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147974;
	b=BvTUBTIPqEm71PFg6rF+fxNHK/27JjumArGaTGHF/XFovMqHkVjFZKdEPM55hE4VcPcl
	 Uqd0BtbpzMGFuNvsFReEsF75zvVQKY2Nt4+TYlo0ayO2IzGzMCiyg2UWoTe5An6ODpHeA
	 NzBzpK/0f4/6WOXQ4tS/uST1RUaFRJ5/S2KhqrKskpzzbUu2XdmA6AhWvItLCoemRvT4w
	 nUScLgjMLoAvytfS4y8Sf2Djb7tBzEcJmU+VK0czMYijKa3HiCI10anqoTiFGfQA9+Bwr
	 kmDnv5L9FD/PNjQ6ma1hTO0QYSVCXFGI100T+QM03eCpMDGlq0CAjzmxor05Za1/iMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147974;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=FgC0eyH0zoeLjaKMvU8t1feq6/sVpiNzBzKSxjXRHOc=;
	b=0GydeieuNrFfDLQ4FNKn2Z8Tsgf9VdRzMiaqMblEddoh2f9jkEghReiTYDJpMkg9yTL3
	 Mxl5073amUnYYlGGiTWzuzxGWLltSIAN0NHhKp9ST0ZkmM8N5WoNuU/05CtqaZLrqqgWv
	 dnvRvTqHJa5oN2A/P5ioMgukpSGR37ekhfi0Vhjwvi3nces6UqCQ7wfCvuKTOVKsgWsfj
	 kX/riAO9rW3T0DehUZ73xL+ZiRULQTdVRHa06t4TSmPp8/arHRhcZiki+Z8/PhlG2kc0m
	 RU5N3oiVOeuVJJausW0ErjIzrfrazaWiF8dZslGcrzzrWl68RxiNjtTv5GHZXdHKavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDEXlqO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FAE606A31A;
	Tue,  1 Dec 2026 17:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDEXlqO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B75921F00893;
	Tue,  1 Dec 2026 17:59:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147973;
	bh=FgC0eyH0zoeLjaKMvU8t1feq6/sVpiNzBzKSxjXRHOc=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hDEXlqO1lC3ZlXcMP+MPbVnZY2aqgwmG48BFPCVe1BcC8XE/uh4Q4tpHdgA4KsryB
	 xqv4uFGJ6+x8Y/ODoUhBQIlHvi7p5tWZVICaC1tE4PcGe8E7bnJy/FHT+ymRVqQlda
	 CP39rfH7NgtyypusyhEYXmipm+K67z9umXLxqIYBqi2f1xccGrPqfzIQa2BYV5uG4q
	 ezQxvAsKmTpudyjsFlwe5pdsfXJMv2p47jBkTWZGXD/6vjEKOnrFyJoKgG2EQzRITv
	 6oFubLTfrmRZokNYELxQziJ3aXv3k1mGZmEjP+pJSOvtCYNK4qCqfNZaYfNsoJat0U
	 +GoA9b7YnOxxA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE84A380821E;
	Tue,  1 Dec 2026 17:59:33 +0000 (UTC)
Subject: Re: [GIT PULL] selinux/selinux-pr-20261130
From: pr-tracker-bot@kernel.org
In-Reply-To: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
References: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
X-PR-Tracked-List-Id: <selinux.vger.kernel.org>
X-PR-Tracked-Message-Id: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261130
X-PR-Tracked-Commit-Id: ccdf17db1bca87a0a8cce47d51a3cb21290b8536
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f3d1ce2b6ac3398b0fb33a58402f1ab20a95e0a9
Message-Id: <179614797229.911788.1605739114072222854.pr-tracker-bot@kernel.org>
Date: Tue, 01 Dec 2026 17:59:32 +0000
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

The pull request you sent on Mon, 30 Nov 2026 17:29:37 -0500:

> https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git tags/selinux-pr-20261130

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f3d1ce2b6ac3398b0fb33a58402f1ab20a95e0a9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
