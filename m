Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908715;
	b=qTEvjE9/t4NMYPo96sbEHvpX1xz6b5uClKuSeX+4yVndjQdz1P7MIj1Gm5RU8S8D22+Q
	 zxJ5WkKG6aAzwRcni4n2g9B5yQdzKwNzRacyxmWzoRYDCZjiNb8xvFDmSHV+33cMpB+a8
	 1NYSwymdCwbW94tufk2T/u+oqmdSCKL0GTSO22tSu5datVs0ZmAKs+ClEvJFnS3O+3aau
	 pV1IaLq91vRHByCjjDNXRHEMv8CVB7yoRdA+H1MB6bbdHMUr/ulIqxiIfKE1d7aKdooe6
	 voJEz5TTkEynZMHBQqIF8m/4PI0qV4GKmtZNswbsKslHKd7r5cIJtGUyjnKJ4FUZwag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=iULM+Nksa/uuXRfQzuE6+X93a6FlvNof15uV+iXJ4Y0=;
	b=hAOTd2CWhlakKxU0vQFKJnt7NjqOroTVhhwiBWNkHWFALQrvBlVuDsKA+/lReXzr7BYn
	 lAnnKX1K4JWprDx7bSrEro0ELn1PInRzarDWW4VlnZJ67HQiYHgfNwOPy6bwiJZkBRByv
	 enkbPQ8TbeKA1fyYalqOrc1BI4FsUuise6GAfT7pvAOtktL7s6z1AN3MJfPet2C1ZF+dw
	 4Hr8hKlbI2ykGA3gyCedj1F18gxrK25iBIupG2y9yO4RrV6o3XaOBHOFBriNXtI5st9+M
	 VlLoTXGe+AabWipEBAQaAfjQVjaocsn7RvQvjgMFaw2VY+OFZ4xxZ8FZ4AdTp8K1mPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRooFsYt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5776A606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 13:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5776A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRooFsYt
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db5e13b0cso638314d50.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 05:18:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796908714; cv=none;
        d=google.com; s=arc-20260327;
        b=bxBiMZWEj+xntYGzG8XHkNhvJL1ZLFeatnJjbGFMOkdSuA3E1aTTu99o6BUTIseYtp
         X0RDN+nZ2uBji/8sR113gTv0a7wq1k5njoegcoyZjB5MwVxEXmF7jfRMCH/41iHGnI0M
         kte9b3YZoeMAPUfqyXq0xpVpr3n5NfB/XohG/4aNcBv43zzSYecmCF+gnsrl3OSzSnM5
         PdKGRGsxJGZ73uoz4L1HBUDPmUo7utx7242qltBotICl9zuyFQAfPpZZ8ky5m/Uo+kt0
         BVIQ7eai1LYanmIMrNpJtAZGm+9B6BKoAtnXnk7ReGuBK4BlMxfZw+ARS+Vye4xYbezF
         TQbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iULM+Nksa/uuXRfQzuE6+X93a6FlvNof15uV+iXJ4Y0=;
        fh=PcHE+Ah0U2om4oVu7z1HeMQ21SYDaWEMQmFQFTRODkA=;
        b=o8yjRFYj2ipgoP0BKvrSQuWCbaBJUy5NJ0m9UzY2nhRhXUI3msvJliAkpCQvMkW+Wr
         L6dAaHG3BPnDdGM5oiSN2BOMxJ4Kv77y93kmdik4GtjGItBnldPAPJo0gPgwyhD/N99h
         hfaDqwFjAFHJrY+i7Qu7V/vyx/2LEaK14CyeKaggMmGRIJwdIpQ9VeiaMbBSwIOo+NH4
         3XZ8WB8aqaV6J2SNwuhE17IXsUfHP1Ofw6bNk6IOSTB549svOD9hF0dm2jR2gWW3q1tw
         usLxEemBBT1gq5+gFY9aCjhsV2J6p1CeUK0q8iFRxNIZQGe2iUKP0NnW9whSLIc3ksXu
         Pq8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908714; x=1797513514; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iULM+Nksa/uuXRfQzuE6+X93a6FlvNof15uV+iXJ4Y0=;
        b=pRooFsYtgj65t75+6Zs+SV5BqOX0ZIGX/JQmx07luODBuhyZgt4CLc/I8hbl/peIe9
         ql0sKm5lz8CmdSZDFmAoiC9Way21t1nwID1AOoQPPYsaasX8TcFPmlJalykwnfKHiX3R
         4mUBa9RczyFJYLlfjXgy7xmF3mwYiRfYqzJm7Giehl2IbUKRwg/8PFl3i5XvCu5myZqe
         K6BVNt6d24bfrO7ZdkHx7n8qjHuULicRxQWiPmniSvLp4e53fOtXTpWh39U8UgDZWsII
         S1Qw7dJ8ljqoyuy9RwyNV9AK9LsTtTRPSlBj/cx11F7U/XWBsamlBrQGDCR8f/F9HR4F
         NQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908714; x=1797513514;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iULM+Nksa/uuXRfQzuE6+X93a6FlvNof15uV+iXJ4Y0=;
        b=ATqmzvOTgNJihAwdAGvkufW4mD3iyVA7GSu6pRYibGuSIQFP8bodFlc6hHdKe4d10w
         jnjZiCg0wy6SAFxdYUgNOOgyR8vKktg3RRaZIGllpatOpsn6Lf/vyAZ+zbqa8wP7ciJH
         48DVXk+1XDQjg915VH+w5E9d7RWg2I7j7IsopltqFAarIcUbP15V68SMBYm8CsaaltG4
         fMqOJiMRIBeVXts99yANzjpsKXwrLISpSMlIMJHnmbul8y9DQGDKX+023M66jZNVMvh9
         fOtDhiIGrwG1bfV8XKuD7SuxG4qeCE45cJAefCGa9lCyMDbncjpZVAK2mELVLw9xRW5z
         2LDQ==
X-Gm-Message-State: APuU4Z//f64l3ZNdrKoyd2adbpoNg+U0y1NUl+kg115CPa1M5PYJ/nZP
	6M1FcXnBl6/JWviAzREzeErZ8kF4b0caRXkRD2kSF4/dhXwqfk2TfGd34jC2pwwgemKlvamWWum
	DWTILFmsvnAlmSZC9AaYwos4IZvgLfGeSIKv9
X-Gm-Gg: AZFdTZfuJeSDoZ9EH0Z/XmYxWVY0NKPvItCJKtXbLkoUXMm7rrmLfzVgJs5NePeJt73
	wpiO7fhNyt16qjDADU7Lp+OhEcTkJgrtUu0+L8XlX1DXWN4mDt3hANe19oUTBGt00p7v1W3GJz2
	daWbPowqjbZBOqValwyZTDSOKJI5I7bzzKnMXpmy4qIZAOZjrcKU1R5KdCwfRXpMHlj0eJDKHtX
	p0Si8jibzNkRRi99foyh9QT2jVROUxohvtfTNtk9+1PVEG4pNmUBixxNB4YlYDCrXii/wduw3JM
	jC1xfY7B5G2pzX+sCZpxgIcGP5Qrwzf7bZVQPqlDVjxhevPn4VbzP+/A1ojcfsc3F62+S8i+NkM
	eqscrrnWMaTZKU37R5ur/0SKFShse2VL7q3zfXlzVmC389QtRfU5CCpV+3WmE6/9xBbd5MYKKbe
	0a6v9QGVXsXOVESaySJg3mTYCYtgQxXLgp1NHGiTJO5DO/a8awoXkr2drtWw==
X-Received: by 2002:a05:690e:4147:b0:679:a4a5:10c1 with SMTP id
 956f58d0204a3-6802da7799bmr2162178d50.22.1796908714374; Thu, 10 Dec 2026
 05:18:34 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210130132.23189-1-stephen.smalley.work@gmail.com>
In-Reply-To: <20261210130132.23189-1-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 08:18:23 -0500
X-Gm-Features: Aa3M54qn92UeYWLvR1Sqxjyuf2xCcts_zPmTSgwt0aAemVVhCl-0OqVToGlo3wk
Message-ID: <CAEjxPJ4Uhe-awJ14QSqFJS+ezkhF8mtt=qaB=On4FbdVWgMcNg@mail.gmail.com>
Subject: Re: [PATCH 1/2] Revert "libselinux: bound the supplemental AVC text
 in the log format"
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, Cathy Hu <cathy.hu@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:01=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> This reverts commit c361ac586be84bd2cb0b359259511a19b1fdbed6. On
> further review, this could break external users of libselinux that
> hardcode assumptions about the overall buffer size based on the
> longstanding libselinux internal limit. Apologies - I should have
> caught this before merging it originally
>
> Reference: ANT-2026-DE4NVEP7
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series is merged.
