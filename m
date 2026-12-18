Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603617;
	b=DTXb3jco3BiJqVAQW9PkqCqHML5TMy9MetDe5hUu8Bte4MVJapFmyPnXo+oP0PWtlsR5
	 AZJi65GQQii97GohpcX/n0im9Bkl5cYafVQlT+7CtcYk0LbXg8cocHfKFxh2JigRIvJN0
	 hcZnLpu8GnYxrtAgIqBm7/aGM+rtB7GRy3wVK5ad2SD29ltsTwabdakeoF5eAmkOs+rAi
	 TOt+ot0PDuVg4cT7fKPPADz0zOEtLzWf42jXnmSCb8/eZiGqDayWp5i0zfTEF/So1/G8n
	 GIoUtSS3tJKpyQoL0WkjJrz+p9KP5dtc8eQ9Z8EiJIR4BVIgaS6w4/iCHvi5aaH8Dtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=F+r5xeBrFsiBgfSeTdmbUSBw3ALb/5ceJiYqYmlaWfk=;
	b=vGP56uvQEi3F0vFurtjJxKNC5V5IoqJgYS3QLv6IplfrU3emQrMoo3wcoKd1XHQa73gV
	 xX+uF+nsnpjOv4kg7dBbMVo1Cy6TYY2dBOAwVxB+c1MrFBNCItikjKSNvdrG9qaKEJIrM
	 sZtufsA5wxVtoATrvjHfDI1ho+yOk5JRS5gUC3Pd8ipGJ0WbCanLI+ouTM2UTJgzPL4K+
	 LwVTl9n5wkLEEGCsqBSwGliCG87V647ek9aq7ZyHfxfk4Vr5ipgyMMeIlpcVVnJC92ohW
	 EG58V2ryDFYTVPRrq3G0iR4/YrMBFLWiwCt9XOUIY9hhMRQH/PsiwwUalhc1h6+PpRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoGJol6X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CB1606A32D
	for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 14:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoGJol6X
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4ea3c5afaso13704297b3.1
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 06:20:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603616; cv=none;
        d=google.com; s=arc-20260327;
        b=NKSEVvWpfZNAGD9BfXlREatlDOmRJ5BERNc6swNxa3nSiEwq2FUSX1hUSCedGJaI0T
         uBRBIvHsYtGy7yaDSndzP392MBxFTzo0MgiTdMctP9BUGtr2AJgdUbSnVqbb0fKHE/Sn
         Fm0sQrEHs2yIkaJm/ictErzSQmK7y7gzcdQ6usCmz+9UzOsZ7zCSe12bmtLcfT0iaCQB
         ipUsi+tSl7tm4D1KybubCnx1E15F3vI65S831O1KabAszCi0bfdhmDx8B+/Eh3vY8bxn
         f8cq9ECpsGvjgzUgIxOYDF1gF7MtBK9ggDCyUF2UcXuvhsFYDwLNJIleULiLJ6Wqeb80
         j9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F+r5xeBrFsiBgfSeTdmbUSBw3ALb/5ceJiYqYmlaWfk=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=F2aMQh2RTSzYHFW/Aj9laQeuxAnQlHd2WsghNcax53AL0lSat6a8Av2F/cpmazDgyG
         dSROM/PYQL/BZgmZTnlCCPnTyZJvvn/n0zekeRDsgLIAqkZzt5pK8GGCtmQg/sUN5m0A
         yimeVAjsFtW0TqPye45kNywVIQ2K0JOLz7B/uPyJRSNAEypVRkBic+ppECMcyDa8c2Jd
         ebPXLIgurUOfsqfViBnjrFr/9vEXAXXpLXcd3sO0UDE5+bmrol9UkflJ7Gd4iwaU+IYs
         pDZILRUEWYpVdIBjsWXX3C6nvEBxvh4R8F6GIAIDkRw0gxmfTFN09K3iLVE/gfQGe+Rn
         8i4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797603616; x=1798208416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F+r5xeBrFsiBgfSeTdmbUSBw3ALb/5ceJiYqYmlaWfk=;
        b=RoGJol6Xi1fRk/Fa5fjl2C46h4ipktEdtgqFWYHhhjFVANCc2PBOTUS3uyNu07KokA
         puMpKupGbEMPOmSSTKUhBafffxU8BCy73mBv9Huo/hXk5Wp26L4ppAXlCKhShAzThBa7
         JY5YFDxnpexZxBFcy6rZU0h6vKrNEpbKmOil/UZsVioAskh+jBeFv7foZr88n2FStvED
         IlJOfhLJ0yp/drIPvFMs1bLNRohXnDNf86OTwniZhll6jdL71s0jeoTwF+gfCVs4BjgE
         eNuLpYtUTQhXYIuUkpjx18icNxvu72TM28LYFto73bZ5BbNZgq3+FvrBZs2h7hpg+lrG
         UNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603616; x=1798208416;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+r5xeBrFsiBgfSeTdmbUSBw3ALb/5ceJiYqYmlaWfk=;
        b=x4epn7JiBe8vLh7w2xoToKhZ5Y5FnBo2M6Ph7j1DymECxUQ+YyedjFLIIOS0FQxgqC
         5NJdUlmR7+WkgfyPp4IZ/3jsXalcdRiIJJ2llzWYHny3VhGYfcizyAdQ8L0PoMr45UOP
         V+bnYL8l7GpiA40Ju9M8XycNIb+oFWKncFCmHMX8SEJtGT+wqQgFUDqt+v/m4KzsVH7H
         3FeT7W5em+RtxG/gc3FwMUTmEsNKX24RSqBwZ+59SazNX/h33y44pc5Qw5rgoZwKFrZk
         ZAfHtP1v6Kp9HA+GJLL3RCnjXlnjKk5aEwZ90hcRHtJ5Hv67MKj9vhuMeVm78ZAUEt6F
         1n9Q==
X-Gm-Message-State: AB4q+uHKV4Zutqi1oDR/VyK+oc4u6uzjWqL5x73X22nS/bfs5jvyfSLe
	fqt7ycY0rhZSf5TAGi1g/o16QoAw8beBZyWTXQYf50/IDknaAVF9cnZ5DP1bSO1DA5w5niu5z+5
	X4fA9X3Mpb9VSseVIe3H8wEOml+9FeBE=
X-Gm-Gg: AZFdTZdkoA0RbQwm3Zkt7NVk8Gvk4RSQdfrmXgqeE12JiMCZywAZGLjwJveyTvYDw1D
	xSL/2zvz/YQPr+bhLnggNsR3Abhr828omB5Uq4MKwgZTb4pj+ircZoL+bjrtC0I4bnujOpOGLYU
	wQoJtCuTkCI6fpcMwjHbKlZzGlnUETh288KKt/5qRpiV+wqpH+pdAKmWT/fgahvKKZznwcYU8rw
	CWAu/+dSJAHZbHavJWSpNQsATT0DSG3D8GdfsfwpPsz50+fzoXfqEmhj58aEUoktd1ktR8Lg/MD
	eR7mPOy+vVfdVv9yZ7VvGe/b+tQSvc1AqbvhQW54DMEFtGq3gUcWdqYmul7JnZkaILdZI+fikWU
	0DBkpaKtprxzHEZ6T5v5LCTQFD339Lv9/Fi9UEpzRxqT2kH5WDldhdyqx3gth6FKY1I/943XV/r
	GZbAaTRpuNO6IXerzdCBmh8/XQ5tpZfKEMnmSy6uOJDhGAYUssLic48RFpyWVdfC0HZCgGzVXY0
	cAbKG3N
X-Received: by 2002:a05:690c:e188:20b0:8b0:a8f8:a12c with SMTP id
 00721157ae682-8b7d8a3a3fbmr14270627b3.100.1797603615529; Fri, 18 Dec 2026
 06:20:15 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217204753.1413-1-bsloane_git@owlcyberdefense.com> <20261217204753.1413-2-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261217204753.1413-2-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 18 Dec 2026 09:20:04 -0500
X-Gm-Features: Aa3M54p8vavjSo6sxbVCGhNkTr2buoS1oNHJv7Sdz5rw_0RrS2J45acUY7lpJ-0
Message-ID: <CAEjxPJ7WL3yi5Es8rrDT3ZPNbiUhAjXeffBZUcMEqLazqcRLNw@mail.gmail.com>
Subject: Re: [PATCH userspace 2/5] mcstrans: Allow overwriting location of
 conf files
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:49=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> Adds command line parameters --setrans and --secolor which overwrites the
> location of setrans.conf and secolor.conf.
>
> We convert the paths to absolute paths to avoid issues handling SIGHUP
> after our call to daemon() changes our working directory. Currently,
> this function is used only in mcstransd.c. However, it is implemented in
> a new file_utils module as it will be reused in later commits.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> ---

> diff --git a/mcstrans/man/man8/mcstransd.8 b/mcstrans/man/man8/mcstransd.=
8
> index 8d255a6e..06656b48 100644
> --- a/mcstrans/man/man8/mcstransd.8
> +++ b/mcstrans/man/man8/mcstransd.8
> @@ -22,6 +22,12 @@ Run mcstransd in the foreground.  Do not run as a daem=
on.
>  .TP
>  \-h
>  Output a short summary of available command line options\&.
> +.TP
> +\-T|\--setrans=3D/path/to/setrans.conf
> +Load the specified file as the setrans configuration file.
> +.TP
> +\-C|\--secolor=3D/path/to/secolor.conf
> +Load the specified file as the secolor configuration file.

Minor: the SYNOPSIS section still lists only [-f] [-h]. Please add the
new options there too.

> diff --git a/mcstrans/src/mcscolor.h b/mcstrans/src/mcscolor.h
> index c37fe6ed..53ade239 100644
> --- a/mcstrans/src/mcscolor.h
> +++ b/mcstrans/src/mcscolor.h
> @@ -2,7 +2,7 @@
>  #define __mcscolor_h__
>
>  extern void finish_context_colors(void);
> -extern int init_colors(void);
> +extern int init_colors(const char *color_path);

This breaks "make test" in mcstrans. tests/test_color_range_error.c,
which is now on main, still calls init_colors() without an argument, so
it no longer compiles from this patch on. Please include this change
here:

-       assert(init_colors() =3D=3D 0);
+       assert(init_colors(NULL) =3D=3D 0);

With that, the test builds and passes with the whole series applied.
