Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797287328;
	b=Yl9bQNpQVGp+hilI/J+xNTcE9nifvLl1y8mKGGpIORod82jMriTyebn46SfgHW6lJiLR
	 UJ9ryXXQgw3vo/bV75kETMAJzswIF23U0oxgD4HnnZBmAf6ae+UUhSZX1lXFFM4XLSfOn
	 kVjnTs9Q2Rmv9lhQdpSQJVDnDm+0iiUm00Xj4kB5pMt3qJpLxkGQu89peVS5/HeS+Q1N3
	 k0nkisSnvYizfjqbExOxylgZD/WNQZ9+fqFqZdhZy6U+v1nlJQCVsPI1V3O4LIJWGfuqq
	 D2tP2+ukOnel0ILD09NJG/01unllULTsqXTonCKkPquM8QNvCIr02/1azP4TytUoLlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vWObVEkwENl59Te2QoPgLCdt1I2+UI/BhFdFSZlaU1Y=;
	b=qfQSW/r5ovHyFGgdA0PescjcV4QFxFKvI7yR21jbT2LENmJGiQ+nSj46FPIROmtTZU7V
	 7NS/+3FVujT6cGVskZwTUwvk4Rut7q7Hzrj3yUN6cKYva2SvAt6WV6xwMz8PppVgmLAcC
	 es1jbvbWJMl5aNWqozqny4kpDhvWUxA8e9rsMQyKg2GDcxBss9EmvYJ6Q05WDTfWpMRlT
	 vPW7D4Xd+cSO6CV+4V4sgseyglsKgHW3DlA01QXJ7OHk1hBz/M1zYO6Kx+EQALm8rgBlN
	 yABivSf9dIGzQ2PjKNS0gM/waw/SwIuN7emnj+eYY317kwTnRfHQfTFSDUKvOKURyHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mChDYDfs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0498D606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 22:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0498D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mChDYDfs
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-54492d8a988so129961cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 14:28:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797287327; cv=none;
        d=google.com; s=arc-20260327;
        b=S6r//5GNo4gW1DhpebJFWUx0G20b0GbCmRLcTac71ciwVGOoWdUsJIrZNal/+1WM4G
         q0oVvLAg+sxMFDpxQT+wX4UPzhth12S+yvAeiZP2JFVPkrmpubDrU75HvufsB4MkGkp1
         8/swMRwoBhpbM/CL39VQEHwZ4dVRPpj2ePzyfFhQbUr7LnMnxIyKcA7O1pnqInkPcWRx
         drxv7zu0G6evnZLit6hnIs6Zs1SJ39llMTsia7I8zk4cnxyVnF64IDB9dSu9J4SyDFC4
         ZyYQkseXpbdC5nKV4+xTsic5y4R97WCBfmDOB+HloQUFE6Hx3cpbA8PwcDFZ+NH96fJB
         7WqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vWObVEkwENl59Te2QoPgLCdt1I2+UI/BhFdFSZlaU1Y=;
        fh=x2tyrs3aZAjux19iovG7IfTCh4V+/DsZhV+IyDCzIH4=;
        b=dV34RUlvLnkvxbVB+JvEPZd/e6NwdS+SYz4gxyjS/cRfF7Y9nE6nClU9kts40PjuOQ
         Id58YO12qshdrmYjsbAWrVqocxYefVUz5+oIVuw8Pbxh65K9MugMeSFjR8TzOl/xdO2o
         cl3vxlukiyKZ2cSwFXsF3VTRt1GQ2Xl39Iy71EReI5MgjoYEgyyJrchkvLPLr3URGODc
         KvvbQQfVJaHw/5G506YtX8q80i17P7qH0x2il/ccSfcBSyvpdAIEvdA4XsNwcgogmXno
         svvPZ5Fu4yv2gV2by1eBHevBHYx33gwfGzZBPzqW3cjvASi8aJHtTN8w1Iojz2z/0BqP
         b2bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287327; x=1797892127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vWObVEkwENl59Te2QoPgLCdt1I2+UI/BhFdFSZlaU1Y=;
        b=mChDYDfsbovvGjSSv0MftWbCZI2gRzDvWt6UeOzMFkuI8+Ip+mkgQeKFXb6hWXhSzt
         SM5Gmnv4eGR5BzaP/9cDZUDUnkbGQpHMqMDO/VNAjRBRaq3Y81hsNlJLJq9JbadqY2zL
         gq5IkANTRulOFnTe3slVGpFR+8esSPQgrjWfR+W1nSG+X31R5fFJ+WwRm4ebGc/7xHKT
         AboSyAaXUPcf7sF0g5nc7Y58JtoefZnnlcgfu8WqMUps2GnKA0rIm+4esy1qYlBOdZeH
         AN6DOajd/BAG+oQJQS5JkD2cPBuQLDC3clPGqXCOig4VAzyF7kYBjymL1ft40SVf8PC9
         Be0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287327; x=1797892127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vWObVEkwENl59Te2QoPgLCdt1I2+UI/BhFdFSZlaU1Y=;
        b=jNZgcCktst7aYKkEdlibV3E+hUTh0MXgWD7TH4YqwcmCUWAwKv3J59tmud+K6HM5iu
         STjdMbwI4bYQ7c3Ibe0y7gIuBnlMHmFCxovb/a57h1NdxSiFVDPLzLYx+OXT8NaOkADA
         6Xuhavkw3icvOROPz99ekgulSO908gZCeIf+vNBBUTCERSyiKBWce8dgBUz9mjZFWFa1
         6WaMKJrK5jKus8tJHx7pF/GJipjlSeWiR1th0/PJVdEu5CvhWJRKfki7fQ9DsWOcf2bt
         dcHbxRUvIAA6g76y7Ji861OFflI1i1YxjZaM00s3hNcLNAToyEsuo0oFuJalxwjaq2tY
         2U7w==
X-Gm-Message-State: APuU4Z/40nCEeNzywGTl2LDGr/khXk4WPYc+PmOmmU1Bj7ufRulLZlHt
	VkUTJlJYiLphQMWXteP2/elqY7e/ErqFieMwm1MCg2+UrC+TxPTadI/NTf6Ppx9e35D9IxoEG90
	v0JApL+BH3ucGWz8P9IA3dmaFz+Fe9ApVh/o+Bx0h
X-Gm-Gg: AZFdTZdaQxB3rXFWva4IC0ZCU7Ar+HpSsFw7DOjeNdCMPb7jbHLSRkN4y8UQH2Vy6Gm
	kC5/S4lHivvxxwObUDbJ5XkLaflx56NFYns5s2Ga/9myAT4HfJwNuneBnmsnD40Y+sL8lowGVhS
	g5Mp8GQLoSmLEaD2NeI1s14GAmSJd3j3cEzWlX/DtI+JjAqlijCD7cwM1817fO/zXQ+Jqe5liM+
	h5t1fvXi3JVrFN0Pppfq33ZoZnT5IQFyjmJ8WLqECCdK1UiTtlspb43QgfRkfbdI461OvPW5sGC
	fO7Kb8OtjTeUsNv0m4cRGb/pVvOBIBmqrqzgMDm4ojm8/n3F04CisUxTjJbkED+cX+xnY9jmz4l
	Z3bnXQ7GtBgDWnOLaiLgmzb/vPAOrXTMdHFiO46t3m36sczxcsUpLw5IHA8/Ik3poAI20/HMC/2
	d8gTVYlEn8bx9lTg==
X-Received: by 2002:a05:622a:5a0d:b0:52f:8389:29e0 with SMTP id
 d75a77b69052e-5602eeeb6fbmr4037731cf.0.1797287326358; Mon, 14 Dec 2026
 14:28:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214025941.767479-1-tweek@google.com> <CAEjxPJ5tNZyQggtF5jRdOZGVNOKw1K1rke8wj1_nog9W7HNCiQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ5tNZyQggtF5jRdOZGVNOKw1K1rke8wj1_nog9W7HNCiQ@mail.gmail.com>
From: =?UTF-8?Q?Thi=C3=A9baud_Weksteen?= <tweek@google.com>
Date: Tue, 15 Dec 2026 09:28:29 +1100
X-Gm-Features: Aa3M54qakBuhex0e3SXl866sF-x7AkMQGt9IYBcoi5ChKW_cWrBYHb29VZ0Xqlk
Message-ID: <CA+zpnLf3H8vYfL_WzdNh9mJ5Wju0GL4cGDC+-MOuLGkBWd+ykg@mail.gmail.com>
Subject: Re: [PATCH userspace v3 0/2] Fix and warn on negative-only type sets
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, James Carter <jwcart2@gmail.com>, 
	Petr Lautrbach <lautrbach@redhat.com>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	Inseob Kim <inseob@google.com>, Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:41=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Sun, Dec 13, 2026 at 9:59=E2=80=AFPM Thi=C3=A9baud Weksteen <tweek@goo=
gle.com> wrote:
> >
> > This series addresses two related issues with negative-only type sets
> > such as "{ -TYPE1 }" (and "~{ -TYPE1 }"): a semantic divergence between
> > libsepol's expansion and CIL conversion paths, and a silent pitfall for
> > policy authors.
> >
> > Changes since v2
> > ----------------
> >
> > - Rebased onto main (b0e245aa).
> > - Patch 1: unchanged.
> > - Patch 2: remove the check_type_set() call from define_role_types() to
> >   leave accumulated role-types declarations out of the warning.  Becaus=
e
> >   role->types merges across statements in the same scope (and across
> >   modules' global tables when linked via link_modules()), checking afte=
r
> >   each statement produced order-dependent false positives (and failed
> >   under -E) when a negative-only statement preceded positive types, and
> >   "*" and "~" are already disallowed in role-types statements.  Updated
> >   checkpolicy/tests/test_negative_typeset.sh to expect clean builds for
> >   role-types declarations and added both positive-first and
> >   negative-first orders alongside the existing positive-first test.
>
> This series is merged.

Thanks for the review Stephen.
