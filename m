Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387664;
	b=K3UzZBKgK4bDVyr1FooggKU7LXMuPKnofyPnB0k+0mpENar9c8rLxHpaMR76PFbeLhPs
	 S77gpK90qeSMHprJAaA/sXHUb88dPWf4jKKvcfkUTp3DaH3YE2rQ/Qpop6FcEebUmDv34
	 GuKjuYV9h48UqJeP6yyIxq0dE4ONuGpHYXFEmDKS0aZ3Ap9O70dvhJW1zixLojVvwcdz1
	 ld7l4b6UjEwbVaFMyQ7GhreMJFTN3/Fo78fMVpaz9z2BMe5JH+FwM1YYJQYXJHVXpIkfK
	 cVF0Hl+Zo4UYCJU9x1uC0YUJAgIR5y4i+FTU3rw5CaV/E7T9pYEO2xXcep7LrBKM8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387664;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nHJrkUlmBCHq/x8bFYhEAjS7EatZsoXpFqlwpVd1ABY=;
	b=cXEJSRatQAVCb2Pg9Bwy9h1Nc+BoAysuefASnCV+KcpC6KHpxyKTvu8AYGtkDgWWZ++7
	 2ktime7NkzwOadfO08me0V4ujMwAq0s88ng8xP2OhSBYYNlRfBMlWa7OaFqC4tHWQpd02
	 tpKmp/xHP1krcxOM/dH/nqf+yJoWD4SXCGbD5+2esEpyXTal+nPWjN1RKHXiWHb5d9IXP
	 uZiTOdXR6VMlmgXZZ8P7WHg5fl3d2NdBjWEhphRScjRnc4xCs4SALuGljyqfEPuIrAzAc
	 H+rSXNJz1kvp9abXFCkZbVQmuERm8mGzw/sJEgWs7Nwj/lXa628EaDszlV6dspySxEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+RuzjjH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCF4606A322;
	Fri,  4 Dec 2026 12:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+RuzjjH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1502D1F000CE;
	Fri,  4 Dec 2026 12:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387664;
	bh=nHJrkUlmBCHq/x8bFYhEAjS7EatZsoXpFqlwpVd1ABY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j+RuzjjHncg2Iw0dyuoju2IBCegMCJahOsdJbDjQEQQwGE3fpcp/iCyTmot07k/pY
	 /YGDA8tOv+VymCgIsW4Ra0IT0UQSpHcvRNVvQSS+rqNw3UTNx0EAn2m76KzOJt/mPs
	 BQtGryBgx5XGvETKjLqIvgH4Lw7dIERCUVu6XNPEuI3RNSUkusiI0QbT9k4IbqYdjI
	 wLK0hr3THl3/alMPUoi+Gduh+EHc0bUMZANP6ADruyyVou9c/jS/R5GcB5t7I7m9so
	 Zp3XseS79ba6buuL4wZMlR0ezv5rx5JPMFFU6YJDHJRX5bHNHFm4mPrm8AFWXnPm7B
	 QR78SO6ve787A==
Message-ID: <sashiko-outbox-249809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings
 in the anon page offset
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>, "Arnaldo
 Carvalho de Melo" <acme@kernel.org>, "Namhyung Kim" <namhyung@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri
 Olsa" <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter" <adrian.hunter@intel.com>, "James
 Clark" <james.clark@linaro.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Andrii Nakryiko" <andrii@kernel.org>, "Nicolas
 Pitre" <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Jan Kara" <jack@suse.cz>, "Stephen Smalley" <stephen.smalley.work@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>
Cc: "Chris Mason" <mason@kernel.org>, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:34:22 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: vma_cow_pfnmap_pfn() calls linear_anon_page_index() when
  vm_ops is NULL
--

commit d7059d46ab28e030b7a6940fa6aec3969604cdc8
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset

This commit stores the base PFN of CoW VM_PFNMAP mappings in the VMA's
anonymous page offset instead of vma->vm_pgoff, avoiding leaking physical
addresses to user space.  It updates __vm_normal_page() and
remap_pfn_range() accordingly, and keeps copy_vma() from resetting the
anonymous page offset on non-mm-managed VMAs.

> diff --git a/mm/memory.c b/mm/memory.c
> index 90fc7c3951247..d11074b461e14 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -649,6 +649,30 @@ static void print_bad_pte(struct vm_area_struct *vma=
, unsigned long addr,
[ ... ]
> +static inline unsigned long vma_cow_pfnmap_pfn(const struct vm_area_stru=
ct *vma,
> +		unsigned long addr)
> +{
> +	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
> +	VM_WARN_ON_ONCE(!vma_is_cow_mapping(vma));
> +
> +	return linear_anon_page_index(vma, addr);
> +}

[Severity: Low]
Can linear_anon_page_index() trigger a spurious VM_WARN_ON_ONCE() here when
vma->vm_ops is temporarily NULL during an in-flight f_op->mmap() failure?

Legacy f_op->mmap() paths like drm_gem_shmem_mmap() clear vma->vm_ops on
imported dma-bufs and call dma_buf_mmap() -> system_heap_mmap() ->
remap_pfn_range().  If remap_pfn_range_notrack() fails partway through a
CoW mapping, zap_vma_range() runs before mmap_file() sets vma_dummy_vm_ops.

On architectures without CONFIG_ARCH_HAS_PTE_SPECIAL and with
CONFIG_DEBUG_VM enabled, zap_vma_range() reaches vma_cow_pfnmap_pfn() while
vma_is_anonymous(vma) is still true and anon_pgoff (the PFN) differs from
linear_page_index(vma, addr), firing the warning in linear_anon_page_index(=
).

Since vma_cow_pfnmap_pfn() already asserts vma_is_cow_mapping(vma), calling
__linear_anon_page_index(vma, addr) directly would avoid this warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-cow_pfnmap=
_pgoff-v2-0-2e06735c100d@kernel.org?part=3D2
