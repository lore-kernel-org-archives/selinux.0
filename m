Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660387;
	b=DA4giuvJcjDk8Jzn3cGGHSGM9JZov86QovoIJpCN3gK0woUiKzpipZpgXDq/XvVrP/CA
	 mVi2CUsd8P7EKS5lDz0Lo88SvU21eM2ZH/bVC/GroyYjcLOxKtNZCxHqW6aZHF+KvknLb
	 E+6M4R4THaOd9c3wFSaVdu9ZAHNKbExmiILUvK3RnAqVKQJEtFdxH5fTYowvFyjhiL1Od
	 COBuxTM/JxOWeIkVBz+wuo3KSgG2g86KTUxXGrPw/9fNR0e80jQwrluV6CNmCx4bBihMA
	 PGPqgv4CEWZh4EYhoH4NO3Uquvng9XL28aUBkjEFcA7r9ztN+/zppv5mJ3xc2tiwPZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=O1O3GOPpD2Mn3KCcPJWcHCNZdrxlWj7s71kdi8KQdiA=;
	b=Eud1IBd0yEbHoJAJG1CTPlaT+i5dtWm6777YKHfjy30asHetgtoPi0/pCXZ3OWYmX6QW
	 73s8rW7R7f5DMGhnGXvCq30q+F/OXJqqoYpC8Mv2TTu9YPCyiKUDJZG4LJqwPeYG/5Exu
	 t4b2Er/T7yXsaD/EoQhcxqoX8y5H80pZ8o+NlYOuVQHmSXyR3WzfCuH9Y0A7ZeDxAFnWb
	 b7pgalGcRIw4FiLXbY9E5TsHem0gu57JwSN9EhEPbIPi6CpVhkCByKx3lGToEjDksrC78
	 37gGsvlWYkxIzVuy0aLlO1L0DE4lOXV1Ee4ZYXb6C55wqyDpQMkP3j2mGItEsqjhS1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RzbYP/Bw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AF1606A31D
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 16:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4AF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzbYP/Bw
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-675617e81f9so3008348d50.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 08:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796660386; cv=none;
        d=google.com; s=arc-20260327;
        b=hArFFaVGoi3OUEeZQDdDG2TjcbwJhNWso/1eu63X4/UAQ7g4ncEKLt+or9u463xp79
         wVLd/dUa4vxJ38DudAoUFpVDWyAGVc5hA4Y+BzOE+Z6gLA+hxPmojsGRQOUHNtX7pUjs
         wUMhzCYele3aip63A0suvd6qBd2VrKec93tLtsefY9dWwHzdRxRfpKpSDMPiuTomhDKF
         d44OvIpMLA8OlBWvlItPyxP8aMOE2QO21RKyws7uPiwesg3cqRuRjfSe3ribKQuD17xD
         7uRbWOhOmR+jCFSlvx4QTMQntgCorztm2c+QCazx5Fe/nv+ez1MJaccXezmS/U+HT6zn
         nm4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O1O3GOPpD2Mn3KCcPJWcHCNZdrxlWj7s71kdi8KQdiA=;
        fh=iL8rwutMMxTF4dZhTlkU/O2I7iBj9Ylp5mV3tV4+Lcw=;
        b=f81KWqvTsmYUNtj6FlWxUbMjmeUTCilRNnV+dXtPVwwInJAsc6LSygmlysL+vvLqEr
         9KGh95wXugTqN4zlqH40VM5/m1eEbT1fZLrvEqrbX2DHmtjFvP4QLBialfAOdLUr0Doa
         EvE8IFaZMrLisXnr0UAdUVcaKyrpyCv6Hs565X+RtO6VgWYHNPiq/CBG/ykY28au+fU4
         nSu1EvZma/Vnwm/CRecgVDjFR68Iz/A+FHYIPnjy8GqD2xxKLwI7k7WHbzwatdQfx/ae
         arYKpLC/BuZxJPwwH27H0hGV3YSGgGIbyzYPYtSeEKtUKQUZSoJp3a+rXGbBXmNSLVuI
         sfqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660386; x=1797265186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1O3GOPpD2Mn3KCcPJWcHCNZdrxlWj7s71kdi8KQdiA=;
        b=RzbYP/BwmsHDpjIyXPWsQ5oj7xgsddOaGD/eQBJw1LJO08ZPBHXIWQbiHvjf2SsuBq
         YhtD9ibTEzMxiX51L94pIsY0SYFhMubT+pPleZIjHTC+2yL8uFv78vpS9H0NMZETjfoK
         EjjYkVq76jpKcxcqrRIgMnvq0iupxigagz49Bb+lgS340UywMKbrX4dN9CjT4gTQgnWc
         DJ5CQRWJR5Q8Akl7oRYIE8KDYHbjeCPNaIbU1I4gJJ2PSmywukHENUqv2YPSG4sjdbvf
         3MxzJ9oerb2frZxwwWlWxSdrOKFCMcD57FerKPeX2yR741ycjIDVGSYY1FOkXA1HWxVD
         jURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660386; x=1797265186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1O3GOPpD2Mn3KCcPJWcHCNZdrxlWj7s71kdi8KQdiA=;
        b=GpZFGUuZCS6SFZILkmg4vfSvNrWYoWgcVyNkeSFYb6PsaQ4EiM9ke+AwWKoRXz3GSl
         QyQYRIhsz77MoiAEZ/iBXswFGP3QXlCFIVkKwXPd1gVlh8+ctttuz0M1FzTHV+Tr04Fw
         YC5tLCyBANiFWkHwyVvF8Q/kgiFhDOvvGr2kyfJzbpzXJ+vvLS/mpib5jcq2HyUKNYrC
         eA5x1K84PwuZXIfdneUhk1CSgBKFhKRe2EMQehM6uUFDNYdEw1PMA/L9pkTGQZlubKBA
         bf3jRpKADv69tBpNyRh+mJkyBvhIaW/0P25X8PogiK/6e0//cvRdsKrxTL8IUii0+Ytm
         A1XQ==
X-Gm-Message-State: AB4q+uF387mQLpmu3BUP7TJt1ehuheYGHvorJ/+DWzyqDIrs3vN3TSAr
	KVohJzXUrcHOdgVJnqjFs4oqbYnyjFd+mjr9KOSJAHrHyv+bI+B2Y2lcJMCFlwgrSuCyN5r9aWw
	D0upg5KR1XBQLFzPsZmOFkBO8toTqAnVx1RCt
X-Gm-Gg: AZFdTZeIkZErNIA/JGs1jXpjtb6xkgQPPddlNZgI2SYbOHptFv19aBzFUKbF1GqhHfK
	1J5pGvTGzoZyVFYhoV4Dv1U/SN+rs98hzj3HIGcbOn6A0iwpaQrTiCXnLwmCV+5Ehy7D2Qjt1IZ
	N78lAJThssvKF00+sleTRdp9c7kJCeb+uQQHrnfCFeMQUI1PGQhzR3nW/xW+vgs15lHKUmqawfd
	FuHzDeoOocZiRLK/XEcnMQS+K8FYqhoxDbWi3LxObbM5a4ZJ4iOmc60sr2HY7HBj6+QsjHGFwq2
	mGOgho0hRTC0vGbqmofp4tcWXLfPwuBm6w/S5Z5sNLMncn2dtZTycn58m8FA3gL9UklUR84h9YV
	anwwI1ozFFBr8c2lxwUNrx1JaIQhDTidohSNLBXSwkYLb0+6ISr+qQlNEUAFI5DhK5Cdw7CUVlU
	9+Yg75r8L6H1t8ZKfAJxhXvbQcJFLiHxI9OWQxbjPGH6hxIPRjKEm/S4X/Lg==
X-Received: by 2002:a05:690e:4890:20b0:679:97d1:4378 with SMTP id
 956f58d0204a3-67f6ec82440mr2812638d50.51.1796660385665; Mon, 07 Dec 2026
 08:19:45 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
 <20261204222139.1488541-1-vmojzis@redhat.com> <CAEjxPJ49c18-UzMcqizLKmUwtwWywRkyRBvJPnzixqsyxJMsKw@mail.gmail.com>
In-Reply-To: <CAEjxPJ49c18-UzMcqizLKmUwtwWywRkyRBvJPnzixqsyxJMsKw@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Mon, 7 Dec 2026 11:19:34 -0500
X-Gm-Features: Aa3M54qO2_73qX9QHkLluqLbvFgfBLfUn7eLiNS_VEt-H-X0CO13IeQm8X4iBd0
Message-ID: <CAEjxPJ53WcYgD-Co81_z=fAeXZkBTOWHapTT+CA8HuP3CxwF3Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
To: Vit Mojzis <vmojzis@redhat.com>, Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:09=E2=80=AFAM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 5:22=E2=80=AFPM Vit Mojzis <vmojzis@redhat.com> wr=
ote:
> >
> > Thank you for the guidance! Your suggested fix also resolved the issue
> > you described in the addendum, but only when served as monolithic polic=
y
> > directly to checkpolicy. When I tried to modify it to match the
> > other tests I had in place (split it into a base policy and a separate
> > module that are linked via semodule_link/semodule_expand), the resultin=
g
> > policy contained the write rule again.
> >
> > I have to admit that I'm out of my depth here. The third patch that
> > appears to fix the linker issue is pure AI creation, so feel free to
> > disregard it or fix to your liking.
>
> Unfortunately, your new series still fails to work for
> declare-before-requires among other cases.
> Apologies for not finding it earlier, but it appears that among the
> ~300 fixes sent to us by oss-scanner, there is already a series of
> fixes for this bug that passes all your tests and the additional
> cases.
> I am going to dig out that series of patches and post it separately to
> the list, and then you can follow up with any of your tests not
> covered by what it produced.

BTW, Petr has access to the full set of oss-scanner fixes and can
provide you with a copy if you want to avoid future such conflicts; I
have been working through the security fixes first and hadn't yet
gotten to the non-security bug fixes like this one.
