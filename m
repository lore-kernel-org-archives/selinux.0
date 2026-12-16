Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443108;
	b=Qcy/y1y37TfxuZ4YyYN1le7dabB99+3BrKi7iRYdsFzU/gPJHLhp6OmVQn0Gm1YibDzk
	 92OwKSrEcpT7PhdYAa95c8Tp1uM+AThgbbLI9tcqyxQ+BxjdVYrGq7JA/XQsTCVtAoi4H
	 kJtjg3Bv8DJjaGTsTEZWK0zcja7SURlKkXWoekhwbX+QrwsrNZxPvMSEbf3DY+iJQcjih
	 ejBgwaa8hAFxZfS473tq5L1ZOY1osZYdj87by/ZZPATCQ4utocD5xdPjjNPHIXTWzIDHN
	 gBcEOF0DQLiH6FKSGa4E5xGNX2SpdaQ8ZW9/+7Vom5pNfx7hQ83rYzFXZNcYTAtf+gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UihE1o8N3/62Ox+F795kxkxnfcRutclmNLr+V1n7+AE=;
	b=VQb43u5R9ZmXyL0GyrXu870YEGC+9XBCu2Xys8htytvO1O3RY0Bh3mRKTLQ+1omyZGB0
	 MJ85WmD7GV/p1kUoQ15Jf7rUn4zgYzE7UJqWv4YFrBZRqbc/wqhe68dauG6xVamoUyz3z
	 FnQQfRpkLHSYIbRXRIezXvux1TEdQXMB+pioMgC3u8l85mTAHQzlyhoKhQAmAkpM3zxCq
	 3k/apBh++3dCdNNNf2sVqGilwhjNfU1ZXBsI8P2punThrLQ/hKCXNOHxfIqzwdeu3KEU3
	 YQ16vZ1x/na/5uTKmKk6NYMNBoeA4SosQ6AX6KqMwk4QTasxrdxD9tfSWfdq/AB7NSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARbtHdgP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58990606A324
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 17:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58990606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARbtHdgP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b7c4178744so9234267b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 09:45:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797443107; cv=none;
        d=google.com; s=arc-20260327;
        b=PG4Bt8DTku4r348TQfXdzbqia8DxoyBLhPGRTOAOrhxqjhNOElM8vsCDXmLlfZaPDy
         V7epWsjYCfq4CCGuU/m5ZXm2viB1n5qbIQTu4xMRWso4t+XjVr5ZloM09xNX1kPtC08N
         SbN1Xg6qENlrIkfwRUYDFUcYMFnY8Mf+h6Zp5FqOTT66Cmp2cbvmmWX9Yrdb5H/KpSy8
         pS0D6azNZNLbVhUybLhd0AfpxLNc7EzAicqsjokx2FJmkqvBHUeap4PjydDS14qQz1kq
         /LCpa37xdfpBqkEvlsQoYXrPkmJ7h0/ZoEsoA9L2hRQxi5HAb2sDU3UvM3bO/GvC/vEC
         mdCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UihE1o8N3/62Ox+F795kxkxnfcRutclmNLr+V1n7+AE=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=XkeBpl28poZyRJWIV/oOcXKfDyq+YY+eBXDVmpW9AD4hxtPSHgDo04TUB57sT6liVU
         Fq6AqrzyVER5WbCbD+DOJOACAdPNkQENXN7I1ZJhGqS2hxLcSaq5YZ5J+70dFd2lWAaU
         N4nQS1I8vL/Cc1GQs+/TozYt+Ula15lNGPJoOERKQAZtrUCQZdcFQ/jNsigUGWeYEGnZ
         haQ2iRnNurBI8yjtLydS727iJ38WszFQUzug6fK7FfHfkAepfS0TlHSFMLM4WN0RooDF
         oQ7B/pRiOrjudw3ua+txNRR174f9lz7tccp9dTd0byvOE1VZRkc2YNpik/kGQvLwrZL1
         QC4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797443107; x=1798047907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UihE1o8N3/62Ox+F795kxkxnfcRutclmNLr+V1n7+AE=;
        b=ARbtHdgPXwuJBaelWEAHChMZdBK7y4FsO72IrbEyhwcjd314d3JR3n3SvkInNIAVKU
         fDUQnQmiNYhavJjtM/C2D7PG0YPK5Vg4j7DTz4BH46gVoHjKSMDlZDwxAJ6DBumha+CD
         57/VJ0di19NE020LDLxntcZOy6Zf8ymFYLBC6FNbU4bgej5uTi7oXn8XsHZfHPK+bh7l
         NNd981nbk7GoKXd0HL+M71n3RAw9lja04uaVRjlMz2hdZf23bYBBDjl5ZyRT78TJkPJv
         dcwvh0fRV89Y2JkNcBs/awKF7FR5t+Yqt43lqafGRM5uZQ8RCP5TI2eDCvVWLflb3Juy
         yYmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443107; x=1798047907;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UihE1o8N3/62Ox+F795kxkxnfcRutclmNLr+V1n7+AE=;
        b=BkZkqhjTh/ZuNH75xNmIuUo0Uhc0fcfSiDZ6PZYBrBFw+KMuN55TCXIuD+PS9r5EfN
         jSXmIlBUxslKflLszyWgF8tm7xHBPSpeH3ffPT7/ezaWnzLc4hQ8sGpgQeOnVI+jtUQI
         N2zVkMl+BBtYPV27+LBbuydpXhl8eK98JiOFWQW5kQYaJAFRwERtVKb7YWxtOYKWQ1oC
         N9gg5/WeB82ez3n1Qj4Cw6ajBh0KNdF+W1NPigxQnl4YF0U7Qwx8H67+0CjeTYQRcWZ8
         qG6cpo1fKm1bAsll/J4yV0/mYRWqxv68puLRb57iudOeFeYfGt1jE2QuxjBvgVAc0Qz8
         0VCw==
X-Gm-Message-State: AB4q+uEur1zBEAnJw3v7HXi/n8B3awQh9XRdAmbjg4yR18/2ktc9PSzs
	FAFs2eD52UklOyuILpNDOY+nOs5BsHGC8DyF03+Xif0Gy1/VbQzFBlb/J4XDkNumJoKQSIHHIe4
	OOfSzfwddPhbN4L8l9UScXveWCcs2JLI=
X-Gm-Gg: AZFdTZeAsvMN7vgrOtQjYroUYynsIzJ+AXWNtaBgFPmhenaZg0XiYhkp9yiiXLbm+q4
	OrlylRRX+ISRHeVZSErYO6/U7x4Sr2kEgjsCLZAZPu8EEpRSd2HAivbClihhuYUhqjuhm1H0Hbj
	PJrNTOWqPvDPPkebDp7IJvqpxSs9KqBLhJSu5QRlJsRIr/unlRFNAwsKW3/YtZqWWXE0Q8b6D1+
	t7xYkx0xh6Mh6cyTEUfcK4aSbafnIJbr5lk/ROsYqztXWi69brKZq1uuOnCxpUuM4RKLgm9DYLn
	QfeuO5gcBcijpZVdzIl/78Jw76Xqu2VsL0lxPXlQIZzYDSFUhZGi9CC+ZxWtEs5dSSaGJdZ+9al
	F8qhf46kSLg6+9BdaYMGMTX9KIGwA3u4kN8+DDr5oyWhTO9pInqOMb+Vt0vTs/78BslOAZJ90+s
	aAw9ns9y5CmIdp4BmbRBGtfR40b6I46PuibS4IifPMK98XPJ+CKdh8el9M8r2Ys9Rv2G4McPEJX
	zHn5jAB
X-Received: by 2002:a05:690c:c386:b0:8b3:2445:889b with SMTP id
 00721157ae682-8b7bf25380dmr8669347b3.91.1797443107176; Wed, 16 Dec 2026
 09:45:07 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215205317.462-1-bsloane_git@owlcyberdefense.com> <20261215205317.462-2-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261215205317.462-2-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 12:44:56 -0500
X-Gm-Features: Aa3M54pseC6Ecrhp7JJiRgIquMyKkX-xibfY9zDFnDZiWLm-L5apFAcEUkWGwmc
Message-ID: <CAEjxPJ6VTft0hKMOkYAszyfy=CA7P0FKoRTp2voqA8oqgSqEFQ@mail.gmail.com>
Subject: Re: [PATCH v2 userspace 2/5] mcstrans: Allow overwriting location of
 conf files
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:53=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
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

> diff --git a/mcstrans/src/file_utils.c b/mcstrans/src/file_utils.c
> new file mode 100644
> index 00000000..89c54011
> --- /dev/null
> +++ b/mcstrans/src/file_utils.c
> @@ -0,0 +1,54 @@
> +#include <errno.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include "file_utils.h"
> +
> +char *anchor_path(const char *base_dir, const char *path)
> +{
> +       char *result =3D NULL;
> +       char *base;
> +       size_t len;
> +
> +       if (!path) {
> +               errno =3D EINVAL;
> +               return NULL;

This replaces the errno from getcwd() with ENOMEM. If the working
directory has been deleted, getcwd() fails with ENOENT, but the caller
sees "Cannot allocate memory". Both strdup() and getcwd() set errno, so
the assignment can simply be dropped.

> +       }
> +
> +       if (path[0] =3D=3D '/') {
> +               result =3D strdup(path);
> +               if (!result)
> +                       errno =3D ENOMEM;

ditto

> +               return result;
> +       }
> +
> +       if (base_dir) {
> +               base =3D strdup(base_dir);
> +       } else {
> +               base =3D getcwd(NULL, 0);
> +       }
> +
> +       if (!base) {
> +               errno =3D ENOMEM;

ditto

> +               return NULL;
> +       }
> +
> +       len =3D strlen(base) + strlen(path) + 2;
> +       result =3D malloc(len);
> +       if (!result) {
> +               free(base);
> +               errno =3D ENOMEM;

ditto

> diff --git a/mcstrans/src/mcstransd.c b/mcstrans/src/mcstransd.c
> index 3db58a17..65f38718 100644
> --- a/mcstrans/src/mcstransd.c
> +++ b/mcstrans/src/mcstransd.c
> @@ -565,6 +581,17 @@ int main(int argc, char *argv[])
>                         usage(argv[0]);
>                         exit(0);
>                         break;
> +               case 'T':
> +                       setrans_conf =3D anchor_path(NULL, optarg);
> +                       if (!setrans_conf) {
> +                               exit(-1);
> +                       }
> +                       break;
> +               case 'C':
> +                       secolor_conf =3D anchor_path(NULL, optarg);
> +                       if (!secolor_conf)
> +                               exit(-1);
> +                       break;

If anchor_path() fails, mcstransd exits without any message. Please
print one in both cases, e.g. with perror().
