Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389517;
	b=BC6SoF9pEunxn4gbkNgl1tq5u+j/FUd6iMw5dQ9X+flEgw2t1n6KL2ZxZlgTR6J+7Wbb
	 fUa5Gfjr2uTV9WOhtL00lpPTCBc0xdAFMq1JQ9+NtNHXsDFV7kKc03DeAZFRjsjqUMdXI
	 awNxVhPWSTKlBLPXD34Mipf6H5OjeH6ADeQNGg/nfBmvObRHJLLCxa2XsNIwwx/SJao6s
	 YirdlFqqg2cZLxwPY10Er4LQoFjGgq0jQ+NEgG9aOAI75Zg0E+YzRDNPGfiNTvXFIL1np
	 iYMmuTUevex/vxXDqA004NCIB8u0EMcpUoP4rwkiuaj50c0q3OqK46kZ41OuyNvPc6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389517;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QR4d+RvYH4fJ7PZiuQRNOmkJxF1PCf/7WxNzC4jX0i4=;
	b=HCycq3D0Azb5wVDkh+Fwityk4Auq9Xiq0NQg0gF40rbim67yzgcHpQwxQrtUNFoREcPU
	 ZfFGOmg37POqDQwgSvw3VS+I2qQGI611vEICdIbRXRMfnfBrmD39Vcx55qXWZnjgyya6/
	 s7N1KDF0A3jwy/ESazMGFlJRQ0U/kw96ssCizy+lEvDH7WoVH+PVmgPfwdq5/3q5KmwS3
	 44DHcPsYfePP+M+1Kvqd48xoCZZxfr3lVheaOQc78HQBkvBXgxzZojZMhGHVqsB5uEjgP
	 mXGxN7J+Ezkn/h3i5kOzwBDbnND+A/CqmZouF88WN6zj0H0L7rThsc4xu2gPUX5JMvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp6gzVG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8342606A322;
	Fri,  4 Dec 2026 13:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kp6gzVG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 808731F000CE;
	Fri,  4 Dec 2026 13:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389517;
	bh=QR4d+RvYH4fJ7PZiuQRNOmkJxF1PCf/7WxNzC4jX0i4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Kp6gzVG8GI2D4kYaMp6YshhOW20LrpodT+WJz70aW6R3l6K3QvvqCwYAh4EdPpQE6
	 moXkCAdMObvBkBt8U54eaINhmPOBusk7QQ1TlssGwTf6AU/EV9wvp4UayBOAw4IW1+
	 KCrbXSSkK7rlyzp4NXXJU4RGNP5V0DUBubvO0WYKRWGn7ijdfjoQYkynjYBYebXUWx
	 z59BevJVeqBLntX7wT5P6KvKfWycgUDla5yavcbTwxeStUsG/xgt24sSyBtJhPO+MN
	 UMGumiCRrkt8O7SZk7HCq+FLlj8BWFxQoIqXyOqIn2mrO+KeWOgE4XCIYsSXZOqz3f
	 1qF98eWnyMmNw==
Message-ID: <c48802aa-fd04-4d5b-8e8c-b963940f9f66@kernel.org>
Date: Fri, 4 Dec 2026 14:05:07 +0100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings in
 the anon page offset
To: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>,
 Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Oleg Nesterov <oleg@redhat.com>, Andrii Nakryiko <andrii@kernel.org>,
 Nicolas Pitre <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Paul Moore <paul@paul-moore.com>
Cc: Chris Mason <mason@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
 <sashiko-outbox-249809@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <sashiko-outbox-249809@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 13:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: vma_cow_pfnmap_pfn() calls linear_anon_page_index() when
>   vm_ops is NULL
> --
> 
> commit d7059d46ab28e030b7a6940fa6aec3969604cdc8
> Author: David Hildenbrand (Arm) <david@kernel.org>
> 
> mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset
> 
> This commit stores the base PFN of CoW VM_PFNMAP mappings in the VMA's
> anonymous page offset instead of vma->vm_pgoff, avoiding leaking physical
> addresses to user space.  It updates __vm_normal_page() and
> remap_pfn_range() accordingly, and keeps copy_vma() from resetting the
> anonymous page offset on non-mm-managed VMAs.
> 
>> diff --git a/mm/memory.c b/mm/memory.c
>> index 90fc7c3951247..d11074b461e14 100644
>> --- a/mm/memory.c
>> +++ b/mm/memory.c
>> @@ -649,6 +649,30 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
> [ ... ]
>> +static inline unsigned long vma_cow_pfnmap_pfn(const struct vm_area_struct *vma,
>> +		unsigned long addr)
>> +{
>> +	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
>> +	VM_WARN_ON_ONCE(!vma_is_cow_mapping(vma));
>> +
>> +	return linear_anon_page_index(vma, addr);
>> +}
> 
> [Severity: Low]
> Can linear_anon_page_index() trigger a spurious VM_WARN_ON_ONCE() here when
> vma->vm_ops is temporarily NULL during an in-flight f_op->mmap() failure?
> 
> Legacy f_op->mmap() paths like drm_gem_shmem_mmap() clear vma->vm_ops on
> imported dma-bufs and call dma_buf_mmap() -> system_heap_mmap() ->
> remap_pfn_range().  If remap_pfn_range_notrack() fails partway through a
> CoW mapping, zap_vma_range() runs before mmap_file() sets vma_dummy_vm_ops.
> 
> On architectures without CONFIG_ARCH_HAS_PTE_SPECIAL and with
> CONFIG_DEBUG_VM enabled, zap_vma_range() reaches vma_cow_pfnmap_pfn() while
> vma_is_anonymous(vma) is still true and anon_pgoff (the PFN) differs from
> linear_page_index(vma, addr), firing the warning in linear_anon_page_index().
> 
> Since vma_cow_pfnmap_pfn() already asserts vma_is_cow_mapping(vma), calling
> __linear_anon_page_index(vma, addr) directly would avoid this warning.
> 

Apparently this can happen when the stars align. Not sure if we care.

@Lorenzo, should I just use __linear_anon_page_index here?

-- 
Cheers,

David
