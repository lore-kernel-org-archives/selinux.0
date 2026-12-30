Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798660925;
	b=JaS20wuYXT3IGyhCE8gl31vPtVlnoxtTwY1c5QjxrxttnmaRglzkWXKrdmu0y484xNtU
	 qFugV2E2Q37Xca53l5qDqgTzl2ltnhJ2NCzpycNFYBHWtdOxURunj7asxxoTyHbvdjZtc
	 oS3zDULY6xn9rEsgYjFC2y94KNmxErTP6PbM44wAw97kWuI/vJH/1dhmGxR23ZZ1506jD
	 JTmF7MtPryBf63GA1OD3/u/FhEo7m5X1fY1nZ3RNakmoo8TtygISssNQMrL6M2e+Z8aKA
	 FWDkFnWcyN9yU7cbLI+FR3xQFve6FuKeKfl3oQbvByjWRiKIrhNZ6BHNva0A3I9isww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
	b=EGnKtbnh1cYUiVQHApxf633sEAIvJHkdqC9TNTgG5xZjzu9VfLL8kojJns17BCXDVqUp
	 tME0eB2ItXtTFZuFobKyLX/N4fh5X95Blc4gOmRRSAlA9ju3g0Q/R71gDrMDty4Hd+QYN
	 Eir88zklYgiV43qTABLwUkmbXyBCbNiVH80v5/0UhMrjwEam3S2St8H8+1lInxb6jLoym
	 ASDrTKYxKrsJvqPsOyePXbSVkoJKV6sA1Zb8Mr8o2IiSXLlj4B79YZG8eNj2no1/9ASPo
	 Avzlr638fn/SBb++Jz4Ow/VN8RmZeQyDQPL2mJY4Kwb/NGePi1orx9TTl3ZZ9Ncy5kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2326E606A687
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 20:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2326E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iL235BvF
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b92245c36dso61001147b3.3
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 12:02:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798660924; cv=none;
        d=google.com; s=arc-20260327;
        b=SaxHt0kxsGZQPjgsuk4qdri5wZcy4pD8skgBUPc98iiKfMEnvXSti11xzgpNlr9wyE
         ONDcpa/uDSV7/xQoho+Qy+VifdZWHijvYvCwWZmp3IiAZKcVAYEmtJ/rkj9qM4hvDsg2
         rbTZe+pDqICTCbSKzBqo3P+LJvZOF5+aGcMZ0Pq12ucu0G2c707buuhn01wd4bCyhNTe
         8zwv700JhOlCuuhX7MKBhLiKDKTrLSrbSx84RyDWYOxWVtntL7I7LsMoDiLqYeZtOOvb
         2vLCCUDrBgc48GfD9nhCq275vxCLq13I37xUHWodEkVlRBtqalHWd5PbXPjlERazbgi6
         R3uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        fh=nHr41t1l+Yny5stzwzk5YNcwRYvNdAH4dtADoXv2XsY=;
        b=dXHhDjhwEiZjGsdQ6Ze5z4JUtAFap6Paf8yriilSpiVVwYoHHesFD1xxO7oQO0wXRp
         3bz+lqbhrOWVJYlZkdSD17N2tTNiIRpCVF+B+u8q85OZdfsibbynqfMBHub8TpMvgJZo
         5IuvuXBc4fzKHR3wisU6UKxrZL4cqQtxLL6ciU0j7hpwo1RPK2OZz4SARULD7wyYrd1k
         9lILqB6OxD1SGJ7u+ZymZ8crq+7wZuKlg467OgqnT60JLOd31bLa2BXuBjFchLNxjata
         S2rkmhvAFYCRvquq1xRNe/fMqTKUMJ5pj0WSCPSPEKOcdLiPXXMAkuQTzw3/qi+rqiXR
         a9Gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660924; x=1799265724; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=iL235BvFdnQWDQBEleAq01vDCmsoQyqkx1CeKzbhm3RI7DKB6muTxBEDQTLgof+UuR
         EBNIC2raPn5D7Qmd4bo3i6dE2XFIU9Y6FBrkMUNKn8NOnDJo1DjM7b6xSdPAvmYJQS15
         2PRKEZAmAA/4m4Mr0aekuanfTLD/NNfzdqr+gMs2UnFazDZ5r4qih2sa+/YDdCvs84lg
         G/6OzV3QrUg+PdRJkjxV5OeuKrXs9IUYriXgxesIAv90c6rzU425n97oaGs3Hd21Lq+E
         /iIhbcxD/Jy9DrmSPEvH5ehSBco97Ou+9DeO70X7OQVzh4inx2CAcdU1DwUSc6r3VUn4
         jpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660924; x=1799265724;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QSrrQBv3WXVGjzMzG9+bW+YdccAvcXSlcSJaXtLsX74=;
        b=RITcTNlC/538lxeooxliu5pFcizcMRUAefyUn0pVpZg6nEDs6MI3a+m0khujv+vfs4
         n7u3rMfDtJCK/BzD8SlomU7q6Iv9pVimv4AvJHnrD82bz6cFYEpERrl+n+aAV05J+6xp
         VC9FaFXt/QFtTJ8TszyrzTstvB8w/Demk+v2aSlckSulsq42lD0OO7aKTXyp5XDX/xp8
         dNuFTrQY0AibWg0pw7FfLsM/kY2QPx8XRG0a4PtRDRi28Qrn58Ubfo2HQf7MxcNuImnb
         rDVnSujAeUAa5nQIt8wNDioinrCezwa2Ouff5QQMb3mx7I/+oMOm55FTRclj8UgBF6aA
         9R0A==
X-Forwarded-Encrypted: i=1; AL+hErH+SiWJFDb87aZwGVUWcxASKeisOVE1iw5jlAnrqly4L+kYV77pi9IELpb+8zNda969zHiDg/sM@vger.kernel.org
X-Gm-Message-State: AB4q+uHoTDqLuWJQ5HI7TBOPwt0dPqdRcDdhyFtRnyp60ITgGi98z+CK
	Fcln27o6PIUIIj560+GBtekDigSNaQtUqBTahWyGng76RexTVvcE0wi/YDeqXIqiFmMsZ7TJsh/
	wGRq/P69HKZajCbCHm8jQQRMeZh6V1lU=
X-Gm-Gg: AZFdTZdCDl6cbxa6M+9Y6DBdhXiDMEdnEfI5aWdSqZaPOnXBwalHRImfB3cVGRYv2+h
	3grVKjgoQNM+ndplpbc8SXb1xZkVM7oj5Kn9uowzbiqdF/oxp+vjyo5QwSpeZyDGUHu9fnsdA2P
	8P0sYfudiruXzhh21e36CnvwL2rmDisX7dDiXmv3EhxzNHPp1XSGlQfP5BnUCJMw2Y+zmCw3Kji
	4l7Tq46sYEofVgC5QVX1F3ePvEyT66dNjmNIZUJ21isWRr78ZGo8IzcXl8ZhYzOhNqNtSQ7mg7+
	83Hi5SzwjdPq6Kr6Mb6LLG1Nv1gIsLbGSauu7uRypHGPqazuDt3eZK1YCKnZyT9kVxHetGluuvz
	p12aQztpc9nE6VJJCFg/JXlNuQ6vMP3OwDloCqnEXmE7r4QgRVM9u7FeCWtFcB3HP7bmmHlKk55
	PmeXs0oaW9Q09DxTvYWISiI86jQF2YT8ZlvER3YMGW7Q==
X-Received: by 2002:a05:690e:4812:b0:680:57a8:2f04 with SMTP id
 956f58d0204a3-6820e9c59bbmr5957561d50.1.1798660923799; Wed, 30 Dec 2026
 12:02:03 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com> <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
In-Reply-To: <4fe6854c-46eb-4f9d-8eb3-2a8e0e0032b1@app.fastmail.com>
From: ronnie sahlberg <ronniesahlberg@gmail.com>
Date: Thu, 31 Dec 2026 06:01:51 +1000
X-Gm-Features: Aa3M54qGW9fZnparoG7ry9Y61QZIo0xNLidK82ektsmCKi8r39InhiomvMMjWuc
Message-ID: <CAN05THS5SV0PKfqgEq4VTnmzp_QfiP9r_PuK_XCJT_va=qGkiQ@mail.gmail.com>
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
To: Chuck Lever <cel@kernel.org>
Cc: linux-nfs@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	selinux@vger.kernel.org, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 31 Dec 2026 at 00:14, Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Tue, Dec 29, 2026, at 11:32 AM, Ronnie Sahlberg wrote:
> > With Labeled NFS (RFC 7862), a client can store and fetch the security
> > labels of files, but the server does not know the label of the process
> > making a request. Only the clients enforce the MAC policy.
> >
> > This series adds the "Full Mode" of RFC 7204: the client asserts the
> > label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
> > as that subject, so that the server's own policy is enforced as well.
> >
> >  - 1-8 are the server side: label assertions, acting as the asserted
> >    subject, and multi-principal authentication, with which a label is
> >    only believed if a trusted host vouches for it.
> >  - 9-12 are the client side, with a new mount option, gss3label=.
> >  - 13-14 are documentation.
> >
> > No labels are used by default: the server refuses labels unless
> > gss3_label_policy is set, and the client asserts none without the mount
> > option. The server only accepts labels with SELinux.
> >
> > The client and the server can be merged separately. They are posted
> > together because neither can be tested in-tree without the other.
> >
> > The client needs support for version 3 contexts in rpc.gssd and libtirpc,
> > posted separately.
>
> Hi Ronnie!
>
> The server work is intriguing. It can proceed with review and merge
> once the NFS client maintainers commit to their side, because as you
> noted, this work becomes meaningful only when there is at least one
> client and one server implementation.
>
> A set of new pynfs tests would be useful too and might count at least
> partially as a client implementation, for the purpose of having the
> ability to test the server.

Will add that to pynfs.

I should also mention that libnfs has support for labels and
multi-principal authentication.
I have used libnfs in manual testing against knfsd in this series.
With pynfs client support that will make two implementations to test knfsd with.

Finally, I added support a while ago for this to wireshark.  To not
spam the list
I can share network captures and keytabs for decryption in wireshark
with interested
parties off-list.

ronnie

>
>
> > Known limits:
> >  - NFSv3 works, but has no file labels.
> >  - pNFS and LOCALIO are not used on mounts with gss3label.
> >  - Not tested: NFSv4 migration, and refusing labels with Smack.
> >
> > Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
> > kernels and earlier versions with KASAN, lockdep and kmemleak.
> >
> > AI was used to prepare this series, test and review. Claude Opus 5.6.
> >
> > A follow-up series will add RPCSEC_GSSv3 structured privileges and use
> > them for server-to-server copy.
>
>
> --
> Chuck Lever
