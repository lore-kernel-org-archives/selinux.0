Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797644498;
	b=Km83kxByqHLfQi/aAHMAR9BNEp5ojYCS3oWcgnqBxpt+Q7Bungtk4gnl+5aiWA1bGBl5
	 m1nJ/2UdfwvSNM0ReO5xq1lkntaM0i6kkShdDSeBWTGxPXMUP0Q3UTb8fSrBEOB5wJC/A
	 U5zE2If39J3MU/y57UTTpqRSLIl8IwOPWwe2iD4n+Z0XG/QQ0a1lLYijpzBQbAAWwuBlv
	 e3bmy4RYAclHI3tzzrCZ5VLa4H9NYg35/hh4MgNDcNOmuuB6tn6o9SYFmb+5nt1NPLL0z
	 MMdWtx7ebxWlEHVLEqfzHg3ZkEuE9vZK7wkqep90yqXvsaDIFRQ1CTJdoMxLTLEFG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797644498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:CC:
	 Subject:User-Agent:In-Reply-To:References:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fOqKtdJ70quIALmkadcj57Ww6f+vNujAEoB69CtYlQ8=;
	b=C6MTsGQaso6cIOUjyDnvtTv3viLz4vo9lvSG3pYP9NR8PxFo0QJ5x3j4fhQh0vdnAg6j
	 OS7wGd3do/a7ABSYtXq2Ylu/xjNKeu0jWuU6GA15PZ21fNrIXMH0nXVOEaiGXpSIsDhNn
	 Vv4DO0H8T2KVBzO1Zi4adXN52N+JmV599Atw0HGGISSc0wSjm3e/fbYjU1HtqZgMutZHo
	 wg58WkE9VlBP5eL3nrbQV1n6edx7LpWfFDVVaroXlrfTa8Rb10Dey633BCBfWRgPVHEFZ
	 I9u4trxZwllolR4y3hnRYRcJGwnH+8IcRJb8HKupoTfoo4tT2cYoUUHO7fbGa8HmHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOQyPrFY;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD70606A32D
	for <selinux@vger.kernel.org>; Sat, 19 Dec 2026 01:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD70606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uOQyPrFY
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9495c633eb5so149360785a.1
        for <selinux@vger.kernel.org>; Fri, 18 Dec 2026 17:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797644496; x=1798249296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fOqKtdJ70quIALmkadcj57Ww6f+vNujAEoB69CtYlQ8=;
        b=uOQyPrFYFQCpeLtnmTpvAu8ox0w2GYui6hTQ/FXVFMCrAqhoepGkY5j+1UNvwMbydj
         vbOzmeAo8zGF6B3X7sLQhIljYF6tUtHXXQAeqcN/mokLnsbgbqjficV9v6enuUlmW/Hf
         7Q37xLXaeJ73Bh7ePYfecoy94nJ9L1b3aXinPDtSVXaQSNHH2VH+JOdReDz+D9LFO4KF
         VIUc8njSTH/YWzse5NCxybq9YHslLsbzkygpf3VnMmhV87dcVL45bXCrmFHOETwSqVUk
         0+v/YMUtLeJKnCsRN059LIsB1KZliDGicMQfKyJoIQXZ5Zl6fQ3OSkUvGM5ngZsP0La3
         Q8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644496; x=1798249296;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fOqKtdJ70quIALmkadcj57Ww6f+vNujAEoB69CtYlQ8=;
        b=iEbXrk80tWbyAnXAWXfFoPHUINnlwz4owuRKe9D+4ugLLFkLxd/RGrhxCRpnbsd0vt
         udliOCMnQYoBtI3KK+M/GyrjDBWZHYECDPHpE0iKP8vWS5rriuNVnRTBQIwpasGO/Xr7
         QS6s5et3u8CBjUGRB3LZ61YRhUcrCR8r/sCFTEyf0ovvR3VHArFIqdxDMVrveKXiQQdg
         9rmI2wMAT7IUdQrJyFM6wVMkqTkvfNWdvDbKpbeIt2sxFV+mh8gky8REkj3WHXI+RpHq
         yy1W+MVb5gt+1hKCLUKrQhvZrlBFd0KHZhLq7DUx9XFLWWhOkeck3qjTZ/dK38pGNbuL
         5/uQ==
X-Gm-Message-State: AB4q+uHGZJKaVhfUaEaBDa/i1dHbRvJ2yB8Dnvuh3MzgFlDw6EEVTRk1
	SqFkqQdW7Lp2lDwdT/KPmIG2M17m9ZeW8b4aPw4SVGeq8fELQOmuLuBrTwP1zA==
X-Gm-Gg: AZFdTZdGj59be+wXSGobqQnfrmbDuO6CMZkvVCZueAcGRlo5Te76wRB7W3ROm6PQH79
	qUgZtTQC9TMfnhwk1g+90sLGSPjqcT17af+io+yoc4NMMwW4JI5gxFcEl6Ooug3fplOGYrh7fpG
	5diq2O8o7ax/KhbSRqXfhQsM5aFp9hF4Yi+IRjgHxA5NddNy+Xi4tnrKVluy4bBF5ER3qW3FZmo
	bnFdxvDPuMrThpG2UCzny3Nzr8bEXMJCzSkuNRQbxnNJLuQ8q1J8xQWkqCl3r8QU6PbG65lLFHk
	MxpHM50XRcZQJ0I7Y/TGINTda5gNBGdQHM8ZPJBcwg3vbhmYXCtMqltINWNUVOKyLQISdByx0Ry
	3EzwjLZ9VeMwqV4fHNh8Di77xdZVgSxLORvKkKoaz6WzRs8RN/PdIHi3dPWJBRqEMklFFx3ZlH7
	c4v5xlf5UiThYobD7cN9fXJtk9XguaUi/WQm8sLkyiFxZJiMkXDIc0hJ0adu29nNWBfy/J8D7Y/
	CKwnZQHE/SDZZCNKLdyBRtFXPvup4w9EI82wc6UUeBItK07OTOeZto/mhOoh0sxxgwko73QAWgX
	Gu6ddQ/jJ3nZj+a4CrYCmOBqa2F/FWygJl1MfNzbS7pzQx29+hOxXiwq7ETEJbVjMzlnESU2aZ9
	jz7rk0HEyrFcibR9AYZxzunh7ICrGwNiN7pNf3fWZDrFwAGMNfKehHD4xoLENculGjt6kDuhqWo
	ykX6gUZUa8FKBXY1OW2PH6po1EG4CVmCtNSMrrODRbhyIUjiMr8sA/29IOgkbv+rdtlXG3SQ==
X-Received: by 2002:a05:620a:450e:b0:94e:52c8:437a with SMTP id af79cd13be357-951dc63424bmr86445485a.18.1797644496483;
        Fri, 18 Dec 2026 17:41:36 -0800 (PST)
Received: from ehlo.thunderbird.net (pool-96-244-147-163.bltmmd.fios.verizon.net. [96.244.147.163])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01cd4b7sm23227685a.40.2026.12.18.17.41.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 17:41:35 -0800 (PST)
Date: Fri, 18 Dec 2026 20:41:34 -0500
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org, bsloane_git@owlcyberdefense.com
CC: Brandon Sloane <bsloane@owlcyberdefense.com>
Subject: Re: [PATCH v4 userspace 5/5] mcstrans: Support relative includes.
User-Agent: Thunderbird for Android
In-Reply-To: <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
References: <20261218171945.1611-1-bsloane_git@owlcyberdefense.com> <20261218171945.1611-5-bsloane_git@owlcyberdefense.com>
Message-ID: <869CC349-56A3-4996-888F-75808AD812C0@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 12:20 PM <bsloane_git@owlcyberdefense=2Ecom> wrote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense=2Ecom>
>
> Adds command line parameters --setrans and --secolor which overwrites th=
e
> location of setrans=2Econf and secolor=2Econf=2E

Minor: "overwrites" -> "override" (and "overwriting" -> "overriding" in
the subject)=2E Nothing is overwritten=2E

<snip>
> +static const char *SHORTOPTS =3D "hfT:C:";
> +static struct option LONGOPTS[] =3D { { "help", no_argument, NULL, 'h' =
},
> +				    { "foreground", no_argument, NULL, 'f' },
> +				    { "setrans", required_argument, NULL, 'T' },
> +				    { "secolor", required_argument, NULL, 'C' },
> +				    { 0, 0, 0, 0 } };

This also adds --help and --foreground, which neither usage() nor
mcstransd=2E8 mentions=2E Please either document them next to -h and -f or
drop them from the table=2E

Otherwise this looks good to me=2E I ran mcstransd with a relative
"-T conf/setrans=2Econf", daemonized, and a SIGHUP reload still finds the
file and its includes after daemon() has changed the working directory
to /=2E "make test" in mcstrans passes from this patch on=2E
