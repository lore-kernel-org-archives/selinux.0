Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540988;
	b=BORmyja91nOqgvPbA2EbpgpWbGfhzwEApMF1vpTJstZ96MFyRySBdhS0uRgKfxqRqTlw
	 aYAIkgRXU9T+jeBYHRO8tadU2ncq74GqMN9ByGtgFxTKMY4S1nXgq6/nxxzo6JDz1i8ZI
	 BcGe1MOXJr0NpZWbnl81gHbD/nCif4A+ph3oirhNzOE++BEi/Mp2MeVNRVtY4sshYd0LO
	 f6AOX5Wr5+tF6CLN3+CUuDep7Mj1vejZi19ZZOEPiE1e9QGd4P0tIlUs/wb/aaqRuX1XL
	 l+hLdyfWBpC2MqF0N3kXJhLjmAQjw5wl9/V0c9OsGrJvGsupLhk3+TOIeGvFVpOqYjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
	b=HfBt+foDOqMIcqcK4VUCvybqB+C1+8G2BJOA65AMelnsQZsk7Zo1j12xdYR/Xk/rDnl/
	 JxgulcS9+8K1+NH4E0KT48ql53Oct5+EGVQ5h3N6R1ngLM74lqk8GSr7xWt+V3uo/YIQ5
	 3wMGCtluytpvvHiGjABJZRQjq0DiCTiuHrpMUHnSfWfDTdBeS+s6fhCj7tqVtQyz2PnQA
	 WJYVlzZ0ApnfsXDVASvLPBxqEd/euNcZJhkAOvSFf7Bu4l4/fkOLkX1AB7QPWskhQjqbO
	 Zuv38OGUEPD3glI1LF+ojgWSm1YdnabPI6BPihzAuw5H3i0D104jVg6OKRo/sVMyTsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiVR3SFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03673606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03673606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiVR3SFw
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4ea3c5afaso8900677b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540987; cv=none;
        d=google.com; s=arc-20260327;
        b=BwosW3DCC0FmbVplhn3/i3/rU0pksbxMQaZu7QRFGdu3V4IDxGEXi/tM4oEw40tt8w
         cud8hkx3Gkn6rBpDnAmf7J4+XDCyFcDAe9omAOZfBCMssXS3wUZj6V8VtzyLx0/GDGsi
         GPSpb+oy4N3tSUB9qskEaPF2lxQE52GXukOR7WfAMhMmvbAeJL8ziz5mAD2N9mYUhvsQ
         r1idwniX5gHqryH35NO41oVqSVKRQ4YK6/wDtHiN+n7yvbu2VripyApj4aCCTqckNadZ
         VqpfYsJh2eR9367JD3kp/JjCUEBfe2lzu6YQ3iehKhpgPnwQHU8p7TbMbinSeWhGj9Cy
         7fPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        fh=TxaspmQVT/HjuWGWwpVRIKkuB2eN+g4WfWRrP1Bpu/I=;
        b=tDvLZbpFkiH9leVrsmvP8qLPUM8A8WThIogRfLW1p2JbnAj9Y2xMt17ZF1DvbDRO00
         4d3Ikx+xrpiu7uYdG5TN+izNFxlZChQLmvF98WiY6VWlrCjgiHjd6cwXbsyvyKLfevaO
         uz8JRvbqk9JYck3zXDb2jo1htymr9KSIDrUTndJqmu60ZWDDCO7gy+RNKE5E3EOCHJ+z
         1QT6OnO3DQjPj8mmnVk2V6fgLUB9e7+YWEGwy8yY+WDQUG38fMNNlT3tSCVEd7yYnzFQ
         JBICRp0ne2Nuqs+Pa2bhHfOTko8QqDTg1hqhgDqvwC4hH4VYO885/Ty7pYDQFLmDfVv6
         kR2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540987; x=1798145787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        b=GiVR3SFw8wcVlRGQDNlFrmR4+DzDj88zYGU2i4p0KLilW/nCiDyHVQMkeR65yl/sjr
         4VYU+Yf6Ct0D2kVcG0TU4vhdTg4pfwYYBtqY5doTh4tHQj1+QppC9rDj3tX+F4GQ3Heg
         3MfdKCiUc3/1az2u880k+f68xA7D7K7ST7Y2JBcXryngD8zd5tl0/V0o46XX7JQq+2Y3
         XzxiQIFbmKfupT00XYC37UWr1Vor7SIuV4PgEOfHIKi0t1xY1QdNCkCV5E/D+ibHUSxv
         URf/OK3M7JYu8JQaJPP88hhZVU9T6v8WCYAq2nXqowOP+8eAccPWhkKmQq8BHOFQYlMm
         xmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540987; x=1798145787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        b=iXCCIzht+u57hpoTmoRTO6GdEFKpIpkT0x1ZHo7PE7ldWWsLLTmswcGxvlU6JiSG/h
         cp51rmrp17qBdfhRz9DXPb0d8KeZj9rbXxHMq/jg4qrpBNXAIdoY7CZFd2l0tp4Yhidj
         kanqa+V9kAQeOIxNbes3+zOsNhVdaVlr2Nx94QmZSPfYgr+s1MTEpHsO3KbVlYwvib/W
         uPhQW3XRjH5d0SN5Y7ZQuMELV/6pSpKwylCMlogYTRID7jwK0gkRFNbUk5IuCfkOmHqT
         CAYSVblrN/wwJJ5czvciW6IenFiW6YnmsnIkr807UV0vIu4hg3jx0pItHoDw6Mku/d7c
         Hmsw==
X-Forwarded-Encrypted: i=1; AL+hErFCrlWm7OebGI1CpPnmcAwYawfhLxNnB8ZrQj+yF0BXVDMyYDhrul0PO5qSRRoRpH3lTVS5iRYl@vger.kernel.org
X-Gm-Message-State: AB4q+uEo8L5AH5Kyhwis38PYILR7cWuPACL44Hdsp9iyvtusiTURT8Gk
	j1vyzCU7VkdIDlcrmL6QnKTO/wVhviJYCmqTkqRdfwF2QdOE953GHGyio7+d2ABD+0GJngecBik
	E27/pLZsrxriDcMfxK8jncwJL2+pzi/E=
X-Gm-Gg: AZFdTZc6kk+Vvloh3egUNlpVMEJjBluymp/NB7qoaTp4HWjgJbpG3Lb2pCcZWAZT7Vw
	bOQ8RP/yTwvypFczPlgIxuYtJmuSW7BTRC06VPLGw3swhh5HcRrWwdY/89Y60pvZ4eZsz9W6nhD
	vaitzDAuZ1zx4mdZxhUCUDR6cCv6ZoaZ+jupkbXT/WExX5pI5oAJ7uZw/uTYP7fnrITSGPHnQvB
	AyunWK21GdgXkkT2u9lvoFC0sSNrIdKRtdomRRUVibsVKugIUi2/CkcbHMnoui1Vmr/t/mFYzSS
	oVFF0kUrLiGypEefwr+U0VqhM00XxAgs/hSoU6bxuaVLmpWAksDj8dUlXsW2ZFo7VSxH/FpXG+z
	1O1ajMCPA1WX+J9hD4VmDk0FerhvEtXGuRGYseVFF4k/H0xmZRahhqo4mlF/WbPpU/LDrMkc7OD
	F/0qZi3Q3up7M4+5NoSFqJzoYmvr7wjHSCd1RpCnw1dcCU+x+ylUHeH10XpdlKu27olA8nOqrA6
	byxcaUS
X-Received: by 2002:a05:690c:e29b:10b0:8b4:f326:c4de with SMTP id
 00721157ae682-8b7d8a1ff40mr8063777b3.87.1797540987021; Thu, 17 Dec 2026
 12:56:27 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797409533.git.jirislaby@kernel.org> <80b46b5ea00ce2037d77b40ee2e355d3247caf0c.1797409533.git.jirislaby@kernel.org>
In-Reply-To: <80b46b5ea00ce2037d77b40ee2e355d3247caf0c.1797409533.git.jirislaby@kernel.org>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:56:15 -0500
X-Gm-Features: Aa3M54rTZPw0InfuBh9eM-zOZbK3J6NYzuG1b0hY3IVMqsiRHkpe6VrdSznIziY
Message-ID: <CAEjxPJ6j-tCHoqa-4CH4hvT-ruWn4KJHTtHtJLZdHnXHm6WzVA@mail.gmail.com>
Subject: Re: [PATCH 04/19] selinux: use guard()s in flush_unauthorized_files()
To: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Cc: gregkh@linuxfoundation.org, linux-serial@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:27=E2=80=AFAM Jiri Slaby (SUSE) <jirislaby@kernel=
.org> wrote:
>
> Use scoped_guard(tty_current) and guard(spinlock) in
> flush_unauthorized_files() instead of get_current_tty()/tty_kref_put()
> and explicit spin_lock()/spin_unlock(). This simplifies the code by
> dropping the explicit unlock and put and one level of indentation, as
> the !list_empty() block becomes an early break.
>
> no_tty() is still called only after both the lock and the tty reference
> are dropped. drop_tty is converted to bool and the comment is
> reformatted to the usual kernel style while at it.
>
> Assisted-by: LLM

checkpatch.pl didn't like the above.

> Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

Would have been easier to read with the entire series sent to us, not
just the SELinux one.
A couple of nits below, but otherwise:
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Cc: "Ondrej Mosn=C3=A1=C4=8Dek" <omosnacek@gmail.com>
> ---
> Cc: selinux@vger.kernel.org
> ---
>  security/selinux/hooks.c | 43 ++++++++++++++++++++--------------------
>  1 file changed, 22 insertions(+), 21 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index eb948a11a743..3262301b5a74 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2542,30 +2542,31 @@ static inline void flush_unauthorized_files(const=
 struct cred *cred,
>                                             struct files_struct *files)
>  {
>         struct file *file, *devnull =3D NULL;
> -       struct tty_struct *tty;
> -       int drop_tty =3D 0;
> +       bool drop_tty =3D false;
>         unsigned n;
>
> -       tty =3D get_current_tty();
> -       if (tty) {
> -               spin_lock(&tty->files_lock);
> -               if (!list_empty(&tty->tty_files)) {
> -                       struct tty_file_private *file_priv;
> -
> -                       /* Revalidate access to controlling tty.
> -                          Use file_path_has_perm on the tty path directl=
y
> -                          rather than using file_has_perm, as this parti=
cular
> -                          open file may belong to another process and we=
 are
> -                          only interested in the inode-based check here.=
 */
> -                       file_priv =3D list_first_entry(&tty->tty_files,
> -                                               struct tty_file_private, =
list);
> -                       file =3D file_priv->file;
> -                       if (file_path_has_perm(cred, file, FILE__READ | F=
ILE__WRITE))
> -                               drop_tty =3D 1;
> -               }
> -               spin_unlock(&tty->files_lock);
> -               tty_kref_put(tty);
> +       scoped_guard(tty_current) {
> +               struct tty_struct *tty =3D scoped_current_tty();
> +
> +               guard(spinlock)(&tty->files_lock);
> +
> +               if (list_empty(&tty->tty_files))
> +                       break;
> +
> +               struct tty_file_private *file_priv;

nit: Not sure why this isn't up with the tty declaration.

> +
> +               /*
> +                * Revalidate access to controlling tty.
> +                * Use file_path_has_perm on the tty path directly rather=
 than using
> +                * file_has_perm, as this particular open file may belong=
 to another process
> +                * and we are only interested in the inode-based check he=
re.
> +                */
> +               file_priv =3D list_first_entry(&tty->tty_files, struct tt=
y_file_private, list);

nit: This line and two of the comment lines go over 80 columns.

> +               file =3D file_priv->file;
> +               if (file_path_has_perm(cred, file, FILE__READ | FILE__WRI=
TE))
> +                       drop_tty =3D true;
>         }
> +
>         /* Reset controlling tty. */
>         if (drop_tty)
>                 no_tty();
> --
> 2.56.1
>
