Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439230;
	b=Gwkb2/Fowy0gobO9qCLMDLLsdHL3af4igy2esB0PIP8DDDJEyfUUbEPFJa78vDcJFyfQ
	 k2Xzpv3G07cSLPai72py67HbRZR7VP6cIRLie78EabWZr0DSsv++7tVI6+I0yCi9oUx8j
	 ZetYpkWlQ/UFZQV/1WVcHZz185b9Ow7Ycetl9vgCQFLi1Xin3tnvtJEkaYeIoOXshXP4m
	 M6OSihidwZJGIvI6K4GgiFXken5IrqTdPYtG7khT1NIJX4y3RtsMjnEX3iMgL+L5sP5js
	 XlwF+BMXUaktYnSnW4UQD5UYxa8NYsROo4wBLlXZgm4qRE3wUmCMhkgHzgenGe2H32w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=DoBv7Fq9rdaF/Wi7C5wZ1/NHITBqp9mio6VG4/WLQFg=;
	b=oam473A10zoBpDFG74iJIynaML+MQUBlm4m2iJPKEnY2xkM1qHMIS+leXc5unrgwDN70
	 8XMkbH0haXn6fU/XFXEbmHOgdFRWMajRlV6t/q1f6dR/PPJgapLfN2Y3lHGCDa8a6PPI0
	 S737kAP+P8lBKx+ZWW8tZxy+TVGIduL97klk2Qd1wRMU73E3uqbJnoAu/n3k9Qylb3r70
	 OWoxVg/HsuotG5rPlh/DWi09DBtNmpJbqVkrk5fjBHBI4cj3zE3jTUkDjw9tBNP5oPDhQ
	 wnWb6c0YTmHoZw7N9IUNQE7AQTfm/o+ydM8NnhkRw9cAJ5egX+KFoPIrxyKGHtUGaPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8fAigR4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C774C606A33A
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C774C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X8fAigR4
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b76a7ecf59so23144657b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:40:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439224; cv=none;
        d=google.com; s=arc-20260327;
        b=a6GXBE5mRgXHCB4hPEeoVWEY69qROLR0rgbJAGmIt/4tdxJwoagtfwSwi0gF249pTS
         4j1KqWzaDj2DLrKo3yhOwzfM4nlb09O2a4u2XOAfsLYPeoNIsFHLc2eI3FXKZf0Gj0nI
         aDcFKEHDLEyyXL59uiK6dg3HC1Y+ATbz0/pWx2O50+N3TYCT6PXh9ZdSp3Ri5OACgnkK
         TGHGekOMgOzh3lk5eTp3UlObsYcn+rHM4RP9BmXCsWopNKbvf/reUPSYTVwGaUk5P4Tm
         C+HO1jysRHYkVYc+gFKjqC/xR8d8JWrLzGVZc9aBU0z0w0xN2A+YJgs7wdTuQXiPHgkJ
         5DNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DoBv7Fq9rdaF/Wi7C5wZ1/NHITBqp9mio6VG4/WLQFg=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=WgW2oOjH6cwX/tVKPFkyU6xt9nZ15kjWqrbme+v7D0ofvEzgT6S4sOWZcAlnIhIuhe
         zt2WaG+aSwaUIgZ2fY2uqp9093lZtoMfh12unDwWbOotMFyzB5qoPFcKBeVdXleV5a2y
         Up4kTbuzKuTIlkSpSU3DrvhRGpsJx15Mqt2UWS7MbS6sbMLl2r7nvnhx/sbDj3BpaekC
         LA7NjO7ByVezwKSt6V0Nz9BOPaVYa7NVwX1C/zuyVqKHLhnG1LcW2KJBpCIZRO5NbJK9
         oujH2HWhxKMVuk7d+fH2ObK4toMrS3cVl8+rlp3GXfOYrguu1O/WUpB4RAeBUcTBfjTp
         asCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439224; x=1798044024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DoBv7Fq9rdaF/Wi7C5wZ1/NHITBqp9mio6VG4/WLQFg=;
        b=X8fAigR4lTWJl/e2thTbFg87JTin/NRvJLcW0M4gprZVdqY/FbkM9G6cMAHzk/IWKw
         ejRmFy9LAySWMCpYgNQjU02c9bH/5DaaJavgtpExQLkbYI36RaMZ5LGzm03n9bxH+6ur
         2GWgFTT7KG6VsGUR/KvcAOcSPc6KOtXIVq5I9LQBe5qvnN60mHo5Myj57dNo1rKWhXkw
         twys/SjBkLL2b7BCt49keuqmEYKHTNK/iqq1a3HqzwxzYWkkUWvyjb7/CbZu32FKxvjW
         brEgZYRWJNWX8NoA0bz0OEjxNso8TO0hffi5DfN6OMMOwClIeu4Zg2Ju2V8yzCVB0RSm
         K2RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439224; x=1798044024;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DoBv7Fq9rdaF/Wi7C5wZ1/NHITBqp9mio6VG4/WLQFg=;
        b=YaHM6HSBuLcgSnwY14JBJUrR9N6G2pSKxD7p1wa1OrRia49eWtBPVDh3KvmPTNDuhc
         kKsPx+nphg85LcvQX8vyOiUGfsJILbF/CzHK6QWhryOLsadLLUPpAnKmKOn/l3fb9IIP
         sHAyGteCGUJ/X7e7SF8+fwT9hVqx0ELZIFz/HXlQxso6UThRmSrVW2dqF+TW1Y7OnxkN
         2+mENMg8JNLRq25aqhMCXY60RTiJtFEAUCftHyeZcyqR9V1Wh+BS5Y5cIUyV4Hlttr52
         KdRLfkM9i/ADzpVZLnsNIycgTuH/dx250FmTqnDAP7G7hwdZLRcVeBe3uxLYJevMnkXu
         FzPw==
X-Gm-Message-State: AB4q+uH48jMyhe68Ecks2FgQYw7/ZJgftZ3t93BtfjpxPyi7ILPrcJKa
	EgbB6kKg4BS15W/rjEPTau50zz4UPD/M7V+aTFAFwrG6QWcv48MQPxQgPEJqDQsAL0OnC6mor7r
	0hHviC7FHpVLZeW3OwDJ77ZhpH0ZAb9g=
X-Gm-Gg: AZFdTZc0a6CvItK6PQxpdwCfjBNmTo4TuI9+ES5G9/gxjopbs4U0Bzvl4/g4Mk4C64G
	x2s0FrBPsOLP7Q4g0fDIL5O0wqKwL9Y+GR9oE6jwcSfr8u5fQAjax32auaWIQpNXWew2Tk0U+9h
	bIawJT5R0MfQYPXpjK2sxXuLWKTYyo5VVVwUrLCcPSo5KWGneBACIHKMtrXZdgggooT/BXEMAPS
	n/Ygfv04MWlvqPkWRza/yaK9vIsLAzM/PTm9P9dQEIkNB4yb3Jk8NO0ISWgOrrUV5LJYEG4++nM
	jmjjWUY08KQgmn25DU+bNoHF84D/MHvXH4kkUgPywj5QI7AytI6fvhULs7J4L5wRZEhnzsE0Hw+
	Tmf8RtDu9AVy8qqAFuuP//e3LDxTK5xKHElSov4kvHEbmc5VTY1lEaXGFPIJLl3yAFjrpZZspG6
	T6qDORNhN2XcMWSD/p1qDRKoWCfJJqwpkhWGNUhiiZTDdywZlVB9T3orPX6Vfk/x6OvypdpVQH1
	RBKZL9l
X-Received: by 2002:a05:690c:c386:b0:8b4:c90d:cf8c with SMTP id
 00721157ae682-8b7bf2dc74fmr7131187b3.69.1797439224133; Wed, 16 Dec 2026
 08:40:24 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224940.306300-1-jjanasek@redhat.com> <20261215224940.306300-2-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-2-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 11:40:13 -0500
X-Gm-Features: Aa3M54oI5oKy6akCX1Ba9uivqWOcT0UTbRYEDeV1VRdlpMwfr5XGdGbO8JLLYI0
Message-ID: <CAEjxPJ4ePHfJdCQ_qYyJHWqLcgsC5fjZ+X4ja++E=v91hL_82g@mail.gmail.com>
Subject: Re: [PATCH userspace v3 1/5] libsepol: do not merge separate category
 ranges in mls_level_to_semantic()
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:49=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> From: jan janasek <jjanasek@redhat.com>
>
> mls_level_to_semantic() turns a category bitmap into semantic category
> ranges. It walked every bit of the bitmap's nodes and closed a range
> only when it saw a clear bit. ebitmap nodes cover 64 categories each
> and a node with no category set does not exist, so when a set skips a
> whole node there is no clear bit between its parts: c63 and c128,
> with nothing in c64..c127, became the single range c63..c128.
>
> Walk only the set bits and extend the open range only when a category
> directly follows it.
>
> The function has no caller that runs today (both are on paths that
> skip kernel-format policies), so make it, and mls_range_to_semantic(),
> internal non-static functions declared in policydb_internal.h; this
> lets a test check it directly and lets a following change use it. Add
> a test with categories up to c130 that converts several category sets
> to semantic form and back and checks that the bitmap is unchanged.
>
> Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> Suggested-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch (but not the entire series) has been merged.
