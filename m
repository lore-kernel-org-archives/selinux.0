Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836479;
	b=K+qL1IQH/fTuYQ/7adWT2c1lL3ndzPGtjNc+9Xqvfw+lm3z5y++R9dK+asQ3OBb0mrDa
	 VZaWfcvRymOvG0+h+nXdrr3l7F4rmMOwfpgeu41Feau3wgzZZbX01uFi5zBUmPcOkw7Mr
	 j7nMWop/UPC0H7eCkpgFCVNu97lpaJfwuPKSA0aZVGThxY7lVzZpE09+e4RwUdBb5IFEm
	 5FOf8jJyY+7p5ybiAgY7F4ssOxqSId55Lw8mzwcD8K513Nh/Q05otIVD221z53Wp+QfPi
	 76Y7ZcolWcent0GNEioYxkS24AfDpfaXr2Rvdh7jTiNc7ypVdPP6k6NW3/QRcRcj11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836479;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c2gsO/6dEqc+IYw6WdNcVOMWf9lWAR3x1SCyuZDCPFo=;
	b=R9IsjuxaEBN1TPpSVs2HcUtv3LqO0ccnqGHGV3pupXtjMyigbINAi+woLTPsR6iIVteu
	 dpupw+ZBIqQjwBLEU2IUovlHs3+r2WH6EpQoWoJcaBomp8RUbO22zKTsUQ7bz/tzDT6m0
	 uFbW3h0irJNGdJdRU6UyCVWitXWbeClj43Jb+ty8chUPODG0uqIUYE/NVJeC5uZdeZ2hL
	 Jj9uRQPn1XmbnsBSCOgi29dQfN9uvC37YQ9Gbf3LwelFt/UAI1OQjz86kd6B+ROhICcJy
	 k3IdfXsNMIe6oe+l3ejz8cboevy1FbQyOaZp/5JUfqih3gXEgdlIoddjpwsKbhpTFUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0IdbnZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F16606A32D;
	Wed,  9 Dec 2026 17:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o0IdbnZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B27A01F0092B;
	Wed,  9 Dec 2026 17:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836479;
	bh=c2gsO/6dEqc+IYw6WdNcVOMWf9lWAR3x1SCyuZDCPFo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o0IdbnZEs537smiTS0qNCV2fAR+wDjsy1HCRhGGmT26hOkAxHbTI0EFOn/3Yqczv3
	 0DQ8iZan1pPenOH0SDAtozN8v+L0SkYDCnrvhDFNbNGfwXwk0+BjE06PmRbp4Y0WaE
	 WDjWJCrrdHMzo31tQpoD65pL8LK/bBMkQr+4ABaZVQ3y58up2GT1DmY4guhbfTYaxC
	 /j1hX87GqAOO+lL8A3QWT+I3mpL61uSNyqjUMPLjZMQaop4flICxL7n61D3AIQXL3i
	 taw47nI8IM8B6gP4AlSxQEbGGyEqK2BoSmNkUE+wBPrvOZBDLN8vwipZWuy6udQOlR
	 357/bOAXshR0w==
Date: Wed, 9 Dec 2026 18:14:34 +0100
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Jann Horn <jannh@google.com>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, selinux@vger.kernel.org, 
	Kees Cook <kees@kernel.org>, linux-mm@kvack.org, linux-security-module@vger.kernel.org, 
	apparmor@lists.ubuntu.com, David Hildenbrand <david@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>
Subject: Re: [PATCH RFC v3 14/26] exec: drop exec_update_lock after the
 credentials are committed
Message-ID: <20261209-jetzt-anklagen-gesegelt-657067604465@brauner>
References: <20261209-work-exec-update_lock-v3-0-c581732d7247@kernel.org>
 <20261209-work-exec-update_lock-v3-14-c581732d7247@kernel.org>
 <sashiko-outbox-259049@kernel.org>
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
In-Reply-To: <sashiko-outbox-259049@kernel.org>

On Wed, Dec 09, 2026 at 03:30:29PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can dropping exec_update_lock before SET_PERSONALITY2() introduce an
> unmarked data race on x86-64 mm->context.flags?

That's a single bit.

> [Severity: Low]
> Does leaving me->mm->task_size = TASK_SIZE outside exec_update_lock
> introduce an unmarked data race with pagemap_read()?

Fixed.
