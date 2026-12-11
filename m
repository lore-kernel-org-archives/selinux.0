Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797014813;
	b=QzeiuF8Kjmp98QfjAfFdXlT4RoC+Nn532lkSlso9yHx1lfLjuhBYQzZmYx9DsWi4iuDF
	 ItgIe4fSmNlv3Ho+UOB95osH1J+X/oAsW3VNJE6NPO5fplqqR+2CWz/Yw+6EzCnu9WXe3
	 mk4KAjVaplifrr+P7W6r//RJoNeOWtfra/Oxrq3vtGKEDXh5UNmCExo5TxKJfQe93+3Dv
	 oI89491r3+mHDbkvygx984DHaOpnxUhO/CjGixhjKcNM7xx6m1qa2Yui4cNZEgBwNhWjc
	 DOZXeFDGqAcTcNi1B301u+jKLjuIWkTKGJyE04l8H5M7LgkRF5e68fAyYT5eHHyoWCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
	b=ZkM+XpTKUBMSbrya4jXD9ewPAqSoFCstp5vtqT4REl6sAuq07F3df8BYWBfpIA+QxYQ0
	 8tuBT4A11B/Omfa0rCu91Sp86xxblU88Ao0dHtr34ymc0DsBxpqQLKsXahnAja56I0LKZ
	 Xgg0gPObvjRqKniiGIWZvZhZjpICuCi6xZdyw1gdds5ojYnIHsDrz8yRuu378hXbcmUwX
	 YKXiNGNWtOSIKJbeaUMSMntRyPRn8r1ZXt3LG5WdorFEGfIMplyCMN4fL24cjB9iX8K1E
	 goAifVPerV6CNWQzNImYXNY4rJV8tq74R3BmFQvCh8XJ55+ckiyN5mABR31m3OWhrrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux8nH5Ad;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D299C606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 18:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D299C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ux8nH5Ad
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db0791748so1209695d50.1
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 10:46:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797014812; cv=none;
        d=google.com; s=arc-20260327;
        b=Z3kgyE1N9dCy8hvfsUs8OUrrfQGEWsNjf6n+qlxv8fdDmTGcvZrrCFBSw7Rk+G0SJZ
         yBX8KPVAskw/yxaL5NG7b8wnb+3HINKuPndhpkvqDLyAN7Y8VXbCNLWTVFNEAFxdjbbb
         +3I96pFD1DxIUZFLMYAG4Zl3Yi6H4CHcSUPeKQkBeAwlRl+jjTAvBtx9X9cM/XJXS3M2
         3/0V5s3z4NnIQ3x9H4IFEdNmjA2mWt6pcYQ6Ax7RvUgv1L0R7YLqpEbgjr18U8ofwhGE
         VjY7tJycxArbZdVx8DUN6samiJNIOWHPYvc68dC+BsWqq0HsVivXurcWqmW+pQ481ujS
         Zcag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        fh=y8OENoQXnkIsd6Heec7DRDm7nR27NeK7pJJb0AYfjkE=;
        b=Hb2QUYrPZ0Ior6F2BXOdp/vDXuDPxiNp1dBBoT6nLTKlGEVMHBcZNdwo5di4Kvo1Q8
         f172ljQPSmmG5c8YQkjr5LnQ7uwvEFsVP2SP0/PN1CsZOvo4vcQ7YZiNoROoBib2A5t3
         vAou9kVXcS2m/slVNVH+Kff8XKOaR3QYAZeHRnBP03EmyNoHJ9SuVoDeHELDPG75OQfL
         ctMXG/j66mOZKt17aMFM92jsteTx9IlKuGvbT+mzSQ3EcL+ZZqb+hMCVme4z5DLxWTV6
         Jqn9C6uKyMeOGNwaQ7n/jAWdt+TH4W8NR39+nNyOCnKBOCZGaB8UAK21NCc3sATz+XpX
         p2iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014812; x=1797619612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        b=ux8nH5AdZ5B3H9dLOT0JYS4x76j6JzvUCAsTNEeA4ImZ1fU4l5RWOcYVFglMsvHIVV
         gJVVgcMLgcTRsLJej9AZwrx1e7bIZ9eteU5+ID4t5aU6H4TLrmw7qbVGaqkLFgkpuKee
         oTvRP0esJ+1kWrCjwos/RsJk79WFb+tGKao6/KjlUsM/DzPHZ93fx3GwZ3bA0puXOJID
         HbRW/YHnNNhxGR8YjHT4DRxKdYp9nsYH02npLaOhn79laZ3akqG0iyBCcAL1S/yJce6L
         K0PlEAV42i/lKXyssIPCRPWClUQu7ESPDglDWBvc1cEhGzMhwHb8dKykM4wNU35i9LD8
         leEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014812; x=1797619612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VyovCRIZ0eqxX7958aKmjuANt9heFVx1HR8If49T2ao=;
        b=HD80G/Gn2MzbjC4P9Lhz6FUWJ7JQYpegm8eREminh7sFs2IQXLY/fuGKpey6TX/Y0E
         PPIdjGIj/WwUAlWM9r71fAcOPPCnoITaXCBVCh6MQpJgifJk8WCaja/GVSC9tTMynO7Q
         ptpH9W7LNZ5c9eO2Xn2q/OX97X/ULaM2iVxPDGyykaHFKtpkLs6XcKMes1+WxGM9Bbad
         +/4f+DtTpPj/Pptm0YrHLjRpA1izGCIdS2UJseKmK9T/OHcnwhPDuy4+in1HTN9xeekO
         8udwx6GhGjJcgSOYVGt49wGeE5Cvuqa8l5rXpJby6VTKCpgFQnNEkLuAsL1FJ0cc8x3g
         TQfA==
X-Forwarded-Encrypted: i=1; AL+hErEFfw6yvTPGiFTdwrvF9IBqOYYDRxQitFgaqGKWIQLtRDc4oe1d4X2xKZtMInT3+FPnnNo3RqV9@vger.kernel.org
X-Gm-Message-State: AB4q+uF6Nx0drsejTM4i5UHkWTBQuEtaYiGDQ9t8lWZjVeinYjjJ0LV7
	P5b2mKFQZ8bE4bHzp3onGMRsdcuP8Pe/TQhiySzRBGG7B+LaDJx46b893AW2T+wX9VfTFZXY1RG
	urpboGJh88CK9l13qPdgV6Fq9ZgSSVcRy1nFi
X-Gm-Gg: AZFdTZe/YxXXKriWgJeyX+XCTws4RT+8YyjDXY0PjlS3WX4ulXJ817DG0H4P/dsWNc4
	BArB6jx+NPMcYiflXmsDzJHROZMVwWflQg1e6/aeKMFVaSLkovhuZadyze4JMAS/ApDy81TkoH5
	hooMmrmfFz+pp6t8l3VWGJgGLHNJ/oKYrISSfnIZrPuDbu+a9TIZXwlNMJqAoxNdAV2XEQu1fOu
	883937LFK9JygR8FDQ+YXepZ6PNLSRlrayvP/jgFibWq4OtAKMzIooO1yPszE2N27mortbQ/x8B
	GhiEW2LNiy++YECErCKDHDVo9Mwy2ltlKnWIQne1D5ST+kku0P1MPD+vyw8b6elKIdVzEzk/TD1
	4Hm2ZUB0+QfN+CP3Mdlx1V1mafBklr5R9eZLI1ANxnRTkU7RrHHZzA2oxzo+F2AfbQCQp4WNMAK
	8RFd6yk8LeOyJg/th1xxwUdiPLjOfjGVWFi1rn8AnmkeyduYfSaq5jBNmOm8PFixeIVltLsWxfU
	puv8cud
X-Received: by 2002:a05:690e:c87:b0:67d:eb6d:7445 with SMTP id
 956f58d0204a3-680501f2e94mr2041278d50.90.1797014811779; Fri, 11 Dec 2026
 10:46:51 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <y7v06k2ZzX85teLSny6awJkSgJCJ9BSXWXChAp-tH0uoNVWiZX_QgwfUDWSYVwNCuKSGVhjwWspDMqKGupT1VzTYJftzxgr2El0FuP56DDE=@proton.me>
In-Reply-To: <y7v06k2ZzX85teLSny6awJkSgJCJ9BSXWXChAp-tH0uoNVWiZX_QgwfUDWSYVwNCuKSGVhjwWspDMqKGupT1VzTYJftzxgr2El0FuP56DDE=@proton.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 13:46:41 -0500
X-Gm-Features: Aa3M54qiUQHVgvl-VeSrNDxGo6CmxN5gjhfFO2Jzr3duA_L_UYkZv3wIIx7Y8D8
Message-ID: <CAEjxPJ5P4yFDZF0VDcJ5TvHD+RugmHW_YW=i91zDuUVM_-3D1Q@mail.gmail.com>
Subject: Re: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
To: contectforbusiness@proton.me
Cc: "paul@paul-moore.com" <paul@paul-moore.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:18=E2=80=AFAM <contectforbusiness@proton.me> wro=
te:
>
> Three error paths in the symbol-table loop of policydb_read()
> jump to "out" instead of "bad" on failure: the size_check()
> on nel, symtab_init() and roles_init(). Every other failure
> in the function goes to "bad", including the analogous
> role-transition size_check() just below and every read_f[]()
> failure inside the loop body.
>
> Jumping to "out" returns without calling policydb_destroy(),
> so everything allocated so far -- the symbol tables (htables,
> entries, keys and datums, including nested structures) built
> in earlier iterations, the current table when roles_init()
> fails, and any pre-loop ebitmaps -- is leaked. The caller,
> security_load_policy(), frees only the sidtab and the
> policydb container on this path, and the policydb is
> embedded in that container, so all of those allocations are
> orphaned. Repeated malformed policy loads therefore leak
> kernel memory without bound, roughly 66 bytes per attempt
> for a single valid commons entry.
>
> Route all three failures to "bad" instead. This is safe at
> each site:
>
> * size_check(): symtab[i] has not been initialised yet for
>   this iteration; earlier tables are complete and
>   destroyable.
> * symtab_init(): hashtab_init() zeroes nel/size/htable
>   before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
>   on -ENOMEM, which hashtab_destroy() handles.
> * roles_init(): it frees its own key and role datum on
>   failure and inserts nothing on failure; symtab_init() has
>   already allocated the roles htable, which
>   policydb_destroy() then frees.
>
> In all three cases rtk and rtd are still NULL (initialised
> so at function entry and first allocated only after the
> loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
> "bad:" is already the error label used at the top of this
> function with a fully zeroed policydb, so destroying the
> partially built one here follows the existing design. This
> is the same class of load-error-path leak accepted for MLS
> range category bitmaps in range_read() in Dec 2026, except
> that here cleanup is already centralised in
> policydb_destroy(), so only the jump targets change.
>
> Testing: reproduced in QEMU (GitHub Actions run
> https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
> 100 single-write loads of a crafted 65-byte policy (valid
> commons entry, then classes nel=3D0x10000000 failing
> size_check) each return -EINVAL; on the unpatched kernel
> kmemleak reports the leaked policydb allocations
> (common_read/str_read/hashtab_init + policydb_read stacks),
> with the fix there are no predicted-site hits and the
> -EINVAL result is preserved. checkpatch --strict: 0 errors.
> Harness: https://github.com/thisisforlearn/kproof
>
> Fixes: 9f515660c829 ("selinux: check length fields in policies")
> Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>

Your patch seems to have been corrupted; try sending it using git
send-email, and if that doesn't work from proton, try creating a gmail
account and using that instead.
