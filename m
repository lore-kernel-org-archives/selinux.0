Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361220;
	b=ZYEsEqWlnRsrQdw2DCOMz8OEPY47MttNKzYrquL/A21Obh/w9dDgQQLrbsJcnTtEB/hC
	 QXmIZlyexi+Ybtw2M60awAK95Y5Eu3h+dvNeoL+vIEO594BfU5VnEow7Iz/6tLuQY8qVY
	 lDPsklsCLqFKHHho4pE7LgFeWrRzPtmSdRzoTR7R97CZ6rjGA91cE0g1AFmGzj5IZEA26
	 4FUt/hXaXvJAg+c3vhjJ6GWuP3IRXm4P9oCol/GxJd9Sdz2Vwy/6+dFVA6shidgluWuLV
	 4zCfu+gMNZMdPp9nIhL1LDHqOtGbILAn32IvIszTV1p/VktwuNrk7HO0KssZe1voUxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MyxJab7JtFOeYoRJMFBS9T6BTjq2U2oPY/rTUKCVkL0=;
	b=bIpryi+mW6WmplAYoLhBsAL67zpvVnJ3jNg9idJNNRi1N2L1j3ihyC0/T0MKE4EDxQzl
	 XsS+3eSsdUIPnAQ3nvZZy+s8MVwaXApguc3EEJUwAby2/7h24FqaSpLMeXt4tE5aH0iyS
	 9BHqu8RB5DpcTJv645SXWc8+WGB2ryubQ3wEgwDFxaQIhnoayqozfa68+UHjT7v8gKLFU
	 PYaduhAB0SCS67NSY7SGulVE9EZsGGIZ3lQXlVk7fNozTZs9xM2Dz/qhkGTpkZQWAyvmc
	 aI2s8oWUtPAOSC6p2trc+ON7LLv5VtpPOkdgJofkFBod2aI/sSZYvV9WMZnv87gdWKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsKYh2Ch;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BFB2606A327
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 19:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BFB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsKYh2Ch
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b6fc6923f7so11267367b3.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 11:00:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361219; cv=none;
        d=google.com; s=arc-20260327;
        b=NoHQUp0/QRTPatd+LapCWLaemkIwdIPMHbtQE62/QzZsOFLF6xnc1aBNUxmQzjMVUU
         3FeJVuUFpL0xTUwXoSxpsmQMTYnfn3/eWA9s53NpA6vzZ3HPHjU+1d2BNYE/e8v3IZmD
         Y1nwC6ah5H0nrtnhyTYgmJvvHIdp+qoiYkOv+ftCopJpEvL3Fns0CYbOZBsIbnWF4Qrb
         r8l+qO7v2VGlii6xZ8SHqTirOOppuvx5u70+KI7dSVmMJBhwqxMCdU+7Jb0ZBkiPADtD
         p37GaGqCZC9r2AiVFJjCBd3k6qrZCLizNANh4d0UA7g43WVDrTNTYvY+8Ev28kuL0Rca
         MT6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MyxJab7JtFOeYoRJMFBS9T6BTjq2U2oPY/rTUKCVkL0=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=LfLAI5qmt0VOm4pfvknH1HjlZkdPxQXoplYm6nxAWCGZamcAzci0pMuNAc3aMBkJUT
         /M+sX6nZqo7XXpY06OnOwTnxwABZTU5I22ag7vUra+fu4um/Kp/OsKPgvjZTCK9mtSlP
         WKPezQALJ5DpA/wZiIzf1/WdRzTtpyi3ZDj1HR0Gz6rR8iJzyJd+cVjQFh0JA/FKM784
         wBJMmWVwe82hTmxUVu9iOiSEXsPhAdweXHX5nTrBf92Xw6Q9Zpyavxur0LMiSqKzVZdo
         dZs+TF7q7sCu0BA5arOserIXYVx7BixGBuEboITjOmeiNUlROEPpuqQFpS0cEAq56vIb
         AU3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361219; x=1797966019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MyxJab7JtFOeYoRJMFBS9T6BTjq2U2oPY/rTUKCVkL0=;
        b=fsKYh2ChAsELyKC+cps9lFYzJjU8sEosg0Cd43CpLj5ej6tIHhAu6Hrk0+dKQ7kTq2
         +u6ckKjfJGcGU8WeSB82xsWsuE3EyC+pUT/FzDcT1hNI/G/1kYfqiJ/81hAcxo81v0TF
         /G8zBXj04e/sSNOeDHhx+1s0+05NDNlAZWNoSH/QmjaQr2L7q6YNrP9O0bFU9ytvf9yC
         ldRhK55ZjdPWGKUnYp6pK/nxLxLdAvjiB2OYTAZpDY7smM1d8+i6gopdr/JnTq9X8cyy
         kjiIHQZVpX3XUcEoowXYfFaF+aaylnR6Dj3Rd6z3rUjLjCE8dLfpEWdnZKgN14fDBbSz
         jRiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361219; x=1797966019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyxJab7JtFOeYoRJMFBS9T6BTjq2U2oPY/rTUKCVkL0=;
        b=LRc5RjzKvWX5nrEi0S5/tOc6Uv99HmqxqMcpjVkTCZeQVSyeZsY8KkuuqbTG5Pl5jl
         D2WvfUlC7CZs3sdThSGdlamFoXtG9/9ZpbqGKylIVQmG6xNUZy+Y4YKu8Ji9UZMw44hV
         rPYbBfsJ+27FE4momvc6MvGaN89VjATdkzBIP0TiHC9vSfMFzWZZ6HklO/O70OW5UK3i
         eNXbObOPq77ZXERqCcVdGyABP0OSSGoxL5L8Si9ErUgUAdBdhvh4+z7tblsGruAxbGKn
         Sace1wNxxRBPYjgjgalcU6iRvWt4XRX8rC4qEaZbBTZPIF1H0ANRffV5G3HfaYDvw4f3
         3NZA==
X-Gm-Message-State: AB4q+uE8r+avUsgO5YGnILUeRofd0lmWmtIKfIqW1NA23/b5wXuRYzbM
	UGgLj4GLeayflBaGEQ1nznsr5w5tAAh5/PcbRrFjaiFAyt9jU5cFTfLu+O+gG+ddBfmQmFv02hS
	scfpTJoRBYcowKrIadF7aoVSzn3cy49wS9QO+DVk=
X-Gm-Gg: AZFdTZci06Dd/FCfnv/nc2RrOEE9ejHcQfkDTB87W6Ti9h4+ADZT9dmMGzaM1s1efZZ
	pUaXBBx24tjwbk4w4xUdZawZletHUQnJPRMGBlNVFgWF0CH8eRdCeBFohML2mDP7y9hAYfX6hSJ
	hKTW0NwiEALeMZnMDPRwMcL4bo5CQljnzY+Vq9llgivVwEoIFiZ7AyX7O8TVHoSZaOR4BVAajuW
	JnGa4Sc/AaevH7rNJkRfW6ihqPFgXk0dTuQyuOhSHeg2ogJsURYk0RT+WUFza5A2LuVbVLUgHvs
	w6vFTTKMcSWWe80YiuWZGC05e3Y9c/EXwVHUJ27xs9YXKc58Qq1CowtuAQjL7B82xiQnkjztvLE
	Kitu2sde/jpzERDyWGYkFV5cTTvEbooCx10IUgEYiNxd+QqIudrO1XoJGe6LHEY5k6M5h4LnJAA
	IUqEb+LDM3qj5R6ipb8Vk1+Grj3weov2+f5uHX2+phHB/kazGb60cNTOevd86gPpytFvA8TgbkJ
	J8Hr64E
X-Received: by 2002:a05:690c:e146:b0:8b5:633c:8aba with SMTP id
 00721157ae682-8b7baf5296dmr249977b3.7.1797361218785; Tue, 15 Dec 2026
 11:00:18 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090541.173854-1-jjanasek@redhat.com> <CAEjxPJ69=Np+fM4y9pih+xPfmFKZS1K1S6kRe-8Dq6wL0ox05w@mail.gmail.com>
In-Reply-To: <CAEjxPJ69=Np+fM4y9pih+xPfmFKZS1K1S6kRe-8Dq6wL0ox05w@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 14:00:08 -0500
X-Gm-Features: Aa3M54ozZN4Y7ld0XTO26O-aOt_bJOkeyUzIwiO6MoAORsNRacGnfiZ92lXqV-M
Message-ID: <CAEjxPJ4MSAzbCKn_j+=HC+YSfak3vPoUeAPbAokHo06xg2_yXA@mail.gmail.com>
Subject: Re: [PATCH userspace v2] libsepol: declare users added by
 sepol_user_modify() in module scope
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org, "Christopher J . PeBenito" <pebenito@ieee.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:17=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Dec 15, 2026 at 4:05=E2=80=AFAM Jan Janasek <jjanasek@redhat.com>=
 wrote:
> >
> > On a base or module policydb, sepol_user_modify() inserted a new user
> > into p_users but did not declare it. A user from a user statement has
> > a SCOPE_DECL entry in scope[SYM_USERS] for its declaring block, and its
> > bit set in that block's declared.scope[SYM_USERS]. Without the scope
> > entry, is_id_enabled() treats the user as undeclared, so
> > link_modules()/expand_module() silently drop it. Without the declared
> > bit, sepol_module_policydb_to_cil() leaves it out of the module's CIL.
> >
> > Declare a new user in the global block, which policydb_init() creates
> > as global->branch_list: prepare the scope entry before committing the
> > user, insert it and set the declared bit right after. An existing user
> > is not touched, so updating a user never changes where it is declared.
> >
> > On an MLS policy, a declared user also needs its level and range in
> > semantic form, which is what a base or module policy stores and what
> > validation, expand and the CIL writer read. sepol_user_modify() only
> > filled the expanded form, so for a base or module policy it now also
> > fills the semantic form, for new and updated users alike. Without
> > that, a written MLS module with the user failed validation, and expand
> > and the CIL output lost its level and range. mls_level_to_semantic()
> > and mls_range_to_semantic() in policydb.c, which do the same conversion
> > when reading a kernel-format user, are made internal non-static
> > functions for this.
> >
> > Also free a new user with user_datum_destroy() on the error path, so
> > its MLS data is not leaked; log cname rather than the already-consumed
> > name pointer; and document on sepol_user_modify() that a failure while
> > adding a user can leave it partly added.
> >
> > Add a regression test that adds a user to a base policy, updates it,
> > checks the scope entry and declared bit, writes and re-reads the
> > policy, converts it to CIL, links and expands it, and checks that the
> > user and, on MLS, its level and range are present each time.
> >
> > Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> > ---
>
> > diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> > index bd257dcd..e4d646be 100644
> > --- a/libsepol/src/users.c
> > +++ b/libsepol/src/users.c
> > @@ -215,6 +220,18 @@ int sepol_user_modify(sepol_handle_t *handle, sepo=
l_policydb_t *p,
> >                         goto err;
> >                 }
> >                 context_destroy(&context);
> > +
> > +               /*
> > +                * A base or module policy keeps the user's level and r=
ange in
> > +                * semantic form; expand, the CIL writer and validation=
 of a
> > +                * declared user read that, not the expanded form.
> > +                */
> > +               if (policydb->policy_type !=3D POLICY_KERN &&
> > +                   (mls_level_to_semantic(&usrdatum->exp_dfltlevel,
> > +                                          &usrdatum->dfltlevel) ||
> > +                    mls_range_to_semantic(&usrdatum->exp_range,
> > +                                          &usrdatum->range)))
> > +                       goto omem;
>
> I found a case where the new conversion grants the user categories
> that were not in the supplied record. I extended the user-base MLS
> fixture through c130, added a user with default s0 and range
> s0-s0:c63,c128, then wrote and reread the base. The upper bitmap had
> exactly the requested bits before conversion. The reread base emitted
> (range c63 c128) in CIL, and link/expand gave the user 66 categories,
> including c64. With c62,c128 the same sequence gave exactly two
> categories.
>
> mls_level_to_semantic() closes a run when it visits a zero bit.
> ebitmap_next() jumps directly from bit 63 to the next allocated node
> at 128, so the converter never visits any zero between the two. Please
> close a run on a non-consecutive index as well, using the last set
> index as its end. A round-trip test should assert the absence of the
> intervening categories as well as the presence of the endpoints.

This seems to be a pre-existing bug exposed by this patch, so let's
fix it first. Replacing the existing loop and the following if
(open_cat) after it  in mls_level_to_semantic() with:
        ebitmap_for_each_positive_bit(&l->cat, cnode, i) {
                /* Extend the open range only if this category is adjacent.=
 */
                if (open_cat && open_cat->high =3D=3D i) {
                        open_cat->high =3D i + 1;
                        continue;
                }
                open_cat =3D (mls_semantic_cat_t *)malloc(
                        sizeof(mls_semantic_cat_t));
                if (!open_cat)
                        return -1;

                mls_semantic_cat_init(open_cat);
                open_cat->low =3D i + 1;
                open_cat->high =3D i + 1;
                open_cat->next =3D sl->cat;
                sl->cat =3D open_cat;
        }
should fix it.

Please check the expanded category bitmap in the test rather than the
string from sepol_user_query; mls_sid_to_context() has the same
problem with gaps when printing. That is a separate existing bug.
