Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002843;
	b=2xzoKPwVJRKY/dlMmZOI+2NKUwwpdeBw6xLc/3OSDrvpI2aOynNwFIpDUxf3D8UqmDQJ
	 ELi8zOlGxRx5aUNEofKSst9AVhJn82FSBKe758wl0uAEKcqbpjH2sbAI3Mfvn0lIO8LYB
	 D6rtFhRSexHQfhGjN76OsZIKKSLftrGYSAlIC6MSmo8lmvEnSkbwbsH5dsd8DBEzyC8XP
	 zEuluRoMkpOXB0AlZ/Gf2kUcPaa9lBxveuE7qruGQZtEelTIf1u1BsMOnG1FSd5k16pXG
	 +/Hrl14vtcQJx+u0z2EhhT0JT3EPFShWPOGWmjywtLpav4zYR3wt/upWppItrIZfXQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FfojxY07cJnERL8nKrfc7NjBNRLMsZPfKFGUhOwzJXo=;
	b=PpWf6s2B1flqPF2jp0PVHHo4TR3pA9yBhkK0UM62M5qbCEtbcO52lsZjNZhmo9taN77V
	 Wh25ETiSc4nOEXIajR9FP0BsPeavA3yvRyDfI3s0oHjKgmBvMDbTvacnO+V0Wrh4+N3BY
	 UdbP0FidmJ+6jKIPt9fupJYaQxrSWffBoCzlI//luTbJkMwrAEUgOkIJS8jyGxEP6NlA6
	 Sk7gpIFJpwJUYMdLz2gwtjet2SmkUxzWf5rfUI9Yb7uC5J4xT8lLBUkYaBJk9PRh4RGtb
	 s2R2efHq9BhsJvoLhJ4TdEJqqQP01UJMSH69NPsQAVcEChDQhfpE6C+57aodct435Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kcyed8fX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D9E606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kcyed8fX
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-677bc4704cbso1257604d50.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 07:27:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002842; cv=none;
        d=google.com; s=arc-20260327;
        b=ZpR9gJWMdaoebNNl/oivGTMMbk/V2gdtFJV7GZ4K7yfvVi1WoFy01ZPnl0igY9OUws
         Y8fGzHw9Z208N7dbdzjK2v1/OFAOwBg10tWkNf+MdosaOMFvZ2jb53WrtrpZRmKfeVi1
         Kbm0rr7tA9HEZSUQllYjkCbKsPNp4lvoFTn1eFpQLCgP6fdxLAcihCNqHlbKsT2kW1Rz
         9hMqf1Wgz4leSbqVWy5fnrTOOo+t76WRjopD0zTnK792G1Dze0Q+llvLtwH+96vigMU6
         fnfQnp7srLtzDI9Eai1YaL7fATZ+1Hhg5T32t5H9U9KP0kfqREm8XSW/l3dmtoO3OtYc
         +quA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FfojxY07cJnERL8nKrfc7NjBNRLMsZPfKFGUhOwzJXo=;
        fh=gF5Izt+qmn4TQbnQ6t1xMXpsLcUKXNRVc7EXqM2JYfQ=;
        b=DM3T6RAk1Bs3nyttALULQaFQ2CiX+UGs8EqfEFdTg/QhVrSM75ZK6Bz6s5skTfQy9i
         1IYyC9rWJTwMW80EeKjKhoc718EtJmH5Y621U+7h7cq7C6EOiddWOetR/KKq23QhgYFe
         LsI7zvjLVme/TTb9OrXn6/Qe3NWTi11oCFGORRI+JGbTkiedjd55713LT9Gs41RKEXX3
         p7hN9wtJGkmp7YB/3mRUYtBSkl/sl4xN/K980EfDnEDSo/Bs2RydY+69uJEU3HQuFtK4
         f9PwEoavDxC+PXZAbBY0+uTxe5oLbctDuYyXqJRlMNwfRowRC5iHx+Aax3a3kJHYbcw9
         M5xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002842; x=1797607642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FfojxY07cJnERL8nKrfc7NjBNRLMsZPfKFGUhOwzJXo=;
        b=Kcyed8fXrW1BRrVJ6eE2qv6zwFSFIOnJvSgW/7bnVXP3fYW0Kzi9K/fHWvUDft6blR
         pHVzfyhzPvnr7vcfGR1C7+nkb2UFqAvD/Sayh+ZtgMMC7Tl3SF9iU0hB91SfP8VngNzm
         aGZqSp7lDpv9tzCpRS0plVsAUnoTqdl8P0g9riwCO/Ya7IYygXCISt++6DbgmSYZtvbO
         dkJwHwp2I6DMne4ZIM+a+30533z8r1pmkPGDdCoTuKt8XgY3nuAReHm9pu8o79oVIsuK
         8R74xU+p4PH3gH6IF8HEa/i27Ar/nTfhwE9V0lL+u92aoYCvXJFQq/KVnzkMT847cUqf
         vVFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002842; x=1797607642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfojxY07cJnERL8nKrfc7NjBNRLMsZPfKFGUhOwzJXo=;
        b=Nz3a1qTgUnL2SBefNy2o1s08MIlCSdh09n+VEetciGdxJqmUAiTZZoCUMiM1WY52Ud
         o7inveD3aNU4qYeljANh5eKgfoVrVw0nnkaV/dALwQCovHVh+ayK/yPZW8VmIJrELr/O
         bR6JFyvZgkNiGZt3fsebR7SdoDGhg3LJsH+ozJeGR/xErkc0GmXQKCYVJZe1VpPmW8FT
         a6dKTV6IOOjMLrRz9x3xOeUlnydYcYMrNitMTzHXVNhQcXxJGIg7LrYJs2+vvZoEcXuj
         jcyHxRX+bPm3jKPOD6W9WnbbrZiogPQBFF/jpetrb+7xWq8Ytj3sLxezlBEPetLv4u3W
         L37w==
X-Gm-Message-State: AB4q+uH9L+rqMnbM0rvYYt1daihfvQC/dol0/FXdQDVIeKF6xADHXJTN
	2FwmlV02AJfwsCt0iKilUVSutqUbQJdThOPtCwRIfdWNGR3uso65+hn933/ZnZNOSZMxEnpN0No
	7+abvdP2THYywVOA5ocDT4dqUv3EkCfvSUdWk
X-Gm-Gg: AZFdTZesuDvxiUfn9V1qnbVfHd14lbOl1biWG7S11amxcKWbR8620RMIao5WTHjueXm
	HMSNmFrGgj1PXxiGPRUUFfCb323QdNK9kAdZBOopoFos9kWUAttB0KjID/FSjVju0tzX6Mwz6cB
	4iU1ALxh61qDlfYf6s+zF4/IRvd6LBEVQBh3CsTOMS/GGDNDIE5IOGhwYWLlFqcVItmrvtdgQGI
	7JrXWY7/AC9pibxGbi0FzZdv0FtdtadG6yK7ThrdueTRcUIR48GbiEfpP6v2kq9b5VJPHXJuT1U
	PGY8t+KCaXe1JBAb7WbkfiSTFEivXcdP+oBYfDiUAK37YmnahwByDleUAk8sU2vTzGiG/Rth0Fq
	CTgSg03BOxOMBDbE8AzV7LoRMFyEwOjDcsYsSkmBlUyekk9lWT5+pSEqpo42WRpa1U9sBFELklx
	JjiA1+nNXpvmWpi1hw549zdnfTpYvR70mUTtQux8O2PyCNA6wk1g6tDWMbzyULZw8ZVt8iOy2xZ
	i2kxntaehqpPHYk58k4jd67ew5I0Q==
X-Received: by 2002:a05:690e:4889:20b0:67e:98f7:21c with SMTP id
 956f58d0204a3-680500c233cmr887380d50.62.1797002842621; Fri, 11 Dec 2026
 07:27:22 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210033158.31371-1-abjoshi@redhat.com> <20261211032737.54834-1-abjoshi@redhat.com>
In-Reply-To: <20261211032737.54834-1-abjoshi@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 10:27:11 -0500
X-Gm-Features: Aa3M54pVUkwV-FnaV8fcjD7xJyASzvkSGFWpzjlOZSoYVwDHQM7UistaU_ERBT4
Message-ID: <CAEjxPJ58Ux_ZBrJ2pqQGdzn1wOLjekACaH+hTFmfNBYUggbWbA@mail.gmail.com>
Subject: Re: [PATCH userspace v3] policycoreutils: honor fixfiles_exclude_dirs
 for fixfiles -N and -B restore() returns through newer() before EXCLUDEDIRS
 is set, so fixfiles -N and fixfiles -B walk and relabel directories listed in
 /etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
 directories in find, and pass them to restorecon with -e. Quote the
 timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and the unquoted
 value was split across find and restorecon. Keep the validated paths in an
 array and build the restorecon -e arguments from that array. Escape find
 -path metacharacters. Leave the original spelling in the legacy exclude
 string, and strip every trailing slash from the array copy while preserving
 /. Skip a mount root that is equal to or below an excluded directory. Call
 exclude_dirs_from_relabelling directly so the array is not discarded by a
 command substitution. Return the last non-zero restorecon status from
 newer(); an all-excluded walk still succe e...
To: Abhijeet Joshi <abjoshi@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 10:27=E2=80=AFPM Abhijeet Joshi <abjoshi@redhat.com=
> wrote:
>
> Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>

For some reason, the entire patch description got pulled into the
subject line; please retain a short one-line summary as the subject
followed by the longer description.
I've seen this happen myself for some patches that were AI-assisted
and unfortunately didn't catch and reformat them all before merging,
but this isn't something we want as a general rule.
Otherwise,
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
