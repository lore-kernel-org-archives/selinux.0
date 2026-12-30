Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798661120;
	b=yqIi03upUAPQk8v881Q0Ou/i5S2IrnNI4R99YICvS4RUKApdeDffJsomo8XzfYCtjnSr
	 K8JMoLY7tNDZoKsVQTGvf7CB2woR0eMBlXlB+PbzFVqaZOTw8lUmz9pRlpVFWkNspwcL0
	 YKj7YHR3lE1EJdEfKTa0dYro7JAaE2k6G/J6XnMMVebbpa03uJ2+ddkyXwOGyC7bVq2Gq
	 rSJUFGrpQcQoj2QswBEnibIpYwfD/v0twNkTgA/HiOBUO/QDGMGjZt1iuBMAEADpgzttO
	 CKwhd5cD9qLva54ElT1hzIMCDVv0dGnJMuZNdlrRMeKxW54NXNiolY5Lxz+mlaPjgXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=/HGoh6DQndMkbtuky5flxYVDE2JOO2rErG9Q70s0MoI=;
	b=KdbnTCISPFB9FoBgjjeRMpnvU5Mynfs4MGkjk2ANPSEgCsb0C0cmW3luzhPF07RJdq40
	 3Rw2Ku5jvzkPiQ2T3k0Ft6GU6DY8Dy54yjpyoKM30HrZs8+2n/eixz8fSG9h8W0AHOUhX
	 tIs3HJCLcye5YdKzQtvgcBOq9iuu9icC2PMSAHfq7y1iju54JF3bL+jWhhsTKnYgNHNdh
	 kHSLZOYscjMUTVpYvpaaKlyLKDjbvPwuIzfvzeJQcprTxybCOYGUDkZxzZeSB9KYWvK0C
	 r4f8DSa5mY46lLTohw/iiGO7tlD2/8/6SwSSvhJN/Jp+e0z1UOi0Eg4uMnkg45Ver1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDekhI6s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3DA606A696
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 20:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3DA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDekhI6s
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b903d98bf6so73510997b3.0
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 12:05:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798661118; cv=none;
        d=google.com; s=arc-20260327;
        b=jOwyVGWVH7ET0i+OXpemWxt6FMAkw83v32vpCAh8M3U6MpDmztejvPLGNg5EKS4Frj
         SERlazqlYWT3GltjRzRql3iHCN6MrcEqHGWUZ8PCwaXo2bHVa0RWlAtkJ9AnPyxCS7ZB
         qZwU0pCKpRYkYzCs+8WIZFtnJdTuLxUH0i7s0eOBufG8DhvHYmRceQ2uEJPB3cxrVWaO
         3FxeL7T9x9OVAsNsgfqMVkNIV7BTvvUMusSfcx3EnthoXFs6Kczr13BKng8GyS+TYml1
         h67yCHDc26fBRIMI+dyfdPN26euo3OXEQNZxo4LrOt9W/PLNwOkbFcEHyoJQR3qgjMlS
         wCzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/HGoh6DQndMkbtuky5flxYVDE2JOO2rErG9Q70s0MoI=;
        fh=WA73V2RDXC1WyFD5+Yjs5WXoju83oIXLkDKipsNV1e0=;
        b=HNJqvj9VUlSWxG4ARHyDrEMGD8t9/7h3X2Z6+rSeHMegJO6OHreQsRfzlZv4+epBZv
         1dQuiPVdnWIt3OuOLVL2d5IeCm5YNj5xiOVnmd3fQDg2+1H1xlOXgNKMaRFIcPByyz2Y
         fFzfkR5hmUaqrzcYawR8hXWUEzUpIbwyVhlkK5ITXV3dWU29LkhldZw8JvBxzXE/weXT
         29jNJ7k0uDzG3tLUpg5mmIi+S+t7pcxmjabYTSGjWdZ3L1qi1pHti8XLk+lo2/EKoI/I
         /MUVyi03sRBYDH8fT6Eo0LyFWE5aKXn/yBDI7QDDdyvvqsc8aogGLhKWzflk5JXmi78y
         tyvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661118; x=1799265918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HGoh6DQndMkbtuky5flxYVDE2JOO2rErG9Q70s0MoI=;
        b=XDekhI6sEzQcsIzsizAk/+6E5PtVHPlGCkPHiLriSyfKVqVYmEXxznHz1VDRj+HJlr
         /nOImnJrykIArw55snTV4zYEVjh8cVMRaGKloZNjdX76MqaP/jxbdz22vsN+YGGJkoEH
         /s6/2hrSPimDWKn3Xx6JE76eG0uFQ/SZAlkMgCJA2duGQjgLah6Yi/vBbVvzpD7mE70E
         5V7EO5Pn26qCLoqsBAB2Cr6n/uBojam3/ejoTgjgHFkNXrpn1Y4WyfidCIdAqDIiU7U1
         bKJiQWxRFf3y9+IBwTp0FHdT0IFz/vBj20jdIn+FdABSIChH/2/cKyVHA18JwWR47mX+
         5cmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661118; x=1799265918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HGoh6DQndMkbtuky5flxYVDE2JOO2rErG9Q70s0MoI=;
        b=cWf3pzhrolrgjw9/VUcwJ7q2vrzsn6E55s1ZfzXL/Ma5+EafXFFEVn0uuelrurhHpu
         k0J1U0lncfkNpU+mnyEXknOYlxOTdSubiLAfO2Cf3IfFmASyOAinGAMIQylStPbQGv3D
         bleooq9vRDGzHi7/UNA8oa375SGNaqf6PL8ZgBX9BApfRJxf68NvcnuobNQ2W6QHkqIV
         03xB3bRg67Mhcjqx0Pc1POVyIvYt3TozUzLLgUcOZtpDxHIcqdQ1CG/vw0esWF2GdqJU
         oKLr/5p68gWGLHeh7dTjUWqrKs32XVEgmQmu5txGVd7Ydn3h29AQ0JT4Cb1aLGeQzP7l
         mbOA==
X-Gm-Message-State: AB4q+uGRPNsbcm95q5CKI9mkxPZV0gqB2dhjnmrf8WreJnuOuP/BhFSF
	14P8C6aznvnZZSXELymoK0IHmLk3piOWDzFSIku92W5JnvrGqn91ewvrof5X+zBOu3D11mecKxS
	q0dDU7zOTfue4B2EtWh26WOLEJyrWP7hC4cpv
X-Gm-Gg: AZFdTZeKB29hhTgLIEzdi0NRPpBFUfXt3N03LwRX74f2w/VyFk9uW0I5FXpylI+K+X+
	WFGQAuBW/KptSU5/SMjDH8XIRklkiCtTv1yoOwDHxQmS8wXrZOWmfmoahoCl1MIag2kT8NW0zDz
	a+EBZFBGI8p1CESBrvdR7F1MXVABqFIItjzoSdGZ97mXJwaMzskGYRlryHMFPUEr3/XrrUhf7aa
	jbqoLmgDLyifkjwm0GJzF2ANmWLD9X1e0qShf28cYMg3YLIaTeASHZ82jC4IEn3EMbsiHrXQQSy
	QZdiymxwzNnq5dI+hLrJd0RGOXwmWAG2GWg1WFEKCG3NBjeNsNnB7fKg+Rn8zfHu1SxSBcyWXJI
	2LfXQJRdRBG6OhQnxi3IdzwwSEU99zrGalns+hbN1XmeDO5ldv3bkDuQ3gw+ar6/ltQPGpSTN9+
	3r+aYaL8FPkXXL5zyRWaSPR9bYDFQdZIDpeYjTKVNmHrzjSk9Wp52T4KqOtGP4xbOjBXs0tv2Bp
	cwnYVvvLZfiwzIRMSARb1uWfQhGow==
X-Received: by 2002:a05:690c:1b:b0:8b4:cd96:e2cf with SMTP id
 00721157ae682-8b919248de4mr92737817b3.42.1798661118197; Wed, 30 Dec 2026
 12:05:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 30 Dec 2026 15:05:07 -0500
X-Gm-Features: Aa3M54qKU8q2dtuPagSzFMl9TzZlahhhoCMPddb4Y84XiiZpKt0_wkHBe52pey8
Message-ID: <CAEjxPJ7kpPkqioKDuhg8Rm1QV5V4FBzduBdcj_xDy0n9XGCXkg@mail.gmail.com>
Subject: Re: [PATCH 01/37] libselinux: do not abort at exit with two copies of
 the library loaded
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com, omosnacek@gmail.com, jason@perfinion.com, 
	jwcart2@gmail.com, cathy.hu@suse.com, Russell Coker <russell@coker.com.au>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 2:50=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> Since commit 4f00cb83682b ("libselinux: do not read a failed strdup()
> at start as SELinux disabled"), released in 3.12.2, set_selinuxmnt()
> stores a static buffer in selinux_mnt when the mount point is
> /sys/fs/selinux, and fini_selinuxmnt() frees selinux_mnt unless it
> points to that buffer.
>
> selinux_mnt is an exported variable.  A program that is linked with
> libselinux.a and also loads libselinux.so, as sefcontext_compile is,
> has two copies of the library and one selinux_mnt for both, but each
> copy has a static buffer of its own.  The constructor of the shared
> library stores its buffer, and the destructor of the copy in the
> program does not know it and passes it to free():
>
>   $ make -C libselinux
>   $ LD_LIBRARY_PATH=3Dlibselinux/src \
>         libselinux/utils/sefcontext_compile -o out file_contexts
>   free(): invalid size
>   Aborted
>
> The output file is complete by then, but the exit status is not 0, and
> libsemanage takes that as a failure to compile the file contexts.
>
> This happens when the calls inside libselinux.so are bound to its own
> functions, so that its constructor calls its own set_selinuxmnt(): with
> the default CFLAGS of libselinux/src/Makefile, which have
> -fno-semantic-interposition, or with -Wl,-Bsymbolic-functions in
> LDFLAGS.  A build from the top-level Makefile has neither; there the
> call goes to the copy in the program, which stores a buffer that it
> knows, and nothing shows.  A sefcontext_compile from an earlier release
> aborts in the same way with such a 3.12.2 libselinux.so, because its
> fini_selinuxmnt() frees whatever selinux_mnt holds.
>
> So selinux_mnt may only hold memory from malloc().  Copy every mount
> point with strdup() again and free it without a condition.
>
> This brings back what that commit was written for: if the strdup() in
> the constructor fails, selinux_mnt stays NULL and SELinux is taken to
> be disabled.  That needs another fix, one that does not change what
> selinux_mnt may point to.
>
> Replace the test of the static buffer by one that checks that what the
> constructor and set_selinuxmnt() store comes from strdup() and is
> freed once, by fini_selinuxmnt() and by a plain free() as the
> destructor of another copy calls it.
>
> Fixes: 4f00cb83682b ("libselinux: do not read a failed strdup() at start =
as SELinux disabled")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> patch 1 is unchanged but the original send was incomplete due to
> gmail restrictions. These patches are the fixes on top of 3.12.2
> which either fix regressions in 3.12.2, 3.12.1, or 3.12.

This series is merged and should be included by anyone packaging
3.12.2, or we could cut a 3.12.3 soon with any further fixups needed
by the distros.
