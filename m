Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383911;
	b=EiAF/coScPojVRa3q/ApLUfT9EnPu+IKhr+9WOiVJ8OI0NANlwAFYfAU4mHcuWEDxcY2
	 lRYodr9hl/mz/CrKT3LpENeJnYqoJiKHvr6pnjopTrRJjXSEkWtrRKjK3Y3sp62L6UgMs
	 9jUuRlJKgptn5ZQD8aNREdsLDooCr8hAYilgJDsNGvwEHZUU0ovcQm1SObS6BsE3EYZsd
	 LP7YXg0jzb7YMWrLUq9y6sERPCuTqCqqi0GnAH+j0lzw3EGskxT11J8wYiikrx3RSU3+7
	 9ACU8UTeFUv8SVpf531w2fc94UYCok3xuPFNyJqkTKUdexEDVYrhccvmTLN/ld0BkNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EQLfCxec/vtJl0WfgJgJm1K2XUBzslM7QpDnvlnDn8o=;
	b=HjeHe3zOIBWmjESx6trf+amHJT6a9gbOSE4FYEE/OYQWpsA09IDhALgwtDdjlwtbujs9
	 4aCA+igxZnGQDK2VPGWyECmQCmWWWqSt6zYs9itvG+nwqk96c7GatE/MEHm6HFN94vgjR
	 fwkoEJ7I8XWdV0WM8bVjKlUqUscYI30ZrVib7Zsx0qLxvtHJJshJvKS4pMdXqVLRXKxWI
	 DcEzjTKB/NtEE/BYYpObH99f+ymrL18q3ApfvUSJHeB18LS4TGvxOK9Dl4hPbitAQWshF
	 CMf5mYABdBHdc1NtV8YWKapTwfeRqYJFbZI2UMG468knI12a6pA8Ms0VC3ZqIQsJmKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS4vt8Fk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238AB606A31A;
	Sun, 27 Dec 2026 15:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS4vt8Fk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901761F000D9;
	Sun, 27 Dec 2026 15:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383910;
	bh=EQLfCxec/vtJl0WfgJgJm1K2XUBzslM7QpDnvlnDn8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XS4vt8FkfWLBBF35++k3J5e9OrA1Ha+Vzt/W7ZGEx8v9z2CNrfG6eDuPIg4BNdw/e
	 E/ijkCY4YD5hRpoDIjG3Q5yO3YRFLRxnbvzQfn87CCDb1oBq6c29hFGqcZqNQq1wxt
	 RctVFTBjNW1syusOH2M05VUBD16nxcy55OXvK/0WUVP0ekzIz9vxG1b1kJXAnmvMNQ
	 KbgXNdMrj6UFR3txZi0bovlWQ9K2rGJg06ZwGzuclwWE8E0G+c8lVBd4uyddYkdoxh
	 vBAwUvQLDsFfiDfzuUd/eRBSl+icuC+c2J3+KqANuhcv8HTJS/W9qf/ugBdRdUyJjB
	 7MrzVdQcs3CuA==
Message-ID: <sashiko-outbox-289626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 4/4] sysfs: remove the non-lazy private binary files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengfei Zhang" <zhangfeionline@gmail.com>
Cc: devicetree@vger.kernel.org, selinux@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227145429.71634-5-zhangfeionline@gmail.com>
References: <20261227145429.71634-1-zhangfeionline@gmail.com>
 <20261227145429.71634-5-zhangfeionline@gmail.com>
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
Date: Sun, 27 Dec 2026 15:05:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] sysfs: missing ordering and unmarked kobj->sd writes race
  with lazy readdir
--

commit dd8505751a415b63e659e95b7e3c17a52bbd8371
Author: Pengfei Zhang <zhangfeionline@gmail.com>

sysfs: remove the non-lazy private binary files

This commit removes sysfs_create_priv_bin_file() and
sysfs_remove_priv_bin_file() now that all private binary files are
created lazily, and enables lazy directories whenever
kobj_type.priv_bin_ops is set.

> diff --git a/fs/sysfs/dir.c b/fs/sysfs/dir.c
> index f8a5e0eeed1a8..62ee7646f82c4 100644
> --- a/fs/sysfs/dir.c
> +++ b/fs/sysfs/dir.c
> @@ -65,8 +65,7 @@ int sysfs_create_dir_ns(struct kobject *kobj, const str=
uct ns_common *ns)
>  	}
> =20
>  	kobj->sd =3D kn;
> -	if (kobj->ktype && kobj->ktype->priv_bin_ops &&
> -	    kobj->ktype->priv_bin_ops->lookup)
> +	if (kobj->ktype && kobj->ktype->priv_bin_ops)
>  		kernfs_enable_lazy_dir(kn);
>  	return 0;
>  }

[Severity: Medium]
Can a concurrent readdir() observe KERNFS_LAZY_DIR before kobj->sd is
visible and spuriously fail with -ENOENT?

kernfs_create_dir_ns() makes kn visible and active before kobj->sd =3D kn.
In kernfs_enable_lazy_dir(), down_write() is acquire-only on the fast
path and WRITE_ONCE() is relaxed, so kobj->sd =3D kn can reorder past
KERNFS_LAZY_DIR while kernfs_fop_readdir() reads flags locklessly:

CPU0                               CPU1
sysfs_create_dir_ns()
  kernfs_create_dir_ns()
  kobj->sd =3D kn (reordered)
  kernfs_enable_lazy_dir(kn)
    down_write(...)
    WRITE_ONCE(kn->flags,
      ... | KERNFS_LAZY_DIR)
                                   kernfs_fop_readdir()
                                     READ_ONCE(parent->flags)
                                     kernfs_lazy_populate()
                                       ...
                                       sysfs_create_lazy_priv_bin_file()
                                         READ_ONCE(kobj->sd)
                                           <-- NULL, returns -ENOENT
    up_write(...)

On weakly-ordered architectures, sysfs_create_lazy_priv_bin_file() can
read NULL from kobj->sd and fail userspace readdir() on the new
directory with -ENOENT.

In addition, the unmarked kobj->sd =3D kn store here and kobj->sd =3D NULL
in sysfs_remove_dir() (which runs before kernfs_remove(kn) drains active
references) race with lockless READ_ONCE(kobj->sd) in
sysfs_create_lazy_priv_bin_file(), causing KCSAN data races.

Using WRITE_ONCE() for both kobj->sd stores and smp_store_release() when
setting KERNFS_LAZY_DIR in kernfs_enable_lazy_dir() avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227145429.7163=
4-1-zhangfeionline@gmail.com?part=3D4
