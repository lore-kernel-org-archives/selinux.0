Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419085;
	b=B1wrmbUD5mUXfzP6cMFvm1h4YpBQJzfCuUyJMZaxTxsRt6T9EmNYAkPhXyPAcckUczBa
	 oAypo866RagaI4dkdV4C9pUy/AVsCJ3OnNFI680j8g2OJcYtEo/aqIYUk1sxi7+8OYHPA
	 eUpVuMuhQkXXEVkSmumzFPBeVdS4fBe+BCh8WdW6X66m5VML7R2vGqg76Ivf2ctUhEIRk
	 rUQ+YEvxkLnMerlLO1qrmeR3x4YNKd9+rdBQ/0QSz/o4i39aikCGI1WIoWFeqftoMEH8s
	 lgvcFkqbpnSPSVeEX72NCDJbJ+VilV2xj3gWmeIqPwxzqk2CvhNAsPOllYmtAogn0NQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
	b=XHVo3o+YENAb1esGJ7CuuHaXeSP+sgPI6rYmyGBP8A3L2ObRS96MNcDLOZQgkPnGpIKE
	 lBJoX2K1dqsR3pkJKNLFLa6Wk0fLKBj3Ygf2NWBVae4wwBGbxhhp5WpbZiq+jmaONQJtq
	 kPOYzXfUVZY9ORK4sDozOIAiJLekxXf4JeTvAG7yh5kzZmSErHkbl9wer4Ip9Xm3wYhH4
	 K5piI5BRNMuZCkAL3q6Cp6fVi2ApTe3eXt3aWRi1xizwp/qOwNzEvW7ZCr5sa9X89AECd
	 Q0D98hIw0apUnCFirq5bUXg4j9/0r4z97a+dGI7S4mGid2oJOXou4a6yLbhU+isXzLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB47606A32F
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB47606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipWNtmR4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so13763315e9.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 13:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419083; cv=none;
        d=google.com; s=arc-20260327;
        b=Dq/Bxa/1RKYMOVP7lGewFzgR25R5XK/uKM1FHK9LuE7WIqyJ2LQxrzQpTiX5XeQ8FD
         xb70QYnxsKmceVyR9fX6iB8cJ+N7Op4kap5Mmcek9dvrI7MOo3BeqR8DXK3Nz00BmbrV
         B0/FgmV22tkOzjmet5sGlcVmDjYZ47l28aHFRHgskbMrMO4Hrwa3VNz9cJWbm7XkcBLV
         OpqxpBk1FHFPuM7a3pl0J6CdTDnZOzO+FstIJT8zELGAHfpNnVRLdDUbDVFk5mIVf4Gf
         4LBAOJ5FC5fU6qWI5ur6I5uu9FJQ2J+Oz1brCrUy+yXODizSYhHry1pYZuK1rBE5IE3Q
         IpyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        fh=5Au03Xirc51eq3ZakuYJ3fdFc1HhN5dfFrxs8bu96HU=;
        b=B/BOoz+d5XP7ZUDERffh948WO3OfnpDr1cdgTqzDGqhotI/OvQxQ3mbJm5VpaAcb0k
         ZzJbYTsXV/oBqLTZOVmUXOgGaKqu+Y6mGutN+VRnovSLmeIiS8mfkUDsOaFh6++Hds3c
         eElmxo0C/bMqtWlrKn0IrqCDAMr0RoiZH3JWEIkW3UBgm+cRF0bPr81pSREHwU18yH8S
         JnCd7vYUNNVQXnxljZOBX0LzdMXWwpJA8yF43m7XYyqU3qrdjlZhkHlG3NJih9kLRh6n
         1WtUuw7jrbEuFejxxxUBo6sD25QbNFqf+SqfQCy3MkZgnueyc04CGAky1qlcFdd4j3kD
         67xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419083; x=1797023883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=ipWNtmR4jn3TAoKqwo2W+5fef+roJB/KNYwxMx4/mDRrzLKVMy1b7lhnTbLY9jO9E5
         xWUavQ56CNcIg6bOx2ji36OdaDuy2nseelJu0PgaszN+P01foWH1rhLg7PyeGMfnvser
         fjaxk1i4VOVpmd0BX2gzMZ4KiQ+niMcstMeBuqISToPfvSl6YYyaOltT+mL4jVXqUexC
         omXFn2Q7VFnpb+YbO06E5jFLWNu+PzxdkXhmra0jNJcy6o34JWTc/0ZOkgd8iTHlEPs/
         0jvoz6loGH9+Rpd7OCoCacxYGg+OfolV27Hckmm4wN+z/7IoL8TzDOh01x63tV9gkdZJ
         FV5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419083; x=1797023883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLZQnPbBgvQ/suvdcFdBsSeBDTe++CEBkYD/9d1HfNA=;
        b=AAkQ0/Mwu9p0YgLoIm3WxpCxW9/KRq1btuS+poLJH0166E3CNc7EtEHXLVidmD6OSq
         SffD3sqO04AQkpvFmlSjUic83ol2cPZZ6HiB3VxDlGySIxdttjVBjsnzsumg0a6zHTH5
         sR78G2eg6E+jcb7rHHM3QvxaBTNPaoiHEzfIR19hj5a+Zc6qj5drYmZ5jhlHD71aXZ1S
         40pFoohqjoOaKNS62yG0/RhzPEAkzy2Aln4LuSq5uI1mtR90jbZ7d5vkNEo3G+RDLg7j
         zPmUqvSccs1ykYx/ZtQACAFvvml4aImbg0nvw9Oa2ba5qjK5WbeE8nDOu7VLGJj+R447
         +9Ug==
X-Forwarded-Encrypted: i=1; AL+hErG8A7As20gcobkWKEZLYgdPCCP/ND+VwJ843U3kqWh/GBF/3Lh01x3pZXSQsc7hjTXmnxd5m+qy@vger.kernel.org
X-Gm-Message-State: APuU4Z+9eE3orDc9rvbbMvSm00TfAa+vZwyj2O6h/5svFVw6yZWSev0r
	bQznurdTUl0+AIO3+liZv481GEK13Omv4bq8m7v7ZnWSZfXuV8uknwDQVFqwq/nr+RSXhOHb1b8
	2ZX+zpQB+nnxxpoFiRnDvzQaBWZZ2k7Q=
X-Gm-Gg: AZFdTZeOs7l6RR2EYkCppcyQWFz+9EX1QW8nFPyvHhCrfScp7Plsm2Tksqos5zCsoD4
	W+I2MvZ/zYob/0SDlmdduJk6Xusa5bf2xZMmJHUo6RxMLMX+ebv388R/fNhaSBOMq3VoFsMPxkm
	EblVPBFQlFM67iQ44KMc/ThVQBQt3b3KGFH8ZT7LzJiw48sAF9/2dGSZ5Ic1mDEQ+2Xf3th/E9e
	0fdjvUoBBbSp39NDWfBQLI/W4U2RQhVq7hvRCmNGC8qY408+wI5GyJFsL3ZDGlCQDyKf9//bUTo
	i0FFf0sHHNxm3Br0uBukMNunGIIdvZAxobfNZwe6plcVYws6eHK2oYRoS4u7ouxOGzRiAIQ/yCl
	RwOn4fY54WSCe1u80WKW8H3JPmrXtrmT46F1h4oqckDo2xovSQlHK9kjSQb5FRLuiFXsQ/GHacW
	mKH8nEzY2JthBe93iNW4RQsTDfzh6wvsalrA==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr63649945e9.6.1796419082793; Fri, 04 Dec 2026
 13:18:02 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
 <20261203-cow_pfnmap_pgoff-v2-1-2e06735c100d@kernel.org> <axF0VqUwSjUTIZWY@redhat.com>
In-Reply-To: <axF0VqUwSjUTIZWY@redhat.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 4 Dec 2026 14:17:51 -0700
X-Gm-Features: Aa3M54rfpDkN5MguQo_Jn-79sdCW5JjxaNu2id8WU7YZc3IHQaPUyay8GSci_sc
Message-ID: <CAEf4BzaV--9sZ5S8PsV21xX4SPf=CBktr7yimY1b4CD3LcGhWQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] uprobes: skip mappings not managed by core mm
To: Oleg Nesterov <oleg@redhat.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Andrii Nakryiko <andrii@kernel.org>, Nicolas Pitre <nico@fluxnic.net>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Jan Kara <jack@suse.cz>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Paul Moore <paul@paul-moore.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-mm@kvack.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:53=E2=80=AFAM Oleg Nesterov <oleg@redhat.com> wrot=
e:
>
> On 12/03, David Hildenbrand (Arm) wrote:
> >
> > Further, since commit 83e3dc9a5d4d ("uprobes: simplify
> > find_active_uprobe_rcu() VMA checks"), the uprobe lookups no longer che=
ck
> > the VMA flags, assuming that a trap instruction in a VMA implies that w=
e
> > installed a breakpoint there. But we never install breakpoints into
> > some VMAs, such as MAP_SHARED mappings. If the file itself contains a
> > trap instruction at the offset of a uprobe, executing it in such a VMA
> > will find the uprobe, and instead of delivering SIGTRAP, > we let the t=
ask
> > loop on that trap instruction forever.
>
> OK, I guess this can really happen if prepare_uprobe() wasn't called...
>
> LGTM,
>
> Acked-by: Oleg Nesterov <oleg@redhat.com>
>

LGTM as well

Acked-by: Andrii Nakryiko <andrii@kernel.org>
