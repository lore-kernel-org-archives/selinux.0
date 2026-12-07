Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796673942;
	b=3aw5+fJwUD6K9d9fUFEDgrXo1K+HfXhJ9FX49ztRqaAPE6IwsxQZozDGeSr5ZnSqGfez
	 x/IuQnfXUety3cTLn3dBmB3YheI/Giqwq3/L5I0lZlQJJwh6rTUtt0LcETh90FW8MFnYJ
	 chIHwcEn07dTbn9jGB+x6Z9fX44DxKYBqLLtjiz/4aVt5vPPBkbGfNpVc+hb4zlkyeifI
	 FQe11qZNYGci1B3tsr2jGGuSFvVf8MVxXlsD/P8dil2IMWgAhMXVy5LQoRkBfiwTDbNYE
	 csc5MmA67NlMNJeumVJ9ChgaszK4GMm1XiXTz6L6ygrES8ppVQmLcFt4ypBwIeREjtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796673942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=23c1b3I0JVOLbE/bZxiMtmFr7fKmgt3eR/Y2HZYQE4I=;
	b=nf5ksax3i18grJWLuG6974At5VGEyKmd9BsIp4RPKH13DA/xA/VpMgAHKRFhXjj8G6zs
	 7fVOIQmlT/rVdbYN6rQRTzX542c97iEx73xIz48zE88dc0TObxceO6kEhQTj2fAAkw8mm
	 zibZ94I5UmBQSQ2Hi+5UWLA+bR07e24PKSBS8g4T1oN36VPkkk0TK1xnITopCla7cLR3z
	 yaYpO1gC75Y8trgukSENnX+WNCCmh/HkQ3gY/9W4LsCP85Hd0gfqCIXhgxvTedA0T+VCP
	 qnJD82tefVYu3NRb35Wuwv+gR7ePeyXO4tspHhc4VEfFxoONHC5lt4te6382Hb9WNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHT4h6P8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A9F606A336;
	Mon,  7 Dec 2026 20:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHT4h6P8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04AC1F00A04;
	Mon,  7 Dec 2026 20:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796673942;
	bh=23c1b3I0JVOLbE/bZxiMtmFr7fKmgt3eR/Y2HZYQE4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHT4h6P8bYlXmw8AOj9tKIuZhWAes9Tu8FsAHGRbmR34+eeVn2SWH2j75FcEacDKE
	 P/hlIj9T3L199VPXcnPLNzdG1O5nkB0scW3xtjI4hna4x6QUH/1CVh9d+uIyNW5D0h
	 QMZYIGQfh/CiSO+vpyIROvknkqmdUCCTYE80CzXZvub15tffA8z6giN65ia3MUQz8T
	 1GgvxNgSuBd16SoelNnwO2IVNTylOJWsH5Cahaipv2hv9l31iNUg7jAj3dE4VGWpJy
	 u9uA8jzp4w4R2rjm1hBoqQQMd5/cEV6oMJK4yeRJbSvluPd9DQ/edtn6HX5Ls+v2M6
	 XBleOweGdWg5Q==
Message-ID: <sashiko-outbox-254970@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 13/20] digest_cache: Add support for directories
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-11-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-11-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:05:41 +0000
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
- [High] digest_cache: confined task can poison dir cache via caller
  creds
- [Medium] digest_cache: missing inode type check pins caches on special
  files
- [Medium] digest_cache: early empty-list return skips stale dir cache
  -EAGAIN
- [Medium] digest_cache: single iterate_dir() call truncates dir entries
- [Medium] digest_cache: digest_cache_dir_iter() silently skips
  DT_UNKNOWN entries
- [Medium] digest_cache: redundant kern_path() in
  digest_cache_dir_lookup_digest()
- [Medium] digest_cache: digest_cache_dir_entry_create() leaves failed
  entries uncached
- [Low] digest_cache: missing i_rwsem rule in
  digest_cache_lookup_digest_noretry()
- [Low] digest_cache: O(N^2) insertion sort in digest_cache_dir_iter()
  under i_rwsem
--

commit fc13e681969339c83a05663a0e0363d909ceb1e0
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Add support for directories

This commit adds directory digest caches that record the regular files in
a digest list directory and create and search per-entry digest caches on
lookup.  It also adds a retry loop in digest_cache_lookup_digest() when a
directory digest cache changes between get and lookup.

> diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
> new file mode 100644
> index 0000000000000..05c9ccf809022
> --- /dev/null
> +++ b/fs/digest_cache/dir.c
> @@ -0,0 +1,283 @@

[ ... ]

> +static bool digest_cache_dir_iter(struct dir_context *__ctx, const char =
*name,
> +				  int namelen, loff_t offset, u64 ino,
> +				  unsigned int d_type)
> +{

[ ... ]

> +	/* Ignore DT_UNKNOWN. */
> +	if (d_type !=3D DT_REG)
> +		return true;

[Severity: Medium]
Should DT_UNKNOWN entries be silently skipped here?  Local filesystems
that do not populate d_type (such as isofs, udf, jfs, or XFS with ftype=3D0)
will end up with an empty dir_entries list and a zero return from
digest_cache_dir_add_entries(), causing all directory lookups to fail
silently with -ENOENT.

Recording DT_UNKNOWN entries (skipping "." and "..") and verifying
S_ISREG via lookup_one_positive_unlocked() after iterate_dir() releases
i_rwsem would handle those filesystems, or digest_cache_dir_add_entries()
could return an explicit error if d_type is required.

[ ... ]

> +	list_for_each_entry(p, &ctx->digest_cache->dir_entries, list) {
> +		if (seq_num < p->seq_num) {
> +			list_add(&new_entry->list, p->list.prev);
> +			pr_debug("Added %s before %s in dir list\n",
> +				 new_entry->name, p->name);
> +			return true;
> +		}
> +	}
> +out:
> +	list_add_tail(&new_entry->list, &ctx->digest_cache->dir_entries);

[Severity: Low]
Can this insertion sort become a bottleneck on directories with thousands
of sequence-numbered digest lists?  Scanning dir_entries linearly for
every entry performs O(N^2) pointer chasing without cond_resched() while
iterate_dir() holds the directory inode's i_rwsem read lock and concurrent
digest_cache_create() callers wait on INIT_IN_PROGRESS.

Appending entries with list_add_tail() in the actor and sorting once with
list_sort() after iterate_dir() returns would give O(N log N) ordering
outside i_rwsem.

[ ... ]

> +int digest_cache_dir_add_entries(struct path *digest_list_path,
> +				 struct digest_cache *digest_cache)
> +{

[ ... ]

> +	dir_file =3D kernel_file_open(digest_list_path, O_RDONLY,
> +				    digest_cache_cred);
> +	if (IS_ERR(dir_file)) {
> +		ret =3D PTR_ERR(dir_file);
> +		pr_debug("Unable to open digest list directory %s, ret: %d\n",
> +			 digest_cache->path_str, ret);
> +		return ret;
> +	}
> +
> +	ret =3D iterate_dir(dir_file, &buf.ctx);

[Severity: High]
Can an unprivileged confined task permanently poison the shared directory
digest cache by running kernel_file_open() and iterate_dir() under its own
credentials?

During kernel_file_open(), apparmor_file_alloc_security() stores current's
confined label in fctx->label with fctx->allow =3D 0, and
apparmor_file_open() skips setting fctx->allow because digest_cache_cred
is unconfined.  When iterate_dir() calls security_file_permission(),
aa_file_perm() sees confined current and fctx->label with fctx->allow =3D=
=3D 0
and enforces current's AppArmor profile, returning -EACCES.

digest_cache_init() treats -EACCES as a permanent error and sets
INVALID_KEEP on dig_mark->dig_owner, so all subsequent lookups by every
user on the system fail until the directory inode is modified or evicted.
Overriding credentials to digest_cache_cred around the open and
iterate_dir(), or offloading to a kworker as in digest_cache_populate(),
would avoid using the caller's credentials.

> +	if (ret < 0 || buf.ret < 0) {
> +		pr_debug("Failed to iterate directory %s\n",
> +			 digest_cache->path_str);
> +		if (ret =3D=3D 0)
> +			ret =3D buf.ret;
> +	}
> +
> +	fput(dir_file);
> +	return ret;
> +}

[Severity: Medium]
Can a single iterate_dir() call silently truncate dir_entries on
filesystems that return one batch per call?  For example,
fuse_readdir_uncached() on FUSE/virtiofs reads at most one PAGE_SIZE batch
when ctx->count is 0 and returns 0 before EOF, leaving all later digest
lists omitted from dir_entries.

Looping iterate_dir() until no further entries are emitted, as
ovl_dir_read() does, would ensure the full directory is read.

[ ... ]

> +static struct digest_cache *
> +digest_cache_dir_entry_create(struct file *file_user,
> +			      struct digest_cache *dir_cache,
> +			      struct path *dir_path,
> +			      struct digest_cache_dir_entry *dir_entry)
> +{
> +	struct digest_cache *cache, *entry_cache;
> +
> +	cache =3D digest_cache_create(file_user, dir_path, dir_cache->path_str,
> +				    dir_entry->name, dir_cache->seq_num);
> +	if (!cache) {
> +		pr_debug("Digest cache for directory entry %s/%s not created (ignore)\=
n",
> +			 dir_cache->path_str, dir_entry->name);
> +		return NULL;
> +	}

[Severity: Medium]
Does leaving dir_entry->digest_cache as NULL when digest_cache_create()
fails cause repeated work on every later lookup?  For a permanent failure
(INVALID_KEEP, such as a malformed file), every lookup reaching that entry
re-runs path lookup, fsnotify mark lookups, and dig_mutex acquisitions.

For a transient failure (INVALID_CLEAR, such as a hyphenated file with an
unregistered parser accessed by a caller without CAP_SYS_MODULE returning
-EAGAIN), every lookup destroys dig_owner, re-opens the file, reads it via
system_dfl_wq and kernel_read_file(), and reparses it.

[ ... ]

> +struct digest_cache *
> +digest_cache_dir_lookup_digest(struct file *file_user,
> +			       struct digest_cache *digest_cache,
> +			       const u8 *digest, enum hash_algo algo,
> +			       enum digest_cache_types type)
> +{
> +	struct digest_cache *dir_cache, *cache, *found =3D NULL;
> +	struct digest_cache_dir_entry *dir_entry;
> +	struct path dir_path;
> +	int ret;
> +
> +	if (list_empty(&digest_cache->dir_entries))
> +		return NULL;

[Severity: Medium]
Does this early return break the -EAGAIN retry contract when an initially
empty digest list directory is populated or replaced between
digest_cache_get() and digest_cache_dir_lookup_digest()?  Skipping the
kern_path() and digest_cache_create() check returns NULL (-ENOENT) instead
of ERR_PTR(-EAGAIN), so digest_cache_lookup_digest() aborts without
retrying.

> +	scoped_with_init_fs()
> +		ret =3D kern_path(digest_cache->path_str, 0, &dir_path);
> +	if (ret < 0) {
> +		pr_debug("Cannot find path %s\n", digest_cache->path_str);
> +		return NULL;
> +	}
> +
> +	dir_cache =3D digest_cache_create(file_user, &dir_path,
> +					digest_cache->path_str, NULL,
> +					digest_cache->seq_num);

[Severity: Medium]
Is it necessary to call kern_path() and digest_cache_create()
unconditionally here even when every dir_entry->digest_cache is already
populated?  digest_cache_lookup_digest() just called digest_cache_get()
(which already ran kern_path() and digest_cache_create() on the directory)
right before entering this function.

Repeating both on every lookup duplicates the VFS path walk, fsnotify mark
lookups, two dig_mark_user->dig_mutex lock/unlock cycles, and acquisition of
the shared directory inode's dig_mark->dig_mutex.  Resolving dir_path and
checking dir_cache lazily only when an entry has a NULL digest_cache would
avoid this contention in steady state.

[ ... ]

> diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
> index db2b7d25cd405..7c011cf6fe112 100644
> --- a/fs/digest_cache/htable.c
> +++ b/fs/digest_cache/htable.c

[ ... ]

> @@ -271,8 +273,17 @@ int digest_cache_lookup_digest_noretry(struct file *=
file_user,
>  {
>  	struct digest_cache *found;
> =20
> +	if (test_bit(IS_DIR, &digest_cache->flags)) {
> +		found =3D digest_cache_dir_lookup_digest(file_user, digest_cache,
> +						       digest, algo, type);
> +		goto out;
> +	}

[Severity: Low]
Now that digest_cache_lookup_digest_noretry() performs VFS path lookups
and file opens on the IS_DIR path, should its kernel-doc and body document
and assert lockdep_assert_not_held(&file_inode(file_user)->i_rwsem), as
digest_cache_lookup_digest() does?  Without that contract, a caller
invoking this exported function while holding i_rwsem risks an ABBA lock
inversion with VFS operations such as rename.

[ ... ]

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> index cf31a1ff53101..f04de627e800e 100644
> --- a/fs/digest_cache/main.c
> +++ b/fs/digest_cache/main.c

[ ... ]

> @@ -135,8 +138,14 @@ static void digest_cache_init(struct path *digest_li=
st_path,
>  	int ret =3D 0;
> =20
>  	inode =3D d_backing_inode(digest_list_path->dentry);
> -	if (S_ISREG(inode->i_mode))
> +	if (S_ISREG(inode->i_mode)) {
>  		ret =3D digest_cache_populate(digest_list_path, digest_cache);
> +	} else if (S_ISDIR(inode->i_mode)) {
> +		set_bit(IS_DIR, &digest_cache->flags);
> +
> +		ret =3D digest_cache_dir_add_entries(digest_list_path,
> +						   digest_cache);
> +	}

[Severity: Medium]
Can an unsupported inode type end up with a valid-marked empty digest
cache pinned on it?  Unlike digest_cache_new(), the new caller
digest_cache_dir_lookup_digest() passes dir_path from kern_path(..., 0,
&dir_path) straight to digest_cache_create() with filename =3D=3D NULL with=
out
checking S_ISDIR or S_ISREG.

If the directory at path_str is replaced by a symlink, FIFO, socket, or
device node between digest_cache_get() and
digest_cache_dir_lookup_digest(), digest_cache_init() leaves ret at 0,
attaching a digest_cache_mark and pinning an empty valid digest_cache on
that inode until eviction while returning ERR_PTR(-EAGAIN).

Separately, if path_str is replaced by a new directory concurrently with a
default_path change, digest_cache_dir_lookup_digest() passes the old
digest_cache->seq_num and stamps the new directory cache with a stale
sequence number.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D13
