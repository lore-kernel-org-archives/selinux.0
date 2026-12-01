Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085729;
	b=4Clae/P4YpY4pg9KPFN3N0dd8aO9O+iCc+uQ3K7/nM6SdMUsvsenOrVaQ6MOaQ3AbFwX
	 sVN7JthPzLo34RgO6XASYapPeTtPmLGvhhJOEcfGpInJ+7uL2K1HkkGi3PblkDzJ0SzT+
	 lvsEOV555MzzdR0ldM3lYQydyH/sz+pYzPCDGToOHy/gd51HjgUZfulpVzmvY3fP762jE
	 8mJqpQWKMokrNpfcDrciEIf+5KE0wj2+HBb+cdKOphtf8mrOprrFx/bXW9MhO0JrNFaW9
	 FfgAzKF06DzrB7qGxJskY0UMRBkc52/ZEoylW3AZNVSJ/r75/EG0NBMqb1qGcQD6vWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sVFffHcJ/C/+vDOd81scXJDAzJQ48hFuvTQHBNL8Hho=;
	b=stxBr8lB9+E2yPjOdr+SvjaqNA4SXuvR3qOyUn/DDVC+nbr2cudCM8oIRf/4DpiHfmbx
	 4PPmrBNP+kSjPpmwdwfD4ZYuCijJi6V3iaYhTlw+eEQgwcw4rHTZ8ab0BG5OlbubvxDEW
	 6t9XkmPkwyZh8fIwZ+Of+spq2rWoKC6URwnuUQ2HefwTmmeUCvC+dXpEINMphu8pLmomU
	 jLChsGHV3/qZ1fzHWpYOGsMrYdUaolpsmcqQ3p+eFPh13iXQmcv/NXMVVHPr8nWdomc1y
	 RdvjvFdmHFFjJyCcF0bs5mUVpsHUYk/XsckWEZBEV+7dJFRn4h+yo8prI3HwvHFyEnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDDXT8Y+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822FB606A334;
	Tue,  1 Dec 2026 00:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDDXT8Y+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9061F00893;
	Tue,  1 Dec 2026 00:42:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796085729;
	bh=sVFffHcJ/C/+vDOd81scXJDAzJQ48hFuvTQHBNL8Hho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dDDXT8Y+jsBgiFET2WP7aBPdHpQzhnrqgkEMvNIasIdpLuvQncBMLg9NKBbWAAH/E
	 bYMNsqoKivjgpJ1Ksu3j2KI6Z145U3hAZvigmwB7KYHKcz8+t7Ulk+nJfh5i35XMZG
	 XROdLxnGRayktJ+R/Kp+rPEqp3pAwuvioJkP2DJlqh9glUBEE57zt7im4OQC5sSph9
	 13LR7Grw6FrR5SCtLuPzGfrWRNBEXfmiGXNMBSDhEOLjUQRMtjx4t5q9Poe0cz96iv
	 b1RJpSsgv1jpTPv1HJO0jKwpU0YfSsQyt17fD9DVZYrNkkxdudmAeCl8ccYIQKeEa9
	 pNCb/IeJSd6fQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, Oleg Nesterov <oleg@redhat.com>, Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
Subject: Re: [PATCH 1/2] uprobes: skip mappings not managed by core mm
Date: Tue, 01 Dec 2026 09:42:00 +0900
Message-ID: <undine-1796085720443049537-a738eade6c72ea69@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org> <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Sat, 28 Nov 2026 23:15:10 +0100, David Hildenbrand (Arm) <david@kernel.org> wrote:
> Uprobe writes breakpoints and updates the reference counters of SDT
> markers through GUP, which refuses VM_IO and VM_PFNMAP mappings, and which
> cannot access the parts of VM_MIXEDMAP mappings that are not backed by
> "struct page".
> 
> However, valid_vma() and valid_ref_ctr_vma() never excluded such
> mappings. For example, cramfs XIP file mappings use either
> remap_pfn_range() or VM_MIXEDMAP mappings. For such file mappings,
> enabling a uprobe fails with -EFAULT, and disabling a uprobe that was
> enabled before such a mapping appeared fails with -EFAULT as well,
> leaking the uprobe.
> 
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, we let the task
> loop on that trap instruction forever.
> 
> Let's fix it by only considering VMAs managed by core mm, using
> vma_is_mm_managed().
> 
> Move the existing VMA flag checks in valid_vma() into a new helper
> valid_vma_flags(), and call vma_is_mm_managed() from there.
> 
> Then, check valid_vma() also in find_active_uprobe_rcu(), and
> valid_vma_flags() in find_active_uprobe_speculative(), essentially
> reverting 83e3dc9a5d4d.
> 
> In valid_ref_ctr_vma(), only call vma_is_mm_managed(): using
> valid_vma_flags() would be wrong as we don't need exec permissions.
> 
> vma_is_mm_managed() refuses VM_PFNMAP and VM_MIXEDMAP mappings, which
> covers VM_IO mappings as well for anything we would probe. For example,
> remap_pfn_range() sets VM_IO together with VM_PFNMAP.
> 
> This has low urgency and is likely not stable-worthy.
> 
> Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
> Fixes: 83e3dc9a5d4d ("uprobes: simplify find_active_uprobe_rcu() VMA checks")
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Since this is a part of mm patch, I think it is better to be picked via -mm
tree.

Thanks,

> ---
>  kernel/events/uprobes.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
> index 6015289fd92c6..a6c178f99ea11 100644
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -124,6 +124,22 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
>  	pr_warn("uprobe: %s:%d failed to %s\n", t->comm, t->pid, msg);
>  }
>  
> +static bool valid_vma_flags(struct vm_area_struct *vma, bool is_register)
> +{
> +	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
> +					     VMA_MAYSHARE_BIT);
> +
> +	/* We can only write breakpoints to mappings managed by core mm. */
> +	if (!vma_is_mm_managed(vma))
> +		return false;
> +
> +	if (is_register)
> +		vma_flags_set(&forbidden, VMA_WRITE_BIT);
> +
> +	return vma_test(vma, VMA_MAYEXEC_BIT) &&
> +	       !vma_test_any_mask(vma, forbidden);
> +}
> +
>  /*
>   * valid_vma: Verify if the specified vma is an executable vma
>   * Relax restrictions while unregistering: vm_flags might have
> @@ -134,14 +150,7 @@ static void uprobe_warn(struct task_struct *t, const char *msg)
>   */
>  static bool valid_vma(struct vm_area_struct *vma, bool is_register)
>  {
> -	vma_flags_t forbidden = mk_vma_flags(VMA_HUGETLB_BIT,
> -					     VMA_MAYSHARE_BIT);
> -
> -	if (is_register)
> -		vma_flags_set(&forbidden, VMA_WRITE_BIT);
> -
> -	return vma->vm_file && vma_test(vma, VMA_MAYEXEC_BIT) &&
> -		!vma_test_any_mask(vma, forbidden);
> +	return vma->vm_file && valid_vma_flags(vma, is_register);
>  }
>  
>  static unsigned long offset_to_vaddr(struct vm_area_struct *vma, loff_t offset)
> @@ -287,6 +296,7 @@ static bool valid_ref_ctr_vma(struct uprobe *uprobe,
>  
>  	return uprobe->ref_ctr_offset &&
>  		vma->vm_file &&
> +		vma_is_mm_managed(vma) &&
>  		file_inode(vma->vm_file) == uprobe->inode &&
>  		vma_test(vma, VMA_WRITE_BIT) && !vma_test(vma, VMA_SHARED_BIT) &&
>  		vma->vm_start <= vaddr &&
> @@ -2449,7 +2459,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
>  	 * that whatever we speculatively found is correct
>  	 */
>  	vm_file = READ_ONCE(vma->vm_file);
> -	if (!vm_file)
> +	if (!vm_file || !valid_vma_flags(vma, false))
>  		return NULL;
>  
>  	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> @@ -2479,7 +2489,7 @@ static struct uprobe *find_active_uprobe_rcu(unsigned long bp_vaddr, int *is_swb
>  	mmap_read_lock(mm);
>  	vma = vma_lookup(mm, bp_vaddr);
>  	if (vma) {
> -		if (vma->vm_file) {
> +		if (valid_vma(vma, false)) {
>  			struct inode *inode = file_inode(vma->vm_file);
>  			loff_t offset = vaddr_to_offset(vma, bp_vaddr);
>  
> 
> -- 
> 2.56.1
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
