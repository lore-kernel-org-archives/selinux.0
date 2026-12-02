Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183371;
	b=pAjUGPTJ9vnhahc7b0Mx3VYi36GCVyhARrgSy5g/Us//jx3RzNm97eiZrbsZOGwO44KG
	 +fMnEhoLF5RgNkqU4xGuoPSHQiekKGK+CGebilBg/bE9OHoYi1K/NfqFNKh9bZZAhKaGL
	 eYDO06Yj7Reym7perk2Z+GI4jwxpZrriYx3QABXoI3gEeN6TEMkaf2ZKMa988L4PHuD4d
	 VEWMcutpTAQFYR8dFS+tg1vlT4ZE+VoAsc/wRBLm0ZoHnjo8FsT02q4j5wWQMlLml0qnV
	 Nuo1fZk6LvX4V1z628m2GIxvLVfkZjzNSt+CYfr91Zo8vOACClP5WjPNs6JqN2pCkkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
	b=Hpe7ZMtaoBbUTbOSeUrcYQeVa2AlQ+agSx+FlxO14CfhmkSFrACIs+/7qrIgau9HbSfM
	 KaQJXcPX/KmA5wd4bstPi979Jrb9lHyn/X2K0xu9fWI89mbPiYWQp4fbDEBzv+Fw3sFSW
	 Nv9FTJmy1jRImwBEg4FcBlNTacVKD0NIfB7xZWL/cErLwX5H4cIUFekSX9CiufR9NUD+b
	 RQ5Erziq5FHJonribEkPaVsrpGW9B9kMYu0IyI3ZwpG6doBPfzA7cn9RlGdjMS93fHp6z
	 ej/+x20iUJUmTkhM2uzDkB0KeoRDJyaHSLk4ndPqlcmdQDmyk0U5F+YM3CuRjVp46kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3E5606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 03:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D3E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Kbti9Ie1
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b3a42a4bcdso5113204a91.0
        for <selinux@vger.kernel.org>; Tue, 01 Dec 2026 19:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183370; cv=none;
        d=google.com; s=arc-20260327;
        b=BitEXMxFxmk5mONTfXNiGaEElcLl0VCDFHsOog6IGoPaGuEdEZpk0FKOfjD8fWflNC
         FYd9QnP5Lem77YDrB56NOEmTey0tynlBicQ2PrFoYK4ZfUtOBuTFWa9c5vwQO4EnnrlK
         YB3raQ5OB4htOdcb8IpLaFMVU7+Y58Mv6qkr2BdrrBxh52/OD/Zr1FLC9GQJQZ2X4xvt
         I4PHGKTSbA22M1GWpD1P4dE2lfonOwx5yRcNi4W3m6WQOAVy4QaOqb3W9SEUC0YD4eYB
         Iv7vMd/JfG7d7IADCDSEU6z8+o+hJjP6ewvJMi5siykt5lhSL6jYNXfzKywBHLHUz537
         bVbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        fh=2RuSLuj1h4tBgUorJrzKAs4eZgsEIH4VbPmcBuoKsyw=;
        b=ZZCfEm4Tjanht++VA9zSx+LlsU0GjCm5K+t6pBw63IPDlQ2qEoTTO039rDSYkOOQ6G
         3IV7E47EjQk6YZqyCOUVVLTLaCvfgFezroqTZ+xSltc2N56r5/6LUkqlFsTXyoLmgdLm
         KJU/ZlTeODNL42FjrcMiiWUDgnx6Ehkw2s/W/7OVTGd0U+zTjt+3rZdAPuRkRlqSLZzD
         kJMlFqmBHNUuNlOMFqtHOtlJHZ2CJwg1IrpzVMmpADU29OHE001YXRRuDrOj8hhZ2QNt
         +VJs9BoVtg/3wgIsAC/ymf5XemWWbfiN+4T4UlAcJu1Vl5MId7oJqkdnQZk6wRkiS2V4
         U+kw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183370; x=1796788170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=Kbti9Ie1utI7+hkLwTmrtVdTNwjYnznrPdTe669C01pYyyvJwoZldN1C+1D+vn4dOo
         5TKl/DEAK7Z9Y8YRG3nDInD7ZJKhZhAaPy/5bN8tCSNW3gAHlL9NLbHfNykY2qbK1yiM
         kuOXo+VE7T3t1o+mkaGY3zyBKefP8/C6IixI8UsrF4UFE1+DOgKLIqGgugRI7RsRflHS
         XCcefFeTop80zuJ7K6nep3r8ek4APAY9QN8A2YUwQno/xWb9ggx6C0M4aXPJc9NLQORs
         PxY1JX24wJwblaGO42nSedFr8pH9ygd0rmvBqat86A0gtW4RLfpzOsyvhM4UaD1q+K6P
         Ob+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183370; x=1796788170;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZS9emfQaqfzQsXhNBLzEfZOdQa0mHpQNugXwWtvFf0=;
        b=afAuH81TLoQJ3AC8cc2EqDQa5FTb/lXfnf2jUpMyeo6ZM5h8OFXwAF/ySZqmwnYJJZ
         1gbRFSec+tbOekhEOyhhWstPQ0GioOoRXu9HlyaGBqPlxdgfEf5/aH3KA2sHia4RRUp9
         ah9WQuYdFsewydrBn+Byl2ikFISXNkFV2K3423AvVwt0F2b/1ekgyHHtY0ERN+fnbH0K
         rPXUBUDB2acy53zMp4UFQxyt4WYo50spR9OOSJM0vGoLXigV6duKxkYfhnfNYB2SXBkV
         EFYJst75PE3j3a5NMYMeXdIJQW91pVejXMXVQJ3WOiIEXEXOCfWO8RYLkOp1nwVcK1oU
         7Bvg==
X-Forwarded-Encrypted: i=1; AL+hErFUeqo60bxE98pgJKkoIFySqEzui9wFJgs+bqsYk7V7dpl+KWwSz5oUG+gIKznaVf3e9+QcnOxs@vger.kernel.org
X-Gm-Message-State: APuU4Z/uU7TQ/s6rR0Hnj1g8a0iaTDRNGrb0ek1tzsNUrfEYwuH7qiQR
	qKPfK+xHBABEF0CqJujfBB0gCwO9uy1D32tPGAkUa0uwoVFiT4M2KWbeqcFit3x8H5PrvCT1wxu
	6qoz2H+h800lLc0p4mm4779AKCpOFV0mvTJHmtFod
X-Gm-Gg: AZFdTZdCXwmQkERQWkUjNqq/mCpmIrXofWGgmOiWNXzOx6yR1+Cop2hszDq26S8Q4s+
	IojjPEPW4cV9FVkNtRnmbbB+x9p7OD5iLtdSZxMw+E4cdgsqmNoJHOX1/Zm6/t9Qn4ZyRagoObG
	9PFmCGubBBS/RufXYuohcO0TyO3GLhtM216p41XKB34k2wQLjkO7jxmJE9zLf/KsqQ4bVpKYmWM
	OkW3de+R/wpwh3b93lXiAe5DpRCcPcZVXO5O7d3Y6g0uIG6pCpmoYySiuLzQ4S+5+nHPc6K4f6X
	Ks1BtEGL7GSBforA6tiVvJHdStvzHnv5m23hKcPOcABAcgDfkHh9oKtVhUP1ob6sVCSU6FQ45s4
	9dktwdv3qS+2x/qkSaH2fG9sTre2k/39LPxzgNXGWXEss580HXXL2eFds0buEquyB6UNu
X-Received: by 2002:a17:90b:1801:b0:3b0:9984:18c9 with SMTP id
 98e67ed59e1d1-3b41c8e16efmr37426913a91.11.1796183369704; Tue, 01 Dec 2026
 19:49:29 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-8-bf3fade93064@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:49:16 -0500
X-Gm-Features: Aa3M54rT2qnYy7emnbXES_ZTDWJYVOtMkgXZQVmc4-TDaeotIlxuH4o_hlxcR7w
Message-ID: <CAHC9VhRdwy2jBUMhBirO9PocVdD2Xm0d7fwUphxn1be4k5ESkw@mail.gmail.com>
Subject: Re: [PATCH v2 08/11] selinux: convert VMA flag tests to use vma_flags_t
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Pedro Falcato <pfalcato@suse.de>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Leon Romanovsky <leon@kernel.org>, 
	SJ Park <sj@kernel.org>, Rakie Kim <rakie.kim@sk.com>, David Rientjes <rientjes@google.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Masami Hiramatsu <mhiramat@kernel.org>, 
	Oleg Nesterov <oleg@redhat.com>, John Johansen <john.johansen@canonical.com>, 
	Georgia Garcia <georgia.garcia@canonical.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
	Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>, 
	Eric Snowberg <eric.snowberg@oracle.com>, Fan Wu <wufan@kernel.org>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, damon@lists.linux.dev, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	apparmor@lists.ubuntu.com, linux-security-module@vger.kernel.org, 
	linux-integrity@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 12:11=E2=80=AFPM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values in the
> SELinux mmap backing file and mprotect LSM hooks.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  security/selinux/hooks.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)

As it doesn't appear this has been picked up yet (?), I've gone ahead
and merged this patch into selinux/dev.  If you would prefer this to
go up via some other means let me know so I can drop it.

--=20
paul-moore.com
