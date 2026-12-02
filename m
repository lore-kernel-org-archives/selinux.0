Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796240781;
	b=ykoP6jeS2NH1PXLmkcBQ2aY7Xf1K5egkWvvhyvQ+NLkLzR4QWgKGIr47cdUHUL7p+8BB
	 eZAG8l1TpB6v8M8xZxRZ3Y59jC7qTGUwbSpBwdRtJGZDkxFdsKoBetltcl1CuOsUBdg9W
	 7QZ+nZO3LgAS6fJtpd/LWMN2s04b/pZ4pd9qjt5g/loHc1M/61iUvGh2ludZfuCFy7Qko
	 7uRAYPbx6yyTxcKCOf/jD4JvP1Cui+utq7K8HTHFEwpHvTgb96JwbwFdJwPsx2aM4dxCJ
	 YzBByOTz6WK4GaRRHZ3pIDNYh6AV2RJBH0zQCPhNGeZ2kmPuGT3xxm/VT9oLihc+/PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=U+4h6/nNrvWXuGktRkOUgxzIDn9SlY+JjfMCuSVmLxw=;
	b=b1cXbY2WkDY4pOnnEuPxiIiFwL9LDh2mwd7lOQ2rLlQZ406px5TI8o+rjgDQx3EXDCAG
	 Xz2gK8d/sleb+ytvJkzFg5i6jVKsNDgsq7IuP25nv7KTdEf8ekR3Kj07fbWTERYY+EeaK
	 XJqre+lauZ+YA+y+CNu6EcHd6ty21n6i99U/Vi/B2axmXNbxx4gB11r7Vc+tg6K9Ukg1u
	 ppDg/WkOfrZgwH63mrJw5u6Ruvpf/QebJcIyFJSQzFrrgfsUHkM3zdCsB4yKKJLIsNwn5
	 zadrLdNVPZotS4lA1MuE2I5nAFI6hvMFhaLa8aTrxdo9JOjwuwMOs0Ns/idMPEGUm4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RdW/OZnz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E37606A336
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 19:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E37606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RdW/OZnz
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-6767d92cde6so14666061d50.0
        for <selinux@vger.kernel.org>; Wed, 02 Dec 2026 11:46:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796240780; cv=none;
        d=google.com; s=arc-20260327;
        b=NiGnr+3xfKLJo/HaEE2/0/FXvToK/tjftKfuAn4H33po0C+k4n7HrfRmMHhyxvawHb
         hh1KKlGJ33mQLMtwcbd9cb/rIAvNLJI/boeYRJvhT4F4TPJL8chZm/OB1R66w3uPzNv0
         y++9HYcKjpNYNnQe0G5CJyXkyciIOFPyfIqloZ6TNttj2zR+alnAj1Qm5IRxTLTUuhv2
         /DuU5E7QPDCtiM2CtMwBV5RttG2ztWyZr0TFLhUiOEkGiYqyWR407Orenr1ojvJ/srj4
         vCbQpwIaE4TuXLNZ0YZfN8b3uTEBRkqHLgErbCPdLdAVTP8fNQGvC1hLesPHK5UY9sT0
         uPUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U+4h6/nNrvWXuGktRkOUgxzIDn9SlY+JjfMCuSVmLxw=;
        fh=VWwbX+H1Sc8ilbX5LEN836EN17/lKaPP6kwZv2JuZcs=;
        b=RVxsr8J2llg/cC8HvasFhmqx8hpmmuH8qvMSM+DiY0IUK0Aq0DMwzAXYucYKm4xcsd
         YIZ4tWkusCW3HsM2WieRsFj9R7Xrj30I6OG2zZRKB9A/acRyh80j8RlI8mqot7AwIMgl
         BYWk+gl9wPBb4ETEm1av7C0OLbj6f2XxM6YSkTqe3ZoeGnJ4vI5vhiTTg23uDjWOgk2z
         z5XTPod4c0Cq73WD7duv1hbAV1VDIq8j6flfl8Z2uL9ESw90LprMalwvoSxXHLo5QrvC
         N+jh4xcXz/mp5F66c0/Gr5vr6enQXoOnODWA9N5CaKanzXJpwkJJHOKqBzUSdc3NzPph
         ECNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796240780; x=1796845580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+4h6/nNrvWXuGktRkOUgxzIDn9SlY+JjfMCuSVmLxw=;
        b=RdW/OZnzj52nNYUEaXFSILYyuM2dUHhvo825CeHx5qZu/iJN169FgMNHD0XjTmjgvh
         NSZk7FaJy1q7jepDjB+Tjhf4eRjqfKauTKybFdCwR/PpcracShr7pzWvklTMTDkPl5JZ
         6SjvIVa2RUxREPr+2qPssSm/nzHv68e4Oji2+BxPhWtc88NjjTlkQwCq8tOGAfWRDWzf
         7WV9QKJYojpcelLsb4RlYXeOy5RL6anOXk33gvJ94EKlMU9YbkQMCWCGGpauhmFvARnq
         CX8PC5WzIssXNKOPCC9zzb/De1SQ6KeefEyAVnYrPf40Rtr4HZ5Jg2/ultJNwnwLabRU
         5YuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240780; x=1796845580;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+4h6/nNrvWXuGktRkOUgxzIDn9SlY+JjfMCuSVmLxw=;
        b=oHBCaDX8l4lbvQUDOt+v2dvmAt5kCZAPOm1qpxHfIK1Sg8PgDMhKNpyNEvfVfSvYWe
         2xYmjegTZKMUEj/0iS5TY/8bPhSvFO4EVmY8hnlWqiIjWAjvcCGeC9keWn6WFmnXkzy6
         u3dpq1JcdsNL2lE1qG5tZMBnjd5d8G9gPsB56iq2w04GZr5MEm68319U06i8A4FW3QxB
         pS64sptl63CgQDhK5KqQ22qch4cqovcUSz9g5qVEpKxAnyxbmuLH49UGIcXdXFYZZ6TF
         JrdMN1O+bvI3N99U24v5/kPypZnUkWSn1jW9SS1Lw5Tb69nsr6gkbN3I6ewaV6uVUjO3
         ad2g==
X-Gm-Message-State: APuU4Z/NpSviDWsqjXp7AsXxekFc4BK1kLFqW6z0Xmbu9pMZXCMcTWAI
	KMowDE5Fnxy9CzoIRkXN2fxx12/F4O/6bvZk3R9iHlnLpwO8LgQFY/DqZuPqHpwk2dhtsli2oON
	W/B04J4xYMazcQ7Q/mFozwvYVRMxKLNk21C1MutM=
X-Gm-Gg: AZFdTZcHC87TZ1RvXrcfLduNapEVWhmH5/xV+XKZoPyBZWSo9kl3Otb+thfbJoaxbpX
	h33L72/mdQ9cZroWHhQ87XduW2Y1i/CwV8bOxLwY1uWxPgQMwj6lHOtH92JI74V0vN4ycWjOS78
	bYzKLU0LPSmgoOX7yeCJeI4P4IIpqE3TngWez+x3ghVlmUqJXop2dCiAFppQMvpz9S4fYJtjcNF
	47aWXaeJjd9RqlMnIZgIkbIiRGcFs1cR6LJslsb60pYhOA6dDY/2VHSjUMAVIWjds9h9n+uHYWw
	fZnMBXSSNWES6chAOlN5e5PLGEWz4OzwcbgA1X/LtETXp49rZJRBbx3O4KqAm7VieL/YDMvm7uR
	CW6xYUsmMbCycQ4nE6N6sdOvD+kEu4fwS86frAPdvejq7b5KIiWS27WVAvf3AnwRG5T+pCo7eg4
	fNfHc9aUc2bkhFWoePPjHdj3T/RtP3dyzcv6DRvY3XpLEYiS/vuhQ5jT8YCw==
X-Received: by 2002:a05:690e:11cf:b0:679:afc8:9d2a with SMTP id
 956f58d0204a3-67df440f173mr19909442d50.54.1796240780557; Wed, 02 Dec 2026
 11:46:20 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pjd33sfo5d1.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
In-Reply-To: <pjd33sfo5d1.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 2 Dec 2026 14:46:09 -0500
X-Gm-Features: Aa3M54pAobqSNru9kJXimvxLmvXZYY2Th4_fPDh9J16rJk_1FE2rHmKxdeFqHuQ
Message-ID: <CAEjxPJ571Jou0UPR4eb7f3-4VVTwEc4Q8Cr_rQ1oL3me9CkUCA@mail.gmail.com>
Subject: Re: ANN: SELinux userspace 3.12
To: Petr Lautrbach <lautrbach@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22=E2=80=AFPM Petr Lautrbach <lautrbach@redhat.com=
> wrote:
>
> Hello!
>
> The 3.12 release for the SELinux userspace is now available at:
>
> https://github.com/SELinuxProject/selinux/wiki/Releases
>
> The release tag format has changed to use "v" prefix:
>
> https://github.com/SELinuxProject/selinux/releases/tag/v3.12
>
> I signed all tarballs using my gpg key, see .asc files.
> You can download the public key from
> https://github.com/bachradsusi.gpg
>
> Thanks to all the contributors, reviewers, testers and reporters!

Security advisories fixed in this release can be found via:
https://github.com/SELinuxProject/selinux/security/advisories?page=3D2&quer=
y=3D3.12&state=3Dpublished
