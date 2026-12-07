Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668429;
	b=GqFf/+t1+BFVOlJE86wNo6w8Yrfvua7S0bmu7sdljS65VDpR/x84rY7/O/LcrExH5L/A
	 94qv8nBblaQy373nJo60J4swwjTTp1c9miyQzO3bXMX7MuyOA78SUdpImQpI/URyNhVrF
	 QgWb8Cg2idlC4F//ZYmU2IqER9olf/riX4Me1eIQf4ucyHuGqBA6NUFYejmey+c3tcebA
	 1KIbkUImiC1bJgUN3ULkRdP3VmpKN+/DUoNGCWDAQZ7LKltH61CGviCDqKSSj2T8cQQtD
	 lGXRawX/mvHYBMJJo5OUITNFO58WVWEXc+oekEndtdMOK3uyozjyzf+Cyr5jg+vi/BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668429;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gl0FwX28+THOpCpZICXeu/2DmmYFzyJnYsDsqd/EzLs=;
	b=HsilZ+UfX43agBgoCpeomwtBmKmFRgHeAxq4nWjCPwl/8mPMELMAYiIj9VJ63+cxJw6Q
	 c1pl3/TWuvA7+wwSB+oJccPieOqadtbvjvFsKJ4ckoovAr7tsGSNq4RuDKP0Ue+Y1nA/B
	 5CZb2y1OHuJG96hicQijeXMr9dPOFVMXcc81ETPuYOXBvN/Rpzdu2Zs0jwGTj1/21jrb1
	 3oN+6uD6lcIFE75Jrzx1lmUC0q10eF278acfzP1b9fvFcUvKvS7YQyg032XYnku50lTn4
	 9otmOT2qj0H2JMs+cjZzpSWLvVR0dMjmiCzgUpXT/p9VB231tf+upXXLVYMonL1Ek5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuX9i4pe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C37A606A31D;
	Mon,  7 Dec 2026 18:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuX9i4pe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B238E1F0093B;
	Mon,  7 Dec 2026 18:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668429;
	bh=gl0FwX28+THOpCpZICXeu/2DmmYFzyJnYsDsqd/EzLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OuX9i4peHSTZWJl8RehGD8fK98rhoVhbQ1sSaqDje0RtYi8ul5PHPGlUSoGeetwVs
	 FY2pSjGEcFSuONtvoNGYsFPmDK8YkNIyVGOOU48ccq6GwirkVjqLpw7RZRUDiqJvGA
	 yxuTMZlMVx2lt53yaZTefPIOPpJ66bpRG2PwrOhyze3DM+xGg8UPwS0tuWbMEmVhbG
	 +5KqMEAmrddqKQYKqhHABbtmBLIU3aji/YhGzbQ0FMqg4KoS/QBNrKcnA1300L56rX
	 lZkkLBOkn2qnuNu5th1kSiO0/WUVzfZ2B+2SiZ8uRzKgoXU/ClMMFEVe7fHpp9Cw8I
	 iGEo6OfnDJu8Q==
Message-ID: <sashiko-outbox-254745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/20] digest_cache: Allow registration of digest
 list parsers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-7-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-7-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:33:48 +0000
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
- [High] digest_cache: finit_module() deadlock in load_parser() via
  idempotent hash
- [Medium] digest_cache: missing CONFIG_MODULES check in
  digest_cache_parse_digest_list()
- [Medium] digest_cache: incomplete format validation in
  digest_cache_parse_digest_list()
- [Medium] digest_cache: third-party parser path conflicts with Kbuild
  modules_install
- [Low] digest_cache: wrong %zd format specifier for size_t in parsers.c
- [Low] digest_cache: unprefixed public symbols in
  include/linux/digest_cache.h
--

commit caf3eefe98b2d0568bfdb70ae8071262a2b9d88f
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Allow registration of digest list parsers

This commit adds an API for registering and unregistering digest list
parsers, parses digest list filenames to select a parser, and introduces
on-demand parser module loading via ksys_finit_module().

> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> index 0bb3611cf220a..61571afd99392 100644
> --- a/fs/digest_cache/Kconfig
> +++ b/fs/digest_cache/Kconfig
[ ... ]
> @@ -10,7 +11,11 @@ config INTEGRITY_DIGEST_CACHE
> =20
>  	  Digests can be extracted from supported data formats (e.g. a
>  	  TLV-based format). Support for more formats can be added through
> -	  third-party kernel modules.
> +	  third-party kernel modules, named <format>.ko and installed in
> +	  /lib/modules/<kernel ver>/kernel/fs/digest_cache/parsers, either
> +	  compressed with the configured algorithm, or uncompressed
> +	  (e.g. make M=3D<dir> INSTALL_MOD_DIR=3Dkernel/fs/digest_cache/parsers
> +	  modules_install).

[Severity: Medium]
Won't installing third-party parser modules under $(MODLIB)/kernel cause
them to be deleted by an in-tree make modules_install?

scripts/Makefile.modinst unconditionally runs rm -fr $(MODLIB)/kernel when
installing in-tree modules, and places external modules under
$(MODLIB)/updates by default.  Because PARSERS_DIR in
fs/digest_cache/parsers.c only searches
/lib/modules/<release>/kernel/fs/digest_cache/parsers, third-party parser
modules installed as documented here are wiped on kernel module reinstalls,
while modules installed in updates/ cannot be loaded by load_parser().

Could load_parser() also search an external module directory outside
$(MODLIB)/kernel (such as updates/fs/digest_cache/parsers) and Kconfig
point third-party modules there instead?

[ ... ]

> diff --git a/fs/digest_cache/parsers.c b/fs/digest_cache/parsers.c
> new file mode 100644
> index 0000000000000..1726f447e794e
> --- /dev/null
> +++ b/fs/digest_cache/parsers.c
[ ... ]
> +	/* No recursion, digest_cache_get() rejects fds opened by us. */
> +	file =3D kernel_file_open(&path, O_RDONLY, digest_cache_cred);
> +	if (IS_ERR(file)) {
> +		pr_debug("Cannot open %s\n", parser_path);
> +		ret =3D PTR_ERR(file);
> +		goto out_path;
> +	}
> +
> +	ret =3D ksys_finit_module(file, "", flags);
> +	if (ret < 0)
> +		pr_debug("Cannot load module %s\n", parser_path);

[Severity: High]
Can calling ksys_finit_module() here self-deadlock on idem_hash when
userspace loads a parser module via finit_module()?

Opening the file with digest_cache_cred only avoids recursion when the
outer open came from the digest cache itself.  If a CAP_SYS_MODULE task
calls finit_module() on a parser module that is not yet loaded and an
integrity hook during kernel_read_file() looks up a digest list of that
same format, load_parser() re-enters idempotent_init_module() for the same
inode:

finit_module(fd)
  idempotent_init_module()
    idempotent(&idem, file_inode(f))     /* inserts inode in idem_hash */
    init_module_from_file()
      kernel_read_file() -> security_kernel_post_read_file()
        digest_cache_lookup_digest()
          digest_cache_create()          /* sets INIT_IN_PROGRESS */
            digest_cache_parse_digest_list()
              load_parser()
                ksys_finit_module()
                  idempotent_init_module()
                    idempotent_wait_for_completion()  <-- hangs forever

The same dependency also produces a two-task ABBA deadlock if one task
holds idem_hash for the parser module while waiting on INIT_IN_PROGRESS in
digest_cache_init_wait_check(), and another task holds INIT_IN_PROGRESS
while blocked in load_parser() -> idempotent_wait_for_completion().

[ ... ]

> +	if (format !=3D filename) {
> +		if (*format !=3D '-')
> +			return ret;
> +
> +		format++;
> +	}
> +
> +	next_sep =3D strchr(format, '-');
> +	if (!next_sep)
> +		return ret;
> +
> +	format_len =3D next_sep - format;
> +	if (!format_len) {
> +		pr_debug("Format length must be greater than zero\n");
> +		return ret;
> +	}

[Severity: Medium]
Should this also reject format names that start with a digit or exceed
PARSER_MAX_NAME_LENGTH?

digest_cache_parser_name_valid() forbids parser names starting with '0'..'9'
or having length >=3D PARSER_MAX_NAME_LENGTH, so no registered parser can
match them.  For a filename like 0-123-list or an overlong format token,
missing this check here causes unprivileged callers to get -EAGAIN
(re-creating and re-parsing the cache on every lookup) and CAP_SYS_MODULE
callers to attempt a futile load_parser() lookup instead of returning
-EINVAL.

> +	pr_debug("Parsing %s, format: %.*s, size: %zd\n", path_str,
> +		 (int)format_len, format, data_len);

[Severity: Low]
data_len is an unsigned size_t; should this use %zu instead of %zd?

[ ... ]

> +	if (!parser && !retried) {
> +		mod_capable =3D ns_capable_noaudit(&init_user_ns, CAP_SYS_MODULE);
> +		if (mod_capable) {
> +			ret =3D load_parser(format, format_len);
> +			if (ret < 0 && ret !=3D -EEXIST)
> +				return ret;
> +
> +			retried =3D true;
> +			goto retry;
> +		}
> +	}
> +
> +	if (!parser) {
> +		pr_debug("Digest list parser %.*s not found%s\n",
> +			 (int)format_len, format,
> +			 mod_capable ? "" : " (cannot load module)");
> +		return mod_capable ? -ENOENT : -EAGAIN;
> +	}

[Severity: Medium]
Should this fallback be gated on IS_ENABLED(CONFIG_MODULES)?

CONFIG_INTEGRITY_DIGEST_CACHE does not depend on CONFIG_MODULES.  On a
non-modular kernel, an unavailable parser can never be loaded, yet
unprivileged callers keep getting -EAGAIN (triggering repeated digest list
re-reads on every lookup instead of caching -ENOENT), while CAP_SYS_MODULE
callers allocate parser_path and open files under /lib/modules only to hit
the !CONFIG_MODULES ksys_finit_module() stub returning -EOPNOTSUPP.

[ ... ]

> diff --git a/include/linux/digest_cache.h b/include/linux/digest_cache.h
> index 9d6faf3199e76..cd5c1dc9f26b9 100644
> --- a/include/linux/digest_cache.h
> +++ b/include/linux/digest_cache.h
> @@ -13,6 +13,8 @@
>  #include <linux/fs.h>
>  #include <crypto/hash_info.h>
> =20
> +#define PARSER_MAX_NAME_LENGTH 64
> +
[ ... ]
> +typedef int (*parser_func)(struct digest_cache *digest_cache, const u8 *=
data,
> +			   size_t data_len);

[Severity: Low]
Should PARSER_MAX_NAME_LENGTH and parser_func carry a DIGEST_CACHE_ /
digest_cache_ prefix like the rest of include/linux/digest_cache.h?

These generic names are exposed in a public header and risk identifier
collisions in callers or parser modules; PARSER_MAX_NAME_LENGTH is only
used in fs/digest_cache/parsers.c and could also live in internal.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D9
