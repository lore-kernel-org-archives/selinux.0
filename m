Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798879342;
	b=vhDLe0IzD0akjCuAD3WcAYeM3UDUss7GZY3jSmiQKE07hNcpZBLjHm4Oqy+6fmOpeilX
	 ByyrIDPwBMSAIw2ZWBAnRiAI+Bqq3f5KdKHMQhKDlIyL5/UWsetsuixlWfWoeJ4BeP4mE
	 4gytydToJwpN5wGiedM3XfmtfmvP99PZCIjfZT+YYdyzwsPGX0g5pjGYFfnedC5bvKJ2k
	 B5yL6vZpt/8SDYqACqXFFfDp44y/RXI6hz7Gju4CQpCkBrIC9Ehz3Q/4IeuwcXqlWiBjw
	 K9sJfzmjWOOBzaywaz6jcO+z84JS/krgw0bzZq2zO1Bsxk/IDLnulsCy8SRePTBdreg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
	b=oORJbFd5TB8gbA/ufTqhyMIygShKKr3kMAWCc9EQ3nS2A5Ob1pGTHNqovr+tg5VZcpPV
	 57+1tKO1Ifntfo2t/OCgs2zWEotI2GS9SLVMM4XwMMM3N13Ptel76f5viMlaijcrQjsN7
	 TIMjhaB0HhCCtX2FxDEwYOS5q1riJAze0217Clk54CRqFnb3w6EwW6jryryv0KpWaZdgQ
	 ilufuEPHSZ+u9J68YRHC3DPoNWtsbMhJI0ahnw6vZ8YJg/h2fTDV8XiWi7PlwVgQ6EU6e
	 HhwAMGCC72bugQTDZm+nFhV1tbUpv9AdoIywpGFvxu8qPBXvauojxXFQ5ROea/PPQqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9D8606A683
	for <selinux@vger.kernel.org>; Sat,  2 Jan 2027 08:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mdi5I4G1
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c8410f28so1733570266b.0
        for <selinux@vger.kernel.org>; Sat, 02 Jan 2027 00:42:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798879341; cv=none;
        d=google.com; s=arc-20260327;
        b=QoXcFg8yBN4Lugjufd721xC3DNNF6mOMPccwEMgydKqQHBkiNNPLcr/dGLMixa6gVT
         mTONpNf+EdU0+xn/aNZQwuLLnrbTQsOR5VHvBQrMA0Ez+Xg7oza5tNsr4uIcziAkb7RJ
         kCPhwd8a5ZEBk0bGUxIahUupJ/D1IEb7jE1WnJl4CUpCt/r/h5ae2lqPJXj175kUwk/W
         bM4PR3Tx7dZi/xRj38WBoBdJFWpN0A6ZA/CybPI54CX/xw48iXvgji7uIYz1Xaq+0UOJ
         ve4fiQ5Ih/YjNfPJ8XZ7eoLqbPAmSC6MjqfRagCJLREHs0ntpdH+BPWJ87DeHSJ1iKOf
         Ncng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        fh=8mndncO6fWHm77fHLPX+XgxN3XSKNB8OMRgYTo9wsug=;
        b=jNTCV1Y3T8a1+snz0IzlpIOYDRYS3Ujc5d04KcU8MylJtkYjaGRajPmZfgQFQ9q8B6
         yI6iC7vEt4GwK3rEPSY72CR6cVuKkVlVL8xawYPUfoJ5+pxB92RsAunHjrrdGXpFJ9cL
         n9/ngytIT228tag1BKzF4jSAsNGEBwSslLIti5r2RsUDe3B+TuSmfJI+m3h9/Jx4CiDb
         f3wobqVN4VfGXOsimRhxFGYmimbc2/+NOuoXA0UmJeBlUgs4GPEHQ97M5Jt/3kYjY3FW
         2l/hw6VRxPlIqRZAMAAlSWRt6mFfsy+TyDdWlo2lm1UQdgvOL34lrmlQ7qSdiLhdwq6o
         ECJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798879341; x=1799484141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=mdi5I4G1coPxRxk5BIeXYp0xYTSYcASFvEibEprQemi9/dJNvaPWe0e77fImgmVy5n
         FnWg805jTztqE8ecI8WWvdlTGlp7/tlsaVCTAlgteB1z1ZpiK5bes6hN6ePfqlV2bGLV
         7nRFzZYt1YKEnbfRAwmSB9MU8lLoOIbzVqQ4Y659SfiNp8l5Pfp0/i3C773kXJc0lyl6
         NOIGUzg1bjh6Ka2Q4GKudvijymPF1uCQ9XMD0H827K4IWRKGv1Lbf0JCZ8/I/aZSd4c9
         Ulf/IPdIrS9ndlxHRggFSCrNy8OWqvpHdA+gXf69cMRG9il412Uv3DVEyuRRabHBZEva
         39uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798879341; x=1799484141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/1E2zEGtxwuW1b18jc2jcUyvlIGAKmlVnxWO08ff4TI=;
        b=rH74+Cw8zQHTSePmIOigJ3rpgktbucKri9iLlXDRv5+Sw7J62Im5SHcOKKZxerHasZ
         HJSJ4xtjkEwp6tuaIo/y7WN65N76AIHHDaTs6C9pHQweloU2G0Ldiz6GyPJ8YJgUdvCf
         6l/aNGpwYNGZbGXH8A/lVWS1mcYSeXSDDbnQT1PXkxBIf5EsaKh6Qgmv3KliQdfFVvXI
         001Z3zrHoE3lH1DEtI7hAkR5S+/1m0m77hz9GRo/ORg3eeMPo1oM38BZjFR4+RZJBr83
         2DXjpUlfxkFXbcG9aIhIPslKdPWSZN0pdmi8Og5HYBZUZ16lTE+HwOYoq3FKoXn9rGkT
         PYrA==
X-Forwarded-Encrypted: i=1; AL+hErENGHIMcWguPCltBa/3ZlBuE2Jk3lZ2OTchFyzXIz3RivHJpRZpZchP7TMg7BQleSVChv8fdf7+@vger.kernel.org
X-Gm-Message-State: AB4q+uH17TI/Lg3V8oHcRPLR0JHO02a3BfDKaCyVArL6sk6qBC+g7GPt
	oBkYuggdDm7VRsjKDh5yJqG8dUV9KH3QHZV9A1Qd2aH9m0G0Jk3XLxH2k9WcT6lSNGJ8XjxAKgl
	u9sLyltKxbEGCTToE+Ey8LVfA92UUkaw=
X-Gm-Gg: AZFdTZdKNaG+5/9BMWcmepWTp9jo4sMwi9mnCv+CJfqjApR4o6UyfDErRVRyHtkgy5u
	vSzMEavXJJWNObTiv+xlI524abqvdYOBVxCPmdeOqSsTB3bTEOvaYCtiphzrSYADuHh5i41zTJE
	KpM/dGqaZEdENy6jNsXVgNjV+rkzwqP5Te3zNdp5A5Idy8SaPSlu+WrdsBPb3mD6uW0PY7vsD2d
	LbNvBVnO1PeYwSr+q3vBPgk9rKegJmNrnqCRngQUBmZ8tKaBfnPeBIzJpOMcNXNgJi3zepYpz7g
	/Zj72QWAUk1Dxs5dpwzT2WQCBRW5lE/DHA3gwpMoIF47AtUt4EyHD5mVF7lm0ctW5NSJYsiHw8X
	y4Pn4HAngLZIiw96ugh5DclsvfvHciR9mEsYW84/THfqmWRNixPgQysaGcF0=
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr2203163466b.28.1798879340728; Sat, 02 Jan 2027
 00:42:20 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
From: Lionel Cons <lionelcons1972@gmail.com>
Date: Sat, 2 Jan 2027 09:41:00 +0100
X-Gm-Features: Aa3M54pxCxax7uv3pMe22rjuSjef6dAz63WBTmjb-OVQ6ZDHkUZyFoB0wkIXOPk
Message-ID: <CAPJSo4VyAqNRisoP1xe-_Nz--NnuFvSkN1itenSH+tWY8o_7wQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>, 
	Jeff Layton <jlayton@kernel.org>, Trond Myklebust <trondmy@kernel.org>, 
	Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, selinux@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Dec 2026 at 17:35, Ronnie Sahlberg <ronniesahlberg@gmail.com> wrote:
>
> With Labeled NFS (RFC 7862), a client can store and fetch the security
> labels of files, but the server does not know the label of the process
> making a request. Only the clients enforce the MAC policy.
>
> This series adds the "Full Mode" of RFC 7204: the client asserts the
> label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> as that subject, so that the server's own policy is enforced as well.
>
>  - 1-8 are the server side: label assertions, acting as the asserted
>    subject, and multi-principal authentication, with which a label is
>    only believed if a trusted host vouches for it.
>  - 9-12 are the client side, with a new mount option, gss3label=.
>  - 13-14 are documentation.
>
> No labels are used by default: the server refuses labels unless
> gss3_label_policy is set, and the client asserts none without the mount
> option. The server only accepts labels with SELinux.
>
> The client and the server can be merged separately. They are posted
> together because neither can be tested in-tree without the other.
>
> The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> posted separately.
>
> Known limits:
>  - NFSv3 works, but has no file labels.
>  - pNFS and LOCALIO are not used on mounts with gss3label.
>  - Not tested: NFSv4 migration, and refusing labels with Smack.
>
> Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> kernels and earlier versions with KASAN, lockdep and kmemleak.
>
> AI was used to prepare this series, test and review. Claude Opus 5.6.
>
> A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> them for server-to-server copy.

Will this work also include FATTR4_SACL support?

Lionel
