Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671087;
	b=PQJPbNq3y7b+N+CQslJQ6GY7yP0SCti9FucySwmIAJoao7LyABR6OWD36JSxoj1B3+e6
	 97ALpPL3mh78j0ObAjJiSDmGnH8Lvx2QnO+JRCAMvbD4YgFZtVodBFThgFdacezopaL+a
	 T/Su966DEkndxd53h2CbwmjnpEGSqXK+88nAcP9lcDSh1Rq+/uA7khMyU2jFAHoMp00nm
	 1EkFyGhJz1zWLal7R3cjI4VtxlNW3bQ5VQ/GMXoy6bVYtyrtp75JWFQbZDp8+B++ztLUq
	 IwHSkoIvjMmV9rR9EEO/E3Puh/3oPR6BRZOvADkwf2DgjHoccqHlRra8Ir/V24aYKZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=54nIx5SJNPiZJvSG3C5AaHtbnIduv9NR81kU6khw2R4=;
	b=aSpKgYyUTc0YsHKyzTMe79RYXEbN5pA2+h6oLXiwaVuaWknC/SKgCjSHdHZ3LK1ASiGJ
	 qw7WQ8zvcczw5hUyfe3ptBENULIt/7X2eh6+FGbLRm9Tyh6AE51a9yvEz8gtU8xSFza8Y
	 Ps8H85tWuPe6ZKC212iM7qUbkiaMTce0SgWIEI5xaGklW4qaftt9Vt4Nnz2N28LWFujrw
	 cRCh+tu9sBmsVFPkLOW6Qz116M1HmQ0E6v5byCgfh0Yjfb7L7yipkiS1H0tQ4JbyIqnHy
	 +WIa63cpeLgul0qYrIcLQiPRgpVvE3r6xkWMX96KmB/El9J8E+1rD7/52i4HEFpEbQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGYSI8J3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFAC606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 19:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGYSI8J3
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d543b6b6so21142847b3.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 11:18:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671085; cv=none;
        d=google.com; s=arc-20260327;
        b=hrXNFGbsa+jeoi5b2/qg6C5QEMXhIb8qgEpj/DLxz0Y76DMFQnaWZCTl9dIRLAghIK
         X3lI60H0OSQrkER0nGosj4WL5KcarT1quTRU4TxYgmSTJmMKeXCrITrU9B9KdgfdSvOn
         jedWdjOKkKU1TnPidvomnzHsoGNSf/08K21Tk13qPihHMWxILzH3pNuKoJei3TmPx+GW
         2RPnypDZ97G35H1m+1rtpE+/lChYvEjGYmHd5VjHK+En+GTixvwn9DfFnL5l89dkletU
         +BNmGy+FG8zyb7fUgzVx6qri7s4YQhMxH9HpsclyY0A9nA32bSpU9QV/7v7XiFPJkoni
         UI2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=54nIx5SJNPiZJvSG3C5AaHtbnIduv9NR81kU6khw2R4=;
        fh=FI/PfdRZ2Lz4Qx0n8jPAAJ3JkXy61tFrPS9hpnSBL+w=;
        b=TxqGTYvLEiTwbbq3Hul3z9WL1Z9xZ0DemdwdKXXIRLzQk8b47EAnS0O3JB968z5dYE
         ZpTBlnuhm5aIGwGltNVXFpWRkaDE+P3kNZjQuvf5LeucajG4/HGqt6EQoMqYC+9STtrQ
         Z2thSSYv0NQI7M3dzMc82be7C9LAnxgCZMrSI42A7ssNWSfnUFDbe1ehiumA1evl4uRc
         F7mUFOcCpnK1b0k10Ak1t/J9cQzjMgK+bul6hlh6xhD6f+fN/3QzCahY3S6ty+49Rs+Z
         y4LZymmt+r4AXstNeXoBC7mwP9Ukc8H/m7E97SMzYzBFDHDyzxez5Q0FOO6bqWKNKr4o
         R97Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796671085; x=1797275885; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=54nIx5SJNPiZJvSG3C5AaHtbnIduv9NR81kU6khw2R4=;
        b=yGYSI8J3GyClkL+VIhBgwT0p6ge9fv6qbhEdjHlfVeq8sw5t0cwMP8NT1vyo+bKLEX
         Z/F6UuLHMJ1aW4LVlQSqmRyFg6B3sjTQ8bDpQ6iYZlaxoQHHZDLP+zZpGZCVhpozLUkz
         95VNdXAlTH17prwvhZAHIfGMoWNjq8VrstOznS7YJ5awJPlpDNy0ftn3qeYs21/t7bBu
         ddifyczCqBCXwwbVwfchGMiV9RuzbtRopSMuiOt/ejWqXa9WSmqD5YvABN/q2qMFdp0K
         OLlZiZX9L0JaCrkJFos4jq0/W4R6Pm8aio/yilKDgRR8JxRN65S4AObuHjCNKbCUKjJU
         a4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671085; x=1797275885;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54nIx5SJNPiZJvSG3C5AaHtbnIduv9NR81kU6khw2R4=;
        b=tkXf6Ggx0uCXMkc7oYQdi4HcCsHZh7KCaWlHz2pzuUPuCnRp/10wEPD3/2q6OR//HO
         ++xUOX6xZTtPeFtWj0cZTE8s0KTzXO5rBj8Koc8rTcuIkxGIAwGohpjy8mzWjnrl91Oq
         CracwMa3L//FcjBxNYif2Y7sYufRmr2T/owp7KxGqdTCiH409zdcRI5YujR7EpTbjZlJ
         ewqzmAfkHc2LwUCKItHdKwXtfI1xcUpS8/qcLM6Ssp0Ax+wrvF7w6yx+uJfV6vYHYfTi
         Vmuz6kFwiv5JxKQSzVoaTigxL8IFJ6bQDf+em1kLlsn1KaSSEorqesUyNG0wMPSDzLVf
         K7KA==
X-Gm-Message-State: AB4q+uHVIMvN+F/K56CLVci1z1nHafea1WWHG6+kOun6Mv5mdQdJzewa
	EWRmRubMwkc/VDAk4uFwJMCw9DyLyWdnkKQx0xWX+L3R0zGmQtrBOMeViIJob8/+3rfD/figmT5
	N21bnD1xQ6dr4Hw9lGIOo40nq4whMJuo=
X-Gm-Gg: AZFdTZc+oy+Y/TTsK7arIOKAXPbmzcwTdP5CulBiJfCKMdBq9vid7xNDrOGkh+jxCgY
	P8Yzy+4J8V6FKtsbERIkg/R63Nlr+fDcnMg0tNBvHWP6b6I0Yanp6Yw+UfZJENjsl44/rBtNIxc
	YbzCi1MzYlpkwwOAjYbBcOWVX9toTFnOhCQMKzKpUUCIPgNr5V3TjEnqChgceefYSphphX0HDut
	E1Z5GXiZN0/3h9ozDXq2fEO/f7qrIHzbI4/Lz7/nVaiWYNekqa8Sgnpu3lHTIfe+HuCWVbmjxNC
	+1U6SQl9Z9yofpOf4BNn9+KxdM3Qws2p5VLwF+eRO1XDjWFYn4NOWJREQ3MNBThzRxgcsRVwwB6
	I1EdMQR0xNcV3yoqANObG0tQryaDydKAERpF6wQ61ZDsYEYutGMlO3lvbzAbgBXcqobJ9QXw+U7
	lYymzApkfonrhDCRW5tl78rat0pyJN+w2uRfNxn+4LYaQSR57WKzZKWj0ikA==
X-Received: by 2002:a05:690c:586:b0:8b4:d66a:2017 with SMTP id
 00721157ae682-8b660d9bdbemr47658727b3.94.1796671085104; Mon, 07 Dec 2026
 11:18:05 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018012855.1795025-1-phugen@redhat.com> <20261020180701.2710971-1-phugen@redhat.com>
 <CAEjxPJ5hHwmf7fMcrNwtW62Z_sSCsRfh5vvYBn0ZcyDGUHUtOQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ5hHwmf7fMcrNwtW62Z_sSCsRfh5vvYBn0ZcyDGUHUtOQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 14:17:53 -0500
X-Gm-Features: Aa3M54oyB_GEiZV8ytHeEy59X4an3ey_rAWR9sLy9HdKJsDtw2JmfdjF0hddqUo
Message-ID: <CAEjxPJ6_GtqkTJUnv=QrM+brH+dV5MRt1b+JiJ-uKNM3Pm8ZoQ@mail.gmail.com>
Subject: Re: [PATCH v2] tests/keys: skip KEYCTL_DH_COMPUTE when unavailable
To: Pablo Alessandro Santos Hugen <phugen@redhat.com>
Cc: selinux@vger.kernel.org, omosnacek@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Oct 21, 2026 at 8:57=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Oct 20, 2026 at 2:07=E2=80=AFPM Pablo Alessandro Santos Hugen
> <phugen@redhat.com> wrote:
> >
> > Since 32f07cc40c9b ("crypto: dh - disallow plain "dh" usage in
> > FIPS mode") landed in linux 5.18, plain "dh" is disallowed in
> > FIPS mode per SP800-56Arev3. keyctl(KEYCTL_DH_COMPUTE) returns
> > ENOENT in FIPS mode.
> >
> > Treat ENOENT and EOPNOTSUPP as non-fatal in keyctl.c and
> > request_keys.c (the operation is unavailable, not denied by
> > policy). SELinux denials (EACCES) still exit 9/8.
> >
> > Fixes: 2d7aad8a1f8c ("selinux-testsuite: Add keys tests")
> > Signed-off-by: Pablo Alessandro Santos Hugen <phugen@redhat.com>
>
> Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
>
> Note that this will skip this testing on FIPS-enabled hosts so it
> won't be exercised if your testing infrastructure always enables FIPS;
> that's ok with me but noting for the record.

This patch has been merged.
