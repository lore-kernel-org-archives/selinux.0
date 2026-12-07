Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664915;
	b=Q/GDgOzZ0p+jth+LUzxqlRc0vcSNF869EXbObOqkPagGt5UHLfFMU3TT6XDctXFvREgZ
	 jyOP02c3aUeB/wXEZvMZQTV7gbtri6UckLcPWiNNt0QS66IaNf1TenJuWDlKHl6hOT44f
	 eSveW0mMkijk8RvoPeAr7mzBSvLCIpcpSyJWfkSaJXN/fNcpL9cY8opu7Nptc6hxEZnsB
	 tfMDRTeikncjOAfHpxhecOGa1Z+dGmZDMhkpYP6DIde8ohwGqBVHGeYhTjaMvvK5iqZci
	 uWzOnx20UNHtVHV55RpuuzO48yLD1Hy7QPzm0+ULRFLVZuwFjL1m64YDNaDnsV9hXfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=mqIK4GWoG0PMEKZSWQNUj5C5QOk9coaHhtMbSQqSE1E=;
	b=yGeR20jKMiTKKC24aawfx31tMdTbRyx+PcZZm2PonklWH1g3IWXdc+tjDL7oPfiEieAc
	 mao/3JD11UWsSCm2lE7bWuRJ+pJujSK3pmMiXQ7JChV6QmfYi++K1riHtLwq/HiHSn5Xh
	 U4iVPG9lpw3iHYA+DAW1lVh088gEYkyRhY3vhDj5iM7QTkLCA5iPe/m3VWty8vtsVjjI7
	 Y3WwkVxlLRxWAxeSMC27yuzZBNROp/WLcqBoz+/Tmwzlt9tUgcfB0kkjKPYuRNGZgFdpC
	 f8xwJhAs/dPoci6zENC6provoK1PlSkXgoAebOCjgjpY9x8BmZUwIZ+UiiElWIUxTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOnMAn9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D2E606A31D;
	Mon,  7 Dec 2026 17:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOnMAn9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 001761F00936;
	Mon,  7 Dec 2026 17:35:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664915;
	bh=mqIK4GWoG0PMEKZSWQNUj5C5QOk9coaHhtMbSQqSE1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OOnMAn9gBeLjhzgzCBEHhloV21zCxTW+O3MGzcoOTUZFN0+i+ZaVpw3hNpHlsjWK5
	 AJCIuI6BP0LGgzSaJtbgNauvyHfHK1Z36sMRwpSwfNMf7O7OPdYnEvDayH93X5ivP1
	 ifM2CLwSk5LJhTvhVJWw3SLQeXBmtdBwxAyXqM9kb3NjNPWJZ1VDq2PBQRS11Z0I1R
	 s5ikkO8T1zCdRDBUv6EYVff6KNvH/kfiqObB/BF5LyPIm5xYKiFF6IpOk8Jky+NFWC
	 Y1OboUzW1g/W2HfNbjSRiVbvPh9k6NZ6T6LrRBeWPGzR8yqmm3soZbzOsyvvbdurPp
	 aG+BuP5MfhBQQ==
Message-ID: <sashiko-outbox-254619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/20] digest_cache: Initialize digest caches
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-4-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-4-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:35:14 +0000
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
- [Low] digest_cache: unused file_user parameter in
  digest_cache_init_wait_check()
--

commit 4356781a0afa154ac7c3df1e126838e697900ed8
Author: Roberto Sassu <roberto.sassu@huawei.com>

digest_cache: Initialize digest caches

This commit adds digest cache initialization state flags and introduces
digest_cache_init_wait_check() to synchronize concurrent callers of
digest_cache_create() and discard invalid caches.

> diff --git a/fs/digest_cache/main.c b/fs/digest_cache/main.c
> index 73e2762fb6775..5820019de6413 100644
> --- a/fs/digest_cache/main.c
> +++ b/fs/digest_cache/main.c

[ ... ]

> @@ -164,6 +165,57 @@ static struct digest_cache *digest_cache_alloc_init(=
const char *path_str,
>  	return digest_cache;
>  }
> =20
> +/**
> + * digest_cache_init_wait_check - Init or wait for digest cache initiali=
zation
> + * @file_user: File descriptor of the inode the digest cache will be use=
d for
> + * @digest_list_path: Path structure of the digest list
> + * @digest_cache: Digest cache being created
> + * @init: Whether the digest cache should be initialized
> + *
> + * If the @init parameter is true, this function clears the INIT_IN_PROG=
RESS bit
> + * in the digest cache flags and wakes up the waiters. Otherwise, it wai=
ts for
> + * the INIT_IN_PROGRESS bit to be cleared. Finally, it checks if the ini=
tialized
> + * digest cache has the INVALID_KEEP or INVALID_CLEAR bits set, and rele=
ases the
> + * digest cache and returns NULL to the caller if they were.
> + *
> + * Return: The passed digest cache if valid, NULL otherwise.
> + */
> +static struct digest_cache *
> +digest_cache_init_wait_check(struct file *file_user,
> +			     struct path *digest_list_path,
> +			     struct digest_cache *digest_cache, bool init)

[Severity: Low]
Is the file_user parameter needed in digest_cache_init_wait_check()?

Unlike digest_list_path, which is passed to digest_cache_init() in commit
"digest_cache: Populate the digest cache from a digest list", file_user is
never used in this static helper here or in later patches of the series.
Leaving it in place triggers a -Wunused-parameter warning on W=3D3 builds,
so it can be removed along with its kernel-doc entry and caller argument
in digest_cache_create().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D6
