Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665730;
	b=tWkQ8NxcthB9lc3VANedXrKaXtLkCE0yHnBlglG7Td/IKnFPgvmmYSqe1EFyIko8/hzQ
	 C5XQhgUEFjd0QEKqB54ZD1EqDrX6DHUKHmS2Atbocd/P2O7dr/kk/rdrrGqTinLGeCqU2
	 EVOW+ivj2YMVNI/2WnKHfOaC3Fry91Pk+XyoMQU0LTnsDqw50iNEhRgBFy1FjEJiqD9p9
	 oWuaLwAeIoZBYTVbBJhPzMXPd97LPKgemWwvjR8dCbxKtYdM5i+ZHQr5lDXKP8Ikv1dfb
	 QTFMkiOxX5XLVML8JxQLn5Y0XLrsHeu4p//aSuDryi+Py8msfQEgOq9FHMb7dYseQLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2byelCKom+bJM1btbSyLJ6kiFCCZxar21EGgglC1pQk=;
	b=azgfrUdj0l/+oJrX/G2u05B9ELfl34QY51F6JuoLJm+y4YJKsOAHaoxe4UaKdPwDWMo6
	 GVQvn6JNpHYc5KhCybXUOQR226v5VL9cbqoYXFIMx69efxpST1O0VDniGYqG606AnIt1R
	 NtCpfxNpZkvA2JYjDP+sy0yrE1w1AOW7aS5wbxCxNPPNoXQQBWW2VEhTNKPhjyVuDs5hN
	 B5hNZTa1kgScyDUu2LsSbS0vtJwwXvKc35Vy6c4X2jhrNSvY18n9kNEx1nXrEdQSuX/Co
	 qK1sP66uGEYJGm40WfthjYzOPRWynKC29/rGnXsYbnWiJ98tGZYeRAYD7em89gFSDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt7MiUTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE218606A32D;
	Mon,  7 Dec 2026 17:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt7MiUTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0261F00936;
	Mon,  7 Dec 2026 17:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665730;
	bh=2byelCKom+bJM1btbSyLJ6kiFCCZxar21EGgglC1pQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dt7MiUTXcklQFIbzAhuPif/lCYSbxCAx8HH9/z4vyamrLL2XEQ7I0iRa/34ujw2O/
	 lC6mp70m6Zt9CeC6WOWoFsWBBIptnceZCvZtf0NsR5iaeaEsVSTCDIi1Ur7fcpPGdF
	 4nmiY0Gp1wpJnXPlr46vgPZX+RlPTXYwzoy7vq1xP9ND198X8o0gwNhD8MLMY1ZI+Q
	 myi32shD1OOFEgPLh8zwALIKnFSyXxD6660LDb0kWpHR/lrLfa1Ggecl50bCIYp8jf
	 BmK5LVx55ds+n0wwBxJLMnQg5PafminfT/nRI+f1ayHRF3WSKrOaEqG8mUTkyXMjKI
	 QEK9svR8YxiqA==
Message-ID: <sashiko-outbox-254655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 07/20] digest_cache: Add sysfs interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-5-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-5-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:48:49 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] digest_cache: leak digest_cache_mark_cachep on
  digest_cache_do_init() error
- [Medium] digest_cache: embedded NUL bytes bypass newline check in
  default_path_store()
- [Low] digest_cache: missing length bound in default_path_store()
- [Low] digest_cache: embedded NUL bypasses newline check in
  default_path_store()
- [Low] digest_cache: default_path_store() rejects trailing newline on
  sysfs write
--

commit 6b06fd95126bade3a830d0b6571721e01311ad2a
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Add sysfs interface

This commit adds a /sys/kernel/digest_cache/default_path sysfs attribute
allowing root to read and update the default digest list path at runtime,
and allocates digest_cache_def_path_str dynamically during initialization.

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> index 5820019de6413..f02049f45c32e 100644
> --- a/fs/digest_cache/main.c
> +++ b/fs/digest_cache/main.c

[ ... ]

> @@ -592,8 +592,25 @@ static int __init digest_cache_do_init(void)
>  		goto out_group;
>  	}
> =20
> +	digest_cache_def_path_str =3D kstrdup(CONFIG_DIGEST_CACHE_DEFAULT_PATH,
> +					    GFP_KERNEL);
> +	if (!digest_cache_def_path_str) {
> +		ret =3D -ENOMEM;
> +		goto out_cred;
> +	}
> +
> +	ret =3D digest_cache_sysfs_init();
> +	if (ret < 0)
> +		goto out_path;
> +
>  	digest_cache_group =3D new_group;
>  	return 0;
> +out_path:
> +	kfree(digest_cache_def_path_str);
> +	digest_cache_def_path_str =3D NULL;
> +out_cred:
> +	put_cred(digest_cache_cred);
> +	digest_cache_cred =3D NULL;
>  out_group:
>  	fsnotify_put_group(new_group);
>  	return ret;

[Severity: Medium]
Does the error path here leak digest_cache_mark_cachep?

digest_cache_do_init() creates digest_cache_mark_cachep with KMEM_CACHE()
before fsnotify_alloc_group(), digest_cache_init_cred(), kstrdup(), and
digest_cache_sysfs_init(), so a failure in any of those leaves the slab
cache allocated without calling kmem_cache_destroy().

Also, on sysfs_create_group() failure in digest_cache_sysfs_init(),
kobject_put(digest_cache_kobj) frees the kobject without clearing the
file-scope digest_cache_kobj pointer to NULL.

> diff --git a/fs/digest_cache/sysfs.c b/fs/digest_cache/sysfs.c
> new file mode 100644
> index 0000000000000..2594c8caa780b
> --- /dev/null
> +++ b/fs/digest_cache/sysfs.c

[ ... ]

> +static ssize_t default_path_store(struct kobject *kobj,
> +				  struct kobj_attribute *attr,
> +				  const char *buf, size_t buf_len)
> +{

[ ... ]

> +	if (buf[buf_len - 1] =3D=3D '\n') {
> +		pr_err("Default path ending with newline\n");
> +		return -EINVAL;
> +	}

[Severity: Low]
Should default_path_store() strip a trailing newline instead of rejecting
it with -EINVAL?

default_path_show() appends a newline via sysfs_emit(buf, "%s\n", ...), so
rejecting a trailing newline breaks standard shell usage (such as echo
/path > /sys/kernel/digest_cache/default_path) and violates the read/write
buffer symmetry described in Documentation/filesystems/sysfs.rst.

> +
> +	new_default_path_str =3D kstrndup(buf, buf_len, GFP_KERNEL);
> +	if (!new_default_path_str)
> +		return -ENOMEM;

[Severity: Medium]
Can an embedded or trailing NUL byte bypass the newline check and silently
truncate the stored path?

kernfs_fop_write_iter() copies raw userspace bytes without filtering NUL
bytes, while kstrndup() stops at the first NUL via strnlen().  Writing
"/etc/digest_lists\n\0" passes the buf[buf_len - 1] =3D=3D '\n' check and
stores a newline-terminated path that breaks later kern_path() lookups in
digest_cache_new(), while writing "/etc/a\0/etc/b" silently truncates the
path to "/etc/a" and still returns buf_len.  Rejecting embedded NUL bytes
with memchr(buf, '\0', buf_len) would avoid both.

[Severity: Low]
Is default_path_store() missing an upper bound on buf_len?

kernfs_fop_write_iter() permits writes up to PAGE_SIZE bytes, so a path of
PATH_MAX bytes or longer is accepted and bumps digest_cache_seq_num even
though kern_path() in digest_cache_new() will always fail with
-ENAMETOOLONG.  A path of PAGE_SIZE - 1 bytes or longer is also silently
truncated by sysfs_emit(buf, "%s\n", ...) in default_path_show().  Bounding
buf_len to min_t(size_t, PATH_MAX - 1, PAGE_SIZE - 2) would prevent both.

[Severity: Low]
Does checking buf[buf_len - 1] =3D=3D '\n' disagree with kstrndup() when the
input contains a NUL terminator?

Because kstrndup() uses strnlen(buf, buf_len), writing a NUL-terminated
string such as "/etc/digest_lists\n\0" has buf[buf_len - 1] =3D=3D '\0',
bypassing the documented trailing-newline rejection and storing a path
ending in '\n'.  Validating against strnlen(buf, buf_len) or rejecting
embedded NUL bytes would close this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D7
