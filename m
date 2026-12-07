Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670860;
	b=Y0i7LYb76I/Un0494PVHrtUwyTqxUfFnqWFyP9u9cTvTBuljzS6FAmnJqhoVdVad3X9Y
	 MjBaqUidOHRxLISDFriaxDnfSXnbXi+8ijHWI3ZM7JvkB9GMTmDIEvp1drsvdAGerfkX/
	 t7DobPz/8X7BNGbXaV5die32E5ID5RjP7Tq8/lQBnMQmrUN+8VZIWf6EmpxL3/CvxBOkK
	 e5K4HrSiFXNPYDs+tNbc9nrHlRwJ+VPeWSWgeew9anV8zdI2dGf1BteL95wIMOZTh+td/
	 TdD/vB7l8K+KIftaJnRNFqxo3cDmn/GB/DpuG+gSQOYrraX+Ow9rz7K90JRoO+Dg1Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9yOHoyOh+U38KfZZ1SWIgpGLOBBIkfPG8H37tqnYX6Y=;
	b=QF77Kgo5JQVgOY6ddPMmMWTPHy+ymT0E5sRbdyXbTNCF1X8fuDPo+Pb1R8ZNnSHfH44C
	 o/HM8ps3OBEH1A/Dj7zHU6QeRXooFvT5sCz0AMuN8aBsobJtcKkOZEz6DLFWBFX+RYTuf
	 39bunRP8GAFA2LQ/UXvxs+tXVHATY9PYADgEMMZj0BDwEW1iiSt6xd4sZuD9dyYWwTJJf
	 EIkems4iRaiPhsqCjfiie0jHo/K8UyeZJdnNWWlQ9aSPOJpVfHhFGEIp9u0OVsDHo509I
	 E5Prc9zWRhBpCEZ2GXd9U+xfkKbzSMnFDsyg0DX4shwjY5XgtH8egBMIIHZ7N0cDchg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ieee.org;
	spf=pass smtp.mailfrom=ieee.org;
	dkim=pass header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=boTpKetw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D9E606A32D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 19:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D9E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ieee.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ieee.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ieee.org header.i=@ieee.org header.a=rsa-sha256 header.s=google header.b=boTpKetw
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ab5e64742so1949180eaf.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 11:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670858; cv=none;
        d=google.com; s=arc-20260327;
        b=k6Cjopt7Atqm+td95hoWG+5HL6g/VwAolrunugfb//URgf42Pc8uQl3IIc3YT88+/5
         ASUyVMXQj92FJGfD5WnblI6U1eIJ2PLLQKHTmkvyThwhVS5rK2wH8wCjJv2ghQ+PS0li
         GpO2zfy77hTzqD11x4pHJdglUL28sAhDb2zjw487QIwBQ5MAjT5++q3bq+LGyjUA4aXM
         IewoDJmc7lrobiZzgF5wNJxcU39WNzMzdQ6oTLcRwsGOLoBLPBBcCvFkbI+x31lCsxYy
         CnX90ieS1IcTe+DB9qMnBbnmRktqdzsBi/2AcouW/q1XwSqbzGPYB/MmCH3W5fgSGtWR
         u9sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9yOHoyOh+U38KfZZ1SWIgpGLOBBIkfPG8H37tqnYX6Y=;
        fh=nOcPTm+jzSpUJDDJhvsoEQt/GcMQFmPB1BDsWNtwPZ8=;
        b=NGN9Op7xxgPBCNlvjL8b0T54FwvBCVUERxZHVat3oY6meoMDcoW3vjvZA7d8Sm7smQ
         ryoi44YO0IWNf0xXJcwUamxAoazuqgq854kahhyp0VTDksfTlYsBVPWfdVNM7JJ9Og2D
         DWygL+4ZsDoWGOXGSSpnqhKB4jrSlxg/7vJEyuAekGNBSrEtZLqEluzh9uxW2L4UNBGn
         noDK/0GLjTywe6PsZGKDHJ41WIbswS2+BMjwI+FO3QqhEsAfreN4nzd8KhTsyUAjWqGA
         3D7bVhcODkXH7Gecs02WqtZ0Zn/EFdPhJ5vcL+2mLkcuyREh4XLF6Gv7aA01AiAMw/ay
         Zauw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ieee.org; s=google; t=1796670858; x=1797275658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9yOHoyOh+U38KfZZ1SWIgpGLOBBIkfPG8H37tqnYX6Y=;
        b=boTpKetwGRbs6hwGFFVaVG24Ff8GLmIcjhvsyC/5c6ji5tFM2scTKaKdIwqc7NGfvS
         SVWjJu5ulYFVr8cM6FrpL/26/8XLHGf/Gnh3800yKLdCbXW7ChtwBNrY588Vlv5rVD3t
         yU2NxOuAMjU9hAHVlPcIEPgAyoGN0LchXbz1A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670858; x=1797275658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yOHoyOh+U38KfZZ1SWIgpGLOBBIkfPG8H37tqnYX6Y=;
        b=slgeWIz3Pq8QeJ8GZb37bSf2CostY9hCgdv+CSerquCvnO5Xx0Z2uaBDUBcdSy/FLm
         1YRaT1OJlqcGjuNMsb22AxfOeXJVzSJtpYFeI1eGr1JnPzMg0zodnRh/GL/dCg3+Ohm8
         7ZvWjDXIxJzMC66ABcHyxBpS2oXMhrAngPxSaX+y1lANrouY9bFmet2Z8rwrVQqjxx58
         uZ0PmJsSMGE9VazB7NnJ6tMiHLrjrzzBusxUtDo0UpOFmeS62uu/W4mOI45lzkFXYMS2
         vgSYKSc47NVfWTgA5fPOPEFvKTK2n0l/G9nV+VbSbDYFrgnMYA1ZR/yDHvlUdk6jUfuE
         llaQ==
X-Gm-Message-State: APuU4Z9zY4gt+ky4kUrePvcRtAQ6Ru6QDeTQ9kp3uD0CxHiQPYqM0z4W
	h6Op06FzPapbMedV8aT/CO4R0y+rhZ9ARBhzCuXuvLMoVnGWIfJcRGSt59i0GlPLgAxXdsr8nTS
	GDDHul8lPyFkyYICnyBtEq5cXzfSN18fbB7HqlVoz
X-Gm-Gg: AZFdTZeJgawgx7n+x+hPDO74HlbOa0on5cYqwBIRNRNaTzxsfKyM5ece/sP4Pj3Zc/D
	/C8ppk02QclUlrqxcd7nNgmOD+XADDcK+bWxX8dJoV9+vys+jRG9nH+OThmd2uz5Y5G3wPo67gt
	QmYZVhPm9FPmpnhulHVxbGrVxyuB9j2/8BjFvk0UAGEVZjshYSPgR78xRZIRRur7kUWKwhu+g12
	/6WlpbBKahjg+wnGuiEJFiiQsVON7g/K3FPj6ANjTbtGjMD+fY787PWJjbXKDt1s8+4Gw5ec+Oc
	4eV942lExyUuraUlx+s1ttcIIR6wu53WAusIAAUX/avk4R63QXALjvzS52ceMVaXoYRYmAk2hCL
	tkcinOoo+k+vATfD/ooAMu9nTvZkoKblNeCV4effSyHoGY7AQFUVC3nl1hilsb+vOx0HGiA==
X-Received: by 2002:a05:6820:f006:b0:709:f34e:e46e with SMTP id
 006d021491bc7-71bf1aced59mr8481483eaf.1.1796670857649; Mon, 07 Dec 2026
 11:14:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABqaJzoaJMVNNg+BdKrg0O8NUDsRy2R=YGotTG6c1zHO4ySMNA@mail.gmail.com>
 <CAEjxPJ6v+zSKsPYg4zdb0sY1UTT50Dj2QzXmXpX2KprG9k+n_g@mail.gmail.com>
 <CABqaJzrWvv2k8Uyy8_c8Fc-9dkDegmerJ28nLp2YqLJDoEzLkg@mail.gmail.com>
 <CABqaJzr3FYC5=JwVftAioh5VEfHEF2xec8iwD5GKAMSekO6fPA@mail.gmail.com> <CAEjxPJ53uP-sSfr5FfRdkScJmXAx5mnwdWLGRpj3YD1YEzvi4Q@mail.gmail.com>
In-Reply-To: <CAEjxPJ53uP-sSfr5FfRdkScJmXAx5mnwdWLGRpj3YD1YEzvi4Q@mail.gmail.com>
From: Daniel Tesfaye <dl@ieee.org>
Date: Tue, 8 Dec 2026 03:14:07 +0800
X-Gm-Features: Aa3M54pRHRN7aKmjFeSoEJc0zJvdUkZb7uyrRCRBaCfpAt3vzYa3-ROd7DHctWI
Message-ID: <CABqaJzoWcJZEUi=E_CXKut1zvohpR4sL+=Wh9+L48apc=N2mCA@mail.gmail.com>
Subject: Re: libsepol: sepol_node_set_con() crashes on an unset context
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi

The only reason I have sent two emails, is because the list rejected
my first reply because it contained HTML and sent me an automatic
reply saying my reply was not delivered. There were no other
intentions than this.

Yes - I agree per the security model you pointed me to.

Best regards

On Tue, Dec 8, 2026 at 2:44=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Mon, Dec 7, 2026 at 1:09=E2=80=AFAM Daniel Tesfaye <dl@ieee.org> wrote=
:
> >
> > Hi Stephen,
> > I hope you're well.
> > I really appreciate the quick reply.
> >
> > I am terribly sorry for the late reply - this somehow got left in my in=
box.
> >
> > Yes I agree with your assessment per security file you sent.
> >
> > We would appreciate if you could handle this - we just ask you to
> > confirm for now that this bug is new/and will be handled as it is part
> > of our fuzzing research.
>
> First, try to remember that on public mailing lists, top-posting is
> discouraged and pruning replies is requested (i.e. reply inline after
> what you are replying to, and delete any extraneous content before or
> after the portion to which you are replying).
>
> Second, this "bug" has been present since the initial import of this
> code and it needs a programming error in the calling process rather
> than untrusted input to reach, so it is a robustness fix rather than a
> security one, and not a very high priority one for us at the moment.
> Maybe when we are doing dealing with the ~300 more significant bugs
> reported by oss-scanner.
