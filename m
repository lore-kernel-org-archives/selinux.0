Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451596;
	b=bewHtfW7E5rMjGcAKNbHRhdaUOt18M4BgtdPwQIBVQBPqNIdphU3GTVpkCcePmHtQoAF
	 3xiYAzBpkNt7RSwOjkNkbmRHLZipK3gxtGP16v9kREP4ST5+EzKPW/xbrBVJlvU+yhUYU
	 mxSa44iGi1zdYWtzYxapMN4801MeoQe74Z62oUzl3S4LqIf7iSFjQfMej+UaJ1/bLF9pT
	 bT2ve9/vos54VxykpFO6XwnBHUwr89uepy1BZiTEJ30szH7rAyXo3W7bbagmcgm4R9rlK
	 v7J/cbEMO0s3SmMROU7mHm2+uQoqZk9xmChAXBJ3sf/GkA2qlgE6RiiEWGEagEQdvCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3sXE8uU5vOOB7kpIy/psFP13ITe3f7G7GI+2yFU8vXM=;
	b=YqelEKEhFwrQbDNyvFoIVvrQbi156htWHz4iplThdIRMKDWtvYXkZy7h7mMG91ejMw0G
	 G6lEcqzL1tU68ZVz0HgMTUntSP38oP5TIrr9YYO7DmCJX3pOKQCz8fJDrW1JOLvBPOX5m
	 ceu1ZbHq+yXVMq0b7j6EwnxmJ+Mpz6IVM+O4eBN2BtGpvHnPs8S+iBDsRwdU9nypzTlmt
	 sWYbVJ1dIZ08rMAuucSMCoMVt/74nqjrwkY8R6gBLQU2R81L4De42SL21cidaM2CX16gi
	 3ydMVjmpRUjeztsi+0F0gfr4GzxYKO9CkImo47wDL0USdgEqkttaz2OajwxddeGgVng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+1NfN4G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E7B606AC75
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E7B606AC75
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+1NfN4G
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91c847584b8so4577976d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:06:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451594; cv=none;
        d=google.com; s=arc-20260327;
        b=eL+uPk4VGbCEkZg/qp6S2EqILu+2Ei3Tzcb3GlezPN23JoEnK4JF84oSbK78rncvgG
         oXUL4UV9gYUvHbSETOmT07LRIEcngS3+WmXxwnSSVFTzsNHaw9ju/C2UjMnlKs8gVJlY
         3gV4D5EwlNp54OdO+NQUbjbWv6h1S3EVy5cYIt+uadp2QSjTLhv56CdD8Hhp8AaNhKVE
         Z1gC3Oa/CuwRqWIW+jib4+cz4HKySWwskjxL+HGaNmKQV/Gk27+2pPSoQu5du0obqguo
         QgKNniWzpV/2xRyLlPldojgbh0owEadPJDS8iebV1Wb6/N+ZwlVADQfT8ofrDmKXmbHT
         IH7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3sXE8uU5vOOB7kpIy/psFP13ITe3f7G7GI+2yFU8vXM=;
        fh=ynz/8+FwD6qg4pGsVrM1o3ZMcJz6Z9Ld9eMncvonVNU=;
        b=Hiry1DHLiTi6ZwIlcaUlv7DhmqiTwXZAT0FWzivrZKnHQxUDWhswC881NUNkLffDKh
         8O58n50RARy8b4hSBc+fCdhQOxm4xeaCSJ8G71RYOKMW/BiW9THGd3JA1cLlDcIGEsGm
         +4x23DQsP5U1WkidfaPUpZL37pADbt85QA3sILjEAhn2S9OD0KE4Rvko0VxYp+qBnc9M
         KdGCkwlXy7nM4QVp9T4vwYJKFXIVtcNb+VrhazoKrdbsxrWPegSTyZ7RgnxcTVWRBN/G
         zLrg+p4y1o6cUJTUyxKtTHP837TGNIuUNWS9xu60PLZQ0VEf67l+ulcuppLQYx1xishf
         pD2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451594; x=1798056394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3sXE8uU5vOOB7kpIy/psFP13ITe3f7G7GI+2yFU8vXM=;
        b=u+1NfN4GNOFNpJPgTo8RrKeAbIO3wDAjKiaFREDRbZCJeK2prytPNRjPOaadBRjR4Z
         Xhi+5UfJQu9bYjh79x8uCv69DQlQzaCMiV9I8LLowUXbinx024z9Side+4k9ThJIvtZi
         Mz26rlP036FdBaqYcZLe5RgTBvAkjlacaiIFTPizAOc9GpJ2k7LfVKU+Xo6jkDNv+9Oy
         F7msuHxO2HhIQmut4JCIzOXg7ZVA8D3IDLvZ2J/5vGsdUyeuD7mFpUGiR61M1ysLVEs7
         bfWXGylvDDxHwQy4NF+rHZPx1ueNVihJvKo4mP3KWxKHjJa9czU328wX900eeaMrmmhA
         l+xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451594; x=1798056394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3sXE8uU5vOOB7kpIy/psFP13ITe3f7G7GI+2yFU8vXM=;
        b=w8C8Uy1bp1dvSHo0onCcnJeoVBkCnCHgDP19q+jD9sNelNrFPsnjj7h/KjGAeCguLl
         8xOtne+9oI3UYGR+6IhyR6iTtJoRvLhZuCa6NwBaTcffjdlowTe8AMa+QQ5Kbbgse/N1
         BHz7picp2UIZ0nqMBJHbyP7FbCsb93ypS86L7CEGc1m7eP7P2t82L/vWpD7VdbZMSiVo
         P4r8NnVOwpf2OOoNlD/vc7g9qYU4yWkvEjX5eA15bpkx/4w/kUeiYsZNDMAYPNZoPXsa
         YzSP9cFfmlHXIkYdEgdv2Yeh72QLXnY8aD303kIVt7e6wCskP+1ZYKexxt52gqStrN5H
         xbMQ==
X-Gm-Message-State: AB4q+uFyt6LBrVJN+h1nwyTf/vWsAYTRWdbCeDDNwfwGUxzMOOQS3UGw
	6ImmdChBRfdoOW+utNbw1Qj9vXLbUP14/yUWP7GKHzcb9VXrYeQFvGQJTmKP/fF6blgZ5KzAAIK
	Jnz9tYIOuCai+E0jqmYU4coyYbi4ISJw=
X-Gm-Gg: AZFdTZcx0V5P/DyL2P6eGuN5TUvbMV8rLTc74O9/1+NmrGhmPo7s6e0jz+uGWrWhM6o
	9OyuJfm1NQ+hhgYufpdd2peqxc/WOQfDShd9XAlje6JdTucYfsonwBeB9WM6zbXWyl6NoTn+/uX
	6baaP1k5E4qGtzZQr8TQ0LTFEy+4/GP5SH8s5pAS9vFf8iaWZjDNsIUaKmV26gh1inYqPAkcvMd
	OwxN4jNo3Be52AXorlYO2PMW5C9pmLnkODSIq0pFL1hs/Cz//mq+OVKvpF5ejbMk6WYLEINkevC
	IQKdsOw37hEC98CmviX3KSwp/knwZYMscPvIeel6RhQ2tedKt6O1hXb7mwxnv0cuAzF1H1PYSdk
	tQ4LZ+XTyqJlRqQEJjF5jLsBSwlX3qQew4W0bWY2vPfowm1fckGX5SlnLmyzxL2weHnKkY6zDsP
	TUM3RxmiUucrFesxjp1f7Y8/SXdFQ+OX7HIXzxsjqps/ogeEbjNI+HBLQilS1+HF3Ty0IerDvmp
	FLNb9R5
X-Received: by 2002:ad4:5768:0:b0:923:b2f1:7b60 with SMTP id
 6a1803df08f44-9244732f8e5mr21575236d6.31.1797451594432; Wed, 16 Dec 2026
 12:06:34 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216131719.2364304-1-cgoettsche@seltendoof.de> <20261216131719.2364304-2-cgoettsche@seltendoof.de>
In-Reply-To: <20261216131719.2364304-2-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:06:23 -0500
X-Gm-Features: Aa3M54rE1gd_o5kpoqQiGw-UlG8EEeDjTzXrVKYAJB9QUpW9rGeMX-D0Eb8CWKw
Message-ID: <CAEjxPJ7G2cL4YKe_tU6vVqu79fsfekQ1OGCvEcthtbP3EWonKQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] selinux: free InfiniBand end port device names on
 policy teardown
To: cgzones@googlemail.com
Cc: selinux@vger.kernel.org, Paul Moore <paul@paul-moore.com>, 
	Ondrej Mosnacek <omosnacek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:17=E2=80=AFAM Christian G=C3=B6ttsche
<cgoettsche@seltendoof.de> wrote:
>
> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>
> ocontext_read() allocates a device name for each OCON_IBENDPORT
> entry. Free the name in ocontext_destroy() both on policy teardown
> and when loading fails after reading the name.
>
> Fixes: a806f7a1616f ("selinux: Create policydb version for Infiniband sup=
port")
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
