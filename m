Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798032543;
	b=jNvUT69cbrroaS6Jw5qN+1rhiC9RarAygrQ3bGbPN3mZxkFTzhtlWHNTjB2UuNf7MBwU
	 WWg2REGF66VaumFrt8c/qPhXJxdkkQTZVEGHB4577YbS53dgOaC4xjmyLL0mIKZVC8wfJ
	 VoyKw4fWPMbcGEi8MFrz2g1NKzsYfYN5t0UrGJ/cmXTaC+jVEA5YZE9dsoyS1L5g0MrC+
	 EwUliXsyFee74Cdji1k3db1xeYKa332+detz84KRtWupvVWw449+h6eJZafhFZ41wgUlu
	 w1xm8hbIAXri4pyXNhvhOR8DNkMH0oFX9hbvy2fQEuzRlHPr24jHy9ScRRbxA2TE6XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gPIj/446tbImXu7P9lJ28Q7/1H9Lkz+pEAId/DPZ90Q=;
	b=0Tgi6iA8Pt3oS4KZpAu1KQhTwYuuhn1/0XB/O4E7JtFSqIilnXjpBAp0qqOl0m0gZxY2
	 JmknNkWvzPSyg5QXutCNDie++UOlWm0omaPiDNPnklFNEYYwIQZS+CuUV8oksJtpdDwbm
	 dNQ2WSGHwoDsjVXLBHpdnVCEaPGMGXNEDFP1EvYIl8qA6p4Ql8xcZnKCgAqfTj2jDHZKQ
	 berW9gItCd/zp8ur9+4tgSnfnCISJQPVPuTr+dt9B/HLpBwDCBZnyIzCR3jkJSQZDqwye
	 3oVB/vUVuBOqGrNkxS7sRg5wXmx0dTmG7xLZfrOS9k0Syh4/gRSlPJ0GZf1CeIlanTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePrh5+i9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB9E606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 13:29:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePrh5+i9
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681e5bf3614so1749577d50.2
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 05:29:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798032542; cv=none;
        d=google.com; s=arc-20260327;
        b=kfcXowzNs9Z1+TVqnjSmlh7TSqG7t2MwsXbMwkb8o1CuBDc8BcB2LFeaz079+5Mm5r
         Y2DkutzEoK7/LmpzDitvi3JANQldUdzZQ4hjR7rSUxk37ckZ5pxRALBvZ+RVgnzU7HOT
         8PpmF4AArs/dbMS5gPwZEB5H0Pf0Xh/NBLMLfYpwqXpwXjiWKzctzL76vba8Q+bgxApf
         qcCf8RYd8hpoyB44ZL00I70t65a8iZtK414w54UP1766sxbSnt18UYgpmg8dy5vIUzVv
         kBEtjkkTdyrVNwGHReqnhWkeLwnepTXjt5bUj3rTFTxXIxuupS5Qf65lCQ4LOZfPgNBh
         kZvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gPIj/446tbImXu7P9lJ28Q7/1H9Lkz+pEAId/DPZ90Q=;
        fh=0cf2GLi1RrNryc5KHNxV5T2cDZ0QErl1IU6O0365bis=;
        b=IHhfOOvUyFCbK7XQoJJHW1FtWTB/xM2cAjFfGz2cNQhbxMNewdD0JdK9J1SXtNkpiO
         M4EJxsvUKVdpGLN7DqhX0n0JmRwBFFtvUcCoTjmIfWz/xrXYkFoEWdItbHrbIKUYrxRw
         TqRowWTHz1xSLpHsz57+fz6vqjUuTVOHwBA7h3uKHPGLzLY2++UREZ9NdJpBJnmisrz0
         EYOvcli8K3/AALGsVD6Ed8sNhHz9d93l/SQPuFHcJ8UJCQ8uAP8yXo5q6FceGvY6KJut
         KPauDwK2goh0qgDhlnKQmeY6hPSVg9cBEFiTPykSNxqHlTKWiUNqmsG3t0xAO0D7tI4e
         8M9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032542; x=1798637342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gPIj/446tbImXu7P9lJ28Q7/1H9Lkz+pEAId/DPZ90Q=;
        b=ePrh5+i91jgybJl9DxQFTklMA+9QVBBuI4x9Iolq8BrtAWMwzHPuGMPQuh1LxtuUJ6
         /1NoazQfuE8oUH9XL4OWLLFXD3UAr/YYzkH7KBJE8c4kxWTuYkk7n/GtNhhjJqh4tUHw
         cQHN/mJI0YD6fLlKNJBKNrCb/YAEvhww/ayDzXLsoLl4q+TmG7QT5NxgeyutlbtMmoRi
         qj4CpxPGUfybpgRSqaVhm3aet8XYEtTG+QqCSueHj587QSYNMDEp32tOXx/exGK+MfhM
         y9ELMq8uViSoD21VVPoWdqNBzow93aU/kmZN944TXuMl0Ayg+WHxu/CcTNl1ndzRiRl4
         Td1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032542; x=1798637342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gPIj/446tbImXu7P9lJ28Q7/1H9Lkz+pEAId/DPZ90Q=;
        b=fRl60cUFirtC0vDFMMOa92jc/rn1laL3CnMeX8jytqMPEcWav+quM2EFmK+VPrk+lO
         5mLz+eM496bp0E6MMjjI+8xBC/9u426PBse4tktcLK4NRMwzHgJ3qXRx1HF7CMrfKCYN
         yzaIoOjTPRv9v+GGl1wG8avrcfkSSAptvt+oBHGDWvs8IUEVA2By3UjfO2t7llSF587E
         RiDme/hbRV2xdZSuBIHOhk+9hJjtcBd6z+VP1fm22R3E4TlB7g1Zq48JBLnFJytWTKVV
         3jJkU1j/6oweZd7XOdVsePadrz1hvIoWbzSq4lhq7yYFqDAddUs8dmixEcHFGCL1Q9NC
         tcnA==
X-Gm-Message-State: AB4q+uHRgwwaw/NgMzwbcc+tHbcNLkmzpDRrRUKfHQVsONHyiYPE6wjy
	rqciDogN7W3j6uI2Oii5a5Ap3MkN4dAdv6X1rcAoK/53Ee3VQmO54753YQWTsTi6qcKF5sW/0Rx
	RLoUxWvFJUuP7PD7a5+Pru+K9yVPUBjodcMr/fq0=
X-Gm-Gg: AZFdTZdx+R/kulwZ9uajDZV2ehu4rJ5DfNdLw+qi6NZTd7v1fD+G9FIPkCy4gHRc/Ss
	xfA+kwY6NBo4NXDB6xIO5PiXvKeLR0YLY5HKvOLVzkvp9Rxu6DZi2Fugbvwt3dHGW8ALFH/gEWR
	7VkVXcZvjuixm9YMclEgcjAHjlSAGxsZrVVlz3QPnOMsXXGtY2Iwsn/Tu9+3HJO5KeMtgB0RFcs
	7qrAJpmR/KOqxI3STJcTZRhw5RpP0J5dPq9noveyPJutWrIXAhibJ9a0aOD6hrw4Ezy0/ClIZG0
	8TP9LDpQdg0bxsRM/XOee4nVn/+9sCWMk87KMfdQ73sqE9noFDl8s7P+Vo9aDITqnIHS8c0TRmZ
	7+qj6g32YOON217KlRb7C9SiRSAyMl8L55fSEnBp9+FjETZ3LArb8yqw0IAkVJ4+ZlvaKsYGQz3
	K9GCi2aASz7V+YEdJWx5JToLNexHwWDa4A4kGp/JvZbSDyzC2267zxwdrLJiA+DzdrdElReiFa7
	Ta6LhQah0Q1fs+uWYszeY20sRXhNg==
X-Received: by 2002:a05:690c:6601:b0:8b7:35f2:4ea2 with SMTP id
 00721157ae682-8b91923feb5mr14245927b3.39.1798032541830; Wed, 23 Dec 2026
 05:29:01 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222191930.120121-1-david@hardeman.nu> <20261222191930.120121-4-david@hardeman.nu>
In-Reply-To: <20261222191930.120121-4-david@hardeman.nu>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 08:28:51 -0500
X-Gm-Features: Aa3M54pir1nJkvxahGXy0T0W7zriUeMb7NoJaGdMx1Xr741pAXBTpv7l531Nosg
Message-ID: <CAEjxPJ4iQnjscbBHo_Wf0Kd=v3HC1ZSuttPg06o9JYxnb_5RXw@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] libselinux: count each file system on its own in a
 mass relabel
To: =?UTF-8?Q?David_H=C3=A4rdeman?= <david@hardeman.nu>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 2:19=E2=80=AFPM David H=C3=A4rdeman <david@hardeman=
.nu> wrote:
>
> setfiles sets SELINUX_RESTORECON_MASS_RELABEL for all pathnames if one of
> them is "/", so in "setfiles -p spec / /boot /home", which fixfiles runs
> without -M, the progress of each file system is compared with the total o=
f
> all of them, and the percentage of each ends far below 100%.
>
> With SELINUX_RESTORECON_XDEV the walk doesn't leave the file system, so
> prefer the number of used inodes of that file system if pathname is the
> root of a mount. The total of all file systems is still used without
> SELINUX_RESTORECON_XDEV (e.g. "restorecon -R /"), and for file systems
> that do not report inode counts.

Thanks for doing this one as well. I see the same effect as in your
table, here with "setfiles -n -p spec / /mnt/a /mnt/b" in a chroot on three
tmpfs file systems (36k, 9k and 12k names). The last percentage before
the final 100.0% line:

            before   after
  /          26.2%   99.3%
  /mnt/a      6.0%   83.3%
  /mnt/b      8.2%   91.1%

It is the same with -T 0, and "fixfiles relabel" in such a chroot
(with a wrapper as /sbin/setfiles that adds -n) shows it too.
"restorecon -n -R -p /" is unchanged, as the message says, and
"restorecon -n -R -p -x /" goes from 23.9% to 90.8%. A pathname that
is not a mount root, as /data in "setfiles -n -p spec / /data", still
uses the total of all file systems.

One remark below but I'm happy to take this one as is:

> diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux=
_restorecon.c
> index 733976d4..633d06cd 100644
> --- a/libselinux/src/selinux_restorecon.c
> +++ b/libselinux/src/selinux_restorecon.c
> @@ -1826,24 +1826,24 @@ static int selinux_restorecon_common(const char *=
pathname_orig,
>         }
>
>         /*
> -        * Show a percentage for a mass relabel, and also when the walk s=
tarts
> -        * at the root of a mount and stays on that file system (e.g. fix=
files
> -        * -M, which relabels each file system through a bind mount). The
> -        * total is then the number of used inodes of the file system. Th=
at is
> +        * Show a percentage when the walk starts at the root of a mount =
and
> +        * stays on that file system (e.g. setfiles, also when fixfiles -=
M runs
> +        * it on a bind mount), and for a mass relabel. In the first case=
, the
> +        * total is the number of used inodes of the file system. That is
>          * only an estimate: too high if the mount is a subtree of the fi=
le
> -        * system or if files are skipped, too low with many hard links. =
File
> -        * systems that do not report inode counts keep showing the numbe=
r of
> -        * files processed.
> +        * system or if files are skipped, too low with many hard links.
> +        * Otherwise, a mass relabel uses the total of all file systems, =
and
> +        * anything else keeps showing the number of files processed.
>          */
>         if (state.flags.progress) {
> -               if (state.flags.mass_relabel)
> -                       progress_total =3D efile_count;
> -               else if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
> -                        state.sfsb.f_files > 0 &&
> -                        state.sfsb.f_files >=3D state.sfsb.f_ffree &&
> -                        is_mount_root(top_fd, &sb))
> +               if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
> +                   state.sfsb.f_files > 0 &&
> +                   state.sfsb.f_files >=3D state.sfsb.f_ffree &&
> +                   is_mount_root(top_fd, &sb))
>                         progress_total =3D
>                                 state.sfsb.f_files - state.sfsb.f_ffree;
> +               else if (state.flags.mass_relabel)
> +                       progress_total =3D efile_count;

A mount root whose file system reports no inode counts still gets
efile_count in a mass relabel. That file system adds nothing to
efile_count, so the total is then the sum of the other file systems,
which says nothing about this walk. I tried it with a root tmpfs
mounted with nr_inodes=3D0 (f_files is 0 there, as on btrfs) and the two
other file systems from above: the root has 36k names, the percentage
reaches 100.0% after 23k of them and stays there for the rest of the
walk. That is what main does too, so it is not new. I have no btrfs
system here to try; from the code, a btrfs root is measured against
the mounted file systems that do report counts, such as /boot and the
tmpfs mounts.

Since the walk cannot leave the file system in that case either, the
number of files would say more there:

                if (state.flags.set_xdev && S_ISDIR(sb.st_mode) &&
                    is_mount_root(top_fd, &sb)) {
                        if (state.sfsb.f_files > state.sfsb.f_ffree)
                                progress_total =3D
                                        state.sfsb.f_files - state.sfsb.f_f=
free;
                } else if (state.flags.mass_relabel) {
                        progress_total =3D efile_count;
                }

With that the root above shows "1k" to "35k" and then "/ 100.0%", and
the file systems that report inode counts show what they do with this
patch. The sentence that patch 1 adds to the man pages ("File systems
that do not report inode counts keep showing the number of files")
would then hold for a mass relabel as well. It changes what a mass
relabel of such a file system prints, though, so it can just as well
be a patch on top. I am fine with this one as it is.

Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
