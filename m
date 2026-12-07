Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654817;
	b=WvC+w1FOG8Qapd6GSW76c5SwQ+jb38RZqsTH8+/xmFinba14R9Gs0JPsITyjvX+IcrJZ
	 VE6c58m7JGTA6d5yf7wIio0ECgpaq9tXcokCp3HdYyAjNvPHFeU/iuNSBvll/bQkGbfJ5
	 UJ4XHva11mXXNqfZcfd8x09gmXTcZ2neovCf/hQxQGJtDcTX4u1wLnfpLsENTrsV8GAXS
	 s/ywM5FIB0wpymwQ/VpVGSzdu8wy7Tilv4CSXJ6DvI2Wyrcj/H5yC4aImJpKGwIi3HmJn
	 CpHwRnIMyBshG8Kl8DYcuWqqy992RucfLuaehy4vKDSb8QEDmFPttk191TqAvyF1d1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5B7rNJp1qgnrAiUIKsUtOqU9Qx3zNak1sBBdIbeP/U=;
	b=5DiGD18issWYKHnApZJ3bW+aAkzifzpw3RA6fXdJO8GZq9eueMHcqQeywG8SB9rLjO1k
	 BkbGx1POA6C9a9v/k2i1tf7zATbD0lCpnOpdJzTONIgCeI1Np4vhUwhz/KmSKDPoKIHTC
	 glr1kmNpAmTPQCSecBAqRdenH5uYK6kBYW6hOgbko77SBV4YiXyyJ6I98621sXxdvaT1U
	 707MCr1hCqswpA79z7raVv+hMFKOn4abAPPGif4hTThyvXKmq3wS4nw0wJX++dsHnj/bj
	 VMidZd2LoqkHhCmRmZBQJFY4UJqqzTF8US2tYJ/RZt6KaK607rO7AeDPdI1mJaLngcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKj88+gf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FC7606A336
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 14:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FC7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NKj88+gf
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67921b515a7so3105326d50.2
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 06:46:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654816; cv=none;
        d=google.com; s=arc-20260327;
        b=NzAXbugoLuEh6gG2SNm72pfdBWGxJZYFKqJakMzjvYaM4PzODYESWkQ6BpL3fX7Cyt
         EkngPYjJkxlFE2SW7ecrXPXh0dNw4VKVHm+2emMi86KsxSdShiWJVJpctrwSzI0D2a4r
         0d9KzulebTEGNsTzKHZ3u/B4dTOYGOmVHOeumzvTxiWgZ3esxx8kD2m2JWE3j3aJNk6p
         Hv5c5XKWHwaAMTvbbZ/0uzrg+0M8bKZubRQtoMVapP6ZqB034mv2FZWdJjGUsAVHco0f
         eS9MSEcJeMgxWG3aVIDKlezzV4rwCnuQISlonRBaiuc7mupi7jKqxQzOgddF2AROsO4h
         LLgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D5B7rNJp1qgnrAiUIKsUtOqU9Qx3zNak1sBBdIbeP/U=;
        fh=K3c8YQC4YzJrPQuY7lSg1MRM+71vc5RlktJ9PcwMq4s=;
        b=q9ol0DLld6k0zqnbGny0Cjf4sX6ygbCFskfIXksGHIeWN/Ltsv5xUmPZ4917Ws+4hp
         0Y7LjErldOfiILUHtrU5G0YU5NtwfDxN+FeB73/lSDAuPRs5rQPoEfs46AnNjpANkKXt
         QQgyfTu10iFbx7p2wpgLQ0PPTevF+WClgGrNAaKgZ4bWYOK5n1WcKhMnoflLxEJo7PS3
         izR8dsvg/WjrrdxRrwBdey+OJOmcU0ni6SIzvVu4FF96NIspesS/fjzt3d89Zz7Szuxv
         FM9JGvys11qRFAIuaMXuSFc206r0UfsJDaMa7PE5DcTlrcYo3FksQzKZR8Nd+l996wn1
         eTYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654816; x=1797259616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D5B7rNJp1qgnrAiUIKsUtOqU9Qx3zNak1sBBdIbeP/U=;
        b=NKj88+gfJyWph/IEct2yS3F5Uv3gG79rCaJBYj2Bc0RfGTw+4G0jki6W2RK6QBq0/4
         L+1E8FNJ/XBhPChznn7TTGY9JASb4g1a5TmOrc8rmhkXFIFhoFPkVT3T3pPZVun7xj8k
         fghQInsniWfeAdqVSIEysXAkm7BD2uEmqh7yS3L9otb/mVz93J3GxSyKsxyxU5yhEuj+
         83+UmOdCsUOlilbDTXi5BqM5TTazYvS523T2SCPR2wue5iOH5t2AuolrUbMzzHtfpm3l
         wYdp31vXe6YLpZ1fjAU+d+ToARbERvGBQuvpepuLvP+9gaOt9RVmqp5oNc+J+7vRSU3i
         zvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654816; x=1797259616;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D5B7rNJp1qgnrAiUIKsUtOqU9Qx3zNak1sBBdIbeP/U=;
        b=vY9kYYJjuV8b86G/HTK0BEpDSFo9FkS8J8BxZavFnFCp1JdHvy+1m8mWQ4VFpla06m
         E/6BfOauyQLsM/ajgKVlWMr8Ld5pEJKUsprCGskV0mE86/2Bup0wkBLkczn0dQYbXeUJ
         vfd2sGHf/PLZXk7N3n7ptncDmNMpSvXAh/527A/2je/tUO4HGvlOut1SQA1OXzQfg4SM
         iexWNrmgR5CaQtVDTce9ZbaRHmoDOjDkh2nezYd+vx2ZE6KC78T2p9f+5d3croaGytsM
         97ZmcONc6TQSEHjiQUo4x5KMENBnbRXZ8aPdbN9Qsj0Ph4hWzeo0sPCq7UwoR6v96hK7
         zmqg==
X-Forwarded-Encrypted: i=1; AL+hErGrU4Jb1QDXLERQyxgOjAk94UR8Y+WKCCpKA8FgACPdb3cFRfGS7SGHZRkrW+Tpj1SlLRNg9k+E@vger.kernel.org
X-Gm-Message-State: AB4q+uFPo1vQir/4sKSMxkNhaiPeJqEVYcnAkB9wu2k0ICjA9+VqJQ15
	MULomqa9Oxmc9OhIhEGUF4L92Dr9eZ5tW3ECkQksubPp7WL7mFllvyE3HKU0xj9dhADcF197Wmj
	yZezG9Vx1+AcU8RVmVlKIEOajvW2evNfUNnOI
X-Gm-Gg: AZFdTZe2QxwfrSr5HV0EPDg92UQzTkosAsIxtfkayAkX+us5nS9zT4cf5WV4OnkKFhF
	Xcsy2OIOEBzB2S80VfcYK+IrU4pWyXcJ6sR7JJC76w4EG6eDjqXu1nHn5rwyEYEyNJPRhDKtkzd
	kaWkIHybKBKqDRtXEBPfcAvuAVz1xuvEqeN+IifPEHWReu57Or74Y4YhUdOb8NN2iOuQExmgtZr
	Y3kwXyOLZBtwCJZEn/kev5bxdzXfBIRHNpwAL4/UtJ7hywzGIvZVwywqr5vCiaELQ44jMJ/HH68
	NyU9HHLfmudfEWdGTJRnOAgi3CD5i40kIYuvBlz6uHHk/ahw2P9TdQqN55RsBcpLW2q5vcROZpP
	Rqt1hhEZxgfJspNuNn8p5QaBTvHYM6Xm1D0sTyMHCmTACZmH4WBmMBqLOqhmrhwYO8vXMr2SDL6
	4cm32p14kvVFz7uoB1r9oP6DgWo2yU+6iNMz69aP6Oyw6c0LJL5B3349maDg==
X-Received: by 2002:a05:690e:47da:10b0:67c:8ea:be13 with SMTP id
 956f58d0204a3-67f6eca20afmr2880562d50.52.1796654816031; Mon, 07 Dec 2026
 06:46:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNC591KC2LXD.29NDLC15TCZKL@cepl.eu> <CAEjxPJ7+C6Bz4mMno0fVk86VC2464go_-gvhR9V87owfk5begw@mail.gmail.com>
 <DNDX2L5DEQLC.1RDLG10J9WJGK@cepl.eu> <DNE0JT74HVON.22EH58BTIE6MM@posteo.uk> <DNEB2VV6LN7X.1Y15J7DDHHMXG@cepl.eu>
In-Reply-To: <DNEB2VV6LN7X.1Y15J7DDHHMXG@cepl.eu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 09:46:44 -0500
X-Gm-Features: Aa3M54pGCOifOycK2ZxyxFcVIWxk4TjVT3eK66RMGDX_EFASYmq3Tq2C52QV_c8
Message-ID: <CAEjxPJ5-zQvNOceVrA0O3VZPObP8fimv3+PDuiHK6AuQcUJvKA@mail.gmail.com>
Subject: Re: alternative to audit2* and semanage without Python?
To: =?UTF-8?Q?Mat=C4=9Bj_Cepl?= <mcepl@cepl.eu>
Cc: Rahul Sandhu <nvraxn@posteo.uk>, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:01=E2=80=AFAM Mat=C4=9Bj Cepl <mcepl@cepl.eu> wrot=
e:
>
> On Sun Dec 6, 2026 at 11:46 PM CET, Rahul Sandhu wrote:
> > My biggest concern is with the potential for regressions, especially as
> > semodule is used in a lot of scripting, etc already.  I had a look at
> > the link you posted on the ML and to be honest I have serious quality
> > concerns.
>
> Concerning 100% compatibility, I completely agree with the
> point, and that was the reason why I was asking for alternative
> implementations of those utilities first. Stephen seemed to be OK
> with reimplementation, so I went ahead.
>
> > The diff overall is pretty huge (10,000 lines) and appears to be mostly
> > LLM generated.
>
> So far, it is 100% vibe-coded, yes. I plan to do much more
> testing and reviewing before I post it here.

Thanks!

> > It seems to be an LLM attempt to "reimplement" half of
> > python (more on this in a minute) instead of attempting to seriously
> > architect a new maintainable codebase.
>
> That's again back to the reimplementation/alternative debate. I
> was torturing Opus and Neon hard and long to persuade them to
> make it as compatible as possible, and it is all documented at
> https://github.com/openSUSE-Python/selinux/blob/go_rewrite/go/README.md
>
> So, yes, it for example, basically reimplements `argparse`,
> because it seems we haven=E2=80=99t found 100% equivalent of it in
> the Go-land. If I didn=E2=80=99t try that hard I would switch to some
> standard Golang standard command line arguments parser and be
> done with it.
>
> So, back to the original question: do you want reimplementation
> or do you want to kick me out and make me to have an alternative
> implementation?

To be clear, I am a SELinux userspace maintainer while Rahul is
currently just a contributor, so his opinions are just his own.
Technically, so are mine and other SELinux userspace maintainers are
free to disagree with me.
For an established user-visible interface like the semanage command
line, I think re-implementing makes sense but am open to the
alternative implementation approach if that ends up requiring
re-implementing substantial portions of Python.

> > Then, there's the problem of regressions in platform support.
> > Indeed, golang is less portable than Python, and we run the
> > risk of needing to drop support for platforms we currently
> > have no issues with... so that the python interpreter can be
> > avoided? I'm not really sure I see the upside.
>
> 5.1M instead of 250+M size, not pulling complete Python standard
> library with its many security issues (I know, I am a Python
> maintainer at SUSE), not enough?

As I said, I support providing reimplementations or alternative
implementations of the current python-only SELinux tooling in a
compiled language such as Go or Rust.

> > even using golang instead off C is frankly incredibly
> > questionable to me. Not that I'm married to C (indeed, a great
> > many critisms I'd levy on C are... very much applicable to
> > golang imho), but that we're adding in not only a _whole_ new
> > dependency for downstreams that risks dropping targets, we
> > _also_ now have a huge set of bindings to maintain.
>
> You propose to write a new end-user non-system code, where speed
> is not the highest concern, in C in this day and age? That sounds
> strange to me. Really?
>
> Yes, I was thinking about now so fashionable Rust, but I wanted
> to write it in a language which I have at least chance to
> theoretically understand.

I agree that we should write all new userspace components (and
reimplementations / alternative implementations) in a memory-safe
language like Go or Rust.
I too would find it easier to read Go but won't take a strong stance either=
 way.
