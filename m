Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642072;
	b=lPKkTHXHtS3/uOFXWltnsybgmYfYCIU1eLhZ5D+nEuOtO4+Ph7r4g2HLI8Ni/zmYiRT3
	 XPooozDiDHkRD0B4tjqDSFVT60UG9WQBkixFMsbiImQ0VTWj30mNIjX83AuxD+u0igbZb
	 WoJgbhXnUap/2eLaQe0spUSVqzU3bGsm7jTvXeyulD5WG+ZKHDUyI2pjvFrYRRS8E4O0n
	 Hga/HAY5YMUBNWHmd0g4uq3hqBldPUN3/4hcFbpK9nbZNzH/MbtmzgKh0p6A0ggN7NAc1
	 mWNgn9Q1Xxg7/cXI3odV8lTnSoD3nbvNn8WBXwqj0IPx+DUZWjDf5Bh1/dtTqnA95NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642072;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SB6lv+LWGLILTOo4SiUg6ux0lsnk7W47dLMWZ1nXwXA=;
	b=5emyUIColqKe90M2KxzsNkD4gTwTf7yQTnhZoHk99mkxi0l22B15dOSjxVwrriNGjgta
	 zsan35jLdkbvi5uNtTEtzDhf/zazz2qBejUYEoHtNUKIwBC2ENFGSFSS/TIHAFjkz3oLD
	 nLuR4gitxTQ2TmZXSr7CxKSegBEv64VDaXYo5Ab4s75eVrgzfbwIaexRH9FIQecBQvDig
	 wSC43hT6ePr0KQe6xUikN++sRVJctRPRhPDntROVt9LHFQ9kfiRW6sNWSO/0EMW6jBMGO
	 jhRJvxMNmq/bG6tmKmCHBCffoUyKfMtBTADKBmcXr1Rz2sJ01vAIN5EQDwWnglEX7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tnag2aMJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B36FF606A31D;
	Mon,  7 Dec 2026 11:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tnag2aMJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755031F00A13;
	Mon,  7 Dec 2026 11:14:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796642072;
	bh=SB6lv+LWGLILTOo4SiUg6ux0lsnk7W47dLMWZ1nXwXA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tnag2aMJCww5YV9/nG6GVI+4CAxrVAtek5uMjD4Wbaigtjcv4ntWcwdrfYVqwIri0
	 4dzbanDvHvKF65DRXAXRwiIjxW+yMzbLqUJ8k20n8GhxauiGAWFGSax9YTIWkVRYg9
	 IQVRU7cvtBOxlK0gsxj7CJZs0rgxKsVb8jv9PXF006UEa2slgiMQgdIcZvEx48q/72
	 BMwaaI3jNczyi7RYqqvgiWXizTCTuLAK4eigK4fs7ltP5x7x+Bbac2kpJRv6iLV9Jg
	 MiInIsNe6hgGCB4yfCF9w0t6sKk/+bYHBlyPuuL8QW+NUQ6H5N5XtgP2SdEaJF1irB
	 y5cjhbPmBVCJg==
Date: Mon, 7 Dec 2026 11:14:21 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrii Nakryiko <andrii.nakryiko@gmail.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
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
Message-ID: <axaU7-trEVIOxi5b@gremlin>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org>
 <CAEf4BzaZCcCUi4Gb7euH=cB1Oqy06hiw7nF5L72VA0fh_HUjHQ@mail.gmail.com>
 <fb398f5a-713c-46c5-ad45-3500d5c925e0@kernel.org>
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
In-Reply-To: <fb398f5a-713c-46c5-ad45-3500d5c925e0@kernel.org>

On Mon, Dec 07, 2026 at 10:43:19AM +0100, David Hildenbrand (Arm) wrote:
> On 12/4/26 22:30, Andrii Nakryiko wrote:
> > so my AI asked me to point out that on GCC mk_vma_flags() is not
> > inlined nicely unlike with Clang, and that mm folks might want to look
> > into making this GCC-friendly.
>
> Ack, that's something for Lorenzo.
>

Yup, let me investigate that separately, thanks for the report!

--
Cheers, Lorenzo
