Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211815;
	b=vg/9W8jAMdLvdpsNdyC6H+2UZ86r6ZukzA1GQ4TUlfuXLYtNz0M1vZcGq/nyWWoN6CEa
	 gsMUr605REBOV513QJCsEWy3k3VoD6B1D/5hM/K5gSgq1TFG0mnlMDEWLMqmeVTC3FHHR
	 Y1wIgsnpFtrvI84hzbeMX+iOge9q9SAeHaXFu3z5tEqbYXQB1ij7l9LltGz3R7PrN59jS
	 YDJ8YLeicWuUWXDzOfPGAPcV9OWXkdykUh81MRxLKNLA8xc8k0erWGfqXp8r+by50PG5i
	 cnGTIJeMsY1G20YNfFBPrJ+3mnzohuMsKt7m7v/HXnIDxi6LcqopQAl4L6PxLQEug5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211815;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	b=IXE/NGrgQuR+DcXoH+DRZNatdlSrabl5DErg7MYk7jPn/qXOwcYYeAVhUPbR/vcmMPEm
	 cBXzyuAJHxSI5SrNxj1+kVMImtUHneEaxgQW0RkA3PnLgFgs19UBYHEr/oHDKfC0+fjT8
	 Lax5dSwpak0wEqIJr15FDKgDPxnEvk11yKDE151MLWDbpQAxUNkawOFlAETOCvQY6k1Mo
	 HxuYU0Nyny1FSIVmLrEc1Dl8hDUPukuYKtLIlWq8WWQKq+MctDuXFOwc2p0MC/vQiPeW4
	 h2DnJTxGuALHtYZ0bZgSDWwmoq2kex1andRXK75erzMV+wSzHaB2o3NqKRKZyh6KVBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012C5606A329
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 11:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g0dIIPXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E0F1F00931
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 11:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211814;
	bh=Nagims29h4nAcRCNzr0LCPSdTWPDggFCPraL+La+GiA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g0dIIPXkwLhJfK20nhuE7BaRW3zeFm0aP3+mOH6zSjv7DgWCf6vAihGRMezrINolf
	 M3QxEr5kPk3CFhPtrDZCKrq81YIsqfEZ2LWp8F8kJ50QufzjCYxJFfi/djMJ9Huzc+
	 H4bGQ8yG+b3T68+gKbZTz0/MzfRhvB9t8NMxKDvyJRNUMzL0CkwJ9ejhEh6KHpY2/m
	 R+dMuaM/Lusc6wPMB5BffaqujvmKFW9TObWM+y/yoOKkDMFBflRIL2pLP9nES4MuEW
	 ghGAppLmY+jB73WkLE2lGMuI5jXINIF1LCNG2c1L/2fvyJJBMs8CD8LZltJjbOSM0x
	 wBTZgNNQCeDRw==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-93f22a8515eso1089802685a.2
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 03:43:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHP9PhPgrDtauyWDsJp/oSuVxC6riHCFC3sWzrgHnQUCB27hqEdLPH8IV5KHDuDtPUHEt6aY+f2@vger.kernel.org
X-Gm-Message-State: APuU4Z9kT0+KFDGd1yNSLDsoiSvTcBW9KUmkq4lYD5kH1dkLQjvc/2h+
	xiZ7lWvVBCftBmVlsIVDamW/X41LLfSxPIE+5MwFmBBRKAJSVjN1/KEtFUIY8TR1+kY6x5nJBu9
	j1bANuQO6bto2o6ifEEdf3pR+8uBU30g=
X-Received: by 2002:a05:620a:4008:b0:949:72f0:cc12 with SMTP id
 af79cd13be357-949baa151a2mr7850242585a.64.1796211813113; Wed, 02 Dec 2026
 03:43:33 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-vma-flags-v2-0-bf3fade93064@kernel.org> <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
In-Reply-To: <20261124-late-2026-vma-flags-v2-5-bf3fade93064@kernel.org>
From: Barry Song <baohua@kernel.org>
Date: Wed, 2 Dec 2026 19:43:08 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
X-Gm-Features: Aa3M54o6vCWVVrYfsG9uTpE5r5haNavKKUJmr64OeEiIUJR_fWbVbSAIu3nYYRg
Message-ID: <CAGsJ_4wK_1_pGm4zvYdjdeEBODWXhh_5qBZaPhrhQ_rfKZCOLg@mail.gmail.com>
Subject: Re: [PATCH v2 05/11] fs/coredump: convert vma_dump_size() to use vma_flags_t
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
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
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
	Georgia Garcia <georgia.garcia@canonical.com>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, Mimi Zohar <zohar@linux.ibm.com>, 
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

On Wed, Nov 25, 2026 at 1:10=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Replace use of the legacy vm_flags_t flags with vma_flags_t values when
> determining how much of a VMA to dump.
>
> The flags copied into struct core_vma_metadata remain legacy flags as the=
y
> are consumed by the binfmt handlers.
>
> No functional change intended.
>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
>  fs/coredump.c | 16 ++++++++--------
>  1 file changed, 8 insertions(+), 8 deletions(-)

Reviewed-by: Barry Song <baohua@kernel.org>
