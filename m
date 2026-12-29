Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564103;
	b=SilMDWwh7ECCHB2UBhkvceZz8IH8j6ntFF0EcurP3R9AP3lwCaly8J4Pa1m1cBmup+XB
	 MO1aOZE/sdeclkMvPJsl+zAcKWvkN0TGTo2ry+09c5jKXDLCwENy34lanE01QfoQYr9H+
	 DW/MvzmYyEfhAk/u2XC1O7EgrAO/QjrQMHFj9O4UEl5DYOxJJBdhRjfjYIWllP+kuPXya
	 JWF2o0kznJqWQyhf6DP81mQokXTOpZ8yR4zmNZr1uAS31uzDHur1RaKmfcw2qEgB2bfso
	 s+a6qs1f5YXovuCDt9R6spDXnR+aDoJzBNspQhtmPQrFyNX6KqXsTNYhiRe5fLCFSVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CT7KaQwLrp/0yGUx4oq0mZD14ZCBojyJT2ou/oiuF3I=;
	b=cFdIeeiY4C7FPLoAd1/b5Ff1cxqXZaWUNYb4vcShhlDDn26SN/4LnZMxSMtlOXoN7vfG
	 aa7kaSEX0attWWortubFjQHGv8qYWCbDHXJZ0peXus8SNzxJlRj3PEfbJ7H2cvDmNRQAT
	 zk6lzloEHBr+AyIjF8vAeBkCF1w0cTFv5WHvoXSDjDxT8RmrHqYRcq0HvBPf6wyTi2BXs
	 IJS3JHz4MOYCQdD30Sc7mak0Qhhq+I6fmHv/32xOi499KKQck6EL3r6D+qK7yrTrCHARa
	 KpynntZQke2bvcD4KGFeI+Txi3VbTONirYJIIBD8XNlnHU/AuUG2Mke4IsKFdOYxArw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLPIRVV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAA1606A684;
	Tue, 29 Dec 2026 17:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLPIRVV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52E71F000DA;
	Tue, 29 Dec 2026 17:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564102;
	bh=CT7KaQwLrp/0yGUx4oq0mZD14ZCBojyJT2ou/oiuF3I=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HLPIRVV5lAleKvEES5IhA8tw4y2105Yxa148T1Q+AedGPL8yg9p4kskD0i9potSib
	 AZqk8TGE1qRGj2WCjuK0vNI7xVD3IWCErdmXA/SfjMylx4yOth0Vo6i3TzChXrBGh8
	 abfM8pyopr46fCrukfIsWfhQ0SUnYf6qEGpC4s/mwYCBVBAyAiAwn6dt/pwstYMgoH
	 ogWfuMCihIhSVYdcDDDWeEIN5K0k2bU3nK5+A0lrmBLTg77+YZrAEPla/+sOfpiaUy
	 dGgxoOYjQ4QZMxXnUQNoUTsn1FD0JwjQ6AFnVphjVOXb/RYbTzw8LzzHvWiZES8z09
	 K05IledI21N5A==
Message-ID: <sashiko-outbox-291886@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 17:08:22 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 12 and 14: no issues found.
- Patch 1 ("SUNRPC: Add RPCSEC_GSSv3 label assertions to the server"): 6
  potential issues (4 Medium, 2 Low)
- Patch 2 ("SUNRPC: Only accept an RPCSEC_GSS handle with the ve..."): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 3 ("nfsd: Act as the LSM subject a client asserts with R..."): 8
  potential issues (2 High, 4 Medium, 2 Low)
- Patch 4 ("nfsd: Don't hand a request a file opened as another..."): 6
  potential issues (3 Medium, 3 Low)
- Patch 5 ("nfsd: Ask the LSM before setting or testing a byte-r..."): 3
  potential issues (3 Medium)
- Patch 6 ("nfsd: Enforce labels on all exports with a default_l..."): 6
  potential issues (3 High, 3 Medium)
- Patch 7 ("SUNRPC: RPCSEC_GSSv3 multi-principal authentication"): 5
  potential issues (1 High, 4 Medium)
- Patch 8 ("SUNRPC: Destroy RPCSEC_GSSv3 child handles with thei..."): 3
  potential issues (1 High, 2 Medium)
- Patch 9 ("SUNRPC: Recognize the RPCSEC_GSSv3 auth_stat values..."): 1
  potential issue (1 Low)
- Patch 10 ("SUNRPC: Assert the LSM label of the caller with RPCS..."):
  7 potential issues (2 High, 1 Medium, 4 Low)
- Patch 11 ("NFS: Add a gss3label mount option"): 11 potential issues (1
  High, 9 Medium, 1 Low)
- Patch 13 ("Documentation: Describe Full Mode Labeled NFS on the..."):
  2 potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-11 and
13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229163222.2650=
404-1-ronniesahlberg@gmail.com
