Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797950126;
	b=fjALbK2WgDDzwS8C3N4UT7mWRmoUGOvToYjq8KCLdIle4ogq2DHBgX7MWU2cAHlMXOv+
	 IMpsAxj1ayNx3meZqAJPCokr0WX9nErL7jPlxK/KrSU7ZUJqUBzaJc1K72WW18yb6sPOJ
	 /PFtvXN/nfqO3dC8eajdLmLm3oHnBJCluGYY7JzgY0vHr9dNQMMmQTU1AHThdM2TFqOwg
	 TPg7OLr6zRmIKYAKfYWAKs1m7hUQ8ZcuUfTZmlOp/glTI9XgZpqNYV88trXjoCSnEnbWA
	 NKryWwC61D4aAFmqOzaSacM4I26EjRoJmGNzZTxSAoLYKvFHKwev3TrjaT37IxPwDIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I4sGN65c3jfv38aRdyhupPUQKQxzztsoKbSvWuMZiG0=;
	b=gPfywPmUyDwwb4ekA9kt5LMPjKtA6pUltDoa3lVbqoq3AZ3cA9a0JZoFv63nhqTaaIUT
	 0K+a4eGOjlgSOjOgcBl29g+n8lgjtdCBNu67Q6msXaebx+sUKEbJrAsA/lKxYNGWm6Nuu
	 COr2ftcopNm65B5t/bkPVYG8Mg4pvgh9Dp1H2IZfvV/xxNiUPqu7uThhuTUlfoPBtSNg0
	 7M0tkQ9/q7VMaqDYOOtpNvgseQdPK1w3c1LSMsls1qw1jReykwQemZHp1Br5vo0pUtxoE
	 KvFDH2nBa3y1fHFnAQjCe4dvIGXeMgLDuvEmD8607+rNV3xsQT/XkXtnvmLSuOE1GMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyxiVxZ6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5FB606A31A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 14:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HyxiVxZ6
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8fd3018cbso8047647b3.3
        for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 06:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797950125; cv=none;
        d=google.com; s=arc-20260327;
        b=ag0tNrHJUzvZsD5/9h2xbX1z8scCkLeIz7dWVkrSWRYPhVXD1e+6BF1dKrjsE39SIu
         BzIsHU7IWV+kgLwQUrKZj83tHnosVXIBM2QzXQL37CnTFzBYTvXcXpsdQumyCgWVMnhb
         /8GzuD/AgWRK29B5FGh1GdQnMuBCHwUbdn5bfHktulDYL3MQt9HA4RNyqdnPrUtDPef6
         vbe7u0FoQ2aFNA433Gjuuk6pes49sPOiTou7IblMwOMZ9pdCkO/IEWN6nUpQdlcbUiSF
         xiDQCr5Mphe4ldDp1TuPvOIccA7/cYFOj1f7CY5CQJfEOJuoEqI4JEhEDSLKcGLy5c0o
         r/Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4sGN65c3jfv38aRdyhupPUQKQxzztsoKbSvWuMZiG0=;
        fh=8UTe8aaXoMulMWhQ5IJNfPVhC5R8CDXWkorWGY9dqxI=;
        b=U1Q/bjGnM/HJNe1A2vvtMHcBZU4+fauEx7MHBTyqd7MilIQ9J6iqKxEwHaLDInKsVH
         eZdwgT3ndVcQVWnm+FlgZFlBHm8VeWBkZz4NjArFsCKMEO6GPepVDuRcDan9WiRBuLz1
         bQfjJRUDVnnjOHWxfUhM7E71B38K9IFvwu9bWmbsX1UxtmT0hqhPsBpfBL0lrhNLJfzT
         OUan/dTVwFWhj+ArprpjqrnRXO5un1HezlOyRa0lPdCqnmStbCxtqwUNF+wtVjssMBDA
         meQEXFDwpiLCnUu5FNe3OcEV2/lBJZN07K/+KSkwg6Jy4FJ9H0AIXUGc2HlYC4p2f+Iz
         HXaQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950125; x=1798554925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4sGN65c3jfv38aRdyhupPUQKQxzztsoKbSvWuMZiG0=;
        b=HyxiVxZ6XYsOGN0vGWe3/sN9E2PP+rAhZV0xGMoPP5c8hMCE4ScnhoLl9yFLdJNK6W
         ZJbNXE9qAXKSndT2uFFzsulTsRlSSjrx1+nQhW7WQxSZyqiC7UyW0Bo+fr96F81rehy1
         xN3s0ICssdJXmdtDOQ7StfXlRItSSY8RM4bdX6ML6yfG+i/DQZhi/XAMFxuHw9RgjEjE
         6y27jgU6b/TaJ30WyCrIDQvCHhC/00hNY6si9tEg1nsdoa5PQDeOHY20ZKXhM1ePVnRs
         XCmEVRUu7taEW8cGxcYEkmuGNbmWru/IIeT/UJXFjey/fsBQCVtn2D88PjFR4Sqn+gKu
         I5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950125; x=1798554925;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4sGN65c3jfv38aRdyhupPUQKQxzztsoKbSvWuMZiG0=;
        b=iactsPdxLVAfGlgQ71VbLqWov5K6JKNijntcC1r27D3Ye1FP7DMK3M3t8BZFh4JsOL
         kysDmw7qTJtTPi34lAAL8Wy/YN4+fOOPyagjY4d4JnJpuRGuoJ7KcPldj+PZka8Anpna
         08ZAw8M7EweTNChO6BZQCza4plMgIYtQBI88RHP94MhUrCa+zIDwdAMUp2aE40TOFGKl
         LRvLV3gJWOYB7qRZYUwuX+OvVbl1lolMkZb2SXD1Iqc2wsHI9ijn8M3f+uqQcjYH/8Ue
         vZHKeUdxwU8cjx7yz8pWffFiYlPmEFAkdVh7ZiJWFxReJ+DH58q6RRp+FZ5jdZ7TZxjr
         3jWQ==
X-Gm-Message-State: AB4q+uFrsiUcWWx1N1KFFOUcLNL04meERFKEP31hScUNSiXo5oTbfsoa
	c7BDYeAH06+cErtYR6xhPD+4eztRCi0zJUGJwRGxLWEemHxmlc8CZyWz1Zn5f2pcQ4Y6J5OZly0
	kbwxM+KASkcCD0fwlK0OR1JGKouNu7JFWci5yz00=
X-Gm-Gg: AZFdTZfHJvfV9ZXiPq1pW8S+PjX+wBYv4NMBSV6IuJZiY0jWqAYfKzvPM56xUF+Rl1t
	A0kd3ysgKKw8ks1YYXA4OeeagI8j2gdwTPwG44Q8zH4LYblDxydosPUd3VGPFbO6/KOSBSKrivq
	ZxTWWrWxwB9aU8HvVdstRQJVzU9SbwhBxuJqi9ibglHIae2RVhnnRtQEbnB2lZJrlAtSI0ZQ6p0
	Jg5EX3IjRshEwirKvsIcjcBrrcJhPKCvLe/nAQhJ8fmmfjniApG9i3Pr206heJjYRu1Bp9Z0uyt
	+ufe+a1zXILnGFQR/lflOHWGcm2ep/glm8WSkBnLv/LY5B+G1mgyf9F7xALmJux+8BEaWs7CO6j
	4iKN1QNGvV7ogHg3IwKRYRxD4YGmESZdH0Miy0XX2sy6bos2rVGOGUIfEyfu2kPHd4cB6VdVg4P
	MyGEOlp3Rd7SKl42rDMpNAU7qcIhRGuD7MaTiIq8Wf/OFnX6RWT2jbFVy2aJ8F00RPsMvFNE3yo
	/vcM0K9
X-Received: by 2002:a05:690c:a210:10b0:8b8:fbc1:cae with SMTP id
 00721157ae682-8b919326983mr5024147b3.37.1797950125125; Tue, 22 Dec 2026
 06:35:25 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222131357.1749274-1-cahu@suse.de>
In-Reply-To: <20261222131357.1749274-1-cahu@suse.de>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 22 Dec 2026 09:35:14 -0500
X-Gm-Features: Aa3M54qRq5sna6OSKR5VZn0w7PZ_C2Adu20qXgpaFqrwEpyPf83B4IjUqsTWThQ
Message-ID: <CAEjxPJ5T9QA836MR+rPUY2_rqd+oib-i2m5v+==rbGHNZix=xA@mail.gmail.com>
Subject: Re: [PATCH] python/semanage: reject an equivalence with a '*' that is
 not a whole component (bsc#1297098)
To: Cathy Hu <cahu@suse.de>
Cc: selinux@vger.kernel.org, selinux@suse.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 8:14=E2=80=AFAM Cathy Hu <cahu@suse.de> wrote:
>
> semanage fcontext -a -e accepts a regular expression as the source,
> e.g.
>
>     semanage fcontext -a -e /srv/x '/opt/selinux(/.*)?'
>
> and writes it to file_contexts.subs. Since libselinux and libsemanage
> support '*' as a whole-component wildcard in substitution sources, they
> reject such an entry and fail to load the file: the commit fails in
> genhomedircon, but the entry stays in file_contexts.subs, and from then
> on selabel_open() fails for every caller, so rpm aborts every
> transaction and restorecon and matchpathcon fail as well.

Thanks. I reproduced this with main in a private root (a small policy
and store in a user and mount namespace): the command fails in
genhomedircon and leaves the entry behind, and matchpathcon,
restorecon and selabel_lookup then fail in selabel_open(). With the
patch the command is refused and nothing is written.

One addition for the message: the commit only fails if genhomedircon
runs. With "disable-genhomedircon =3D true" in semanage.conf nothing in
the commit reads the file, so semanage exits with status 0 and
selabel_open() fails afterwards all the same. That is the worse case,
and it shows that the check is needed in semanage itself.

> Equivalences take paths, as semanage-fcontext(8) says. Reject a '*'
> that is not a whole path component, the only form of wildcard
> libselinux supports, before anything is written.

This stops new entries. An entry that is already in file_contexts.subs
is not covered: semanage has always accepted these, and before
3340da21a789 libselinux loaded such a line and compared it as a
literal prefix, so it never matched anything and nobody noticed. I
checked with libselinux built from the commit before that one: the
file above loads, and /opt/selinux/a is looked up without a
substitution. So a system that got such an entry at any time in the
past loses file labeling when it is updated to 3.12, without anybody
running semanage.

Do you know whether the entry in the bug report was added before or
after the update? On an affected system

    semanage fcontext -d '/opt/selinux(/.*)?'

removes the entry and things work again, with and without this patch
(it rewrites the file before libsemanage reads it).

>
> See bugreport: https://bugzilla.suse.com/show_bug.cgi?id=3D1297098
>
> Fixes: 3340da2 ("libselinux: allow a '*' wildcard in file_contexts.subs_d=
ist/.subs")

Please give 12 digits here: 3340da21a789.

> Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Cathy Hu <cahu@suse.de>
> ---
>  python/semanage/seobject.py | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
> index e56ac390..e0240d23 100644
> --- a/python/semanage/seobject.py
> +++ b/python/semanage/seobject.py
> @@ -2385,6 +2385,11 @@ class fcontextRecords(semanageRecords):
>          if substitute !=3D "/" and substitute[-1] =3D=3D "/":
>              raise ValueError(_("Substitute %s is not valid. Substitute i=
s not allowed to end with '/'") % substitute)
>
> +        # libselinux only supports '*' as a whole path component and
> +        # rejects file_contexts.subs otherwise, e.g. for a regular expre=
ssion
> +        if any("*" in c and c !=3D "*" for c in target.split("/")):
> +            raise ValueError(_("Target %s is not valid. '*' must be a wh=
ole path component, regular expressions are not supported") % target)
> +

The condition is the same as the one in libselinux. I ran both on
every source of up to eight characters out of '/', '*' and 'a' (9840
strings): they agree on all of them. A source like '/opt/ext/*' is
still accepted, and lookups below /opt/ext/NAME are then substituted
as selabel_file(5) describes.

Coming before the "already exists, modifying instead" branch, the
check also refuses -a for a bad entry that is already in the file,
which is right. modify_equal() needs no check of its own, since it
only takes sources that are in the file already, and semanage import
goes through add_equal().

A regular expression without a '*', e.g. '/opt/sel(/.+)?', is still
accepted and written. It loads and never matches, as before, and each
of those characters can be part of a real pathname, so I would leave
that as it is.

With the Fixes line changed:
Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
