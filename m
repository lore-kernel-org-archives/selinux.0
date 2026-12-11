Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797010705;
	b=UvnXNyH2EGgsQwEONSy/eA8ghzDXdF6B+bF3ELYEEm0k3f/hAOeR0deIaw9LSBeFahwJ
	 DSL9hPWgBfJonywFnSJZnaINv7IxDzvnI2WF7issgFqmj623mpB9PAlHOKgTZANMU5UoH
	 Ck6aMiJLqQ8OJqVaYaelhdEkhDN7CsEgZJ7VU4u+4qNvy6s3OMq8smoYIGZKkH8P3CAwp
	 6F/hfwT4Uelen8KQOUc3iC325heGatd7/5lSye2Cgj3+lCznKqg+hWE0PhUo3ghaFMZ6G
	 Ui2l2tfRihLUTqp4yNyWl7GsmpvD21kLvjNsTLlSBPEhX6XtncuT0zd2yzrn3IfsVWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=z3iPdWm0WCIqAuMFpbCGu8MqrjX90yMwjBPb3ghEwSc=;
	b=bT1hkLLy/RW7HYaW9F74yfMJyyXvjcVGQ/r40ubbnyerC2cjhQuB7VhMPzODiDKXEDuc
	 e0QrcZYGZf4Hv/fVZ2y7Nkt0IJuDgttR4JtnzRTa6Vra+Kn3z90HP0/IisnwnzPNdLhE6
	 TbyGHYT25UiCpYL5nXFVS8RznHrSSUqZBrWGkgYnrRCWYswdWwlmDpf35GWdKD7h2JJSA
	 I8w9aUUNhwXTRDVHD5255OZ3UNJQqhqkLHedwtSItLcUlNWWNfoFTdE2eeiMqz7VjONdZ
	 DKe83J2qEjCRJbyCUcoAo3dgsb9gK20NhUBiQj+zmbpTc4Xmr9xMltaYqCzaNNZkDUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWSxSZke;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90DE9606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 17:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90DE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oWSxSZke
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da7d18f2fso1234670d50.0
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 09:38:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797010703; cv=none;
        d=google.com; s=arc-20260327;
        b=IoaEtQYvbdmifWGHOZhSb7Zf55wA6MRze5kCdVhcZHwmT0AJeYQeZP59dF0BlmS3CY
         1M4pFRQy6SIbI2eCzjyTjtVDdsh0ii4AtoDcma0p+NFLjKGqh3ogjSS4kxcMl2OxBknp
         W5lZ5HNULPvw81pwFCi2C8mIoL/n91uCcRlADrxABMfXrAlM15vKwFjMHcaKe3kPsOdB
         BEB3LKjhNzU8q54LGvXXrdF5OD1SRjOXbceHW7j6QkikFaRBIeHQ1zxdSpRF5WzRlQcf
         1vlY+G14xXVUy1w4qTnUQI0laHY3VKnrDHEuCpQhy7vcOBb+0wEWFKZw6v6a8y6+ctkQ
         xTmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z3iPdWm0WCIqAuMFpbCGu8MqrjX90yMwjBPb3ghEwSc=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=gN6Tb4bSWSfunin8qRq8s57qP01ANP8p9K+DYgys0Phg1RAY0JvDF15h5t+z7+AOJh
         yNlIZbzMhKWbhZkHTCiDABS/0g1JaP9cHUGCFkCa2J+jm/5Ne0PclnjcvLomd5Ueahvn
         9witwCGwerckpqZYYfSynskjuZzk1PqYNRy0/aIS7KT1o8LdYcAiTZdljbLwL+gWSqaR
         rjHGQyOOvn/Job+3Te68oBMeXBiSJ78vHkkIlhmX7a5U4fCA0+v0WHWBF21t9vVmHFKw
         xh4fuoH+c/CMlhwPB0jKj7fEQXdpAZMz6I2xVpupIb2/t0qHhu5w1ZJCC8TOil06ux56
         oYLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797010703; x=1797615503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z3iPdWm0WCIqAuMFpbCGu8MqrjX90yMwjBPb3ghEwSc=;
        b=oWSxSZke4kvZoIB2F0qWv6MZDLue078U0Fri/lFJUs7gburRkug0dSk4XFitBBwkl6
         moQqUfpJkM9KMU46nMxCXqv5dg6KXb5vjGb+fdTaJGo5+JDgtxamjfJF3yyIAEoQk570
         nQIchX2tqb79ou1jZyti6hPEUubSqeSfFk5Knv02x9TTdEVV/h99c1rVF2GQD6z/95aT
         F423COrZi95yBh6aEqQPJJlw10qFeOWap1JzC1VEzx3XzUz1C8bJwQsVhwZKkrK6iMtX
         NsHsrDew41wgGsAZJFRLeImHMkoycn7cVL53wxMRReOq8sczGGbKLBVgrjkZBW/4Qj6P
         xkzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797010703; x=1797615503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z3iPdWm0WCIqAuMFpbCGu8MqrjX90yMwjBPb3ghEwSc=;
        b=tMyzoilui6+/c7T1cLx1n6hhDb68q43MYjRMNudKTLOk/i361dm3awf2qXAWfqO+2g
         i+3D2rNdYJhUPKYBBXxAWqFxXoXFz7T0imvII5p2Dpli17hEQNz0GJVFD0epKNSjJRv6
         W+HdwNHSpEYfYIN9Ll1aUV+Up8/aah/5GYbuls4X5fDXaqEnxLseLKtbo/A5qXs630H6
         YCRbPsS0rkPoGBmkvJABLlOIDgM7VDTWoQFf/118/PpYQV2JD5Q9RyQX1IDD1/FoaB4Z
         1AMUv5Zwui7svQzBeLHQqxIqjOSi/N3xwvSqNrPW253S63txVMQnmT0inK6GwvAfwJev
         93zA==
X-Gm-Message-State: AB4q+uEKl4H958o/onup5NsFnaXgy+AsJM7PzT9f3ERAVfvRcv29Mwtz
	xEgebfAk9375FDymh5C7DvasIsI7TlXMBF1QxTMaw2IRBTn13cgycRXqUG1ydEeX2HSpikxC2kx
	JbDOPiQEky50zO/i6vb6K1siEEbVWq6AEK6aSGH4=
X-Gm-Gg: AZFdTZfQNfbXjXvAYuXv697JjRneaoEtyeYZslYwYryeeP4N/Gngo8fDZE7yx9BNJDC
	Fgs9qL9CfleHQQ/qCoAVypInWoNpVWFc1rvjyUZzfYTH7/0vntnrhBhhlXqRUzWszixkMpWNv+6
	ObxOczPTluv/OuxyFWSKUg+in8D5jg7gD0ep0ZmyZy6zqVbR6T8e3DId112TTHoqaMtv5HStp+e
	Cd4Xb2TfPrtG0OZmBMowxt1e2hiZfFckC+bYrdfykV7wT1ST2QmPeEWinGI6BXfaoGFobmqk5UO
	Ty4h+2G0abLtBStOeJuZTmal/9BD/DpwI42NlXp2cr4todXyLwYK8wX6GJ3hMizvQSZiIJQW1bA
	3um+E06w3AeV1QbUhINtS56l+yjyj4nJiQLIjYQ8dZAKrywm6yKhuvi0JVtuBCnajGDrr8Pv26Q
	6SEs0ZVmtt3spAMg4mWFuEo/cfz0qmqTgVEBTFjsWiVpiMzwLNwnkQGvDNIHkmKlpRNz+bPljUp
	bxs1J/5
X-Received: by 2002:a05:690e:11ce:b0:680:175b:5f15 with SMTP id
 956f58d0204a3-6805e5ab0b1mr5713d50.4.1797010703452; Fri, 11 Dec 2026 09:38:23
 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135105.905254-1-jjanasek@redhat.com> <20261211135105.905254-4-jjanasek@redhat.com>
In-Reply-To: <20261211135105.905254-4-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 12:38:12 -0500
X-Gm-Features: Aa3M54rYVd9SbIJi2YKzKRBaMKDqacjsRnPBXIR524kxTee5kD3XnGdkAawemqM
Message-ID: <CAEjxPJ4N5=hqS-dmv3HBKzn+zapz_BtOqCiX6Q6JRdX1_cfCaw@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 03/17] libsepol: add public type record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:51=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Introduce sepol_type_t with a getter/setter API for a type's name,
> flavor (type/attribute/alias), alias target, bounds, subtype
> (attribute membership) list, and flag bits, without exposing
> type_datum_t. The flags are SEPOL_TYPE_FLAGS_PERMISSIVE,
> SEPOL_TYPE_FLAGS_NEVERAUDIT and the SEPOL_TYPE_FLAGS_EXPAND_ATTR_*
> pair.
>
> There is deliberately no accessor for a type's numeric value: callers
> are only meant to obtain a value from a value-returning API, never to
> mint one. Add sepol_type_iter for iterating all types in a policy via
> the hashtab iterator, sepol_type_count(), sepol_type_exists() and
> sepol_type_query() for the usual lookup-by-key operations, plus
> sepol_type_value_to_name() and sepol_type_query_by_value() for
> resolving a 1-based type value without touching internal symtab
> structures.
>
> sepol_type_modify() can add or update a type in a source-format
> policydb. New types are registered in scope[SYM_TYPES] and in the
> global avrule_decl's declared.scope[SYM_TYPES] bitmap so
> is_id_enabled() keeps them through a later link_modules()/
> expand_module() pass. It rejects up front anything a later
> policydb_read() would reject in validate_type_datum(): an attribute
> with a bounds, an attribute used as a bounds target, any flag
> combination outside the set the validator accepts, and - for a
> source-format policydb below MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS,
> where validate_types_in_attribute() runs validate_simpletype() over
> every member - an attribute given another attribute as a member. That
> last check tests the member's flavor after this call rather than
> before it, so that a type being converted to an attribute by the same
> call cannot slip through by naming itself as a member.
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/types.c b/libsepol/src/types.c
> new file mode 100644
> index 00000000..d2eaf7ea
> --- /dev/null
> +++ b/libsepol/src/types.c
> @@ -0,0 +1,847 @@
<snip>
> +int sepol_type_modify(sepol_handle_t *handle, sepol_policydb_t *p,
> +                     const sepol_type_key_t *key, const sepol_type_t *da=
ta)
> +{
> +       policydb_t *policydb;
> +       const char *cname;
> +       const char *alias_of, *bounds_name;
> +       const char **subtypes =3D NULL;
> +       uint32_t num_subtypes =3D 0;
> +       uint32_t flavor;
> +       uint32_t flags =3D 0;
> +       uint32_t i;
> +       char *name =3D NULL;
> +       type_datum_t *typdatum =3D NULL;
> +       type_datum_t *bounds_datum =3D NULL;
> +       hashtab_key_t scope_key =3D NULL;
> +       scope_datum_t *scope_datum =3D NULL;
> +       uint32_t decl_id =3D 1;
> +       int new =3D 0;
> +       /*
> +        * Built up from validated subtype names before touching any
> +        * existing type_datum, so a lookup failure never leaves a
> +        * previously-valid type wiped out in the live policydb (see
> +        * below).
> +        */
> +       ebitmap_t new_types;
> +
> +       ebitmap_init(&new_types);
> +
> +       if (!p || !key || !data)
> +               return STATUS_ERR;
> +
> +       policydb =3D &p->p;
> +
> +       /*
> +        * Kernel-format policydbs represent type<->attribute membership
> +        * via the derived attr_type_map/type_attr_map cross-reference
> +        * tables rather than type_datum->types (see type_datum_to_record=
()
> +        * below). This function only updates type_datum itself, so it
> +        * cannot correctly add or modify attribute membership -- and,
> +        * more importantly, cannot safely grow those tables when adding =
a
> +        * brand new type -- on such a policydb; refuse rather than risk
> +        * an inconsistent or corrupted policydb.
> +        */
> +       if (policydb->policy_type =3D=3D POLICY_KERN) {
> +               ERR(handle,
> +                   "sepol_type_modify is not supported on a kernel-forma=
t "
> +                   "policydb");
> +               return STATUS_ERR;
> +       }
> +
> +       sepol_type_key_unpack(key, &cname);
> +       if (!cname)
> +               return STATUS_ERR;
> +
> +       flavor =3D sepol_type_get_flavor(data);
> +       if (flavor =3D=3D SEPOL_TYPE_ALIAS) {
> +               ERR(handle, "sepol_type_modify does not support aliases")=
;
> +               return STATUS_ERR;
> +       }
> +
> +       alias_of =3D sepol_type_get_alias_of(data);
> +       if (alias_of) {
> +               ERR(handle,
> +                   "sepol_type_modify does not support setting alias-of =
"
> +                   "on non-alias type %s",
> +                   cname);
> +               return STATUS_ERR;
> +       }
> +
> +       bounds_name =3D sepol_type_get_bounds(data);
> +
> +       if (sepol_type_get_subtypes(handle, data, &subtypes, &num_subtype=
s))
> +               return STATUS_ERR;
> +
> +       if (flavor !=3D SEPOL_TYPE_ATTRIB && num_subtypes > 0) {
> +               ERR(handle, "type %s is not an attribute but has member t=
ypes",
> +                   cname);
> +               goto err;
> +       }
> +
> +       /*
> +        * Reject up front anything validate_type_datum() would reject on
> +        * the next read. Without these the call succeeds but produces a
> +        * policydb that policydb_read() refuses to load, so the damage
> +        * surfaces far away from the call that caused it - the same trap
> +        * as the alias case above.
> +        */
> +       if (flavor =3D=3D SEPOL_TYPE_ATTRIB && bounds_name) {
> +               ERR(handle, "attribute %s may not have a bounds type", cn=
ame);
> +               goto err;
> +       }
> +
> +       if (sepol_type_has_flag(data, SEPOL_TYPE_FLAGS_PERMISSIVE))
> +               flags |=3D SEPOL_TYPE_FLAGS_PERMISSIVE;
> +       if (sepol_type_has_flag(data, SEPOL_TYPE_FLAGS_NEVERAUDIT))
> +               flags |=3D SEPOL_TYPE_FLAGS_NEVERAUDIT;
> +       if (sepol_type_has_flag(data, SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE))
> +               flags |=3D SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE;
> +       if (sepol_type_has_flag(data, SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE)=
)
> +               flags |=3D SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE;
> +
> +       switch (flags) {
> +       case 0:
> +       case SEPOL_TYPE_FLAGS_PERMISSIVE:
> +       case SEPOL_TYPE_FLAGS_NEVERAUDIT:
> +       case SEPOL_TYPE_FLAGS_PERMISSIVE | SEPOL_TYPE_FLAGS_NEVERAUDIT:
> +       case SEPOL_TYPE_FLAGS_EXPAND_ATTR_TRUE:
> +       case SEPOL_TYPE_FLAGS_EXPAND_ATTR_FALSE:
> +       case SEPOL_TYPE_FLAGS_EXPAND_ATTR:
> +               break;
> +       default:
> +               ERR(handle, "invalid flag combination 0x%x for type %s", =
flags,
> +                   cname);
> +               goto err;
> +       }
> +
> +       /*
> +        * Resolve all name references before mutating the policydb, so a
> +        * lookup failure never leaves a partially constructed entry
> +        * behind.
> +        */
> +       if (bounds_name) {
> +               bounds_datum =3D
> +                       hashtab_search(policydb->p_types.table, bounds_na=
me);
> +               if (!bounds_datum) {
> +                       ERR(handle, "undefined bounds type %s for type %s=
",
> +                           bounds_name, cname);
> +                       goto err;
> +               }
> +               /*
> +                * validate_simpletype() rejects an attribute as a bounds
> +                * target, so accepting one here would again only fail on
> +                * the next read.
> +                */
> +               if (bounds_datum->flavor =3D=3D TYPE_ATTRIB) {
> +                       ERR(handle,
> +                           "bounds type %s for type %s is an attribute",
> +                           bounds_name, cname);
> +                       goto err;
> +               }
> +       }
> +
> +       for (i =3D 0; i < num_subtypes; i++) {
> +               type_datum_t *subdatum =3D
> +                       hashtab_search(policydb->p_types.table, subtypes[=
i]);
> +               if (!subdatum) {
> +                       ERR(handle, "undefined type %s for attribute %s",
> +                           subtypes[i], cname);
> +                       goto err;
> +               }
> +               /*
> +                * An attribute may only contain another attribute from
> +                * MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS onwards. Below th=
at,
> +                * validate_types_in_attribute() runs validate_simpletype=
()
> +                * over every member and rejects a TYPE_ATTRIB one, so
> +                * accepting it here would again only fail on the next re=
ad.
> +                *
> +                * Test the member's flavor *after* this call, not before=
:
> +                * subdatum is the pre-mutation datum, so a type being
> +                * converted to an attribute by this very call still read=
s
> +                * as TYPE_TYPE. Naming itself as a member is the case th=
at
> +                * slips through otherwise - control reaches here only wh=
en
> +                * cname is becoming an attribute, since a non-attribute
> +                * with members was rejected above.
> +                *
> +                * From MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS onwards noth=
ing
> +                * here rejects an attribute containing itself, or two
> +                * attributes containing each other: the validator accept=
s
> +                * both, so this function does too.
> +                */
> +               if ((subdatum->flavor =3D=3D TYPE_ATTRIB ||
> +                    strcmp(subtypes[i], cname) =3D=3D 0) &&
> +                   policydb->policy_type !=3D POLICY_KERN &&
> +                   policydb->policyvers <
> +                           MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS) {
> +                       ERR(handle,
> +                           "attribute %s cannot contain attribute %s bef=
ore module policy version %d",
> +                           cname, subtypes[i],
> +                           MOD_POLICYDB_VERSION_TYPE_ATTR_ATTRS);
> +                       goto err;
> +               }
> +               if (ebitmap_set_bit(&new_types, subdatum->s.value - 1, 1)=
)
> +                       goto omem;
> +       }
> +
> +       /*
> +        * All name references are validated and new_types is fully built=
;
> +        * only now do we look up (and possibly destroy/reinitialize) the
> +        * target type_datum, so a bad name in `data` can never leave an
> +        * existing type blanked out.
> +        *
> +        * This is not full atomicity, and the limit is worth being preci=
se
> +        * about. Two fallible steps remain below: allocating a brand new
> +        * type, which leaves an existing one untouched by construction,
> +        * and promoting a require-only symbol to a declaration, which
> +        * runs *after* the content rewrite. If that promotion hits OOM f=
or
> +        * a type that previously existed only via `require`, this return=
s
> +        * STATUS_ERR with the type's content already replaced. Callers
> +        * must not read a failure here as "nothing changed" for an
> +        * existing type; re-apply or discard the policydb. See the same
> +        * caveat in types.h.
> +        */
> +
> +       /* See if the type already exists; if so, we will modify it */
> +       typdatum =3D hashtab_search(policydb->p_types.table, cname);
> +       if (typdatum) {
> +               uint32_t value_cp;
> +
> +               /*
> +                * Rejecting an alias in `data` (above) is not enough: th=
e
> +                * entry already stored under `cname` may itself be an al=
ias.
> +                * An alias shares its target's s.value and is marked
> +                * primary =3D=3D 0 (define_typealias() keeps flavor TYPE=
_TYPE for
> +                * one form and uses TYPE_ALIAS for the other). Reusing s=
uch an
> +                * entry as a primary type below would leave two primarie=
s
> +                * claiming a single value, which type_index() rejects wi=
th
> +                * -EINVAL the next time the policydb is indexed -- from
> +                * expand_module() or policydb_write(), long after this c=
all
> +                * returned STATUS_SUCCESS. Refuse instead of silently
> +                * producing a policydb that can no longer be written.
> +                */
> +               if (typdatum->flavor =3D=3D TYPE_ALIAS || !typdatum->prim=
ary) {
> +                       ERR(handle,
> +                           "%s is an alias; sepol_type_modify does not s=
upport aliases",
> +                           cname);
> +                       goto err;
> +               }
> +
> +               value_cp =3D typdatum->s.value;
> +               type_datum_destroy(typdatum);
> +               type_datum_init(typdatum);
> +               typdatum->s.value =3D value_cp;
> +       } else {
> +               typdatum =3D malloc(sizeof(type_datum_t));
> +               if (!typdatum)
> +                       goto omem;
> +               type_datum_init(typdatum);
> +               new =3D 1;
> +       }
> +
> +       /*
> +        * Aliases are rejected both in `data` and in any pre-existing en=
try
> +        * found under `cname` (above), so the result is always a genuine
> +        * primary name rather than one sharing another type's value.
> +        */
> +       typdatum->primary =3D 1;
> +       typdatum->flavor =3D (flavor =3D=3D SEPOL_TYPE_ATTRIB) ? TYPE_ATT=
RIB :
> +                                                          TYPE_TYPE;

Changing the flavor of a referenced concrete type returns success but
can leave the base unwritable.
I compiled the series' iter.conf.std with checkmodule. Querying TYPE1
and writing back unchanged produces a valid image.
Changing only its flavor to SEPOL_TYPE_ATTRIB before the same call
still returns 0; sepol_policydb_to_image() then reports "invalid
security context" and returns -1.
TYPE1 is used in the kernel initial SID. TYPE3 instead hits "Invalid
avrule" on write.
Reject flavor changes on existing symbols before destroying the old
datum unless all references can be validated.
These are successful calls, not the documented partial-update-on-OOM cases.

> +               if (policydb->decl_val_to_struct && decl_id >=3D 1)
> +                       decl =3D policydb->decl_val_to_struct[decl_id - 1=
];
> +               if (!decl && policydb->global &&
> +                   policydb->global->branch_list &&
> +                   policydb->global->branch_list->decl_id =3D=3D decl_id=
)
> +                       decl =3D policydb->global->branch_list;
> +               if (!decl)
> +                       goto err;
> +               if (ebitmap_set_bit(&decl->declared.scope[SYM_TYPES],
> +                                   typdatum->s.value - 1, 1))
> +                       goto omem;

Writing back an unchanged record for an already declared type can
grant an extra permission.
The global-bit update isn't restricted to the require-only promotion
described in the comment: it also runs for a type declared only inside
an optional.
Consider this module:

    require { type ordinary_t; class file { write }; }
    optional { require { type missing_t; } type absent_t; }
    optional { require { type absent_t; } typealias absent_t alias
absent_alias_t; allow ordinary_t self:file write;  }

With a base that grants ordinary_t self:file read and does not supply
missing_t, current checkmodule + your patches gives {read }.
Same module bytes, but sepol_type_query("absent_t") then
sepol_type_modify() with that exact record before linking: both calls
succeed, absent_t and its alias are emitted, and I get { read write }.

Please preserve the declaring blocks and their bitmaps on an ordinary
update of an existing declaration.
A new global declaration or explicit require-to-declaration promotion
is a different operation.
Feel free to defer the mutation API from this introspection series
(not a hard requirement, but may make your life simpler).
