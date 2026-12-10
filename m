Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933787;
	b=0s0OnWKKk0fEjMCljBQfSeqbrrOdraYo036FcYh9vbtLS+YDwVPqwPMN1/aqIsZSIx7b
	 H3/vqVLG+WLHety3wHxcdit+kRSi1RuTUoPBFyv+TN3Lt1U9zI21Fpu2kNAT978o435M9
	 pke3b2dwBfKE8VB3Tb4sPKvn4Baxmykm6zkDuA+E84lGYrMjnlltSPgfhLvN9/2+evCEG
	 Fj6hDHLsbbFLcis9w/LiSjP7kRQNfD25QMXIiYat9iZZrNrMyEdNYorq2ewimh0WsW9Ky
	 3GS1+Z5FWHSyf4t/J53CrvCaq1xdt88nYT7+6byacBJgTK7PfxvD5jcMMIQFMfMWDBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=m5Rj+XmTAvvhZ/WB33vDUaVq7OAACdCkykzQTT+xlGE=;
	b=B3fTRyvUxEBh7JVV042QnZ0k/RlS4AWm2xASByuQnBhKw8y15y6dai21XCLUqfuxzRu2
	 TLqYmkasXBIxSAkAtnRZhOWFmajMw/kVsIBLeoIEFPkbzQosv/GOj61F951AHJUOFIYN6
	 epJ7fRrQJdAaCpcps5cjJZk37ecgo2WjosQIV41AXYLAIrPty0sK0pZMx/ZLNrPGpfjsF
	 tRt6A3fP4k7DA3eTycRX2C0A0MLlXgADLaqlZ6PraHwG6b/xov/ZjFst6ghnWeC9ytMUs
	 gyqdBwdMSXbZ3ysGnQ/pVl9a1x4MTuXYfSWUigT3KDC4HmYE+J9hdGZj9jfhcDIMsWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQD65Njp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF15606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQD65Njp
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-677d35fd1d2so191742d50.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:16:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796933786; cv=none;
        d=google.com; s=arc-20260327;
        b=UqM1lxoy68aZUSCeIocT2tF8RR10SZHm6nUsqVuA1xntlKvKpBhnwcqyVO6aOAEmeR
         6cgSnC6VfBur5WTjpwi7Or4A5gFQK+m5V+Vux1QZyS2/BuhpZlMwXgZH64OjQ+e7g0QW
         VrzIC1PqtNtaQ6H6y8laz/cxJn1MAaymSmkrHYMRRarYscDVYrlHwl+ywpYjkadMo9K1
         ixIeMpMw88aRE52I8k/76N0rPQIkxSRYuTDStSsdaQMwCaa86Iq+qKjDCuKjS8Lx4ZCZ
         VcpFbEUd383Kznz5J706h8TdzxDUgSvEP3CsEavrlGnGHQ2e2LLGNz8BOl9G5nIl3Nqp
         30Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m5Rj+XmTAvvhZ/WB33vDUaVq7OAACdCkykzQTT+xlGE=;
        fh=l2l+BKIhep14i9a5yxIzwDvgNRHYkyJlbYDDp8LiW6o=;
        b=FXr5es4oyZBsAlFOG/QWlBiX0DBRshyhdTDiU9GgFuGvApPMNk196Trn3HhsO/0Fw7
         LU/8SyanrhqtgpCF4sadZhbE0PHcgLVfz0tXhvQ8SFA+d2KZZbjO7/O74siGig1wb0TE
         hECps1g8VtvJrBJVBT5NQypfOkWdrLTlXr2E2CbDrFDzg9QV7PR+eLt3Qqg+NbnD7Ui8
         IOJz4TajdXGoX8xQy1tfj+v9O1tfPPngu8zou8oQCN27hdePYaAy6U5ui9jq4eisl04r
         MoQuiYsNBHDzG43rNzEcJBfGaMOiTzp6pOW4ZyhKjAbPEYy5zrXX9NNgx9z19QDgRnZU
         0XAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933786; x=1797538586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5Rj+XmTAvvhZ/WB33vDUaVq7OAACdCkykzQTT+xlGE=;
        b=SQD65Njpqb64SAs5bPnes7LSS498ypuAV3Q+dqSW8dY1qwDNbC3yQooCAUk004zdpU
         boBetCnYhbyCErVf9miIXy6YiDcNnemv8IjdGfFujhmxHAel27osfWRRfQ3S29CH0G3w
         DW4IKLxsIM3R4CiM+hXvzuStZmdp7ZoJ+3ZxPzQJt3WjPxiJ1n46HoUpApRZLxr3F1sQ
         cK8oSlG+zEN4q8LH3fCep+CqOi9A9Veyi7UrWd81xnbwOAN+5dpEr31EsPUGQaOG/6Ho
         yPmo4yNH+M7Ia9zG7QU10N5mDI4AE7CQLh4vtshnw8TruqTLAppZRQDb0J4ZJNSuMpdG
         Kh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933786; x=1797538586;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5Rj+XmTAvvhZ/WB33vDUaVq7OAACdCkykzQTT+xlGE=;
        b=Gg9npJWe1l16UJvryrhwNMMQRE4zrJiokAhSSZ2ch2aQJ1SA461fRErDIHb3k6n1o3
         jAUzD3ag6Uro9XfbUKtHXTvQ2MzpmN4fZ/wPgP66S5CykoAjeMmiVlEr82ldL1V2rmzr
         1pkCcXL0ZMESeuIi+N7KvjGX9VILWA9hhdC7z0Ai582RdvSyz3Fvroe/lYVQ3D+t5jb9
         GgT7C7BYtiGEtZ/CmQ0oq5NA56R0O8an6HLHYt7bUZmQrb3KpEVVoLP6eAW19qf9INr1
         wH7TjmgQHMDC28x1Q4gJt8QwwhxB1eyejS3UIX/hgIXTsuyKNA7IK1/Tl/ZCHDEU7xGD
         w77g==
X-Gm-Message-State: APuU4Z9OIS4r3WmXtAZ21RABCLMBvIbXq9KVykl2o9Ahv3yURVd9A5C6
	sTbYaqa8QRcYJun7UQT2DRotP3syk7kgnGNtKPoO3BFiAlv2R5DAwWi6ofnC8Xar9XAaZ/Qua6J
	xjPaV4TxUaEZUB7ZnmEuzzC7p6jXNKxUKptCS
X-Gm-Gg: AZFdTZcN8f7pIlhnwF7F1QY7II0PsXKJWyANEnI8WER83VjhVNgLB17V78tc8zgbrmx
	yITjwzoIe8+8MH3nw4bzwsg/WUgOPac5JDTD7zPlfrMJs6QZeDhLDFsZ+p7jtz6smAU0mhPsjrs
	fzGMuLUbj1k8WYJuXkUKBbxMwBn392ZfUheq9MSkf/LyI8dd/SgvxZZyniLvpkroJEq6aAs0fGW
	8SbajFEVM4NF/BUVJIkoazZjAcb0wHKMNTjkSYSE3TKqwk4IpdJaYdCHZfabJ99aSdaC2Y9ROLX
	sUyeU3yjAQDC6AMG6b6l1i42+3uySEL+YoybMhXTuQF/6+3K79uxsG/giKNYtzfBxIWZOYnVFkv
	DOiUTbl6QokR2FVsJxVAD3fEyHWpp8kQLPRbPLO1FXKWhBeHD+Az7oegh0mVnwXFhaRyM8sBT6S
	r1Hgt5uagcO0n8dDLqBQvMhHbddKrWQQmTiaOe4a6ECGCBm91KvKsssR3oyFrpekUJmNcbpnBTd
	XFE3Sw=
X-Received: by 2002:a05:690e:16a0:b0:67d:bc4d:4525 with SMTP id
 956f58d0204a3-680500e979bmr240862d50.44.1796933785715; Thu, 10 Dec 2026
 12:16:25 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 15:16:14 -0500
X-Gm-Features: Aa3M54o5INFqYQhM1lNQOOvzy81zB8OBLs8jaHK3O2tGhA8rGCRrwSRN_fdb7lk
Message-ID: <CAEjxPJ704nLqW6QP9tbkZGJ14CEuu6PPy55zJPjvROD+UMmgeg@mail.gmail.com>
Subject: Re: [RFC PATCH 01/35] python/chcat: start chcat -l from the login
 mapping in effect (getseuserbyname) instead of __default__, so %group
 mappings are not ignored
To: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:39=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Reference: ANT-2026-OUN3AQNP

This series is superseded by the subsequent posting of multiple
separate series grouped by logical category or component.
