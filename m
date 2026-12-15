Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797358671;
	b=p/1A+0n65LZQIhDm3Z2IXZD4S8Ig6jPO/xDAloL2wkhSOlIFO0eKN53k1o35eDi/THEN
	 hYLNUEHjdX2L9B5Y/W0oBhjguFhTOWpTGiuuAsLyUmmwC3iVElvqNc7cWQI92jiMPDfAj
	 u5lBgUKJtS9BE5/qbK0jvsEcJ279NPMUi4QIg2X/g6QBu502FNT1TSvfAzgnWhJialFaJ
	 qV/s6+c3Qrd6W0Va+zGCCTiykZea8x/VsouQN57qG6sGkxNjEUI5tDtsSJgjdA5aM4znH
	 T8Q8uf9h5BXL153bhEIz1onh2syZ+ddIEcXCYwUisHcW4tdGmxq6YPyiOsTR4OEYJQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dF6wohfNktJIsP5bO8WM3a6SiNSQmgpI4Bbh2pZwRgU=;
	b=apK1YHr8X0JktvhV+wUdyccJNK3tOpyh+3At5X9bBXU6sNupUoFnrILYYPALW28UwVbv
	 DEgkNTUAJEE2PfrEsnMtTCnYggob4EoQwfm1t7IPewuoTc4lMuul7mUd6tJmhZ5uOaaVB
	 9tSAd9SHsAaU85uxOhI228vF8d0zbpTu94xv+q+nr/IR06gNQFXh3TYyMZJLPa7TmTfza
	 Dyo9gCo/hcRiCQhUJBrjceuB654SLwk0I0S6JYHVsUsaEnotU4HtWHhcO3BOtPYIEoT5s
	 lCZuiYupiGtkGwNV8jaEkzoQW71+a4G5faNVckfQ3s869h9521sQ1RfvkTGAlSAkGag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d34k3NEt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791FB606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 18:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d34k3NEt
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b503e2a87bso13381737b3.3
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 10:17:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358670; cv=none;
        d=google.com; s=arc-20260327;
        b=nCw0k3/82rMRN7Mw1wbHwtTBe9JmD6CyY80rgzSc1bJkhsGMMFdQ8gcgextX5+KHJ2
         l8s+61O87VMK7uVfYevwFTdYgrvAgrjxCMDt7jpWEjZ/L/BiJq5madtPhKNvKMYcDjzz
         ArNgUWx4hEv9z3EEn6s4mUOX56YLT+f7rSJXZ+p7bC4+E3N1RL4RU0O8syhGGZuoZI4n
         Wp/kI21FWO7kRi81fUpTeG4kX/PGm5WUufyqXkzO4Drv6n3a+4dbChUksUfMQW5SltmU
         RLdzDd10glbyTA7Tlq4Ck6lwLvV/OaIFOE6gLwTQA8SdA7VZ9MzLwOl06P8y2Prx7g8P
         ZEPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dF6wohfNktJIsP5bO8WM3a6SiNSQmgpI4Bbh2pZwRgU=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=K9uJQ7n5Z0Bzes6eISqjaSA/gnX21rp0c+Fm1pI5eBlDhpwNxXoVNe/X5bet6FKQqK
         at2As/FCkeNfviLc/EUoFZHd1aYcN77lmR/dwm6TWl1BJUUNcdF1Z80wXVAS6alzeV1t
         M+4TpxCyG1ZU1X/Z+DlK2Voe4QELqMuX49eVHK6+nTiXYwbAaXEFTvINVytq1+T930lp
         zmTGe7V42RgMlGTHnZu+5d/LzFQm22D/s9hf85UJBbRZND38BsbbcDYejc24/B3qpjlG
         Uss7DO3fkNvUZtNPK7gBauiy/OgjtiRUvNm/9ZQDU5UXVJXqrFNFsSY5lBRzxCNqUH6f
         K8fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358670; x=1797963470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dF6wohfNktJIsP5bO8WM3a6SiNSQmgpI4Bbh2pZwRgU=;
        b=d34k3NEtNbHnjBZVppmCiAwn+iEH68RSVVgtnpFh+glLdCGYwDqWwgwOypUGE/smCr
         njam/WbTp+KHgpjsNquBuZXK+/BHoLCth1LdaMYhyBVUe26aLeluPp/jNFNykEM7+pT3
         EMEQ/BHeoSLOAt1KPl2NMH+WjKzDgV3NXskeaIg3035Npxof2CB1DfjAx3hRYNq7oVYY
         +cqnMs3T+GQFCFWQH34GhmKN0P0Ft4Wt4SLyA+pEpi4ZxkYvXqq4/8jFxhfrHiSqW+x1
         TStfDBn0UzAeXi4Sv0njQj4ODAHedCOUjqMVw/qkqFj6iif/+Mad3xLSGmUJswyZim+g
         FvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358670; x=1797963470;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dF6wohfNktJIsP5bO8WM3a6SiNSQmgpI4Bbh2pZwRgU=;
        b=eFArVNd+zKjqef9dT5WDc0PndlBeAhndRydwe/E4N7MhkiMpyP7xjFe+Tb5izL36vO
         DHhfNFQngEz3gGbVDubG4BIxQASA326D+4iqp5S/enSFi1PJa3nSmatCFMzwppuCnGIi
         YnTWcuY57eYKgZOnCAQQRUdAM9JOi3LNQUMni0mwBXKnA++E10pOHYT7RGcO3GiIupFn
         ixlJvCLJlhWUwpvawD9V5RMOYr6BQxyr5U5drNCJdv+bE1OY2Jd17dDQ1UQbLko8+wSp
         SpOUvCvP7jWf3k9vDFOrRnfQixnrnZdvUW/KtdteX8692JMQKEuudS/VTuQdYuPbUNsy
         UhVQ==
X-Gm-Message-State: AB4q+uH9P1QGrMqJU6KJTy8xWyp4i2GpjsyD97maeY2zgtjXQKtK/D9e
	FkLgbsfukMtBZapanYLJvdI7tDQa1ygntpeKAFFK/xcox7zwzqWv23fTqZ7Pah+F73hYb4qwwb9
	4IiyD/CvSSbQ4dU6LoLX5KBnSlBQnsqY=
X-Gm-Gg: AZFdTZfSkM/7CBAFM07V49eeRwEnv3cCvvHCluxObveklvK+/nLSjspfm3nP/sG483a
	+E3no2hN7OYElx47zUZ3+lAw4HsAeGCbOXn9KmLruiK53pnX9ebkPNSCqakRfjNQyp5XJDpMPs/
	OqVp1hyq5jv7oXOmBArpNLdwZ12GvmG3UzvA0ZXmJjRbPZYk5GMPkxCgC+LxwHDxSnJmngPeaEV
	mljLZvq5KZYem1qIZUZh+YS3Ni8lUlgY1Tf1Apyn9d3ZXoGabjuQuXuX5BPQwsXvdC65ktI8UIr
	eRviTFtx2OfrdmgiK/7JCuEjKX39ATUeDqGSg1mE1FXJIOEaH8pWAUiY0CteJbScb+xHAA2FCeu
	vRI48TJVBwK+HgEQtc2DAniGjUALzSvGnzGz8H7/04LCeRj+OH4T+mFB0u4SSzzrsIh9GZlVoDx
	Ym5c+iIMxrZcttAQrZ3Vy3PNyCL3DEjy+GKpZ3rmlXj8/CP6IzBOy+Fx7kE7f1fX0/5GPJcG3Dh
	x099GN0
X-Received: by 2002:a05:690c:a4c2:b0:8b0:9f2c:cfa0 with SMTP id
 00721157ae682-8b7a5a54cd4mr12819727b3.44.1797358670505; Tue, 15 Dec 2026
 10:17:50 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090541.173854-1-jjanasek@redhat.com>
In-Reply-To: <20261215090541.173854-1-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Tue, 15 Dec 2026 13:17:39 -0500
X-Gm-Features: Aa3M54rWTOvAUak_tNH0npDyTDKz2vPCecamv7BTgnPxZmxOYDL0hG8AuNGTW7I
Message-ID: <CAEjxPJ69=Np+fM4y9pih+xPfmFKZS1K1S6kRe-8Dq6wL0ox05w@mail.gmail.com>
Subject: Re: [PATCH userspace v2] libsepol: declare users added by
 sepol_user_modify() in module scope
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org, "Christopher J . PeBenito" <pebenito@ieee.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:05=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> On a base or module policydb, sepol_user_modify() inserted a new user
> into p_users but did not declare it. A user from a user statement has
> a SCOPE_DECL entry in scope[SYM_USERS] for its declaring block, and its
> bit set in that block's declared.scope[SYM_USERS]. Without the scope
> entry, is_id_enabled() treats the user as undeclared, so
> link_modules()/expand_module() silently drop it. Without the declared
> bit, sepol_module_policydb_to_cil() leaves it out of the module's CIL.
>
> Declare a new user in the global block, which policydb_init() creates
> as global->branch_list: prepare the scope entry before committing the
> user, insert it and set the declared bit right after. An existing user
> is not touched, so updating a user never changes where it is declared.
>
> On an MLS policy, a declared user also needs its level and range in
> semantic form, which is what a base or module policy stores and what
> validation, expand and the CIL writer read. sepol_user_modify() only
> filled the expanded form, so for a base or module policy it now also
> fills the semantic form, for new and updated users alike. Without
> that, a written MLS module with the user failed validation, and expand
> and the CIL output lost its level and range. mls_level_to_semantic()
> and mls_range_to_semantic() in policydb.c, which do the same conversion
> when reading a kernel-format user, are made internal non-static
> functions for this.
>
> Also free a new user with user_datum_destroy() on the error path, so
> its MLS data is not leaked; log cname rather than the already-consumed
> name pointer; and document on sepol_user_modify() that a failure while
> adding a user can leave it partly added.
>
> Add a regression test that adds a user to a base policy, updates it,
> checks the scope entry and declared bit, writes and re-reads the
> policy, converts it to CIL, links and expands it, and checks that the
> user and, on MLS, its level and range are present each time.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..e4d646be 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -215,6 +220,18 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
policydb_t *p,
>                         goto err;
>                 }
>                 context_destroy(&context);
> +
> +               /*
> +                * A base or module policy keeps the user's level and ran=
ge in
> +                * semantic form; expand, the CIL writer and validation o=
f a
> +                * declared user read that, not the expanded form.
> +                */
> +               if (policydb->policy_type !=3D POLICY_KERN &&
> +                   (mls_level_to_semantic(&usrdatum->exp_dfltlevel,
> +                                          &usrdatum->dfltlevel) ||
> +                    mls_range_to_semantic(&usrdatum->exp_range,
> +                                          &usrdatum->range)))
> +                       goto omem;

I found a case where the new conversion grants the user categories
that were not in the supplied record. I extended the user-base MLS
fixture through c130, added a user with default s0 and range
s0-s0:c63,c128, then wrote and reread the base. The upper bitmap had
exactly the requested bits before conversion. The reread base emitted
(range c63 c128) in CIL, and link/expand gave the user 66 categories,
including c64. With c62,c128 the same sequence gave exactly two
categories.

mls_level_to_semantic() closes a run when it visits a zero bit.
ebitmap_next() jumps directly from bit 63 to the next allocated node
at 128, so the converter never visits any zero between the two. Please
close a run on a non-consecutive index as well, using the last set
index as its end. A round-trip test should assert the absence of the
intervening categories as well as the presence of the endpoints.
