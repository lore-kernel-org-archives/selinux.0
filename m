Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797446278;
	b=p1ZGGizLtbVpzK5lV3/LLhzKVaxmUOlKFlmytcDC0HaxkUpkDKAIQvMQ1mvHAF32KQ+/
	 vuggcoomAFeT6VcOVJAcBskqVhA7eOWc0vz26g3L8CJ5yhUwSUhYOCQAWC0N9n13KojvR
	 kes5iJoCyAU8BCo6HByf7QA8Nc+DlHsR8dQVOmdhiYYOFIES2BwSvIzY535b6bjXuYeey
	 fXrOIo6tKlH8dR+oLpOKNmBuqXAaHr+W21mfpAdlB7SzSsq2XEzsAyRwkHUoE/z2gLDaH
	 9z+uxUsQGpdn8EuqAJULWjcg382Pn0NLx+t1Z6nIRQzyXcjERdw/PpU2bGZ2HNQTmeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=OSlRWZ8p7lU+ZlnuJXgo5ZxxeyPXq1y697FUuIAIfK4=;
	b=QO7WTPx32aFbXc6loTKzccKbIppBTSxc539cGbkza+y4n7cZ0giw/5NCfhlidbnrp0Hj
	 zRn8HNYUt1gnNexdeNuK3fsT55D1I0J3lfKzHtO6F231p3E7XmGWgUheUdsYZFhVVNtJW
	 lVJmoXs5M4Yi9EPStqrDWfWIUjKucbM4Tq9OKQICS+QLCaDAb2idBHZ43yy7McFEmwje0
	 9ztlhFz1Q4wwRwKVE8ulWU+qu1hhVYBgQrmwmzLhYC2yk5bV4EQrwCB48jqsRB0t2tlrs
	 XkLPwJHr/2HkzYWiYEOx++e8gmk4UVvpRLMxhqLcQwyPL692HVFAXKAJvpx4UcJTTqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqttT+dW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840C0606A31D
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 18:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UqttT+dW
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7c4178744so9928667b3.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 10:37:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446276; cv=none;
        d=google.com; s=arc-20260327;
        b=KxpnfHF95M1zABJP/xTXLmE5wFAJejXkTLKhAYj8Q/5QLigw0MtiUGOEes4qQOlYge
         E20mF3FOG79HV9k+zmjaqahkJnVMAHG2ohjZx9nSmLPXfn0P6pu+3c5Pr5kNWU4kJjbg
         Cfhb+YoPETFN5xlk1VzbWfeZaDYwB9MqCGdAbmpFhE5kVOw6BH6r63znTijoY9AzLhGC
         n294vH4d43A1JTJFTZsYiP6+ca3Rc83Ou5u7bSw5gRgc0KDfOsjw0IOs0vVdebwZzf6K
         CgIKCplokDuevIWQkOMAf7D4aBkDtKoL2ue5UsxKYfp+Hl4smu7DFMCBMD8Se4zQo7sY
         4mTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OSlRWZ8p7lU+ZlnuJXgo5ZxxeyPXq1y697FUuIAIfK4=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=jIsETihFJpHnubdz8vjN0GmfiHIt9C1MwyVYHQ75RBo2FV531pNEz9sHS37+WVRj1F
         ZGiDahV02FKn7qu7Subqh0JYTG4cLEz1jg2zYwDoLtuNgLCFr18IYzYJGoHSdmCNc76s
         ls1E+J9N1aebdCc/bwqXbaoQJ9zLqeEKYHyUOiXARD52glKi+WpzRtc/l/ZMqe+VRqPI
         SqGY8x9LMQht4oT6Y5wtdx/X8+A8qa/xpl/+cWx3AfE62XEnDDCOoaDkBHA2xJcf47g/
         jIXcv8WTr1yXNizZcDVih5TP2I46eHubp2BuKbrggY7Dwer5kGIGbomKU1bwaT3dANzp
         jtAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446276; x=1798051076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OSlRWZ8p7lU+ZlnuJXgo5ZxxeyPXq1y697FUuIAIfK4=;
        b=UqttT+dWsjW0zfntbspDAXrcxAevJwKTkCRzPQQQWL4noQAZIjbL6nBdnbsp9wINlx
         cu5Uz29dhXgcF/EoBxzM9ZlUeiyMNGGr12zVEas/Pf07uDdHVyYv7FsEBWS+22ImQgtk
         5wAZkSJg90s2W7sI8liI6pgfsv9GU/cwRkz5tUbKSqRYHB5dnq5tGRU/OKeGqtCDz7u0
         A49DHHe12NrpXINK+pf7yVkVJsqbJFKoo3SaEL1gWpqIAl7HGVDbX9YMoUokxL2Hg0Ru
         B33+Sz5njPgPDhxVSlRxdHeo0UJc5Lp2eeTrFxG00lmYL1yulUCbg/TwJ88u9X7AEqQW
         YS0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446276; x=1798051076;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OSlRWZ8p7lU+ZlnuJXgo5ZxxeyPXq1y697FUuIAIfK4=;
        b=qkjknica3WKRyojFZqLLZIQRzp1iwtp+pCpWqazWiUi+cfAOPNRtNd8ANKYvwnKat5
         sPhUB6Odh3BVK23yPlgNOY7+k/SlxJ8fY1WYHF1Z2gJfd5hkDYK35FZhQQvCvnaNLuFB
         FuTrMNsyxJzuGn0HGwhU7Pno7f7i/51MMMidqnF9G3gnTBHSEYZZnFZd+PzewY0fZqkz
         xwMtslEXyuMxhQmYVT8282J5e/G8d+Xdvrx1A9PQe5g2NXT3iPwXh8cM9W7jbk0tMNWm
         gtKBgRrsZzLAUZn+N+lKEIIl6subQA86J/GNQq807kgvokccNGfXIn4uiIc1OTFMEZzK
         d0jw==
X-Gm-Message-State: AB4q+uHZRM9LTIH5osp7UAXoEMkv0UWbswjBC36CkMf5S7i29fQem10e
	tz0HWlPAgnilpK0h4TlBKbCmFrclvRmIq7j67ZoQYFITLf7m3gIKFF8hvqkgHu2aaVykJAFHSso
	JA2qldWZu+Xz9n1rblHEc8Ru3sJ7IGzoxCONrcR4=
X-Gm-Gg: AZFdTZcUKsr7Yk6d6jPqjv94wPQJdsDX2wpAdx+kk/rk/Wc1KXURlCjWGq+o9gWdQY0
	MPDk/sVhYXcTaI4RZY//Ls1fIi7a0O1m1JRFPFA9impNICQ+IMWXBKKfuDHFtK+EoJY7TjerWT1
	EJo7d/uROXRFJ9BrSV+HGvlG4NY8B0hl5Dc0HwTy6b2BebxMIKhlziVbW7WD9eWGWlt5RJPwuCe
	fMc7P+lXEupKyU4A+v35K8ZCnajs9XRdfJ+MobEX0tQGAcmQO3YfZomCe/7B5PGtFVOEvYxpFW2
	tRYu0ThUOrpDR2xcvj+r4JhIVNJBYFHUyY0myuuMwioNx8UPUjiaTrkU2trpZ+NdFZIS8TdFQ2T
	im896e4OPCdzFgBSPElyEYccHxXtksig1xq5Jpzr69wu2BBk+AJUXWILDyZIMjgyAqhbJX9VVcu
	eePGTlQHD847JS6T6Sj65Xy25AJ9epvpYcqk41WqOL33mCUxjQk/8vAr7JlD5MkdrVnOvYfOJlC
	DpeoCOv
X-Received: by 2002:a05:690c:e650:10b0:8b0:f1c0:60b1 with SMTP id
 00721157ae682-8b7bf226fc8mr8384457b3.60.1797446276294; Wed, 16 Dec 2026
 10:37:56 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215090544.173864-1-jjanasek@redhat.com> <20261215090544.173864-4-jjanasek@redhat.com>
In-Reply-To: <20261215090544.173864-4-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Wed, 16 Dec 2026 13:37:45 -0500
X-Gm-Features: Aa3M54qUg6fOBT2aP_bjJjkEZLyMVaeVMK3DZZ-SDg4JhEOoNCy_3PszNRkrTDo
Message-ID: <CAEjxPJ4M7d3mpzHDnRWfocy00FUK6mgNZ-W7pb3r3Q94t_r2xA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v4 03/17] libsepol: add public type record
 structure and iterator
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:05=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Introduce sepol_type_t with a getter API for a type's name,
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
> Type iteration yields aliases as records of their own, with flavor
> SEPOL_TYPE_ALIAS.
>
> Only the getters, clone, free and the key functions are public. The
> library builds type records itself, so the constructor and setters
> are declared in the uninstalled src/type_record_internal.h.
>
> Co-developed-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Juraj Marcin <juraj@jurajmarcin.com>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

>
> diff --git a/libsepol/include/sepol/types.h b/libsepol/include/sepol/type=
s.h
> new file mode 100644
> index 00000000..547c2b3e
> --- /dev/null
> +++ b/libsepol/include/sepol/types.h
> @@ -0,0 +1,96 @@
> +#ifndef _SEPOL_TYPES_H_
> +#define _SEPOL_TYPES_H_
> +
> +#include <sepol/policydb.h>
> +#include <sepol/type_record.h>
> +#include <sepol/handle.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +
> +#ifdef __cplusplus
> +extern "C" {
> +#endif
> +
> +struct sepol_type_iter;
> +typedef struct sepol_type_iter sepol_type_iter_t;
> +
> +/* Return the number of types */
> +extern int sepol_type_count(sepol_handle_t *handle, const sepol_policydb=
_t *p,
> +                           unsigned int *response);

This also counts attributes and aliases. The iterator comment says so,
but this one should too. Since an alias has the same value as its type,
the count is also not an upper bound for values: for iter.conf it is 6,
but the values are 1 to 4, so a loop over 1..count with
sepol_type_value_to_name() fails. Please mention that as well.

> diff --git a/libsepol/src/type_record.c b/libsepol/src/type_record.c
> new file mode 100644
> index 00000000..38977204
> --- /dev/null
> +++ b/libsepol/src/type_record.c
> @@ -0,0 +1,354 @@
> +#include <sepol/type_record.h>
> +
> +#include <stdlib.h>
> +#include <string.h>
> +
> +#include "sepol/policydb/util.h"
> +#include "debug.h"
> +#include "type_record_internal.h"
> +#include "iter_helpers.h"
> +
> +struct sepol_type {
> +       /* This type's name */
> +       char *name;
> +
> +       /* This type's flavor */
> +       uint32_t flavor;
> +       /* This type attribute's subtypes */
> +       uint32_t num_types;
> +       char **types;
> +       /* This type's flags */
> +       uint32_t flags;
> +
> +       /* This type's bounds type, if exists */
> +       char *bounds;
> +
> +       /* This alias' primary type name */
> +       char *alias_of;
> +};
> +
> +struct sepol_type_key {
> +       /* This type's name */
> +       char *name;
> +};
> +
> +int sepol_type_key_create(sepol_handle_t *handle, const char *name,
> +                         sepol_type_key_t **key_ptr)
> +{
> +       if (!key_ptr)
> +               return STATUS_ERR;
> +       if (!name) {
> +               ERR(handle, "name is NULL");
> +               *key_ptr =3D NULL;
> +               return STATUS_ERR;
> +       }
> +       sepol_type_key_t *tmp_key =3D malloc(sizeof(sepol_type_key_t));
> +
> +       if (!tmp_key) {
> +               ERR(handle, "out of memory, could not create selinux type=
 key");
> +               *key_ptr =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       tmp_key->name =3D strdup(name);
> +       if (!tmp_key->name) {
> +               ERR(handle, "out of memory, could not create selinux type=
 key");
> +               free(tmp_key);
> +               *key_ptr =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       *key_ptr =3D tmp_key;
> +       return STATUS_SUCCESS;
> +}
> +
> +void sepol_type_key_unpack(const sepol_type_key_t *key, const char **nam=
e)
> +{
> +       if (name)
> +               *name =3D key ? key->name : NULL;
> +}
> +
> +int sepol_type_key_extract(sepol_handle_t *handle, const sepol_type_t *t=
ype,
> +                          sepol_type_key_t **key_ptr)
> +{
> +       if (!type) {
> +               ERR(handle, "type is NULL");
> +               return STATUS_ERR;
> +       }
> +       if (!type->name) {
> +               ERR(handle, "type name is NULL");
> +               return STATUS_ERR;
> +       }
> +       if (sepol_type_key_create(handle, type->name, key_ptr) < 0)
> +               return STATUS_ERR;
> +       return STATUS_SUCCESS;
> +}
> +
> +void sepol_type_key_free(sepol_type_key_t *key)
> +{
> +       if (!key)
> +               return;
> +       free(key->name);
> +       free(key);
> +}
> +
> +int sepol_type_compare(const sepol_type_t *type, const sepol_type_key_t =
*key)
> +{
> +       if (!type || !key || !type->name || !key->name)
> +               return -1;
> +       return strcmp(type->name, key->name);
> +}
> +
> +int sepol_type_compare2(const sepol_type_t *type, const sepol_type_t *ty=
pe2)
> +{
> +       if (!type || !type2 || !type->name || !type2->name)
> +               return -1;
> +       return strcmp(type->name, type2->name);
> +}
> +
> +/* Name */
> +const char *sepol_type_get_name(const sepol_type_t *type)
> +{
> +       return type ? type->name : NULL;
> +}
> +
> +int sepol_type_set_name(sepol_handle_t *handle, sepol_type_t *type,
> +                       const char *name)
> +{
> +       if (!type || !name) {
> +               ERR(handle, "type or name is NULL");
> +               return STATUS_ERR;
> +       }
> +       char *tmp_name =3D strdup(name);
> +       if (!tmp_name) {
> +               ERR(handle, "out of memory, could not set name");
> +               return STATUS_ERR;
> +       }
> +       free(type->name);
> +       type->name =3D tmp_name;
> +       return STATUS_SUCCESS;
> +}
> +
> +/* Flavor */
> +uint32_t sepol_type_get_flavor(const sepol_type_t *type)
> +{
> +       return type ? type->flavor : 0;
> +}
> +
> +int sepol_type_set_flavor(sepol_handle_t *handle, sepol_type_t *type,
> +                         uint32_t flavor)
> +{
> +       if (!type) {
> +               ERR(handle, "type is NULL");
> +               return STATUS_ERR;
> +       }
> +       type->flavor =3D flavor;
> +       return STATUS_SUCCESS;
> +}
> +
> +/* Subtypes/Attributes */
> +int sepol_type_has_subtype(const sepol_type_t *type, const char *subtype=
)
> +{
> +       if (!type)
> +               return 0;
> +       return string_list_contains(type->types, type->num_types, subtype=
);
> +}
> +
> +int sepol_type_get_subtypes(sepol_handle_t *handle, const sepol_type_t *=
type,
> +                           const char ***subtypes, uint32_t *num_subtype=
s)
> +{
> +       if (!subtypes || !num_subtypes)
> +               return STATUS_ERR;
> +       if (!type) {
> +               *subtypes =3D NULL;
> +               *num_subtypes =3D 0;
> +               return STATUS_ERR;
> +       }
> +
> +       return string_list_scopy(handle, type->types, type->num_types, su=
btypes,
> +                                num_subtypes);
> +}
> +
> +int sepol_type_add_subtype(sepol_handle_t *handle, sepol_type_t *type,
> +                          const char *subtype)
> +{
> +       if (!type || !subtype)
> +               return STATUS_ERR;
> +
> +       if (sepol_type_has_subtype(type, subtype))
> +               return STATUS_SUCCESS;
> +
> +       return string_list_add(handle, &type->types, &type->num_types, su=
btype);

Nit: this makes building a record quadratic in the number of members,
although they come from a bitmap and cannot repeat. It is fast enough in
practice (an attribute with 5300 types is no problem), so feel free to
leave it.

> diff --git a/libsepol/src/types.c b/libsepol/src/types.c
> new file mode 100644
> index 00000000..d0ca77e3
> --- /dev/null
> +++ b/libsepol/src/types.c
> @@ -0,0 +1,338 @@
> +#include <sepol/types.h>
> +
> +#include <sepol/policydb/policydb.h>
> +#include <stdint.h>
> +#include <stdlib.h>
> +#include <string.h>
> +
> +#include "debug.h"
> +#include "type_record_internal.h"
> +#include "iter_helpers.h"
> +#include "sepol/policydb/ebitmap.h"
> +#include "sepol/policydb/hashtab.h"
> +#include "sepol/policydb/util.h"
> +#include "sepol/type_record.h"
> +#include "private.h"
> +
> +struct sepol_type_iter {
> +       const sepol_policydb_t *p;
> +       hashtab_iter_t hashtab_iter;
> +       size_t count;
> +};
> +
> +static int type_datum_to_record(sepol_handle_t *handle, const policydb_t=
 *p,
> +                               const type_datum_t *type_datum,
> +                               const char *name, sepol_type_t **type)
> +{
> +       sepol_type_t *new_type =3D NULL;
> +
> +       if (type_datum->s.value =3D=3D 0 ||
> +           type_datum->s.value > p->p_types.nprim) {
> +               *type =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (policydb_sym_unindexed(p, SYM_TYPES)) {
> +               ERR(handle, "policy type name index is not built");
> +               *type =3D NULL;
> +               return STATUS_ERR;
> +       }
> +
> +       if (sepol_type_create(handle, &new_type))
> +               goto err;
> +
> +       /* Copy name */
> +       if (!name)
> +               name =3D p->p_type_val_to_name[type_datum->s.value - 1];
> +       if (sepol_type_set_name(handle, new_type, name))
> +               goto err;
> +
> +       /* Copy flavor */
> +       switch (type_datum->flavor) {
> +       case TYPE_TYPE:
> +               if (!type_datum->primary)
> +                       sepol_type_set_flavor(handle, new_type,
> +                                             SEPOL_TYPE_ALIAS);
> +               else
> +                       sepol_type_set_flavor(handle, new_type,
> +                                             SEPOL_TYPE_TYPE);
> +               break;
> +       case TYPE_ATTRIB:
> +               sepol_type_set_flavor(handle, new_type, SEPOL_TYPE_ATTRIB=
);
> +               break;
> +       case TYPE_ALIAS:
> +               sepol_type_set_flavor(handle, new_type, SEPOL_TYPE_ALIAS)=
;
> +               break;
> +       default:
> +               ERR(handle, "unknown type flavor");
> +               goto err;
> +       }
> +
> +       /* Copy types */
> +       const ebitmap_t *subtypes_bitmap =3D NULL;
> +       ebitmap_node_t *node;
> +       uint32_t bit;
> +       if (p->policy_type =3D=3D POLICY_KERN) {
> +               /*
> +                * In kernel policy, attribute type relations are stored =
in a
> +                * global bitmap. These tables are derived/rebuilt after
> +                * loading a binary policy (see policydb_read()/
> +                * expand_module()) and may be absent -- e.g. for a polic=
ydb
> +                * freshly created via sepol_policydb_create(), which
> +                * defaults to POLICY_KERN but has no maps yet; treat tha=
t
> +                * as "no membership information available" rather than
> +                * dereferencing a NULL array.
> +                */
> +               if (type_datum->flavor =3D=3D TYPE_ATTRIB) {
> +                       if (p->attr_type_map)
> +                               subtypes_bitmap =3D
> +                                       &p->attr_type_map[type_datum->s.v=
alue -
> +                                                         1];
> +               } else {
> +                       if (p->type_attr_map)
> +                               subtypes_bitmap =3D
> +                                       &p->type_attr_map[type_datum->s.v=
alue -
> +                                                         1];
> +               }
> +       } else {
> +               subtypes_bitmap =3D &type_datum->types;
> +       }

On a base or module policy this only reads the global symbol table. What
an optional block adds to a type is stored in the symbol table of that
block's declaration, so it is missing from the record. With this added
to iter.conf:

  optional {
      require { type TYPE1; attribute ATTR1; role ROLE1;
                class CLASS1 { PERM1 }; }
      type OPT_T;
      typeattribute OPT_T ATTR1;
      role ROLE1 types OPT_T;
      allow OPT_T TYPE1:CLASS1 PERM1;
  }

I get:

           base (checkmodule)    kernel (checkpolicy)
  ATTR1    TYPE2 TYPE3           OPT_T TYPE3 TYPE2
  ROLE1    TYPE1                 OPT_T TYPE1

OPT_T itself is reported for both, so the result looks complete.

The flags and bounds have the same problem. If the optional block has
"permissive TYPE2" or "typebounds PAR CHI", the base policy reports TYPE2
as not permissive and CHI as having no bounds. The permissive flag
worries me most, since the caller is told that the domain is enforcing.
(For the flags you need checkmodule from current main; older versions
set them on the global type even if the optional block is disabled.)

Merging the declarations is not clearly right either, because whether an
optional block is enabled is only known after linking. I would be fine
with documenting the limitation. It also affects roles (patch 06) and
users (patch 05), so one note in policydb.h is probably best; see my
reply to patch 09.

> +       /* Copy flags */
> +       if ((type_datum->flags & TYPE_FLAGS_PERMISSIVE ||
> +            /* Kernel policy stores the permissive flag separately, in
> +             * the policydb-wide permissive_map bitmap keyed by type
> +             * value, rather than in type_datum->flags. */
> +            (p->policy_type =3D=3D POLICY_KERN &&
> +             ebitmap_get_bit(&p->permissive_map, type_datum->s.value))) =
&&
> +           sepol_type_set_flag(handle, new_type, SEPOL_TYPE_FLAGS_PERMIS=
SIVE))
> +               goto err;

For an alias of a permissive type, the two cases differ. On a kernel
policy the lookup by value makes the alias permissive too. On a base, the
alias has its own flags, which are not set. In iter.conf, ALIAS1 is
permissive on the kernel policy but not on the base. The same happens
with SEPOL_TYPE_FLAGS_NEVERAUDIT. Please use the flags of the primary
type for an alias, so that both give the same answer.
