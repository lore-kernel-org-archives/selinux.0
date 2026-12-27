Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384124;
	b=0enb/1YZbOoM/RqL9iDS9fdhzPUVPonvAXTVLzmc1Nnxoa/z64Y/eYlo0X6yjTrKK9Fr
	 0zTOkehS2tCht0cSOi5EznaRoMrzh5WM8wI0cy3EeQHfiARzGE0h1Wb0fzwQgOQ7u/bkX
	 p+4AfSAXM4/4OTmQqir6zBsXFDE4mva38htigdknTUfbfAtQ0qGltxRjbZRCSu9uDrk5Q
	 ej4hXzJnhpKg7h5hEf6IqK2bPZQr1bTm3iiCmFSjrj5EGBBwvoQO/NGD77RtGVtJYKxzP
	 UOuP/GsU19VBpmsrOtupuyBxZWANocL29p1v8dsmNu/ndnqGmVx72db1tB+tX5SZY+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7GYFR+gEGJEOqYYxRRbPAsZZgBub82cuVM8SD2lKtCw=;
	b=mBOB0+dX/uF9uQsFq7bhuFzTtrnvKf5doPVGOd7kTSAWuA6z9aqhSBA1IOBqZ8XD7hNj
	 S+WL0utc2lN+HOnAUyKwn99VOEVVSlQQ8vU/z14Pij645oieJ0VgdwNZhc9cUttXE2n9X
	 9FsX0NG7HIwX9YRkt/FvkrCUKNMZBfyYVqIph7XoofNxRXxiAmisLuP8sbKfRxB7BxmfE
	 sKjVRg/Jul09VaBH5m/tStpp5JZQ1xd2CWPiwZ3jiBctugcHYERsOgIjsQc9K2vcp8v79
	 bq5/0paoYY4wcpJ/KOYTQShdyeW10ncjoT6BwoHGukf+sh7CVWwOywX5k00YMR+VkZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Q/XHOo7/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB736606A31A;
	Sun, 27 Dec 2026 15:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/XHOo7/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8091F000D9;
	Sun, 27 Dec 2026 15:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798384123;
	bh=7GYFR+gEGJEOqYYxRRbPAsZZgBub82cuVM8SD2lKtCw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q/XHOo7/XkJfy9by0p76VNDQsujAImj0X3T9jJ3iYHwisFVy3LierUY6HaeGXZzGG
	 yZZbHLM002yZkfQS5kskO72datDXOMXAZNLusduOUnhspDHPkH7WskqTZhMX2pHOKd
	 6xfBRUqRq88PUCTrFY9E0yDsKUyUDrEfW5c+iCsyA9CORTceJ+rYXVp6qGlXqhA7Ui
	 6Ty0acbXTlws2ua16tFY0uTKiGe46X+5Kv7wy2Ch/JmcIT0aiWdrrueARW/jWN4wRT
	 Jxf/zi6HhHWRx5YD1IRzZ1tisj4b2F3Z6R88qaEXJr6ODwRsxCZ+5dWxnqwuN9gU55
	 mAuvc0IcOTYwA==
Message-ID: <sashiko-outbox-289627@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/4] sysfs: add lazy private binary files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengfei Zhang" <zhangfeionline@gmail.com>
Cc: devicetree@vger.kernel.org, selinux@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227145429.71634-3-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
 <20261227145429.71634-3-zhangfeionline@gmail.com>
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
Date: Sun, 27 Dec 2026 15:08:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] sysfs: unmarked kobj->sd stores and missing barrier before
  KERNFS_LAZY_DIR
- [Medium] sysfs: global sysfs_lazy_mutex serializes unrelated lazy dirs
  and drains
- [Medium] sysfs: sysfs_lazy_populate() repopulates dir on every readdir
  call
- [Low] sysfs: inaccurate and incomplete locking contract for lazy priv
  bin ops
--

commit 76ede46dceb7c0066bd67fbc951d230d51e058c7
Author: Pengfei Zhang <zhangfeionline@gmail.com>

sysfs: add lazy private binary files

This commit adds lazy private binary files to sysfs by enabling kernfs
lazy directories for kobjects that define priv_bin_ops->lookup() and
->populate(), wiring sysfs_syscall_ops into sysfs_root, and serializing
lazy file creation and updates with a new sysfs_lazy_mutex.

> diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
> index ffdcd4153c584..f8a5e0eeed1a8 100644
> --- a/fs/sysfs/dir.c
> +++ b/fs/sysfs/dir.c
> @@ -65,6 +65,9 @@ int sysfs_create_dir_ns(struct kobject *kobj, const str=
uct ns_common *ns)
>  	}
> =20
>  	kobj->sd =3D kn;
> +	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
> +	    kobj->ktype->priv_bin_ops->lookup)
> +		kernfs_enable_lazy_dir(kn);
>  	return 0;
>  }

[Severity: Medium]
Can a concurrent readdir() on a newly created lazy directory observe
KERNFS_LAZY_DIR before kobj->sd =3D kn is visible and fail with -ENOENT?

kernfs_create_dir_ns() has already linked kn, and kernfs_enable_lazy_dir()
sets KERNFS_LAZY_DIR with a relaxed WRITE_ONCE() after down_write(), whose
fast path is acquire-only.  Because kernfs_fop_readdir() checks
KERNFS_LAZY_DIR locklessly outside kernfs_rwsem, kobj->sd =3D kn can reorder
past the flag store on weakly-ordered architectures:

CPU0                            CPU1
sysfs_create_dir_ns()
  kernfs_create_dir_ns()
  kobj->sd =3D kn (reordered)
  kernfs_enable_lazy_dir(kn)
    WRITE_ONCE(kn->flags, ...)
                                kernfs_fop_readdir()
                                  READ_ONCE(parent->flags)
                                  sysfs_lazy_populate()
                                    ...
                                    READ_ONCE(kobj->sd) <-- NULL (-ENOENT)

Both kobj->sd =3D kn here and kobj->sd =3D NULL in sysfs_remove_dir() are a=
lso
plain stores racing with READ_ONCE(kobj->sd) in
sysfs_create_lazy_priv_bin_file() without a shared lock, which is a data
race.  Using WRITE_ONCE() for the kobj->sd stores and ordering kobj->sd
before KERNFS_LAZY_DIR (for example with smp_wmb() or smp_store_release())
would close both issues.

> diff --git a/fs/sysfs/file.c b/fs/sysfs/file.c
> index 6cc50b0397815..634893489b301 100644
> --- a/fs/sysfs/file.c
> +++ b/fs/sysfs/file.c

[ ... ]

> @@ -727,6 +728,116 @@ int sysfs_remove_priv_bin_file(struct kobject *kobj=
, const char *name,
>  	return ret;
>  }
> =20
> +/* serializes the creation of lazy files with sysfs_update_priv_bin_file=
() */
> +static DEFINE_MUTEX(sysfs_lazy_mutex);

[ ... ]

> +void sysfs_update_priv_bin_file(struct kobject *kobj, const char *name)
> +{
> +	struct kernfs_node *kn;
> +
> +	mutex_lock(&sysfs_lazy_mutex);
> +	kn =3D kernfs_find_and_get(kobj->sd, name);
> +	if (kn) {
> +		if (sysfs_is_priv_bin_file(kn)) {
> +			kernfs_remove(kn);
> +			/* if this fails, the next lookup creates the file */
> +			kobj->ktype->priv_bin_ops->lookup(kobj, name);
> +		}
> +		kernfs_put(kn);
> +	}
> +	kernfs_invalidate_lazy_dir(kobj->sd);
> +	mutex_unlock(&sysfs_lazy_mutex);
> +}

[Severity: Medium]
Does holding a single global sysfs_lazy_mutex across kernfs_remove() stall
all unrelated lazy sysfs directories?

kernfs_remove() sleeps in kernfs_drain() until active readers of kn finish,
so any active reader on one updated file blocks every lazy lookup miss and
readdir() across all other lazy kobjects.  Even without updates, the single
global mutex serializes concurrent readdir() and lookup misses on unrelated
directories.

kernfs_invalidate_lazy_dir() also unconditionally takes a write lock on
root->kernfs_rwsem under sysfs_lazy_mutex, even when kernfs_remove() or
lookup() already updated the directory revision.

[ ... ]

> +static int sysfs_lazy_populate(struct kernfs_node *parent)
> +{
> +	struct kobject *kobj =3D parent->priv;
> +	int ret;
> +
> +	mutex_lock(&sysfs_lazy_mutex);
> +	ret =3D kobj->ktype->priv_bin_ops->populate(kobj);
> +	mutex_unlock(&sysfs_lazy_mutex);
> +	return ret;
> +}

[Severity: Medium]
Should sysfs_lazy_populate() avoid re-populating a directory that has
already been populated?

Because KERNFS_LAZY_DIR is never cleared and ctx->pos stays below INT_MAX
until EOF, kernfs_fop_readdir() calls sysfs_lazy_populate() on every
getdents() call of a multi-buffer listing as well as on every later
readdir() of an already-populated directory.  Each pass takes the global
sysfs_lazy_mutex and calls kernfs_find_and_get() for all N files, turning
a multi-buffer listing into O(N^2 / B) lock and RB-tree work for buffer
capacity B.

[ ... ]

> diff --git a/include/linux/sysfs.h b/include/linux/sysfs.h
> index b18918cda1988..b7a495a855db3 100644
> --- a/include/linux/sysfs.h
> +++ b/include/linux/sysfs.h
> @@ -355,10 +355,30 @@ struct bin_attribute {

[ ... ]

> + * @lookup and @populate are called with a mutex of sysfs held, which
> + * sysfs_update_priv_bin_file() takes as well. So a file that they descr=
ibe
> + * is created before a later change of it is processed.
>   */
>  struct sysfs_priv_bin_ops {

[Severity: Low]
Could the locking contract for lookup(), populate(), and
sysfs_update_priv_bin_file() be documented more accurately here and in
the commit message?

The commit message says the owner needs no lock of its own in the
callbacks, but sysfs_lazy_mutex is not held while the owner mutates its
data before calling sysfs_update_priv_bin_file().  Callbacks still run
concurrently with those mutations and need owner-side synchronization to
read backing structures safely.

Because sysfs_update_priv_bin_file() also acquires sysfs_lazy_mutex, any
lock held across it establishes the order caller_lock -> sysfs_lazy_mutex,
so lookup() and populate() must never acquire that lock or an ABBA
deadlock will occur.  Documenting both constraints in the kernel-doc
would help future callers avoid data races and deadlocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145429.7163=
4-1-zhangfeionline@gmail.com?part=3D2
