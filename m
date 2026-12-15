Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797365284;
	b=b7baoY+STSN5NW8EMjHAw8nsxOpVwvABdP9tVh/JpUq2psQeQDCFnNtmlQCUDwF9wip1
	 HsQ3Pfarr3EsbeBR25EQmE4pRYxyviYsmCteahm/ccKfUV2vqVCDYAu1L6XBLO+QHLXRf
	 SSmC/IeeJOqfzu6+KLfElpUe9X8ir4BtWqAmKkC0ei1FgVApeoNPogH3vkrLVi0zIainr
	 DgCu+LnTwxf0+MiiNfBof4EXjOH1KIaQk2QFno8ulFlGf55rPqw2xmbx3F234n4lkdnou
	 p68h8KX1i+kyhIhIaHLT+Qb39H/eFFUjtnJyOiGOrjiEZGCL8O4MxidkVRSXVt38wkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=69PQCIgYJ+042n3PqhSkKTikyRYwgIZSsBTYWq36Yys=;
	b=WYZzkI6bVLb3sT3IjwM9FCf0ExAZ2yhTCKDf50xStX+HMOHVSMboHIWx5qH6PHaUGozI
	 1q9Jxy6Jt5EEwF3QekpZ0NsxTV0asfuGmOiePnxvBdGFG11PoEdvnaHCNsZz4q2z+C/JN
	 uGpAb0I8WcSvgZXSzTzTNyj9F5bHQxqnyiLDvaw7PiDo4SZramb3tOiI1vb+jIZVrQWqY
	 srBInxI4SmEC2Oi8m4Rf/9k5/o9XVQZlq6EhplaAUbMTUUmaeih8UMm+es12qIailqUzT
	 gX0yhmMeOfOQKqrYltU2hppP2WhG0cVxb8vcAH05iwkWJ73m8z/hKCouFU+DtqVByqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+UENzFW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004F6606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K+UENzFW
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b5c0d8a835so13799987b3.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:08:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797365283; cv=none;
        d=google.com; s=arc-20260327;
        b=FNizspkr/BVQSABK9nRMb4YKmMNdb89qyO+QErgseW+Nec0de1VLdSaZ4caQ47q620
         8U4/yz4T9Z99JTKaDb6Kvq8kuM4RAHsvN1A5e82xhRmtlNJH8J7nRE4DBSiIaZ2j1bKx
         mEY0KZgjyHxphhSweFo5baw2+D9bW7PO8ifqgVk/chrqYrpnP/KB9ha1NHxzXDtD2LIk
         JEu44ADwjmtZXrB5Jf0ZfVazfCtjeRypMANSldQp9gImYh5U2uUKIbgcRoXd8DYszjty
         XSB7g4FfW49dWP3WfbS1ii5Vn+fb/EWUnj23D7yyV9JCne7wa64mJsiRs/yzdFJ4klZz
         4ndA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=69PQCIgYJ+042n3PqhSkKTikyRYwgIZSsBTYWq36Yys=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=sJUAT55AjqoU/ERe0Iy41z+Zo6hNe6y3yOQU1egRJs0VaBCHxVbTYUUdXQZiweHeut
         ATw+hnm07SJl3a0GDL0uidk20V4x7cTiQV8R1icTlaFKR2vubMszxwE5He7hdAKZOc6y
         u/JkwRDPNJ0cBKJMlq8+42KmfukWFBnRuy2ViuBF45i1OnPYkwoBqQUfwq7PngW33cCG
         ytCmlZmNeRM6kh3yj2UEih+rv2VTVWYRXhPYC3J7cmwvbU9Jd5xksrbaDIoPifcNTDCe
         I0XUiACQxb/SZb2yyRIUgLKQMDx+orcyOI0hIW+1JJxPvp0amQPcTXrGZM4whY8er/xd
         YDXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365283; x=1797970083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=69PQCIgYJ+042n3PqhSkKTikyRYwgIZSsBTYWq36Yys=;
        b=K+UENzFWsB/GcfZjwzjOCJY8WVkmk5OnvdUxTM758iyTHnKZzBPgxsMI2WePGWSuto
         2atzE9M/jYyDxz7hDixytbr9hx+jxQSWwgxgNDT5Q9LUK4BHlr3GCBkJCkaEtSD7hSyk
         ySkdC/yFKXijR0bxGZQt2+UyXcfWmPHSVFTZ0i79Z4o22BeEBQjFIVnaHGz0wye09gDR
         mbKSPWO6FewG6VKTN1efEqpgPHEFXH738ITTVp649YzmuDoP340bj6DFAzhiXFW+rwIz
         sUBZ+PlGDVTCk3HBdHfA7ulT6XYGO6d2P2OtjlfVsMIejMDwD1HCn5AmtLLlBCkYzsGk
         GTaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365283; x=1797970083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=69PQCIgYJ+042n3PqhSkKTikyRYwgIZSsBTYWq36Yys=;
        b=XRi0w5mDVPWHzkut9Hj2QCLUKcwbETZYRFBISdPCf9CyA0DEAxW+exZVSgK3NzvH05
         /Ea/rzq3KizwNZHQXp1ipneZQw84t68MEnOO3ZzVFkfcj3SD9Ld+adwS4RvmmYq46OHw
         rN2GGY+TII+ds9aS0mRMcBC+61104lO68LOwP4F+RWnjkx8NAWTz6IP8TRjjUJysK+hV
         689t+r+g0n9GrIlH6jconcaF28BRn0RHNuNsFlJYq8YB2vkuPEr4Y6oVYNh0a1QEqteU
         31if2qgbDHjWnOpXfgBzXFRx9S0YmdrQeAdPnVScDgMCqz1RBqU7qX51jimR11Ym+QtN
         s1wQ==
X-Gm-Message-State: AB4q+uGucAY8aPLF9lfc/MoURt001b6M37LULE+9XSrlCSmmzPAfY/u7
	u2rzcVPM4yOhZNNUiXVNQgQZheI4MLe+QAMIIAKl0K6SNutaS7kantf9zKVgplFSC+FbPRAq1Oe
	NDPMWaxyc9d14uHeWn1JlIHlH4zqSQ60+Gyx7yls=
X-Gm-Gg: AZFdTZci4Q5TjV4PUXrG2YeRVUJI02yIljv0nT/cyp3h+b+l/aW1OPyk6GTGZE1t8t6
	oagiEMaRuxrTttj2FVsyjVmlSOnqhSAshLPIumKj92kp5waOUgypt+E7BvB3R4LEoqjrOXzReXQ
	P33hsWnN6psQ8IabsMKTVM1KBYpMvfbxJK0poEWykDCJt1ZS4hlESSRMX2I2D3vhIjfFm2fpGZQ
	McAl3zy4f2us/gpjy00q9qU8Iz5dQ3WKrV+PahGVuo++VKqJ4lQJx+hkzQcowFkRzCKWoDJt3Ek
	oKxRzZoIhHyWaO1+yWHeM2ggeaRC+DKP6h2sLCvrxM1Np0qcaMZKe7a2PYEoGinQ1T0EZfFSI6x
	Gvek2OvGD1K8N4kI9bNYGQxVzVGVozNeW7XxvquAu6aD11m2/1wg4v4OjeUmHV6PC+IEv/6NlUm
	7SCniEhcfw0PmJr7Pmp17y062liwh1xQJwLV2flZ7UGXyZZfxHVGGEgp9OpGTxWHXw++JeXsVO7
	yAMiOkb
X-Received: by 2002:a05:690c:f8a:b0:8b5:6339:20d9 with SMTP id
 00721157ae682-8b7bb14a66fmr1166107b3.40.1797365282852; Tue, 15 Dec 2026
 12:08:02 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-14-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-14-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 15:07:52 -0500
X-Gm-Features: Aa3M54pqHXULZK4F6El6JUFgvHVZJmpjHo81M-uJjE2w_WHyxO2sZNN7kVdhlgs
Message-ID: <CAEjxPJ4giV6=kBnyE-jcgsGRZVimc2G9mod=XC=YOc5CZNP3fg@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 13/17] libsepol: add ocontext iterators
 for initial SIDs and named contexts
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:06=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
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
> by both sepol_isid_iter_get_name() here and the existing
> kernel_to_common.c CIL/conf writers, instead of duplicating the table.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/include/sepol/ocontext.h b/libsepol/include/sepol/o=
context.h
> new file mode 100644
> index 00000000..bd2b9422
> --- /dev/null
> +++ b/libsepol/include/sepol/ocontext.h
> @@ -0,0 +1,449 @@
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
> + * The exceptions (the nodecon and nodecon6 addr/mask arrays, and the is=
id
> + * name) are stated at their declarations.

nodecon returns addr and mask by value, so it is not an exception.

> + * The Xen-only kinds (pirqcon, iomemcon, ioportcon, pcidevicecon and
> + * devicetreecon) fail at _create() on a policydb that is not a Xen poli=
cy,
> + * and the SELinux-only kinds (portcon, netifcon, nodecon, nodecon6,
> + * ibpkeycon and ibendportcon) fail on a Xen one.

fsuse is missing from this list; sepol_fsuse_iter_create() rejects a
Xen policy too.

> +/* addr and mask are each set to point at a borrowed, 4-element array
> + * of uint32_t (the 128-bit IPv6 address or mask split into four
> + * 32-bit words, each in network byte order (big-endian)), matching
> + * struct ocontext_t's u.node6.addr / u.node6.mask. The pointers are
> + * valid only until the next call on this iterator. */

They point into the policydb, like the other borrowed pointers, so they
stay valid for as long as it does. Either drop this exception or, if you
want to keep the freedom to change it, say so.

Also, the sepol_<kind>_iter_get_context() functions use the same MLS
formatter as patch 10, so they have the category range problem that I
reported there: for a portcon with s0:c62,c63,c128, the returned context
has s0:c62.c128. The same goes for the user records in patch 05: after
setting a range of s0-s0:c62,c63,c128, sepol_user_query() returns
s0-s0:c62.c128.
