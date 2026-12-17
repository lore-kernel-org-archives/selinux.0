Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530825;
	b=DhLbH+pgpzSqOIS+XgC1Ld3bsZCrFazJ4YC99ERh1SwHzHpNKb96hR2yp7HdYvE2eqND
	 uqpjycgLhZkLXoS4ZMx9cGDgDwBDyqwHV8efcD+rOnUXhzEbJTDQSUEWUMd9j0JRCNaiK
	 ruMDfoF78Q4lczerogiHYKZXRsSiZLkdvax6qEDc9h/U0IQtji08NYaRUeterzq4zm4nf
	 NTwj3H0oorctG/hA9nj79eG0PIpdz0+Bd85o2PUUjtak3ZxdSQfERa+YimSYiUaN1G0NM
	 fMAPmX9BwEdRcVk1XLX9tSFxoXpOQgxgZj9s4ahrJlpXIissecJ3e9T80pGakLTP7ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=M2zoBs0/Hxc0/Y13MJHQiCfVIizw/zPR3BdVQg1SL9Y=;
	b=aWSce9v14JzTwi1NA8H/PTr5nNlipxX1z3bBJ0GWzj3ZHULXNAUhF+1is68qrXAd5cv/
	 SLHTQ9Hy+kYW8m7XRiDmwzg0o4NCNB0g9k96EaTrS4YgRWIMx7juE/bCSsq9/9WbOVZ7H
	 8MIPB2++3dhWKKR4H0CNiHk0NOnd+g65hdwjXMUHdchQRFRiD6ghfGl5+xuXf7GGrOrk3
	 Ruqahmy2asO98w32d/WaILUOaEEySNn/vH5HFd/8m9e7hBt7U0zvTZu+2RPQXLvnAvfaJ
	 mL3O+xPk97Qi9e8IExUrK6POVZPme5UdEmQEVkUc4pcemJfpb9GOlJWQO3oBPd+H6BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xldd8b4t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D36606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D36606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xldd8b4t
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db3a48dc6so972645d50.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:07:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797530824; cv=none;
        d=google.com; s=arc-20260327;
        b=Bng6EcFcSgTAkotqCGqkYmCSJ6K7Cty1g+wSumUIqZ10LoY/SzTVhuBmuFJNpMjJdy
         ndwlVVRB+hSVsYCQuQNWoKTXmKCsXwOw4FUBHu2dSWDsV62LOzIWA3SAmSpwmPP7WhY4
         JfJU6rysawb6tWD9wlMYP1Yx5an/CbPp4mrxn9SR0SdZvVje8jrU2P0nQiahH/ZAPvNg
         shvlvZ5SBE01WTts3EHidD1vtHhAvVg+y18g/RigyKT37l6eMIZN+6a6EqhZ3Cs5H6Xu
         BlLjElKyNfNnqzjqwcnUnP6aqKmIN0EWxrnYI5ebcEi7WKykfBm/kcd23Trk73AsRtPU
         XBYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=M2zoBs0/Hxc0/Y13MJHQiCfVIizw/zPR3BdVQg1SL9Y=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=H/Vbjk/eyvsr9r+xripeq7g4uJDQC+Ws1oBvDPWb3qi47r3BP1j5HCaJhslVBVy5SW
         qsXNSMSBvkq7CS7hCIQRFc2aPVQbmRCFWd+LObdDSiC+LutIneGV6fvTjOpo/Ye8hoSf
         oJ28ZResWPvMI5hi3C56BTZBKXEdrrmlJvD1G/hQZ3XNPNS8OZKyTht7v6h6hfKDiMlk
         d5dt5jpgPNnHKD+nhKzY0tqBs9fhyVuBdv20zDZ0gg0gurzm+Vr5xbtFdNWe7FhGlW74
         HRo4VJs7znUEnY7PmQtat8t+c0azTLAP96Acy/rBObk42262MMkK4QMX46nou1kIfo3F
         BfEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797530824; x=1798135624; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M2zoBs0/Hxc0/Y13MJHQiCfVIizw/zPR3BdVQg1SL9Y=;
        b=Xldd8b4tS9zZ3bBfW4ECzr5g21IACq1iW1ENO1hHz6eMtkRC2MEze4WNBy0ejcmnzG
         P2/113/zH07y8oO8BR/zVK2gKKHq2T0N+se9rhKQB2enO4E8GyZSktomq0MRzdN5zBKZ
         CD2A6dzOu9UhLrh6UPAX7P/R3qqNF7tYorMx7nY9wdd3eimQ+B67+IsUXbpYLn5AMzeZ
         zfyS6+7zkNswxKrNh/wsyIAyZd1iMUj2lqVsi36pxB6v/ngPa2YkYACm1k6cX0vr4/m0
         /FvdDiCjEEq/MN/VevvxI3M9+DC4U1LPyV8RlI11AZuCX7RdaBM59R3q7BVoNhc5AVX2
         UGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530824; x=1798135624;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M2zoBs0/Hxc0/Y13MJHQiCfVIizw/zPR3BdVQg1SL9Y=;
        b=mcpVd+1WuZLH08P6WEdWuhcqRIfB/3GT3kX4MHk8m7yeKzsHr0HfqWjeudz0sYzXV2
         ALL+bCFBphsUaRvfCyDez1pJOcAKz2btZfvhwcmb6RVPwUIIPm2lXeTf8rV2H4vGn6bT
         o0l9kgWhVi+fUNkqpWDeD7RfYFVkKpdQdIHUBGTE29JR/1xLNd2mxHOkxfK09SRjVHfT
         4sz0Q+qvE5TjkgmlJeuzaFch9CXTIjwAqpEDTqegUpdI3II3bf9WyCR2C4KKvPxu9IZf
         +G1ytFBQfepkOL+4oph/Y5ci2lNugX2zVC0S6eH7IrBPAWvZtZauB1XZhyF+wH+wKP5/
         Voyg==
X-Gm-Message-State: AB4q+uFXyj/Ip7k5i0/9ukeHppJAsc99Pom3SAKnoGGPR5vcEUuEtgyH
	gX0/D+1IyzUdDM9sG8s2bemMN+11f1mDNVxG/hTGYTlzw9bNrGFai7N8pw5tb8ylcyreV8xxSU/
	7COgWeztM+IMn3Arq9HPPqIkS8E1Qm4c=
X-Gm-Gg: AZFdTZe+j/uXCdnt/8p+PuI/9SGHM7fN/2+5jVwll3g2czjRV6MJQkUMIYP9a4dRKGb
	sQ+g5KO/dY9AB6XhMu9nxHRiXelYw3n+ZdnBijyH6YFwbeYeqsG4wSkBz1xGdn1lYZtjGEaWk9/
	oqFosVlva7X54v0mNUXgC34PAozI2KLnxMNnNF6f8blE51ErNkd0Q5g/4yaSEZUXjROBX4LSbO0
	/KK/SUxX5e4hyW54lTkiQeaYDdQ8sPxibbMQTL0mdqx+eeKNUfSsfT6ZqGzblXtxgG1S0vOvxq7
	uN9K9oxMirUTdgLULz1N7w/L/Dp0tKHtaFVe9SGTgv3XEdLyvfULzJ7Ge78gxof5xl0MpzXMpkP
	GuXOLWM3tK9yYuIOYcgDLxPnlNqls6aCqox1z5RV6iiLP287Zo2CZf5l2OWacvEfrz/CK9hyITp
	kYS2UlFqBgNfnHMRnY2ohxHHS2wKwJ3XwDHlvPsGJv57CTvbnPwuU3WL0pR0o1s1W6CA==
X-Received: by 2002:a05:690e:4808:b0:680:95af:7f87 with SMTP id
 956f58d0204a3-680bd37b363mr576151d50.20.1797530823756; Thu, 17 Dec 2026
 10:07:03 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225515.837661-1-jjanasek@redhat.com> <20261216225515.837661-14-jjanasek@redhat.com>
In-Reply-To: <20261216225515.837661-14-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 13:06:52 -0500
X-Gm-Features: Aa3M54qigv-iVpQx4ALbciXCMKlR1lBZdPVpg-y0pIEVGH86ZNvosx6OMsOunmE
Message-ID: <CAEjxPJ7-iXrte-XAF0fb12M0yaOzaNkv31J3Ge+_jXHwVRh06Q@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v6 13/17] libsepol: add ocontext iterators
 for initial SIDs and named contexts
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Add per-kind ocontext iterators (initial SIDs, fs_use, genfscon,
> netifcon, node/node6, port, ibpkey, ibendport, pirq/iomem/ioport/
> pcidevice/devicetree for Xen) with name/address accessors. Each
> iterator has one sepol_<kind>_iter_get_context() (netifcon also
> sepol_netifcon_iter_get_msg_context()), which returns the context of
> the current item as a caller-owned sepol_context_t with names, the
> same record the rest of the context API returns.
>
> Extract the initial-SID name table (indexed by SID value, not stored
> in the binary policy) into a shared libsepol/src/initial_sids.h, used
> by both sepol_isid_iter_get_name() here and the existing CIL and
> policy.conf writers (kernel_to_cil.c, kernel_to_conf.c and
> module_to_cil.c), instead of duplicating the table.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/ocontext.h b/libsepol/include/sepol/o=
context.h
> new file mode 100644
> index 00000000..c6de284f
> --- /dev/null
> +++ b/libsepol/include/sepol/ocontext.h
> @@ -0,0 +1,453 @@
> +#ifndef _SEPOL_OCONTEXT_H_
> +#define _SEPOL_OCONTEXT_H_
> +
> +#include <sepol/context_record.h>
> +#include <sepol/handle.h>
> +#include <sepol/policydb.h>
> +#include <stdint.h>
> +#include <stddef.h>
> +
> +#ifdef __cplusplus
> +extern "C" {
> +#endif
> +
> +/*
> + * Contexts: each iterator has a sepol_<kind>_iter_get_context() (and
> + * netifcon a sepol_netifcon_iter_get_msg_context()) that returns the
> + * context of the item most recently produced by *_next() as a new
> + * sepol_context_t, with user, role and type names and, on an MLS policy=
,
> + * the MLS range as a string. The caller frees it with
> + * sepol_context_free(). It fails if *_next() has not produced an item.
> + *
> + * NOTE on every `const char **`/`const uint32_t **` out-parameter
> + * populated by an `_iter_next()` function below (e.g. fsuse's name,
> + * genfscon's fstype/path, netifcon's name, ibendportcon's dev_name,
> + * devicetreecon's path, nodecon6's addr/mask): the returned pointer is
> + * borrowed from the policydb and must not be freed by the caller. It
> + * stays valid for as long as the policydb is neither modified nor freed=
.
> + * The one exception, the isid name, is stated at its declaration.
> + *
> + * Unlike the permissive types and the role and filename transition
> + * tables, these labeling statements are not kernel-format only:
> + * sepol_policydb_write() and sepol_policydb_read() handle them for ever=
y
> + * policy type. So these iterators can legitimately yield entries from a
> + * SEPOL_POLICY_BASE or SEPOL_POLICY_MOD policydb as well as from a link=
ed
> + * kernel one.
> + *
> + * The Xen-only kinds (pirqcon, iomemcon, ioportcon, pcidevicecon and
> + * devicetreecon) fail at _create() on a policydb that is not a Xen poli=
cy,
> + * and the SELinux-only kinds (fsuse, portcon, netifcon, nodecon, nodeco=
n6,
> + * ibpkeycon and ibendportcon) fail on a Xen one.
> + *
> + * The initial SID and genfscon iterators work on both platforms; a Xen
> + * policy has no genfscon entries, so that iterator yields nothing there=
.

checkpolicy rejects a genfscon declaration for Xen but secilc -t xen
accepts one.
That's probably a bug in secilc but not sure we need to say either way
here; the iterator will walk the list on either platform if the policy
binary has a non-empty list.
