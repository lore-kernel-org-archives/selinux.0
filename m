Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387665;
	b=C/facmzUlwZ8LHcAJAr/lEVulKJtdk+CDtRB0DOfdUmYvqyzGYm9UnbMh3/sA/kz/2yy
	 pBiWr4USebwNOUSUuWEFMJde4fu2EvDCc3opcv11pyOJJJ9oOdSRaRohvnTxm0UOsiejC
	 eJD1Fo2CoS/t1+Cs2OoM80STdhEONC4uBioSyFqLXIs5+OlOQq+02fWfYAjUng6B2EmdY
	 +9HpSvsEs5+YL5L1A3kKBhdyu1qE25EDkrB4VPPFyEJMK0npFXjC8dlkga5b7RHtqlBkj
	 dtGzBwYsVV7EQehyEtO+FT9QK3NzgRGNGouyYOTUorY+juFqKFp21arUsJbBEgQzhXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387665;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=a8HLn2lgu59jnq64fsdf5BmauINFM+c9SifiLRgFm30=;
	b=5si9wVy6jVLcHHvG3sM9ffNghLwfvywcAKsQL9GQgn/f3+ix56zC1Y3oiUvwftKVTF+k
	 1nUYUyLogDmQ5cWqncttOXB2Sw8jysxTcUo9wwMwavaxTJga/bvbMj4+S4Ey7hKNzk1G7
	 oKNnjOwaagFw5CdPhNCZlUzrWlimsRQj4ro8ip5Kbrt1zCJlv7sbhvYBbhGkWJ4kdDFZN
	 TgD4fwPE2NeAlJ43CgMGqsxXk2T6l4SqvYmtQ4SoORFRvCOCkkZ4yfdHwGBI4J/NSn+5z
	 3DkEH/ZGAl6g8rcBGY9t3smE43Bl7K/Cv0M5Kcvyl+Y6ttNRVcfjRwyVAio9hBmBJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZ6x3U4N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B59606A322;
	Fri,  4 Dec 2026 12:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZ6x3U4N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006011F00933;
	Fri,  4 Dec 2026 12:34:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387665;
	bh=a8HLn2lgu59jnq64fsdf5BmauINFM+c9SifiLRgFm30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QZ6x3U4N2zt6dBsrMruWfZhbO10p6hftuR9neVfZQaVhaPWO7CutC0gqpLASsP3mR
	 SLEDSecISKT8z/YYeZTj2lIC4ZExQNhxzNmj2vu3JlOZA5Y6V7MUXTKfNT5jsE3L8Q
	 FEfYM9rLjcmrO1kiJZTfro0qUSR/yxyudUUQzLmE6vAyeo1hzEUAGke4mwlp+qYeq5
	 1WgS/HOqUmfiRJRiLGYR5ia0ipXGEX2jAgWfJacthaaWk9sL8MJSR3CEZ1PbEThYxc
	 xuE41W4G8o6MneVKnhUHpoLbHHIyjQRSN3P0hfdV1uMhcOMN4Dex4YUPGV6bTHQioc
	 tedhgVVShGUZw==
Message-ID: <sashiko-outbox-249810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] mm: don't leak PFNs of CoW PFNMAP mappings to
 user space
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>
Cc: linux-perf-users@vger.kernel.org, selinux@vger.kernel.org
In-Reply-To: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
References: <20261203-cow_pfnmap_pgoff-v2-0-2e06735c100d@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 12:34:24 +0000
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("mm/memory: store the PFN of CoW PFNMAP mappings in t..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-cow_pfnmap=
_pgoff-v2-0-2e06735c100d@kernel.org
