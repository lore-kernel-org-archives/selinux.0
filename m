Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443652;
	b=PW1gPpDNI6pzuubwyC3m72J80qy2bW3Os5JPik+3qubKX/4m3snN/nxArKKI5q2nnTL3
	 bc6blZ7Xa9agvML6Di5qIkrTTp4yPDIiK6WVt5LQidT2z1IiyF+TZlCUKeYbHPLKHi/9O
	 m2NDO5Wv09XBQeAvd5nWOcCAbXb1MOr7nUlh+NdpXpdV/L46vuBZ6l6A7ivM5tJf6E5dV
	 NXIR61ACscw4dW7/M6l9EMTg/H3zmsDE0lHxwnWKOgBYy/2rptX4+ONqgu5xXh1MGQ8IX
	 IweAuK9lrj4wrnN8LDIF2aEnvezFbCVPF6rYkGFQmdFmLF0YuIZ/wB8OcU+DovuO/Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Apxsxi3X4C/ZaAzGrweOJCQJZrVMxsEG1yp2n72s9DA=;
	b=YWlq2HNtTbvtU7VLQyOTIgR2OWUo9TNv4K1LWyqGIzuD1gkPU14KNWlWixY4JZ71uHmD
	 qOn6E+NEf9ANoqTmelx3G4eLVNi48UOuXajFEimYgJAT0a+O6H46ZalaThSnaNFS2Mfa3
	 pTti+tol3m70qETW/9Tig9Q6Jo7HWHaaf7M7BbieZTz/Hks4bSStE/zJ9FhHmfm88hbrT
	 QYFrES+ZT0XQsufU0k+VWkVuXFmEJoHqtQv9u7J/wD6wpJOTG2cTmHDXTUF0cXW1WN3Rs
	 TJKUrrYrhTjA7tEUuaCTWagfvZmk3fKmuF6hOxZ4o9HqhoyyYnTCfSkKmHPTaIssYqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcAGRcPl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9149D606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9149D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcAGRcPl
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b360828905so22477307b3.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:54:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443650; cv=none;
        d=google.com; s=arc-20260327;
        b=PzLZL+6j/dQNWk6CvTC+p92CMU+bOEb8AhMGkyeFsfaSYOUxKRNcYFLyTfPUKO9UDD
         jE/c22w0+q+nANRvV9SgJ6YuBgbETJfUhIWBynkJIzE1YJwx4E0/+CRSmNcaWuk/m4f4
         aM8nzFUzGTM2+ATLnBgcJWyFDPwwvjNWuqopLR6cnCjNTW2E0PBeqZlD2+CUCJ2m2SjL
         2SE3zsUIv43UFKso0Zcm2pFGhkFSKgWJqj2eVtJQmnuGXAoAZf/21StqbUYXZjmOxUxK
         FIJBTR8sbJycDuZh2xlMF9IzNLDV8HsVscmh7OdsgskVORpUhg2o1BBCA0KhusLozW6C
         N9tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Apxsxi3X4C/ZaAzGrweOJCQJZrVMxsEG1yp2n72s9DA=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=jHse259qGGO3L8xmt4SjQj8bDoqfDqnwB6+fK9VPgxH9SQT31gXP4zKoh5+69t2zho
         Ms9GWCfWfoIk6Pb/PfeOe55umpA9EnB90JF7HMuTnTyZvfdSGvDXhrGb5rT2bZAjotfU
         cqT3LbeUlyrcIbwttSvmQLDoVU0RrLwzaGPvc9xX2iLM8sYcK4Se716uYvWwrCY80MQJ
         /T9C+zZ+wnnxA75bzNbgu1uEEhbmC2NGtmP31Aeh53tmL0H5H9jLVqVuViets0eqtBur
         RyiuDFHVLU/zaWu5oeRfv4+R8TZUy05N7g1+/+Zhyo+jGHY0LO1oGTkDg/5J5kwDJepY
         Jp/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443650; x=1798048450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Apxsxi3X4C/ZaAzGrweOJCQJZrVMxsEG1yp2n72s9DA=;
        b=hcAGRcPlz82WAzti6tMzRCTJ/wMWKgXxBQ0b1bdEuxpjYPzmm5Od5btLfdd/q+V8w1
         EdhOpjpiLblfLOST+v0t9czFXf3w0gtorayMbVHEk0sQL+y9hbffmz5WsruhIvKSXBpb
         R1ELRQGP9vEgHwYJ8Ms/R3pfng/IU1a1sZ19avNI2BhhoDa0R2vD9sWhSZi4/PFdU/24
         KFZI9w0dnWG11w444hOo0D4IuAQ4naw2kuUgAAa+cmvrF8Rw5eZVZDsOpodKADONNEQM
         K+2cxDv8dYRyXaS3E3jYNngMtmLIpXaISGOGruOiC8Ewvc5/qAdc5XuZ5sRSh8kUoLMU
         F3FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443650; x=1798048450;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Apxsxi3X4C/ZaAzGrweOJCQJZrVMxsEG1yp2n72s9DA=;
        b=hXTE1zbQQOXsHBQPBVEEt+tkJ+ERFonxssgp6Dx3UDaNlMD1eVKFhvCQ+iRurcbh/+
         7dr5MmF6aKhcraoyQIlMkCXvkL6W0Clhpc/IoDmQ6keltmwQ6R3PhXTrkiFrdt0qW0zQ
         Ed/VhoACSQ2PPLvue4lXLLHUmFd8PqR0pLTYYmLVuXGdCyaxgoa+SIhFcZV4ha8qj9FS
         S/DXyJajoNbzmuSxTCCkk3GTisZJQfugY34Ow9h20NsK0xi5Ppn/8LaaNl+G9K8WCb1s
         33fAU6ecGCsSUBdMqAcqjsJpzUegIDSlGoqvgXOJ7/Jg6at+eoDPe5pr9MPDbO/aC/dP
         IHZA==
X-Gm-Message-State: AB4q+uEs0sFJnIRxcrY7cZOcwZhyeQBLDrdywhiYMHjCPMJcTv2it8fl
	OW57s9QY4uoia8Y/qPm+ESep2JEhee24eWZix0Uf8mmtWZkmgHf3ixNeq4Cvix/+m3YJ8CQ9Q9q
	a0oG9W30VpKgXxgIYGC7zJZhq2FvJG/M=
X-Gm-Gg: AZFdTZcxZG1pqyLErIkRDQviaYinM+4URyBdltEbf4qK0xe9DNX3/ZuJxmNrcsqAs1W
	YpTGt05k2Daw3QRm5NBtek7XKdAtUiWJT6j7L7/xzPmLd+mVW5JmDSyvQ7Mxwz7VK1vADHuQH/7
	3BFhCFLaRM2xJ6KtudtqHyoVnyV/Ts01zO6CpGVVUvwiJWAmNvheQbVEW0xkc6s2xixIWSi2r7j
	0YS7pEwW8Wm7bdz3vI0fL1/TnnJM0vSzEcadpTHs0nYvu5M1Km/BVabCRBj3O4zeFgD3pWlfkmy
	l5q+bcB9WMjH1cpc5s1v/plvhyL2p667XTaH7UOd/CRmNCBDsIKko23g7xuIkRDyFwXZaOo4Ou4
	veEl92100LTfJaSbIzguR8vH4thDn/CLvpqd5uEYkEjqkwOJV8BaaeQkrG6a3Kng9mI7oSqWMoa
	h8eF6CIud9+nxgLu+Bu6VHLabp7YHvsV4bjl4Y9TI2mEwZStKytcIlHwzBkDfnmIMoubJ5Z+Laa
	S1cehEDsZB6pxcF66UGGcd0t1D/6w==
X-Received: by 2002:a05:690c:6f8c:b0:8a7:1943:17cb with SMTP id
 00721157ae682-8b7bf2542c4mr12092927b3.90.1797443650358; Wed, 16 Dec 2026
 09:54:10 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com> <20261215205317.462-5-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261215205317.462-5-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:53:58 -0500
X-Gm-Features: Aa3M54pSMbzXmiaX97OAyAPjajgX20mQc3O6CAfonFxSUcr3Rpx2cVIEqOInBrM
Message-ID: <CAEjxPJ79zwwe0S8XiKccVtYoffBE=HYiaWSx_FHc=Ddgg-cNRw@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 5/5] mcstrans: Support relative includes.
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:53=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> When parsing an setrans config file, we now update our working directory

The code no longer changes the working directory, so please update the
description.

> to match the location of the config file. As a result, we are able to
> handle relative includes as being relative to the location of the file
> specifying them.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> ---
>
> diff --git a/mcstrans/man/man5/setrans.conf.5 b/mcstrans/man/man5/setrans=
.conf.5
> index f63ffd0c..9edc498d 100644
> --- a/mcstrans/man/man5/setrans.conf.5
> +++ b/mcstrans/man/man5/setrans.conf.5
> @@ -25,7 +25,7 @@ creates a new domain with the supplied name.
>
>  .TP
>  Include\fR
> -read and process the contents of the specified configuration file.
> +read and process the contents of the specified configuration file. Relat=
ive paths are resolved relative to the file containing the include statemen=
t.

This is not true when setrans.conf comes from a fallback configuration
root, and that is my mistake. In my review of v1 I said that joining the
include to the nominal directory would also get the fallback lookup. It
does not, because glob() runs first and only looks in that directory.

If only /usr/lib/selinux/mls/setrans.conf exists, selinux_policy_open()
opens it, but state->filename and state->dirname still refer to
/etc/selinux/mls. With "Include=3D./setrans.d/x.conf" in that file, I get:

  /etc/selinux/mls/setrans.conf:2 Could not find included file
./setrans.d/x.conf

and mcstransd exits, even though /usr/lib/selinux/mls/setrans.d/x.conf
exists. If /etc/selinux/mls/setrans.d/x.conf exists too, that one is
loaded instead, without any message.

selinux_policy_open() does not tell the caller which file it opened, so
fixing this properly probably needs a libselinux change. I would be fine
with documenting the limitation here instead: relative paths are
resolved against the directory under /etc/selinux, even if the file was
read from a fallback root, so a setrans.conf shipped under
/usr/lib/selinux should use absolute paths for its own fragments. Commit
cf7f7f16e92d already recommends absolute paths there.

> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index f4e5a175..2593afb3 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -861,7 +864,12 @@ static int process_trans(char *buffer, process_trans=
_state *state)
>         if (!strcmp(raw, "Include")) {
>                 unsigned int n;
>                 glob_t g =3D { 0 };
> -               int rc =3D glob(tok, GLOB_ERR, &glob_errfunc, &g);
> +               const char *glob_pattern =3D anchor_path(state->dirname, =
tok);
> +               if (!glob_pattern) {
> +                       syslog(LOG_ERR, "%s:%d error processing include: =
%s",
> +                              state->filename, state->lineno, strerror(e=
rrno));
> +               }
> +               int rc =3D glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g=
);

Two problems here:

- glob_pattern is never freed, so every Include line leaks it, again on
  each reload. LeakSanitizer confirms it.

- There is no return after the syslog() call, so a failure goes on to
  call glob(NULL, ...). glibc returns an error for that, which only adds
  a misleading "Error searching for" message, but other C libraries may
  crash.

This fixes both, and I tested it:

                char *glob_pattern =3D anchor_path(state->dirname, tok);
                if (!glob_pattern) {
                        syslog(LOG_ERR, "%s:%d error processing include: %s=
",
                               state->filename, state->lineno, strerror(err=
no));
                        return -1;
                }
                int rc =3D glob(glob_pattern, GLOB_ERR, &glob_errfunc, &g);
                free(glob_pattern);

A smaller point: the directory name is now part of the glob pattern, so
any glob characters in it are interpreted. A setrans.conf in a directory
named "b[1]" cannot find its own relative includes. That is unlikely
under /etc/selinux, but --setrans now accepts any path. Please either
escape those characters in the directory part or mention it in the man
page.
