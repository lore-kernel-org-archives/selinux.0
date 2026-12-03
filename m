Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306025;
	b=G8SlkCunFHl37Yt/1/F1whlgKizPDLbv1Gh+9VS+gC2L+ClXHBBGSMD6fU9oY0NgmbcX
	 cPMXzcj3AWysJxiXUWmhrDxQmFV/8mZ21x7hcs8VcLZocJ5xZAU/DBzDz1WZTyv7xfm8U
	 7ntDN0xhRCTxoFm8JSa8ayZaTNGsUp4Bl8X5R4ZixURPpVwdXdbhrQdS5SwQWjsCb+65S
	 eZO2R3YjS8F5p/72GbJ9L+j6mbeRYAwSg6V6jNicveavXRdan4XDarwt1GkQRqbqmG2oR
	 200pDCF0KGbwstJIOJp5na4pMK+iWZw3d1ne0lDmCKQ3P0p+apApTMsHww6rHvkFAMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306025;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=nSFEya03tExERNF6JWPf5HxMkhmX2wBwEeB7Wtjos1tx2ptFONXlo+1DQWLhyRNiK8/p
	 F4ZsE6sbLX2YvezuFQuB1fmWR1rswzfpcY+5T5UAQEdyYuvX2fb2XI9jgp1qp24APDcWq
	 fnhtMl4jXbPaGjtPHTmCu+9hvuoKLz6jYZ9pUJUTNGXdfj3oQRbGlHFFsXPqyAkY2geyW
	 mbGDs9lE1LlcSzr/7U9zAgKkWvh1ALQJFyJonHGWqVuUKN/0s5EenRL/jE+l+b3DaJ5za
	 6OkAz7aPxcP0czkJEt/kTqM2WEQxg8N5BWqMSy+SU+fBsN+X5UXK3RMzi8SqJJJ42Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Hy6Quv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4494606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 13:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4494606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A8Hy6Quv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796306023;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=R3rx3oqfQfOkfTGqhL3TEnY75Dpou+sLQo77xmfdS7c=;
	b=A8Hy6QuvjdNbqS423BGacKkObNKI+Ce0xVsDLWibprs4/QPNNqjC2D4K8ADDfv8N1juRSz
	pLv9P6Y/xxrPqM2O03EcOP+oPzEBzcd9JlbGR3UqlGqDafNTsYa+K/Si/vLC/xu8IyRUHS
	lr7wus0Ti/Z+tRNXOe6NsPrFPBvp13g=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-371-A-6DfSrJMI2D4nQMMaCYkQ-1; Thu,
 3 Dec 2026 13:53:41 +0000
X-MC-Unique: A-6DfSrJMI2D4nQMMaCYkQ-1
X-Mimecast-MFC-AGG-ID: A-6DfSrJMI2D4nQMMaCYkQ_1796306017
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id AA2FC18A5DB2;
	Thu,  3 Dec 2026 13:53:35 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 5AA891956054;
	Thu,  3 Dec 2026 13:53:27 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 14:53:35 +0100 (CET)
Date: Thu, 3 Dec 2026 14:53:26 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Nicolas Pitre <nico@fluxnic.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Jan Kara <jack@suse.cz>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>,
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-mm@kvack.org,
	selinux@vger.kernel.org
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
Message-ID: <axF0VqUwSjUTIZWY@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On 12/03, David Hildenbrand (Arm) wrote:
>
> Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer check
> the VMA flags, assuming that a trap instruction in a VMA implies that we
> installed a breakpoint there. But we never install breakpoints into
> some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> trap instruction at the offset of a uprobe, executing it in such a VMA
> will find the uprobe, and instead of delivering SIGTRAP, > we let the task
> loop on that trap instruction forever.

OK, I guess this can really happen if prepare_uprobe() wasn't called...

LGTM,

Acked-by: Oleg Nesterov <oleg@redhat.com>

