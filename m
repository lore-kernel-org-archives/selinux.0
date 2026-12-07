Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669551;
	b=NJfFapx0Gy7rwPkhygaJEh8vNBNOtPV13ITTQgAfvRXC+krkVmxcIdvKXsfscO5azx2d
	 Cn5zQ82hBLZKyiLa686EN246oCjlJvyQbywiTv712aAziPA9hLiRxI6N8ARSndCCyoCan
	 3UmhD51B7NJmXG+JKHzwBCIvOnj7O0SrOYssFixHdq6vYW1wIAJWWMRb1hSiQ3XobljNb
	 WtDEQ1cuuX/WtRWitiO6emYrfdLzwaFtPXeJ4p/L4M2VxYWO/YmUN+xrYaN9Wf1tJt6EF
	 QB82EsOt2x1pTrcZw2B96qBBJ31hblSS/TFVvKKXgw8q29oIJekyPPASQPyWCQUsS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669551;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=aZW3aX7zayM767fbO/DeFEg/rQR5YHNtKBMueJKlbug=;
	b=E/lcPw+Wvy+HpOm/aHeA/K5d96BxBLn8LBkRUmydpQn97kVvG0RivvqduFjmkSocQ4m+
	 thCBAdNRkh0+dzJhgxN3zfse8QZZuaXGuyYCSc9VvyOy7RKcT8xb9hVTYBsbSEbHIb+45
	 4ml/iONNGySKdB7VhC12nG+EVDuhTjMMpTpzJ+cA+uTzq37ZA6ZpvasKQr9pAdegLRK8f
	 GKramtvNp1Zt1NDNshgNrEA+n9C7PnZ9uOoJXK666x6JB6gc2nSG046o9LcQk7ZO2o0tZ
	 VTjQnH9xA/35YIbLH7VQi90zh3S3/ZoagDNKORK7LbEq+1ahBXWm5SAPAF6rvKgE6fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipcWWJYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD1B606A32D;
	Mon,  7 Dec 2026 18:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipcWWJYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A84661F00936;
	Mon,  7 Dec 2026 18:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669550;
	bh=aZW3aX7zayM767fbO/DeFEg/rQR5YHNtKBMueJKlbug=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ipcWWJYPL3/MBahmZ99+oPc1CZHDiPEnlNPgBig8T69vWpOeyg5CHGkbNY9EgJ6Ix
	 leTZ834EG5VeJh2Yy4wzfBSKMJ3rkbRCHAeq7aqpdzOjcKRxERpZ9REAky4u6EV2fY
	 oqCXiEUZ7yz0qivGc5sC+cP52/Rsdg+lfTMFE+pJpBjAHVtY47/lGzHd0/0wnyDDvL
	 KEOO+SOPxeo8Q3EWZBouHBB+nJzjGbdzxMxKB8/p78hG8neC09Uym3QiJ98lmsOKHH
	 XSmNEYriW4PJHFm4KXu83SdpgLcdmfV308+D2iV8ENmHUt9tSQSQygDkmDpxw4yHBo
	 tuj9M8I8svpvA==
Message-ID: <sashiko-outbox-254791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 10/20] digest_cache: Parse tlv digest lists
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-8-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-8-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:52:30 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] digest_cache: missing select CRYPTO_HASH_INFO for TLV parser
- [Medium] digest_cache: missing duplicate check for
  TLV_DIGEST_LIST_ENTRY_DIGEST
- [Low] digest_cache: incomplete UAPI wire-format docs and unused
  include
- [Low] digest_cache: parse_digest_list_num_entries() lacks data_len
  upper bound
--

commit def7ce6b880b4db0c4967811935fa17975419bfc
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Parse tlv digest lists

This commit adds a TLV digest list parser module for the Integrity Digest
Cache, along with its Kconfig option and UAPI header defining the TLV
field and digest type enums.

> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> index 61571afd99392..9fb9781a55eaf 100644
> --- a/fs/digest_cache/Kconfig
> +++ b/fs/digest_cache/Kconfig
> @@ -39,3 +39,14 @@ config DIGEST_CACHE_HTABLE_DEPTH
>  	  A smaller number will increase the amount of hash table slots, and
>  	  make the search faster. A bigger number will decrease the number of
>  	  hash table slots, but make the search slower.
> +
> +config DIGEST_CACHE_TLV_PARSER
> +	tristate "TLV digest list parser"
> +	depends on INTEGRITY_DIGEST_CACHE
> +	select TLV_PARSER
> +	help
> +	  Add support for parsing TLV-formatted (Type Length Value)
> +	  digest list.

[Severity: Medium]
Does DIGEST_CACHE_TLV_PARSER (or INTEGRITY_DIGEST_CACHE) need to select
CRYPTO_HASH_INFO?

parse_digest_list_entry_digest() uses hash_digest_size and
parse_digest_list_algo() uses hash_algo_name, both built only when
CONFIG_CRYPTO_HASH_INFO is enabled.  Without another subsystem selecting
it, the build fails with undefined references at link or modpost time.

> diff --git a/fs/digest_cache/parsers/tlv.c b/fs/digest_cache/parsers/tlv.c
> new file mode 100644
> index 0000000000000..a871b2e9bff1f
> --- /dev/null
> +++ b/fs/digest_cache/parsers/tlv.c

[ ... ]

> +static int parse_digest_list_num_entries(struct tlv_callback_data *tlv_d=
ata,
> +					 enum tlv_digest_list_fields field,
> +					 const u8 *field_data,
> +					 u32 field_data_len)
> +{
> +	u32 num_entries;
> +	int ret =3D 0;

[ ... ]

> +	num_entries =3D get_unaligned_be32(field_data);
> +	if (!num_entries) {
> +		pr_debug("Number of entries cannot be zero\n");
> +		ret =3D -EBADMSG;
> +		goto out;
> +	}
> +
> +	tlv_data->exp_num_entries =3D num_entries;
> +	tlv_data->exp_num_entries_parsed =3D true;
> +out:
> +	kleave(" =3D %d", ret);
> +	return ret;
> +}

[Severity: Low]
Should parse_digest_list_num_entries() bound num_entries against the
remaining or total data_len?

A tiny malformed list declaring UINT_MAX entries passes this check and
causes parse_digest_list_entry() to allocate up to 65,536 hlist_head
slots (512 KiB on 64-bit) in digest_cache_htable_init() before
digest_list_parse_tlv() rejects it with -EBADMSG.

Storing data_len in tlv_callback_data and rejecting num_entries larger
than data_len / sizeof(struct tlv_entry) would avoid the wasted
allocation.

[ ... ]

> +static int parse_digest_list_entry(struct tlv_callback_data *tlv_data,
> +				   enum tlv_digest_list_fields field,
> +				   const u8 *field_data, u32 field_data_len)
> +{
> +	int ret;
> +
> +	kenter(",%u,%u", field, field_data_len);
> +
> +	if (tlv_data->algo =3D=3D HASH_ALGO__LAST ||
> +	    tlv_data->digest_type =3D=3D DIGEST_CACHE_TYPE__LAST) {
> +		pr_debug("Digest algo/type not set\n");
> +		ret =3D -EBADMSG;
> +		goto out;
> +	}
> +
> +	if (tlv_data->cur_num_entries =3D=3D 1) {
> +		ret =3D digest_cache_htable_init(tlv_data->digest_cache,
> +					       tlv_data->exp_num_entries,
> +					       tlv_data->algo,
> +					       tlv_data->digest_type);
> +		if (ret < 0)
> +			goto out;
> +	}
> +
> +	ret =3D tlv_parse(digest_list_entry_callback, tlv_data, field_data,
> +			field_data_len);
> +out:
> +	kleave(" =3D %d", ret);
> +	return ret;
> +}

[Severity: Medium]
Can a single TLV_DIGEST_LIST_ENTRY contain multiple
TLV_DIGEST_LIST_ENTRY_DIGEST fields (or none at all)?

digest_cache_htable_init() sizes the hash table from exp_num_entries, but
parse_digest_list_entry_digest() inserts every nested digest with no
duplicate check.  A list declaring one entry with N digests packed inside
gets a single-slot table, degrading lookups to O(N) linear scans.

Tracking a per-entry digest-seen flag in tlv_callback_data would reject
both duplicate and missing digests within an entry.

> diff --git a/include/uapi/linux/tlv_digest_list.h b/include/uapi/linux/tl=
v_digest_list.h
> new file mode 100644
> index 0000000000000..96ecf34f04053
> --- /dev/null
> +++ b/include/uapi/linux/tlv_digest_list.h

[ ... ]

> +#include <linux/types.h>
> +
> +/**
> + * enum tlv_digest_list_fields - TLV digest list fields
> + * @TLV_DIGEST_LIST_ALGO: Digest algorithm
> + * @TLV_DIGEST_LIST_NUM_ENTRIES: Number of TLV_DIGEST_LIST_ENTRY records
> + * @TLV_DIGEST_LIST_ENTRY: Digest list entry record
> + * @TLV_DIGEST_LIST_DIGEST_TYPE: Type of digest
> + * @TLV_DIGEST_LIST_FIELD__LAST: Last element
> + *
> + * Enumerates the digest list fields.
> + */

[ ... ]

> +/**
> + * enum tlv_digest_types - Digest types
> + * @TLV_DIGEST_TYPE_CONTENT: Digest of the file content
> + * @TLV_DIGEST_TYPE_FSVERITY: fsverity file digest
> + * @TLV_DIGEST_TYPE__LAST: Last element
> + *
> + * Enumerates the type of digests (written as big endian in
> + * TLV_DIGEST_LIST_DIGEST_TYPE).
> + */

[Severity: Low]
Should this UAPI header document the exact wire widths and algorithm enum
required by the parser?

tlv.c enforces __be16 for TLV_DIGEST_LIST_ALGO (using enum hash_algo from
linux/hash_info.h) and TLV_DIGEST_LIST_DIGEST_TYPE, and a non-zero __be32
for TLV_DIGEST_LIST_NUM_ENTRIES.  Userspace tools reading only this
header cannot tell the required widths and may emit rejected lists.

Also, #include <linux/types.h> is unused here and can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D10
