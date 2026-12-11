Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998368;
	b=ahzzgy8bq9CcugH2MjyQ7sfDn+Pcqssy8Mp7dpsnh+mKqmNCEGO8dH4wA6dN9Iwz5pGR
	 L5SSbAg97MdV/wQBHbSARnWLsE/TrHjtxLzMtG66ByMFfR4yfj+lZLAcqdUO19YdyHDY6
	 57Cn7DEBVlJrPKvjYDct4M8eta1DnjLOjKoPiKYbbs6X3HpKSDmLxUfWwSgFHO/fi9FNi
	 O5xF+3MOYq5RWSfUnZgiAAQO0/A8f63jhOp016dO7a5STn9AYdga59mUv+ZEDkOnd4MvI
	 mGY4il1WcQ3JvZzxRhBW1Qm7aNmrUlbELBDFv5JBTa2SxCkBkMPBZ0RkyOQ0qsa6Vfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4TLbOXEVxrfJQL5qfXNeG6kbc6E15tzwnmLRjpTbmKc=;
	b=csNNXMxlr1URYhEa+KJTWV/HBJppuGUlN88ERs1YPo7JptuHzPTDIff+GHJ9r+vst0nF
	 WQwNNVjihrnnF1JdUdd1hA4gApBMQ4/J/87BzoYFdvDYmn0ABVmDaBdRXy7nreSvJu4ue
	 6TNRsqgAx7OAsfNFWI0DCYTfLFYYBpzfSqA4GfBQ2qO1pTlRu6JLxqQAI4Ac1N63hwXk7
	 XYU44NmOo5BSxnv7/tb5V0UA7P5qqHzZaALCpJ9uIwYvBcLhwDkv7M58EmmNnzSl9xv+1
	 FZPZCSDyOgZK3SK78EXN84XyRr2Lel3rq61aKknFKFtA2Lz2FY1+5DL1Wz2DXb6rapg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyJbn+Ne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDA7606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyJbn+Ne
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so877249d50.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:12:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998367; cv=none;
        d=google.com; s=arc-20260327;
        b=iUNTgkq+08rlxxBn7k0Eazb6Ke59kqPJ+dayfNoJLqypYzhc4g46mdIzdfsU7lgGgF
         D5ZPqxngImVopC9UVqkWK8detpNgNqssy+CysrOK+8IPFhpUyktJlnUgbRickk69pBdw
         XdAj8Mxlckpvg3XSecQrDX+Fj+PzPDpEkS2YOFsFZJ4C/DItf6Zq9jVeN7Wen5GYfLhl
         xW/bTNYCbwmH9d5sY8n2o+gI/KPzCWBcwPCGWBGVOcr/frF52TTqALlbpVMXoAC+Rq5c
         sOTjqoGhVSZvLtgjEAYzmtDvg9RuldSURdeOq0TVDpJlpyF7VsA3vM/K13AUnr3WJdiA
         t/Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4TLbOXEVxrfJQL5qfXNeG6kbc6E15tzwnmLRjpTbmKc=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=abHe0/B1eDfx8iIY/2+UN5OBfelvfA3hv4dX1edlW1nG6U+ZEnUCiNuCj2/IXfIwDr
         Pi6lMIBk8KP4UF8KlwC1XEGf1bcwZ7PIUm1BPc187KSONL6MaLCVsWbs8MIDApdxU/o5
         5KjivH4hvx5e7r8e/dZTh7nLyMYGJZo86mQWhoUTDGHjoH1aLqeUe2eKjZlpTRcaqFRg
         ukRcv5jlcwcUSImgJymrLgD7i6la+5n1yL6nU0Duu1LXJhP9iprDojxc5DDrcwR4oXME
         AI2Xo3zFksHHHnwkJMvE/CF1xBvGgwlVzbiOLs0E969RlnsbMSHbiyup23h7GG++kgPs
         nkHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998367; x=1797603167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4TLbOXEVxrfJQL5qfXNeG6kbc6E15tzwnmLRjpTbmKc=;
        b=UyJbn+Ne/ClBHqCFYtiZEjhpzKFrxPuvYwPiJcuCNGpaS2nnay8Se9ZNoKBD/N49vK
         wsMsa5CLpeh4u8wLyYYxXyKR1THhPCCXMc1cF3Wij3BtxpdMXnv+4zFDurAeggv8P88e
         4mULcyXGGEYGs8OTYnrqVLEZkHy4Dzrj02dZHZs2Zk14oy+C6sjXj1hApieIYmz52EL8
         FbElx2jL3ovhh/K1S73BhbXSF8oRGtYtAJ6iJ1ex3uJN2e/z5wED7ne0F6DZUvQKj+35
         EJfTGiGyLXaOd1r8rWVTOWfqfrqT/CGw1U3/KzNsmLx3LwXddyBiu7YBf+Ev8mOvfvsh
         wRBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998367; x=1797603167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TLbOXEVxrfJQL5qfXNeG6kbc6E15tzwnmLRjpTbmKc=;
        b=apzYE+IgRzsM02d4a/iLBgoTOrW9lvYeeluwroipUzGtvBBgnjsV1gYyv1cgz6w/4Q
         25Utj/D9ynFC8RyUTQgJqpyxewE0MqM3VzC/SVdKn6N+ygO8UQbZ1vCb3A2GOocQbWB0
         V8oKcnuqhSs9aa9b2Z6zWJ3qfxfVs1jdQA2uAXoUK2SyqkuMonTjDaU3/MqMkmfjfNoE
         XksfAL9/akkhCkYJioMZJ1OEsvYz6hHd41kOn3VGJkz/BAlKUOY4RTsyw58fl0K/ee03
         O+eTI9I/gJnu6mCQzelWgvrFRAoeQ7Ba/Ax2ZvCm1cYgnQ/bkoKWtsylQxW1+TBT5khY
         PqFw==
X-Gm-Message-State: AB4q+uE2Hl7EIxWxSKMLBNW2Uv9bgnEMvNcuuDgt9eZVAf1zEwKhJynV
	ydjiEy6Y1Ck1kdEtvUZrUUV4BPXB9e9HpycxFBm2ydzdlb1uHL/BfqW1feoEhpHhlYunFUO0TIZ
	f3LFQVnl7QSqogVtk2ujmxh5UMs1HztnuU44t
X-Gm-Gg: AZFdTZdWiJNj3KdUGzsy8gysITXZQFWuzS/jiJ80AVimW6Q7XRJ+8bFEzfhMlmK4cED
	KZeynXsEAL6Z2vmNls0H2L2Of0P/UBa5ya4M2vZg6Zasja3txVblqoEygIzVmfXYjZyDU5bEVMq
	oxWLLwO5GtBnzM0pBDem91z3HxYkCzpdamo60YiC5/sMgLONaQl9Q22vRg0QYoEfv3FqhvtEqkv
	yAOKb4PHH5Gjzj8jjDeYhSlZ/Pzo7lCf4zyS43agfDgPSh0EgEY638TfBYuriDWNnhG4wDHEUzt
	RK77msmIAjjaSuMPdHPrEpCl2RqLGPSnc+XRHpoB29PkMvC7Lbo3oyLPwN/oII2QFCdn67mn64A
	GYCjR9/Xsg3ARWoISegxc/66xkv3Mtn8QjRNm5tcNnrw/Crw6tOaNZH7URujNg09+dOVHbcyNvg
	TZwt5NxW0tEe97bREl0iq1Ovla1KMHlbx95ufWid6Bz4TM9he0AJt0W8SzLaig+pyskQ7L6IDa5
	Ky7SIj+
X-Received: by 2002:a05:690e:4189:b0:67d:bd8a:1fd7 with SMTP id
 956f58d0204a3-680500e9acemr1038708d50.46.1796998366952; Fri, 11 Dec 2026
 06:12:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:12:36 -0500
X-Gm-Features: Aa3M54rR_wbDHoRlhb9cx1OJW41NTxJeJ2hNb5AHNw_2ruHrA7y6x0hg3bWOBO4
Message-ID: <CAEjxPJ7PRBcgS-K+r2c8Puj8wBEe5NigEcij3EgcLKZot=PdYQ@mail.gmail.com>
Subject: Re: [PATCH 1/4] libsepol/cil: mark sub-blocks below an abstract block
 as abstract
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:14=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Mark sub-blocks below CIL_SRC_INFO and CIL_BLOCKINHERIT nodes of an
> abstract block as abstract.
>
> Every block below an abstract block is skipped by the passes after
> CIL_PASS_BLKABS and must carry is_abstract so that name resolution
> ignores its declarations, but cil_mark_subtree_abstract() only
> followed direct CIL_BLOCK children and so missed sub-blocks placed
> below a CIL_SRC_INFO node by an in-statement (since 42972f70) or a
> ';;* lmx' line mark. The function that sets the flag is the place to
> restore this: it now also descends into CIL_SRC_INFO and
> CIL_BLOCKINHERIT nodes, the only other nodes that can hold a block at
> that pass (blocks are rejected in macros and optionals, tunableif
> branches are copied into the parent). The CIL_BLOCKINHERIT part only
> keeps the flag consistent for blocks copied into an abstract block; no
> policy was found whose result depends on it, and sub-blocks added by
> an 'in after' statement cannot be inherited, so they are left alone. A
> new suite libsepol/tests/test-cil-blockabstract.c compiles the direct,
> in-statement and line-mark forms and checks the allow rules; the last
> two fail without the fix, 'make -C libsepol test' and 'make -C secilc
> test' pass with it, and the secilc/test/*.cil policies that compile
> give identical binaries. Behaviour change: a policy that only compiled
> because a name resolved into such a sub-block is now refused, as the
> direct form already is; clang-format was not available offline, so the
> formatting follows .clang-format by hand, and the Signed-off-by line
> is left to the person who submits the patch.
>
> Reference: ANT-2026-I1U0Q3GZ
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
