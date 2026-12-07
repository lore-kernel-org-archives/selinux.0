Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679355;
	b=V+g+k5lQ8b/xO5A+z2kyFl8q2TF6hxrxTOBWGDSIV4ZDNQK7J9Dqq8iEInJ5j5gc8LJy
	 eBT9LTlQw49OS3uIWR6A5IsWrNjWjl48sNpROVrAMf1XSjY3qJ9EuQ2PyTYGXKxnoggGh
	 QDFb8+qKsKeuk3G9eXaTBhGiJlqGjqYTs/8RQL2xjr1v394UHxWhUVClj39c1EoimGXzN
	 1E2WdUCIZelyFXTdhi6enNo7pbiEOnfVnBmxUkHVxAfso7tcoMS/r1jx5bTi2NAYK7+nY
	 +U1n8rZ9h0ZO1XraAORcRR7/fNLBPkiv+AkGMi7fkuOfNjYnhW+ix7T//6ZrpehaneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TrYeU1pZNwm4uLCWaZqUdP04qo8Rld/hNFf4y+vdAb8=;
	b=lUVaataN4Ck1FqRJqhXbrXoRbAvfYcsbOCMH/LV/Q48WF4Z/jNxLAZQulbkYAUMLX2h0
	 gZnMOBZGbUXWhXrcMykjsnJpP1bZPaGQG8yp1DwRQ/TGMpP2Y/E6h0oBjtsfvlp3lI8Aq
	 XZ4fJ9FT6QnKQL6jUkie6BHBF6zeh20BCLvpeLGvWB4KqXX5qEvC4MgMkWvoAzBvRiB4f
	 bnkQoeoGDNnLdkX/i1dBhelPNXe5RFBJwYKOsWCe8mkl6zWV7lRu3Q5zKStafki/kGJ9t
	 2VBMBjqje3j4+oGv7F0Jwhqs223u0paLIVzTgOqYC9PpOEWTdFMo0Jg+WrSCOd/Ne5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnRGf9Kh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E4E606A685;
	Mon,  7 Dec 2026 21:35:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnRGf9Kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD83A1F0093B;
	Mon,  7 Dec 2026 21:35:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679355;
	bh=TrYeU1pZNwm4uLCWaZqUdP04qo8Rld/hNFf4y+vdAb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lnRGf9Khv14B/IWOpJKSu7Zbph5+UfcxdP+arLjx8WsRBr1Hv7ngw99Hs8aZs5haw
	 pQTDt+tjuKlGL3ep2232lHIYfiqnESmQwu/AaXe+ZK11ueKFozzLEJ9YFOdag9Fbrb
	 BsKhEdfDWsdxvkra6U52oii+RddfVWI1e6x7ZqgjUNsxWQQvoBEmYIN44iZ3hu7BdR
	 zp39w/331oDPeVRNdkgomnVUgZUpGiaIYV5m2FuWi5YEo6uBDr6beeb/ZnNvq8cNlr
	 eKuWxMszSA+PyxdlUeUbLuGUnItDN/vS9IxtzBa4dUNBBOweWxOmyaR75DV0/Q06WH
	 cy4pvzMg+zBuQ==
Message-ID: <sashiko-outbox-255180@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 17/20] digest_cache: Track digest lookup results
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-15-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-15-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 21:35:54 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] digest_cache: fast path skips path check and dir move fails to
  reset children
- [Medium] digest_cache: unconditional fsnotify mark attached on every
  lookup
- [Medium] digest_cache: check_path uses current_cred() and globally
  sets RESET on error
- [Low] digest_cache: unnecessary kern_path() on serial mismatch during
  revalidation
- [Low] digest_cache: inverted bool return in
  digest_cache_lookup_revalidate()
- [Low] digest_cache: duplicated result list teardown in
  digest_cache_result_changed()
--

commit 06414880a865fd098460496bd2fbc3ff12900e2f
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Track digest lookup results

This commit tracks per-inode digest lookup results in the fsnotify mark to
add a fast path to digest_cache_lookup_digest() and introduces
digest_cache_lookup_revalidate() so callers can check if a previous lookup
is still valid.

> diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
> index c55d2f111403a..25b57dfa62e9d 100644
> --- a/fs/digest_cache/htable.c
> +++ b/fs/digest_cache/htable.c

[ ... ]

> +u64 digest_cache_lookup_digest(struct file *file_user, const u8 *digest,
> +			       enum hash_algo algo,
> +			       enum digest_cache_types type)
> +{
> +	struct digest_cache *digest_cache, *found;
> +	struct digest_cache_mark *dig_mark;
> +	u64 found_serial =3D 0;
> +	u64 xattr_gen;
> +
> +	if (!S_ISREG(file_inode(file_user)->i_mode) ||
> +	    digest_cache_managed_file(file_user))
> +		return 0;
> +
> +	lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
> +
> +	/* Attach the mark first, to receive the events during the lookup. */
> +	dig_mark =3D digest_cache_get_mark(file_inode(file_user), true);
> +	if (!dig_mark)
> +		return 0;

[Severity: Medium]
Should this attach an fsnotify mark unconditionally before checking whether
the default path or any digest list exists?

digest_cache_get_mark() takes the global digest_cache_group->mark_mutex and
attaches DIGEST_CACHE_FILE_MASK (FS_OPEN | FS_MODIFY | FS_ATTRIB |
FS_MOVE_SELF) until inode eviction.  Even when no digest lists are
configured, every queried file then defeats the fsnotify() fast path.

Each subsequent open, write, attrib, and rename takes srcu_read_lock(), and
FS_ATTRIB takes dig_mark->dig_mutex even when results is empty.  Could
request inodes attach only after a digest list is found, or watch only
FS_ATTRIB?

> +
> +	/* Fast path: search in the digest cache of a valid lookup result. */
> +	digest_cache =3D digest_cache_result_get(file_user, dig_mark, algo, typ=
e,
> +					       false);

[Severity: High]
Can hardcoding check_path to false here cause a regression where revoked
digest lists keep matching indefinitely?

Before this commit, digest_cache_lookup_digest() walked the default path on
every lookup, so replacing or overmounting the digest list directory took
effect immediately.  Now the fast path validates only the cached child file
digest cache serial with check_path disabled.

When the digest list directory is renamed, fsnotify_move() notifies only
the directory inode, so digest_cache_handle_inode_event() sets RESET only
on the directory cache and leaves child file caches valid (and overmounting
delivers no event at all).

Callers that rely on digest_cache_lookup_digest() without calling
digest_cache_lookup_revalidate(..., true) (such as IPE) will then keep
accepting digests from the replaced directory indefinitely.

[ ... ]

> diff --git a/fs/digest_cache/result.c b/fs/digest_cache/result.c
> new file mode 100644
> index 0000000000000..7b6c212024766
> --- /dev/null
> +++ b/fs/digest_cache/result.c

[ ... ]

> +bool digest_cache_lookup_revalidate(struct file *file_user,
> +				    enum hash_algo algo,
> +				    enum digest_cache_types type,
> +				    u64 digest_cache_serial, bool check_path)
> +{
> +	struct digest_cache_mark *dig_mark;
> +	struct digest_cache *digest_cache;
> +	bool valid =3D false;
> +
> +	if (!digest_cache_serial)
> +		return true;
> +
> +	if (!S_ISREG(file_inode(file_user)->i_mode) ||
> +	    digest_cache_managed_file(file_user))
> +		return true;
> +
> +	/* The path walk might take directory locks. */
> +	if (check_path)
> +		lockdep_assert_not_held(&file_inode(file_user)->i_rwsem);
> +
> +	dig_mark =3D digest_cache_get_mark(file_inode(file_user), false);
> +	if (!dig_mark)
> +		return true;
> +
> +	digest_cache =3D digest_cache_result_get(file_user, dig_mark, algo, typ=
e,
> +					       check_path);

[Severity: Medium]
Can an unprivileged caller with check_path set to true poison the globally
shared digest cache?

This is the first path that passes check_path=3Dtrue to
digest_cache_check_reset() -> digest_cache_check_path():

fs/digest_cache/reset.c:digest_cache_check_path() {
	...
	scoped_with_init_fs()
		ret =3D kern_path(digest_cache->path_str, 0, &digest_list_path);
	if (ret < 0) {
		pr_debug("Cannot find path %s\n", digest_cache->path_str);
		return false;
	}
	...
}

scoped_with_init_fs() swaps current->fs but not current->cred, so
kern_path() checks permissions against current_cred().  When the digest
list directory is restricted, an unprivileged caller hits -EACCES and sets
RESET on the shared digest_cache, forcing full reloads for all users.

Overriding credentials with digest_cache_cred around kern_path() and not
treating transient errors like -ENOMEM as a reset would prevent this.

> +	if (digest_cache) {
> +		valid =3D (digest_cache->serial =3D=3D digest_cache_serial);
> +		digest_cache_put(digest_cache);
> +	}

[Severity: Low]
Does calling digest_cache_result_get() before comparing the serial do
unnecessary work when a caller revalidates a superseded serial?

If dig_mark->results already holds a newer serial, digest_cache_result_get()
still runs the xarray lookup and kern_path() (when check_path is true) only
to discard the result.  Comparing result->serial against digest_cache_serial
before calling digest_cache_result_check() would avoid this.

> +
> +	digest_cache_put_mark(dig_mark);
> +	return !valid;
> +}

[Severity: Low]
Returning true when the cached lookup is invalid is the opposite polarity
of standard VFS revalidate helpers like d_revalidate(), which can easily
trip up future callers of this exported API.  Should this return true when
valid, or be named something like digest_cache_lookup_need_revalidate()?

[ ... ]

> +void digest_cache_result_changed(const char *filename,
> +				 unsigned int filename_len,
> +				 struct digest_cache_mark *dig_mark)
> +{
> +	struct digest_cache_result *result;
> +	struct hlist_node *tmp;
> +
> +	lockdep_assert_held(&dig_mark->dig_mutex);
> +
> +	dig_mark->xattr_gen++;
> +
> +	pr_debug("File %.*s, bumped xattr gen to %llu\n", (int)filename_len,
> +		 filename, dig_mark->xattr_gen);
> +
> +	hlist_for_each_entry_safe(result, tmp, &dig_mark->results, list) {
> +		hlist_del(&result->list);
> +		kfree(result);
> +	}
> +}

[Severity: Low]
This loop duplicates digest_cache_result_free() directly below it.  Since
digest_cache_result_free() takes no locks and dig_mark->dig_mutex is already
held here, could this just call digest_cache_result_free(dig_mark)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D17
