Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451646;
	b=EbjQKDtIMrmbV1kxtMq4hYYirGdxFFPO6ro3p95JMb+sUbOkPgre9OUsKw8Gp9PQOWIC
	 SmYLvDzP/M+8FmS9wB8agBemjUYCkVQy5CS+ae0TCVX7lrUeaD7EhyQIyMqzQjyfUufiu
	 GtZYbh3m75+nIWunIhpEyQitBRoG0LS9vo46PYUfujefcbasM9GuIISuZ7iFgu3NNEI+I
	 j/9HghXr3Ut3UcNa+hU56Jtsy8NLmKO7RcGiYL0PP4nS6SuNvAgQaYiyerB6aFUCY4Hs6
	 DuoBKEu7wltxFS0SBDozApSh9lSH1nxXaOtbgCgWm3DQWrs/hSGa8Hv1CtxTdanh+rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=okUfxppVASmJR9TWqa1qQCf3Uadau3wuT2ehqoVe5hk=;
	b=c+N/EY5NQqu5v6y2yS5Fwk52LWr6ZKJ2ersyvsox2utu+hPtrepKCf7BLynNGLzF6y/U
	 ZpQXRN7q/nXYhEpXIkZ/fMX6ES4clPpACYMV8d+j2w5ev9lUNsfczlXiqsI7MECnwxVqC
	 AjnS+X15eBFquLbfn0jTlTNnoGoKo5KIXxLrLExT9ULAfGx/ekaa5RgQG/RqXrT10GZCK
	 dUbv66Gl/JJK/9MlIVVuRfWIYCda5GuH+vf9KpqdlOGH6zZzXYhMj7wSka9obbm/nofVb
	 wKrd136IPPJPJZWYAq8OhNPp6MBI4qzNSa9DQyX4fk8wY2bZP1qHO33/7bRwQDtQb2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImJytC0N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D2E606A326
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D2E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ImJytC0N
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fd7f75ff2so427721cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:07:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451645; cv=none;
        d=google.com; s=arc-20260327;
        b=WAsXg703NuM3rntA6aqEqeV1iQMS8fbnJbJ6udg2CCznaDHYUka/u39sURYzxPHaUE
         V3XiiUJqRG1Zg3OUeaURQpfnbY6FdrOGLqqwNwJ37dHqkNc+bx8W5ZF66yyX5+11bQDR
         SyxhBmK1jHqSC8BaKL/xJUmV7bH6y0YLUFjKz6Toc9DoKapWK6ADxHBK/LSfGhSXl7rY
         AQBybjNszRKmUtOTDBGFdzE09Ex3xh9ieliJlCp8S3XkJD/nvfBJuIUnBkKXK3l3OLTT
         BOu8UE84yvX+8/oz2c2QOk2yEE7fhl17tFZI10vEjA0i9eDRnhGcR6poaIICFn1otCJN
         Oqiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=okUfxppVASmJR9TWqa1qQCf3Uadau3wuT2ehqoVe5hk=;
        fh=ynz/8+FwD6qg4pGsVrM1o3ZMcJz6Z9Ld9eMncvonVNU=;
        b=mxBaaj9N9N2oMgs+mMwxhdiiJBYokoHR44JLlTsMppuq3Bjii59PjpvnxuKMPqyjNv
         5UV+9rAGtziuGzElU2m4Au4UZEN755kAbb33DWCshLFr2hvxs1/TIcBwIfqtJUkLW4mu
         QeIPz2iaLyVcRWGBooyPeA38OfRxqDQ4580VLXXexj6unQ/r97Op+/gSsbx5UWn1saRl
         LU6MusaoDl/JRfWjPWpfsoylk11pgv5RI0qO3ETw6lJQuzxzh3klODqhaFrwBoVGF+O/
         QVUPV9XR56Ya//T4/ABWT5SyiMPsGSPP+elg6A5M+xwFX0lKfOkUX4FvwSxXLjnTHy6K
         /b0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451645; x=1798056445; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=okUfxppVASmJR9TWqa1qQCf3Uadau3wuT2ehqoVe5hk=;
        b=ImJytC0NGAch1qvGMZIQLiBJ7TAz4CyrvkVOK5n33+FwtsbAAonAPPWaTvEaNbD6c0
         5OLp7cGvHCdAA0L+PcdamIFlKTRyIk0AQGIYER7CWDdesqdfwZaTcZcNmrQ7L95Kzc+g
         oRwAR8KgLUiB33PzeQQ2ZgdvUEkZjM1e7djGKZgiOEDYUIXi0w4gwKbwGgpzciyPXPt9
         rvHUGI/yPj1PSEtQXCtdCJhifvpG5hBqk/1hCjA9Z5fmlHODSyWepdZu6/F8lhz58p6L
         rjZPzkvKypLX0UKjxRnhsd8D2V0Fly537AJdbC5xk5eqBtpBPGhgBJmLFl8FsY7y5dum
         e8tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451645; x=1798056445;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=okUfxppVASmJR9TWqa1qQCf3Uadau3wuT2ehqoVe5hk=;
        b=q52cVXV97vJJefiYOYxxm9HLPbUj3u2jctKiEJWI9sjZHYMcn5h8EXjlVTns7F6++a
         RwvUaLMm0ngT455cbHG0/s3pYChBp9iMw3XIUqTsSRWTf0dQ2QFlfR/yWi5eI3fq56FL
         EBwPQ28dEWohGS/ZWNUXHe2oI5qGLCl1NkPBtKBiE66OT9ZQOjy6n+cSwka5wD1wpx8d
         1R3tjbPhMitsrWozPZLWSOYAVKNyMqTTSEiLKHiXyT95gfQqbxefuE3o30MAuVqxRCtu
         z35CawfXQZhhtOZivkpD5vIdeSyxJ9c0JAXIcXttWpMfW4NTDu7cSR0nPKd4GoySDTzO
         VYgA==
X-Gm-Message-State: AB4q+uHm7MeuTlFvh107vB7dnwMX1gl4yFOPj2G466GWCSsAo8/YussO
	TXfqpjInl+P+xm2gEEvUipEuXD8M/Dcg1HN0sFdLgm/mx10kh2FY5zo6/lPNUzJpn60WvuAMggE
	y1RoRy9s0oRigYqqLaXOJYPdBqa+8Bec=
X-Gm-Gg: AZFdTZcJonC6qQz/crkxVz3jpaDVUhBPf1v9eltoEsxFT9humrInz3x+9X3oTRRAxEl
	JahueKAW/5kGvzG1xMMlGEfOyd6ZoE6YvVOcxQBwNgW6ZHYx8tEo2EknEdZ9FbdvfsGEFsAN7ka
	XhHYnyIxGyr7Qn+uF6QXmeknKwADsy+QFJ8vWc4zTyFypjXfBJLrb122QCZq0m93kaYO9bEnoH+
	EXgkt+tl/zdIgmtoPhRxbOVUnePmgCswinPdi1H4QQ0lXwdbtUcBjNNo8mk3h3e9B1dsmzRVt+h
	Jtc+duJ05nPidGG6ahlgcPyxJewTocrUd2AC0pqfZHA1IDwn/gdxhBRDUhjysZ1gRQ5zlj3y6xL
	NGpSu//JGipkJGDoId+/xPHZbBovlaeNtLC5+LZLJ+jniIk55bVw/qRwdXobz7ZKzDVa7lRK70w
	H0OqFwsNSV5pdk/l02MPn9DTbTIzIJVD1nBGatjq2YRgSgTHHsSOKmMWPYT70kUajcRDkZep85p
	fWbcyQo
X-Received: by 2002:a05:622a:1207:b0:536:64ee:73cc with SMTP id
 d75a77b69052e-5603ffec5c4mr55181741cf.39.1797451645007; Wed, 16 Dec 2026
 12:07:25 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
In-Reply-To: <20261216131719.2364304-1-cgoettsche@seltendoof.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:07:13 -0500
X-Gm-Features: Aa3M54pLJgyYsYH7jqgr0QSJ2aiqxEouWcCPMGAMcBEQwpvOGEOrWW0Mv6UYxn8
Message-ID: <CAEjxPJ4nE59Dyy7f+TKggv66XDNmt4j_C-ff6q5RARdgEv1JWQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] selinux: free the converted context when mapping it
 to a string fails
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
> On a conversion error services_convert_context() keeps the target
> context only after context_struct_to_string() succeeds. If that
> allocation fails, the MLS categories already copied into the target
> stay behind. During a live sidtab conversion the failed slot is reused
> by the next insert, whose context_init() drops them.
>
> Destroy the target context before mapping the old one to a string.
>
> Fixes: ee1a84fdfeed ("selinux: overhaul sidtab to fix bug and improve per=
formance")
> Signed-off-by: Christian G=C3=B6ttsche <cgzones@googlemail.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
