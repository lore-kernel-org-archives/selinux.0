Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603295;
	b=p1K2YZdE8Df+sVfY716U2lPUmqOnaessvjffZG5pelL2YSenD0VH1z3TRfCn8uXxst6q
	 5QblwyeWqvxwBzyVy/WlrwEIxIHEog11iCDdy2PyeHNBrW9sXQ29d+3xlSXYp8WnpQZII
	 zkL2RULGs6CPC2RZiNvJowqkcs8Yh6XgkqCU4aZeCLDygVqt9x15q5H6Zj3DnBLV+0hLJ
	 pZGDGWC6KT2yjsd/PFBPEzyjaaqh1SRAAY1UjLwaMX3K1XFYZHjOeKYE4oYO8PKyXR+J7
	 Jcan1t/b8CXaLD4rlVayu4b6/6oDs6fsvza4fX22YAOu079YqSSNEfbVZx76x9UlzxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=41KIqN7uIP5mAaotRZBsD31mfDL92Nde9E9En2XBA8A=;
	b=OC5EqXfBRVF3Tw37PNxHFCy4hxE8Wg4MzNFZ2uxRW3H/qR9CWT2EXk4pWRzOwHCbH8SR
	 y0MGtKhwFanXfk9ifg1VHwFiVFO/wymW139te/yoqRZ5Nthk1/HFLTYOLoE59xrXJJIMz
	 0jHpU6hlDRAysnCT23KYuHgHOiv0V1R9YVqmLuQ2JB4QvV95ZbH6ttjp1BOC9Xz1nJNyl
	 /o1+GPfLfiAajPhapepxm+PsHAuxmz75cc5nkG3sPIW5J38BuMmPL9tARCY3hvplIGTl8
	 2SGG43Qq4hiUOXmsopjHJjpMJxY+a2tSu3uSsiaqaopGC6WklgHjMf1d7BYwsvAM06w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPS7Fbou;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAC0B606A32D
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 14:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAC0B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hPS7Fbou
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b51389f58cso19184637b3.3
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 06:14:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603294; cv=none;
        d=google.com; s=arc-20260327;
        b=F9w1oTBZQaUAj74Y1lvvYiUVAc2OBKTlAO5NKq9t9iAqpBmm7myjz5LLQ98qAPJtCy
         RlzPN8hNWBjf3EZy5oD5NUrdTRDsZrV6hr/FDzpzNpeXKabBWIDw1L+7j7vaIfJMvEjY
         F71XT3iQw6jMux3X/tCU47+RdGCwHhh55pQDaDvwQp4+b+ZBJ/q+97FesDjI9PJAeubz
         /pI/ksN2T6jgL4JNHTasOekqK3xMaJkqiuJFpUvDoeMsX6vK5F4VpVi643kk5vGf+9go
         YsBBG81Hav9Nfye/rR7b6Hr24M6UJUxVVq+QehRuwnw3JoBvz2K/psNYXDoX4P++VwTY
         SvHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=41KIqN7uIP5mAaotRZBsD31mfDL92Nde9E9En2XBA8A=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=iS5JZHuQLBv6Jx+wgpC4gznWKASXukS98QQXw/e3SA18aAvIBzbHek+qb/JICt6kXs
         kauGANB7WcMYjyItQURqCUijH0vJc1WGEzIa/cRzIByKZVDOin9VkM4iMJvDtihhkZYz
         PDLj7pE8+MS0dLr9j/O3wMjXB07IQx1V+hstcD84KCQ7t110ZtjiQdYIt9yhTDcd3NzO
         6UgwlWL6l7duF7Mji9tl2seye0OPil6221WeWvgRcK14QtPE5gkV8PMNTkGaaoD58ElO
         jM7gLumcTEHfbNFilsk1M/yZZvG2CR0Zy9UOhfDgLcLrcjMhk3pRGLLxZ2y1AEwTfW8+
         kOhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603294; x=1798208094; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=41KIqN7uIP5mAaotRZBsD31mfDL92Nde9E9En2XBA8A=;
        b=hPS7Fbouz6NhBzbLtLddV2AyuC/Ry5riswN53CusUVBitJ+/omylXE4oGxVALBAXNj
         xKL87mcwgOV2uxmtCxPVSK/JnZfzaFsRdbTfwwrEiQCNFx3ElG+GYqGrOKRUqYWKwCHy
         w1NQbaWy+qUyBp45JeWZODBNUpm+coohafagGENDFBHqAOWB5cVyhncvrMl3dsq9pDYq
         0PhipxIn1ccUDOxG/tC2udi5crUOQOB3TPpyyF38qVxzhdLbj12uWlhaIU4jZKtXSe5c
         Nxx1AVFpYhBtfLiZ9S0sOUwOKdHqpk2vqfr2MxJ2h5ZQ8pMmXg0oNMME7YeAs/DIHiyo
         ZNjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603294; x=1798208094;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41KIqN7uIP5mAaotRZBsD31mfDL92Nde9E9En2XBA8A=;
        b=HAYbVNu6gqJGxSeW7WPGGjfoCgAXmYLhF7yA9+aCQ9QNm1CzWgZHCUeNHkNHKbvuQ4
         eM9lhYpNpnmGDMHDCB1vJlEGZsSK0DzuB4VptIo+2qjfnRnfD/N7uO2KPb98cXZP053D
         l10jelSv65qov/f4HbWT6UvfwWUxkFHXPQj22dNDpiu3zPOSKc/l9mnqAlSzAe1IRuvv
         W31Dxl+48RdzgXh9I5/oqbv50M8dxKuURzWed38a3329LolRPmVfISYMyG27LY3Yg+Cf
         SMZSf5z14yvMFuxvFihZi27DcfwrR0Zo+PepAsHKHbQvZYV5y5Neu+8qeTG/uQMkHqwf
         b+rA==
X-Gm-Message-State: AB4q+uEul73PjgeD/5xCsQkJ31+s5lfVhmovxQXyZiKyOiq0H03PxNSI
	IQPzBdKWNOCp1YeztZ6q9OX8RG7Ypb3bgB7PZol+TM4DdkBvMFr9CjNtlNsEPtvtfVld8b6fAPw
	VT5BSJeExoOhd811CNWLbNIlv4P/c6QdP389PBFI=
X-Gm-Gg: AZFdTZeuUrQ6PY8j/LOPdL/Gopw7pUN+jtFSAD1fQ/YxuyyHSnwENxcJA+K63271yAX
	q23mwvU3Qb5ppQY27HrwVKGf4XeWCLEfjtJsNR05oHuCR9B3Ff6PgG92N/8h9Z/OiE6ieBDRMon
	+WqA2f4igjgInE11lC43m+CS7K8zWwr8WGgWS0mlanoq3ioCxfsCVKRZnWq1yPqLUJ0qVSj7neH
	Dk+XvBG3uc7X/fJU8Imlgpsf1u/Ta/mmxxB/ARYEDDN/eiLVHLUhnjLQ9RL7oZ//sp9tg9DwCtL
	9FbtBijw6BmBw9KIOJ7n6fcILQ0MB8/7vWQsCoEOHvrj+L+ACi7+vtNPKIbgr+FMvmfBH6kfek/
	XQeaSfNwd1q/tRa0qDaiCVa5P6DB6+c6UdCsqaEG6GH2PAG/NrxjYjc8FsIcWCO92CbrULmObpQ
	mErDE6Y3lKz8dj4R6UfbGIiLzRlCnpf9rgs4bVRbE92A090sLL9mtseKXJzvM51BKi0aXms2SZS
	4V7MPu2WKwM8SRqKGy1mrE7uD8E6Q==
X-Received: by 2002:a05:690c:8003:10b0:8b8:d751:2b17 with SMTP id
 00721157ae682-8b8d7512ea1mr2093517b3.71.1797603293707; Fri, 18 Dec 2026
 06:14:53 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 18 Dec 2026 09:14:43 -0500
X-Gm-Features: Aa3M54oNwEeme6g-AYLXsAz5-x9kqXWuyG2F4T-ZasaJRag-fTVXhMBS_oVYRKs
Message-ID: <CAEjxPJ7FX0bUzhrWOxU1e3QLnmV7OUPUmnUYuMfUe_7+6su4VA@mail.gmail.com>
Subject: Re: [PATCH userspace 1/5] mcstrans: Update parsing of setrans.conf to
 use stack allocated state
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:50=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> Replace the static global variables used to parse setrans.conf with a
> stack allocated state variable, removing the need to explicit reset the
> parse state in finish context translation.
>
> We also take this oppurunity to address to other issues:

Typos: "explicit reset" -> "explicitly reset", "oppurunity" ->
"opportunity", "to other issues" -> "two other issues".

> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index 723aadca..e9f3b612 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -850,98 +859,123 @@ static int process_trans(char *buffer)
<snip>
> -int read_translations(const char *filename)
> +int read_translations(const char *filename, process_trans_state *state)
>  {
> -       static unsigned int depth;
>         size_t size =3D 0;
>         char *buffer =3D NULL;
> -       int rval =3D 0;
> +       FILE *cfg =3D NULL;
> +       int rval =3D -1;
> +
> +       int orig_lineno =3D state->lineno;
> +       const char *orig_filename =3D state->filename;
> +       unsigned int orig_depth =3D state->depth;
>
> -       if (depth >=3D 32) {
> +       if (state->depth >=3D 32) {
>                 syslog(LOG_ERR, "%s: Include nesting too deep", filename)=
;
> -               return -1;
> +               goto end;
>         }
>
> +       state->lineno =3D 0;
> +       state->filename =3D filename;
> +
>         int fd =3D selinux_policy_open(filename, O_RDONLY);
>         if (fd < 0) {
>                 syslog(LOG_ERR, "%s file open failed", filename);
> -               return -1;
> +               goto end;
>         }
>
> -       FILE *cfg =3D fdopen(fd, "r");
> +       cfg =3D fdopen(fd, "r");
>         if (!cfg) {
>                 syslog(LOG_ERR, "%s file open failed", filename);
>                 close(fd);
> -               return -1;
> +               goto end;
>         }
>
> -       depth++;
> +       state->depth++;
>         __fsetlocking(cfg, FSETLOCKING_BYCALLER);
> +       errno =3D 0;
>         while (getline(&buffer, &size, cfg) > 0) {
> -               if (process_trans(buffer) < 0) {
> +               if (process_trans(buffer, state) < 0) {
>                         syslog(LOG_ERR, "%s file read failed", filename);
> -                       rval =3D -1;
> -                       break;
> +                       goto end;
>                 }
> +               errno =3D 0;
> +       }
> +
> +       if (!feof(cfg)) {
> +               syslog(LOG_ERR, "%s file read failed: %s", filename,
> +                      strerror(errno));
> +               goto end;
>         }

This is a change in behavior that the description does not mention. If
an Include glob matches a directory, getline() fails with EISDIR. That
used to be ignored, but now the whole configuration fails to load and
mcstransd exits. With "Include=3D/path/setrans.d/*" and a subdirectory
setrans.d/old, I get:

  /path/setrans.d/old file read failed: Is a directory
  /path/setrans.conf file read failed

The same configuration loads without this patch.

Failing on a real read error makes sense, but I would keep ignoring
directories, so that a configuration that works today does not stop
mcstransd from starting after an update. Please also mention the new
read error check in the description.

Also, please check ferror(cfg) after each getline(), before passing
any returned bytes to process_trans(), and preserve the read errno for
the diagnostic. A positive length does not guarantee a complete line.
An unterminated final line at clean EOF should still work.
