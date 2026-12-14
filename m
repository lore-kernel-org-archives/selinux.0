Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278622;
	b=F6Nl8mzOcaQXNun13TYC//t4v77Qo+8KnnjuSgNL3hiWhJFHV1HHaUi8WiseecLXIUbo
	 ViojUDlNUjEmtn0blKel00zGUKQwl+mrvYYmWkLK1+QlXHXBCk/676OvdRqzzACYZKOED
	 eRg5ShbxrJ9JNikHOdZ0h4JFqWxVbKquZqn6BF7fHM2JE/UzZigBBbdGfz7+Os4icIh7I
	 OQL8nyBVn57afxnkmfmYs2PBVb8MohFblmprWs/1b0c90381FbT3+K0K2Vl45LrS9Q/Qc
	 /dkt4cre8eNWYCDlAQkuqYRi4tQ0WH8sTW7PMlF/UAmUdGxAQDlo71smDxT3W3I3/Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8n0UuZrANKumbH+1vn4JxyfBNNSos7PFG4MWHq5qTVw=;
	b=XL6nq3Lmom3IBNORxpN/ZsefLvbILlh9vb3tp3Fr5YG4HFjSpfeof2F8SzsWuu27jwyX
	 l60NqplYQ5LF2DT6WDo8lbvnxS/rb483yAObp9bUrpTAEQq41qdHJ5a6pOhSv70e5erxo
	 RFDlM3jKyxDc/pR1Gc0wbdNoQBvpDmHWFq5e9LVtx5kri3um5YTvRIog3aSrpAgnOj3L5
	 eQR1eVZeQfmcJFWtOlNDS5naONPUlEe559mVlGAwYXc02oe+bS7WI4DcD9ZdQdm530DdY
	 gSCbK8kQasRv0myQPzG8EG7rLvZtTXt7Itzp86dxA+DF1ihqGa1UX1CjO1uBmmbrL+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khx26K1B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29185606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 20:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29185606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khx26K1B
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b30cbfa628so20103497b3.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 12:03:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278621; cv=none;
        d=google.com; s=arc-20260327;
        b=FpD5AKn0eA9Be8eoh4kkolhdj22Ivod6QYsY0H6uzjHywObWaUj1Ty1ONQ3zOk752w
         /3JPPVBu/6mVXv2fRsDJKPzB87f9WTjvD3jvQ1ZCp8PhQ1Ba5BF2mWRCz+IGkoPQ97YI
         frZ0tugRAkpdk6Dl53yf6dvrvWrKQhwJTuUaCTpYZm2xzRqXEyFBkprkqmh+6aMPF6Sc
         rsZEE18bVZQSTDIN5lVRSqQBJUD7dHCYtfiKRB0Pl1x6OncUvaiwDcwkzdLJpKCZv45M
         6UxIp6CfCv740jTaM5rSplP9YHl0RuyYUkQT5ZGp3ci3szkZJbcH04SeABMv+0okA8BR
         XixA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8n0UuZrANKumbH+1vn4JxyfBNNSos7PFG4MWHq5qTVw=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=bgdeRrFrDAFGLs4TidQ4OavbyV216fEpsvuMq+9uCA0Q1NRt9M5aOwoIvZ6AUrvq6y
         rdEDhY6kd8Z3sEnVdQ1GNEXBhV2BK+07OJMhb094y+L1LC6sAc+LufFdH5wWlW4LXHgk
         kMhADVV+CxXoGkApAqUmqphgU/1rEPnMZMmzqacWHiOC4UVO36wMkwAZuIEvbDytZOl7
         ml5UAR9ESVIVi6E0SXNqcuEM4w6S/BQhLJup02gYtc1ayYFpeY1rUfwF45FBuBWsw/KQ
         5oD7RG426lShlwd/Jxbo6J3eEwVnjzCW5IjoN9I+7edGkzWOoa88R8nI0zTRT8XjaHBS
         4nLw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278621; x=1797883421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8n0UuZrANKumbH+1vn4JxyfBNNSos7PFG4MWHq5qTVw=;
        b=khx26K1BnJz/ZbEMMDzcjk3fV8mRr9o5gG+znrjiDkFmkFWMZ4EOT8/utdQgT9hG9d
         k96GAi/ExUzfPkPa1k3rJMYh7oQlcdc6CYQI+H1hfz+vsc5LKP1YJ1Rs7LbkisO3drbu
         j04m36BZbw8yf84IQgVa0p+IhWVi8yhpPxJcPF/hX6kt1DUGJ57RNk2fg2Url2Px4Hmn
         4qOkbrOr1eEAqP3QnwOtbwDlEr0/J6W3u8gTWtODiO0eizlxVbHoeLNG75ZJlecfvue1
         J8G0N9teY9Q5bhcUFjz3FmvsgwUxFuzgkm6VcuVGofpyU7iC5lDOxFcxCriq+yZ0IKex
         xqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278621; x=1797883421;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8n0UuZrANKumbH+1vn4JxyfBNNSos7PFG4MWHq5qTVw=;
        b=17hJLRfRnSXjJ13XYZ3yBv3gaGNTKRHDHqoordSeJB8lx8GHAgRzL8DWPiTOGtbX74
         0vZp21uB77SJP6/sYSl+yr9mWdgn76tvudlsJckioSkYva3d042MPlJi6fjk1rxWAidQ
         Rai6MjrkYJan9BklG18NeM1KCfbwj6U/SgQa5mDNHYdG7OTBICOoi4iXHbb2eyZTXnLc
         hauJRuo/HvBaKDSrDQqumhwPSrhTTGIRqoxj3/aO+ovhrbE0ttM4mGSsnSRjidjAZ2LJ
         bUmJgubFgdB2s+owhIcqeFQ0/cQ9SVKuBQeHM/Y4Zv2e7YY1+Sdo3DEA0uSwT+exD8Z9
         3EjA==
X-Gm-Message-State: AB4q+uHHNbsns2+KnDADGZ0GtOP7u5fIuND0N9pKQGpCiWbt9XnTIsaR
	gH8/CVHc/ouzuEF9sWAYkxbO0MeurlXur1+Fd7e84eacTujKROIQEBa3dyOXZ4C36qpjxwcFhF8
	dNO2tYxWhJiP7qhC+xUcz6F5YFd2dscU=
X-Gm-Gg: AZFdTZd22BYxLjJogWTotXh3C5ufpUu2+EPOHZcZXemb+iue3way8Qhgt9uNu2msKMc
	5bz1FMjmjnJtqkydhwlSx78oFenzRBaFf03fnA5d8ybLn6SMNLf6BzjiAhdDOnRnRsC0Lbam5I6
	Z7L1cFkAMV6AhdOv7CMkLWIx02k6y/89y11TxfA7H2GInpWaLiV1mdA8w2xpKoelOlhdz6bcrLC
	s4W2fd/TDB5qKdpVYcgfanjF1eAu4ryRn9IrJj09P9dR8d4OvltkP+F0GMt9Y/3gpVgXZ/oVnoe
	ujC14ulzQPkR4xytOreOn/rk/ZvtJC9ogbMFw+9RkM+gwEuPexvEBP4Ww25MfmFj2Wzphy2hVIu
	dpoCosDH4/4jEauvvACCh+oWOfiKYpUBLJTZIFhOq+zhzf+SAJiuLb+Z3gzQZhdYHiHI/4MPFD9
	RIWe8ebtKmdc6XiyZ+cqg+yADUr3gMQfl2QXXQmWHriWRHc50l0gnrLhomoWRHP/X2kbaHIIfj4
	oApBKKu
X-Received: by 2002:a05:690c:660c:b0:8b2:e86a:8f0a with SMTP id
 00721157ae682-8b7a554364fmr515027b3.59.1797278620866; Mon, 14 Dec 2026
 12:03:40 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com> <20261211212714.1174-2-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261211212714.1174-2-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 15:03:29 -0500
X-Gm-Features: Aa3M54r4jgy40l-0yApa3YCoqt_u25pXLAoGoT2hGqXRGNKTvbYL5ujStXy__uM
Message-ID: <CAEjxPJ4U=BjDC=3z-BY2dtEhCs_YF2NAhOGKOA=7dT78vnoJpQ@mail.gmail.com>
Subject: Re: [PATCH userspace 1/5] mcstrans: Fix reloading of setrans.conf
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> Parsing the setrans.conf configuration was, and continues to be, a
> stateful process. Previusly, this state was managed through the use of

Previously

> static variables in process_trans. This works fine on initialization,
> but when a new configuration is loaded (in response to a SIGHUP signal)
> this state would persist when loading the new config, causing the new
> config to not load correctly.

That particular bug was fixed already by commit d10d88433a81
("mcstrans: fix UAF on SIGHUP"), which resets parser_domain, group,
base_classification  and lineno in finish_context_translations().

> This commit moves the parser state from static variables to an explicit
> state parameter that is passed as an arguement to process_trans. This

argument

> allows us to explicitly reinitialize the state whenever
> init_translations is called. This also allows us to address a more minor
> bug where the line number was persisting through Include directives,
> resulting in poor diagnostics.

The last part is what remains of this patch.

> In addition to the above, the parse also sets some global state with the
> details of the configuration being loaded. This state is cleared by
> mcstransd explicitly calling finish_context_translations() prior to
> init_translations(). The only change needed for this portion was
> including maxbit in the globals that get reset.

This patch does not reset maxbit.

> diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
> index 723aadca..c8ca4e91 100644
> --- a/mcstrans/src/mcstrans.c
> +++ b/mcstrans/src/mcstrans.c
> @@ -149,6 +149,40 @@ static unsigned int hash(const char *str)
>         return hash;
>  }
>
> +/*
> + * The state used while processing a configuration file.
> + */
> +typedef struct {
> +       domain_t *domain;
> +       word_group_t *group;
> +       int base_classification;
> +       int lineno;
> +       const char *filename;
> +       unsigned int depth;
> +
> +       /*
> +        * Configurations are not allowed to have a single category be se=
t by some modifier
> +        * words and unset by others. To enforce this, we keep track of h=
ow categories are
> +        * being used as we parse the config.
> +        */
> +       ebitmap_t normal_cats;
> +       ebitmap_t inverse_cats;

These two ebitmaps appear to be unused aside from
ebitmap_init/destroy() calls. Am I missing something?

> @@ -941,7 +976,11 @@ int read_translations(const char *filename)
>         }
>         free(buffer);
>         fclose(cfg);
> -       depth--;
> +       state->depth--;
> +
> +       state->lineno =3D orig_lineno;
> +       state->filename =3D orig_filename;

There are some earlier error exit paths from read_translations() that
do not currently reset these before returning; probably should do it
there too.
