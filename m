Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682115;
	b=YfGuv2PxL2qREHMX3NkeNyzPYx+dXtZ2ZVdFqQV0T02GBV+9zCUpSHmJrRQp7GJWKfnO
	 ebj+YxNbw8k225ACd4NkeOMBG4r4LMEF2tmjMzNOxdgji9iDtJtIADJQh7o9UTmPT+fXX
	 UOgAVh0BXtPzJgFI2lVlbQP6/9+0tAdPCSTxeSQDaO8aq9bXGNT8x9QMR4Fiagn8XPzr7
	 KxfMmwxgv/gsxls144InD2A2jVdKNZcq+5YBkzOgm7VX6LaWYuaf7jpUdWe9pLkujaqQz
	 hyhoHO8pY/IRs4w3m12IlX1u5FmOU8sjeb0Ur1BHYGAUh/VXI8n4Lhvith9eqzn/aTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NeKeliFMtgRZ0aV30CxYuQ97vligMSo8NyxQU+bIwMs=;
	b=4Q8DxQbAYvOvCNT9oZPqwPsh40eLpY5aseUnW52Bx0SbHedmyPMysmxmwcij9kk6kb6H
	 ra2RUm0tOsfT4PzqiHakj0S2JHYWp5z8Mui0mYHBVaXrMiGX9H+L6x4tK52GeyKcsiHqv
	 k8+JmzNwD2XMvIXEpSAfGfu9vgo0P+ulEQRT6KrASGMzfvpOxnETNSE2slPbaU9fxOgsO
	 P+vVbbgf+W9duN9KgsEWw8CEltzPn02IwR+yvnXWGZbwknuhZW2lW14KWCKec1fmgUnaz
	 qIgoA0UOIDeYCpoyFZkA7L2b5mYJbg71UUhFPWhokhz801OZvRX6Crow+q2M5jqD6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSM8NfxB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DC3606A697;
	Mon,  7 Dec 2026 22:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MSM8NfxB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 814091F0093B;
	Mon,  7 Dec 2026 22:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682114;
	bh=NeKeliFMtgRZ0aV30CxYuQ97vligMSo8NyxQU+bIwMs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MSM8NfxBTMkFme4rW4l94vsi1j9Ztlh5z5co4khVIFOFexsdEO/ARs1n5i9xe4/qw
	 dFPRQbkHIjbT68LPbyJaM0GzIUZ614ajnjCos/0KuWxsj3UUirB6JajX256O6bZ9wd
	 IXfcZjIQjCtLw33r5/bqXvYSwmOCYqEeFbx7Quwqs85eViygIjWyavXiFc4JTgfwEY
	 AL2ezM3kvznH66um4R8VjaKChzdEZFaTnKk/F/liPe+TGTSceHp8IewL4HRbgJhWHI
	 vonJXoh3oVi81SnQgfDnIc1s1jwUBUgvNci2wD/FUQDb5ShUP8yIPToFXsLJ8D1m8e
	 HNR6ZppdvCwGQ==
Message-ID: <sashiko-outbox-255272@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 20/20] docs: Add documentation and admin guide of the
 Integrity Digest Cache
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roberto Sassu" <roberto.sassu@huaweicloud.com>
Cc: linux-modules@vger.kernel.org, linux-security-module@vger.kernel.org, selinux@vger.kernel.org, bpf@vger.kernel.org, "Petr
 Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261207145329.405000-18-roberto.sassu@huaweicloud.com>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-1-roberto.sassu@huaweicloud.com>
 <20261207145329.405000-18-roberto.sassu@huaweicloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:21:54 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: unindented list continuations trigger Sphinx warnings
- [Low] docs: digest_cache describes unmerged IMA/IPE/BPF users as
  implemented
- [Low] docs: mismatched verifier ID and bit macros in BPF LSM example
--

commit 53d50317a231cf789273a1bf4c0553ce51c4fa18
Author: Roberto Sassu <roberto.sassu@huawei.com>

docs: Add documentation and admin guide of the Integrity Digest Cache

This commit adds the Integrity Digest Cache documentation under
Documentation/filesystems/digest_cache/ and the administrator guide in
Documentation/admin-guide/digest_cache.rst, and adds them to the
documentation index and MAINTAINERS.

> diff --git a/Documentation/filesystems/digest_cache/high_level_design.rst=
 b/Documentation/filesystems/digest_cache/high_level_design.rst
> new file mode 100644
> index 0000000000000..f11e53cf2826e
> --- /dev/null
> +++ b/Documentation/filesystems/digest_cache/high_level_design.rst
> @@ -0,0 +1,1263 @@
[ ... ]
> +Functionality
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The Integrity Digest Cache offers the following functionality:
> +
> +1. *Digest lookup*: it allows the existing kernel components to evaluate
> +a file to verify by querying its calculated digest among reference digest
> +values extracted from a source called digest list. It extracts the

[Severity: Low]
Will the unindented continuation lines under Functionality trigger Sphinx
warnings?

In all four numbered items (1. through 4.), the second line resumes at
column 0 without a blank line, and the follow-up paragraphs and literal
block are also unindented.  Docutils emits "Enumerated list ends without
a blank line; unexpected unindent." for each item, breaking strict
documentation builds (SPHINXOPTS=3D-W) and splitting each item's opening
sentence out of the list.  Indenting the continuations to align with the
list text, as done in the Workflow list below, avoids the warnings.

[ ... ]

> diff --git a/Documentation/filesystems/digest_cache/use_cases.rst b/Docum=
entation/filesystems/digest_cache/use_cases.rst
> new file mode 100644
> index 0000000000000..3bde6cd53a3c7
> --- /dev/null
> +++ b/Documentation/filesystems/digest_cache/use_cases.rst
> @@ -0,0 +1,350 @@
[ ... ]
> +IPE has been modified to work with the Integrity Digest Cache, and two
> +approaches are offered.
> +
> +The first approach is to use IPE to control what digest lists can be
> +allowed and not further restrict which digest lists should be used for t=
he
> +query, once allowed.
> +
> +::
> +
> + policy_name=3DAllow_Trusted_Digest_Lists policy_version=3D0.0.1
> + DEFAULT action=3DALLOW
> +
> + DEFAULT op=3DDIGEST_LIST action=3DDENY
> + op=3DDIGEST_LIST fsverity_signature=3DTRUE action=3DALLOW
> +
> + DEFAULT op=3DEXECUTE action=3DDENY
> + op=3DEXECUTE dig_cache_fsverity_digest=3DANY action=3DALLOW

[Severity: Low]
Should this documentation avoid describing the IMA, IPE, and BPF LSM
integrations as already implemented in-tree?

No in-tree Integrity User consumes fs/digest_cache/ yet: IMA and BPF LSM
do not implement DIGEST_LIST_CHECK, digest_cache=3Ddata, or
bpf_digest_cache_* kfuncs, and IPE leaves READING_DIGEST_LIST unmapped:

security/ipe/hooks.c:ipe_kernel_read_file() {
	...
	case READING_DIGEST_LIST:
		/* No dedicated operation yet, use the global default action. */
		op =3D IPE_OP_INVALID;
		break;
	...
}

Marking only Kernel modules and AppArmor as "(not implemented)" makes it
look like the preceding IMA, IPE, and BPF LSM policy syntax works on this
kernel.

Documentation/admin-guide/digest_cache.rst similarly directs
administrators to configure those unmerged policies and does not name
/sys/kernel/digest_cache/default_path in step 4.

Documentation/filesystems/digest_cache/practical_examples.rst also links
to personal GitHub branches and unmerged commits
(digest_cache-v7-use_cases, a raw commit hash, and a dev branch), which
are fragile in mainline documentation.

[ ... ]

> +	/* Integrity Provider: evaluate the digest list being read. */
> +	SEC("lsm.s/kernel_post_read_file")
> +	int BPF_PROG(digest_cache_provider, struct file *file, char *buf, loff_=
t size,
> +		enum kernel_read_file_id id, int ret)
> +	{
> +		u8 mask =3D 1 << BPF_DIGEST_CACHE_APPRAISED;
> +
> +		if (ret || id !=3D READING_DIGEST_LIST)
> +			return 0;
> +
> +		/*
> +		 * Evaluate buf here, e.g. with
> +		 * bpf_verify_pkcs7_signature().
> +		 */
> +
> +		bpf_digest_cache_verif_set(file, BPF_VERIF_ID, &mask,
> +					   sizeof(mask));
> +		return 0;
> +	}
[ ... ]
> +		if (bpf_digest_cache_verif_read(serial, VERIF_ID, &mask,
> +						sizeof(mask), 0) !=3D sizeof(mask)
> +		    || !(mask & (1 << VERIF_APPRAISED_BIT)))
> +			return -EPERM;

[Severity: Low]
Do the verifier ID and bit macros match between the two halves of this
BPF LSM example?

digest_cache_provider() writes 1 << BPF_DIGEST_CACHE_APPRAISED under
BPF_VERIF_ID, while digest_cache_exec() reads VERIF_ID and checks
1 << VERIF_APPRAISED_BIT.  Because both programs are paired in one
listing, using the same macro names in both avoids a broken example if a
reader adapts it directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207144609.4014=
39-1-roberto.sassu@huaweicloud.com?part=3D20
