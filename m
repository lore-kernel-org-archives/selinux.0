Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671136;
	b=avuWGfv8zF9enTJzJHa7gZjdGrrBiFje5E2ACJPSN2vbpO4w832FCcmBip7VV5wgP4Go
	 axAuIGzPWSnDiAn6yOyAoypHeqmPHSLiIAIiW7MrZS4HiTtVqlK5YrpualT5fb3RCwRo9
	 Qcg6LEFVUXiQ4xKO9RE0qsn+fQWHyv4l6zyZs0au3+4OvZOl5pj0q6SCw76Az/4FoIwQy
	 CetKkxMyqfmpDqD9UH1yN0bwwxotEy76XUjVuxmkLFJt1oe8mIV4BkBFGQiPf1vF+DcTI
	 lHewoux7/b/O2f1h5vVBl/r+cFHPg2kOzgrP/WzwMuSt9Cy6p2vX22vxc/kyg2HnM9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KCVm+G71RzvMZy4TCxkSKJZolkWdILnI8u6T0nw0kR8=;
	b=Vvj2yQxd35glDkiZ1DZ3WU4r2MG0VUD3ZBf5/M3wiq3gGXeDuDepSfh+RozKN0JMLjoR
	 qe5DXGXVj4kEND8ahy6PutnbFLTfJ7iugOPg374Z4dLlB7xQT21WAANqWBmcbQGswG4eX
	 4zstNDtnshTWfzAK1ejjmkqK/YpY2qJVUZCTmzgSW/X+ZI/hlRNCJwFfQx/TaEjE6oXgC
	 hOSn4z8vj876uWjCf8xL9ujyfyOyGFavOuiV0jHYBYsNeML7wDzJOdi4MpWip8V5sq3/Q
	 x3SlTVIsdzQFWnkCq3PoQa2tWmixu/5uMiX5rnlr2Y3flEx46ScfIUr7O8uh+9t0eTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNwkeyEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BC3606A31D;
	Mon,  7 Dec 2026 19:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bNwkeyEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3D9E1F00A07;
	Mon,  7 Dec 2026 19:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671136;
	bh=KCVm+G71RzvMZy4TCxkSKJZolkWdILnI8u6T0nw0kR8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bNwkeyELdjGWYkXZWZ/gncdXeX/BzLt7UXv8zmUAxnljAJzlsVKPV1/KUrVW40wvb
	 BW/xD/Wnn6J0m6QXpTrOkEu6Oz15dZiCMT200VWBV4+dW7iUm7wDjzHhxIG1NlORH9
	 w4UYJ0FWq4un3cihMtOYxz2E/ZOs9u6PE/aXxFosMKK7SwSA36229WDKHmgzZhXZBC
	 3HIzCNQiABxNjxf0XTaehPBPIKupgQfi6y7pmTz7Jt9IIW+X8cDNOi+Ik0Q6L/yF1O
	 VHVBtAlFxdy9/SZPEOMcnl9SO0eH63H/HZJriD6TR1FiZkQGwdSKjqWrsyu2AtALqE
	 m/oVHC407kWCQ==
Message-ID: <sashiko-outbox-254863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 11/20] digest_cache: Populate the digest cache from a
 digest list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-9-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:18:55 +0000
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
- [High] digest_cache: kernel_file_open() in caller context poisons
  INVALID_KEEP
- [Medium] digest_cache: partial htables retained on
  digest_cache_populate() error
- [Medium] ipe: READING_DIGEST_LIST as IPE_OP_INVALID triggers WARN and
  denies loading
- [Medium] selinux: BUILD_BUG_ON_MSG bumped without handling
  READING_DIGEST_LIST
- [Medium] digest_cache: digest_cache_populate() reads file before
  checking parser
- [Low] digest_cache: GPL-2.0 modsig.c linked into Dual MIT/GPL module
--

commit b862ea8f267946ac5068e3f48f2c2c52d99bf5d6
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Populate the digest cache from a digest list

This commit adds digest_cache_populate() to open a digest list, read it via=
 a
workqueue item with the new READING_DIGEST_LIST file type, strip any append=
ed
module-style signature, and parse the digests into the digest cache.  It al=
so
updates SELinux and IPE hooks for the new kernel_read_file_id value.

[ ... ]

> diff --git a/fs/digest_cache/modsig.c b/fs/digest_cache/modsig.c
> new file mode 100644
> index 0000000000000..d7cc2e284dbc0
> --- /dev/null
> +++ b/fs/digest_cache/modsig.c
> @@ -0,0 +1,67 @@
> +// SPDX-License-Identifier: GPL-2.0

[Severity: Low]
modsig.c is licensed GPL-2.0 only and linked into digest_cache.o, while
fs/digest_cache/main.c declares MODULE_LICENSE("Dual MIT/GPL") and the
other files in fs/digest_cache/ are Dual MIT/GPL.  Should the
MODULE_LICENSE() declaration in main.c be updated to match?

[ ... ]

> diff --git a/fs/digest_cache/populate.c b/fs/digest_cache/populate.c
> new file mode 100644
> index 0000000000000..5046b9728a7a3
> --- /dev/null
> +++ b/fs/digest_cache/populate.c
> @@ -0,0 +1,131 @@

[ ... ]

> +int digest_cache_populate(struct path *digest_list_path,
> +			  struct digest_cache *digest_cache)
> +{
> +	struct digest_cache_read_work w;
> +	struct file *file;
> +	void *data;
> +	size_t data_len;
> +	int ret;
> +
> +	file =3D kernel_file_open(digest_list_path, O_RDONLY, digest_cache_cred=
);
> +	if (IS_ERR(file)) {
> +		pr_debug("Unable to open digest list %s, ret: %ld\n",
> +			 digest_cache->path_str, PTR_ERR(file));
> +		return PTR_ERR(file);
> +	}

[Severity: High]
Can calling kernel_file_open() in the triggering task's context
permanently poison the digest cache for all users?

Unlike kernel_read_file(), kernel_file_open() still runs in current's
context.  Under TOMOYO, tomoyo_file_open() checks tomoyo_domain()
instead of f->f_cred and returns -EPERM if a confined task triggers the
first lookup; fanotify FAN_OPEN_PERM watches or break_lease() can also
return -ERESTARTSYS if current has a pending signal.

digest_cache_init() treats neither -EPERM nor -ERESTARTSYS as transient,
so it sets INVALID_KEEP and pins the failed cache in dig_mark->dig_owner,
breaking lookups for all users until inode eviction.

Moving kernel_file_open() and the xarray store/erase into
digest_cache_read_digest_list() and treating -ERESTARTSYS as transient
would avoid this.

[ ... ]

> +	queue_work(system_dfl_wq, &w.work);
> +	flush_work(&w.work);
> +	destroy_work_on_stack(&w.work);
> +
> +	xa_erase(&digest_cache_files, (unsigned long)file);
> +	fput(file);
> +
> +	ret =3D w.ret;
> +	data =3D w.data;
> +
> +	if (ret < 0) {
> +		pr_debug("Unable to read digest list %s, ret: %d\n",
> +			 digest_cache->path_str, ret);
> +		return ret;
> +	}
> +
> +	data_len =3D digest_cache_strip_modsig(data, ret);
> +
> +	/* Digest list parsers initialize the hash table and add the digests. */
> +	ret =3D digest_cache_parse_digest_list(digest_cache, data, data_len);

[Severity: Medium]
Does digest_cache_populate() need to open, read, and verify the entire
digest list before checking whether a parser is available?

digest_cache_parse_digest_list() resolves the format from
digest_cache->path_str and returns -EAGAIN without inspecting data when
no parser is registered and the caller lacks CAP_SYS_MODULE.

Because digest_cache_init() maps -EAGAIN to INVALID_CLEAR, every
unprivileged lookup while a modular parser is unloaded repeats the open,
kworker flush, vmalloc/vfree, full-file read, and LSM verification.

Checking parser availability before reading the file would avoid this.

> +	if (ret < 0)
> +		pr_debug("Error parsing digest list %s, ret: %d\n",
> +			 digest_cache->path_str, ret);
> +
> +	vfree(data);
> +	return ret;
> +}

[Severity: Medium]
On a parse error, does this leave partially populated hash tables
attached to digest_cache->htables?

Parsers like digest_list_parse_tlv() allocate hash tables and entries
before finishing validation and can fail later with -EBADMSG.  When
digest_cache_init() sets INVALID_KEEP, dig_mark->dig_owner retains its
reference so the partial tables stay pinned until inode eviction.

Calling digest_cache_htable_free(digest_cache) on failure would release
them immediately.

[ ... ]

> diff --git a/security/ipe/hooks.c b/security/ipe/hooks.c
> index d878b52ceec84..274d48476d074 100644
> --- a/security/ipe/hooks.c
> +++ b/security/ipe/hooks.c
> @@ -161,6 +161,10 @@ int ipe_kernel_read_file(struct file *file, enum ker=
nel_read_file_id id,
>  	case READING_X509_CERTIFICATE:
>  		op =3D IPE_OP_X509;
>  		break;
> +	case READING_DIGEST_LIST:
> +		/* No dedicated operation yet, use the global default action. */
> +		op =3D IPE_OP_INVALID;
> +		break;

[Severity: Medium]
Can mapping READING_DIGEST_LIST to IPE_OP_INVALID trigger WARN(1) or
permanently block digest list loading under IPE?

validate_policy() allows IPE policies with no global default action when
all per-operation defaults are set.  Under such a policy,
ipe_evaluate_event() hits WARN(1, "no default rule set for unknown op,
ALLOW it") on every digest list read and fails open.

Under an enforcing policy with a global default deny rule,
ipe_evaluate_event() skips rule evaluation and returns -EACCES with no
way to allow digest lists, causing digest_cache_init() to mark the cache
INVALID_KEEP permanently.

> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index 6c4c64d6e9042..cdd35ae2bd50e 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -4544,7 +4544,7 @@ static int selinux_kernel_read_file(struct file *fi=
le,
>  {
>  	int rc =3D 0;
> =20
> -	BUILD_BUG_ON_MSG(READING_MAX_ID > 8,
> +	BUILD_BUG_ON_MSG(READING_MAX_ID > 9,
>  			 "New kernel_read_file_id introduced; update SELinux!");
> =20
>  	switch (id) {
> @@ -4581,7 +4581,7 @@ static int selinux_kernel_load_data(enum kernel_loa=
d_data_id id, bool contents)
>  {
>  	int rc =3D 0;
> =20
> -	BUILD_BUG_ON_MSG(LOADING_MAX_ID > 8,
> +	BUILD_BUG_ON_MSG(LOADING_MAX_ID > 9,
>  			 "New kernel_load_data_id introduced; update SELinux!");
> =20
>  	switch (id) {

[Severity: Medium]
Should selinux_kernel_read_file() and selinux_kernel_load_data() add a
case for READING_DIGEST_LIST / LOADING_DIGEST_LIST instead of only
bumping the BUILD_BUG_ON_MSG thresholds?

As written, selinux_kernel_read_file() falls through default: break and
returns 0 without checking any SELinux permission on the digest list
file label, contradicting the commit message claim that SELinux handles
READING_DIGEST_LIST.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D11
