Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836507;
	b=heVqH2HryXrPJ+pKWB9Np4uxLgaPWx41lcTnu0qQi3i/XbR/HK3BSFyNaFtR76Z2hQJQ
	 lfyUXTCyb2ClH+TXqSlygmdMkmk/z+JQdMdNfJuznN8WlxHAdCCw0yOE2nhWX3r2jy7+g
	 Nz6n7Oxk/1adgAgP7x53rmVx9SbtvZ2Q+29TgPNpMYPIs9x0eKQkLI8OUZNfAHGfHWIRc
	 gbM9tTuv/9d22ju3WU11sLj0nd+9ZQQcwJ5YjFdSnrXp0NifVI6KnFPtuS/lbNYfoGHVg
	 ElnPg4YKvVxIa/N07OO7V2YYdvBhRtK7O75Lz+E+K75aTRQejq3mTU6LZvvPtpB2oIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836507;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bMYV3olLvTHhHG7kts0rpEglH8vlBNHzl8KB0kF/ZIo=;
	b=WBXTKY+SOYfjD81o2+tpUlDWZOPPF3lhYf+t1MGsN45MOij4oSVmJ/fzJn5i/RadDQUa
	 0FK7d8iuD+NKDL14YYyTIK1WbHjBSQo01UY09fW7PM1Oo5Fc8xO1n9dI4xYzS6ahQRvdg
	 yVEMrb6X5z005iy9O06X2zRI1ZFYyDlaD6EKyXzeXVKItemUz9jOkVDyt4PgXLgZ3Jx5F
	 G+WhRwXDL6LeZDTpn/2LfMdTdhlBsnIJCRg52qS1yNl9Wu3ikvZ11NmfXyZIJNVlFM88g
	 5wrptT1bGBKWSSDGcm3R3nl9DsvZbl88J5M2BPRvsq8vAuEdgIP3nu5T7q6hwO+kHwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaV8RG8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5343606A334;
	Wed,  9 Dec 2026 17:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaV8RG8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E421F0092B;
	Wed,  9 Dec 2026 17:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836507;
	bh=bMYV3olLvTHhHG7kts0rpEglH8vlBNHzl8KB0kF/ZIo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UaV8RG8wIgmdfLZLAsn1kJZpj6Ui7dZzb1CRc97xy+6nZY/w0xiMIjeUYL5XbUrrR
	 kZF3XZnUmykECd5rCEAJ3UwV8eIqgRVso36UB7ZbCShfcI1+915VsEoc5LfQdOOEpF
	 Mowo7UCdqHE2YTTV0m/D55spa917E2Hz2IYTdO+kbhE1BPauXbUhJ16qgnndHp5vo8
	 svta4/Nm6iszdbS0lPshtTDaifahChXg1hdFp1viXgT2P3a9BMOQ/d1i+Jkn60SWtH
	 8dB+Deo4JLIEAE+2tdnDBB57utdc+0O+vLAF1SQsAGM6dJht9erLh3M+ItWjz2N8+L
	 HBwV1u6JE6viw==
Date: Wed, 9 Dec 2026 18:15:02 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 17/26] selinux: detach the controlling terminal
 without exec_update_lock held
Message-ID: <20261209-seepferdchen-modular-villa-239058781bbb@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-17-c581732d7247@kernel.org>
 <sashiko-outbox-259034@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-259034@kernel.org>

On Wed, Dec 09, 2026 at 03:22:21PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can calling no_tty_detach() at the end of selinux_bprm_committed_creds()
> allow an unauthorized controlling tty to deliver signals that survive the
> PROCESS__SIGINH flush?

Moved up.
