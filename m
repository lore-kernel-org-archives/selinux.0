Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442619;
	b=Hft18dqN5Oj9Rilw7IjYtr9owRTqw7xoKR8gw61tqk60OX9joxiAGn/P3nb1P0j46vXD
	 SkiPqSMFFi9zuIFkAvCbkbUZSkUqxAKVENxpZOfTgTTvsDe9vRbOJSFKfQVpOOKHpFp9W
	 dZ2EICsg3KM9jUsgYhKhe9i+/N0OcqirdsStY64huVIXfgM1mbytH7pJmYxBAP6n9h3d0
	 N4bclU6qJ0+tX0o26jv0o1r/MyYE0GKTe9DquS2HClaKjAYzO/fJLniZeriQT3jidsG2d
	 EVKyfj1j4jbdDIGd7Zyrm+mytS9CUND53jiSpceXBmQA6OYMcqifWhvNB3X+EGJ07ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442619;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=GFdiaiy2VI7LSqvirT3LhluKs5EPQLFvu66t1nDb8tA=;
	b=1zdcsnhBqq1pSz0DN6a6iHiyhxhKr/O/oRe14CqS2Gs0fU0UfWFeYMBZAOB5sGL3Cr4X
	 DEuCKuntHKjBg8ikpaXP7w4CpNlfM5uyxjnJCA/A1q1K6YdG0fL0DZQMhBOeG1BLyU525
	 X+Cs2p+kpVxYIu/dCKyW//JoEnjc0y+HWiFbCvnARuS8Gwn+aCG0Tv1NNLbVHaOPzvwCX
	 FtHKJVyFNJr4gPLxo22MnDYT4BpeQ2fsiya90NK/ZlUoMALn29V1tmTLHeFbuQODbmmG1
	 zPYgeztNHufN7jqRQswXdJoUE1N2Mz3Ri7LJ2tB4tbyvl/QH/Cwo/TcHF9GMxHabJ4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2bvfOm5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F91606A324
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F91606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y2bvfOm5
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5f67966adso23310737b3.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:36:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442618; cv=none;
        d=google.com; s=arc-20260327;
        b=Yr5nhRqnun1kqhjMvptSghBBR6MrmoQtFXR6JqCQsrjdqKYyPUeDM6zoA0YlyzEfCh
         tSMvOFJhwMJzEc1Q+M7q9kKChOD5vulYRhJdiTRW41yeR2fcW7C9IlQZpS6U07mZgYFz
         9Ok4+Slo42kVEFecZdm8JB7p9GUaAT4unrEM+ebiw1aHDO1IhEUe/YAQsS1vxBoyH+8E
         HhdsKmHMyKzVVwbPVEZZf3TtWd3xwv5Dcm3ro0kbPoLasx6keLRXb87l6nBFjVlCgYK9
         9RAI+di52CWUKbY2kG3TvbXFbFVvpQCo7tDw0LC/VLHs9pMsRj5DxP8eJxBz809l8dpq
         Opwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GFdiaiy2VI7LSqvirT3LhluKs5EPQLFvu66t1nDb8tA=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=iccq2lvRHGKa9dCFutXjZVFgWs2T1z/a/gQHqxQAIYjaUwusE7gMrJTI4jk/m2C1RE
         9bNAwGTlagPJpy+WcDiDrNfo0lf55sdM9WTkYwVaJwwG4XLcywWD0kO5ohBzywr8LwZR
         kkxMeUCC4IEdKZgVKHbLRELJ8kwRnX4kHaTVDkFErxzmnN6wRiXJb4J24aqyle9yifrC
         Rg1SGDzWggrnoQthKAtoypFk/kgzQaFwKY2tgIXjB0evI/saYp+4/x8VbUt2eL6FMru0
         AbZIWDyr4khij4mvVY872HeXvwCgsdFVmIb6Wb5KX/gGmzzdaytPkZD74GWdzjxA8BL+
         QcJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442618; x=1798047418; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFdiaiy2VI7LSqvirT3LhluKs5EPQLFvu66t1nDb8tA=;
        b=y2bvfOm54Os0nKUEmfEmVHpRFwlBwNKU64Ib+PzUwvpZEAiBCqqoLE9mvAaPpCJ2d+
         vxk6/jXALuIbDtVHA5EIZaFPhBxGMgeLECWS1BMOXXWknjxkWZXYxND62FNxB1qM7ivs
         Z7jmQq1wsNROAOHoAxUn6h4au54PjtdNNEiUJE35XcCjGh06WPBZU+jql2PbF4soPEvF
         /wLGdB0C+PwjvYDLTRstZ3DIr8JmlQjUhTwofvH1Y2i4gvnXL7sU+741Vmtmdv9efqIm
         G5SlnXzB41QxQ9UONh6c1oAeA1K8m+cXz+DVDDe5hpnC+VXHINtUPaSQUIOIGNOGmwAu
         9z1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442618; x=1798047418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFdiaiy2VI7LSqvirT3LhluKs5EPQLFvu66t1nDb8tA=;
        b=suRPa4SCh3K2hKqkoH+CuYO+Y/rYlph1InanuCARy6J7pN+e9eo6veUYTBLCkbs3Dj
         fvx3gKHjWWeRSmrZ++lE3VbJawVKU8bdBOn8SVMscF3raGb/o0jDb6lNT8SnhhqMAV6X
         BbzMQmpzibEQQ3UHrM8pBrTYLlKZ5is1xaL7HlYoSihDMz5pELF7GloINLSLuhxMR+uR
         AI7o7aFWrteUVrHn0R0fpYy6+EtQ/uvvfckbvZqK/PNMlsnquRYgB6s9rfArdPE6TemC
         i2fXpYw0kj3PaVw0EXIf7x40PlEPjaAxJGH2sdaszNXRWSZ9WkfB1X3V9wItASN9YeQ4
         E74g==
X-Gm-Message-State: AB4q+uGrp5HodYEZY7FYbGurtYOv0rKMpOqFrE/hP0hKrHg5Hf+S7NUP
	1j8VB5L7L0FZFk7ZdgBG1j5j/2bB1WMbiLZnarb0ZcdTAZISD0ku1uRrcGBbugDvDwOyNwzHYz3
	OAzF0mdx4QCEk3vx5tgC/rjnaAZFPGbA=
X-Gm-Gg: AZFdTZeBqzzDJt+sXwnLQ07p3cQMbX3BtALKFTuYSe6i5SJzW7sF4vdqjH/zH+irUK4
	VO5i8tgRl1/Yd0LpmKJAvo9SZQKSr0F5Aib6TLGEAWFfpK+4kb6y3Xr9WY/f+xXMHrII+FBvHXW
	fyHMYJmSuFuomycyeCs+rR4ZFCmgc+oTb57IzmllL/nQkOuwTCs5IGYGxae5oIgM0UrUkfn/esI
	z3mnUUiuGxQx4OfRu06VeTdrT0DlXq3a0Y4FjmN0TGE57ogJveUEvLsYNWdtzYRs5cs6POmUg4+
	fC75QEvtmg+R0N833hHC68cKnDuc8pOln4XLfmn2n2knlqY8bIsz9K6tQbQ6cK3Ri/sOkF2qnpw
	w2bCNvawh9cj9mLfJWH4jgP0E/qGLg9SK16Z/ht6nubBtQ8v0Zk+IzFvpvgyMnV21hqnpUjYb+I
	JSPTivlrZ1Y1Bgbeudu0U2Vc/dOhrI4R9jrnRnWhBxsKpGyMMmFgR5c7n9WaKFE/rhYjeTse487
	CwEnqV2
X-Received: by 2002:a05:690c:6601:b0:8b4:e36f:4d55 with SMTP id
 00721157ae682-8b7bedc2b69mr14095687b3.4.1797442618125; Wed, 16 Dec 2026
 09:36:58 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261215205317.462-1-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:36:47 -0500
X-Gm-Features: Aa3M54rxg0Pcd82VzG9AG6450gupmHRzvaoCeltQPiPmn70dWE49_XzA7hmDYgI
Message-ID: <CAEjxPJ6g-NQ6xkrQgwPBECid_cEeWQ08g5e2wtky_fhQ3sraFw@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 1/5] mcstrans: Fix reloading of setrans.conf
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:53=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> Parsing the setrans.conf configuration was, and continues to be, a
> stateful process. Previously, this state was managed through the use of
> static variables in process_trans, which would need to be explicitly
> reset during finish_context_translations.
>
> This commit moves the parser state from static variables to an explicit
> stack allocated state parameter that is passed as an argument to process_=
trans.
> This allows us to explicitly reinitialize the state whenever
> init_translations is called. This also allows us to address a more minor
> bug where the line number was persisting through Include directives,
> resulting in poor diagnostics.
>
> In addition to the above, the parse also sets some global state with the
> details of the configuration being loaded. This state is cleared by
> mcstransd explicitly calling finish_context_translations() prior to
> init_translations(). The only change needed for this portion was
> including maxbit in the globals that get reset.

The subject and description still suggest that reloading is broken.
Commit d10d88433a81 ("mcstrans: fix UAF on SIGHUP") already
resets the parser state, and reloading works for me without this patch.

Resetting maxbit is good hygiene, but I could not find any case where a
stale value changes a translation.

What the patch does fix is the line number after an Include. With a
one-line file included on line 1, an error on line 2 was reported as
line 3 and is now reported as line 2.
Please describe the patch as that fix plus the refactoring, and adjust
the subject to match.

> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index 723aadca..e88e5cbe 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -850,98 +859,115 @@ static int process_trans(char *buffer)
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
>         while (getline(&buffer, &size, cfg) > 0) {
> -               if (process_trans(buffer) < 0) {
> +               if (process_trans(buffer, state) < 0) {
>                         syslog(LOG_ERR, "%s file read failed", filename);
> -                       rval =3D -1;
> -                       break;
> +                       goto end;
>                 }
>         }
> +
> +       rval =3D 0;

A read error still takes the success path. A directory supplied as the
translation file opened successfully and init_translations returned 0
twice with no translation rules. Please distinguish clean EOF from
read/allocation failure before reporting the reload as successful.
