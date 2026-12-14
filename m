Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273839;
	b=Fz+C3WOCCQ6BArk1QO593dSPN1IluR+NIGYIwFLgK3E/rpD7C5r2d2WtCfS32AcJurr9
	 R40l6RmF0QnRQ/CGyav1349ytoNvXidMsml2SC+w1b4EyFiGqnO/QgzYbD+PQElnlZTvv
	 h1TO30Y9zLazm64iB2P43W0MVQW12V8MnCfWqtGK5p/kWt23+ZsZozYSM08vjeMGYEStx
	 Mxq+Z+ooav4/a/XSzUgxkllkFTshs2iPyhYRn3mFzqRKz9+GjIhLXcrBt1mbLVkPswAZx
	 wg2+qU0bEAM/UEX6ue5qAX7cCu9IKdTq7kjCddL9jb7L0o9+bOSerWJP5oHSjAN1j4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aSvq0p0lj7z5WSJ2Qj9JKt7YlkcZMCmRR4orT3Qx6dA=;
	b=mlv12b4Tx0ylm4doX5+bfsu38YAJY5VOWmrPXwNFwt7mquX5a5EhBNdPeWqpSs5BOp6f
	 r304VXtD8Ekf0K5D1FNAAgnyZmu+wff/Cy/bcUjJdNj+juRszWqkSSnnS5sSjyOKJ3fCY
	 N6mKcPd8HY6rROOP0uFbC8TWqR90ivcKbwznDCHHgofQl/jLP4tK3b7CaytdX+fjOkB0s
	 nVIz1otCaWQEulDKlRlP6MbWo53BboKKntnLfCy+8b4Lu1sClIJsodFBcEq5akfBM33qe
	 G3pkpknte7ZNmJLd8THrAW3qfrKT1t5scS85xtSm/KEj6h6JPDauu/RylPzmad2xOQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J7z5vt/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13A8606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7z5vt/X
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7a47e4595so946887b3.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797273838; cv=none;
        d=google.com; s=arc-20260327;
        b=CjnLM5+pkU+bNeEfZHFWiHzLkoNrYYFGA1W37CPmPt0zH7eOhPs+PBZtUXm0Fer/A2
         YxV1Tf/405Y3rGEVKKeRkxD268bWZMZILeGGcIIQaVt0Fd+ZaskNPDJ+52dGL5xyd7kT
         8sU1Bs4VUkr9iJMZ9kDn0x/5jswWt7K46Q27Gnaoc6Wkhcucfo17uK4zLx0iWf9Cxbtx
         iqwsgTu0DoympwYTLwBsv/iQ8JTopXkXNXifWEe9z/DT9cdcyALXvbKoxf8UVo3xu/rL
         3726OSGNQqSEAf1WUD43Md4QCeqCx4/rpbMk0nK11pZDfLQWTwxahv41UDazPAGtl/Y6
         uy5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aSvq0p0lj7z5WSJ2Qj9JKt7YlkcZMCmRR4orT3Qx6dA=;
        fh=gF5Izt+qmn4TQbnQ6t1xMXpsLcUKXNRVc7EXqM2JYfQ=;
        b=hUgPYE0QPXmPaI89/kBYjxS9HuKSrPPPf4l5GEwr6TiHtM990LrVZC2NMMjvFkYp08
         uWG25gqQVCHZ0hmYdylRPzKrg2OzA7dUJKPukXKrfRK9V/v0bABrN6u6Szy/1sA6L0yG
         JFRQmqIWyjHy//LIzCqZmxnVnMSS+OgloW2d4web+6xTieHGuJcxt+tXEqXLVmWkNBI+
         RxXirDjccwmyNBgIv74GPAjtODJfLYgpSAbTv52QlJoQdQ2sMQSYoMgTMVomKvH1zU5U
         F2XVMgdKf3iJ2EI1PdBI626IECF7o5F2f2B8YaC6hfMHKt9LhtJuIf48fTm3MXb8MB8v
         YDzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797273838; x=1797878638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aSvq0p0lj7z5WSJ2Qj9JKt7YlkcZMCmRR4orT3Qx6dA=;
        b=J7z5vt/XWOg9us9qBBAYYOi+7Q8GDRVfZ8dK/PA7kdeib7z+Xut52oXgGbO+gXPWnd
         yocR0ox5Rk6OyfnxZCjC9dzmyB9mOnibVNZAdkVbYNVU8mRn1+FJIs4rx1U6VH27Eyji
         ycgde9RunQ4rfadOB8Wn17cjywjsqORNIlowr18NE8OY0lrFPod4mgOZDi6ncuFWaL0r
         OTXPfAKfKXKUvayjSFx39J999CdDkTuutbmQ0nBgqoxUCHV529vuEI8idwH8hDljsbhA
         dj0NTCkvG0DnbyNadIJNyga2Nacrm+c4/J6ZpLgaWpMBWwQD3p1SwCxjNdhanrld5BCZ
         +V5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273838; x=1797878638;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aSvq0p0lj7z5WSJ2Qj9JKt7YlkcZMCmRR4orT3Qx6dA=;
        b=xZZNH11pnRFYA8O37Q24g/dwE1rj1fZ81pWK9KsV8K9uAimTaZqbWP/kukzbDmTroY
         Uh9Dgsrfg4ICeGheidE4x/K9OlbO87Sx9ApUNIsg/yjtJWqYF3nJE8WfvE6zDMsLsVBH
         6JYkbeAPDSRbqAhp/0r8vQO8NHVGKS3LLiMG3OpSfjnFVaT/AsGicc30VuqKMpZeCZs+
         77/0Qpr5uPtKeFAlP1hHMHWL5qV4yXE5wXXK2sW+TXHHbmnaEPaMkemp5dHgksLI7zOc
         z/6P79m2UUJAC8AmUOwsCRUAOLEL5Dao8bSbZmxrowO4tjZDHUfmF+sCg2YV9a22EEZ5
         +0IA==
X-Gm-Message-State: AB4q+uG2mjjO7JheVsnBKrtkOi+s2cgZO6QPZNHlQiLh7pKKBEGlUrEm
	MWs/b17l3Hd5bWhDGx7gkrKPSY6w0NlqqTZeUV9YIcRCnFyuEXzVcCeNhKF5rN5LnxvP34blFOK
	9ktu0Ao4DBKUl2muEl+5V+Z/aaUPIu/Z75mfaSzo=
X-Gm-Gg: AZFdTZeWI7vP2RsbIBeUlY7ov5QADlj/Ls7KscH2PyzzJ8xXbx97roqd5/CxluAqIXP
	wLD732A1VkLjHHGJfR+zqi+SONMH8fXZxIYJUHCresrlB+tgqqeLIvCbKPjTQL6DfWO40J1NXsH
	cONTT58y3p8ofH1zwWNjO/2JhTcyZ2epfLciVKUaXCRDuAJnfjAh2BEkQ5ZOsTrObHKuO+YdDnH
	eAwDnsLUfgHNYM/+b5yIGWKS2c2g5KgTWwqLmsfa4+szb2WwWlb31Syo8w3/w1FKcWaqVd7385G
	EnemY9+On7/U2ZYUXdYUuLNrxFZ53YylfutrNo7JBG8Nzp5R/i1PZpO0D33kR1JFElUer0/8RKg
	IMkdekiIWH/9b7mgRIxQgMkSahFmJ0zB+Ct+cT1ZAO+b7Z85apOzCTgSxXXjq5rAfg1RMs4BMsf
	sDXyfNC/3KEhPXClGK7d34l84rv5rTR8e9o0Y3n8nZcf0sk0sxcI3Mc7T5OyJ0dpoNw6I4wER2S
	fNrSu6S
X-Received: by 2002:a05:690c:6c90:b0:8b7:5558:1aa5 with SMTP id
 00721157ae682-8b7a0c1ee30mr4351247b3.17.1797273837915; Mon, 14 Dec 2026
 10:43:57 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211032737.54834-1-abjoshi@redhat.com> <20261214033913.96663-1-abjoshi@redhat.com>
In-Reply-To: <20261214033913.96663-1-abjoshi@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 13:43:47 -0500
X-Gm-Features: Aa3M54oJtf2KyCsrv4TQAhQvdKbN4SDSLmF6rRALWtPxjSDd9ylsbDUg7RLqG7w
Message-ID: <CAEjxPJ6egsWxGrvAk3zDgcySijUZ=6nf7qfSmKquFYTtGNd9Yg@mail.gmail.com>
Subject: Re: [PATCH userspace v4] policycoreutils: honor fixfiles_exclude_dirs
 for fixfiles -N and -B
To: Abhijeet Joshi <abjoshi@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:39=E2=80=AFPM Abhijeet Joshi <abjoshi@redhat.com=
> wrote:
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
> arguments from that array. Escape find -path metacharacters. Leave the
> original spelling in the legacy exclude string, and strip every trailing
> slash from the array copy while preserving /. Skip a mount root that is
> equal to or below an excluded directory. Call
> exclude_dirs_from_relabelling directly so the array is not discarded by
> a command substitution. Return the last non-zero restorecon status from
> newer(); an all-excluded walk still succeeds.
>
> Resolves: https://redhat.atlassian.net/browse/RHEL-279400
> Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>

This is merged with a clean-up on top:
https://lore.kernel.org/selinux/20261214171347.186076-1-stephen.smalley.wor=
k@gmail.com/T/#u

> ---
> v4:
> - Keep the summary as the subject. A blank line separates it from
>   the description.
>
> v3:
> - Leave the original exclude spelling, including a trailing slash, in
>   the legacy EXCLUDEDIRS string so private[1]/ does not expand to private=
1.
> - Normalize a separate array copy, removing every trailing slash while
>   preserving /.
> - Return the last non-zero restorecon status from newer(). An
>   all-excluded walk with no restorecon failure still exits 0.
>
>
>
>  policycoreutils/scripts/fixfiles | 96 +++++++++++++++++++++++++++++---
>  1 file changed, 87 insertions(+), 9 deletions(-)
>
> diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/f=
ixfiles
> index d6ce37aa..99aad234 100755
> --- a/policycoreutils/scripts/fixfiles
> +++ b/policycoreutils/scripts/fixfiles
> @@ -78,9 +78,13 @@ selinux_resolve() {
>  }
>
>  exclude_dirs_from_relabelling() {
> -    local f
> +    local f i p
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
> @@ -90,8 +94,21 @@ exclude_dirs_from_relabelling() {
>         [[ "${i}" =3D~ ^[[:blank:]]*# ]] && continue
>         [[ ! "${i}" =3D~ ^/.* ]] && continue
>         [[ ! -d "${i}" ]] && continue
> +       # Legacy callers expand this string unquoted. Keep the file's
> +       # spelling, including a trailing slash, so private[1]/ does not
> +       # match the sibling file private1.
>         exclude_from_relabelling=3D"$exclude_from_relabelling -e $i"
> +       # The array is quoted. Drop every trailing slash, but leave "/"
> +       # alone. One slash would turn /// into // and private// into priv=
ate/.
> +       p=3D$i
> +       while [[ $p !=3D / && $p =3D=3D */ ]]; do
> +               p=3D${p%/}
> +       done
> +       EXCLUDE_PATHS+=3D("$p")
>      done < "$f"
> +    # Callers that use command substitution only keep stdout. The -N/-B
> +    # path calls this function directly so the array survives.
> +    EXCLUDEDIRS=3D$exclude_from_relabelling
>      echo "$exclude_from_relabelling"
>  }
>
> @@ -141,6 +158,16 @@ for i in ${EXCLUDEDIRS//-e / }; do
>  done
>  }
>
> +#
> +# Log exclude paths without word-splitting or globbing the names.
> +#
> +LogExcludedPaths() {
> +       local e
> +       for e in "${EXCLUDE_PATHS[@]}"; do
> +               echo "skipping the directory $e"
> +       done
> +}
> +
>  #
>  # Drop mount points that are excluded, or that sit under an excluded
>  # directory, from the list printed and passed to setfiles.  -e is still
> @@ -167,16 +194,65 @@ filesystems_to_relabel() {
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
> +       local rc=3D0 status
> +       for e in "${EXCLUDE_PATHS[@]}"; do
> +               escaped=3D$(escape_find_path "$e")
> +               prune+=3D(-path "$escaped" -prune -o)
> +               exclude_args+=3D(-e "$e")
> +       done
> +
> +       for m in ${FILESYSTEMSRW}; do
> +               if mount_excluded "$m"; then
> +                       continue
> +               fi
> +               find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print=
0 \) 2>/dev/null | \
> +                       ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOS=
E} ${THREADS} \
> +                               "${exclude_args[@]}" "$@" -i -0 -f -
> +               # The pipeline status is find's. Remember restorecon's, i=
ncluding
> +               # when a later mount is skipped with continue.
> +               status=3D${PIPESTATUS[1]}
> +               if [ "$status" -ne 0 ]; then
> +                       rc=3D$status
> +               fi
> +       done
> +       return "$rc"
>  }
>
>  #
> @@ -258,7 +334,9 @@ shift
>
>  # [-B | -N time ]
>  if [ -n "$BOOTTIME" ]; then
> -       newer $BOOTTIME $*
> +       exclude_dirs_from_relabelling >/dev/null
> +       LogExcludedPaths
> +       newer "$BOOTTIME" "$@"
>         return
>  fi
>
> --
> 2.50.1 (Apple Git-155)
>
