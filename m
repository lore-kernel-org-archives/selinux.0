Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798040418;
	b=gIhvdlzDpumzfeOVOnYbZ2pexXb38Iok4ySdMXpUKvbGnTC+/ItdQbgiP40dDVeBsgTM
	 60E7P6yEqvG9/OcmbuGtQLCw7C7A+X0jv8zNRdg+gM94PitCQl7d3qRwCuhAdF/hDfWEC
	 H4+o3iRWLt7OuzzF4L9sa7AO8XWiwEjndCx8n6AiOuX7RJeKUvChMV/cXE4/SXnewlgR/
	 p7OG2aq76v+froXYMetjaS1n/ZslMvGUJhbjV36st14sG1LePwab1BmD1gcFkgFBWiy23
	 DKVOtg5VnFbwrNvtkJ4Ist94gR8Y1BF6f6D70UjThbZzTaZkHi01IwUtMj1jAVk2ryw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=kmoZC16WDptEZDFhBPxkcjaVUADNQef69tDCD/jYMNQ=;
	b=EaNUWOVYrefWNC/NWQKP4vrBalbyits6S3tMt61xx03Yz9kVTAytaNWkBcsCApI/J92u
	 wVyG3mWpepmWkRU1h+G6OSi31H3jdmlHo+iNJE+SlYN+D2MeT0MaHm1acro1OeEE4NjmD
	 G97mR3PCsO0smCgLyf4sA3Rbuw7JGKP3dr7mXOhwcd0/IE7giOCkDw9ud8/JhTvIv+qTm
	 pzjY7f7NXSxVpSpDjcDEWm9E7Xhf4tSlsyBKTni4GKZEdht7dM/yh5MwkqOpqKtKWToDx
	 KKGE0CS0CTS6Dqj3WdCFJ3luAFM+DtjoWSYbbAKU7BCyd7QsMpq1YV8OSDxYx4taK3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcYlhsbC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CFA606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 15:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcYlhsbC
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681e52d248bso1463084d50.2
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 07:40:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798040417; cv=none;
        d=google.com; s=arc-20260327;
        b=ls5KIp5IHj+ohMBnLW2cujTz17ShuNu1utmLKJwhc2C81UM/+LDmfmFMo45kOLHvoN
         XZC0NuIpOJXaEuVQOYLkEszwRV0pJlIj05XuMYsx7edy3MNi+qOhS0ot+esNAOs3DgAo
         Kh1a1oFKOY2wbh2DRt5HYrEwLbq3JsOpTZuO6ziTW99YozPLKAsM7LNBdcnZZTyyZKSl
         Smi4dOE7kBbFAkhwS9TmRpu+bNlhGRmcdIH1huW1mDqo1wppoYB77YnBqt7mFy6sTMyE
         ceiH39tHMHRfjOUAj5QjE3DqUKAVcaqFyTCb3OFI5PV3txdc71c6OAuTBNA+95UYyrML
         zj3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kmoZC16WDptEZDFhBPxkcjaVUADNQef69tDCD/jYMNQ=;
        fh=y56n1FKGsPTj1mLwiux8/jxuAeOQkutEZZUb79puFns=;
        b=qbDZpdjCK5xET5y2W/Ega4p/t4zX2thdmIUjKUDu/iAZr8J9/UBrYaTNomexBIDrtM
         VBeGpmEeE2qndkJemqSBEDfv//CHyfIMFIAkGNI6pQfg5zQp+6UQB426JMnKQ9IuUp7g
         yszlIrr1z6hMpq6wHqObu0wYUkPfMFlo6Jg7HlkDq6VqlVMPe6wRZ3vQ7cIJq7p8Togz
         tx30gqE/BN+LZfcBeRD/0bhR7A+8oBPkus/fKtr6HzsKwbw8B2lMz2HwrSzExLAd1+sZ
         s2GpOfKAT16p2aF4eNb9ODoHzFI2x8tRxjvX30C7cXtsfMLK96Fz4+jm+uD6QlnlRoZY
         AD9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040417; x=1798645217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kmoZC16WDptEZDFhBPxkcjaVUADNQef69tDCD/jYMNQ=;
        b=vcYlhsbCwscquIIkCHMHNEnJ9UKPTXtawvOLuDSaRZRYqwzTJ8Q3Vj1RM6OR/alV+n
         LuQMIs2QjiOADiQwRlyqzV+b5JJvsnZTWo8M/NhvFblzSknbZDmpcmZuIlUlZHffKEJ2
         yCglaGzVWb3m54DtB9pU8x1O2homHVzOZrvM2nu+kDm717ILOfUqjvKEC7i++y7LdI+x
         U4k0hpsdllHWO5R8ME0pW8RKn7lSzrfLtm41LC+aYWmJP39Z1A1QENdXE/Xsf8fb6Eiw
         vTy+p3LAG47xcR5fMjvC0M8685Vr92lBzeSvnzoZtLB9ArMAXIfrhiI59qlTOsbl/tZi
         Wexg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040417; x=1798645217;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmoZC16WDptEZDFhBPxkcjaVUADNQef69tDCD/jYMNQ=;
        b=K4hbG2/phBPXpX/zrl5rH4oDVBv0fJ7lrqAovZ8/ei4Hd9HVQ8u+AjkpAS13YPhlrC
         +aHJY7etIoC/hP8cIVdSNE0swhXv5CueTa9uaMjDRspxR6CXkE1QC+TNbzAU/haw1UuF
         RJdFz5fhm8hJ+OjqFB65nkMagtBGgqSftw3LVoYtElaONjIBR++Wwb6waoLlEkta1JSE
         7f+GKYc6RvsmTvXr+wokA915k9qgHlhjvn9j22SzYw1D1q2gKoerv/uUp1lxKK9KL0cD
         BkCcxu8qUXr7dOazOQoqfprzLtyCDzE4WRClxq9JDX//KSu1xxo0ocfY0UXrOdtFC0sP
         IuaQ==
X-Gm-Message-State: AB4q+uHcAJH6BS8W6Xz1PFh1T1VZoDg5PMSxNb2+ezOd/Ef+hEGL7UGL
	Gwb9gZNcjlmklXbkOsRmpkHi+fGcbRr2B+wVCNLmQb2bX2OnPgZV55gEMuT9wJxq8ZxFyB/4h6f
	xalokdtttGfeEc7ljxOJYvg+mCuJSLyttvy9X
X-Gm-Gg: AZFdTZduotMTy3FOir+hQnw+VNwvyd4/Ygueq08m3brleMiNwYaGzVxfFdSzXOYDuPL
	J52Vc7PlUbb+DNge7qnX2rZUHK43QWiEuzG2A1uWg9/7lG0M3L2ixQUqVeaWQXJ+ExHwm/vomFe
	jBWZcZUA5vU/qFo4bJ8SfSnMIiwBnqWWWBry5LBev2GHrBpARUiaPrTREKYsvucBx9FgHL9WJQb
	5XC8aZ2GY3WyT1iUYYPZU0Up4f/B5RzasPSO4zdiqtd1MeUPHoFFOXjVjMBeotnUpia7+KosZLQ
	jqU3bRgJk2dFwtBp3D1Dl8gyV029JBCWme9USRBAQztHrzzxkg3QQO+efiE2oewFOZHTVt3Pbml
	dVXH2g/+c9yCEjdVuLrt5C3FjXqXQEK8AfWvA74QhVFBPoMMzLyfoq29wY7S/Tn45KO9nszkyv+
	DI0yyr2bVsgXqol9CZ2mQ3hvL64qVg4v6lUIQF+XeDFCLGqyzVp078g25Tg1ehLtvzoY8u6mxt8
	4ufp2DD
X-Received: by 2002:a53:bf12:0:b0:67d:c305:ca24 with SMTP id
 956f58d0204a3-6820eb774bemr1179005d50.110.1798040417139; Wed, 23 Dec 2026
 07:40:17 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <010101a2a363e495-c1807d65-d5cb-4364-bf4d-e4614b2b4c93-000000@us-west-2.amazonses.com>
 <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a363e888-0f0df229-4eee-487a-a613-f122a27e84f9-000000@us-west-2.amazonses.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 10:40:06 -0500
X-Gm-Features: Aa3M54qdH-LOcNZcEJiz-phGh9nh-6PCClJVSgxWxeJtzjKaBWtglJAzQW8PmH8
Message-ID: <CAEjxPJ7ufLfvLoFDj8pUam=a-kY48oLFcb5nfqiFyBkfY1kAww@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v2 1/2] libsemanage: relabel the destination
 after a successful copy
To: Simon Fairweather <simon@lime-technology.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 9:52=E2=80=AFAM Simon Fairweather
<simon@lime-technology.com> wrote:
>
> A failed write, sync or close leaves the old file at the destination. Rel=
abel only after the temporary file has replaced it. This preserves the old =
inode metadata on failure, including when a caller has linked that inode fo=
r rollback.

Thanks for splitting this out.
Nit: please wrap the text for the description.

>
> Signed-off-by: Simon Fairweather <simon@lime-technology.com>

Otherwise, for this patch only (not 2/2 see separate comments there),
Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
