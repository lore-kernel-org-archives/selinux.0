Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796418052;
	b=0TSmnXJkPGFs6Jf4Yi6ffFltUW8ixMz5c+9wGcyVIYaShPGFTCn87D8KA0p3WT/6Zj9C
	 CgBO9NUjF+jGOwYRTKeOs8iBCeS0iL7xDpAFR7CxM6XwgJ3pLhALQ7CQZs5OI2KO0scDo
	 bvBCsjEGh0tMWXLZMv9zrDVPit8CuYHBa/jhWDR6vyOrhS73t0gXMMi6tR2LgCBR4SX7l
	 80ZF5PKJlewoTfEWZsvQmWhPWqHRIAgdNorW/aStbBymjCmmw3VfDOUYXOhpUrUefvxsB
	 0/okCB49M6tpEEmSDGvEtrjCOiZIo2mwfl1bvkx2jyugzY7ZpeWsfwNwlDCHMdj4wcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796418052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8ZShL1mKtizVpkSOCBgRrmR0aCP7kK/+SKI9n1m1vCs=;
	b=leyzyVs+atwcngDyidVQytOFa8gT2KjOBzF34PE3t4MVbA5oHEjRhJSEEx4Gu2AnPdft
	 s5ZTC6JZI+aR4N1dxepqZ8j4wgUbMUH9pj97HV52AA22Ux8YldgZDbN259uQT4iZTnDpi
	 M82BSqkLwstFMrWiqHMWlvQPso3RZWtnZYdg8lzf4GOxNRVdqeHKZMgLPs7UEJ1IcOVdU
	 7a78J5TBxmGOH0eKTMsS+5w48ccgUBD4kSW/vNkxWgbDICDQliMKn9nq7IJQaw9R9wzZQ
	 KRAyXypiDCh4p96xEV9Hq/odHQmHmfZj4TmDqqVVA+w4DcR8tsDAPpcsvSDK5iWVytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nPBl+4p/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E39D606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nPBl+4p/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36E921F00A06
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 21:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796418052;
	bh=8ZShL1mKtizVpkSOCBgRrmR0aCP7kK/+SKI9n1m1vCs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nPBl+4p//+M+hZvUC/hNid/u3bcdphNbYuannT2M55MeQokRy0vj39/Q22cEKVc0g
	 iwIhzOkZsfctH1IqxfvzIxRBQ+Mwv9mD0sG93iAsMil4K19ee/ttUseZVD21zA8QNO
	 1BZYG5EampAj3RFU8UR7oMmg3sMnnwIl3RUtCh5EXVKKiWCvcwKGVJuHQKQQqV0CCW
	 lFiyAyO1t8yEDo2/wcY/KQ8WYvRN9i3NI/7xDtvLB+QxOl9o3NzCEj5OmF8jBcIMvq
	 EEawBZIAcHEg1vE2n+Gy6tz1SUfZ9nuqZ9vWLpzD8FZWPXeaMApXfPomnSuQZCmYzl
	 0tjUy4G0L6DwA==
Message-ID: <sashiko-outbox-250654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] selinux: recheck backing files on
 remap_file_pages()
Reply-To: sashiko-reviews@lists.linux.dev
To: selinux@vger.kernel.org
In-Reply-To: <20261204204354.18371-2-stephen.smalley.work@gmail.com>
References: <20261204204354.18371-2-stephen.smalley.work@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 21:00:51 +0000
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
- Patch 2 ("selinux: check FILE__MAP when rechecking remapped ba..."): 2
  potential issues (1 High, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204204354.1837=
1-2-stephen.smalley.work@gmail.com
