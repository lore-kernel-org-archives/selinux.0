Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409871;
	b=Bss1+ZT1rjFuT7QpXXwzqSUUgkfVYROcKxUNofm2goa0APLRN//O7CZjpXF4MFgqYl33
	 wPOweSkMNnLdPlA8IvdME0tfluEKCGoYtQgc0EkPt4RrsZqn3a/nU50VU++GT3W/vL6pR
	 lEUSd+6AAmqdE6RZLNeBgn3M9oN/0VGvF+p3tQdQ7MMKDSGJeZ3gUI91VD7XFV68zGDoB
	 5vbxXwI8ML7HOTUT5XMGPn5vOnVJXVSc2AFVdux6sZ7QbUsl4LWTGpfW05rqKVtSuzOU5
	 g8WAg02wdu5hYeYoPy87cOw/52EICXGfok/u/cGhWNV+NuFPsg2AAhqlk6s1cxXJhIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2ZQuB+zLK6IXR9T7+t0yDG4ggdvOxdgvRHUD26IC1x4=;
	b=IwnJmgjJfuh0yfPcFCsqHFLtIEAFmQ6xlmE7nUwHj9y0loyt2CF8ED/0Rss/KF//X3ok
	 UXrutk0K/tpDuc9DVuLoTzRmdR8LHEobQ47a3FXrUAzj7ioC4yCGKpyZCBLWadYin+m+Y
	 XD5Hm3Q6cKirTRdHhV9Fd4soAejc0bJ/BErreSx11M7fkaqCMBF/dz2t/nW8QODx6nvJR
	 c+tXJe/+2X4jjKQUjFTu/eK5N7dr7rE4NX+HqpHe8wqiQTM7H9mWBpniH8QmAZKP/7NhQ
	 1FrcDBtriaqpSHyXS51rb4QrKkq1IJ/PkuIKchSTE4qVrZrKeRzyl3OE7Gbg7294dpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqwEQPzf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F1E606A33A
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 18:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F1E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqwEQPzf
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b5c0d8a835so14842937b3.2
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 10:44:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796409869; cv=none;
        d=google.com; s=arc-20260327;
        b=o3XoqOydliKdir5exTqxkwWLWM6pUZsGoYLunekTwZ3mZr6QgYLqjYJk4oBDh9SX7c
         IpiRn+nvfAOqnsTpmqQbrMY7p513xcZQUZKMSvA1RDeLpz9T1e4XF5L60lupYaWYKd3K
         yVjRU8m8h/Fyt7MzoShiALnD6CZ4Yj476OEOSX7A/QwK+7viQEzsoVNanZVnPnDD+sgb
         W69I5uBe5xu4u5/r790qDSY6Ec5CkVpyHkhf7kx7WWh4PrMQhi1hns1d5VTVvtixNeiA
         FgcQ3tzoZ9tzHXF/g864XNTZqUPIyhngOaQMbX+iNHXhX4J2AslrhKzhYnhxM3ORGprk
         V1Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2ZQuB+zLK6IXR9T7+t0yDG4ggdvOxdgvRHUD26IC1x4=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=SgfyCL9i7ptucHtaQzxlmYqmM05E2n0t2+5CAq9WwobKj5nWEAWLQ5qiB+c6te7fpR
         nNztD71HSNF3BVtUowRuTN/6VDLeV8qVam0ZMgP8bht7kkrzS5/289pF1kQtceQhO5C8
         TPzWfJFwoq3DrcDWZ2KnNZlJ2UmxdtOhpNb+xN8J3itDhbkOXD+HbH/hDBRDTjUamxyl
         bo2DtJuc4bh8pjX5GO+J6uN8qmEg7YSl5INEjMMvhcJVtM98cun9cskPyDYAaXly/eiv
         ECb0ISMaWskI70w7SKpmvOz2omwIsS3O87fgLFTnC3idpWBY0XNJv8jUKd+g8iLlbYk9
         QP5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409869; x=1797014669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ZQuB+zLK6IXR9T7+t0yDG4ggdvOxdgvRHUD26IC1x4=;
        b=UqwEQPzfWxhFo4GapjvqizhZkYNEv+FitBd8ViztuIlVHrbqYd/9m6DDh+rHM5aSwO
         fwyjRPIpHdsYqFzHpzfYQWPPDsxq5iEc3ubHgy0lvAAbOMQDL1FW+1K+57rfyTxG9MDi
         08Kzpnxylllvn4aCijzUst2D7Jv0nWVKR8Ek6juD6CxEng/a1+r5vG3sCmMtCgm0kLvA
         L6+mtlFKKg/vnPe0J5itu3Vzdc5LblhG2JLHgMZw0Jme6FxYHq0yeiaZWaZL2H38wRAP
         A6NuV097LQ5GQRKUDwcpWucKnAoJW4MK1+2HTVg0WL8E97b4f3rP5dIDa3qBJYqVbvzy
         ASzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409869; x=1797014669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ZQuB+zLK6IXR9T7+t0yDG4ggdvOxdgvRHUD26IC1x4=;
        b=WrnhO098XSVmRos87sjqsdRdtUAuO2ATl6Emw1LhvJnmtca5OoMOgKvrsyPNzTqCIg
         zXlAxOpEOai1ljLQmKUwaP+abxrb46dc3nIuPUHtfCW31UcfNIBYB5CiV9szipgo26ba
         OGapTNZmkzlUm+ygdY5r2/rALneJ/lCu3nzODndHviM+fMHlNvFk6zh0ZwZ9WxgwGL1w
         TSwg7ZVBW8eMssYp+qW7G9Jd6nkJzpGZr8SHzkj+firvBGjtJXPoiRfl0IxYFa8PzesQ
         I9hMjMRI5rQbx4tH8xJM6GTg/KLiD3K6/yzjDA1PcyjPaDsy+pDYMj4PVtZLiVMKxwLF
         jC/w==
X-Gm-Message-State: AB4q+uGLptMnQ5eAUg+De49Eq+sM8Ly0DKVhoKNLrj1uSlCXBjkzdpo8
	7GeIRv/2F08C/i0ZGXAuLCZpaZZw5cweXIokS8fPFkBGOEt6A9+nUBSyZBzsNowO7+k5a6s433S
	ql/u7+CnQEW2l0j9bXoEwr9UKyXsUnlk=
X-Gm-Gg: AZFdTZfgkL+Ua/Y4PnrMnJ5KXtBeK6mwAZ0egTkq0GfcsRUCVSPLESeo4r1zhlrSk0U
	OY7s4rB4Ify4XtZGGGtxKtTzklkarWoCwTy6LEldvKglhU1Q3atosDDTaDGMRAradFo50ag0tsy
	ewPX1trU1mkr9v/vMGqpjQaVivdbcEVdERuvw2jR+uDQeJsJJ4EEdFmacpMZoJidPuysVb9BYOS
	zsMTHgNPf6POc5vHwwFCr532OXuQs1WGsGZAV7BFQ/969jKQ5GnMl4i5D5AmdcVfX+B45ZpQ3qR
	E0fA7fId4kJcjBEZljOqGMvVcIzg5KZ/UqVY0B8pF4HzXXXoUs6x0/0uWIkF6V/e4LMtz6zwo6l
	LvZoo7FN/nZh+4wYb8tfOnqWU6gSl9+s5io5NKfHFiQQVF7IgkTcSTbDBdcIWS2Oc5ki3B0GpzF
	AD3lFrwP+d7r/++jcAD5VyzY6FPxIOvU5tg3LEJrvSqklKGH9izJ4/ffCcCA==
X-Received: by 2002:a05:690e:140b:b0:67d:f50b:d848 with SMTP id
 956f58d0204a3-67f6ec95f83mr1957487d50.38.1796409869534; Fri, 04 Dec 2026
 10:44:29 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133043.1270852-1-vmojzis@redhat.com> <CAEjxPJ5Ss0zJXjXmCSgNXAs7dnOq+REuhqJxvbpbaBzN7JmexQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ5Ss0zJXjXmCSgNXAs7dnOq+REuhqJxvbpbaBzN7JmexQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 13:44:18 -0500
X-Gm-Features: Aa3M54pRTDZE0CvLD8XfEB2TlHLATyCMPKzQds-HgK9ghSQpd_fW6demc69F3Ds
Message-ID: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
Subject: Re: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 12:52=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 8:30=E2=80=AFAM Vit Mojzis <vmojzis@redhat.com> wr=
ote:
> >
> > is_id_enabled() checks the enabled block's declared bitmap to decide
> > whether a type is available.  A TYPE_ALIAS datum has its own s.value, b=
ut
> > its declaration is recorded in the bitmap under the primary type's valu=
e,
> > so looking the alias up by its own value always misses and a required
> > alias is reported as missing at link time.
> >
> > Use type->primary when the symbol is an alias and keep type->s.value
> > otherwise.  The all-scope declared bitmap check stays unchanged, so
> > declarations in disabled optional blocks still do not enable a type.
> >
> > Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enablin=
g types")
> > Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> > Co-authored-by: DeepSeek V4.1 Flash
> > ---
> >  libsepol/src/avrule_block.c | 8 ++++++--
> >  1 file changed, 6 insertions(+), 2 deletions(-)
> >
> > diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
> > index 7293b6fc..8282a667 100644
> > --- a/libsepol/src/avrule_block.c
> > +++ b/libsepol/src/avrule_block.c
> > @@ -166,17 +166,21 @@ int is_id_enabled(const char *id, const policydb_=
t *p, int symbol_table)
> >
> >         if (symbol_table =3D=3D SYM_TYPES) {
> >                 const type_datum_t *type =3D hashtab_search(p->p_types.=
table, id);
> > -               uint32_t i;
> > +               uint32_t i, value;
> >
> >                 if (!type)
> >                         return 0;
> > +               /* An alias has its own s.value, but its declaration is=
 recorded
> > +                * in the declared bitmap under the primary type's valu=
e. */
> > +               value =3D (type->flavor =3D=3D TYPE_ALIAS) ? type->prim=
ary :
> > +                                                      type->s.value;
>
> The declared bitmap never contains an entry for the alias itself; what
> this looks up is the bit that declare_symbol() sets for the primary in
> the block containing the typealias statement (add_aliases_to_type()
> passes the primary's value down). That accounting is itself a bug, not
> a design to build on: a block containing "typealias foo_t alias
> bar_t;" is thereby marked as declaring foo_t, so
>
>     optional { require { type missing_t; } type foo_t; }
>     optional { require { type foo_t; } typealias foo_t alias bar_t; }
>     optional { require { type foo_t; } allow a_t b_t:file read; }
>
> lets the second block satisfy its own foo_t requirement: the first
> block is disabled and foo_t is never actually declared, yet foo_t, the
> alias block and the third block all survive into the kernel policy,
> and an else branch of the second block is dropped. Mapping the alias
> lookup onto that bit hard-wires is_id_enabled() to the mis-accounting:
> once declare_symbol() is fixed to not record a typealias as a
> declaration of its type, no block on the alias's scope list carries
> the primary's bit any more and this lookup goes back to failing.
>
> Since an alias cannot be declared more than once (not even with
> --multiple-decls), it does not need the declared-bitmap treatment at
> all: resolving the alias by the last block in its scope list - the
> pre-5bd3451844f4 behavior, still used for classes, bools, sens, and
> cats - is sufficient, and stays correct when the declaration
> accounting is fixed. symtab_insert() places the declaring block behind
> the blocks that require it, so that last-block rule holds for the
> required-before-declared case your series targets. I'd suggest fixing
> it this way: skip the declared bitmap for TYPE_ALIAS datums and check
> the last scope entry, and stop setting the declared bit for aliases in
> declare_symbol().

Addendum: your patch also breaks this example:

    class file
    sid kernel
    class file { read write }
    type anchor_t;
    allow anchor_t self:file read;

    optional {
          require { type name_t; }
          type prime_t;
          allow anchor_t self:file write;
     }

    optional {
        require { type prime_t; type missing_t; }
        typealias prime_t alias name_t;
     }

     role role_r;
     role role_r types anchor_t;
     user user_u roles role_r;
     sid kernel user_u:role_r:anchor_t

The second block is the only declaration of name_t. Since it requires
the missing missing_t, it cannot supply the alias. The first block
therefore cannot satisfy require { type name_t; }, and its write rule
should not appear in the final policy. Because your patch looks up the
declaration bit for prime_t when checking name_t and the first block
declares prime_t, its own bit is mistaken for evidence that the alias
is available. Both compilers succeed but emit different policies.
