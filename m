Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836423;
	b=VFXoEkh0Lz5+LRmKkFkciWkdB2d7WG89jKOfGAcBlUPL2ohrR9ofcxvdkOV4SX8RlJ/z
	 h6oMsk+1SpglegFZf5GbSSzIy/91xdxWv7HPbpgS0CRfAn7ORwdHt21BuAbUPnLI+D+Q2
	 DzkbwcgIGMgGd3RloCaVP/QEsvtOI9TRQqaqmfKpfoeLUEICU+IPTbRN/TmJ8kPbcOwhM
	 hYY+iL6lOyAf5V4FPTsvRSsuBA0MO47Ow4HMzJhmcB8F2Ui2pGwrXsu7rj4Rotd4IauJV
	 J5f/t+9h9dDShnc87+DstnTUk6vuzpYgDKSFvuGFc43hC2Q18dpuue31lrL0dQUa02A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836423;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wkmTmViChivNWc9Tyy4VeEQrJ0iGLXws4Clt30/QKx0=;
	b=GAcQjMGUGanei7iaLwsPZ79wb7RFpqoCQay5qFyRHEVQ/v2jSGbts0mB0kIWLkXAmdhX
	 0Ex2NvyVnYs6CPOncHHifZQIIEKy6WKMKHBbhqAsz6FrDxO1xBKRMVVGLek+NWCb1sIaQ
	 sGFzOjgpM7DlB2A+ahwrSgU+aOatq7cPIFCf6UBBtT7CwI2ayYavRuGv53QYS/xOTk+7S
	 5Z/0yNEkoJQ8tlmnqAhKfLamvPzYYRGPOZiFIu8Asvj6znmNfBFbNXoQ/gvBLLuYoOj7G
	 PVg8rNSqRdpfqc+NhwwhsxA4p87or6JnXoZtPNn/mhlAPqTgQrwqgL3yRW+MaFXWfVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m641Zcg9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E434606A31D;
	Wed,  9 Dec 2026 17:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m641Zcg9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C6071F0092B;
	Wed,  9 Dec 2026 17:13:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836423;
	bh=wkmTmViChivNWc9Tyy4VeEQrJ0iGLXws4Clt30/QKx0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m641Zcg9XI4NFZH6o8Yw/cQUPLFd72Q8b7ql6uqiYVstWyCsAMsnOsmda60Ipbdd9
	 O6Tfz4oTKg6YF+CGsdXZ9NPDY+7kHRcSjNUYj9HU7F561w0w8/PcKKbCze4epIpqVi
	 N6nIABE9tQrBlymNjVo8D1RNBVOMzvqNLbYxY98zROqZBS+WQgCaogEDXmmp6pg4kl
	 KjXt26dCuahCmHeKqyauB1Uw6/6w14JxLpA/Sl8rDWpoXXdYPceLDcB//vxxwQzJEr
	 u1Cxc9jzNhRDM3ovIX54jS7LDPbmQh7CPdr/gZBYpN5cbirkX6m4p7N2UXKA3/0/Yh
	 x2DHEfhM5HVRg==
Date: Wed, 9 Dec 2026 18:13:38 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 13/26] apparmor: revalidate inherited files before
 taking exec_update_lock
Message-ID: <20261209-obergeschoss-verheddern-altgedienten-35c879589291@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-13-c581732d7247@kernel.org>
 <sashiko-outbox-259046@kernel.org>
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
In-Reply-To: <sashiko-outbox-259046@kernel.org>

On Wed, Dec 09, 2026 at 03:27:28PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can closing inherited fds in apparmor_bprm_revalidate_files() before
> calling aa_revalidate_tty() cause no_tty() to be skipped for an
> unauthorized controlling pty slave?

Same as for SELinux. revalidate_tty() has the same check on mainline.
