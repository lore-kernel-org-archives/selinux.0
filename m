Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663882;
	b=YhJyIhWpVX7BXFVfGD7v/H2Ljzg5yH7HMGSfIVdKz8RqKfYRYgigsm58YkSMDgdO3v2m
	 78okE/l3AfeJmjGsaRuWieukc1Bw+ZEkg6K/0lCir67Tu9Y9E1LausEp2/4MLeiX9eKrB
	 bRiXdNFx2ZhulKJFqXuenOhuUSAZ55MHETp1JiED6q/gTgvQpgnzBvC9wjHxs+zVj0rvU
	 CALsf/boZGt4dEjLry8IY6YlFDAn+Bc/o56L8TcK03ph5n+fKSsoab16nvS29DbjSgUYy
	 jGNjxfTJNLK/XkgMY5JHj4rWBv2qaH8BTdZToLS6OYf6fTUZb01jYjy5ii8LseCfXNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=YfCICO018/nlr9m8MlNnsRrPWZhS6mUwdRsalSTGHEE=;
	b=fEjesoyUevYDK95ASPBsTkDM64NnVs4Ia0k4az8vqouK6+YRIa2RvWBU7o3uXuc3pRW8
	 AHD3HfZtjvOo8/1xcYLKW0mHgKso+xH/YTduFDhrTUNf7tSXloiT7FNouXp91pbJJ2lxA
	 GoSKTgGpDl+rLUSaV8wI4tMYVDPRkSux4fwQ1aGn+uaiZTKJgmJZYHhspf9g6SgLjIVC0
	 ahjCKOpyqLlHCMkQeRjvvrYKF1wqpt6JCLEkX2Bh+r2qQQuu280QNB6G/2QeARTtdO+om
	 cKuOJz4YY5fLf36w8yA5Qpt9mmtaNy+GsWgsgJs/DHWJSltpY/DvT16j/VhywGC+7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO8G+zwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEE6606A31D;
	Mon,  7 Dec 2026 17:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GO8G+zwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 621C81F00936;
	Mon,  7 Dec 2026 17:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663881;
	bh=YfCICO018/nlr9m8MlNnsRrPWZhS6mUwdRsalSTGHEE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GO8G+zwT4fxZA8pBP7NDALiFmSjb9Zg65KE0rpI7KLxjbjRrKolzBiDSUvWGL1s0p
	 k/NOfAaTbEiX+vCDDs5je8zlJ6CuxLYW1vTH1jIhgCKSDeM6hmS6HsgFaNSL2SrFT8
	 Ws6W2rGBVZQ1VsR6t8a6qknyc4L80Us5Tgl7SMOKvEOqU8MUqjqOQZVZy5TlE/VdPt
	 WbX/IySRpKQszIoX82I3DusXbkTw5gKNfiCq4oSoIZWI2UW8Nk9ACC8E8LJbGliebm
	 lY/xOx1G3gt26cfGMKAwmtFxGWjoe7RrQfSX4cRwoiexqHVZR9XSPiKYtqDWzWWV3u
	 Tx/HN9LdZfNZA==
Message-ID: <sashiko-outbox-254578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/20] digest_cache: Create digest caches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-3-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-3-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:18:01 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] digest_cache: path lookups use current_cred() instead of
  digest_cache_cred
- [Medium] digest_cache: global rwsem and false sharing in
  digest_cache_new()
--

commit 95757e6b265b0b4d9321c4bd75dd2bc111d433ad
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Create digest caches

This commit introduces digest_cache_new(), digest_cache_create(),
digest_cache_get(), and digest_cache_get_from_serial() to locate, create,
and index digest caches from the configured default path and optional
trusted.digest_cache.list xattr.

> diff --git a/fs/digest_cache/new.c b/fs/digest_cache/new.c
> new file mode 100644
> index 0000000000000..ca71ab948a156
> --- /dev/null
> +++ b/fs/digest_cache/new.c
> @@ -0,0 +1,104 @@
[ ... ]
> +struct digest_cache *digest_cache_new(struct file *file_user)
> +{
[ ... ]
> +	/* All the changes must be done under down_write() for consistency. */
> +	down_read(&digest_cache_change_sem);
> +	def_path_str =3D kstrdup(digest_cache_def_path_str, GFP_KERNEL);
> +	seq_num =3D atomic64_read(&digest_cache_seq_num);
> +	up_read(&digest_cache_change_sem);

[Severity: Medium]
Can taking the global digest_cache_change_sem across kstrdup() here
become a scalability bottleneck?

Every cold-inode lookup or miss calls digest_cache_new(), doing two global
atomic operations on digest_cache_change_sem and holding the read lock
across a sleeping GFP_KERNEL allocation.  Under memory pressure, direct
reclaim in kstrdup() stalls down_write() and blocks new readers.

In fs/digest_cache/main.c, digest_cache_change_sem also sits in .bss
alongside digest_cache_serials and digest_cache_seq_num without cacheline
isolation.  Dirtying the rwsem in digest_cache_new() therefore bounces the
cacheline used by lockless lookups in digest_cache_get_from_serial().

Publishing the path string and sequence number together in an
RCU-protected immutable struct would avoid both the global rwsem and the
allocation under lock.

> +
> +	if (!def_path_str)
> +		return NULL;
> +
> +	scoped_with_init_fs()
> +		ret =3D kern_path(def_path_str, 0, &default_path);

[Severity: Medium]
Should kern_path() here and lookup_one_positive_unlocked() in
digest_cache_get_path() run under scoped_with_creds(digest_cache_cred)
instead of current_cred()?

Both helpers call inode_permission() with MAY_EXEC, checking DAC and LSM
permissions against the calling task's credentials.  On a root-owned 0700
directory, or under an enforcing LSM policy where confined domains lack
search access, lookup fails with -EACCES before reusing an existing cache.

Wrapping these lookups with scoped_with_creds(digest_cache_cred) would
align path resolution with digest_cache_cred-based file opens.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D5
