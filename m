Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270702;
	b=bK3FGSaWjKMOxsPVKcdPz+okaO5+RuxkZymwUH5fr/SpRlGnZPyHi4NOns5rkP6mqd+6
	 2qC9TLzI7f99b6eq5XrVuy071xYN2NcUCS1iHKyhkA60TkBnyxsEOs0/EwGWRYa+YjELE
	 23cZG+DQc883XL7h6uyZ557XSRm8iTPnqpNCT19QzKyM5km0TtMVISl1NaVmsWlaug34t
	 CSEdITp20K8WipLJJ5i8VHxXRA7HDhZoxiZOWwc6U3Izf3Xe6Eyp9+aCKXETxE4b4lBwz
	 0KIJow7caDimJtAPPxP7lkU8n3mp8OdUxPlzS4W9m0hoydJ/bb8Czag3Z1wAKXoiYiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pv5HzQLYjIANTgqQOilTQKusgjKcWD6VfdzUxErx5iU=;
	b=NVSCAJ+P6jv7puunokuk+sCj1ZHZzJgGkpN2FRhqTULppuNbiDZpJHT6cItYfiyoVh5y
	 i7I+JpI1oIPoB4GWyNq4uEbm+SO7k9mNqU+QPbzLZY1+GSFrQaNI/fpgDc0+hYhp571zY
	 PUdYR8TF6GEwP9XAag9FWUk8TSAMOf6qbY5EtuOhwkVORoU4lOBRTPX+dsNrDvME3Dfs3
	 XEIfDsLpbfwBTn2Jx2f2IrMb1DiQWbDCnHkt3WgYNwwe1elCqeQTTRRhQuAQ9S0o/uJ5E
	 ZxBTHm/IA3S7iijwwmzQegtonv8qbjLxCcFh95koxxLCBXqs0ofzS/NMLpeDDwgJTLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itvhCgDw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCAB606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=itvhCgDw
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7a47e4595so177237b3.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:51:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270696; cv=none;
        d=google.com; s=arc-20260327;
        b=XD1VCb5/913y26swn/tOtZsSgT+vZOcDD4BLy+YgNKqbKG02A9eyFKgJ0qBwZHa3VV
         LsmXPJyzQQb+GTmE5TJNFlHr63H16Tr0Wu1SK3OuZvEjMURKg6HQY0+ZGJjIRX9I+NBi
         Od3+zwWFlvb+fvh4qXG3ddZ11PjL2o/6BOZxn/x7aB2lnXx9iZZ4hyHdbKfhEhJiw6DQ
         Twte4l94zXp9pNPwki2ghITr94eyDxa+0ZghmIlJR54QnqkA8MxwWw9uO4+jjJRGhLRd
         PPEwZPRVseEHK8PF0vyMf6n+HxhEctf2/WIEMrifn/NB348L21pulNLHeN7a2fiYlryU
         zlAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pv5HzQLYjIANTgqQOilTQKusgjKcWD6VfdzUxErx5iU=;
        fh=RcyhkT9k9VItRxb93ZSRgx2TNVx4TSNFo9BUEOXiros=;
        b=pcABlbP+ftuUMfFOWuUHv+HmWiGBJMQZgfe0XqS0nFf5CYgHxhXIERORahua1h8s5V
         F3/iXubrul06PAGyUFuggc7Gc2F+wzDWBRik+Rm1fFbJxDztcmpDeZ9L3RqynYaLY9Qw
         zoVDNpFoScazL9jKVohGSJyz1/ukUWItzCwKQ2R0JSe6DwmVcPpG81r+PpCP1qhgq0JH
         y/QHCd8TsbcYGAlAgiz2UxJ+y2G/Ik6G8JYDt6Wm07UC12f6naSjDprMJ77PpetxbE5m
         svMLARJReO7DqwoD7kpdfkfClwjeQw8da7HZwzl5Eyv6jwVLv1FaylU2ik5E37OroDB5
         qAkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270696; x=1797875496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pv5HzQLYjIANTgqQOilTQKusgjKcWD6VfdzUxErx5iU=;
        b=itvhCgDwO74A3sJozgRgJh47zaQ2s+VAjG8bWKMhWdeXVpezoJoMdAl6dQgvuq16bb
         mKpKIuCQRGJ1mwvUt+wo3ObX94JZ2HkPfcy7/XOXHsp/Ypf5wTZIDJYmfY/m5wC600jC
         G6UDWsV/1NahSqcjHNWQKGl3pVKCw5JxEll7BkzdZVE6Yyg6zZewJEJmV3VNKex+JN+t
         EJ8vqQXuUuLFqo/izp2WeV0DVwh00HwQeWNepCljXKT5r4+E4AmgQ8ML/1xgmNczhDR/
         crKb27Jr3aesBOT4xaQgO7saWjvk2OlU0WtVLDHXKkV3q+r0UpfX1me0yuMqHnCKbnzl
         wkww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270696; x=1797875496;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pv5HzQLYjIANTgqQOilTQKusgjKcWD6VfdzUxErx5iU=;
        b=oG+0FI8IMU4LqKBTMPH0KIoDr6atqAU1d1b6ebKT3zULuehSllzp2bXHjLjCs205nL
         Vb23eZ2VG5+sNVYXrEd20eygrReQgJbXBaJ3mDXeayLYeT8yYBAzK74AG9Pdq7N+GuEq
         OCf8w84RC0C07pI3dCAhM4oK2NuH5A76LJzgXqnxVQIlwnpaY/AgnJVMuiVlLbRdwqf3
         BD1e/Idehix79KrsFEI63GRf6b7qNlJO3FBfmeaHW7tjLDwHILm3+2ZXBdTZqZZ90fIV
         8v/KpSto2Q9sfUfN29SvEn/gUIIcWMCLBCZ9G6qmEemMg3pqpDp1U8Npjw1EaIAEQ6YH
         SNfg==
X-Gm-Message-State: AB4q+uEHt3PANeR0NCNHB1cN5FIhzJZYnvtBQ/dzkRdrYsTx4w/+GJWX
	k+6qX+fqzST2pXYkO0SwaFrpTSPtwysv4REBvfIQinKOVetHL266RvR4y7CBaI1qIJ4KFf/GAsp
	0nfvY2AzdlhMjkFw9f/lEu+fwBFycnJs=
X-Gm-Gg: AZFdTZfkB+Iqx70u5zUxdhlnlg6KTQMYu0vx+3lZGCrdOBCp4f3ImCpHHzpA4YgMEJK
	uN0DTrprv+OmIK1nfo2NVmOrOJuG+dk9B1n+SUUzQTD3VaNlJJ6cEuTJ4eivKqnPJOQIxv99uqv
	UIZKW/4HbPmhyg1NPAANzcat1bhqlqHDFaVpaOXenfiK7NV44QwllC5VcGx6s4IbLfMyeitFXGM
	gQWOJAiqj7DBVbzJA+6ApxAnAqKc14ut3vbQF1/Aj6GSYo9X6mBAQcS5UwO4GV428E9Ewp+BTsi
	cw1fqaHIOuIAWy4B51/N7hq1QNRDgMMdBQynEaYvGgARqrBQyKZ2M+4mtXN6X9LFq0FkX5XWlHr
	Qp/EsX342evKWAeNVhz3YQPjxnlcAmn0LKaVc/yJUqhKAMjbeab1J5cs8q9daM+fpDGgJU37++o
	3yekTTrneUyxprKhp0VLrnYcIsV85KokV/GiPvRR6+iSnN87q/Z8a37cyTY0cxbE237Wn1JuaKc
	e34nrFMZQ==
X-Received: by 2002:a05:690c:a202:10b0:87e:645c:182b with SMTP id
 00721157ae682-8b7a0b0d685mr2398487b3.26.1797270696044; Mon, 14 Dec 2026
 09:51:36 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179726285193.1837000.7501490325389337581@gmail.com>
In-Reply-To: <179726285193.1837000.7501490325389337581@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 12:51:25 -0500
X-Gm-Features: Aa3M54oNnOUEaTXi1ndCJGy2gIOUMxub3KfsgSYcWrggFSRCvUP-EI8SBM9fopg
Message-ID: <CAEjxPJ4SaiiwfDZfnd-oieFTD6vnnp2ty0rUn=tELHhD7x1CZQ@mail.gmail.com>
Subject: Re: [PATCH] libselinux: wrap glibc IEEE128 asprintf and time64 fstat
 redirects in tests
To: Viktor Pashaiev <w.paszajew@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 10:42=E2=80=AFAM Viktor Pashaiev <w.paszajew@gmail.=
com> wrote:
>
> On ppc64el (-mabi=3Dieeelongdouble), glibc redirects asprintf/__asprintf_=
chk
> to __asprintfieee128/__asprintf_chkieee128, bypassing test-label-init-oom=
.
> On 32-bit targets with _TIME_BITS=3D64 (e.g. armhf), glibc redirects
> fstat/fstat64 to __fstat64_time64, bypassing test-restorecon-errno and
> test-restorecon-xdev.
>
> Wrap those redirected symbols in tests/Makefile and the corresponding
> tests, and call __real___fstat64_time64 in test_restorecon_xdev.c when
> time64 redirects are active. Verified on amd64, arm64, armhf, ppc64el,
> and s390x.
>
> Signed-off-by: Viktor Pashaiev <w.paszajew@gmail.com>

I had to run make format on top to fix up formatting issues but can
fix it on merge.

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
