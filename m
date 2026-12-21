Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797865503;
	b=U0PuiopIO8eRNKb+ZSz8vnM98J3n5ngDSlyyrU1VygE/a2g3A5VNqBLKx0MamDIvomWV
	 kGhzr6AmoTEAxg2aFTUSl7AeGOTrHHtXHEcutHw1euVONT5e5wnV0m0Uvaae4adRUuHkB
	 bskDGXQCeaJfpYz9/pkJDxxny/UQNqFSKgO+XntI1GGmWJ28VqrnopkFenBrDTanAo3Al
	 Pvv5ixsgFKzKaO1rUPVANYPAviS2NvZADz27+9KZoqtqE4/Z9JQXzYAo6z1doOc5uu2Ag
	 yw1puBqh8Kgp+KMWzYlxGPEL7R/xb+alWvANMCWe+4YFYPZ4R0QvFJNW7s+kPTwT6Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aflSAJeKtrphFC8dDweJJK8PmO68ALGN1tWIxBmL404=;
	b=oW96cMsvsxJxqtDI6OjIDwrhO0p7KozWIi0mGhVURwPvNizalOb9YMIaA4D0HY8h5ooW
	 kfyAf89WkGa0ysQ9JGwyIjyEkCv7akVSiebcwlkOUQxc+WT5UQSRpP8hMLObpe/f7pc82
	 uwfJ7lE0+hRSPPfQCDjxI7bYW6CvExSVYIW6KOkpVTSJlxpVxmAgDIbpwFtEJe3WpeNM0
	 nDF++IO7ik4gA5NeOH3Vct1fnkxMlagd63tz5DEeMrAqZ6kRr3piSEej1uBmvVeDRPR5H
	 AbVTREWsI1yANaWKhhMfey3kjX4RLTJwnjXO4crOpDDT4oV+oMgJACX8R5ejxSdgc3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEO2LMt4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11824606A31A
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 15:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11824606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEO2LMt4
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5c0d8a835so39309857b3.2
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 07:05:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797865502; cv=none;
        d=google.com; s=arc-20260327;
        b=E++zhbRzIe2sNmns0fPOFz0YpHI3VNcRW/ixUf74aIBVBn1IELOqgJXLY7WUuUt4/J
         gi4jEAAf490380XIu6ri6zYYqBoz0y3D0yv1RQ5OUq+n7svCJHBbuFqXGeaeeZFHuwS7
         QNza4AGlPVvOmOARa2vNupFVgZcyXkJTSVXvtgb9oVmCB3IfJ7a/SwG5OWXKUOjcDd70
         EwIYSzbkZFXAiF5eZyulG/dVz4wN0+gt4Ax032i6Z4q0FJ3yYtyp10nwlAH2HBcrLRic
         mSWM7vv4FKP+SOHQ3z7Y3JDSnvKvc29Q0/xZ+1vFaLTc79oj/9s0KdyjsjIVKfH766hm
         RueQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aflSAJeKtrphFC8dDweJJK8PmO68ALGN1tWIxBmL404=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=WzBzGYTDo4HDrS7CX3XBHNutrA50sK1kbwsOlvHh1KZeyyvYFMQyU0kNEtoNFEIBXg
         CRx+2dtyONDhBg9gBbcCyFa4LJT01+3/l6XGDDoSOgKldEB7nazIAA+6vv/g1z/u7W+Q
         l8Hsx6NEdrV6KDro28XqMBn8j8QpT3eKnQ0FviJ8g98YEPS56zeJ3Ba7/JVqgDm3AXqR
         yvF9xEeze4Spm6SS+tBLAMSX4HsuvglRNZ/G869JBj6wYwqx85R+7a9aiXg5Dlxx430F
         x0TaqIZqPRY8Ov7PvDBQiNJZwWhPR/4b6xBOrFv0vFk8jYL7fCkwaIqb94rIyW3VXet/
         u0jQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865502; x=1798470302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aflSAJeKtrphFC8dDweJJK8PmO68ALGN1tWIxBmL404=;
        b=XEO2LMt4UpCo8nkzNECUfs0brqA5MAvkF3uHm5+0mdku2Tkyg+5lsNwETTDWmRCrPJ
         Z8KAE/x9/c3JPIf0DeTx8uGaGh93CMd/nxz9rW3QkYj5t2m/U64oF/txYr6MaEHqtqkG
         mo159q11c8Ykf587DYKYjoVEy25L/eSUB+UYEpRZPmHMoDjW23Ty+MZWVOanNdTUAtck
         EZTD6dQUif1xcSSJg1f19jFvCbO5nicRbHDbqOfLwnsDF3j00nq1DVCO9DRoP3wEnH9T
         AY6yyPcTse9mNnJd4MSlxkwTqmd0jCRBk92YtQBucuzZU4qyYlvb7lOT8O5xDpSoPITg
         sZlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865502; x=1798470302;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aflSAJeKtrphFC8dDweJJK8PmO68ALGN1tWIxBmL404=;
        b=mw6iyB8MOVPebDza4AZE+lXMFKH3d8Jdu25Fv1XPoSnUT1n3MjaeAjZ/iz6mOI12vf
         b4o1aTkUptke88oHYWi+7i3s6465dh4eqG790R1mk+ThUEOnZwFHnWeNlafLZcEO3pK7
         IaHyJMNzIRw55/NVygRzfUzUxWOUCOV90C9haSgDkzgk1j3aatqhz+DUkHDN3UvO7ZaR
         Aq6eo4Ie9EydA9ytCEx//P1WrvhNsK+9G9oApNNJZfXuEFIoAC2/YhzSvy4YOzQZdXLx
         oFtPMxWmmprhkmMwV7xGKcJ5YNvSRhtYN4nJBqY7TL8ry/Ym0IOePqLqzI9OjZj91eub
         801w==
X-Gm-Message-State: AB4q+uHb8Vw1wjQjVw3moYp5TQXGk65bcWvVwZhsbw+jv/zobn2lQOXc
	yEKK/4R0rAMD78gU+Qs8pbkcpVexj2ZA3AF1ZEThDuVqq6EiXVL7jlv3GJWycyU/LjOgw0SSBNr
	swwekEvon59++OOBnKHwpT91zmauhNH44AxU2o14=
X-Gm-Gg: AZFdTZeuVrvxW/sxxG2lxTl54grGnj+YXf6p1sa2ldsTPCLHygI9TulfUTlOQP2419D
	nTQUeoA23fJZHZvl9nwoPWVBQDwpwiTcMfHrfIqAG2WveJEjnq/zKeeF2GR+4+trdnhrXYKIHDw
	eOWNvi9gnTy0hyFumKZ2WA1rwxliwX7wwNVx9UPfI14CUOBtBqI6j3jxAnPq5a27gUKhbGHc5o1
	rwr9bAtFWEmGgnFNcXCAgHEl5p7pdUsmOVxkdx0t+Ib5y4UoxJNRz+qZ0/c3q0KGKL2zHBRrZ1a
	m9iNixSLaCdxR5KA6KxOQDZ74qBVXSDRhBwW7j6brWOx2KofiKqMIsw7gMvdOUhlQ7DRk6nw3/l
	iikuXrz3q4Ydm9KLKXBj23ewPRJHA3LN+95el5fugdwLqvD4EXT5jHUDnBc6abs19e0RBMBwjeM
	UN94VYX13M0TZmOAyLBhInPwcLzW64MI71YrQsmTr7wOeg5eHKW5higCTtfG4koF4ykvC2nMyRO
	anguyRh2kl7Nlm+wKkOKn6rkBv2IQ==
X-Received: by 2002:a05:690c:294:b0:8b9:4ad:635a with SMTP id
 00721157ae682-8b904ad6c1bmr9092267b3.10.1797865501415; Mon, 21 Dec 2026
 07:05:01 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219135130.46115-1-david@hardeman.nu> <20261219135130.46115-2-david@hardeman.nu>
In-Reply-To: <20261219135130.46115-2-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 21 Dec 2026 10:04:50 -0500
X-Gm-Features: Aa3M54orqroiql8qnmcO6lbJa6MvrHBjmv6HBxguM0oMCWblRKFBoulQvcdlq2s
Message-ID: <CAEjxPJ4csdh+mB-0vs=sjpLHczNKqSBdCwBkQiY8D4rboGDx8g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] libselinux: show progress percentage when
 relabeling a mount root
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:51=E2=80=AFAM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> selinux_restorecon() only shows a percentage with
> SELINUX_RESTORECON_PROGRESS for a mass relabel of "/"; otherwise it
> prints the number of files processed. fixfiles -M relabels each file
> system through a bind mount, so it never gets a percentage.
>
> When SELINUX_RESTORECON_XDEV is set and the walk starts at the root of
> a mount, estimate the total from the number of used inodes of that file
> system, and print the final "100.0%" line as for a mass relabel. setfiles
> always sets SELINUX_RESTORECON_XDEV, restorecon does with -x. The mount
> root check uses STATX_ATTR_MOUNT_ROOT where available, so a bind mount
> onto the same file system is recognized too.
>
> The estimate is too high if the mount is only a subtree of the file
> system (e.g. a bind mount of a subdirectory); the percentage then jumps
> to 100% at the end. File systems that do not report inode counts, such
> as btrfs, keep showing the number of files processed. Mass relabel
> handling, including the audit event, is unchanged.
>
> Signed-off-by: David H=C3=A4rdeman <david@hardeman.nu>
> ---

> diff --git a/libselinux/man/man3/selinux_restorecon.3 b/libselinux/man/ma=
n3/selinux_restorecon.3
> index bafa86a2..f698bb8b 100644
> --- a/libselinux/man/man3/selinux_restorecon.3
> +++ b/libselinux/man/man3/selinux_restorecon.3
> @@ -132,6 +132,14 @@ show progress by outputting the number of files in 1=
k blocks processed
>  to stdout. If the
>  .B SELINUX_RESTORECON_MASS_RELABEL
>  flag is also set then the approximate percentage complete will be shown.
> +The approximate percentage is also shown when
> +.B SELINUX_RESTORECON_XDEV
> +is set and
> +.I pathname
> +is the root of a mount, estimated from the number of used inodes of that
> +file system. The estimate is too high if the mount is only a subtree of =
the
> +file system (e.g. a bind mount of a subdirectory). File systems that do =
not
> +report inode counts (e.g. btrfs) keep showing the number of files.

The estimate can also be too low: restorecon_sb() counts names, not
inodes, so a tree with many hard links reaches 100% early and stays
there until the walk ends. And it is too high as well when directories
are excluded or names have no entry in file_contexts, since those are
not counted. I would not list all of this, but "is only an estimate,
e.g. too high if ..." would be closer than naming one case.

Not for this patch, and from reading the code only: with "/" among the
pathnames setfiles sets the mass relabel flag for all of them, so
"setfiles -p spec / /boot /home" (what fixfiles does without -M)
compares the count of each file system with the total of all of them.
The estimate added here would be the better one there as well, since
setfiles never leaves the file system.

> diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux=
_restorecon.c
> index 95b9f17e..d643c670 100644
> --- a/libselinux/src/selinux_restorecon.c
> +++ b/libselinux/src/selinux_restorecon.c
> @@ -1800,6 +1824,26 @@ static int selinux_restorecon_common(const char *p=
athname_orig,
>                 goto cleanup;
>         }
>
> +       /*
> +        * Show a percentage for a mass relabel, and also when the walk s=
tarts
> +        * at the root of a mount and stays on that file system (e.g. fix=
files
> +        * -M, which relabels each file system through a bind mount). The
> +        * total is then the number of used inodes of the file system, so=
 it is
> +        * only an estimate if the mount is a subtree of the file system =
(a bind
> +        * mount of a subdirectory). File systems that do not report inod=
e
> +        * counts keep showing the number of files processed.
> +        */
> +       progress_total =3D 0;
> +       if (state.flags.progress) {
> +               if (state.flags.mass_relabel)
> +                       progress_total =3D efile_count;
> +               else if (state.flags.set_xdev && state.sfsb.f_files > 0 &=
&
> +                        state.sfsb.f_files >=3D state.sfsb.f_ffree &&
> +                        is_mount_root(top_fd, &sb))
> +                       progress_total =3D
> +                               state.sfsb.f_files - state.sfsb.f_ffree;
> +       }

progress_total is only reset here, which is after the early return for
a call without SELINUX_RESTORECON_RECURSE, and that path calls
restorecon_sb() too. So such a call still sees the total of an earlier
recursive one. Nothing is printed for it today, because fc_count starts
again at 0 and a single file never reaches STAR_COUNT, but it would be
more robust to reset progress_total where fc_count is reset.

A pathname that is not a directory can be a mount root as well (a file
that is bind mounted). "setfiles -p spec FILE" for such a file now
prints "FILE 100.0%", where it printed nothing before. Checking
S_ISDIR(sb.st_mode) here would avoid that.

> @@ -1887,7 +1931,8 @@ static int selinux_restorecon_common(const char *pa=
thname_orig,
>         error =3D state.error;
>         skipped_errors =3D state.skipped_errors;
>
> -       if (state.flags.progress && state.flags.mass_relabel)
> +       if (state.flags.progress &&
> +           (state.flags.mass_relabel || progress_total > 0))
>                 fprintf(stdout, "\r%s 100.0%%\n", pathname);

With fixfiles -M the pathname is below the temporary directory, so the
line reads e.g. "/run/fixfiles.XXXXXXXXXX/home 100.0%". That is how the
other messages print pathnames under an alternate root too, and patch 2
names the real mount point just before it, so I am fine with it as it
is; printing the name without the alternate root would look nicer for
this case.

> diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setf=
iles/restorecon.8
> index 2dbbc6f3..29d02ecb 100644
> --- a/policycoreutils/setfiles/restorecon.8
> +++ b/policycoreutils/setfiles/restorecon.8
> @@ -140,7 +140,13 @@ Deprecated - This option is no longer supported.
>  .TP
>  .B \-p
>  show progress by printing the number of files in 1k blocks unless relabe=
ling the entire
> -OS, that will then show the approximate percentage complete. Note that t=
he
> +OS, that will then show the approximate percentage complete. With
> +.BR \-x ,
> +the approximate percentage is also shown when a
> +.I pathname
> +is the root of a mount, estimated from the number of used inodes of that=
 file
> +system (too high if the mount is only a subtree of the file system; file=
 systems
> +that do not report inode counts keep showing the number of files). Note =
that the

Similar comment as the earlier one about the estimates.

> diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfil=
es/setfiles.8
> index 09e3f5a5..737df54e 100644
> --- a/policycoreutils/setfiles/setfiles.8
> +++ b/policycoreutils/setfiles/setfiles.8
> @@ -141,7 +141,12 @@ Deprecated - This option is no longer supported.
>  .TP
>  .B \-p
>  show progress by printing the number of files in 1k blocks unless relabe=
ling the entire
> -OS, that will then show the approximate percentage complete. Note that t=
he
> +OS, that will then show the approximate percentage complete. The approxi=
mate
> +percentage is also shown when a
> +.I pathname
> +is the root of a mount, estimated from the number of used inodes of that=
 file
> +system (too high if the mount is only a subtree of the file system; file=
 systems
> +that do not report inode counts keep showing the number of files). Note =
that the

Ditto.
