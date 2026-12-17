Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534730;
	b=i8h+oZGmUBSn7Zy0WjlH7rJxvacZlcvsf97YUF11VyCR5dnzHrwPV83eU8BDFsS0A9BT
	 WbNmMuawXQ9TzxuP/CJk9lzGVVWNq6D0tkWQ+0a/2TlCNtqdYTHC0SJQV+taqBpyG5nBE
	 VZqkrgC2pTC70t+6LDYpe3IG8oFIqQsoUR5iJAbrbGnNlIG33uK48BaNQtEqVB4RqHkiX
	 ZO8SnA+QqyEmT5AEj1x7QP7CN1PppRfqTQI61rfZ/RJZQ91SBhRY6e7u7jiOa9j9SiNxE
	 VPM2NIdqoKA5J3l2ZqmctcdaHVRsnUuadCDhnQwSfhtPnieB+OPQbaUcX7WJh6BeFrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LP6X6srTT+g2doh8TvSSqdCDy8j4ZQrQD6SCiqESltM=;
	b=PPDOyoqWUsTeOKCH9EhHp54zDSr7MlP9QNLCC/4ON+tonpMt5Cvst7BKtQGiyXSzkYvX
	 4dvaR6vpizJ9qhHtG22bcgf2NsWhMPhuBASFabUIBne3TO+LeNEwpazgzlB4Mdq7S6nQ2
	 aeXVL6iL2hiNL7otvrGORmyy42Q1FV8dnTD15o0utplOND5JNTRNtc3r+M5DhpLOoADoe
	 0Z7FLD13BRxIF+r514AjP8ETEdZIGtgHJZz+BirKUObkRU+xGIQPQjuvEKphIFdA79p5D
	 fktkBxrbimANwIm9Dt3UE0rhvOiIeVpnQSLA+pHHXwwCpLmGFbhjpWJ7jFFcFMCTeRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZntdq8Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C73606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 19:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZntdq8Z
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b503e2a87bso12839007b3.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 11:12:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534729; cv=none;
        d=google.com; s=arc-20260327;
        b=HQFju4x+4zMIGTNZnszfFm/Tr5t3jJFloYz1sVzPyjO8Lqa3HcxeMR9iEwB9G9I5lz
         4FkfZmCAiQtS6ltsS1P+KcbKqcBWqFRe27CWl6yfjfir6vPWqtN1uFZR9CWUu0maQUpG
         2sps+aow67UuBeoRx5BL9+mn0tu3OlLGOcpXpXUyEDTSX+fyEc3tSlUDBRVdZu6+JccF
         heta39yrwSqdiObXopi2HPFQ7hjI8G4q37ze3GBXWnkBoGwYgKClADg39UW/q3L/GzWy
         ePxwA5SFKwHvhfIdbzSppdgM8Dfr0x6LGzWpQsOo6FPNVXcLWQxt7pqzsx8ZQI4Sq4SS
         bQOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LP6X6srTT+g2doh8TvSSqdCDy8j4ZQrQD6SCiqESltM=;
        fh=oY3YJwlQJe6qc1tfsT1YP2sL1SDhL9BUcCb87gGht54=;
        b=AL1AgsDuf101T0vvs90N0egUaSMm/IF7U9YnlAaPdG3jHLoU0ZFMdtY/hJLl/8Pv+E
         4NOoVNf07DBDBbGh27cWXG0kduLbloA+7DhGNx20OmFc316RuJhMAac3sw7feC+u9xaf
         75Eu/2emMXWJ25Iozvq1lANQkz1nfZhb2iOfFSumFhu7hwDRY2yaGKVYfv7moyLII04o
         MHuQSKrF3y8j63R0J8UWb+2vv4jn9dAbL5pR18cqXZ4Oe0A6spRSjfW+HYOSDZuyb0tL
         UibPR6QuC65frnf/+iJ/e2oaP/XMcfUAV8DJaVCv/5bkKlHS973FipcmpEgvTG9EbTEQ
         UXbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534729; x=1798139529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LP6X6srTT+g2doh8TvSSqdCDy8j4ZQrQD6SCiqESltM=;
        b=MZntdq8Z9gjGresE1dnyfXcQ937ZVgm4uJr2EKEvinuiu5GY62BsxAHkHKEbKUjgd4
         i5sTkuz1mx/2x9yGwlJ4tH1rNfjxqPoRowHR2MpQu4TT0GTEY2Uc+qbikqLYkoRHiEF4
         86REKAnQ2juke7FaBtyWzNqsmSc5ejjRndNfST05GbMoKNE3Y26lFDvN98ushMzHBgKk
         zQYkkVXzodmSIGhl9LMFRGGHG2XpuQz+BE3Id3m/hm5XIAA1zTHFGkhLQlY3ChGa+bL/
         Bfg2c2OUQ/8JR+GUhlNGr8by6bRu1fRkWylnrJ21gcHOl7tygom5VNxo1w09b2dwg3QN
         Lq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534729; x=1798139529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LP6X6srTT+g2doh8TvSSqdCDy8j4ZQrQD6SCiqESltM=;
        b=fn7AEFAhciUpvOQQY5710m+5hdt3FSrC1qA11tcPAaLVBU6TSq5//NkNb5hz27ksxK
         hfCPXJHcT7A4YwnoVK3MLmhEpcMb3DvxvVp812nEwA71T5zuUxrEDRWd/P1Wjh5RhtGB
         4bp6uMI567tSBHvUXdfPcnkaGJ2c3m6SGw/LS1MD+CY/wAZQ0e9J0rA1MfkoLAPdCM0P
         CwvzZOgtNog+SGqm1YhsZWGP5DPDqGwj5CBiLJ35z2VMYifk5bJIEDtdyWgycNom22tU
         GktnG50ptbK0iyTYdpqm0oPe+OimkJnxWjuU2zzEGEQUmf7yhn7N/ISo+gdCjKBonteb
         XKlw==
X-Gm-Message-State: AB4q+uFs7srtStz9PcK3QSbR/Lx7C0r5TlHOWxz/Eff6rIsjdAtB0OwH
	qlwf8W+XhqyK6LlOeBqToIFOw3v+yA5XqZEdR12sAHTxDaYGe1AnPa2QYJjRYlIWqHuSBOs9Soc
	e3QH8a763amHVGOtkbU5bTtQ1D+kjAzYsb6XI
X-Gm-Gg: AZFdTZfkc7J75hDuyhzAv64PQGH0NIWE7kJcj1dLyDmZgcL/wDJ9yNDHmwCP43Tlbxd
	3QIWEuiKKuyRuni6BYumb0JpXyY9N8RYFN+4LZDGijRcb5twvBst84N/bmhW8Lg+kTxEi+HCgRR
	sLqYOPI9l+zHA8P+AKzaCAOW3/vGbBWHXQ+ucTnRnfJgxNZBH97UoDHPMN1+aPrUb+VLjhKoZr0
	PWaSI67fFpfj4HRY0QKc91AjpYmRNJ9dc8wwTG+pIGuw8gRcxOvzL930fNr4FNobLDLHpkIHqWR
	wpwh2EKWNeJuZ3rSW6DT+4nNKIeBFPkK3QT97+RqodRY1BqOCf4oavecCJF1264ThbocquW866I
	1bR0Hu09wf4SMNjcqa2OnMmXikX7Zk2IYsc/3qKY7B6OXL0rZvuTVWGyPCQ5sEDr2AH/F12MmF1
	08sTRn3T6rqL8SSe3kPig/BuIvq8KqKpSVKhs8XwNSlr4owrf6wZOOdoH0FNC2dn3uwPmpSZeVZ
	CdLuFck
X-Received: by 2002:a05:690c:287:b0:8b4:c1ef:79d2 with SMTP id
 00721157ae682-8b7d8a04b5fmr12141897b3.40.1797534729519; Thu, 17 Dec 2026
 11:12:09 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216211447.1219571-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261216211447.1219571-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 14:11:58 -0500
X-Gm-Features: Aa3M54qq15S_CU1QUgf_X2hIua50zAD9dlsXIY-rwTUvnHvzR-qAZrucfQtRYFE
Message-ID: <CAEjxPJ7a0yQGoHFkOAjQ2QcMx=Rt1PFYvtGrTEfwj77h5rdxug@mail.gmail.com>
Subject: Re: [PATCH] newrole,libselinux: document the purpose of securetty_types
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:15=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> newrole -l checks the terminal type against securetty_types because it is
> about to relabel the terminal to a different level. The kernel does not
> control information flow between a pty and its master, so relabeling only
> the pty would allow an uncontrolled flow between the two levels.
>
> The check is not meant to restrict from where a user may change levels,
> so skipping it when stdin is not a tty is correct: nothing is relabeled
> in that case. Say so in a comment and in the man pages, since the check
> has been mistaken for such a restriction. Also advise against listing pty
> types if the system uses MLS and this flow is not acceptable.
>
> No functional change.
>
> Reference: ANT-2026-CS7FDNYM
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
