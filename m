Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676252;
	b=GUcSm39mIx9mBW3xGqJSKJp8KNfh4gP34s/3+LLDqzZP7P/KyokHu78E1h+dxiyKsIu4
	 sHo7Q/DEEaJAzXI7s5qDbgvTvF44ZYhe/nskYVw/qLvtkNkgCiyVmgwkek82c4mUM+ki9
	 YOHeUMKx8hV4PX4F3wmo0HYgjhnFH+hn3fKe4XGsFwHYWjuNqflCuiN+IqamQUdNZy6ei
	 KqhgKaCoRsMEFAjlvS13f0IPSOE2D2rXesT2LYvPvlgdPWITejmjZDaWpRP1PtWyqRda9
	 JXcwt6dl1T4UZfulHgbo5H7o9uWiNF1z9lszO77LMq3nZDXhu8P5L4/o6Vkyf1mPtVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676252;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SzimfpvJQuLkPl7yduWHvseCw9QQQsQffnA61ScIN6I=;
	b=Kg8x1RZDtCEirJFkmoGxhrD5ByL1YGX6+WBlI9Y3yDuHegSQME2llFqpyK1mrSgxBnGk
	 rfJirBI2rA7r9blXiouL4l7kqpB+f03Q6YAO6lly4gHEKdAoFR2Bl1sbyCfG5d3DR3pLC
	 4gqmygIZLUvtDrVEFijNYuciuYJXUNiTffOZtbqxV934BQdaSEx4Y3rLnORX3kOZwifsR
	 DbyY4gWSYT0++N0D9R3sZSsMkdo4YTiF0i3uQv0MsHbhPuzuagDfnPiRMa8Ngjf7oICHG
	 ee8f1FbICxKodTFQhNYX5GZaf5Dit9QE0Uo0kOW6h1DiZ04IeSldsPwLe+akCQp1gUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WE/tkuoP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE616606A31D;
	Mon,  7 Dec 2026 20:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WE/tkuoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92271F00936;
	Mon,  7 Dec 2026 20:44:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676252;
	bh=SzimfpvJQuLkPl7yduWHvseCw9QQQsQffnA61ScIN6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WE/tkuoP4RCeNqLfxBnO/DOgKXDUz2AthD7nGu+wDe58VsbGGv+VEuywmV4yPH3WS
	 69g6J7157coCpuG8c0fKnCzWo5cuwgZUd9NQdQ0cv1N31uCqL0ahUNafUifmZWZ1p8
	 xOlCxDb6kKgxwibziYjIUf2DSJEroY4gbJ9hGvxLz7sFq2v2uqd+6Ezxh3orzbuXMJ
	 T07xsE/0GB+Y8DRY5SreKr88QG/7GnsEfgEdNazHnYgggU+FZDuaFqGn/JyAnqj/dd
	 HrMC5eObRZoU+HZ8v8xYw0h0nF+cp5O7XkMIr2C2G2CzuR6OHLMzNOZYKsuwPBxX2h
	 hg93+ViKzRkXA==
Message-ID: <sashiko-outbox-255056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 15/20] digest_cache: Prefetch digest lists if
 requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-13-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-13-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:44:08 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] digest_cache: out-of-order measurement and stall on
  signal/error in prefetch
- [Medium] digest_cache: prefetch never disabled when any dir entry
  fails creation/add
- [Medium] digest_cache: digest_cache_dir_lookup_digest() ignores fatal
  signals
- [Medium] digest_cache: persistent O(N) dir_cache->lock scan during
  prefetch lookup
- [Medium] digest_cache: transient xattr errors permanently disable
  prefetching
- [Medium] digest_cache: digest_cache_prefetch_disable() keeps
  DIG_PREFETCH_CHECKED set
- [Medium] digest_cache: holding dig_mutex across __vfs_getxattr() risks
  deadlock
- [Medium] digest_cache: shared dir locks taken on every
  digest_cache_new()
- [Low] digest_cache: make digest_cache_prefetch_is_enabled() static
--

commit adeaf32e181fd7c00b2120daf52bcffb974c9360
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Prefetch digest lists if requested

This commit adds optional sequential prefetching of digest lists in the
default directory, enabled via the trusted.digest_cache.prefetch xattr,
so that digest lists are measured in directory order regardless of when
they are requested.  It caches the prefetch state in digest_cache_mark
and routes labeled-file lookups through digest_cache_dir_lookup_filename()
until all directory entries have been indexed.

> diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
> index a6ccc6b1a03a0..0d850af2e61a0 100644
> --- a/fs/digest_cache/dir.c
> +++ b/fs/digest_cache/dir.c
> @@ -317,6 +317,82 @@ digest_cache_dir_lookup_digest(struct file *file_use=
r,
>  	return found;
>  }

[Severity: Medium]
Does digest_cache_dir_lookup_digest() also need to abort when a fatal
signal interrupts wait_on_bit()?

fs/digest_cache/dir.c:digest_cache_dir_lookup_digest() {
	...
		if (!cache)
			cache =3D digest_cache_dir_entry_create(file_user,
							      dir_cache,
							      &dir_path,
							      dir_entry);

		if (!cache)
			continue;
	...
}

When SIGKILL interrupts wait_on_bit(&digest_cache->flags,
INIT_IN_PROGRESS, TASK_KILLABLE) in digest_cache_init_wait_check(),
digest_cache_dir_entry_create() returns NULL and the loop continues to
the next entry.  The dying task then initializes remaining directory
entries via system_dfl_wq and stalls uninterruptibly in
flush_work(&w.work) inside digest_cache_populate(), measuring them out
of order before exiting.

[ ... ]

> +	list_for_each_entry(dir_entry, &dir_cache->dir_entries, list) {
> +		filename_found =3D !strcmp(dir_entry->name, filename);
> +
> +		spin_lock(&dir_cache->lock);
> +		cache =3D dir_entry->digest_cache;
> +		spin_unlock(&dir_cache->lock);

[Severity: Medium]
Does taking dir_cache->lock on every list entry create unnecessary O(N)
lock contention while prefetching remains enabled?

dir_entry->digest_cache is write-once until digest_cache_dir_free(), so
acquiring dir_cache->lock per entry contends directly with
digest_cache_dir_htable_add(), which takes the same lock once per digest
during indexing.  Because the loop breaks as soon as filename_found is
true, prefetching also stays enabled indefinitely whenever the last
digest list in directory order is never requested.  Reading already-pinned
dir_entry->digest_cache pointers locklessly (for example with READ_ONCE())
would avoid the per-entry lock traffic.

> +		if (!cache)
> +			cache =3D digest_cache_dir_entry_create(file_user,
> +							      dir_cache,
> +							      dir_path,
> +							      dir_entry);
> +
> +		if (filename_found) {
> +			if (cache)
> +				found =3D digest_cache_ref(cache);
> +			break;
> +		}
> +	}

[Severity: High]
Can a NULL return from digest_cache_dir_entry_create() break deterministic
measurement ordering and stall a SIGKILL-terminated task?

CPU0 (entry 0)                    CPU1 (looking up entry 1)
digest_cache_dir_entry_create()
  digest_cache_create(entry 0)
    digest_cache_populate()
      queue_work(system_dfl_wq)
                                  digest_cache_dir_lookup_filename()
                                    digest_cache_dir_entry_create(entry 0)
                                      wait_on_bit(INIT_IN_PROGRESS,
                                                  TASK_KILLABLE)
                                      <SIGKILL -> returns NULL>
                                    /* loop continues to entry 1 */
                                    digest_cache_dir_entry_create(entry 1)
                                      digest_cache_populate()
                                        flush_work(&w.work)
                                          <-- measures entry 1 out of order
                                              and stalls dying task

Because neither !cache nor fatal_signal_pending(current) stops the loop,
a killed task (or a task hitting a transient INVALID_CLEAR error on an
earlier entry) skips ahead and measures later digest lists on an
unsignaled kworker while entry 0 is still in flight.

In addition, digest_cache_new() unconditionally falls back to direct
digest_cache_create() on any NULL return from
digest_cache_dir_lookup_filename().  That bypasses prefetch ordering if
creating or waiting on dir_cache fails or is signaled, and it retries
digest_cache_create() a second time on the same file when filename_found
is true but creation of that entry failed.

> +	/*
> +	 * All entries pinned and indexed: nothing left to prefetch.
> +	 * No acquire needed: nothing here depends on the data published
> +	 * before the _release() in dir entry create.
> +	 */
> +	if (atomic_read(&dir_cache->dir_entries_added) =3D=3D
> +	    dir_cache->dir_num_entries)
> +		digest_cache_prefetch_disable(dir_path, path_str);

[Severity: Medium]
Can prefetching remain permanently enabled if any directory entry fails
creation or hash-table insertion?

digest_cache_dir_iter() counts every regular file in dir_num_entries.  If
digest_cache_create() returns NULL for an entry (such as a malformed or
non-digest-list file), dir_entry->digest_cache stays NULL and
dir_entries_added never reaches dir_num_entries, so every lookup for
subsequent entries repeatedly retries creation on that failing entry.
Likewise, if digest_cache_dir_htable_add() fails with -ENOMEM,
dir_entry->digest_cache is already pinned non-NULL so it is never retried,
yet dir_entries_added is not incremented.

[ ... ]

> diff --git a/fs/digest_cache/new.c b/fs/digest_cache/new.c
> index ca71ab948a156..55ad190f0dfc2 100644
> --- a/fs/digest_cache/new.c
> +++ b/fs/digest_cache/new.c
> @@ -13,6 +13,97 @@
>  #include <linux/xattr.h>
>  #include "internal.h"

[ ... ]

> +bool digest_cache_prefetch_is_enabled(struct path *digest_list_path,
> +				      const char *path_str)

[Severity: Low]
Can digest_cache_prefetch_is_enabled() be marked static and its
declaration removed from fs/digest_cache/internal.h?  It is only called
from digest_cache_new() in this file.

[ ... ]

> +	/*
> +	 * __vfs_getxattr() is called without i_rwsem (per VFS doc), so
> +	 * dig_mutex can be held here without inverting with callers that hold
> +	 * i_rwsem and take dig_mutex (e.g. fsnotify event handlers).
> +	 */
> +	mutex_lock(&dig_mark->dig_mutex);
> +	if (dig_mark->flags & BIT(DIG_PREFETCH_CHECKED))
> +		goto out;
> +
> +	ret =3D __vfs_getxattr(digest_list_path->dentry, inode,
> +			     XATTR_NAME_DIG_PREFETCH, &prefetch_value,
> +			     sizeof(prefetch_value));

[Severity: Medium]
Is it safe to hold dig_mark->dig_mutex across __vfs_getxattr()?

Although the VFS does not hold i_rwsem on entry to ->get(), filesystems
can still block or acquire locks internally.  On FUSE, fuse_getxattr()
waits on the userspace daemon while dig_mutex is held; if the daemon
accesses a file that re-enters digest_cache_new() on the same directory,
both threads deadlock on dig_mutex.

On eCryptFS, ecryptfs_getxattr_lower() acquires inode_lock(lower_inode)
inside __vfs_getxattr().  Because all dig_mutex instances share one
lockdep class and fsnotify callbacks (such as
digest_cache_handle_inode_event() in commit "digest_cache: Reset digest
cache on file/directory change") take dig_mutex under i_rwsem, this
triggers an ABBA lockdep inversion:

CPU0                              CPU1
----                              ----
lock(&dig_mark->dig_mutex)
                                  lock(&lower_inode->i_rwsem)
lock(&lower_inode->i_rwsem)
                                  lock(&dig_mark->dig_mutex)

 *** DEADLOCK ***

CPU0: digest_cache_prefetch_is_enabled() -> __vfs_getxattr() ->
      ecryptfs_getxattr_lower()
CPU1: vfs_setxattr() -> fsnotify_xattr() ->
      digest_cache_handle_inode_event()

Reading the xattr outside dig_mutex and re-checking for concurrent
invalidations after reacquiring it would avoid both issues.

> +	if (ret =3D=3D sizeof(prefetch_value) && prefetch_value =3D=3D '1') {
> +		pr_debug("Prefetching has been enabled for directory %s\n",
> +			 path_str);
> +		dig_mark->flags |=3D BIT(DIG_PREFETCH_ENABLED);
> +	}
> +
> +	dig_mark->flags |=3D BIT(DIG_PREFETCH_CHECKED);

[Severity: Medium]
Should transient errors from __vfs_getxattr() or digest_cache_get_mark()
avoid latching DIG_PREFETCH_CHECKED and avoid falling through to direct
creation?

If __vfs_getxattr() fails with a transient error (such as -ENOMEM from
btrfs_getxattr()), DIG_PREFETCH_CHECKED is still set while
DIG_PREFETCH_ENABLED stays clear, permanently caching prefetching as
disabled for the directory inode.  In both that case and a NULL return
from digest_cache_get_mark(), returning false lets digest_cache_new()
fall through to digest_cache_create() and measure the requested list out
of order.  Only definitive outcomes (-ENODATA, -EOPNOTSUPP, -ERANGE, or
a non-'1' value) should set DIG_PREFETCH_CHECKED, while transient errors
should be propagated.

[ ... ]

> +	mutex_lock(&dig_mark->dig_mutex);
> +	if (dig_mark->flags & BIT(DIG_PREFETCH_ENABLED)) {
> +		pr_debug("Prefetching has been disabled for directory %s\n",
> +			 path_str);
> +		dig_mark->flags &=3D ~BIT(DIG_PREFETCH_ENABLED);
> +	}
> +	mutex_unlock(&dig_mark->dig_mutex);

[Severity: Medium]
Does clearing DIG_PREFETCH_ENABLED while leaving DIG_PREFETCH_CHECKED set
permanently disable prefetching across directory updates and cache resets?

Because digest_cache_prefetch_is_enabled() skips re-reading the xattr
whenever DIG_PREFETCH_CHECKED is set, prefetching will not run again when
dir_cache is later invalidated and rebuilt (for instance after adding new
digest lists to the directory or calling digest_cache_reset_all()), since
child directory changes do not generate an FS_ATTRIB event on the parent
directory.  In addition, if a lookup runs while the directory is still
empty (dir_num_entries =3D=3D 0), the 0 =3D=3D 0 check in
digest_cache_dir_lookup_filename() disables prefetching before any digest
lists are populated.  Scoping the completion state to dir_cache (or
resetting it when dir_cache is replaced) would avoid losing prefetching.

[ ... ]

> @@ -92,6 +194,15 @@ struct digest_cache *digest_cache_new(struct file *fi=
le_user)
>  		 XATTR_NAME_DIGEST_LIST, dentry_user, def_path_str,
>  		 digest_list_filename[0] !=3D '\0' ? digest_list_filename : NULL);
>  create:
> +	if (digest_list_filename[0] !=3D '\0' &&
> +	    digest_cache_prefetch_is_enabled(&default_path, def_path_str)) {
> +		digest_cache =3D digest_cache_dir_lookup_filename(file_user,
> +						&default_path, def_path_str,
> +						digest_list_filename, seq_num);
> +		if (digest_cache)
> +			goto out;
> +	}

[Severity: Medium]
Does calling digest_cache_prefetch_is_enabled() here serialize concurrent
labeled-file lookups on the default directory inode even when prefetching
is disabled or finished?

Previously, labeled-file lookups in digest_cache_new() resolved their
child digest list without taking any exclusive lock on the shared default
directory inode.  Now every lookup reaching digest_cache_new() (including
first lookups of distinct files during parallel boot or builds) calls
digest_cache_get_mark() -> fsnotify_find_mark(), acquiring conn->lock and
bouncing mark->refcnt, and then takes dig_mark->dig_mutex just to test
two cached flag bits.  Checking the cached state without taking exclusive
directory locks on the fast path would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D15
