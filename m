Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797537877;
	b=lRAOMlGTCecfae9sNnN2ueS45sMp7l/7LKIbORNBVaM/BxhaTvX7jXyk2P186/lt0et1
	 wOipz4ZUHTYLPmYeeSvC7a8xE024jNWeU1uqCYaOVyZMWHgCXr9RI9u0+r2IfB/Ba7MdE
	 HobiK/fPPVQZnzCi4wthdWXN4Wx2UqSsNWDSKsc6UvMU9FWV3VaNOOR/Macg+fAOCCUR7
	 pXhJvlATw1X1S2OuavmBdUaJGnqs/rDDVqzq2SJtLBWgUosMghDJoZYvN8qt/kzNmOBjz
	 rhYE9ewpSxh6sVT8p7RLtOGYFCjHjAYMw6wvaGJiW5m22cejzHEDMC+imFltj2QHwLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
	b=D2xnaglqyoPz/NXdm/pqPTClDf1JUhQJ7ym+Bv2tI2rm/+FhRbtX1eam+bPEmJed1b+Q
	 iJPlKgx4yhLAkQ2wNg6We1Ao/WCiPVgj67OQ+TQNwbkY7T0ZKT36QnlGBNJWCc24zQD6S
	 ellvuvcZ/N7ppOuSsw0pcx9YCl3SNC0AYLoQkUO3Ucv5Mrj4luBeZedpO4m4pPXQeyDT2
	 VrZQuhuItFtsdSVDSrkKbwYNb4LfnCCTlr07S0BadbTxpoxt9cQiHM3/nzwpbJqIBisJn
	 JImWR6OL5GVYItnNSUhmCxoP9E05iXENHHKZouPwNkLUXh25+GdBTS4GTsM+x7GGk3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFgqhtRC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CA3606A323
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CA3606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CFgqhtRC
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4efdc8c20so9066267b3.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 12:04:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797537876; cv=none;
        d=google.com; s=arc-20260327;
        b=om94alLX5ck4dLKh64g6BAh6MNRukOchxI09Ca0jQol8rR5frfYEQ031uYZH6W+oIm
         +a4snJiRsWU/EkILKsqVbmz84SegsrH/mudV+J9xAS4mJybuKyYvv0oQNUTm8JPVtXDB
         V0FbG+NfPxpjVy8eFXCEBtNW+mN/0EyZlU+qFXczTX/cT009vpGZf2yhrtYM0+7k3sLV
         6nV9WIcsJsN2sOhigM2o+6rbFkU9ib5YNAPDVzUTvTjrA9LgKzRxhLVaLKEJtpu3ep/8
         srGu7FPOY00FpSwG8S2bBVmSmmfwSVTlTfZC9gAPWX+iILn4xqiubg3+O4rLTlQ0afEj
         lHZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        fh=JJ0jQqLBc+C+FFOlRMFnFv4hBQ/OYTPPo3t/hhEi+HY=;
        b=UuD1EIfPhhcKWf1+NOzKxoyILm5qi92vSDX3kAVLovP/j2MkPH4Pgszz9XM5SW8gKf
         2UauuUqYWfuJN8jbhs9R/XO06whzgZdxkEGVKW15T4hSKtho2hd0g1s+L8Z2t2YLJz9m
         usguZleJK2O9zI6BiaZi8fsXpOYRWihCRAvC98UlGiuqXOxrPqErDnjcc5FYvPccw5bK
         cnreNhxc+TaGKD7qfWe7dCoM1yYzB+wL+v3ckN0o7SztrTasePEulh2OCr/9j2rbfSGF
         /jZFWrUlEsoaf5HZp9kAd5YwKVx9oFrMndw41FHVMNNThyNO2bfdzBGJI+3e/VTAeTYk
         Uq4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797537876; x=1798142676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        b=CFgqhtRCrEElnBGng5+oB0VzcXGNC8qvouzPId7DN37SvtBqxOKSLdGoAxsYqrVlfC
         JZhhr2yF3Ia95PofPNON+u5YDyvL+26z1CeSUXXUftm7qYbecrnTDRQDqdPjnrkVVIRk
         XrWeIG3H8QLXr7EwcjP9okDD9QU0hKtagH1kZ3//UvwBw1qKSzqfNCQgzw4vb/xr8CR1
         GWAf7c8PwaqfyNsWbv21hb9AeRlr/qrpf4q2pskSuGUZhf2RrgOeB3+nJ9AyjKqB9zxu
         RUEeMdS1Uh4aHbkX6vR6w+t27gfV/NbRIUjI7OnNJJuivnuXt45IdBLAjByhi5+YZYcf
         QZcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537876; x=1798142676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XyzKLoEhCd4f9eFW1OOiCx8rNKC7iskD9NTXmajn+Wk=;
        b=WedG4rr/HRa1M8Ie6wOPdP9NV3jYzH0MgPXu1EnNjfEtL47iSRuTF5CcTSGY/Jo/CL
         nsckwUvREDLViGL3vnddKRI+cS9TUhlaSo2Z9evwceIqIIcYsuSy35Daq/9UCvyCJfRs
         Q1jMCeniNkKQgv4psLNSGAchRLKaIypA6r3HJYJDmFp/D/R+Jfyq8VvqqJ8p0Ne56aLG
         z7O1vJKQ4iI+wwJskBswth+onlSNi/mplESKP6Zb5W2Jd7w+95PqANkDY8ekdiZd/B8Y
         l8DljoFAbxJHrA7ZZyCq+UWJ/Xveko1bsPD4wH9smvbFuvUvuBgBNF7KS8c2sbUqvBC4
         sROw==
X-Forwarded-Encrypted: i=1; AL+hErGMfshoMzPyCt2dqROFNtLr/kAkMY1xVnaO22uWTQ4H9TN6+Zh5u2nS2KUol9dNAxkNKdiCwx05@vger.kernel.org
X-Gm-Message-State: AB4q+uGrU1b61ko7gfBjh/Bsx44iqdhBKPvvAHHA2ve3gyDOFStdnndi
	FQTsvikSclJcR/Zb7fYLF4LiZVK7hpyPD4ErsPv/58ZpsQaoHy434XeUylPhCj03VQHJDuiS/W5
	F36kUgxwxWlDPjXQXy0WI2EPFPDMKu0g=
X-Gm-Gg: AZFdTZfzx/ksxW1Uu7x67sIeiEpi7JtiX1PP2R33aduGp/inK9L2NLBhuWCVAjy2LSd
	JO/lI683lAuiOdcyi+ecpsbj7yDz2R22gl9b3/KHlyeWeKiJleXTfyywHS5UCjDLuP0ISaVb8il
	nK+hCgyLgLTcgjl6DW5TPv5JBxMExadsnPedGJhk92ahhlDeYRSrg76WiqxVMbFGnPNdc4YGdti
	vwcEfvugpjAwJOm340B1Nb06XvzUfOkGhJkYF/s2i2XWC8ekDWYTh8GfXnkYKRzbu6Jc8SloJw4
	bCvXanggMzl7MZp0XRDa+2+jyiPc7ks+AF3GI9q/i7ItBk8WGqiGLCLZkw1uLmb7eNpns0nKLmf
	Hsgvg9HR57fAd72fA6hiAhrVWDBL8SzcnnilfGImR7ducv3S3FCTWWUpxEomLmaWWeEsTqSBd/A
	a6RvjwEDrPHTVu3ib95cAskWYVxD/cBr36l5/AJffvzV5HxZkz+BgPeUVLt0hzkLjwSvpMKIjUB
	7mgOjtf
X-Received: by 2002:a05:690c:2613:b0:8b4:e36f:4d55 with SMTP id
 00721157ae682-8b7d86a7fb7mr14352487b3.4.1797537876196; Thu, 17 Dec 2026
 12:04:36 -0800 (PST)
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
Date: Thu, 17 Dec 2026 15:04:25 -0500
X-Gm-Features: Aa3M54qeIluqF8cGF8c7SvXPgCPJGNlh078yEtYOuhcYJuiML1R9eIBMxR46JA8
Message-ID: <CAEjxPJ4oPqADQxjga+Oq_AunxDVCL__WbVQR3Tu8cA5RQy_yww@mail.gmail.com>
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

With respect to the code itself (sashko had a couple of nits about the
From vs Signed-off-by and maybe another Fixes trailer):
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
