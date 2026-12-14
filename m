Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280105;
	b=MycfNEEiMRVni9fRhAIEZk+bJ+e1vxIwT2BHT4hSxUk7LvcfaIYDHc3UD9tgcANunf52
	 qdlY5bwnghmeyPZPTYJnK9D7//7Lhftt1YsAOMUIZ+MXUTVJ7zc5YKCJbZm5g2BEO8ls4
	 jatJha76/lzCXTGAoQE5rr1bL82kUJC8Jkp7PK1936oMrYjWDntD6ZyL2OcXo5HqqVkAj
	 Wd+PvPK6s+ubXEWBGuW4qh7BRz4QNu/aRVMq0iSYnCLNVmZzEDNXffIsf4BfzObX+BRYn
	 953DAEMro7gh5hiTllLhqVuQZAvVqA+YB+wGDk7NGE8VdGPRhziegWJHqs2pEe2f+3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rrmbvcVjDql4NTW3eE87tp9KMWSs6yEeSJGK6IPdzew=;
	b=dFaN7SdfRxBUHWromigyzpL2lD3aR3thqWkHOF6OiYqo5t3Hbwr+xY3PrD+wZlmv9ds1
	 DxVcWjK1PRweGv0gaonhwV63mZJ7nrtTM+HAhAdDljgMOEaCLJsoyp4RFzCJj6ogBTbT1
	 lY/sxS9bUT7AeCyOVhK34loaoXgRxKzI8nqvAm624EtJUkBdxUKd2qxG5I+82r7SVhX88
	 Ip067Sm0JFoxN2wvQPgFWRdRo220Tl57SvvwNsMWDvRG0734817t8YGfWrz1/9ZUHoSk4
	 loKjvTIjQ+ZPBqys+tHIawGIKR6ICgN2zHwIrLG+Exr8gDW5VQSUIh6J3xXwcb7ZjGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROAOqhgH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F48C606A331
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 20:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F48C606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROAOqhgH
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b6fc6923f7so38177317b3.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 12:28:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280104; cv=none;
        d=google.com; s=arc-20260327;
        b=S3oFYLNb6f8JMlkjaVrbd/vqca/vBpoZMY71qkiUoBc3YyIVGnencxJtv7BYX9eTER
         l3EH//4Izx7g+KXV/KUvBB8hspXd95feAHJ19xUQ01gBkyBMi1vdOrPFPufBg/8/U3oq
         RZXPKnO4DHRQYTqgKwd7W+sTb/j4615qHAfxyCGFukD9Tb3e0EjT/Bh6ziVwGEygwwV8
         PV18a6gmkbQ40wjfpxvqdiLY3gbfeE5eHgeqCFmlFPE1+W5qHzVWYW1P4cscvmr0ZOmm
         RNU0c42F1V8DCv11KyOAq+GZWcvuVILNPo/4R+6WzQJMlkGUM4UDEZQpht3xqxQaDxBo
         F5mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rrmbvcVjDql4NTW3eE87tp9KMWSs6yEeSJGK6IPdzew=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=Wwvt594mIevkoKMJkqV85RhmfszfFePfdQLoPpxguahX+VSmzOu588iJwL15e4rSMe
         qHWj82aOBy3MAIuYymkVPC0LKO4PVTpkOkgc2ou2KpAn5xVHtuR8P+cCV7kNxJfWaT4K
         fnzFSWAI65tjx1U89UviukgmRO39U2B6WtEWfePZvPTSogr9uk3jcOh8M7k0D48Y/s7C
         +hErxEG4Bc85HV6WM4tIOqudCGNlumSftEW7fqtIM4EoGCGBsWB1O/zQ4/l18ommjO0t
         S8U1QQEm2SF/LUyaqY6dwj+72wkYvsAFrATs34u5zC8bVnKRCVxJXX301ZTuSH7DjWSl
         j4Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280104; x=1797884904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rrmbvcVjDql4NTW3eE87tp9KMWSs6yEeSJGK6IPdzew=;
        b=ROAOqhgHF/6eP+Tv9GBz5clDPPmPWSdIBUoPdwN5M/rpmkWYiYxZxio1STLf5vKAP+
         yBSKDuaa9UIs8AWCd8rwaNs4jUlW25qH2dlbmWk2gXoQfhEaKsKDI5nHvQLPnWwJGWaH
         zaQilBvljBTSoq5bbMhQB3rOH+aeCwt+HIdXyMrrfLFZymePYuMfFtmA3pybm/DvB3Rz
         TrYfZfogE45HRHcDOyUNPSTfT4IQGAcZXR7b/dNxd2tsUhV0+NlkjpK5j9BCyEcjPFKX
         AQkGQ5YR2v4JBE9f/7ETxe+x8mn5TRnhKdBfaE7w8WVLEN01l++15wHjOJfUgg+STwGL
         gOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280104; x=1797884904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rrmbvcVjDql4NTW3eE87tp9KMWSs6yEeSJGK6IPdzew=;
        b=1aYvKOn3GPjlT39axiUNZAnTsStzTEwNJngVNgGsBlZhNwSExidT1zZW6Lz43eAzmA
         u/a6AMkKRNbz47/a33WNeHVK11Gc9ob7///ZXmSipicdW5CzjlXbdcfGpRuBQ6ru1lz2
         9lHyZPJVE4y26AWG0Q4Yiur43M44KXwLirKMxyeNLb5AD5jGl5ZDI+HNQho1RMJQ+VJB
         x/dggRJ6PMfcwlVqQNHVhqRwlggLG1BiYo6RjvuE05WS/mj7NYcuCPPPPuwYx24I6mW0
         my7zWT36jmVlrlwZQdziHRKxu/aBXDuiLjgWGrKl/yHx42Z/6F9D/KTrHYDDlC8S5W3k
         BB1Q==
X-Gm-Message-State: AB4q+uHiyNiHuj5CPgxLs8+Q7mcU52wUBYmigtwG60ASx9k48Vu1lXye
	U2M30G5fnGu1vAdzi4gp5nytiLTqJEPbPPDDGtdIwB8zcWGT5PunSETWElNcAA7+jQDs8zQqpcr
	i+VmOrtkGB8ZzhTk0cXlC+LRhLYXuQl2dXEL2
X-Gm-Gg: AZFdTZdelPoSOhGABg/0kVgNqYc1rw8Si/kLGYV2m1wz8sXm9qP7IL987Y+cg2zZ0W1
	Cq1fC278kDlcojJABfNg4ERrNSwr/ViDrfehtLfzRhWYYtQumtvqtO7AolzsMOama1PSKlZktGm
	o9vhS8Uz0v8Y40jcJ9bN+atbJiiHlnza6dc3Xs80E6O1GMxWKrDSyQgHLpISMr8eEFhuGQfJqx5
	bpfoYhPFTF83CrcTtz34aMoiJut0Nh/PBSUb1gud3SaMoG7LmmM6gtCz7PORoZq6U8ozNb/boCB
	IcOYJlUNxdS6hTTZJ7ot299PkIHyOxKqb9mQyym12Bf2z+RoSQg2GIyIX49ACaz+Jro/y08u4v3
	DZYHjx53ykrDC9LTjhWbKTNPu4U536GfzO49R6Mfub9HiWqaewbs/k96UXFWxakefbxW4iQoWEM
	SwjuDDVphmP4wZVHCW+LqgnCGMmU4HMKWPOSYO3zxypFLYZO10d5DiuREdiYOZsa84bdBox+3l+
	s3ZAnDX
X-Received: by 2002:a05:690c:e1d1:20b0:8b4:ed0e:7b11 with SMTP id
 00721157ae682-8b7a5349b05mr728057b3.4.1797280104154; Mon, 14 Dec 2026
 12:28:24 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211212714.1174-1-bsloane_git@owlcyberdefense.com> <20261211212714.1174-3-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261211212714.1174-3-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 14 Dec 2026 15:28:13 -0500
X-Gm-Features: Aa3M54q0t2Zb5at82wQs6M2nQH3--vWmc0jcfdMxLuMNSJOShXKaGfMM9EVh7m4
Message-ID: <CAEjxPJ5f-ZwcExBN0E4s5PHf00MZggSF7HfcoxjDxnpv90AUMw@mail.gmail.com>
Subject: Re: [PATCH userspace 2/5] mcstrans: Allow overwriting location of
 conf files
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 4:27=E2=80=AFPM <bsloane_git@owlcyberdefense.com> w=
rote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> Adds command line parameters --setrans and --secolor which overwrites the
> location of setrans.conf and secolor.conf.
>
> A secondary benefit of this is that applications that link directly
> against mcstrans.o can programatically set the paths. This is probably
> not something we want to support, but proved useful for me in profiling
> mcstransd.

If not then it probably goes below the --- line instead of before.

> diff --git a/mcstrans/src/mcstransd.c b/mcstrans/src/mcstransd.c
> index 3db58a17..44afdabb 100644
> --- a/mcstrans/src/mcstransd.c
> +++ b/mcstrans/src/mcstransd.c
> @@ -60,6 +61,17 @@ static int sockfd =3D -1; /* socket we are listening o=
n */
>  static volatile sig_atomic_t restart_daemon =3D false;
>  static volatile sig_atomic_t terminate =3D false;
>  static void cleanup_exit(int ret) __attribute__((noreturn));
> +
> +const char *SHORTOPTS =3D "hfT:C";

Missing a colon (:) after C above, which is required per the LONGOPTS
definition below.
Should also be static. Also need to add the new options to mcstransd.8 man =
page.

> +struct option LONGOPTS[] =3D { { "help", no_argument, NULL, 'h' },
> +                            { "foreground", no_argument, NULL, 'f' },
> +                            { "setrans", required_argument, NULL, 'T' },
> +                            { "secolor", required_argument, NULL, 'C' },
> +                            { 0, 0, 0, 0 } }

Should also be static and update the man page.

> +
> +const char *setrans_conf =3D NULL;
> +const char *secolor_conf =3D NULL;

Also static.

> @@ -565,6 +580,12 @@ int main(int argc, char *argv[])
>                         usage(argv[0]);
>                         exit(0);
>                         break;
> +               case 'T':
> +                       setrans_conf =3D optarg;
> +                       break;
> +               case 'C':
> +                       secolor_conf =3D optarg;
> +                       break;

The initial load precedes daemon(0, 0); the SIGHUP load uses the same
strings after cwd has changed to /. A relative -T that works at
startup can therefore make the daemon exit on reload. A relative
--secolor path has the same lookup problem, but a color load failure
only disables color information; the daemon continues. Either require
absolute override paths or anchor them before daemonizing.
