Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797451844;
	b=mDDUrtoOf6y2x+Ogly77k+riJ/PpV8M/mokXIq8eSTsdV3ZLBLSGqzsT8Jjm8Ez9iSA7
	 YMr4bXYoGm9zJLUXgGHYiWt9bQsjFPxINLzu3F7ZUgeZ/X1W/R1lQxa9CS+/+Gf1TKOfD
	 v1R9jQAFMygkD3P1L9N5ZR9nmMFlK1DyDkDb8Bv0/ORNoOvQogsu4k8mFul4b7RZULK/c
	 7ivObjRsQi8ol6BGnkOQd+8vaepk1g4doKz41+J8yuRhhOl+3zpC7/Q/5vU7oXFUQCrJD
	 TzLSFUTSdwwX5M6Hk+tQRnhk/gKEGP6IWgLKivYn3JI3BRmSvew+l7smKfolAn/LiHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
	b=gcK8aO4vGOcngcCftemIZciZvSA2KRhTEEb0JxzEal9rQIiGCJVuZbGaZFw8NDgVJE8T
	 kovU1D8hv1Xy9z0yq6Tjl2WvFT30C4cd4kG7URBidjayyn3sPvNfOd97tkno/YOExRrCO
	 Eb17iRSRJVS6DpynAxSTConhyTJ4vd/YN+f52WpdVzFPeZdIYfWyMaRx/T0h12hqxE0zA
	 iSto67GmgM9nmHgWpgnvkV2iDUY95sia6if08oSnVNeSvR4x/6i8gaplav4xZ+qkeBUYR
	 QNjYXgZPOlDwbDKTA/9R1brl29JlS5loVjDd8EEWAyF0ZyTwKNQYeLiFmY5cHM/jpHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+tUOHzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B979606A69C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B979606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+tUOHzp
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94b0803169eso3786085a.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:10:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797451830; cv=none;
        d=google.com; s=arc-20260327;
        b=KFjpI8usQ2x853zldQNvQdJiESatDNGq8qbVfUtPZyG4jgdP80fbUgPQ3Q/sLxZlho
         rftW6xvLtMrgIMgHnFJ5+Xp7zvm4F3I/bAu4ZHHS5kB0ffMNeUuW2uT9QNzeyYnalSS6
         Kuj+6sXkKLGUwrfNBwRHJNm7cZJV/VRLjJPkj9t3Y/XUWGg0oaIHSQR+tOzhyQlkNnA+
         +837RawX9uhMOVMqIfAkGcOiC5tRv8/LSDV+VpgkspNnxrpFbJwdYphrkwJSEFtygWbL
         aS4OIxkDtmyzZYfacHGEWb4T4AbicavQNUa+I38eEFSFCFI2+SJqEUDxEBAVC72UFEn+
         6Nug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        fh=ps/44tTYHcaCklW4FwJca9FCDCC3bZeU8vJ3ihaipEk=;
        b=j1kzNDpLjS6p4FWILFJeVGt5ptDGQxWsqr4AdM/sFmUmxg/NXjUywdyVXDkj1XQtv4
         QC7peFJIUq6vufNI0LlGUwxWOQdjfiv2yZA8J+kgl4BzFkMfdJ7ZIkqKWLn7GeR1Eiir
         q3IOQr46xv9EhguC3d/z3hx2ogADBVmsYwXHdBB3QAtvCXX1fn4DoeyHXQYmb7WjTNES
         zR6vHySRBKCCiWYvw++qFpMrtuYudOBYWbqdSwuubaSHox1JNjT4C/DjYFFYCjHbHKiL
         4Wy/nm2O895u9hHLTvLKre0Gc2EvOPn9/N6p6el/llSerUW5jHftPQLFDvb18d0iR9H7
         u8Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451830; x=1798056630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        b=q+tUOHzp7k6A8qXFgVVFsDfnKuTX0eqqpp21OjjrfN+din0JCVlGuxmv8HmwCm417i
         agXIs6XpzpHkIouR1NnioW8YR0elaXiI3HPR/dPDF+9h4+jNa0py5oZADuzJWBr366z0
         JLvn2ys/KPlQlU5A5XRsMBCKouFJ5mIGdl/1Qi+TbPCFAgiiYCx9EgEa6DzWF8jLF6r1
         p2OYVn7NarIzBLo5URwFanCwnKThm1+377537J6Ol2e16PJNkhPuKVq+ENLkjmoZalws
         jHIpPN7wcOf8HRNValk7AkoMxl4cUkcjylQimokmcT/tcxBUl16Mo72MfIf8SNOho6Sz
         RQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451830; x=1798056630;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oS/PhhIevRIIuZECRyc7p4rgu3iDDwgHA63yjgj3YAk=;
        b=E2WeYCSjBactizIV1tVHO742bVoXafQxifWLE36Lg/A2b8+y0iervzsEszMGglQt36
         d2+YrdVOdmFmEUEVBv95ChA+oF3FbQbsrMHTl9xupjelMUCWh+NP1JoPZnu3RdCN58DZ
         ZnKKvI+rZTgVU01YBi7xKoGfGmKHtjyFM+1ZP5iO28Tm/Cox55QD7GILNX5GIZ9wSBwF
         Gm0cIP7/ZBMnXJ24hXQtjE9cLVzBuaZH6gSvbnZkcMAzejL0xeEkOD0QKBDbXQ40uTp4
         WczicVGodrcW75dkMR95OQfmeB19ccwJgNmkl0wm8s+CXxidJ90j5mp6GEv7kqbyfsEw
         tPVg==
X-Forwarded-Encrypted: i=1; AL+hErH4/LAZPsALz9tlkGp8xuEdZ9wEyWjk4ALSIjIch9HbIYNTyJdLiTF6ohpZAMVl1+zp5pmaiFG0@vger.kernel.org
X-Gm-Message-State: AB4q+uEbFM09S7iDA1xpZs11eN94v8uxKUIF1p8Y7BMkSKLDvz+fbTvx
	knsTFoQhjsMDaTy5G11vFW29FeBvTUASylL4FMfJPnj/FYNmVpnSnEkjbphrlqb205VIDVJ0leN
	v+l6WDjJZu6GP3vM2PQaM9rmJeTmeadU=
X-Gm-Gg: AZFdTZeAaHy0DEWcJ4BARzEQiSkezzbu8j0qex5GW4ZO0HPl9jcD0Zo/i42++LKtIsz
	ZlOIVEs7xvFTPSl4ow5SwRa2NQel7w17o454elwadn+40AjfcnbKaiPF+OttYlSvJoLfEvTO248
	9pdquiI9dZqF/+z2ltcLwyLZKymDofeRJ4w4xI/p1RigFFbPO5PBL1JJrNZTWpA8M2HFNjwEhaU
	O4KeTpTaZUiL4hb+Dv+R4x/0FOM7vSGv5lbUOmvYfW7rAgKeZh4bDtwbLY9gUFUKGjfqcf/j1p5
	BiiG+bnyzoyrk0ltAHDu/l80r7k2IB1gyXw4b/4tL6yd2WVviIYGYBZ3bLjpi11Jzf4QfpQ0nl5
	72ngePdOZbpSaI5ny2lOPDtiEOGk5HFapw5LyurPiYoXLjEKuvShbgJx7hiRRqCjlTf3CgMeSkb
	RlNa6kBEizmve8ZmdhL1dU3kpyeh0J4iMIuNe5bZozs3TD3lirCnNFVOD64CtFo+FQl6FmZwm8R
	8ZF5fxUkQ==
X-Received: by 2002:a05:620a:290e:b0:93e:618e:a2d0 with SMTP id
 af79cd13be357-94d80c003d6mr598450885a.60.1797451829702; Wed, 16 Dec 2026
 12:10:29 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
In-Reply-To: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 15:10:18 -0500
X-Gm-Features: Aa3M54r9IftjKknqqWfMPjIpovr3GhdAR1xJEdPU0aXnU6eNs64msQd71ZY7Tbw
Message-ID: <CAEjxPJ7nfjCkdKNv8rT2vCZ9mk161ypV8U0nOk4kuiN3gj_2Fg@mail.gmail.com>
Subject: Re: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
To: contectforbusiness@proton.me
Cc: "paul@paul-moore.com" <paul@paul-moore.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, 
	"selinux@vger.kernel.org" <selinux@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:31=E2=80=AFAM <contectforbusiness@proton.me> wrot=
e:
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

See sashiko review at:
https://lore.kernel.org/selinux/sashiko-outbox-268619@kernel.org/

@Paul Moore can we get the sender included on sashiko reviews for
selinux list please?
