Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674906;
	b=xH0pLctY9Gapt28SspfbKyRnj/OpVgEp4iNx7nUaZGvth8Fkq+NsZz9FEFkoHYmfrRHR
	 QuFn94zXX2JH0oHHCXJ8zdE+LuChXvXWQL4V2Zpuljk3VoXjtaXFzRsCB9o7dYp/yaLd3
	 KrDcyZeFk+qaSi65qEamJBb1tbuYJ/5w4ZoNJVVsU3dEs/L03o3HTiXUN+GCL7zw6qc2l
	 0TsXc8T/L6RT28yKW/AxA9rfU+4dNbVt7CgcNNkZoie4TvVRSWDw9YH2jGGp1dMsRQR5f
	 Asb7+Q29hDhfwn0MuV8+KnezPfITlwOKfqQl5iF//uaUJ7HFGzQsrzXwpjcWbnSTzcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0/tKv5qEOHxGa9UyML15IMZN7ZhixOd+aCnhy9PzkNs=;
	b=z1Y7UY3fMIT/ApWdvsFqiiJ7dQj+vGhGy/AGSrigPPhXf4fvwAeJEvC4W3ZF8a7ZloNY
	 kliHofYVkFJe6TBPe4EK9sC9OnqiQLAZkpQ0acxfhj/pj5oV11wsofEBOWTw1bhC7vsUd
	 5nV4f/1XWxDcbUd4pJ+d0AhXsVbRiLSTrwDpI7OuCIDAVw/UyCZSMRIPDrs49hJsFptWc
	 /Y5q9R6eetxlFyYjM2Fl9ESoIOp+JYdQptjJjVtyiktHEZ3b/Lx9ltdB9orSnCOxCRgvz
	 FYydZtdVF1YYJOnw27QGplkKPshnVYZqtt1W371kiDRt4EU57fm5R6paCHsNy7aBJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+P98faa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2615606A31C;
	Mon,  7 Dec 2026 20:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+P98faa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46D821F00936;
	Mon,  7 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674906;
	bh=0/tKv5qEOHxGa9UyML15IMZN7ZhixOd+aCnhy9PzkNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J+P98faaJ5RlpbxiUvfJ+d9BZj45WUmHVNzPOzrInuSylE/3L/MLto8sixlpxZ0wQ
	 HgFXGsdQ+OAUtCJcRfeNqfK8x/nu/0HaBqSduTDAQk9lCOByU8T0x5Y2jsTaMBIMSA
	 h+lh3kseA0EbO9WE07TnTrm/9faml7I31m66p+WEk+15agAte67h0utCDnCbliw2FD
	 tzwl9dP2JPX4R6UEY9YdcXzERrwOqXL7WVxRhdsSTWUPgZsbcs4yQtil2tZ9G3gJ4l
	 tBqL2xIxogrQZeJYX5+y/iz7YpGzIcx916D2nufiF/R1LBmIiflyECqWkIfm2eFedQ
	 7r+K3dy6/SzuQ==
Message-ID: <sashiko-outbox-255005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 14/20] digest_cache: Optimize digest lookup for
 directory digest caches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-12-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-12-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:21:45 +0000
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
- [Medium] digest_cache: eager dir_slots allocation retained on error or
  empty directory
- [Medium] digest_cache: failed dir entry permanently defeats
  dir_entries_added fast path
- [Medium] digest_cache: duplicate file_cache entries in
  digest_cache_dir_htable_add()
- [Medium] digest_cache: dir htable reverses and breaks seq_num lookup
  precedence
- [Low] digest_cache: Kconfig DIGEST_CACHE_DIR_SLOTS lacks
  INTEGRITY_DIGEST_CACHE dep
- [Low] digest_cache: Kconfig DIGEST_CACHE_HTABLE_DEPTH lacks
  INTEGRITY_DIGEST_CACHE
--

commit 9b786641dee07b81a32311de1459023f43d2d36a
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Optimize digest lookup for directory digest caches

This commit adds a hash table to directory digest caches to index file
digest caches by their digests, avoiding a linear scan over all directory
entries during lookup.

> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> index 9fb9781a55eaf..c044582e64796 100644
> --- a/fs/digest_cache/Kconfig
> +++ b/fs/digest_cache/Kconfig
> @@ -50,3 +50,20 @@ config DIGEST_CACHE_TLV_PARSER
> =20
>  	  The format is flexible enough to introduce more fields without
>  	  changing the TLV parser itself.
> +
> +config DIGEST_CACHE_DIR_SLOTS
> +	int "Number of hash table slots in a directory digest cache"
> +	range 1 65536
> +	default 16384

[Severity: Low]
Should DIGEST_CACHE_DIR_SLOTS have "depends on INTEGRITY_DIGEST_CACHE"?
Because fs/Kconfig sources fs/digest_cache/Kconfig unconditionally, Kconfig
currently prompts for this option and writes it to .config even when
INTEGRITY_DIGEST_CACHE is disabled.

[Severity: Low]
Similarly, DIGEST_CACHE_HTABLE_DEPTH earlier in fs/digest_cache/Kconfig
(added in commit "digest_cache: Add hash tables and operations") is also
missing "depends on INTEGRITY_DIGEST_CACHE" and is exposed when
INTEGRITY_DIGEST_CACHE is disabled.

> diff --git a/fs/digest_cache/dir.c b/fs/digest_cache/dir.c
> index 05c9ccf809022..a6ccc6b1a03a0 100644
> --- a/fs/digest_cache/dir.c
> +++ b/fs/digest_cache/dir.c

[ ... ]

> @@ -114,6 +121,10 @@ int digest_cache_dir_add_entries(struct path *digest=
_list_path,
>  	};
>  	int ret;
> =20
> +	ret =3D digest_cache_dir_htable_init(digest_cache);
> +	if (ret < 0)
> +		return ret;
> +
>  	dir_file =3D kernel_file_open(digest_list_path, O_RDONLY,
>  				    digest_cache_cred);
>  	if (IS_ERR(dir_file)) {

[Severity: Medium]
Does allocating dir_slots here pin 128 KiB to 512 KiB of unused memory for
empty or failed directories?

If kernel_file_open() or iterate_dir() fails with a permanent error,
digest_cache_init() sets INVALID_KEEP and leaves the failed digest_cache
(and its dir_slots) pinned on dig_mark->dig_owner until inode eviction.
The same happens for an empty directory, where
digest_cache_dir_lookup_digest() returns early on list_empty() without
touching dir_slots.

Deferring digest_cache_dir_htable_init() until after iterate_dir() succeeds
with at least one regular file would avoid this, since
digest_cache_dir_htable_free() already handles a NULL dir_slots pointer.

[ ... ]

> @@ -157,6 +178,8 @@ digest_cache_dir_entry_create(struct file *file_user,
>  			      struct digest_cache_dir_entry *dir_entry)
>  {
>  	struct digest_cache *cache, *entry_cache;
> +	unsigned int cur_added =3D INT_MAX;
> +	int ret;
> =20
>  	cache =3D digest_cache_create(file_user, dir_path, dir_cache->path_str,
>  				    dir_entry->name, dir_cache->seq_num);
> @@ -177,6 +200,17 @@ digest_cache_dir_entry_create(struct file *file_user,
>  		return entry_cache;
>  	}
> =20
> +	ret =3D digest_cache_dir_htable_add(dir_cache, cache);
> +
> +	spin_lock(&dir_cache->lock);
> +	if (!ret)
> +		/* Pairs with atomic_read_acquire() in dir lookup digest. */
> +		cur_added =3D
> +		  atomic_inc_return_release(&dir_cache->dir_entries_added);
> +
> +	dir_entry->cur_entries_added =3D cur_added;
> +	spin_unlock(&dir_cache->lock);
> +
>  	return cache;
>  }

[Severity: Medium]
Can a single non-digest-list or invalid regular file in the directory
permanently defeat the dir_entries_added fast path?

digest_cache_dir_iter() counts every DT_REG file in dir_num_entries, but if
digest_cache_create() returns NULL (or digest_cache_dir_htable_add() returns
-ENOMEM), dir_entries_added is never incremented.  Then cur_added =3D=3D
digest_cache->dir_num_entries in digest_cache_dir_lookup_digest() can never
become true, so every cache miss falls back to scanning dir_entries,
acquiring dir_cache->lock per entry, and retrying digest_cache_create() on
the failed entry.

> diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
> index 7c011cf6fe112..60ac5f21e97f5 100644
> --- a/fs/digest_cache/htable.c
> +++ b/fs/digest_cache/htable.c

[ ... ]

> +int digest_cache_dir_htable_add(struct digest_cache *dir_cache,
> +				struct digest_cache *file_cache)
> +{
> +	struct digest_cache_entry_dir *entry_dir;
> +	struct digest_cache_entry *entry;
> +	struct digest_cache_htable *h;
> +	unsigned int key;
> +	u32 i;
> +
> +	list_for_each_entry(h, &file_cache->htables, next) {
> +		for (i =3D 0; i < h->num_slots; i++) {
> +			hlist_for_each_entry(entry, &h->slots[i], hnext) {
> +				entry_dir =3D kmalloc_obj(*entry_dir, GFP_KERNEL);
> +				if (!entry_dir)
> +					return -ENOMEM;
> +
> +				entry_dir->cache =3D file_cache;
> +
> +				key =3D digest_cache_hash_key(entry->digest,
> +						CONFIG_DIGEST_CACHE_DIR_SLOTS);
> +				spin_lock(&dir_cache->lock);
> +				hlist_add_head_rcu(&entry_dir->hnext,
> +						   &dir_cache->dir_slots[key]);
> +				spin_unlock(&dir_cache->lock);
> +			}
> +		}
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can digest_cache_dir_htable_add() insert duplicate digest_cache_entry_dir
nodes for the same file_cache into the same dir_slots[key] bucket?

struct digest_cache_entry_dir only stores the file_cache pointer, so when
multiple digests in one file hash to the same slot (for example, a 65536
digest file with the default 16384 slots, or smaller
CONFIG_DIGEST_CACHE_DIR_SLOTS down to 1), each collision adds another
identical entry_dir.  This wastes slab memory and causes
digest_cache_dir_htable_lookup() to repeatedly search the same file_cache
under rcu_read_lock() on a miss.

Deduplicating (file_cache, key) before allocating and inserting would bound
each file_cache to at most one entry per slot.

[Severity: Medium]
Does using hlist_add_head_rcu() here break the ascending seq_num lookup
precedence established by digest_cache_dir_iter()?

Prepending places later-loaded, higher-seq_num file digest caches ahead of
earlier, lower-seq_num ones in dir_slots[key].  When two digest lists share
a digest, digest_cache_dir_htable_lookup() returns the first match from head
to tail, switching the returned cache (and its verification metadata) to the
higher-seq_num list once it is indexed.

In addition, digest_cache_dir_lookup_digest() returns immediately on a
dir_slots hit before scanning unindexed entries in dir_entries, so a
higher-seq_num cache can shadow a lower-seq_num entry that failed
digest_cache_dir_htable_add() or is still being indexed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D14
