Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797872924;
	b=PSJtwa2J+wj2Ik17/ZKCPDBS64pmJoQfwYwJNSork9xG+65Rr0W8E/KKjeEnAHO9styw
	 +MyH1t+BzR/ROfwL+oQi3e1QOeEcLBzdLrNaqFVekWZ7/ltTo6aYL2YjynFTasrWooT1d
	 HBr7Dn/pzlsaQ2FiBDiuniCJzWHY4tbVklMjzhxKg1n5U8MPbMgfXKoo91cI76PCAC1lT
	 nLYnN0lnsHiG8OdRlEN3jwZASODCWAw2GksYK2yQ1z3XN5byidsYm+PAd62EUkQJ8eshU
	 pT1wSwl/zTuPTvT4CJu5Nszy/N/fqr5P68wtWoxWiQRPHCwKFNfaFARPKUgsm87Pi6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=km8Z60z5RDnypm8VfRGEEPKA0InFqgen++Yv6hSf920=;
	b=ihXZknuu38NBaV1Bbi1wM92LMrEzfqdJ7AKrD52Ad8S1jfj29JiGW2wPNmTMTZs5obej
	 GcS5gGY/P7JlSa+Y+BgHN8R/ejdjXSorkefQCEPrMQ+6aPmHoYWQ3AewSYag0t++pxzpe
	 tlhhPYcEp5lkb7oR/AniVNeXeBsHq3TJIe8Z0ZciXCPAGWHQXX6HZRJTqNjbJ8qiu5UOu
	 WfgBUzaQOt50nbKwirlT316Cq0/ECdZdIEeivQgbU3A3Jw1Udyt6rUj1g892Di2oBaWcw
	 KnTgnG4Qw69jhO9HnJI4qZ5/KoD4/0JF2Xj0t13hCg9oIm9uE0VSf9vL4iNTBhGfIzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I92dQAoz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B592606A31A
	for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 17:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B592606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I92dQAoz
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4e04eda5aso32607717b3.1
        for <selinux@vger.kernel.org>; Mon, 21 Dec 2026 09:08:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797872923; cv=none;
        d=google.com; s=arc-20260327;
        b=nLZf/acZrjFYMg5sAFujTNyr0RxyeuWxrnYxjbed/DoRlYgqm56pobwrt+sGaslVQJ
         iiDYIodPP3N42t4uznIXgozQfT6mPvEIJRtHBbVothlsGbz2abPn6ZpQxrXIZP9C6+rV
         u9vPM03ivNWRNy/ZvKo+Bc3hQsOZkyXJgtGKxIxuM86KBSNgswkKcPD2k1RZI8CCpxOb
         weWyKrHhbJQf/qZLD/TAcdwHmxsYeijEK0DfKQfpUEKTsIrs52wzWEv6HLOdtIqTlUBb
         XW9iDvYY/h/oSLwFINp2zCdeVtGtQJelooYf3F9HEUIvM/+2rANgxuQh9JnHjn4+7sU1
         jskw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=km8Z60z5RDnypm8VfRGEEPKA0InFqgen++Yv6hSf920=;
        fh=Z9YGLmRicMzkZN1HkunrZwRski12U+PJYJ+35ggLvR0=;
        b=DarWkDTGpWoXMW2kMj6fyJOPJ0QPzUpEQvwIXlerz1tTTsrsNBln7xS4TacTFYC1Uq
         YTKBjT+DSdF/Uve3yNc8cqKXhO9sJAsOEYqn3to+amJu6fIaTWLz2sBTLwd45X66ksf2
         mhEKdZzrc1dPgjHqNdX2qxTKMOpfZhc/MuRTX/KUtf+Fn77aHir72q+s03rXqt28uDqz
         qGf9bG0/8HBM+Udqv9JGdihpXI2IaYHVi4ISFvM9jWiKoBQjS+f17zX2e4NTM1tzvYiy
         jOVW8VYadpyQ6sBH4bZogVpM2AjpvCvu6zSrkxNpYI7pAmAJ/KFGBLYkyZbvFyBYE0FV
         rC5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872923; x=1798477723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=km8Z60z5RDnypm8VfRGEEPKA0InFqgen++Yv6hSf920=;
        b=I92dQAoz7EjGXG7S1PFYV0Atl+rqrvouEmXLVHzLtS/Lx5ffVRfNnBF51hIBx7xLUm
         n58bDGLUn5agRRRx+fsrSP7dlKrsAUN6dfLKXSBsdCbsubsQ5Bryw92n9Gc6SySFO6fN
         Jp/EcyAOOAScBciEyGCjQqoQFF1KsYO19mGRezOtwWgboPAkW1cegJoPpwSwIYUzIpks
         /zymrjLL79S5NKCrhJoFaPr4btUS6J9AyDyoH/ZhwCHJWVaCa/WKPAsY4/6sdsZVHHEP
         TI463C/Iz4N3rBEJaXviC3rE4BiaZac853kVywgUTlT0hhDTJ4Po+Gyd9n+6CEdg5m4Z
         Sg/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872923; x=1798477723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=km8Z60z5RDnypm8VfRGEEPKA0InFqgen++Yv6hSf920=;
        b=FjtPsDyMWXcf/7K5DuP/4J4RfkRWO6q12Xrgzb6TbXk9++wpXIs4x0YRZmfumkEdpQ
         d9IZQKDGQi7M+QoY7ztrU/XbQemj0q+nw42o+BXhOjQjYiOUUuQPPvz8sejgAtqqlZrC
         wp9cw1XyuqR8efsuc+jrAwMPLozmA/9tAuudaURutcW+pJTthnWO71eGjuftq4EMrDkG
         IkIhqPnuupgseZxSHr16rzPgqJA29QiVBTi87pbSgmyyu3+CW/qrPJM9BGSqBeOQSn8w
         5iyhs82yva1ThN5+wQlX0rI2va5l1Z1J+vu1nJdv1jO0ifEDcb86mURAk3rno749JzMU
         549w==
X-Gm-Message-State: AB4q+uFker22GKjfaTFM3wd6waM4zkOPZGU0v683b6HJsc4yp30B1VJU
	j2yNipzhvGQSWEpTXJTQqnUlGmEA65qblfbwE2lS8WhaZTF8/xVFTP7dH1SojpiXHry74frz98U
	StaUJrigKTtpFQ73qVeT8d7O++0BRnf8AxduN
X-Gm-Gg: AZFdTZf9cVGlH3SPKqcXVzWykeK5xCMRIDaOhuevfP+aK0rbyLH9A4B0MZB/DJLwAzf
	HgkIvEJ3vnqEjluqaD+dyLhr4eAuF9sl+AaRnfj+dUVIKxH0h3RdDxFBMuJba00+4nUlN6J7PSB
	i821GbF477kHsdWR7MsEB6WlLJCC+lSyJb/v1NhcdbO0PwEcUHv0sVvK8lM0CgKXyEXKImvTmD1
	q1QmmSuIM405f4GsFsxL1LxBIheqBK1LvTlat/E9wgLwT+BNRd8zhRDS4LZBIHnAhJ1IPsI6v1D
	XGP1mV6fbApEV7MAhGiSKUjKkkTEuW4U2p0wGtjRqXxsfJZqudeasDTkQbVS1dQzZohtyeivQaq
	428YwGdeeZ3+Gavj1z14mI/nCPrZqep2nLIRdVBxdwGcVQrVl/hcHgDbWPnVE3iLeCCLx1aaINy
	q9LRS/sjpcz+Q5g/5gMgPPrI1at3DoVyX/8k4E/wuQgPqsvWhNN3ceyyhDu7NIgIYRjx3shEOho
	2LMzf3V
X-Received: by 2002:a05:690c:a614:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b8e33a8fd0mr23119757b3.30.1797872923125; Mon, 21 Dec 2026
 09:08:43 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayeAzKLfdmkanHsS@localhost> <CAEjxPJ5MUzZHBRa=AtP+q=D73yO_pXSPRZkVM3a=mMyg7vzgGw@mail.gmail.com>
In-Reply-To: <CAEjxPJ5MUzZHBRa=AtP+q=D73yO_pXSPRZkVM3a=mMyg7vzgGw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 21 Dec 2026 12:08:32 -0500
X-Gm-Features: Aa3M54qKrMefQ6O0PZRYd5wpnJY0RYIGRgygqds3Asjy93rjP-951LZMfyeQvGk
Message-ID: <CAEjxPJ7SPuteeJn_3G1-pOMjOQTvB_PMOQbNzLWt8utrhDJ+oA@mail.gmail.com>
Subject: Re: [PATCH userspace] libsemanage: add unistd.h to modules.c
To: Yanase Yuki <dev@zpc.st>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:07=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Sun, Dec 20, 2026 at 2:16=E2=80=AFAM Yanase Yuki <dev@zpc.st> wrote:
> >
> > libsemanage 3.12.1 with musl causes the following compile error:
> > modules.c: In function 'semanage_module_find_path':
> > modules.c:582:21: error: implicit declaration of function 'access' [-Wi=
mplicit-function-declaration]
> >   582 |                 if (access(path, F_OK) !=3D 0)
> >
> > Adding unistd.h fixes this error.
> >
> > Signed-off-by: Yanase Yuki <dev@zpc.st>
>
> Fixes: 524a85f05abc ("libsemanage: add semanage_module_find_path() and
> use it for reads")
> Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch is merged.
