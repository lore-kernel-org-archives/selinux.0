Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451540;
	b=NGH0FUfaBVjqztiRQkVQlks0l+sIbcSxgtBd14DmSSIZE6Y0YaymJMz18qRiv99cqUT1
	 0D5qigyMS/zZX/megVK82sS/yAhv1dpdZpviXMs093mms7F8ZbJSvvgdBkT1ZdCwyGERe
	 g2NaD/ibhBdi629+0DO8K53dgCS3bZJ6vI1PYGdiTvId748VHf6aNBUceZW+QH7LrwJOA
	 W68L7L8lm2jX+qH/vggQMBHbHXlG7h7KociYXQPRvyA6v7WlzC9PNeoOSljXsMEUTtm7t
	 afPnzVgtO5CMDqNCNonNJ6vXMST6KpJlsJo6G4EqpvQsjyN4Q0cAsIEeD5SSvEUEMEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4V67H9rjkfwuxS3dmAE93dJRonAL3O5kj5vyRCa6NOs=;
	b=aPK90808TuBr5hXpZcU+xp2KVoeojm9ZJW7BOwLkiCSlGzGj5Y/y7loUPOjaAS7qEhkB
	 dbx1O7cluPC9EoBteMvMjh6fxR717vN3D3v5NdA+OCV/wloXNzU+YWaPFjYC6XGwkm3h2
	 7uYKMaKM8yH6So5Zky08Mne3M0tPM4cm7e2XZsrCAs2cWw4FiT0daHq+YJ/MTSjDlD+KA
	 c0jKlUqrXnJ4NugspcAHFB1yUbCEcnhsQFDAGcVrqSfALYO0dPdz1MMtzd6BEDIM2Xujk
	 nutXAQ9lpDyLmWWcumhB6xByRS9jFhKBqegYtbjZoyiyHtQUbX99gIKHuGrmrH3wpqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmNLVOtc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03561606AC48
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03561606AC48
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zmNLVOtc
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5365d26ccbdso657311cf.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451537; cv=none;
        d=google.com; s=arc-20260327;
        b=iwJZxdlm5pEcx5acuszgzmd5BWD3XBmdCl8FXqNWPKBPjBlUzvgjkCA0jVUX87kQPT
         B5F19ejVIlE2vjZ6vnDYaS7g0sQN19UGXGIlSic39ZgdudtDQvwi6LP7XN4dYDK/O1/K
         HDK6TwHpo/hapHJQgTWxz5avnzi/SkhUY2ExSW4lVA77MVWgzHjs4+rJHvS7Y8egUuNK
         baYsdol94tvpQ/6PMcFA6MAq0b4yMNgJu3m78oLTXqdWZhinW7JwkrM9vS39OXnooIUX
         iLohehLQYJThRbNUQV9KGZLMok+KTcSRuxnb1jGRMwLdaRkNPSiIUUN/EWNEf4aHICMr
         5qvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4V67H9rjkfwuxS3dmAE93dJRonAL3O5kj5vyRCa6NOs=;
        fh=ynz/8+FwD6qg4pGsVrM1o3ZMcJz6Z9Ld9eMncvonVNU=;
        b=BgHo7ylpnk9bntppp50zvIqIrIXuxJS+WkWhoa9/qDVEDFX4b47SrrbMy/dJoLIQPI
         MDSJMrFz+9HfDvJj38vCJFCZR9RXJ5G6vHXQPFK3ROwkV7ZjNoyeKbD5Y8vzmwydawWe
         4UUtEDeVGwOMd3gYuy7pNRQ1TdIu7awmzlWqGwV5TOhl/VXsYIGZgSwJ3wSQlXz4Nh5P
         usS6vYXk4abRUvzjw1rbsbit1lhN/5/+E3rs5QdBO4jDKPTKJ6NNgG9rVWRHILitMp9y
         mV73uBw9QL34dr517lYzjmesgdrQlGK0sYUdmRjPbytPjAjUtTRP6p/M0AzzHBN6pI15
         AYoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451537; x=1798056337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4V67H9rjkfwuxS3dmAE93dJRonAL3O5kj5vyRCa6NOs=;
        b=zmNLVOtctPff4hPDpLCyYyOCdFvKdQIMOJFDB4BrWoNGK+p7Shjo3iLUaaYOk/Hu70
         1WSEIT016mSr2liPZjsuEBAyuCJR3I4vlngF51p7aFx1aJVSPMM6vJNFROtoE9+sl9qm
         0+NGKnVohCIHsS03Vo6bszUwe4ohug8Do3iYFqwxwx10+ASF/TQTHmcRtM/SMSPjbKvH
         phxnQuaTdjFrqyvXcxtJpUxIw22Y0CNtm0E+e8fOR0u3DR/JDpSyksS1YRqEfdWu6ZIB
         7X8NDIl649X2z7ZVxSzNT7tdB9jVPQ78cX1pN4Y+8xNliOfl351kWvTaqEtaORE4nKgD
         MdDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451537; x=1798056337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4V67H9rjkfwuxS3dmAE93dJRonAL3O5kj5vyRCa6NOs=;
        b=NdL90D2EwucatnwvjgwMIBRt8s/YdUAoGoyNC5zdsBsYSvQybF2p0r7krZGx5B5pPz
         t4j4MrCD0KsIPPu4UGLwkauqYscm3aN6gf26liQRvklLJIc/R0jtx9zODONLKb89wud7
         j5mkA6gETv/WjpXPg4Xlfr3SV40xDd0bHasyYohSgYCoAMCwIbSrViZ1zHx1a4Qc3NgS
         tsAJXReyjKVeW3e68UdNWAUmXVc2toOmcw/NKiR6p0Z+blwvuAOhWp3GnYKYZVUZZQrK
         7ssADKDG/biPxW900ouddpfuCKGQ7p8nuLIq2I6DUmcV9ST/8WIUSs8G1c2xJE1Fi8Uy
         fAJw==
X-Gm-Message-State: AB4q+uFbso9TTqZDydwqfYOOykxEBFToRiVqug9+f5KkHFdS6wpspwo3
	IAZfLdAPZBN/oVOQ+Rnwu1ExvtbnfADw5bk2uY2+r/HSbg+JKwPjIU/obTheSCPPHKO1foDqzlG
	ftodaSDktiE7gJQi9ClTYzS2lpk2Zo2U=
X-Gm-Gg: AZFdTZexbXEBAgtu+pydLCi0EgaBlJBnRA0i6zGEiZT5yHdFzUripud87ujCT4JsqMi
	EFoD3iKuVPB4C08t65hMnPGVezDJUuwN0vyyCk3wO9NUk8IcyFbCCn+CoRNYM1OM0Vkc2YEqLPu
	B6xug7iS2c/s4qjMy/JxmIVmOwCBQb4DjPwHT0uzo31/OG+JDqxXWthAnB3Dt2Z4B1cDvGUfg1q
	lkCKJSiaL/dRpQ18NwVkzB6uZghmPUtha1nSRdEo/qrJ6pz3GUxlaomUgAneqCjGEPdwrKBGC/v
	xgATtDCDMEA2Olv0Dg8dCSaZEBn5hY+L/dVipTiAIQm1XDfNLSEo85ozB4QHmcPOLkBvSx+b9of
	tWTdDXxLuBcqCJD8URPHpsURJa7i+KMBbM3sAxovdPZKOER/4/TJ2jISw1EJ7E1j397zED+7Pd1
	5H+uABZCSkEJEP2nZRZOXy/BfiVufsAuX2MdIe7zel4iV/6WZNHfDycId5BRCWEiz5UhEQwkzsx
	7uUoJ7L
X-Received: by 2002:a05:622a:7a0d:b0:536:702c:f8e0 with SMTP id
 d75a77b69052e-5603ddeb6cbmr63447401cf.49.1797451536658; Wed, 16 Dec 2026
 12:05:36 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216124046.2312567-1-cgoettsche@seltendoof.de>
In-Reply-To: <20261216124046.2312567-1-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:05:25 -0500
X-Gm-Features: Aa3M54rXrsdTPN-1mcbx7Cc64ocCow7bhFXCLgV1pDGRbBFtcBdfeR-WjkbVhZk
Message-ID: <CAEjxPJ66tdY6KVSwLOPOkDoEBLVf4kdjrG56RZhn9Qix9nJWeA@mail.gmail.com>
Subject: Re: [PATCH v2] selinux: remove unused AVC update events
To: cgzones@googlemail.com
Cc: selinux@vger.kernel.org, Paul Moore <paul@paul-moore.com>, 
	Ondrej Mosnacek <omosnacek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:41=E2=80=AFAM Christian G=C3=B6ttsche
<cgoettsche@seltendoof.de> wrote:
>
> From: Christian G=C3=B6ttsche <cgzones@googlemail.com>
>
> avc_update_node() is only ever called with AVC_CALLBACK_GRANT or
> AVC_CALLBACK_ADD_XPERMS.  Drop the unreachable revoke and audit toggle
> cases and their now unused event macros.
>
> Keep the remaining AVC_CALLBACK_* values together in an enum in avc.h.
> Retain their original values to preserve the existing event masks.
>
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>

Farewell to Flask.

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
