Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941818;
	b=2CvDQDf1YeERmhMBBQzIo3NNRmZV7XOJV7bI6uiQyJ4CIBKzUi9AHFwq1lIPxNbPsLLo
	 7B63/HTJvETOGW4mviuZPzqSWIk9fervKTMV+9qgZtXxADN66GU99aAqXQwR6u3yoxJ+W
	 lEeiYF1CEniqmJrlz1TpADKH67CXNCL4xNQHGR+pfhkBfRJWF0oO7x0A6WFQXy2d8M1iv
	 Td4o1LPKySLb+sdcEdINaI8w9uMopfDrHbqOSGmS4ETR3yPq6H1g+mGlg7tdZAr/N3IiU
	 2tJYzdYIr641ZdK9Y355m+Aa+XrgJ8TLNrZtxinB9pIa+bIhQSFAFWzDX5wLKb3jexw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/Su1Whctkcp4VAvAdr1UJQM9fTbyC+6S8R2B4jvfkaM=;
	b=EzeSvq6hn2+IXfDuWcUUFZ2qMrgxZqR1EVReQ9sj3rBkfTMafQ4BEpe0WTfP4JIOkyfT
	 56hS4dpkqCzs/IEh2PVpENHp0bPX3v2paWAJ3rFWiUfm+k26FuOiQTFj+c1QGJec1r5Ba
	 ruEbcchrV8DleJM8tydMbZAsI1aKq9QHydXGFdmmOsJfPRernyeYNPnXCy7DqMlZcoKTI
	 1YtaNnl4lFR5AQFSAwQDy6EM+9m0LF2MYdK4woClNqnQAXV/jaKl9NAREwiWnRFt3c2nl
	 2fIEZaKyKXMUYe/n+nWONRIEiqLnRU8PAJnMD31PamZkiKxLkRupBW+s4jxI+08+MBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BgqG/+zt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E77606A31D;
	Thu, 10 Dec 2026 22:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BgqG/+zt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58DB11F0092B;
	Thu, 10 Dec 2026 22:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796941818;
	bh=/Su1Whctkcp4VAvAdr1UJQM9fTbyC+6S8R2B4jvfkaM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BgqG/+ztWhwlgxZvFbuY/MKNDBfKU7jUbfw+cxy+i2U8gtXZsBF/w5GC/2XeQTlyp
	 3bgxRSs42Db4S14cK3/oNnX2sGl84M5wWKvjtjYJvm7OsQQlKcF4h2Ditw5tZb9QCG
	 7RdOE1rQpRCRscwoc5zt1qF8r7IZJ8FTRDFxuQ2KpSuiCUYCRhyOdmneqSieR9Z4/7
	 Ka6abR1/aHLF9nFFB0eyl8T4eTtjVo29cpUaKR/MIErnTcgp8Bsokz+iCE4OKnzQSW
	 w+T2opD5j8ugkSycPhGFMZfu98+fgaATbDULkCSWGkdhBZr+Kp+F245KWYF2L/cQ72
	 aio2IZXCJizPQ==
Date: Thu, 10 Dec 2026 23:30:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: james@jamessawyer.co.uk, Paul Moore <paul@paul-moore.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Ondrej Mosnacek <omosnacek@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>, selinux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] selinux: take the inode reference before unlisting it
 in sb_finish_set_opts()
Message-ID: <20261210-sehnen-stollen-sabotieren-859816e4e797@brauner>
References: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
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
In-Reply-To: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>

On Wed, Dec 09, 2026 at 02:27:57PM +0000, James Sawyer via B4 Relay wrote:
> +		inode = igrab(isec->inode);
> +		list_del_init_careful(&isec->list);
>  		spin_unlock(&sbsec->isec_lock);

Looks fine. That's effectively the same pattern as the s_inode_list_lock
walks, e.g., drop_pagecache_sb(). Afaict. nothing takes isec_lock under
i_lock.

Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>

-- 
