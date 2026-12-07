Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661352;
	b=4cl07dXtHFDe+GbCadIVx/FWTmPfcHNPivHFeei7ZlziL191CiHb5fxGuDtbUyudRLhF
	 OnS9wQs5927efl6jj+cvXqEpjKzCCGQekoedIVdudKp/g2Mb5T2cXHd7EiifG+eq05K1W
	 ow2eCKuOGvXoJ1NcB/xQrAgFXdWSXFiuWBx+DRHGnw+efbAlznIhjRYAq/IP0cCXLl3tD
	 KDJOuPZx1CR8xbfXQYoYGQWMO0w+asgE/eqKht5zZbNCpdNq5UEbfD14Ez2neGdHEAMJq
	 6hEd+NJ9gr9oaEkGc7uqpuzOLUinO+xdM6R6uuuQ8M6q/8eQ7lAkMDa0InxuFp6Ybiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=y2/UFUe2B0DMt+fsungZlc09sElAy1w6Q/KvoaffUlc=;
	b=3YIZFRYl505j9aqXUZgAqpwIDlxPUn5XESTAVNB+WNoK8E6Nn+pLBGBFvLIlvvCiyFvZ
	 NDgHlWzFXbfrUL27ZSt+LM3nfpRHm/H1uzJNwfWZ3HKw/aWxVjt2w0awybEyzBmYdHHKr
	 mT4n9FH6p/r7ajXInfepADAmRWdIqwE3AlJFy+UIA+lY6wnWDofWWifnkbPGyZouiRMbi
	 qIDE+T1mRKn1G2LOTLnVwp7DplUKP2rMJXD8ffShIGTPow3fMWg+9+hfVWAA74z8NNgvC
	 u4YJHYPC693sOlyl8xmV7nRQJ3XNndWJTg5uQswbnmU90zoaGFyaG5znU8stiAATuWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUZH5VTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDAC4606A321;
	Mon,  7 Dec 2026 16:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUZH5VTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 387F51F00936;
	Mon,  7 Dec 2026 16:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661351;
	bh=y2/UFUe2B0DMt+fsungZlc09sElAy1w6Q/KvoaffUlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZUZH5VTDlaEA3Byb3+0qy/gu3H4bd1X1llDuubvz0rAxE5Z/fxlsabT3omZvkqvlZ
	 YAaBEYh9NGrp9lg4hOtkyYcqU/+E4Pyu549rx746SM8qVFMZsMvjXraeoTDQlHJvO0
	 x2zNWagVTjFw4kkZD5RvNulth6UbRze0BTwK0fqjkFAueSrr3fJTa0MpcSCHxR3n8G
	 JFTJO1n1p7b6O1Gmnj8Oe2k6/wvOKVbLFcbs351rB7UrpH5I6UZz/1iFHU2xd4Bz0Y
	 dp9T+eutNsldhOegoeBV96FUL4raKC1rpAGVaEHi3F3i1SYgZwdDCskqlzb4DyqQHG
	 y/b8uGGfVaIXQ==
Message-ID: <sashiko-outbox-254485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/20] fs: Introduce the Integrity Digest Cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:35:50 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] digest_cache: single global fsnotify_group serializes mark
  add and eviction
- [Low] digest_cache: digest_cache_put() logs itself instead of its
  caller
- [Low] digest_cache: digest_cache_do_init() omits SLAB_RECLAIM_ACCOUNT
--

commit 8c8935b670bec69240441778e249f9c6b6b73c8b
Author: Roberto Sassu <roberto.sassu@huawei.com>

fs: Introduce the Integrity Digest Cache

This commit introduces the Integrity Digest Cache infrastructure, adding
the digest_cache and digest_cache_mark structures, reference counting
helpers, a dedicated kmem cache, and a global fsnotify group to attach
digest cache marks to inodes.

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> new file mode 100644
> index 0000000000000..78d062b0e3248
> --- /dev/null
> +++ b/fs/digest_cache/main.c
> @@ -0,0 +1,169 @@

[ ... ]

> +struct digest_cache_mark *digest_cache_get_mark(struct inode *inode, boo=
l alloc)
> +{

[ ... ]

> +	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
> +	dig_mark->mark.flags |=3D FSNOTIFY_MARK_FLAG_NO_IREF;
> +
> +	ret =3D fsnotify_add_inode_mark(&dig_mark->mark, inode, 0);

[Severity: Medium]
Can attaching all per-inode marks to the single global digest_cache_group
create a system-wide lock contention bottleneck?

Every first-time mark attachment in fsnotify_add_inode_mark() ->
fsnotify_add_mark() acquires digest_cache_group->mark_mutex and increments
digest_cache_group->refcnt.  Inode eviction (__destroy_inode() ->
fsnotify_destroy_mark()) and filesystem unmounts acquire the same mutex.

On multi-core workloads with frequent cold-inode lookups or inode reclaim,
all CPUs serialize on this global mutex and bounce the group refcount.
Since digest_cache_group is never iterated globally, sharding marks across
multiple fsnotify_group buckets (e.g. hashed by inode) would avoid this.

[ ... ]

> +void digest_cache_put(struct digest_cache *digest_cache)
> +{
> +	_digest_cache_put(digest_cache, __func__, __LINE__);
> +}
> +EXPORT_SYMBOL_GPL(digest_cache_put);

[Severity: Low]
Will __func__ and __LINE__ here always log digest_cache_put() instead of
its caller?

Because digest_cache_put() is an out-of-line function rather than a macro
and static _digest_cache_put() has no other callers, every pr_debug()
message from _digest_cache_unref() reports digest_cache_put and its own
line rather than the actual call site.

Exporting _digest_cache_put() and making digest_cache_put() a macro in
include/linux/digest_cache.h (like digest_cache_ref() and
digest_cache_unref()), or logging _RET_IP_ with %pS, would preserve caller
information.

[ ... ]

> +static int __init digest_cache_do_init(void)
> +{
> +	struct fsnotify_group *new_group;
> +
> +	digest_cache_mark_cachep =3D KMEM_CACHE(digest_cache_mark, SLAB_PANIC);

[Severity: Low]
Should digest_cache_mark_cachep include SLAB_RECLAIM_ACCOUNT?

Every digest_cache_mark sets FSNOTIFY_MARK_FLAG_NO_IREF and is freed by the
VFS inode shrinker on eviction, just like fsverity_info_cachep.  Without
SLAB_RECLAIM_ACCOUNT, its slab pages are allocated from MIGRATE_UNMOVABLE
pageblocks and accounted as NR_SLAB_UNRECLAIMABLE_B.

On inode-heavy workloads this hurts compaction and causes MemAvailable to
under-report reclaimable memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D3
