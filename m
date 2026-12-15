Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797363946;
	b=Eg3Qbe2w28QFk39HQIzU5Eh0P5voH5xbE+cjzbPIqRzvR+K+WdFLjdc0B+DMbPv0KHmv
	 3ucJe68J7nJuCbHsDm79P6ByPM+2jTdIMR4q17Iebwr3MxBWY2icWCD9rC9UXYHzbKfj/
	 EeMASycMA0/r1Du/slUpfbeZkQfhWAvVExCAWauMXDdehPfPz7IG06hkC+VEvx/qK+/Ul
	 QaAb4fUgbr5WjJO9+qQKN6+QCZawCkRumx2X7DHLYDiyPzQOngyBOKWAHOSOvQ6tbMLOj
	 9UcgwBqeYZzAujFMlbdBFJwUfHDG3VMj6bWH/giQKl1oYQnqiB//DH/oU9sy5lCPrqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aGcYAo3QFtX0yBIPEHKVOzVu6d2y3DGMxZ3vol3vlFU=;
	b=R0I9zaldsn5vW3idCUUkzVgh2atA7kbk2iY0NBptt5eS774vQGV+tMuJe6/iw9mmt9/d
	 dzp0aFkdHL5nnApEhazpCpHISAX+hGNJnyGUKyYUscdnlEm4R9lHad/H46029ZXt77U6u
	 4dNghz+8bFAhry3B0FI+7MP2lbd6r/7NhUsgzGXW4ZYwk0YYOmCglNhyqpN+7pDgSCcrd
	 RQYvnD9fQuaWZErMx+LKt9tQ8fbCzVEwzxIg4jgl7dZnvawl4x/cg+Oo2YpHh9ILSiXDi
	 u3qHBwECV2L39BZBgmz1I/Azw/s57NOH2hEAi/Bcgac86iTaBvg7QHs84bN5Av/JMIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPUrk839;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F27F606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 19:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F27F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FPUrk839
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5f67966adso12209977b3.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 11:45:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797363945; cv=none;
        d=google.com; s=arc-20260327;
        b=rBrOh3xDUwtgHAN+spGTHWLj9XWZ3DiIGhKx1acqUwsZEdB2h2tH5WNoDVosAvJqSV
         DZQAOn9lTZh749+xbrL5WdlFBilSTxNM2wb/O/cks2vBVaSKIstcOpSYKUjTG2TFEiUg
         vYdTUCrzxqaeReqe8FIMwKTmUtIfWAoWGS2YxTg9iLDaPyt4A0jxkbSBSr4+Q5lEMfRf
         qgpzQbXE3WejGo7fDwhtde4k880J7HtVJvrVaVc9AK9/sXDl26ErQhR3jc822c7zOiWG
         HX0tb7U9WoJLHnGJ0ihzLVAkQQmEP0zF5ttX14hA5BrrpjPlOCdomM6iJ4lX6y91WXo2
         mLYQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGcYAo3QFtX0yBIPEHKVOzVu6d2y3DGMxZ3vol3vlFU=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=XsdJoZdXpH87iZ2OBG+fFQDVRKB6Q49TRAWs0oporDk1l3TnSM+2bsGx+TySoL31DW
         DxSSzifi0x/TjpvkalE4JD6eI1C8PuQqAgXXej0nrye6teMXS8dBdWS6AIf8qebC6QWy
         JZsb/dI4DR1bOrCp49h9cLrUJmQHXosr83b2wV2A03JYbbNzyC8lfgSA+cugerSWC7bS
         G4yRYVE0WYValBonoMOJ329utdUH0WZoGXBbCbNx0SLvsJro4sZUnwMx+u0TJJ6YR2qE
         92wh8C/MbTy1JK4FE3Hu+5An2KfjhO23R9iU2DQyoOF6z7QaCwPOBYrJPmYcHWo82ua1
         Yz/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797363945; x=1797968745; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGcYAo3QFtX0yBIPEHKVOzVu6d2y3DGMxZ3vol3vlFU=;
        b=FPUrk839JOIlM6qYu/DvdOJJlXAyF2+TBv0oRkifNV6bktR9FT5Owp3zWN5/xUHj0T
         dvmYX/b6VI+dQENqA//+O+/nFVer8pOz8XEeF/LdfRueTm/fSCYwAKLF2f39JKPi91Uk
         1kiJeJETVs9ZcOY/moW4ZxFdqbS7bsXw4fwsoa+lNciX9QMIeuLtS1u6WNL5/ZCRAz0q
         Mh8rwGV7M3kasFhOiggmmX0PBm9TYMiOtZ4DyIP9D5XLsjpQJzKhm/Vm1MrIZuAlhHXd
         EpvJfD4R4mZ3L/HWigoGlnjgCCOVScdWWP7x3kK5ji9Byd28seZPcjfNwYXBhY5I26FO
         yMpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363945; x=1797968745;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGcYAo3QFtX0yBIPEHKVOzVu6d2y3DGMxZ3vol3vlFU=;
        b=DvCx4AKIphTp/GQz9CKLb8zImAPBKqP8bNyyULfecO++amXp+pbJ3BTTuVbYRaDdil
         1IZpO3a9rIUl32+s3baYnXAYgi7lfqxbxlucJDYYndcg5XUJJns4SB95Xc8pDe5R62yX
         f+ZsO4K7eHKxnWtejR//cr+/I0wF3rrLEdtMj1zTnN21Evm60R/YE04cWpl162dKm8jJ
         43aZ9QKwzi3OEjfoOcqH5lRaQwMxZogK9czajtFTU7wmR5Pacey2Y+gjKho4rDwLewS8
         QB4EoOzixuPw7Hq3cbAv64iZE2gGokznFOrBhNgjifK3hFxECMDje+fXgza5aP2hfSR6
         GRqw==
X-Gm-Message-State: AB4q+uEsHrUvSDTfcb1So+sVt/HtktU5qY7shA175kS4CJaq28WpaxEy
	hofyZLlrtV1MCXYa6gEarJR9NKUyFieN1dvH1ZY6HqdsC+nu7pBwXOUep8GTzy/cT70vCjLVPwc
	ruTxoAyMWVDuV8/PvK9orzPfd/c92SGNk/89AzCs=
X-Gm-Gg: AZFdTZdZUK6xj2veEHCiC1WpLUI9HTYuL09rMP3DZ29jf8Okfkv7+4SfsjCzPDA5+6n
	kB0zb3CDy7iZY9Xsx5hPiOuqkLEsrupAB1TZGw41AyNamwQOlkwbNTQXJEkqlbDktw83ICXDxIg
	Rikvoa8fxQ4c2LMrcyW/hWtBWBzWAPtp1UCJpN7IHM+ZUQnUGAJ511meYQyklccbnxDW0jBeCZb
	6zQtpihB7Li8N51miUvk4PnOSFZ5XwT6n5vgrgePxBmrx/ZKqcykBVlt0wsqJ78zmLv4/YuXu2L
	elmuPpkiqLUKFWifTKRBOKIc3jyM5BTw2LS6JtYhh/HnPikANhAOX44DTT1hgiKV8ul1L+mAE35
	PZwJfiZXD4eXYzTwS3i2GWkJ9dVccd4VLplME7RhquRGNDUNotCjBYE1CUVzeyryovBqc9S6EOA
	+zseHTRVCknl5RMAw0WB0aBSkZcoMClOgmdFyatyKWgfcsCCIn/DqqBVqryE+yT18DZp3nW4yIP
	xjsnl7wuw==
X-Received: by 2002:a05:690c:e157:20b0:8b4:e36f:4d55 with SMTP id
 00721157ae682-8b7bae6324fmr815787b3.4.1797363945047; Tue, 15 Dec 2026
 11:45:45 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-10-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-10-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 14:45:33 -0500
X-Gm-Features: Aa3M54oKPJ3ykFbC-YOIKW-Qdj52MeycODg6Mm7G3eE_MEVsRznmZIKcBxAOfzc
Message-ID: <CAEjxPJ5vr6ZbDjb0FVdzCJ74-=oraNhFQEzo08132cZwyf+3aA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 09/17] libsepol: add public policy
 constants and policydb property getters
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:06=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add sepol/constants.h, which exports the AVTAB_*, OCON_*,
> SECURITY_FS_USE_* and related policydb constants under an SEPOL_
> namespace, so that a caller can interpret the values the introspection
> API returns without pulling in sepol/policydb/*.h.
>
> The internal headers that define the unprefixed names are not changed.
> Instead, policydb_public.c has a static_assert() for each of the 79
> pairs, so the build fails if a SEPOL_ value ever differs from its
> internal counterpart.
>
> Add three getters alongside the opaque-policydb accessors already in
> policydb_public.c, each mirroring the sepol_policydb_set_*() next to it:
>
>   sepol_policydb_get_vers()
>   sepol_policydb_get_handle_unknown()
>   sepol_policydb_get_target_platform()
>
> Document in sepol/policydb.h the two conventions that hold across the
> whole introspection API: the shape and end-of-iteration contract shared
> by every sepol_*_iter_next(), including the rule that a policydb must
> not be mutated while an iterator over it is live; and how the API
> reports a policydb that has been created but never loaded or expanded
> (uniformly as an empty symbol space, so that a caller is never told a
> symbol exists and then unable to retrieve it).
>
> Harden sepol_policydb_mls_enabled() and sepol_policydb_compat_net()
> against a NULL policydb to match the rest of the API.
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/constants.h b/libsepol/include/sepol/=
constants.h
> new file mode 100644
> index 00000000..e92fc3de
> --- /dev/null
> +++ b/libsepol/include/sepol/constants.h
> @@ -0,0 +1,115 @@
> +#ifndef _SEPOL_CONSTANTS_H_
> +#define _SEPOL_CONSTANTS_H_
> +
> +/*
> + * Policy interpretation constants for public API consumers (e.g. SETool=
s)
> + * that need stable numeric tokens without pulling in full policydb, avt=
ab,
> + * or service API headers.
> + *
> + * Each SEPOL_X has the value of the internal X (AVTAB_*, OCON_*, ...)
> + * from the sepol/policydb/ headers, which are unchanged; the build fail=
s
> + * if the two ever differ (see src/policydb_public.c).
> + */
> +
> +#include <stdint.h>
> +
> +#ifdef __cplusplus
> +extern "C" {
> +#endif
> +
> +#define SEPOL_AVTAB_ALLOWED 0x0001
> +#define SEPOL_AVTAB_AUDITALLOW 0x0002
> +#define SEPOL_AVTAB_AUDITDENY 0x0004
> +#define SEPOL_AVTAB_NEVERALLOW 0x0080
> +#define SEPOL_AVTAB_AV \
> +       (SEPOL_AVTAB_ALLOWED | SEPOL_AVTAB_AUDITALLOW | SEPOL_AVTAB_AUDIT=
DENY)
> +#define SEPOL_AVTAB_TRANSITION 0x0010
> +#define SEPOL_AVTAB_MEMBER 0x0020
> +#define SEPOL_AVTAB_CHANGE 0x0040
> +#define SEPOL_AVTAB_TYPE \
> +       (SEPOL_AVTAB_TRANSITION | SEPOL_AVTAB_MEMBER | SEPOL_AVTAB_CHANGE=
)
> +#define SEPOL_AVTAB_XPERMS_ALLOWED 0x0100
> +#define SEPOL_AVTAB_XPERMS_AUDITALLOW 0x0200
> +#define SEPOL_AVTAB_XPERMS_DONTAUDIT 0x0400
> +#define SEPOL_AVTAB_XPERMS_NEVERALLOW 0x0800
> +#define SEPOL_AVTAB_XPERMS                                            \
> +       (SEPOL_AVTAB_XPERMS_ALLOWED | SEPOL_AVTAB_XPERMS_AUDITALLOW | \
> +        SEPOL_AVTAB_XPERMS_DONTAUDIT)
> +#define SEPOL_AVTAB_ENABLED_OLD 0x80000000
> +#define SEPOL_AVTAB_ENABLED 0x8000
> +
> +#define SEPOL_AVTAB_XPERMS_IOCTLFUNCTION 0x01
> +#define SEPOL_AVTAB_XPERMS_IOCTLDRIVER 0x02
> +#define SEPOL_AVTAB_XPERMS_NLMSG 0x03
> +
> +#define SEPOL_AVRULE_ALLOWED SEPOL_AVTAB_ALLOWED
> +#define SEPOL_AVRULE_AUDITALLOW SEPOL_AVTAB_AUDITALLOW
> +#define SEPOL_AVRULE_AUDITDENY SEPOL_AVTAB_AUDITDENY
> +#define SEPOL_AVRULE_DONTAUDIT 0x0008
> +#define SEPOL_AVRULE_NEVERALLOW SEPOL_AVTAB_NEVERALLOW
> +#define SEPOL_AVRULE_AV                                    \
> +       (SEPOL_AVRULE_ALLOWED | SEPOL_AVRULE_AUDITALLOW |  \
> +        SEPOL_AVRULE_AUDITDENY | SEPOL_AVRULE_DONTAUDIT | \
> +        SEPOL_AVRULE_NEVERALLOW)
> +#define SEPOL_AVRULE_TRANSITION SEPOL_AVTAB_TRANSITION
> +#define SEPOL_AVRULE_MEMBER SEPOL_AVTAB_MEMBER
> +#define SEPOL_AVRULE_CHANGE SEPOL_AVTAB_CHANGE
> +#define SEPOL_AVRULE_TYPE \
> +       (SEPOL_AVRULE_TRANSITION | SEPOL_AVRULE_MEMBER | SEPOL_AVRULE_CHA=
NGE)
> +#define SEPOL_AVRULE_XPERMS_ALLOWED SEPOL_AVTAB_XPERMS_ALLOWED
> +#define SEPOL_AVRULE_XPERMS_AUDITALLOW SEPOL_AVTAB_XPERMS_AUDITALLOW
> +#define SEPOL_AVRULE_XPERMS_DONTAUDIT SEPOL_AVTAB_XPERMS_DONTAUDIT
> +#define SEPOL_AVRULE_XPERMS_NEVERALLOW SEPOL_AVTAB_XPERMS_NEVERALLOW
> +#define SEPOL_AVRULE_XPERMS                                             =
\
> +       (SEPOL_AVRULE_XPERMS_ALLOWED | SEPOL_AVRULE_XPERMS_AUDITALLOW | \
> +        SEPOL_AVRULE_XPERMS_DONTAUDIT | SEPOL_AVRULE_XPERMS_NEVERALLOW)
> +#define SEPOL_AVRULE_XPERMS_IOCTLFUNCTION SEPOL_AVTAB_XPERMS_IOCTLFUNCTI=
ON
> +#define SEPOL_AVRULE_XPERMS_IOCTLDRIVER SEPOL_AVTAB_XPERMS_IOCTLDRIVER
> +#define SEPOL_AVRULE_XPERMS_NLMSG SEPOL_AVTAB_XPERMS_NLMSG
> +
> +#define SEPOL_RULE_SELF (1U << 0)
> +#define SEPOL_RULE_NOTSELF (1U << 1)
> +
> +#define SEPOL_SECURITY_FS_USE_XATTR 1
> +#define SEPOL_SECURITY_FS_USE_TRANS 2
> +#define SEPOL_SECURITY_FS_USE_TASK 3
> +#define SEPOL_SECURITY_FS_USE_GENFS 4
> +#define SEPOL_SECURITY_FS_USE_NONE 5
> +
> +#define SEPOL_SYM_COMMONS 0
> +#define SEPOL_SYM_CLASSES 1
> +#define SEPOL_SYM_ROLES 2
> +#define SEPOL_SYM_TYPES 3
> +#define SEPOL_SYM_USERS 4
> +#define SEPOL_SYM_BOOLS 5
> +#define SEPOL_SYM_LEVELS 6
> +#define SEPOL_SYM_CATS 7
> +#define SEPOL_SYM_NUM 8
> +
> +#define SEPOL_OCON_ISID 0
> +#define SEPOL_OCON_FS 1
> +#define SEPOL_OCON_PORT 2
> +#define SEPOL_OCON_NETIF 3
> +#define SEPOL_OCON_NODE 4
> +#define SEPOL_OCON_FSUSE 5
> +#define SEPOL_OCON_NODE6 6
> +#define SEPOL_OCON_IBPKEY 7
> +#define SEPOL_OCON_IBENDPORT 8
> +#define SEPOL_OCON_XEN_ISID 0
> +#define SEPOL_OCON_XEN_PIRQ 1
> +#define SEPOL_OCON_XEN_IOPORT 2
> +#define SEPOL_OCON_XEN_IOMEM 3
> +#define SEPOL_OCON_XEN_PCIDEVICE 4
> +#define SEPOL_OCON_XEN_DEVICETREE 5
> +#define SEPOL_OCON_NUM 9
> +
> +#define SEPOL_EXTENDED_PERMS_LEN 8
> +#define SEPOL_MAX_AVTAB_HASH_BITS 20
> +#define SEPOL_MAX_AVTAB_HASH_BUCKETS (1 << SEPOL_MAX_AVTAB_HASH_BITS)
> +#define SEPOL_MAX_AVTAB_SIZE (SEPOL_MAX_AVTAB_HASH_BUCKETS << 1)

No function in the public API takes or returns the SEPOL_SYM_*,
SEPOL_OCON_*, SEPOL_AVRULE_*, SEPOL_RULE_* or SEPOL_MAX_AVTAB_* values,
or SEPOL_AVTAB_ENABLED and SEPOL_AVTAB_ENABLED_OLD (the iterators mask
that bit off). They describe the internal data structures, which this API
is meant to hide, and once they are in a public header we can't change
them. Does SETools need any of them once it uses the iterators? If not,
please drop them and keep only the values that the API uses.
