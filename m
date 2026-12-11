Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797001384;
	b=0x0BMCYLdpn71VyVJbHr/BN39ePqn2Kmsq+a39gLIQy6f5feWvcwb29undcHPd24naT3
	 H6rI8QnPzgzzgNRFr80CRqrlagxB2qdlwsY4ERIwRUYJvPzXS1+zWuleCpiDB7+t7cTCI
	 hElCXQnaTIg0PU0ZdJN2ewPSDDw5xUv0u7Bv8XpAuxeUInFzM2tda8acfwuFRIG0sTm3Y
	 Jtj2rr1hmfKdZftGPzbRLrz5fkECJyUIItLyxpEBwQbOxjzb6G6TfR749ZeML1oZVsyi1
	 OZwQMEl2K/ll+nZDzVBgIeUPLwuj2StXlCXWaa8ur4VsQx8Hd9/etwgRfo7E2Jmt2rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Tdldi5QJ+bGBYiPfKzeM+NEweOjoBHRCp08N6/CRxkQ=;
	b=fG85Y1vcxtzR3aZpGgiqZUpwsP4RvFR73kjtTBVRhYGiyhhcoXfk34eaOHHE9Ec5/eOa
	 pHJwXyJrxoeEtr7QOT/1vzm0OTluooCUEhLHgPADi6oMNzmqvBs6ll8piflCCSm/lJFCc
	 JZrThUKN2bXTkUto89NSwRhQdWOqXSAHzSkmh1xFfK/4zgTuXGIapGIPCsz/yIqHeot+3
	 lJ9DqLvhlEdOEOJENPomPAG7eUbseYRX3s29KsDs1Sh42jzsvVGXnLB8hZSveOlv5J/E+
	 bI37dvxpTYW5MXjqe0c3TJLmQeBgnV9tBOlGrk4OcErLFSuYAHFin4TElqCiUM3zbmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/rriMpG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9D2606A31D
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 15:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/rriMpG
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-677bc4704cbso1210949d50.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 07:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797001382; cv=none;
        d=google.com; s=arc-20260327;
        b=IQKWZyOowMhrCyZarll7/aVP4QbVJUqp+zMsegaxo4X8QtkBHIco5fJegJRxf7l2LT
         AlN9C8jbPDjjRnP+y6rlWUhGiTDrk6cMEh53we6am/144vOt5DQ51RShlwe13WxeYD7F
         C7tcozzIuC5Cnlz1CF/4DSFuR8rDGYGCveteLmxoMIy9KgTx6h8iQmiSA6+VdL/j74mS
         8PXItjLjltcJFvskgrX1rWM5+wf6Wscf/tgRnMA1XgQYDPDSpVywD8SiaWJuQX6b0aFf
         iUqYAO+xpBJnAWMMEeaS8sSab9mmwkmY2JIb+jI+dLC+1cSB9GnRss9/lp1ESt9OsY4r
         SSDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Tdldi5QJ+bGBYiPfKzeM+NEweOjoBHRCp08N6/CRxkQ=;
        fh=BszdgkZjMgwmyY4h0WGUR/y/DgLsg4KSM8NxxdpgErE=;
        b=Aj8E3vR+YOxbQGZ0YHt5Pafnv6occ7kBJyH/wgYlPfeMwmmkxWG45HjTZZUOmpihTf
         70IUky3wuAlqZDMC3b7p9fspo2/uMhf8CG9alCo4x8qDPpB++9rT3d7fAyCvGhIrVn2P
         GRTmYGqarrM1SiINVEyRJ/63k/FZgF6ChhV3mHArxjZ+CNFNR/98vCwQP9SY1Op71KI5
         r1C2CpcL0L57zjbevtYJhs/m9KFuyq6mAYUBQNwSSsb1nAkGZcYTgEw7XnCvTjaROrIA
         L6tWPcxhKgpHHoQjQLgExEbMQ/S2IYtVBwwpCsVtilFcUhDR/E/n2cNm6L0IrO9UZwXk
         4OQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001382; x=1797606182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tdldi5QJ+bGBYiPfKzeM+NEweOjoBHRCp08N6/CRxkQ=;
        b=b/rriMpGd/0L5Osccx4NfusJSMoT1wa4xJDGN1RXGg8k3dOsSteEGIc8sQusxGFWVH
         FgVg7FscMowW1Gko1v1RWrt4yz3NYuC6E6N9bvFZiv1gvUaWXfee4qWy+amXo+psTv1v
         JOmMUxCV/VTZGWD/yZt5L8L2pHPG3+t/pQkTKf6aADb3+BRwBzlcV1lLbsGnnAfMBwTJ
         wycwE554kXRV+CsKeXq+2kBor5Qnjy1jbRNnfp9HiPyBQ550PKI8f20Rll+LFXEqaej8
         KH6FnyiAC/dHzkNimtaT+tic289mXqKP0IStbwCxcKGyy8wAxDXcb43eoYAaF9gVPeD2
         59aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001382; x=1797606182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tdldi5QJ+bGBYiPfKzeM+NEweOjoBHRCp08N6/CRxkQ=;
        b=QG0oGV/Jz2vbt0CKb1Z4VL6ufCDBp72F2WhBOkzDbcBqHdnJDYYyp6lZwUMPEInU3E
         xea5XRrl5A1yyX42jt6Dp1bUNL9MTK9UiatMYCgEpsgIoIgUJSj212HKrRuLANMUzHTh
         OXRPNW8PMLHZBWIoU/vzSpoT9JnzM2tt2n9wLU9TMBAY+YbTUDkL94jThCBPTb6NX5fF
         j6EH2y05eN7JrXiiGBe2IFlLK3QvH3bin/EwVIPzUeel1BAk5KZFPnzs5y6EMXrS6RQO
         I36JZI8E7P8gsuIelbdyZp7OFAo1SlwEmm5nivfFVWDafGc07yqnk9/RL1XW6fvDpPiX
         OCTA==
X-Gm-Message-State: AB4q+uHCyjZynkW1kKHSklEUVpAdhGOWNpgNMvTsSNq03DWumTrzURD3
	vXKDWNlYTgrYmeJ2ovAzRkVFSZgKyNIre8hyj9v3LIEboxXS4Q/8e8rpdjWFzdekOwisz45NiUr
	paacZO4WDFpmc45/n4G5iGRCz03tNtIk=
X-Gm-Gg: AZFdTZd49EBODSWYQe9/QP/JnsyWlxAl4QkFikotkVMu4hdZyBH4xPeZ/KZLXBIZmTp
	FRtmNWfAKmg0m8C5JAlyi5xJaXOtvjz4DckojL3hjFNvRgH0d2qdkJeCtZsBWwlJXFZ+/JS94Io
	qS1klMmeLzXNhky3oQIU572Hgc9aJCuvNswwhEZ32LaIuFiBURAJcEHnwbFPLdsksVpLrQTvLAO
	mIeWqITWV2Me/BY5IhdnauNKyGKa/KTKAEnuZjtcVxTKGY+7EEmDqhcjd6OAx4fqY8f7Nac5wBO
	RPBOuYu2mZVXu+kRH6mffZSP7xBEzr2WEPntfyxE0UQjYbY9obAmKFcpe3iUrEiaZkWAqK8/JSe
	yNM5CU0qYGCbZhvWX5FB7ioKmjuA4SBmcvIAx0Ml+BHWvLxF+9daec0G4j8JhlxTiRje4LqhDuq
	1u+YTVtLgN9/N4N4hb/4smFQo4YlJ1kWaTigw5jQbxOGPN1bnsm1EHs3UYXOzmKlu3TOdWdDSQd
	lF1Dywx
X-Received: by 2002:a05:690e:1306:b0:679:a65c:5a98 with SMTP id
 956f58d0204a3-680500bc83fmr1160809d50.59.1797001382566; Fri, 11 Dec 2026
 07:03:02 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
In-Reply-To: <20261210163354.688-1-bsloane_git@owlcyberdefense.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 10:02:51 -0500
X-Gm-Features: Aa3M54q2572xn93-5irL_WGihAG9wL-NBIE5-yogXtaFIen9gy5pNltI_zfHqX4
Message-ID: <CAEjxPJ74hDiTBkAfUfOrS3Qkez5MdVt8WsR8oxNr1=mNf=9obA@mail.gmail.com>
Subject: Re: [PATCH v3] libselinux: Allow unknown permissions in permissive mode
To: bsloane_git@owlcyberdefense.com
Cc: selinux@vger.kernel.org, Brandon Sloane <bsloane@owlcyberdefense.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:36=E2=80=AFAM <bsloane_git@owlcyberdefense.com> =
wrote:
>
> From: Brandon Sloane <bsloane@owlcyberdefense.com>
>
> In selinux_check_access, we first check security_deny_unknown, and allow
> unknown permissions if that is not set. If the permission is known, we
> proceed to invoke avc_has_perm, which handles permissive mode.
>
> The above leaves a gap when security_deny_unknown is set and the system
> is in permissive mode. Under such a configuration, selinux_check_access
> would fail on unknown permissions prior to invoking avc_has_perm. This
> commit updates that behaviour so that selinux_check_access treats
> security_deny_unknown as unset when in permissive mode.
>
> This new behaviour is consistent with the Linux kernel's behaviour,
> which allows access in permissive mode for unknown permissions, even
> when deny_unknown is set.
>
> Signed-off-by: Brandon Sloane <bsloane@owlcyberdefense.com>
> ---
>  libselinux/src/checkAccess.c | 13 +++++++++++--
>  1 file changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/libselinux/src/checkAccess.c b/libselinux/src/checkAccess.c
> index ea5bb20c..8f8739b5 100644
> --- a/libselinux/src/checkAccess.c
> +++ b/libselinux/src/checkAccess.c
> @@ -1,6 +1,7 @@
>  /*-*- Mode: C; c-basic-offset: 8; indent-tabs-mode: nil -*-*/
>  #include <unistd.h>
>  #include <sys/types.h>
> +#include <stdbool.h>
>  #include <stdlib.h>
>  #include <errno.h>
>  #include "selinux_internal.h"
> @@ -18,6 +19,13 @@ static void avc_init_once(void)
>                 avc_ok =3D 1;
>  }
>
> +static bool allow_unknown(void)
> +{
> +       return security_deny_unknown() =3D=3D 0 ||
> +              (avc_setenforce ? !avc_enforcing :
> +                                selinux_status_getenforce() =3D=3D 0);

Apologies for not catching this earlier, but there are two more cases
where this can end up returning true for an unknown class/perm with
deny_unknown=3D1.
An object manager can call avc_open() with AVC_OPT_SETENFORCE forcing
enforcement before its first selinux_check_access() call.
On that first check, avc_init_once() calls avc_open(NULL, 0).
avc_open() clears avc_setenforce before avc_init_internal sees
avc_running and returns.
So the ternary now uses the system mode rather than the caller's mode.
With your patch and a permissive status mode, selinux_check_access()
will allow an unknown class or permission even with deny_unknown=3D1.
Further, selinux_status_getenforce() in netlink fallback mode is a
cached value rather than a fresh enforce file read.
If the netlink receive buffer is full and we end up losing the
setenforce notification, we can end up allowing unknown
classes/permissions despite deny_unknown=3D1.

A fix for both issues would be to update avc_init_once() to replace
the current if statement that sets avc_ok to:
    if (selinux_enabled =3D=3D 1)
        avc_ok =3D avc_running || avc_open(NULL, 0) >=3D 0;
and to introduce and use a selinux_status_getenforce_current() helper
instead of selinux_status_getenforce() above, where
selinux_status_getenforce_current() is:
int selinux_status_getenforce_current(void)
{
    if (selinux_status =3D=3D MAP_FAILED)
        return security_getenforce();
    return selinux_status_getenforce();
}

You can either re-spin your patch to include these changes or I can
apply them on top, your call.
