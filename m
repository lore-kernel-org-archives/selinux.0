Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666756;
	b=P9Z/2bLpqB+P02vMRzPbpD8F6OOO7YoTQ+OOAEPpj14d62OD1c8rob8TwnP0SRpk1D9H
	 iCP+2ko49Myeh8gTvrgco2+FTyAxFYm1VqedGzbpgZjySKqyPQf1U56VLPeDdGksh1E1K
	 pkGhdJ1YwgnCGcL5+IubSQ/F/HLpDKDKdJhcjWud+6WMQI5hnHSFJcF7fymlwfdm7ba4u
	 ZdbbmQhZMrHmDAtu+ZrYc1jC2S1vKehG1vPefWazGQg51PxMgElbA6lEoWg/Va3rkSVDp
	 CqCM0sWxKnGcV/6Rv7gxmk1I5D9Vkkjodcitg+MkQe+1CgI9/DKQZnNF0nSDjZ1nJrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666756;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8ksL7BvrWcHk4KbAyD0f2/bOVsPO+0bLOP6d4JjKyRY=;
	b=KAILCAkQa+Rf4b+tOBhgEIIQuEeDgApw2jzhft6AAehkGGHM3u4MKY7nxZjKkap3IAOe
	 MHm6woU+GKYpINa9bni6CdZQvM8O8aL8DhGyPvaSU8Sn9UGCDb9qUA9mbWwonzFBvX5Oz
	 VFk3lXWhZ4eeMMtSGkO58gaDZ5ORNGFj02ODkWuOFDSyO6EhomXzMcA5q4ixnmKM6sADf
	 Q87c2gJgLzcNYQ/ctgVg6QpoQJqTA4eFmHzVlJ0JMZC5LVSumOMa9XN9U/5FxY9DMk3Yh
	 8IVkANfEHH+IwyIsId9zS3TtA9Wslel6TQFIcQsCRbM1/2PaLzp8Ci/kcDv82SumKmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lXY/4X+z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3B8606A330;
	Mon,  7 Dec 2026 18:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lXY/4X+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E3D1F00A07;
	Mon,  7 Dec 2026 18:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666755;
	bh=8ksL7BvrWcHk4KbAyD0f2/bOVsPO+0bLOP6d4JjKyRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lXY/4X+zjXj2CLJPl4XE+bp+3D6ASovsNRmfC+Iy4wgkMj4nCibroOJWC4diRmIOK
	 NQ1v6E9cxff1XWiDm6l1V58MUok7UdhTPNHfbsFhgc/JIHEw8fOP3VDxUtOtw0vCDC
	 ixhBuMx86VeD37EH+hENhNbTf0ASMgswZ6MuwGCFLfRriOoS/6N+fZoYR9LTLzaTGG
	 XEWiaFTUAeoD+1+Zu5K4rQiMHHILRL1EyH3E7kZ9Ilxc3Z2dOXLW88TZ7qdMrA8YO/
	 tIoerdasB9Ick/KyilwTMWc/3Rwds9nYMUsh/lTut0EklVLh8BkqXVq/z+bctqFW+O
	 vTYPz5VvIhX2w==
Message-ID: <sashiko-outbox-254688@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/20] digest_cache: Add hash tables and operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-6-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-6-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:05:55 +0000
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
- [Medium] digest_cache: INTEGRITY_DIGEST_CACHE missing select
  CRYPTO_HASH_INFO
- [Medium] digest_cache: htable teardown runs under dig_mutex without
  cond_resched()
- [Low] digest_cache: DIGEST_CACHE_HTABLE_DEPTH missing depends on
  INTEGRITY_DIGEST_CACHE
- [Low] digest_cache: undocumented locking and context rules for
  exported Parser APIs
--

commit e8e6779637c6c9980cfea776da81469ea1e9b8b8
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Add hash tables and operations

This commit adds per-algorithm, per-type hash tables to struct digest_cache
along with the parser, debug, and client APIs for initializing, populating,
looking up, and freeing cached digests.

> diff --git a/fs/digest_cache/Kconfig b/fs/digest_cache/Kconfig
> index 708181ac77677..0bb3611cf220a 100644
> --- a/fs/digest_cache/Kconfig
> +++ b/fs/digest_cache/Kconfig
> @@ -22,3 +22,15 @@ config DIGEST_CACHE_DEFAULT_PATH
> =20
>  	  It can be changed at run-time, by writing the new path to the
>  	  sysfs interface.
> +
> +config DIGEST_CACHE_HTABLE_DEPTH
> +	int "Desired average depth of digest cache hash tables"
> +	range 1 1024
> +	default 30

[Severity: Low]
Should DIGEST_CACHE_HTABLE_DEPTH have "depends on INTEGRITY_DIGEST_CACHE",
like DIGEST_CACHE_DEFAULT_PATH above?  Because fs/Kconfig sources
fs/digest_cache/Kconfig unconditionally, this option is currently prompted
for and written to .config even when INTEGRITY_DIGEST_CACHE is disabled.

> diff --git a/fs/digest_cache/htable.c b/fs/digest_cache/htable.c
> new file mode 100644
> index 0000000000000..db2b7d25cd405
> --- /dev/null
> +++ b/fs/digest_cache/htable.c

[ ... ]

> +int digest_cache_htable_init(struct digest_cache *digest_cache, u64 num_=
digests,
> +			     enum hash_algo algo, enum digest_cache_types type)
> +{

[Severity: Low]
Should the kernel-doc for the exported Parser API functions
(digest_cache_htable_init(), digest_cache_htable_add(), and
digest_cache_htable_lookup()) document their concurrency, context, and
lifetime expectations?

digest_cache_htable_init() and digest_cache_htable_add() allocate with
GFP_KERNEL and mutate digest_cache->htables and h->slots[] without locking,
while digest_cache_htable_lookup() reads them locklessly.  Because these
functions are exported for third-party parser modules, it would help to
state that init and add must be called sequentially from sleepable context
during cache initialization, that the tables are immutable once published,
and that they are freed automatically when the digest cache is released.

[ ... ]

> +	digest_len =3D hash_digest_size[algo];
> +
> +	entry =3D kmalloc(struct_size(entry, digest, digest_len), GFP_KERNEL);

[Severity: Medium]
Can this fail to link when CONFIG_INTEGRITY_DIGEST_CACHE is enabled without
another subsystem selecting CONFIG_CRYPTO_HASH_INFO?

digest_cache_htable_add() and digest_cache_htable_lookup() unconditionally
reference hash_digest_size (and pr_debug() references hash_algo_name),
which are defined in lib/crypto/hash_info.c only when
CONFIG_CRYPTO_HASH_INFO is enabled.  CRYPTO_HASH_INFO is a promptless
symbol, and config INTEGRITY_DIGEST_CACHE in fs/digest_cache/Kconfig only
selects FSNOTIFY.  Adding "select CRYPTO_HASH_INFO" under
INTEGRITY_DIGEST_CACHE fixes the build.

[ ... ]

> +void digest_cache_htable_free(struct digest_cache *digest_cache)
> +{
> +	struct digest_cache_htable *h, *h_tmp;
> +	struct digest_cache_entry *p;
> +	struct hlist_node *q;
> +	u32 i;
> +
> +	list_for_each_entry_safe(h, h_tmp, &digest_cache->htables, next) {
> +		for (i =3D 0; i < h->num_slots; i++) {
> +			hlist_for_each_entry_safe(p, q, &h->slots[i], hnext) {
> +				hlist_del(&p->hnext);
> +				pr_debug("Removed digest %s:%*phN from digest cache %s:%llu\n",
> +					 hash_algo_name[h->algo],
> +					 hash_digest_size[h->algo], p->digest,
> +					 digest_cache->path_str,
> +					 digest_cache->serial);
> +				kfree(p);
> +			}
> +		}
> +
> +		list_del(&h->next);
> +		kvfree(h->slots);
> +		kfree(h);
> +	}
> +}

[Severity: Medium]
Could freeing a large digest cache here cause scheduling stalls or hold
dig_mark->dig_mutex across the entire hash table teardown?

digest_cache_htable_free() iterates up to 65536 slots and frees an
unbounded number of individually allocated entries without calling
cond_resched(), which risks latency spikes or soft lockups on
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY kernels during cache
teardown.  Since _digest_cache_put() already requires sleepable context
via might_sleep(), calling cond_resched() periodically in the teardown
loop avoids stalling the CPU.

In addition, digest_cache_create() calls digest_cache_put() on an
invalidated dig_owner while holding dig_mark->dig_mutex:

fs/digest_cache/main.c:digest_cache_create() {
	...
	if (dig_mark->dig_owner &&
	    test_bit(INVALID_CLEAR, &dig_mark->dig_owner->flags)) {
		digest_cache_put(dig_mark->dig_owner);
		WRITE_ONCE(dig_mark->dig_owner, NULL);
	}
	...
}

When dig_owner holds the final reference, the full O(N) hash table
teardown and kvfree() run under dig_mutex, blocking concurrent callers
on the same mark.  Detaching dig_owner into a local pointer under
dig_mutex and calling digest_cache_put() after mutex_unlock() avoids
holding the mutex across teardown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D8
