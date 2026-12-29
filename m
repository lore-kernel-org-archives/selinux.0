Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561953;
	b=ZJmEFyY5y4fOLE0kZYxtvDeOqlDUB/xlbwnBLKGW8K+LeUeI7JA8PsMp6KcGcDCukJLY
	 b1VLpFYZ4bOmUoev2U4BaR07E7JXHmDj2SYHM0ifbLhdP7CT3QM6utNjdVVL2bYGYG41Q
	 zhMHjNVeQUmV8yjQzoZRCTr2ucHSN83eEWbx6qBgENqh5lSpDC85+2a6fsY/+7uklaEDW
	 YMz3egvNO3IcCiQdMK3TX8gwUDIzz8ahoqpUgxT9ZoICOZi8c7PxXh/FGYULUgrkF6RMB
	 QbrXZ/qWS60kkuQSRsE1FATBB7D5h05XHfBo+FZaN7rorxXi3mmNr0gfr4/ezDWU/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
	b=SgRbr6tV59WThghw11NOSIKbsNgAo94Asf1XOty/dwmmuS1erhmKH9DN3qZNFZa1hZDv
	 1SVLWVaRNUqRd9tm4e1YKpdOFMxhrO/pbnqgJdku0RCyYDFJ8FDzgaMOHiUXbzAE96mgV
	 mwRerhwaLWns0fJOmnwM2PkjEN5KYcx0Nu7vssfVIYCjbJILg89d4gF5K4hj1n3RqL5SF
	 G2zBRZfFO0Qk0lA2to7ZzdyUlnqGBbDAnyig72cUcCBxmXXaXEEr74W6WlgvG303Tt/BI
	 3HBYmbn70vGnWIMn8akubX1ePgmTH3VcgVeVjN+9aPHDSXu12ZzYxctX6R7S0GYNFLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030FB606A335
	for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 16:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030FB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uii3kSuE
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so2512581a91.1
        for <selinux@vger.kernel.org>; Tue, 29 Dec 2026 08:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561952; x=1799166752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=Uii3kSuE2cqDBXG1OP+/3e4xszqHE/wrL+h1uOqKOar52YZWg2qUg0GneZkBawE6tt
         k5EAgBzbzLzFThJ2/lFdruvCEFmnJCimjJVekNI1zd8mP0MwAt1Qa5JHOUtTiO4LMbnP
         31sSsG/E0KSTU8OS4kcgWdu+m/+CyriLW/MwndQVFE2oKJgphasTCa8/oxKAPUPhKJcv
         K46cfwnze7srX8U1kfkfAZZLVgDA5439yJ414Tdx5BK5+H06BjFAi0TljYlMGNhuuShj
         la0/TchfN9bGI7OCk2TG8aPyF1Dh5OOHPDs/9+6hs4NjwOp+ON4ou6yk6e4jj1SAa0nw
         BmbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561952; x=1799166752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S34jcvhBHtxbBWUxo2AEzKlqVmlNdSpbhQs+M0DSreU=;
        b=pK0zisgHt3+im7K16GXaE+6CS4WnjvLlVcuFn4SeuEIEjEetMTmyZWJyXxw23adfcS
         ZYSaJfrVMLnFsiZ0n/0EI+RxknqQVuutgWs8bT3QL+TQdVWcmslrefw3K0+STg88go96
         wZy7eK29rhsIqCWRaRbLib5YK5uV2KP3O/8X1xKht8lROZr3A+CM/HrPc8K9ZmggAeZo
         PbvFigTrydmPo/hTgBfXK0iXoT09B70UdvtpDgexLEB/I0jVGAgpmbsPnkzR8zPrIhjm
         L1/e2XQkbTi2gYCf21dSiGDk34lUVUVnOLWMI6ZhDf6dnIFaIJKDY/UGYxIV5/X2H4Di
         Yjmg==
X-Forwarded-Encrypted: i=1; AL+hErFRAFPA7oz37cWabKlIDwWWNCoSKtwwldNN1YNn96MhVellmMhvBwo5ncx/aj6P6yOXRYhioZIN@vger.kernel.org
X-Gm-Message-State: AB4q+uGWua49ws6pwvVQHyp30qegyc+OCthSy4bh6kecJXT7JPrZe0Lt
	lDXiz3oGiUgqS0j0FNF92F0vBrfYwDjCcSKGn6EB6oo1aFeCQoCGk8iX
X-Gm-Gg: AZFdTZfDSQ4uYVly0T34mr5xUroaBNGLlHbN/4VUlWal4TOG/N5k44yKVY4sMbAILcH
	2JofPV3inxudDWIuiriSK7hnmhJeDV+jglseGK0ceQMR6br1IHNECv41+33tY0PzOWp9C6CjSzm
	+YYpd1szp0e8UOqOm/4MAUHPHp0QKyNv5TflvGxIZaXb4pZLbBrj0Db+eV8EkHsS6IF1qltRLFe
	1UOe+19sMTn8P1FmC5OaLQjrTUZjRIZrqhtLHjb/79UEVu7kSVA0B5MdGybOCuNLU6Zf+A9Ul05
	aDpiVlwMmrH8pkkqsbHdFfZKPSxF2Rk9XmrE71B1jUGCsWZT7I3a/Wyv5dQKV2586cxZbqJGe40
	lWpCNsaxsx+uDdzrrdOajUlNeUl4Vtnbd9Dpy1c6x/K30LjyGhQLmqbfgiZZXmkRsBQf9ITvqQB
	LWp+nwbkn2PLzIQlIJzDRom91f21Mnt8y/jwuPb9CzNsVVtB3nD0PBY5Wst0t82BqEMNCkR+zwj
	NMSRgJlrGHXsc9mWCsGaH+SVOETgSdxCea/6tK3a/+Vb5aHFfqEGtmFa7wTFhuUR/2c3pgohQ2E
	WMTdsdYrV+KEBtRpdAXOWYTTzl/zE5n5memw3VX5SoSQs/I76M/vhdZqeDtToZLSzTxyKozBnJt
	DF6vLPEJU9uJN8IxX90Sv8obYG4DN5xxWsXq7fpjAClgDWzvg8QtHQX4wzz/efiDFB7c2aVJZHs
	Q=
X-Received: by 2002:a17:90b:4407:b0:3b0:a511:fb75 with SMTP id 98e67ed59e1d1-3bbbb7d1fb9mr18086989a91.40.1798561952273;
        Tue, 29 Dec 2026 08:32:32 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:31 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
Date: Wed, 30 Dec 2026 02:32:08 +1000
Message-ID: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With Labeled NFS (RFC 7862), a client can store and fetch the security
labels of files, but the server does not know the label of the process
making a request. Only the clients enforce the MAC policy.

This series adds the "Full Mode" of RFC 7204: the client asserts the
label of the calling process with RPCSEC_GSSv3 (RFC 7861), and nfsd acts
as that subject, so that the server's own policy is enforced as well.

 - 1-8 are the server side: label assertions, acting as the asserted
   subject, and multi-principal authentication, with which a label is
   only believed if a trusted host vouches for it.
 - 9-12 are the client side, with a new mount option, gss3label=.
 - 13-14 are documentation.

No labels are used by default: the server refuses labels unless
gss3_label_policy is set, and the client asserts none without the mount
option. The server only accepts labels with SELinux.

The client and the server can be merged separately. They are posted
together because neither can be tested in-tree without the other.

The client needs support for version 3 contexts in rpc.gssd and libtirpc,
posted separately.

Known limits:
 - NFSv3 works, but has no file labels.
 - pNFS and LOCALIO are not used on mounts with gss3label.
 - Not tested: NFSv4 migration, and refusing labels with Smack.

Tested between two VMs with SELinux on both, NFSv3 and NFSv4.2, on normal
kernels and earlier versions with KASAN, lockdep and kmemleak.

AI was used to prepare this series, test and review. Claude Opus 5.6.

A follow-up series will add RPCSEC_GSSv3 structured privileges and use
them for server-to-server copy.
