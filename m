Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796915960;
	b=05RulycwlX0X2TfvS7jWGJROgq3fWdl/L8w/7qOhZ3NNPBJ5bGGEKwYTnoX1yK/MVZST
	 wPWi+s1byUl0MxwrWKPs9NNt6p0l3sQUBkBFHue11ZPv7g22e6+WcUiv4lGnhLu1DXYUe
	 nobzqi/mw47Gb6H2hiJh210l0FB9zABBfhTkwIlRKFLhw0SvuQT8WXvgSOiwRVuC2NqRR
	 nGm+1R1UTekQBGT8zCYMaTv3EPertyjcQkcydHinoECtMgDImelsruiHWBFOIcFJCR0Nw
	 wLr0S4UAfI8zowd8uZyvXrYYPMfuZe3sAfAaC49wF0cSo+7XmFJ4mIXIgTyBPfziSbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=AbAcXgznsnKI2Ux4SXdqUOvGIrIim/kWfuYwo1sr4iU=;
	b=qjXFrw3dIahJzNXgnfj5t8BZ1rJnSYtAqZpNrXlMP2y2bRndUvWqoFJtpNOPBSBO2Wj6
	 3l4gWUqZQRMyv7uXTskHfqZCDk9N8qN9R8pF0LlPeitY4tgO64CtPl9V+1sQmOsRGoCja
	 iPUfR4GaGrMmhV9sxu/3XAHbE6xYITicr891PgHoYIp3wGyIkS6BLDNPPUN6wz6RFgpTk
	 3m7lZZ7nVQhIoqCcTOr/AGZTCMIZrJ9l2c49yVTmdl0CQks9d/vN3XIiL2p5yWDNdwQ4N
	 S0HMV+iAl1nucLqleL6Tzp03BGgKiAaDNj+dlhzQI9rZ2ixNzkBv9Qhj20o2ctlDiqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o20Rs1l6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D9E606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 15:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o20Rs1l6
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67c58f18765so489144d50.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 07:19:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796915959; cv=none;
        d=google.com; s=arc-20260327;
        b=QHYAu+UVJbUOceh/taAsltkCzm19FGo2vA1RU9yRvpdL6L7kcOVlizqqpXb3t6xx62
         p6eWSZMu0c2C/pAMR86zY6KY24HrXG4f+gqG/M5qvTEGYF9TUiCefgEmEURMrOBkuzbz
         2FzD4t+z5IcpoSXUgvUGeCwjGq/z/06xTJL3laGgglBJksNqi3VhLwfFAK8tAUWPC6r8
         jgb8LKhc6HDjmHRO8pWE7jPdxTt6tWegvitsGtCpaSukoOmMRMWLgBaF+TufHYkEw6N2
         41aMJrQ4bZcTSLF/n/KPSpo9rHBSbTFAldowmDhe/+VVpVIsgaavEyyJWZWbCm21ANWa
         sdEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AbAcXgznsnKI2Ux4SXdqUOvGIrIim/kWfuYwo1sr4iU=;
        fh=gF5Izt+qmn4TQbnQ6t1xMXpsLcUKXNRVc7EXqM2JYfQ=;
        b=PG/JAGZwHwUtW5SmQP0BmK5a05LcHDZOIxqnofq+0pZhg0rq95YA5Cw5azb3FtQCjR
         SkalW6fcPraiaEbzrFGWBB8MRIffBducfbtx6wn3SuFMBT8rYqpVE9qpWUCEtamslqb1
         iPEaWM6tOrDUIOys11r/K6Wm+bYPr6zXeyaP9c5iE5trRT6kMsZ7yBOxxfPIs64eDNe1
         lF3qGdooEj8A1K53kmPu0mbTVd0tVy2aqYYeWYnn77+PDun8P2CTCJdt5oQd7cqSYSLt
         gh4rUSltUupjXs7Xs9Jemm/FQhjVdXLHvbZYl4wKIwxzu7CWS059s2saxn/k3+gZgw5N
         +J1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915959; x=1797520759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AbAcXgznsnKI2Ux4SXdqUOvGIrIim/kWfuYwo1sr4iU=;
        b=o20Rs1l6YtFVWwBddUW+3VuDgDqKSuGf3BsF7G2aH99qDnaZBcMUo7ObbnRscVU2Js
         qX4h6tydI/U6uttccRjFRQPPECjnRz4afQ0Ypr70o03L6Ibspdj1acE3xh+j8lJ7rH/D
         oFux3efM7bhjwa8W28izcyfDHL+8vDFu8DP1yGU2X5voxO4G/29lq6vEbK0xFvrjOfqr
         x0eccEK9sGLCUE8Yjcz6nUK/6s+nJuCPZgIC406bgeB8Y03uJcZ5/+4LmISSURFzEwAw
         ZU4q31OZxwMaBwvXDb4VTFCfv6giXdGDeIcNBrvB6RHJjCQ3MgN1RiFAi9M1kxbT7fDY
         2kyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915959; x=1797520759;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AbAcXgznsnKI2Ux4SXdqUOvGIrIim/kWfuYwo1sr4iU=;
        b=bq6FhHu6Ypv08HFz1tcWYprG8WXiRVrlFg7of6dGsgLc+MS76kIz0PWnoqhAlZkjyk
         BP+2wfxvdqOHGG1kKEP8gkAKNnuireUKaHvRSrOK59hHFHw0K4udxS8Uv+tduKQJ0SGv
         aku6FTHded+HXuVvlkFmzRMLC+BIkKw4jZONbt+y1JNqBfTNi2EQRDIqzV1VwvwOwUUN
         06MDcAOv0XoiJ2mfAQSeLE18fZG/IlmpcxJa3pMMxoiaavClgCDv+UzFcX6ger0YpeEw
         Y3KZXYVwxdO0pVnQ/0MeHuGYDfDQYgsvZybri01BbMVkEq5TnaT4832dFkw/9/w6d7DU
         prfQ==
X-Gm-Message-State: APuU4Z8wr75v+rf5Hr+yI5m//Y1dhI5fSwfrGCTlx30Vr+cIilCqLlKw
	0o++w1Op9ejnWPxtbRsT4QrdbiYcWxMOOYhlPfbsYabkkFC+6gITfapqvBRWALRCEx0mBa1MPQe
	qvnb90i+3Dl35YnpdqVyAqCTPx8i7z4cVBZaFsvQ=
X-Gm-Gg: AZFdTZe9kffVxdqjtoX2a/6/UnizdzHS7Q6uyxfSRZW5bbeBRU6t5Psen/KnHRdE7Vg
	KScAw7MJ8jAo6sYmQKhsgeUqOI4UyHE7VRnPWOFohFnQhr/I96MjgAsZfPe/R8AetCRy3FehfD1
	0YcAQRC1FvuRQ3mq5uKpO36kire1RzCTcyWDEUmcIds/+SI88jlVGnf2nM4jh4V3JiLpjlN1dRD
	eM3RkkfFPAeQ3g9t3hb73z62AqK621vipBKfhJLo4AVV6UhcdTNZR4FWDiQJkrqOru1D2VQvXVy
	lp0RX9I0FGAW/ksBat9sYdWJ57wxYi5SrU/2uyTCnwsErey6nACQXilDII2C16OWKF9Kb2kcqx1
	zf8H8ukzbOosnrvBzUnwsLNiIQRY65yfrgIs1bDEQ8982WD0OV6QjskvbF0TKgV4E8AGDTKPlxU
	S7dtNaQ8LP3yetI1RRv5Sc5hA0nMWDTd0KKKkxGjxxDPFvJqvtwxpVKYue8w==
X-Received: by 2002:a05:690e:13ca:b0:680:4819:bcf2 with SMTP id
 956f58d0204a3-6804819c969mr467091d50.98.1796915958511; Thu, 10 Dec 2026
 07:19:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203172115.9176-1-stephen.smalley.work@gmail.com> <20261210033158.31371-1-abjoshi@redhat.com>
In-Reply-To: <20261210033158.31371-1-abjoshi@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 10 Dec 2026 10:19:07 -0500
X-Gm-Features: Aa3M54pIAGoPH4Apofxa8zsYFIs1NQG1XAXV7ECa8UDrvV8712znomij9ihjQpU
Message-ID: <CAEjxPJ65PQL1h_UC78THorJMb7+j7+AHW1tDqtM2dLOb7KGkEQ@mail.gmail.com>
Subject: Re: [PATCH userspace v2] policycoreutils: honor fixfiles_exclude_dirs
 for fixfiles -N and -B
To: Abhijeet Joshi <abjoshi@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Abhijeet Joshi <abjoshi@redhat.com>=
 wrote:
>
> restore() returns through newer() before EXCLUDEDIRS is set, so
> fixfiles -N and fixfiles -B walk and relabel directories listed in
> /etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
> directories in find, and pass them to restorecon with -e.
>
> Quote the timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and
> the unquoted value was split across find and restorecon.
>
> Keep the validated paths in an array and build the restorecon -e
> arguments from that array. Escape find -path metacharacters, drop one
> trailing slash while preserving /, and skip a mount root that is equal
> to or below an excluded directory. Call exclude_dirs_from_relabelling
> directly so the array is not discarded by a command substitution.
>
> Resolves: https://redhat.atlassian.net/browse/RHEL-279400
>
> Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>
> ---
> v2:
> - Keep validated fixfiles_exclude_dirs entries in an array and build
>   the restorecon -e arguments from that array.
> - Escape find -path metacharacters so private[1] does not match private1.
> - Drop one trailing slash, preserving /.
> - Skip a mount root that is equal to or below an excluded directory.
> - Call exclude_dirs_from_relabelling directly so the array is not lost
>   in a command-substitution subshell.
>
>
>
>  policycoreutils/scripts/fixfiles | 80 ++++++++++++++++++++++++++++----
>  1 file changed, 71 insertions(+), 9 deletions(-)
>
> diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/f=
ixfiles
> index d6ce37aa..39b3b3af 100755
> --- a/policycoreutils/scripts/fixfiles
> +++ b/policycoreutils/scripts/fixfiles
> @@ -78,20 +78,31 @@ selinux_resolve() {
>  }
>
>  exclude_dirs_from_relabelling() {
> -    local f
> +    local f i
> +    EXCLUDE_PATHS=3D()
>      exclude_from_relabelling=3D
> -    f=3D$(selinux_resolve fixfiles_exclude_dirs) || return 0
> +    f=3D$(selinux_resolve fixfiles_exclude_dirs) || {
> +       EXCLUDEDIRS=3D
> +       return 0
> +    }
>      while read -r i || [ -n "$i" ]
>      do
>         # skip blank line and comment
>         # skip not absolute path
>         # skip not directory
> +       # drop one trailing slash; "/" alone must stay "/"
>         [ -z "${i}" ] && continue
>         [[ "${i}" =3D~ ^[[:blank:]]*# ]] && continue
>         [[ ! "${i}" =3D~ ^/.* ]] && continue
> +       i=3D"${i%/}"
> +       [ -z "$i" ] && i=3D/
>         [[ ! -d "${i}" ]] && continue
> +       EXCLUDE_PATHS+=3D("$i")
>         exclude_from_relabelling=3D"$exclude_from_relabelling -e $i"

This changes ordinary `fixfiles restore DIR`, not just -N/-B. Consider
a tree with a directory `private[1]/`, a file inside it, and a regular
file `private1` alongside it. The config contains the absolute
directory name with its trailing slash. Main passes  `-e
.../private[1]/`: the regular sibling cannot match a shell glob ending
in `/`, so bash leaves the pattern alone. On v2 the legacy unquoted
${EXCLUDEDIRS} expands the stripped pattern to `-e.../private1`. The
file in the excluded directory is then relabeled.

Please leave the original spelling in the legacy scalar. For the new
array, normalize a separate copy with e.g.

    while [[ $p !=3D / && $p =3D=3D */ ]]; do p=3D${p%}; done

Removing only one slash also misses `.../private//` in find and at a
nested mount start.
In particular `///` will end up passing -e // which will end up
wrongly relabeling.

> @@ -167,16 +188,55 @@ filesystems_to_relabel() {
>      echo "${result# }"
>  }
>
> +#
> +# Escape find -path metacharacters so the exclude entry stays a literal =
path.
> +#
> +escape_find_path() {
> +       local p=3D$1
> +       p=3D${p//\\/\\\\}
> +       p=3D${p//\*/\\*}
> +       p=3D${p//\?/\\?}
> +       p=3D${p//\[/\\[}
> +       p=3D${p//\]/\\]}
> +       printf '%s' "$p"
> +}
> +
> +#
> +# True when this mount root is an exclude entry, or is already inside on=
e.
> +#
> +mount_excluded() {
> +       local m=3D$1 e
> +       for e in "${EXCLUDE_PATHS[@]}"; do
> +               if [ "$e" =3D / ] || [ "$m" =3D "$e" ] || [[ "$m" =3D=3D =
"$e"/* ]]; then
> +                       return 0
> +               fi
> +       done
> +       return 1
> +}
> +
>  #
>  # Find files newer then the passed in date and fix the label
>  #
>  newer() {
> -    DATE=3D$1
> -    shift
> -    LogReadOnly
> -    for m in `echo $FILESYSTEMSRW`; do
> -       find $m -mount -newermt $DATE -print0 2>/dev/null | ${RESTORECON}=
 ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} $* -i -0 -f -
> -    done;
> +       DATE=3D$1
> +       shift
> +       LogReadOnly
> +
> +       local -a prune=3D()
> +       local -a exclude_args=3D()
> +       local e m escaped
> +       for e in "${EXCLUDE_PATHS[@]}"; do
> +               escaped=3D$(escape_find_path "$e")
> +               prune+=3D(-path "$escaped" -prune -o)
> +               exclude_args+=3D(-e "$e")
> +       done
> +
> +       for m in ${FILESYSTEMSRW}; do
> +               mount_excluded "$m" && continue

With two mount starts, the second excluded, and an unavailable
file_contexts, your patched version will return 1 because its final
iteration will continue; keep a non-zero restorecon status across the
loop and return it after the walk or propagate failure immediately if
that is preferred. An all-excluded run with no failures should still
succeed.
