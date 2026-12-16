Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439298;
	b=Fl+6oCPMjT7lCIYvskSVvLEvbXRglxqvS+CzVhiJi1eXL9pmpP4OlFwcGEmNSi/8MpEX
	 o3HrpJELOT/MpGM8ELaTkgp9LSyNvzb9Nd9L96oERBESpkSORaO4aVgs8jlJOAKow2dsq
	 nymu4t5U6fnrnB9Vl0ksoQUtwjEGrMNg5jHYxU+yRDTgcogPkU9IzjFDnY87WRPjhYhcs
	 KTVm5fthExdWQXfwV98PQNV4+WJMLO/yYZtSyYMEabWAqxUv027FARgQYWMU+++Qo5XKM
	 1y5pyQSP2CXKykDamOzhmOxm8n00uYIOkGbxBC/K+Y7cKE00X2eBAhWKC3gyuZG0SlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=8h/zEPYRwHWzI9NrutARVmHoqgcgOqdm0q4DWwgO6Hs=;
	b=LOPDqL7M+JDnU8Ht0Z4Cbd2vxnb1LSlipVjOl7sV9loL26smRlDfoOFtHjGdYchnxd9Y
	 seCBCfaVu5fWb9WL1bs4aSrfg8Diz2KpoNHGHYrwnbgji0APZChGrY91rXXiYVdGATZWT
	 lbklFIyKiUAV56QpzCOHuGensYFKLuwMfR9gwXIL9KI1Hf6MsY+bu4zK7VubK2rc9GzTQ
	 CtdwcToqRrdufnSsSWUWCm74tDSzrB4vJvDRuYIh7IGrBJcYew2GwvrEt2Yo8MyJ/ZYP5
	 WGOw2FIAO4AEGD2TJoxAZPam8qZo74w/chf+hVTRducbHGTa6xW6zhF+bkDg4E1Ak6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeL7kFyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E32606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E32606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oeL7kFyt
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4c2da74c0so21488477b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:41:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439297; cv=none;
        d=google.com; s=arc-20260327;
        b=hi7zElf0zi4/9dyFH/ieqzPqDEZ5dXGUb6eODG0ExiSSnavN60XJXf8ldgT44nSXrR
         IZPK9DzPbCppekziudSKR6ORF5VE2Hhp2qn39EJDhJrC3nxtiCwQcQFDR9KOiuYyUok7
         p1PCS5PHICZ7urdU+yiDyiZqiLz7mpOu5WqiPOB17e6hJ1DSloKWp9tGlCQVy4EPf6dv
         QgU6cG8Tzhg+kIFfQciEf+vXcRoMQA9zGbogMSbSUnXAmiOJpvnelKnMb9ySNRa1G1UE
         skvtGuvvculWgppokv8AK3iFac3HVpyDzMTbRDzFiVfgVbP9xNXHA3idnNwELQhkDUxN
         hJ7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8h/zEPYRwHWzI9NrutARVmHoqgcgOqdm0q4DWwgO6Hs=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=SLLuNJtAHX5Fyhx/4zfO142DXRucz6vezKYcs4fqSrHh4jZCZGalGFSA2mFH6St8xm
         jjeCDV7Y3ipjX3+YuYOXrSN+48UO+eNyM7zozCJwazRnrdLJvZ3sNILMsYg1257PVlDQ
         wEYdk6/NVwmOXtUCqscMcU9DUXQaTDDOvF4qPwy0XqPEZj0nx6fkyt0tIqUZrcBGWtQ5
         etgkxUlLOA+qndWp8yry4WZ73n+YzWibFFCV3V1di0o6nU0vNNc8y+yV/9g2or/OBpKS
         KkXEsOzqauat2Y7dBqO36XF0493/70t/vhRlAsVJHCW1pFxVWyo8dmcTLiMHKIU8Uzgk
         Ph2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439297; x=1798044097; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8h/zEPYRwHWzI9NrutARVmHoqgcgOqdm0q4DWwgO6Hs=;
        b=oeL7kFytt3FCvGfnINfR3cv+tchkMChJOtrcB82OW7ODvTPeGzKRItaqhE8KrJ0Kz2
         Pr/CE8uZUhE5qkGKVjkMcDfwkfsX/JIxfxquLXYe+4j/YF5E6i0W/B83t3ZcgoiRYn6v
         iNvCViz28H0E7+uNP+cVGdk8OCIvVvwwgDSqydBH09T0Q7RKxdEuxPKnyNFIVlUZRGuq
         aQh2mP+zM75PC3V3vXnnfw4sC/gPaJHCQqddahPpj9AR91wAYfQ7Mc4/S6r4P8Vlhmvw
         ZPMtofHQuB6aO7OlZdLOw3wyfwC5/8vUVMrmVA0lkFZrDzQP/p4jLLpLFNR1x7LVjsUe
         /awg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439297; x=1798044097;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8h/zEPYRwHWzI9NrutARVmHoqgcgOqdm0q4DWwgO6Hs=;
        b=l/95XwWUPXZDpndM4D1EMbE8BbcdUzpwAhEq0Jn4ciputHFZtydeW0WNyNowuiVrrD
         bolGxfInWUpgpcV99WmXIUeKnWl+K924AzhhGDG/vq+mMRqlVnXVZtpubOGwd4R2KZaH
         ylpOBo+L2R3CYxiQVod2pQe6vP/mR3M4EyAU2rwVxRG78svcFDnmqIfL4dl0bd+CMTKm
         jVsfRm2aPlm0nQooTIWzsXvdJvMVedUagA+XN9IJjzURongh3jxbQtKo1FvSuvXSGejR
         rmzNkI1FDfKcHH9SGqi2rgbWU5hShUhu0yAaLnEGXCVHBv0nkE1f7CsUjWt4jA+QOJzE
         99iQ==
X-Gm-Message-State: AB4q+uHQp98zSY/GVloI0eCozgL4PFbLsQXwsJFsIWzd84hZVHRPvLZ/
	n/fF+jlLnxacgYBFa/xYMkz9jJYQPbvv2NKaJOIbqLzc98jLn+qaN3J2FQlMeE5MNaJyVdcjeTA
	j4MdfEnfwF3CWr2jahpYdOMlUCIi+cik=
X-Gm-Gg: AZFdTZd1F+aqg/PNmuhPErcYTdw16zOf27KBunxBtqNROtg/uYeikrndLrrdBtSsb/Z
	YX/He4HDrgalJxdYIdCafRogLY3eVsnl2Qd842UbLeJeUT6Nw9lnGNYVxJ8A4xv5PNg6X+bXyAM
	xcBLWgRgDIoH0rxA3kyWXPFDiG6kr3K73u8EwwrBwyzBPE1C9CYOXgk3mzLVHP7Q4hc03wch3Ur
	8pphnPXgHzXDAkNyn/EcKxXotB8YpKQ/cRo3FfUxUEEs4LYkGeWL57QWvyLaXw/a6e54uMD3VPg
	bB2XVtLVk3LV2z5EvyrhFir54PCjnUDIV+2Jy1bTI+IRqspQRt9tvFjrT3ZKu3eTSCGjhOyrzNl
	XZUNIpsXScMBMTYAt2Q8er6OGF6RwX8dZaJVYjmzCIE0WLCGKxhdGHyGsNOvC418/V3SqltOJq2
	iFBzkjqmqq/7oU9cXVsM5kocPT3hO4nSzv7W5KZdZayQhMW2tMRnwcKlZ8FVMnGHMU5ryDouHQt
	oIqUXR+
X-Received: by 2002:a05:690c:c390:b0:8b0:d646:95ae with SMTP id
 00721157ae682-8b7bf2581ebmr7772877b3.18.1797439297311; Wed, 16 Dec 2026
 08:41:37 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224940.306300-1-jjanasek@redhat.com> <20261215224940.306300-3-jjanasek@redhat.com>
In-Reply-To: <20261215224940.306300-3-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 11:41:25 -0500
X-Gm-Features: Aa3M54qK1p0bZ6kpQBLWYjcRo4T9e2SRHQEdbngjSyh8gYi7HAfYZOJtw81s__M
Message-ID: <CAEjxPJ6SzWaDny=3xQ649MMVAfNxd5Sw=0Jr1FsHYvr9Cr50OA@mail.gmail.com>
Subject: Re: [PATCH userspace v3 2/5] libsepol: do not merge separate category
 ranges in context strings
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 5:49=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> From: jan janasek <jjanasek@redhat.com>
>
> mls_sid_to_context() writes the categories of a context and
> mls_compute_context_len() computes the length it needs. Like
> mls_level_to_semantic(), both walked every bit of the bitmap's nodes
> and ended a run only at a clear bit, so a set that skips a whole
> 64-category node was written as one run: s0:c62,c63,c128 became
> s0:c62.c128, 67 categories instead of 3. This affects every context
> string libsepol produces, for example from sepol_sid_to_context().
>
> Walk only the set bits and continue a run only with the next
> category, in both functions, so that the length still matches what is
> written.
>
> Extend the test with the expected strings for several category sets,
> including runs across a node boundary, and with a round trip over 2000
> generated sets: the string's length is checked, the string is parsed
> back and its categories compared, and the same is done for the
> semantic form.
>
> Reported-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>

Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This patch (but not the entire series) has been merged.
