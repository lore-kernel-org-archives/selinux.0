Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384198;
	b=mAqEX7H9BNGBNyH5I52tn+VjzrKukUyqzrnQy+zh4Oz2xwdR9KurjREpC/t/YVYhExSv
	 U7PpJX+uf3PLaWMMnqnu4BHTraEtTyf/2b81EpWNqy+esvj6BS4poI0FZz69hr6+6h0LU
	 d1qGlMmW+V19Txt0nQ7iQGKIp/nQszGIYWTiywuwXpDT57B96q9ANMLGctD+t9ebjKg7b
	 +1e32HvanPW5LVnhInwQSevTC6ljyipHUmsZROjcNwFMPSrm10l0wJ3IJ9vHwxvSqNoKh
	 MOkx3Ls+aTpc77WGb/wDkMAffxaXLI51OFqm9TopQWUDlFfBzkKyjiM1IJo/8Oozbmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384198;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UyMTmekeI1RSzlnCn7fdlzOhJKwP2dzEDRmj3kZ1Ogg=;
	b=ou8ynfV9268avPJk0pGEKs2XzlnWADPLjCrDijGq3N1DHWKEdlLrdNyF8XtVdSOjmcnb
	 eWwCqnw2lsjjFh12e3QIZJUOMBpgjZWiALxKszezWoyYPTcBrPYl15/z+FACzvj7n67JK
	 1UQSsginl8fanidYmc/0YFEPPbclZ859s4w/95xL9ZUapHSsJmhQNHzrhcv96X0ymdEdP
	 svBrw3jwwpoT74DiE5ivFobnaxcg+rHTfIL74UHRRq2sfgbWEsrh4wyyOKYVVdJuMaXpl
	 MVjs+Z5cKXWxJC+vGJ9sG1zKiwjTT1zVmRL2HiqFBiD0UhPCPabf+toxKXtS+9NnVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIt5xZzy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1170B606A31A;
	Sun, 27 Dec 2026 15:09:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIt5xZzy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D2191F000D9;
	Sun, 27 Dec 2026 15:09:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384197;
	bh=UyMTmekeI1RSzlnCn7fdlzOhJKwP2dzEDRmj3kZ1Ogg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IIt5xZzyXz22qSLht21l9jLleZYxDoJ95mTN4vJhsSdAXl6Aiq999X+stbNdkd1AQ
	 mlvqS0FYSOTpeOL/bQqrIkc+Fy6meeEliU7V4NaDWyLxNFdQEaLrb7frgKOu5CF01X
	 5mak9f3uM/oWeO0kPtp74i1w2g35zcKVG9NIG5j+O61JTQRUgKrWjGT9LR7EWeHK/u
	 W6R1RLVB0RJeRrvcWk+Ch/pN3DtGw/C6Gh5lzFEDBNPAanpCUQ8WOqhJrJ2o7j8lWj
	 xa+9/KC+qWICwp/ctRkAnfG7hlS6Nn+dBFodUgEVsQEGgpuf7UTzSXqfatl1IgwVB5
	 hONyqZo8eUmjg==
Message-ID: <sashiko-outbox-289629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/4] kernfs: add lazy directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengfei Zhang" <zhangfeionline@gmail.com>
Cc: devicetree@vger.kernel.org, selinux@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227145429.71634-2-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
 <20261227145429.71634-2-zhangfeionline@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 15:09:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] kernfs: lazy lookup/readdir mutates dir timestamps while
  invalidation skips them
- [Medium] kernfs: missing release-acquire ordering for KERNFS_LAZY_DIR
  in readdir
- [Medium] kernfs: readdir calls lazy_populate() on every chunk and
  listing, O(N^2)
- [Low] kernfs: KCSAN data races on kn->flags from lazy directory flag
  accesses
--

commit cd2853bc74ff8cde8a058a1c46f806d015931f51
Author: Pengfei Zhang <zhangfeionline@gmail.com>

kernfs: add lazy directories

This commit adds lazy kernfs directories whose files are created on demand
via new kernfs_syscall_ops.lazy_lookup and .lazy_populate callbacks, along
with kernfs_enable_lazy_dir() and kernfs_invalidate_lazy_dir().

> diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
> index 53b508b19375f..ebfd7e15425fb 100644
> --- a/fs/kernfs/dir.c
> +++ b/fs/kernfs/dir.c
> @@ -1240,6 +1240,69 @@ const struct dentry_operations kernfs_dops =3D {
>  	.d_revalidate	=3D kernfs_dop_revalidate,
>  };
> =20
> +/**
> + * kernfs_invalidate_lazy_dir - make the negative dentries of a director=
y stale
> + * @kn: the directory
> + *
> + * To be called when &kernfs_syscall_ops.lazy_lookup would create a file=
 for a
> + * name that it has been asked for in vain before.
> + */
> +void kernfs_invalidate_lazy_dir(struct kernfs_node *kn)
> +{
> +	struct kernfs_root *root =3D kernfs_root(kn);
> +
> +	down_write(&root->kernfs_rwsem);
> +	kernfs_inc_rev(kn);
> +	up_write(&root->kernfs_rwsem);
> +}
> +
> +/**
> + * kernfs_enable_lazy_dir - make a directory a lazy one
> + * @kn: the directory
> + *
> + * From now on &kernfs_syscall_ops.lazy_lookup is asked for the names th=
at are
> + * not found in @kn, and &kernfs_syscall_ops.lazy_populate is called bef=
ore
> + * @kn is listed. Both are called with an active reference on @kn and wi=
thout
> + * kernfs locks, and create the files with the usual functions. An error=
 fails
> + * the lookup or the listing; that there is no such file is not an error.
> + */

[Severity: Medium]
Does creating lazy files through the usual kernfs functions cause read-only
lookup and readdir operations to mutate the directory's mtime and ctime,
while kernfs_invalidate_lazy_dir() skips updating them?

Every regular creation path goes through kernfs_add_one(), which
unconditionally calls kernfs_dir_update_times(parent).  Whenever
parent->iattr is allocated (for example after setxattr() or SELinux
labeling), the first lookup or readdir of a lazy file overwrites ia_mtime
and ia_ctime as reported by stat().  Conversely, when a new lazy entry
appears, kernfs_invalidate_lazy_dir() only bumps dir.rev and leaves the
directory timestamps unchanged.

> +void kernfs_enable_lazy_dir(struct kernfs_node *kn)
> +{
> +	struct kernfs_root *root =3D kernfs_root(kn);
> +
> +	down_write(&root->kernfs_rwsem);
> +	WRITE_ONCE(kn->flags, kn->flags | KERNFS_LAZY_DIR);
> +	kernfs_inc_rev(kn);
> +	up_write(&root->kernfs_rwsem);
> +}

[Severity: Low]
Can modifying kn->flags on a live directory here and reading it locklessly
in kernfs_fop_readdir() trigger KCSAN data races?

kernfs_lockdep() (called on every kernfs_get_active() and
kernfs_put_active()) and kernfs_ns_enabled() (called outside kernfs_rwsem
from kernfs_create_link()) read kn->flags without READ_ONCE(), racing with
WRITE_ONCE(kn->flags, ...) here.  In the other direction,
kernfs_fop_readdir() reads parent->flags with READ_ONCE() outside
kernfs_rwsem, racing with plain writes to kn->flags in kernfs_activate_one()
and kernfs_remove_self().  Marking the remaining post-publication writers
with WRITE_ONCE() and lockless readers with READ_ONCE() would keep KCSAN
clean.

[ ... ]

> @@ -2078,6 +2157,14 @@ static int kernfs_fop_readdir(struct file *file, s=
truct dir_context *ctx)
>  			return -ENOMEM;
>  	}
> =20
> +	if ((READ_ONCE(parent->flags) & KERNFS_LAZY_DIR) &&
> +	    ctx->pos < INT_MAX) {
> +		int ret =3D kernfs_lazy_populate(parent);
> +
> +		if (ret)
> +			return ret;
> +	}
> +
>  	root =3D kernfs_root(parent);
>  	down_read(&root->kernfs_rwsem);

[Severity: Medium]
Is there a missing release-acquire ordering between
kernfs_enable_lazy_dir() and this lockless READ_ONCE(parent->flags)?

The uncontended down_write() fast path in rwsem_write_trylock() uses
atomic_long_try_cmpxchg_acquire(), which provides acquire semantics only.
On weakly-ordered architectures like arm64, setup stores done by a caller
before kernfs_enable_lazy_dir() can be reordered past WRITE_ONCE(kn->flags,
...), allowing a concurrent readdir() to invoke lazy_populate() before that
state is visible:

CPU0                                CPU1
<caller setup, e.g. kobj->sd =3D kn>
kernfs_enable_lazy_dir(kn)
  down_write(&root->kernfs_rwsem)
  WRITE_ONCE(kn->flags, ...)
                                    kernfs_fop_readdir()
                                      READ_ONCE(parent->flags)
                                      kernfs_lazy_populate(parent)
                                        scops->lazy_populate(parent)
                                          <-- sees uninitialized state
  up_write(&root->kernfs_rwsem)

Unlike kernfs_iop_lookup(), which reads parent->flags under kernfs_rwsem,
kernfs_fop_readdir() bypasses up_write()'s release barrier and can fail
with -ENOENT if the callback observes stale caller state.  Using
smp_store_release() in kernfs_enable_lazy_dir() paired with
smp_load_acquire() here (or checking parent->flags under kernfs_rwsem)
would prevent this reordering.

[Severity: Medium]
Will this invoke kernfs_lazy_populate() on every 4-8 KiB getdents() chunk
and on every subsequent readdir() of the directory?

do_getdents() loops iterate_dir_pass() -> kernfs_fop_readdir() in 4-8 KiB
chunks, and kernfs_name_hash() bounds every resumed ctx->pos to
[2, INT_MAX - 1], so ctx->pos < INT_MAX stays true on every pass until EOF.
Because KERNFS_LAZY_DIR is never cleared and kernfs tracks no populated
state, listing a large lazy directory repeats the full lazy_populate() scan
across chunks (O(N^2) work for a callback that scans all N entries), and
every later readdir() continues taking parent->active on cacheline 0 of
struct kernfs_node under iterate_shared.  Tracking whether the directory
has already been populated until kernfs_invalidate_lazy_dir() is called
would avoid both the repeated scans and the cacheline contention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145429.7163=
4-1-zhangfeionline@gmail.com?part=3D1
