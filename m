Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678046;
	b=aIvrqmppoJDvtANrGecp4ty2dwFwgDs0CnRLxkAynxVBZqDEEE8xT7bm83GdIJdx5C0q
	 r+frtHXPf4y4Rmp67+yqiSeuEj1S7DtFRYOqAas0RPzgbxn3q/5ysiamnQW3OvskE7hY9
	 rof0ULA8busmuZcgtGBI8ctLY5kBDOVLLvTvYujeVXAk7Mlk64dMKduANmjF2goV13m+v
	 FET9/UesnTSsytB2Z973ALK3kNaabWUa5Y3D8frCbBHzN/eza20Twl0pTk2alIT82kg4a
	 R96c34N6vcUJLqTInKodquaLycSq+8x8SlajefDGPr9mjUGf8PRlTSqcHw/u1aRTwAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=EqnINzEhEH8ZBFVK4xYlCH/t463hIty5Y5B37/O+yE8=;
	b=mtnqJ1krBFblh7VY8B49Og+XXGNg0D7A7r8QMZSxJUzLemoM6hr6B3X2O9J5bcp/sji5
	 Z9/Ssr/R1wLnLQ4mb5dkS8OuwQEJdu2jcXNV1df+jI5PWsptIoQxSRWH9b2cXhXO28NfF
	 toIpa14u7S+FtO3mBvFk1P+Vfi675OdZQIMD6YfYtBfSre13TAtM0gEVjeBSx/sSagbrK
	 sCBkDstWawj/ltkX/N0UN22uPmASWmjiz58mIXztW3Fle0MyaGcaxe+B7nL6lwdF1/U45
	 TPIiiCNGiXyx0hO9r5eqreC6+vmvAYbCJvUOH/c01Fwm9/5Y2q6y9+8Ch28J+xr7qKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSWLdpQp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F1C606A31C;
	Mon,  7 Dec 2026 21:14:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSWLdpQp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3541F00936;
	Mon,  7 Dec 2026 21:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678046;
	bh=EqnINzEhEH8ZBFVK4xYlCH/t463hIty5Y5B37/O+yE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HSWLdpQpXNxC9doJU8NSX7PkvsRo22WdV7Ft490015dvqC8yinzlmHkSakLtVQuBP
	 SMzKBr5zZ7CMShlRgfZvLN8Q33B5JKbceH9wIQtz/nNm3Hha5gc7/nr9zxtA17ick9
	 PP7o03B9zq5LSVOSeXDkpgduTwAKAopvb80vfs9SKZbgKoxwbdlRphFqOxn4Eu6qRW
	 jvFlZfkaBrSRHw955qrO9mplUKIoN9hCs3Tc9ABT8VjQolKS2kwjd8IoOxrwrXQukO
	 DicCRo8Ht4mnpjbktGTAglxdHp/mnuh56UonmIJUuyf1jzt0JVlsrA8j/JiyokewDk
	 p5Bri8HGg3uwA==
Message-ID: <sashiko-outbox-255129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 16/20] digest_cache: Reset digest cache on
 file/directory change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-14-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-14-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:14:05 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [High] digest_cache: digest_cache_get_mark() sets full file mask on
  request inodes
- [High] digest_cache: i_rwsem and dig_mutex lock inversion via
  __vfs_getxattr()
- [Medium] digest_cache: list_empty() bypasses reset check in dir lookup
- [Medium] digest_cache: setting RESET in free_mark leaves
  eviction/unmount race window
- [Medium] digest_cache: dir lookup misses reset child cache on
  non-colliding lookup
- [Medium] digest_cache: synchronous digest_cache_put() under dig_mutex
  stalls fsnotify
- [Medium] digest_cache: dig_mutex vs fs_reclaim lock inversion on
  FS_DELETE_SELF
- [Medium] digest_cache: stale prefetch disable and missing re-enable on
  dir resets
- [Medium] digest_cache: RESET leaves dig_owner pinned in mark and
  blocks queries
- [Medium] digest_cache: rename race during digest_cache_create() drops
  FS_MOVE_SELF
- [Low] digest_cache: missed reset check in
  digest_cache_dir_lookup_digest()
- [Low] digest_cache: digest_cache_create() rebuilds cache with stale
  seq_num
- [Low] digest_cache: false sharing between digest_cache_seq_num and
  rwsem
--

commit 3903b9673c58c008641bb4643277ab66247d33db
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Reset digest cache on file/directory change

This patch adds fsnotify-based invalidation of file and directory digest
caches when watched files or directories change, along with sequence number
checks and digest_cache_reset_all().

> diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
> index 0d850af2e61a0..989f56ec57575 100644
> --- a/fs/digest_cache/dir.c
> +++ b/fs/digest_cache/dir.c

[ ... ]

> @@ -255,6 +259,9 @@ digest_cache_dir_lookup_digest(struct file *file_user,
>  	if (list_empty(&digest_cache->dir_entries))
>  		return NULL;
> =20
> +	if (digest_cache_check_reset(digest_cache, false))
> +		return ERR_PTR(-EAGAIN);
> +
>  	scoped_with_init_fs()
>  		ret =3D kern_path(digest_cache->path_str, 0, &dir_path);

[Severity: Medium]
Does returning early on list_empty(&digest_cache->dir_entries) bypass
digest_cache_check_reset() when an initially empty directory digest cache is
reset?

If a directory digest cache is created while the directory is empty and a
file is later added (FS_CREATE), list_empty() returns NULL before
digest_cache_check_reset() runs.  digest_cache_lookup_digest_noretry() turns
NULL into -ENOENT instead of -EAGAIN, so digest_cache_lookup_digest() exits
with a miss rather than retrying and rebuilding the directory cache.

Moving digest_cache_check_reset() ahead of list_empty() matches
digest_cache_htable_lookup().

[Severity: Low]
Can digest_cache_dir_lookup_digest() also miss a concurrent reset and return
NULL instead of ERR_PTR(-EAGAIN) when kern_path() fails or
digest_cache_create() returns NULL?

If default_path is switched (bumping digest_cache_seq_num) and the old
directory is removed or replaced after the initial reset check, kern_path()
fails or digest_cache_create() returns NULL.  Both error paths return NULL
without re-checking digest_cache_check_reset(), so
digest_cache_lookup_digest() reports a miss instead of retrying on the new
default_path.

[ ... ]

> @@ -312,6 +319,12 @@ digest_cache_dir_lookup_digest(struct file *file_use=
r,
>  			break;
>  	}
>  out:
> +	if (found =3D=3D ERR_PTR(-EAGAIN)) {
> +		pr_debug("Resetting %s due to dir entry RESET\n",
> +			 digest_cache->path_str);
> +		set_bit(RESET, &digest_cache->flags);
> +	}
> +
>  	digest_cache_put(dir_cache);
>  	path_put(&dir_path);
>  	return found;

[Severity: Medium]
Once all directory entries are indexed (cur_added =3D=3D dir_num_entries), =
can a
lookup for a newly added digest miss a child cache that was marked RESET?

When a child digest list file is modified through a hardlink outside the
watched directory (or evicted and modified), only the child file cache gets
RESET while the parent directory cache does not.  Because
digest_cache_dir_htable_lookup() only invokes digest_cache_htable_lookup()
on file caches in dir_slots[key] for the queried digest, looking up a new
digest in a non-colliding bucket returns NULL (-ENOENT) and never resets
dir_cache.

[ ... ]

> @@ -389,6 +407,14 @@ digest_cache_dir_lookup_filename(struct file *file_u=
ser, struct path *dir_path,
>  	    dir_cache->dir_num_entries)
>  		digest_cache_prefetch_disable(dir_path, path_str);
> =20
> +	if (found && digest_cache_check_reset(found, false)) {
> +		pr_debug("Resetting %s due to dir entry RESET\n",
> +			 dir_cache->path_str);
> +		set_bit(RESET, &dir_cache->flags);
> +		digest_cache_put(found);
> +		found =3D NULL;
> +	}
> +
>  	digest_cache_put(dir_cache);
>  	return found;
>  }

[Severity: Medium]
Can calling digest_cache_prefetch_disable() here permanently disable
prefetching across directory resets?

digest_cache_prefetch_disable() runs before checking
digest_cache_check_reset(found, false) and without verifying under dig_mutex
that dir_cache is still the active, un-reset dig_mark->dig_owner.  A thread
finishing the last entry of a stale dir_cache (or an initially empty
directory where 0 =3D=3D 0) clears DIG_PREFETCH_ENABLED while leaving
DIG_PREFETCH_CHECKED set.

In addition, digest_cache_handle_inode_event() only clears
DIG_PREFETCH_CHECKED on non-child FS_ATTRIB events, not on FS_CREATE,
FS_DELETE, FS_MOVED_FROM, FS_MOVED_TO, child resets, or
digest_cache_reset_all().  Subsequent digest_cache_new() calls then skip
directory-order prefetching, breaking deterministic measurement order.

[ ... ]

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> index bb5a5186bd2f1..cac578d2b14b8 100644
> --- a/fs/digest_cache/main.c
> +++ b/fs/digest_cache/main.c
> @@ -65,6 +65,8 @@ struct digest_cache_mark *digest_cache_get_mark(struct =
inode *inode, bool alloc)
> =20
>  	fsnotify_init_mark(&dig_mark->mark, digest_cache_group);
>  	dig_mark->mark.flags |=3D FSNOTIFY_MARK_FLAG_NO_IREF;
> +	dig_mark->mark.mask =3D S_ISDIR(inode->i_mode) ? DIGEST_CACHE_DIR_MASK :
> +						       DIGEST_CACHE_FILE_MASK;
> =20
>  	ret =3D fsnotify_add_inode_mark(&dig_mark->mark, inode, 0);

[Severity: High]
Does setting DIGEST_CACHE_FILE_MASK unconditionally here regress the VFS
open() and write() hot paths for every queried regular file?

digest_cache_begin_query() attaches a persistent mark to each queried reque=
st
inode until eviction.  With FS_OPEN and FS_MODIFY set on
inode->i_fsnotify_mask, every later open() and write() on those files falls
off the fsnotify fast path into srcu_read_lock(&fsnotify_mark_srcu) (two
full smp_mb() barriers) and mark dispatch before
digest_cache_handle_inode_event() discards the event on !dig_owner.

On every write(), send_to_group() in fs/notify/fsnotify.c also
unconditionally writes mark->ignore_mask =3D 0 because
FSNOTIFY_MARK_FLAG_IGNORED_SURV_MODIFY is not set, bouncing the shared
digest_cache_mark cacheline across CPUs under concurrent writers.

Attaching request-inode marks with only the mask they need and upgrading to
DIGEST_CACHE_FILE_MASK via fsnotify_modify_mark_mask() in
digest_cache_create() when attaching dig_owner avoids this overhead.

[ ... ]

> @@ -463,7 +466,8 @@ struct digest_cache *digest_cache_create(struct file =
*file_user,
>  		goto out_unlock;
> =20
>  	if (dig_mark->dig_owner &&
> -	    test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags)) {
> +	    (test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags) ||
> +	     digest_cache_check_reset(dig_mark->dig_owner, false))) {
>  		digest_cache_put(dig_mark->dig_owner);
>  		WRITE_ONCE(dig_mark->dig_owner, NULL);
>  	}

[Severity: Medium]
Can calling digest_cache_put(dig_mark->dig_owner) while holding
dig_mark->dig_mutex stall fsnotify event delivery and fsnotify_mark_srcu
grace periods?

When dig_mark->dig_owner is the last reference to a populated reset cache,
digest_cache_put() synchronously frees all hash table entries and, for
directory caches, all dir_slots and pinned child caches under dig_mutex.
Concurrent digest_cache_handle_inode_event() calls acquire dig_mutex while
holding srcu_read_lock(&fsnotify_mark_srcu), stalling VFS notifications and
synchronize_srcu(&fsnotify_mark_srcu) callers.

Saving dig_mark->dig_owner to a local variable, clearing it under dig_mutex,
and calling digest_cache_put() after mutex_unlock() avoids holding dig_mutex
across teardown.

[Severity: Medium]
Can a concurrent rename during digest_cache_create() drop FS_MOVE_SELF and
attach a non-RESET digest cache with a stale path_str?

CPU0                                CPU1
digest_cache_create()
  digest_cache_get_path()
  digest_cache_get_mark()
  mutex_lock(&dig_mark->dig_mutex)
  WRITE_ONCE(dig_owner, NULL)
  digest_cache_alloc_init()
                                    rename()
                                      fsnotify_move() -> FS_MOVE_SELF
                                        digest_cache_handle_inode_event()
                                          !READ_ONCE(dig_owner) -> return 0
  WRITE_ONCE(dig_owner, new_cache)  <-- RESET clear, stale path_str

Because digest_cache_get_path() resolves the path before the mark is
attached and dig_owner is NULL during creation and replacement allocations,
FS_MOVE_SELF in this window is lost.  The new cache stays non-RESET with the
pre-rename path_str, so lookups can keep matching a renamed-away digest list
or reuse a cache parsed with the wrong format under the new filename.

[Severity: Low]
When digest_cache_check_reset() evicts dig_mark->dig_owner due to a sequence
number mismatch, does digest_cache_create() immediately rebuild and attach a
new cache stamped with the caller's stale seq_num?

If digest_cache_seq_num increments after digest_cache_dir_lookup_digest()
checks reset and before digest_cache_create() acquires dig_mutex,
digest_cache_create() drops dig_owner for the mismatch and then allocates
and populates a replacement with the same outdated seq_num.  That cache is
immediately rejected with -EAGAIN and either rebuilt again on retry or left
pinned on the old directory inode until eviction.

Checking seq_num against atomic64_read(&digest_cache_seq_num) before
allocating a replacement avoids the wasted allocation and directory scan.

[ ... ]

> @@ -593,13 +601,16 @@ static void digest_cache_free_mark(struct fsnotify_=
mark *inode_mark)
> =20
>  	dig_mark =3D digest_cache_mark_inode(inode_mark);
>  	mutex_destroy(&dig_mark->dig_mutex);
> -	if (dig_mark->dig_owner)
> +	if (dig_mark->dig_owner) {
> +		set_bit(RESET, &dig_mark->dig_owner->flags);
>  		digest_cache_put(dig_mark->dig_owner);
> +	}
> =20
>  	kmem_cache_free(digest_cache_mark_cachep, dig_mark);
>  }
> =20
>  static const struct fsnotify_ops digest_cache_fsnotify_ops =3D {
> +	.handle_inode_event =3D digest_cache_handle_inode_event,
>  	.free_mark =3D digest_cache_free_mark,
>  };

[Severity: Medium]
Does setting RESET only in .free_mark leave a race window after inode
eviction or unmount where stale digest hits are still served?

CPU0                                CPU1
__destroy_inode()
  fsnotify_destroy_marks()
    detach mark from inode
    fsnotify_put_mark()
      queue reaper_work
                                    reopen & modify file (no mark)
                                    digest_cache_htable_lookup()
                                      RESET =3D=3D 0  <-- serves stale dige=
st
fsnotify_mark_destroy_workfn()
  synchronize_srcu(&fsnotify_mark_srcu)
  digest_cache_free_mark()
    set_bit(RESET, ...)

Because FSNOTIFY_MARK_FLAG_NO_IREF allows watched inodes to be evicted while
dig_owner is still referenced, detaching the mark stops notifications
immediately while .free_mark is deferred behind FSNOTIFY_REAPER_DELAY and
synchronize_srcu(&fsnotify_mark_srcu).

Implementing .freeing_mark to synchronously set RESET on
READ_ONCE(dig_mark->dig_owner) under rcu_read_lock() closes this window.

> diff --git a/fs/digest_cache/reset.c b/fs/digest_cache/reset.c
> new file mode 100644
> index 0000000000000..d8e0053aa1746
> --- /dev/null
> +++ b/fs/digest_cache/reset.c

[ ... ]

> +	mutex_lock(&dig_mark->dig_mutex);
> +	if (dig_mark->dig_owner &&
> +	    !test_and_set_bit(RESET, &dig_mark->dig_owner->flags)) {
> +		pr_debug("Resetting %.*s, reason: %s\n", (int)file_name_len,
> +			 file_name_str, digest_cache_event_str(mask, evbuf,
> +							       sizeof(evbuf)));
> +	}

[Severity: Medium]
Does acquiring dig_mark->dig_mutex on FS_DELETE_SELF create a lockdep
lock-ordering inversion with fs_reclaim?

CPU0                              CPU1
----                              ----
lock(&dig_mark->dig_mutex)
                                  lock(fs_reclaim)
lock(fs_reclaim)
                                  lock(&dig_mark->dig_mutex)

 *** DEADLOCK ***

CPU0: digest_cache_create() -> digest_cache_alloc_init() (GFP_KERNEL)
CPU1: prune_dcache_sb() -> shrink_kill() -> dentry_unlink_inode()
      -> fsnotify_inoderemove() -> digest_cache_handle_inode_event()

digest_cache_create() and digest_cache_prefetch_is_enabled() hold dig_mutex
across GFP_KERNEL allocations without memalloc_nofs_save().  If an unlinked
watched directory is still pinned by a hashed negative child dentry when
rmdir() runs, prune_dcache_sb() later evicts that child and shrink_kill()
kills the parent directory, delivering FS_DELETE_SELF under fs_reclaim and
triggering a lockdep splat under CONFIG_PROVE_LOCKING.

[Severity: High]
Does acquiring dig_mark->dig_mutex in digest_cache_handle_inode_event()
invert lock ordering with inode->i_rwsem via
digest_cache_prefetch_is_enabled()?

CPU0                              CPU1
----                              ----
lock(&dig_mark->dig_mutex)
                                  lock(&inode->i_rwsem)
lock(&lower_inode->i_rwsem)
                                  lock(&dig_mark->dig_mutex)

 *** DEADLOCK ***

CPU0: digest_cache_prefetch_is_enabled() -> __vfs_getxattr()
      -> ecryptfs_getxattr_lower()
CPU1: vfs_setxattr() -> fsnotify_xattr()
      -> digest_cache_handle_inode_event()

VFS paths such as vfs_setxattr() hold inode->i_rwsem while invoking fsnotify
hooks.  In the reverse direction, digest_cache_prefetch_is_enabled() holds
dig_mutex across __vfs_getxattr(), which locks lower_inode->i_rwsem on
eCryptfs and performs a synchronous userspace upcall on FUSE (deadlocking if
the FUSE daemon triggers a watched fsnotify event or lookup on the
directory).

Calling __vfs_getxattr() outside dig_mutex avoids this inversion.

[Severity: Medium]
Does setting RESET without detaching dig_mark->dig_owner leave stale digest
caches pinned in memory and block future queries on former digest list
inodes?

Neither digest_cache_handle_inode_event() nor digest_cache_reset_all()
clears dig_mark->dig_owner, so a digest list or directory moved out of
default_path or orphaned by a default_path change keeps its hash tables and
pinned child caches allocated until inode eviction (never on tmpfs/ramfs
while linked).

Furthermore, digest_cache_begin_query() rejects queries whenever
dig_mark_user->dig_owner is non-NULL, so a former digest list inode cannot
be queried by digest_cache_lookup_digest() until eviction.  Detaching
dig_owner under dig_mutex when INIT_IN_PROGRESS is clear and calling
digest_cache_put() after unlocking avoids both issues.

[ ... ]

> +	seq_num =3D atomic64_read(&digest_cache_seq_num);

[Severity: Low]
Can reading digest_cache_seq_num locklessly on every lookup cause false
sharing with digest_cache_change_sem?

In fs/digest_cache/main.c, digest_cache_seq_num is declared immediately
before DECLARE_RWSEM(digest_cache_change_sem) in .bss without __read_mostly
or cacheline alignment, so on non-debug SMP builds both share a 64-byte
cacheline.  Concurrent slow-path digest_cache_new() calls modify
digest_cache_change_sem on down_read()/up_read(), bouncing that cacheline
across CPUs running fast-path digest_cache_check_reset() lookups.

Annotating digest_cache_seq_num with __read_mostly avoids this false sharin=
g.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D16
