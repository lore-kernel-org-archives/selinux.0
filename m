Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310574;
	b=IWHq32CHSb0DqOgk8ltbiJRXycyF2NP010oJrywz+/bBLGI3FJl+IyC4wT9MU+oyp39Z
	 ij7vBC9dnY5kSB/7h0ZbzjH+PLUGEPumqYHr5DgiSx1sBoJAZgNBssAybBjelqngXAGwF
	 MU1dlJC++ZLDTYroSI9TffQIT7XSWhiXOMeQO0rkzXuezQPzGAiujtYi3h02Tm8mDkKi2
	 swkxiIQe7HPS5rlqjhh2FJuj9B6NG4w9PoeKxnm6gzBr6jCmJWIsp39KCxm3N8qU3x3jA
	 caQGCDStsdkE0wR14FekMjpBUucMqb/6G1QRWpjukRtU/uMU0cgt0Y5G/Jp11fZ1pKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HLhEoCO5vuVzIlSmDK350UqqfdNN6gmevV2drqlEkJM=;
	b=4WlRyljv1wKyqR9IVtOTCN8PIlPHMOfQwjCnxb2NtN5ksfa2tLOoA5oX8vTHGDMwWKIG
	 rc8FatSnqE7t4oBRZyCkbX0MyQmKNImntqsx40Oi66BMNoCooXfWh1dZOD2rjsKKWRLd6
	 iXZRTb1iddgyw4BRZ8BFcnoIdtp+Aasxc+FAMea4QijVS+3WsF/cuu0HK/lQEMil5lXBY
	 nViBjj9D18H90hll4S+78T+rEBEYydmHTziWn8g57WfwyYXF5w+TbVoUFBTRIFhsNEMRf
	 Z3EGznHczS0aGrek4y+n7GtWz/icYyPQFWzchrMT2XXpUMKrSW45/w40uw6jA5F00gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/hqGHNg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74E5606A322;
	Thu,  3 Dec 2026 15:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/hqGHNg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E481F00893;
	Thu,  3 Dec 2026 15:09:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310574;
	bh=HLhEoCO5vuVzIlSmDK350UqqfdNN6gmevV2drqlEkJM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A/hqGHNgfAsy+XA+u0DZ7GXCRnkQ1BdWxQO5UEayFhq7RbCarFFNbB3e5h/cmHcx7
	 uNKnRgSUSz0gyEFxxqNUHeGpm3TRHhzyNp5qluPmiuYRGdeig5ZUQEW28EeBDJLSJK
	 V9rk8PmAySHmJ9rkNjmFQkcZqP3wYQqB30cK2Rri5vE5KFtEPcvTKGTcFdKmtHgUld
	 bxGsqKfMqPSIkHej02QWCJpkD0F4FjVFlJW/7lxPG/2jugvRPg5c/tBKG9QOrX2IcT
	 ruCqE7YWln1pe9PkZvmwcfwaKjzuJHWRHnzrXH/wDCcUAze0FeFglCbATPPblrTppc
	 Nm5FZkSnAyZvg==
Date: Thu, 3 Dec 2026 15:09:24 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, linux-mm@kvack.org, 
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axGF4UXgFUXe6YHC@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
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
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>

On Thu, Dec 03, 2026 at 01:33:24PM +0100, David Hildenbrand (Arm) wrote:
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
> Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Looks sensible, but obviously defer to the uprobe folks, so:

Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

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

--
Cheers, Lorenzo
