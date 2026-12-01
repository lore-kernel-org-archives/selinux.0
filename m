Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117783;
	b=QWqUQj6ZdmfeiUJYNb0SDtorr/3aQWFz3fHn+Sz5s0N8gcnL+6zPP+wvk9cNEx1ZE1/e
	 Wcw2NtAZ0hlQpAiJw78ZUAXRW8VrKbV++dlmgPjQukcJjbtsQaM0Rn3sAV9T8YjrsUZac
	 ubXUf5l3k7hQVhFPjzNSg0hZxGQ3F52nuL3mkAJqH/LPCLqAO17LUyhrihuX64AhEPOKJ
	 w62RJUcB0btZ/EXqlx7m61pqRRI3P7vvgmrUTlujzvhxIOtrsHZHBgyiN5gogTwGqhvi2
	 AWVJ/PQngcSvpRIk9FoDZ3P1CjsJwmK9mU1qSwM08ZMz6zIb9dnERoF69BjoG4RpaXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117783;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nZoPgix9BoEUW2sVUOKf9Kun3DudI1Wp3XErclgp3NY=;
	b=TctsbDTrLKCa6idSbcwiDDtat53Ay0XEA05cgqHyeCm8aG9h5UAFhvj7wU1wWr/i20X2
	 cnr0sCa8oE+++GTbbI6T1i4qLoq06rufrAl8HAvs3zS+L1dh1CjgxTXlPxS9ZU93F16ei
	 +hpMjFfSqGBNPSB4tKXRugi3Bf31QrlYTMzBASAXOOfmvZq0GSSVIPCSXa7PaRVheEClA
	 bqWY3Yq04eAEb+Hc0CcgqLEb1AYo3eiXcvRtJfQDA60A2xgs5XIceoyOk7PTD2kdh6r1d
	 j+Py+SZZVreqrCqxfuNLeu2VrLQMK7yXNTYZATE+LMUuDgyvw+jvPQ02WqVJq2fhdMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X17yszah;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D027D606A325;
	Tue,  1 Dec 2026 09:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X17yszah
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7281F00893;
	Tue,  1 Dec 2026 09:36:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117783;
	bh=nZoPgix9BoEUW2sVUOKf9Kun3DudI1Wp3XErclgp3NY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=X17yszah+jbbgB3iFyvF7mWDeK3d80SXLafNu7VYBjldGKKG7D/z6d2svSudxm7DF
	 oOSmE4KWmmGaxyB5anXCER5nud0+o58LogOk7m60gY6RDu0TnFklnnWIC/h2TnFnMM
	 yxujkmjKl/O2vbUMN/wR7bERWwnMF2+mU8BCwxOCeaEzMCPDriZUrdx2Vas/52TWfW
	 adtEMRvounLmRKUCQTfmhTTLJxugduiG4G9B0lG/cRQL5WfHZeohJ+EbO+fWLCAgWG
	 bQl5vlAauB3dZl0OV6Z9d2IVYvOe9E/13l7rzmrx7kJG/BAKhLqpTqPoDzN4Gsi3Qt
	 Pp5jJcU54XMxQ==
Message-ID: <a076b822-fb42-446f-b327-9ce020da9151@kernel.org>
Date: Tue, 1 Dec 2026 10:36:10 +0100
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
Subject: Re: [PATCH 1/2] uprobes: skip mappings not managed by core mm
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Andrew Morton <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Jan Kara <jack@suse.cz>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-mm@kvack.org, selinux@vger.kernel.org
References: <20261128-cow_pfnmap_pgoff-v1-0-ad3733299f24@kernel.org>
 <20261128-cow_pfnmap_pgoff-v1-1-ad3733299f24@kernel.org>
 <undine-1796085720443049537-a738eade6c72ea69@undined.local>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <undine-1796085720443049537-a738eade6c72ea69@undined.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 01:42, Masami Hiramatsu (Google) wrote:
> On Sat, 28 Nov 2026 23:15:10 +0100, David Hildenbrand (Arm) <david@kernel.org> wrote:
>> Uprobe writes breakpoints and updates the reference counters of SDT
>> markers through GUP, which refuses VM_IO and VM_PFNMAP mappings, and which
>> cannot access the parts of VM_MIXEDMAP mappings that are not backed by
>> "struct page".
>>
>> However, valid_vma() and valid_ref_ctr_vma() never excluded such
>> mappings. For example, cramfs XIP file mappings use either
>> remap_pfn_range() or VM_MIXEDMAP mappings. For such file mappings,
>> enabling a uprobe fails with -EFAULT, and disabling a uprobe that was
>> enabled before such a mapping appeared fails with -EFAULT as well,
>> leaking the uprobe.
>>
>> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
>> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
>> the VMA flags, assuming that a trap instruction in a VMA implies that we
>> installed a breakpoint there. But we never install breakpoints into
>> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
>> trap instruction at the offset of a uprobe, executing it in such a VMA
>> will find the uprobe, and instead of delivering SIGTRAP, we let the task
>> loop on that trap instruction forever.
>>
>> Let's fix it by only considering VMAs managed by core mm, using
>> vma_is_mm_managed().
>>
>> Move the existing VMA flag checks in valid_vma() into a new helper
>> valid_vma_flags(), and call vma_is_mm_managed() from there.
>>
>> Then, check valid_vma() also in find_active_uprobe_rcu(), and
>> valid_vma_flags() in find_active_uprobe_speculative(), essentially
>> reverting 83e3dc9a5d4d.
>>
>> In valid_ref_ctr_vma(), only call vma_is_mm_managed(): using
>> valid_vma_flags() would be wrong as we don't need exec permissions.
>>
>> vma_is_mm_managed() refuses VM_PFNMAP and VM_MIXEDMAP mappings, which
>> covers VM_IO mappings as well for anything we would probe. For example,
>> remap_pfn_range() sets VM_IO together with VM_PFNMAP.
>>
>> This has low urgency and is likely not stable-worthy.
>>
>> Fixes: 2b1444983508 ("uprobes, mm, x86: Add the ability to install and remove uprobes breakpoints")
>> Fixes: 83e3dc9a5d4d ("uprobes: simplify find_active_uprobe_rcu() VMA checks")
>> Cc: Andrii Nakryiko <andrii@kernel.org>
>> Cc: Oleg Nesterov <oleg@redhat.com>
>> Reported-by: Chris Mason <mason@kernel.org>
>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> Looks good to me.
> 
> Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Thanks, I'll queue this once I have some more review on #2.

-- 
Cheers,

David
