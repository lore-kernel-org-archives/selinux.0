Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321315;
	b=Co3i+5gQOshtesb7LNFDXJpN/9S6ZX8LJYu+OIKzYoaIcRpBb1y7HPLebGLPZ9QJAl9k
	 Y17cUfyHVJoKPH8IohG5W3NObHNcH7CiU1KXoJcwBXXP9vzWhi0xP7sHzFlfdH8Gcw+XZ
	 2rpnEhUeO0C7Hk7K3duMFtH8AfIdumNpwhDwSHZqOIv34NCG4DoYygwp5pkiWrT9effjd
	 EbEs2Ixv+rG9hp1mEzLdPqzGc3nQSx+V0s2AA8Q+ensSOLO8xRmAsKJE8imV9sPGbFkce
	 0DQGYYHM4RqaVkTy/PI4C/Zc6JLNVma+G9rEirlSgN/JsBYMRBUK3sacctGxbhtqDvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Bf8b7FmMICYRADCI6wsQet4g+rS3nf77T8Yt5mphrvE=;
	b=qSJCkKwY5isndSX22n3fdaHBsh4MDO0copj5w3/VQj36r0oGM+sjfrznFduaBRU6c6L5
	 KaSSc4DXTT8McCrCCun+W0/0ooaHnyDsSAZiLsjAzH23dYu4kZLMehbqgF8I9YiYjiymZ
	 pqgPhRK9Xy1LAUMkTZulKaDrf0sXcRISOlOHwW8mCfyFBMwmqCgk3z1de0doq/5Gn6omC
	 c8CeBKeLcgi3UuL7EIcn7PYB9n6XJK7/UOoWWDsTZFzYHbmDxDVSB5nHWDeyUw3Xq78Je
	 SqT2AsvX2m6qXoRcf8JwlY0zfGO1qXIL0q04nrjjSrqatRqEugr0P519tjr8wzKpmrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3FLNpGM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDEF8606A32C
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 18:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDEF8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3FLNpGM
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67be9601f31so49492d50.3
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 10:08:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321314; cv=none;
        d=google.com; s=arc-20260327;
        b=NRx10zgkIIhk1AAdkmyR9IOuUwMshHzwnvAokPhH7l29LzxCSIU4n1mr1ZpFLR19pm
         wJSKHLv61TUI5NUSjGZBrMAWvomDZGW/vR/WNn4eDDMHSz9WVgp4ccFt2AkiAEA+uT9J
         34a5KJN+pg9BrVKYUjQfQ1ptsFWW2YbrO2dkHcVmkoA893KshT5KK1xgPPImqGQzwP/q
         sSPtyLKLWkoSIOXAZIemQs+7WhdtUFa9R4ZjxtNj+CiN9vd54twApvU53TZa+Cd1qINY
         QW91feOltxd9Jh3LYhDNZABdWwSWpaspD1kmo0fYNRxIB8WTb/6Ctg2PJ1lA5ZHg6JnY
         ipOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bf8b7FmMICYRADCI6wsQet4g+rS3nf77T8Yt5mphrvE=;
        fh=5BxwEK/iVIzhs7kNCBs0/zEkT4yGKFLka6Po5B0u4CY=;
        b=cao7mvqmo2Mp+ZPScFT9JYSEaZmiQfzbZNFbDuY5JsMuLopgUVzPMvB6l6qsYft4we
         IEfIMf23e20NVyyOPaqE6I8jMvFS6WYAeKUO2ypmLDBmF+NDJyhXtaOjMvPaM665U3MC
         IMjqlhbPdPFE43GCmiYH3T5HGF6w3dYLcF7QWf3vx1pd3NqEVIqYYaMcO7fZ34zI+uzn
         Z2xeYnUrVPF7Vm9zO6tq0y/hnSODDpY9+syDOiiMibAmA0Sr9BfspHYM5AccJzuuyfJV
         XBVal0DpsQFldbMyl0DcJIJOh0tKRI0jZssFu2nIJ8Q7etOvUrST+rrVagVOR2cKWsXi
         UmXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321314; x=1796926114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bf8b7FmMICYRADCI6wsQet4g+rS3nf77T8Yt5mphrvE=;
        b=Y3FLNpGMCC0DaY1Zp1iww4lHAQcgiRLjXOzDNDvC60frgFymBSweTwJgglXeQAcNuf
         jseEQ6J0Z4lvWFenJJQLNj5tqCmaJNm35rshIRILuDTj/GsgtfF8eP5TRVULw48HVIR+
         r0INXIoHA5AklFEpU1OwMUIOKzC/i/dlm8JzYJkeB0wb0AoSalAxCczzLqpKArbuEPdD
         uuy4/M+SqdhWdS6k6QqVIb5dNBAuK3lCBq4oTlqkgf7FmVVUnRg3kdCwMcn/iQX338c2
         oj2GvvDRsrY2Zn1t1jUibmHmz1/olJpd5+x2m3hNXktU5bW5lnOTL5ePH0Yp77qU0BZH
         BkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321314; x=1796926114;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bf8b7FmMICYRADCI6wsQet4g+rS3nf77T8Yt5mphrvE=;
        b=d1WF3Qngroyksgw1ISI1Ww4b0yKOKGR+Mjb6xNwyV/mbaW9in9lTBA0FN5rOZphO9y
         256G/NrORWSaid3Lc9UBmp0RpXaoYw6ep5btpdXT6qvEC1IubaVWj2HnYPoWUBLl4icI
         EiSZQtUgCizE9jLxPZNE8toJ0VggITDErwSKycEwIWvpzNRuXh1cIVvQNngSYwgwZjUA
         FBvzbbxOV2SmIEPhVrXp5GQxslU3C2fCJB98L7BTya82bgTJFSTNukYCcIotj48JB/UG
         TADZIES9Q/ydJZsbqfWJv1Or1bEFV8uwF0pJIq8D/AJitaBXlUVJJA3cb5ekU/NKZKQ0
         PtIg==
X-Gm-Message-State: APuU4Z+cSdMF4xwgOo4xrRzN4AESMGtCiWOWWK5UJKpgOKUAWO7Pa1xk
	uvngELDQFRYXeoQHfsr/GQ7ZekBEMJGkz6CRsuup0OQcpVYsC3CEZ7ny5ucpEVgTWfHMhxbBMxb
	Rav1vGOQAQjJyH3aVuUUmG5LYDypJJcY=
X-Gm-Gg: AZFdTZfpCygwde+xtB6d/5snXc5jgYPRsLCo192s5WbHLYw8O56tY9SRrYptZcR/TPU
	1N8dnv+U2oob8yKran8aggQL7BtXOhsLgp6oyPSb9djujV0nMD7wBuQYY5X0mty0JYLxr52nMmT
	9mrt9osnLLyhxQ4xpeojgQ/yN3Ksf4ts2S0NJH6YevAnz8CtRwltC/sdO3LX0AUiuGWpYNc8AAx
	xUGqoipUIe5WNpmUp+UutfdL10rmTC3/qFn/I7sNAszgwiHu+loqV8OPkjUMtpC9Fmf15nJXHk4
	GoaBHqL7+/CzxO0CRcxYMNrsRUd2IKM/04j7s9PfCF8OHHjVb3FrqGkaxxtdhX7n/+V7VIlR1GA
	nShE0Ed+Wv2fvFGkn6I4XGoVzOa7m3TG2VcPXVrASGRIDnMXgb7s4e6wDb2iypHcEYivHxPVeuD
	CGoV0kULzkRUZ2ekVCd5hb2wHHdaX6kyccd6M9VKpAbBqDw4amSBpgFTXMig==
X-Received: by 2002:a05:690e:b8d:b0:67d:bf51:7006 with SMTP id
 956f58d0204a3-67e444cabf2mr10698576d50.7.1796321313696; Thu, 03 Dec 2026
 10:08:33 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261110112931.99557-1-cgoettsche@seltendoof.de> <20261110112931.99557-3-cgoettsche@seltendoof.de>
In-Reply-To: <20261110112931.99557-3-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 13:08:22 -0500
X-Gm-Features: Aa3M54rZ8qyCerq1Vles-Bj_6ANvkE3nytZnvN2qrhyya7gMiO24ku6nGNZ6xmg
Message-ID: <CAEjxPJ4tMtQXKEfiCeAh47Ge6yNMw=VvEdOYyZ+UQ2pJRVso6A@mail.gmail.com>
Subject: Re: [RFC PATCH 4/8] libselinux/man: document missing options, flags
 and ownership rules
To: cgzones@googlemail.com
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 12:49=E2=80=AFPM Christian G=C3=B6ttsche
<cgoettsche@seltendoof.de> wrote:
>
> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>
> - selabel_open(3): list the global SELABEL_OPT_BASEONLY,
>   SELABEL_OPT_PATH and SELABEL_OPT_SUBSET options.
> - set_matchpathcon_flags(3): describe MATCHPATHCON_NOTRANS and
>   MATCHPATHCON_VALIDATE; only MATCHPATHCON_BASEONLY was covered.
> - security_load_policy(3): describe the return value of
>   selinux_init_load_policy() and how init is expected to act on it
>   together with *enforce.
> - security_compute_av(3): state that the contexts returned by
>   security_compute_create() and friends must be freed by the caller,
>   matching the contract in the header.
>
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>
> ---

> diff --git a/libselinux/man/man3/selabel_open.3 b/libselinux/man/man3/sel=
abel_open.3
> index 3a496d59..c0978426 100644
> --- a/libselinux/man/man3/selabel_open.3
> +++ b/libselinux/man/man3/selabel_open.3
> @@ -68,6 +68,23 @@ is used; a custom validation function can be provided =
via
>  .BR selinux_set_callback (3).
>  Note that an invalid context may not be treated as an error unless it is=
 actually encountered during a lookup operation.
>  .TP
> +.B SELABEL_OPT_BASEONLY
> +A non-null value for this option indicates that any local customizations=
 to the
> +backend data should be ignored.

For the file backend, you could say "Do not load the optional
.homedirs and .local specification files. This option does not disable
path substitutions from .subs or .subs_dist."
Likewise for MATCHPATHCON_BASEONLY description later in this patch.
