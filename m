Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390885;
	b=aP6r83U2HtlptcbyL86hEuYOqH8IYSJ/xToXqN3UEmM9qXt3c0MF7AfEMB6JsRdPJyyw
	 vNavyPOUd71xy9c10BOK8u8DoCgWmXPGEMtQuBOIU4Wv/3Tmyx0Q+qfgpqenFGgCbLlXY
	 gzWzQ5zSc/fFUiLwv+1tZjFsC+HVX50sUR5MnMHjRXbrsOb1Fs6JxzgpC2w6bncgkDg47
	 kaQaHqrZQx1FsW6KwCBssQyxjZX2kSERGt9ETu6CZkUVcE3jzDrC8hhLoCFRqs7m5hGRX
	 hDrniaWidrAVrip7l0Kw+amPi7AzrsowEpiBJhv0JF4EpN1ixwEQFvEm96QAh4YDdIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390885;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9AAo3ciqtrRuwc2jW86Ce/5vDF/vxVjVCVIIdjq/N4c=;
	b=YMdRrsIDSxeFGMCE/64yHL44Pr/J605yn18ljuRxaBC9WpC/096+exzKi1Dc6kPJPvvh
	 A24YJPchQq9xuptIE9i7lKyNbkG88mSWcLL82xI4xTcOfKxf6U51cBxFdrdoR4ix+JQm8
	 fDlIaGjr0dJxxZB/4854uy3aX/tQKzgyu3KHFsvXZvfiW1cNMCvvZINj1qZVwwOM5Cyvg
	 gAH/IommUhXurH4YcOi6Oe2V5hu531PZphiNBfOLf7iltvcKttIPkttmSqpG5wPPkn5DT
	 sE+zKUJwCD/uh85ln3pu/3H9UE+YYGixapfIOo/biO2RkftS1ePI8FAIvscGOCWQhig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYUNLz4I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63AD606A32D;
	Fri,  4 Dec 2026 13:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYUNLz4I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 455441F00931;
	Fri,  4 Dec 2026 13:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796390885;
	bh=9AAo3ciqtrRuwc2jW86Ce/5vDF/vxVjVCVIIdjq/N4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XYUNLz4I0kWxzdA9eEquZiXN7/5VnUtCBoKYwJWYaXssWbWxhoWPMHlCb0v5Ry2TG
	 ZAhYJPmqzkeHaqc3TLuCd8QI162Wrz8SiHmwWep3xegk7w90Q6WJFyBhcWyZyQFhWv
	 Pe6dVj6TjMA80cByOv7w+kvXalGb0I0tmGdv/+R1SNmDeJcz4uYI/F7WAw1/rU5V2A
	 lmyclgR2dA2cIxxda8i1C2lubqPw75zR/+kXKMLKBL+StW1SkwA6oCUE4Fe35kz2dl
	 GRT1P4dVzutYvVDHifocXyj+81es5lKS6ZxgnSyAQSDRtPuelhE8Ee7OgE+Upm0Bpx
	 SOBSuY6BCMzvg==
Date: Fri, 4 Dec 2026 13:27:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, 
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 2/2] mm/memory: store the PFN of CoW PFNMAP mappings
 in the anon page offset
Message-ID: <axK_vSfKpeyLaVvX@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-2-2e06735c100d@kernel.org>
 <sashiko-outbox-249809@kernel.org>
 <c48802aa-fd04-4d5b-8e8c-b963940f9f66@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c48802aa-fd04-4d5b-8e8c-b963940f9f66@kernel.org>

On Fri, Dec 04, 2026 at 02:05:07PM +0100, David Hildenbrand (Arm) wrote:
> On 12/4/26 13:34, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Low] mm: vma_cow_pfnmap_pfn() calls linear_anon_page_index() when
> >   vm_ops is NULL
> > --
> >
> > commit d7059d46ab28e030b7a6940fa6aec3969604cdc8
> > Author: David Hildenbrand (Arm) <david@kernel.org>
> >
> > mm/memory: store the PFN of CoW PFNMAP mappings in the anon page offset
> >
> > This commit stores the base PFN of CoW VM_PFNMAP mappings in the VMA's
> > anonymous page offset instead of vma->vm_pgoff, avoiding leaking physical
> > addresses to user space.  It updates __vm_normal_page() and
> > remap_pfn_range() accordingly, and keeps copy_vma() from resetting the
> > anonymous page offset on non-mm-managed VMAs.
> >
> >> diff --git a/mm/memory.c b/mm/memory.c
> >> index 90fc7c3951247..d11074b461e14 100644
> >> --- a/mm/memory.c
> >> +++ b/mm/memory.c
> >> @@ -649,6 +649,30 @@ static void print_bad_pte(struct vm_area_struct *vma, unsigned long addr,
> > [ ... ]
> >> +static inline unsigned long vma_cow_pfnmap_pfn(const struct vm_area_struct *vma,
> >> +		unsigned long addr)
> >> +{
> >> +	VM_WARN_ON_ONCE(!vma_test(vma, VMA_PFNMAP_BIT));
> >> +	VM_WARN_ON_ONCE(!vma_is_cow_mapping(vma));
> >> +
> >> +	return linear_anon_page_index(vma, addr);
> >> +}
> >
> > [Severity: Low]
> > Can linear_anon_page_index() trigger a spurious VM_WARN_ON_ONCE() here when
> > vma->vm_ops is temporarily NULL during an in-flight f_op->mmap() failure?
> >
> > Legacy f_op->mmap() paths like drm_gem_shmem_mmap() clear vma->vm_ops on
> > imported dma-bufs and call dma_buf_mmap() -> system_heap_mmap() ->
> > remap_pfn_range().  If remap_pfn_range_notrack() fails partway through a
> > CoW mapping, zap_vma_range() runs before mmap_file() sets vma_dummy_vm_ops.
> >
> > On architectures without CONFIG_ARCH_HAS_PTE_SPECIAL and with
> > CONFIG_DEBUG_VM enabled, zap_vma_range() reaches vma_cow_pfnmap_pfn() while
> > vma_is_anonymous(vma) is still true and anon_pgoff (the PFN) differs from
> > linear_page_index(vma, addr), firing the warning in linear_anon_page_index().
> >
> > Since vma_cow_pfnmap_pfn() already asserts vma_is_cow_mapping(vma), calling
> > __linear_anon_page_index(vma, addr) directly would avoid this warning.
> >
>
> Apparently this can happen when the stars align. Not sure if we care.
>
> @Lorenzo, should I just use __linear_anon_page_index here?

Yeah that's fine maybe just add a comment to say /* Once in a blue moon < blah
blah what the AI said > */ or what not to explain why.

>
> --
> Cheers,
>
> David

--
Cheers, Lorenzo
