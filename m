Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798049349;
	b=5XaCo827o7Qz19j7KNHCuvk4V6iaAPCkX/eZMUjfJ1Ov6fRFZ79aucHgCGb9iJhMDDWa
	 EHB94LAIrSomM44/zOUUH1A6TRqRDyvPYYcoYm5goFwyd4Lk4qf/7Fmby/hUzskcAxqge
	 Zn05Tq791x8puPUUyvBRIqWLYFvDEP6vFFWUY5jrm10o9Z5xhxNn793DxKJgXPWu0sCSH
	 AxYfCkh8zQTqQ4DsgF9lzAuAWW2xr56f+JYzDLqD8Z7tok952z+Seg/IFlKjlh4Q/gO6k
	 xz34sGjLiWbpRc55DO5m3EmTuHC/qBWFOnoyP+ghmSVxG4KtNwUep3FTGiwGq+5tfYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Z+bE+QUVTE44S8OgqoBXjl0BdKGlbuSuGzaovAr8rpQ=;
	b=M9ICnWGOkifCnzJllUdpx/0Euasr2iIY5QCBcHlKT4nR3hz8fJZe7Iu0qQXx3wNf5Z/q
	 rcts6comtPdcuz5QXyHdh0bKygw8Yh4oo2iJn4aTwJ+G1C5XQoNI08Wj425RGFu9qKaCB
	 YOG+2UuNS4W0KV7n9ZOquGYmQ0GEkUTLMvNRJI+IC/33TsLUVoQFGTn4SlGnIEW7xUang
	 BoDbJOwGUkzQ1VPgcy9R5AbrLyme3NX0GSn4DY41EouQMyUqNrNPt8mD5KleeAAvcsP56
	 ecDn04LR79Qlc+gQZPQ2YT97zGmGhyp3g9r3lX0VqlStjMA2ZoRaPxnofzKwtg8uJNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwDChMAl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D286606A334
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 18:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D286606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DwDChMAl
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b4d26094beso18585387b3.1
        for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 10:09:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798049348; cv=none;
        d=google.com; s=arc-20260327;
        b=fHgZXEAceduMouZ2eCD5ux2PMfxoBZG/c/P1vL+pKz08rReLl1ifuC85pLeopH1rxL
         qdLyD8e+Z4K7GJ5o1rxkLcIti68jB8mXXyuMc66ybeERnUNluAp3MJ+ywGEMvjqq2tYB
         wnCsJMbEfTmhyNZzfpLpR/v5ZyboXDZc17hpti42igv4BmL+iTesnP0qyxE0N4uhHf7a
         apsgjmlT9ueqjzwavzBZkuo3u9Q7FY7C2LZhy+LmH+Yj/zvtdEqG0gBI7dECpNvAXIFE
         Ee+KaxL5zvLHWSm7LkwhKQCjI2v7ObXlJ3hY/uBmJEK9/YWe9qySu2iFYgozcbWWSP2D
         0Vkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z+bE+QUVTE44S8OgqoBXjl0BdKGlbuSuGzaovAr8rpQ=;
        fh=y56n1FKGsPTj1mLwiux8/jxuAeOQkutEZZUb79puFns=;
        b=NYU8XiFz+Ts4oGY44ociXMqTxFFA31KcJXQGC71MF25WNPACVukg91JMWQOwO983OT
         FEqVJXj3PG9fTbzx4APxX4lYLE4xfbclx6pzJT1WLH3mI7SeacgwIVLbff5f6rcSAdwr
         NFGZgDm5FsWxX38PjyoV/sOm/RqWu3FU7Ur46OcDOpkyG3GeUvntxUywAtVjfAQyLIyR
         bgR12zw0NeXBmU/I7klAQRAjf68RjacAUeshN3l6b60lSwjaxmQx4twLwlhRica5MM5K
         m/V8EjrLPR16yayxJHXPGMWpy7zKjOh3GLbO9d08sd+sPnoUlrRcK8/KhOkG/uQ7IVr6
         0/ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798049348; x=1798654148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z+bE+QUVTE44S8OgqoBXjl0BdKGlbuSuGzaovAr8rpQ=;
        b=DwDChMAldc+HIrdikyDhdet8gnAGXgQtL173sapfMOzEAny8HBCNwWy1BEb4wXtXcv
         LPW9NJAwoRollFByqpx3b7uXeGoJ8QW6haRMlrrYzTneoS4q/ry4FZ0s+bbWfwItrLP+
         3SMFyQpLEQwhBmsj6TrmM8Z9wRKr4LGbvWG5Q+e/lC9GR+w71TKqJRZzqeLac7dX01IH
         /69l2OBT6XuQ3f+NBHBKMkbYYES40kcvkiqGWez/S0dL5cNqHsPFF7p8ACUPe0lTXldm
         NorwTHgdRPzRxt1YL029Sd1Vwh7B1bR+bpMnOtJHXj5jM79Oi7jPWLhACB1mlz42cgpx
         KlpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798049348; x=1798654148;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z+bE+QUVTE44S8OgqoBXjl0BdKGlbuSuGzaovAr8rpQ=;
        b=01i6/Q4Z8CjacLdrlO/q08028eGipPAukcUy0NqKRoZM4hgt17+QfGJ/3WjeyDARwj
         RdQdzsRYRGeKSEuz8WJa6UqL+67G/+eTYpoV6PCGesjWL5orebhEhQGMk3KNWP8EJBjo
         eefRP8/1if1F72L9oTipvoruwL59mLfYgtW+f7RMZkJYwX8O08+ydri/Va8xFpncbeQw
         fcA/kREiLI4ok3Lh/MFcrCWoNfX8FDwjtHGn81UHcLDGIogIzbjkQOOh+B2QcxEaxG8H
         wEPKKjntKdSNm0kHi6BiPJJpBuP0rgSwwjc/DFMIenqMYCdDYNioNDu8sMzaMr0f8ah3
         TTxg==
X-Gm-Message-State: AB4q+uFCqwmjWd7axu4935xJ+nGyDacWnl2879j3JLwzvedKhdTDgTab
	DKIQVlOt+myEF41cepfSDZYVKdcjrH4ofWRdGJ/4zFUN6QqjQzFPEBFH2m+KQ1sTRFbZj2Nxo+f
	WriGVyg0k7R58a4YDlA9sfjM1DDrVcO56wtRE
X-Gm-Gg: AZFdTZcjAFpPLHfi1uufobp0gSyKQdVsXAKx7EVrR1Y2SKVqIpnBHc2/KUoHTfYui0G
	E4EfWuSQKarph9wg2jmOw4lsYEIINgDNl9m48ORCLyVEbmfXN7xH4fU04nuWx/1LPq/W/7b9rNN
	J3xuPqaMO9EVsp2ZJ0ttAM+PT2WO6VbxqjbNFlPz2++PBu46rSoLKKCBJC8SPDOSeim1Hvu3asF
	xQxaCRbOf8tk1XD/02fl4yAZRNbPrhCcbGlBKxBym9yAkg/nGrUHy0F4/h6qxQapU7VEqApQXiC
	VMH7/c0kyOsERThngPq+BcEzaoaGUh082O5FzY3UrVwvMNJPM8x/Vh4E71svFGlA2sgPHLcJT0J
	4NuA5AFupbZ6zk5t1jJ5jLIA6eHOZzBVlh112/LNXUMhiSF6+hd0McydHcZPEPQDICLtQjrm/MQ
	d8Jc9LHykgI4bYG/Ap0PV5IRYJxCG+G4W8AsuK5iPLdEBXV7kRlyKFjN8wJuK/rSgSX2XAZZrex
	qx89hYx
X-Received: by 2002:a05:690c:30e:b0:8b4:f326:c4ba with SMTP id
 00721157ae682-8b9190a3999mr17615287b3.9.1798049347829; Wed, 23 Dec 2026
 10:09:07 -0800 (PST)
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
 <010101a2a3da2217-19d3f4bf-93c6-4a0a-81db-741d56072690-000000@us-west-2.amazonses.com>
In-Reply-To: <010101a2a3da2217-19d3f4bf-93c6-4a0a-81db-741d56072690-000000@us-west-2.amazonses.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 23 Dec 2026 13:08:56 -0500
X-Gm-Features: Aa3M54rh_dc-sFUpidF2lYszIK640nL4xyJExYuq27MfWrC1UjW2uxmtncyi98U
Message-ID: <CAEjxPJ5N43DBp=6hZhSGLYixLsyKeja8++PuEkYoW9Fs7cY9ag@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 1/2] libsemanage: relabel the destination
 after a successful copy
To: Simon Fairweather <simon@lime-technology.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 12:01=E2=80=AFPM Simon Fairweather
<simon@lime-technology.com> wrote:
>
> A failed write, sync or close leaves the old file at the destination.
> Relabel only after the temporary file has replaced it. This preserves
> the old inode metadata on failure, including when a caller has linked
> that inode for rollback.
>
> Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Simon Fairweather <simon@lime-technology.com>

Thanks, this one is good to go; I can merge it now or wait until you
have a new version of patch 2/2; your call.
