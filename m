Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998271;
	b=ZPt+EaYfzvwS1j//QON5Ffu/gZ7/9Vqk5pXYC7Bu1xrXJRyNfc6m/AnuWFeu6cD7Ow7G
	 PfwgsQrRWqOG2CRG6IKaifYA/RAt0pKqDwA9hd6cx1I4icVrXks0kI5vQ6QY+b113ea4S
	 Qx54umbyANFa/Gf9v10kijbCNDwK+WIKPkDJhMlj9ZzuFHqZpCHdgqVXh2aqPZFSR3SuV
	 GwwuErR3+/0NZUtGm/eZeSy3kXhOYoZw28LdC7a1hKAiP3Ag4z6Ts+5NoeD0Ef79z1pVp
	 U0Hl1CJsVukz6Qh0RX+sHEKzv8NhRMED7RP2+ln5SPqECjT4ufkWjaEXhnmtQe5BrJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mwjXAwtvDncLOoNrb3LnfrzdafLthHAbdDIrb+khlJo=;
	b=eSZvv/S4shOzV11W0Z6K+dwfAOzczCqbwC7KK23ZNHRrUfuitVY/IynOjvaOzd1Pr0Ho
	 UY6vISDs59GA3Jy4Opd2+tlLwRjIIR7BYG7mJ5GzzM+aAFxazLCV7FxNamU6YVwkL2THE
	 25IqoPe3RgrCpJZsrC74eFYvbnYOXIr7OnFmdCGfVX6GVcQK04RqKu3ecVZ2C0vQ8IBYq
	 f0w31lINTYMBe5GBbx9eMDHvgyYnTk5ghde+0Qdw1xT33tn/vQP/JJ9uMvtTlxB/R22LP
	 68rEWCKMrl40VoNsshcpWD7sd2owNnsJovuj+t9X6gk5RHb2Ngmcp1UQ7zOF8aP6dQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INmBsyjq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B2F606A32D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 14:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B2F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INmBsyjq
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67bee1f693bso494651d50.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 06:11:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998270; cv=none;
        d=google.com; s=arc-20260327;
        b=GJujXPh55lRBOo1I20jAVQRD2ZPENwk8JP2t3S7PQZhv1YUy9BRqbY8NI7h3oM33YP
         JpCF+9HwvMM9h4QNQ1S6m8yPVqcsNK7qxCbK46us/gWYRyNzxwlsWdosLwdd+taez0WD
         EM+Ou1S2eKCXk15kZK3QBibw0dRN/f5a8p6thb5iipmHUop+xJalwNLBYorM9I8CzuBm
         SSfbNlMkAXWGTwYFwZ99HVHZn9c8ggKRJ+spK1/oFEdlm9HtwN/pKcBWbpAptrIHjOU2
         ok/cphBLW+eid2346txKVilZgSzUdm7MchpqJmfGuzv5KgI+CzZbvM8dYJyjylcp7SEL
         xwew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mwjXAwtvDncLOoNrb3LnfrzdafLthHAbdDIrb+khlJo=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=JKk09sspJiDJzRBLe6poRKHOnky4iyAGcjmPsA77B0yzDJNUvLO80UXPKS/LyrFMBY
         l8NOL0xgb0ho7iEa2Kxy7XtGtJmA5+8xcZmfKfYKml++t32xGvUNvJlG2CERpRxa80nF
         mzTOclZfvV15S0MZqdQzklvqsex575SR2lS9DrVjEZ3npOcpcl/6wVVsynohCzbF2L72
         I5GUpC8RkxDSo0h2HBG4yPIBTRGC5XuWLRcxX8dstZXGQddbCHxmMmhwyh8seUYfVgxh
         6NUaylNgxH6Vk1q/3Q4T0zOo/RGQz921uvU3fu5S20aitxcmVCUuQhaSTI/6LMFAfVy+
         txPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998270; x=1797603070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mwjXAwtvDncLOoNrb3LnfrzdafLthHAbdDIrb+khlJo=;
        b=INmBsyjqjeq4sgOIfiOGc/PoBkJHrvOhYLUp/f9b0oYgwkxFDrmQOUVMd3uPdJsMkq
         cjWfkZ8nFueJUVT6N9pOawLWQCcKbcTBG21sCXvfsBzYu0sUZManBBh1u8e9umk5ulVR
         GeOd9ahKV5ETLoI5RImfJgWd3wSRn6DY3sAgGLmxo1yMgYO6QjJ20wwqU5sLcqFsZE4G
         yoz0pprTx+EzV1r5MPtJVfvZo8YH/ZUIn2MZpvpWUQqu/Qf9Pq2oHELRY04dPrrVHzJD
         O5zjrkfUK+eKNvglloI8zzEizn8K8XGwoRRsT4xY1W1LR1Sfg36l/jqnE5fUDhXh+hyB
         2gXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998270; x=1797603070;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwjXAwtvDncLOoNrb3LnfrzdafLthHAbdDIrb+khlJo=;
        b=B6ufxoVbv0cSuGXtiIXxjVSh9OTI17Fa+jn6HVuO4lJ/1nlzEJPW825jhNzO//kUGp
         txjmxxsbjmnOMlFtYvlxSCiYgWeRJxjOYFsU3iOISwJL028LAjFOxXJ+/Ononm7x8+tn
         6ZYHh+9Qz7U7PqDt664mwvbu4Gf16iRyfvXU9vPD5TySqTzWVPXvwyjW6fasdKxWV1kC
         d9C8bJ2YIlPwOAhfAf4ihTzlLd9zeUmfSuF1pA+V8wTAlg9bWNmyJSOEds5IS4x4unOX
         j9sI8I+bOw/cdwVRrOyyyh3HjcYgfSKnFEJ8sVPdsquYHAwnFNJADP1wLvnDeXDYfNdV
         OJ7g==
X-Gm-Message-State: AB4q+uGeekOnbbLSv1/QzFVnt3Z4JSE81tJgWMCwZ0Td0b0g9cuq+cKd
	RfTAnV9HxwlH8iMefVto+vvtR6XsZgsXe7ymcdOyLaZ2Ce9HA3LVyaOKpHChwoFZ2wEPYNff1Qy
	TOrvV44yHziG0VJ4mWcV/F6J1TDQqbxMcEki3
X-Gm-Gg: AZFdTZfkjnuMD36MSEigV+DK6CZkJKROWKLxUpC9y1vCfpZtLrxZMB0uJeaEagHjMYc
	qhVUx/GSiKNnsM0bmXp9i16HfOFEFlWEfQbz5/bwjoqarD88BwKltXp1WEusTuRswpaWmRwyAxY
	/BLqGgwScP0x4ugP1lmBJO9t951w+mbt24UWTuIhZrLTT551dx+4LfhlOvQ5kpUA9ZwpnWVR6HM
	sOVNqJau8tjNZsKUrru4xmSB7z/+/pswhzLBkVCiJmEictysz7FSP/WqEMiI+XSVR+4bP3Dx7rk
	shwdGRqHJvrNXttFlcvfkOZY1yQYNcnd7NB4CSlivvAncKoi+yssiIkoVrXDK8R1gpMTFcqaPFN
	kJ21dyGN8kZYyKhj4wlX+ILGfZmQl4W2a0VpJmy+FdWIKu3UQEJ2OkCkVM5O67TjSPVwrUI3laz
	DsY1gAiFyVS4ddGb6cG5pTLTUK/wZRiA9Em715lyJXLICqCY4UWnZymLCNSnRsINR/AulOs2C3u
	l25BspncIoj1cHLXPHHfd9NQnOBww==
X-Received: by 2002:a53:ac96:0:b0:67d:a7cb:7a1d with SMTP id
 956f58d0204a3-6805014bc2emr1741573d50.64.1796998270474; Fri, 11 Dec 2026
 06:11:10 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 09:10:58 -0500
X-Gm-Features: Aa3M54q1qm2PhdH73vboGmk2-Na2Qs7v5wdcrpxPI_ziNXmHMXkdI7USeH8fK6Q
Message-ID: <CAEjxPJ7vg=BTom_RByTi2K8PZqqczA3JoMQWE=07s1Jyhv3sxw@mail.gmail.com>
Subject: Re: [PATCH 1/9] libsemanage: tell the CIL cache of a read-only module
 from a local module
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:13=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Tell the CIL cache of a read-only store module from a local module by
> lang_ext when removing, listing and looking up CIL
>
> Reference: ANT-2026-87ASFN4F
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
