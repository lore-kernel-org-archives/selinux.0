Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662416;
	b=3hYgcAvD4X6YXEB5U3RCN1Wt18f9PQnQrbQMSgqoNccMA4u5DUoxbfVcRWcmCICdHB/q
	 FU4J8Pb0xjPKNOFhM3OMda7oazNYalmhOS6a4n2kZ88EcCafzbQBxoGTqkbzzlrQoFBMx
	 j9Wzz2sieAIyc8t+rZe5E1jqoEOSW4Jg3nj+S2R4yerOvt3gMYq2+jqIUZvEfCAPN8IGe
	 ehilDgV33YBPke2+Zl/YYa5+pnNRPr2E6qjLfJPfQz+UjVCbPYNsOOku/s8K7dcTvE0HI
	 MsBMlR6xW1yxvy1iqUXST1fpJJ0RKtXo/V9MVRDZFdRe5FbTAgQDYGejXpoHoVfV+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Ues5RclmAJNvpXsFYcgriFdEJJv6fLtqkM50Mh74i7Q=;
	b=fLjMxXz7xlolZUxi36rU4v6JkmaFezAf8mmHojNXOa+auHBmJFEJST5L872qtDTSd4/8
	 QtR46P4Qe0wTZq5rNekZ9pCQGib3mE72coHPh/9z6WBLV9h+DBskgGk8h8+Fl9mWbei5b
	 VgUn7Vs49hGmaVQxGhfrtww7xAkmAMC2CKU9BDEFv1sTyXa5UDeVIM6Fmy3n5TlkcRV+6
	 gE682IH03SqLVEoGxUC5LBTIw1r772Y4+rkrvCY7A/Ee6nd7IIXUSuOwXz9UIYe8R83ZQ
	 SZXKJ4TcU/F6uGfydziiyJgsRYevANcdHQfid0qzIiXIR8RcM7PFin/lJxSKI9J0C2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baji7OdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EBB5606A322;
	Mon,  7 Dec 2026 16:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Baji7OdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D731F0093B;
	Mon,  7 Dec 2026 16:53:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662416;
	bh=Ues5RclmAJNvpXsFYcgriFdEJJv6fLtqkM50Mh74i7Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Baji7OdM/lWFVWGpoECjAXcZ9hIYbncQZTIdYvx+wsq2cqR66PSMWYjozjk0D11cu
	 dt3NMw2cs9g/KUtOlF9afCsBGwZ0PJ7WSr4O8BrZAFwULMTvEqsm48Exc5NEbq4cg2
	 DZOlBtuxTrNTeXQdYIkTBPZVwLHZM6Yks6uvOtGhVmixVHywobjbwIUCBlFcemekIb
	 wBPbF6TfG82unP8rsmR+Hht4Sf+Zz4jvIagqFL69zLlxLA33u8DejIN7lVHFHXpY7D
	 cAAgehd0KDyWEj2p/F/93AqHElSFuQ+SxcuSdtWJHo4dQtfDeVeyDHLxvlxTKMIZES
	 7FlgY8H8HxpyQ==
Message-ID: <sashiko-outbox-254520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/20] digest_cache: Add nesting mechanism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-2-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-2-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 16:53:35 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] digest_cache: leak digest_cache_mark_cachep on
  digest_cache_do_init() error
--

commit 68ebdba0d51f14da69c02b330fbf6a834d1d31e2
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Add nesting mechanism

This commit introduces the global digest_cache_cred credentials for internal
file opens and adds digest_cache_managed_file() to identify files opened by
the Integrity Digest Cache.

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> index 78d062b0e3248..14e44e429ced2 100644
> --- a/fs/digest_cache/main.c
> +++ b/fs/digest_cache/main.c

[ ... ]

> @@ -151,6 +195,7 @@ static const struct fsnotify_ops digest_cache_fsnotif=
y_ops =3D {
>  static int __init digest_cache_do_init(void)
>  {
>  	struct fsnotify_group *new_group;
> +	int ret;
> =20
>  	digest_cache_mark_cachep =3D KMEM_CACHE(digest_cache_mark, SLAB_PANIC);
> =20
> @@ -158,8 +203,17 @@ static int __init digest_cache_do_init(void)
>  	if (IS_ERR(new_group))
>  		return PTR_ERR(new_group);
> =20
> +	digest_cache_cred =3D digest_cache_init_cred();
> +	if (!digest_cache_cred) {
> +		ret =3D -ENOMEM;
> +		goto out_group;
> +	}
> +
>  	digest_cache_group =3D new_group;
>  	return 0;
> +out_group:
> +	fsnotify_put_group(new_group);
> +	return ret;
>  }

[Severity: Medium]
Does this leak digest_cache_mark_cachep when digest_cache_init_cred() or
fsnotify_alloc_group() fails?  On failure, digest_cache_group stays NULL so
the slab cache is never used, yet it is never destroyed with
kmem_cache_destroy().  Destroying it on the error unwind path, or creating
the cache after the fallible init steps succeed, would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D4
