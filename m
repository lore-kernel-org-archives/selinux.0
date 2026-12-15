Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361595;
	b=JqTKvuenrXuQFLZ4tPpZDASTYCqX3NyWXM18IuZ6wNS9xedZZt0WJfEO6C+dmh6sJarv
	 7xqTYqJrHCMtazStnp56zTDV8eRxwPP/9DKRJfxuEV1JcAo/ejyRkwfe2J0rj89ZMru+B
	 A9dJaXrpxna8c9CpIM76cfJ79PFBU0EH23t+BjSuyQKK1gw2rbk/G3/Ppe+PvTFGdZpHQ
	 /1MZOAClMRunh8uJ3J4lmABJJFeE/ZY7+1MASudgaGbl0WSqr4MM9Cp/M5Rb8TDbTaZPi
	 I7KW2YIpUvMHXbrDQHu0mqgD9LBXXbn2ISO1bpeQsiwYYfbgt70msVt9cKDcj0o75tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vBNmxrmKxOksu9MCcfXq79rbaMtIn4QYMYMtGWzzBuI=;
	b=tnyJ7bC1tP39cAlOIxxTLVImTXKtriV0YVQPfz+TIBKXSXPLaWZNuhNIwd03LzEVQDDJ
	 p/UBuo76T2pqcMDwcOmSM3SFfZjqTldVhJYBKqreIdjxWJoKa6ZXUWIrg9YVHs+rWpGvM
	 MAisEw0Xu/vgN8sKhXRGYtUoQCgHguQBKQ7j4MZOEihRijox6PdzLVBvtEGjNP7RSRffs
	 UJynpLFatBEpnMhIkFD1nzEtLGKsqaoSzHtOiUDLXzYJunORkc5iLKTQOGqB7j8O5NAu1
	 AApvxsnFKpGg8/Jdfh07GTfPhxoHA1AV59kJzE/2VHysXUQ7ejgJEQ2Z5CZNK9q1iYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGZ20dcx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7211606A31D
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 19:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7211606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGZ20dcx
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b2d14968c9so12889907b3.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 11:06:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797361593; cv=none;
        d=google.com; s=arc-20260327;
        b=EaTLKbjAQW79dsmuSAf8CWNhaFmIDS9SzqnuL70f3f56vwBxIYNED8burZ01P3zq7T
         Q0mU4kc+gNWAuP9aU3CzqgTbLdYEZbQjDfyNHLG2jmi7HIR4lSDv8Zw13NRCFwkAI9dX
         bF70QhXxWS1AMX8FG7mMEUZmvZ4Q+cNUHy/HOl4YzCmxr+imSwpMbc1n0cOKVjk+G2O+
         KteARTioVtKc6sZk687JzCx+N67Gd1aLIWdHEakZK1NXxjSajX/V/gfB6U6tbiQlYyH2
         H/+92nT2oS0X/5mWagJlbzHF7046lcn+aYoymR7ULgo+1yHGueN7Eg3xsiFFIGxPKUWn
         cbLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vBNmxrmKxOksu9MCcfXq79rbaMtIn4QYMYMtGWzzBuI=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=jz20mtlbIsZ5zquY32hcb6rGKAvMtQ40rOThqZODelYkwvfDp14mf4T9GqlJauguiB
         QNkwv6FfJFCwHxG9d1o6YWukAYnyJ47R5s6izk9EoOl18XMO7AjiQvvaGq6SasqoH2/Z
         SwWWyNQY+OtWtGTruR/GJczJ5oE3u2mEZEqVNrKhhKonC+c67SraNW3KMLkiG9c76Iv1
         FYSbLS8AYRNm3+cPFLUPF28MTU4c9FwUZs9oeHE6GGOStgO+psYXdXteKDjoZg1Cr0mu
         vT/s9QhTIJmHHYRnWxHN+XDLRplhhhMLnr8J9CaIN7E7jgbDI8D/bwtXDbYsAe5X8haU
         yZjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797361593; x=1797966393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vBNmxrmKxOksu9MCcfXq79rbaMtIn4QYMYMtGWzzBuI=;
        b=bGZ20dcxPSPqJslXR7KZMHHMNzWrFT3Zs2JRv70+N8YYjqVNsj9ArLQI4I10RTUwlJ
         2mVDYfLNTEWyD177YzfKqEc2ZsMwVxK9+7/jYfyDrmW4DBZAlO8KRb9XRihGfoywTkbN
         oC5F0JRSEdjmLD3mDgXNdR8oc4sZIgglTvLgqSOQizGgg/BD9L6fwdq5ol1L5PXt+9/q
         Cronm40CcQheVi2VA1lynUd9h2bBFGe4dopDp7pNiKEdIrTMQ5wJyo99J1qe9LTp/mMC
         wBCVm2DAyw0oRh8SazRZWjczbqpP5Kys0zvSdZ3fY0JPbInqXBGBTYHObYKYZvE65Gil
         92Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361593; x=1797966393;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBNmxrmKxOksu9MCcfXq79rbaMtIn4QYMYMtGWzzBuI=;
        b=H8qv9mIAkN2Cc06uobjwUPl9OCSfuE3IFrD5II2IWigDnlu/31IVY+cvkNWbeprqz5
         HT3BPrp6JuKlzH9nG04L5uOU6p93H1GvT2WZzvB2WqJX0VxsNbTbTb9zSAw21bj8Gvwt
         uEcWhTNoemCJ/Zposo+RCyIdfnW7FMN+dGJDmbgKgnYnWHGJrtzIuXY3ZnSaayqCTGH5
         yALrlwbYpyKtzHaQNwiHdW9MK/dU1Ug8IiBGBSdu7fekvrARfVmwfyrnwGp9syluWIJW
         VOgpwHE4hgVUSjfthP9F67kFGJYp8mRDFY1mP/s/PvtPOyui4bIpQdjvWLe3ulF6emgF
         20HA==
X-Gm-Message-State: AB4q+uGiGhc3fqLOLMrH5iMoD0jf02kTixoOtcW9hmpXy0GX3N5i6DFh
	d1f7RxZI17cxhoJV+a60+s9Qbdz3RCa+RvMangHwUgPz5pRLH+5kFnxZn6nv29T4Sc30euPsj3W
	c3C8om9oQyxdL5rZk8aYuDkz6yd/VjW0Edf0J
X-Gm-Gg: AZFdTZcl1i6ehI8zda0yU9qSmOI1QVMk/k++dC5mGhmpuhttZUbdJELCv8Lc08RDX0u
	/ZPOuVbq+1/3fE63AjsSRhcaklrI8jJWgHb1xfEJpFdK3RxycmV7Azk6XDSlyEJfMUSoNweqopI
	QaIwjslkoWzPyHMOkL6kO022/v9IHGRdE2gfeHaA2C7RTmZDVi0HU9188cG8fEiPxtDlZEJE107
	PCIlot8G6lEk8Hg/UbwXtX28o/UA//gH/V7D+IX4JH1aIuiYOd6ihlbBNzxVqcVqsv/G3BgWLPv
	3II4b+55K6JKFLmprbjZEJvyzxsShUQzHnitoA2uscV1griw49zAuTrZqy9yCsf5KLYl7dwm7sJ
	vz+NhrO1BMdlK1T6AwLtpRoCPnQB9PxZMA70pre7z/+CNV/DiSwES3XkdRklc3JOi2VZY4hA2FP
	7PXkdYicYx6H6TSPe8y73WZdhodpQFv6jREd8UTUIkm+wUUBS6eI6MytVp2rTHHkX7URU9YvzQa
	zkD2qud
X-Received: by 2002:a05:690c:c6cb:b0:8b4:e2be:7a6c with SMTP id
 00721157ae682-8b7bb1b3bcdmr189737b3.32.1797361593461; Tue, 15 Dec 2026
 11:06:33 -0800 (PST)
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
Date: Tue, 15 Dec 2026 14:06:22 -0500
X-Gm-Features: Aa3M54oxFegMo2cjc8htn51uCLB3ttTkvQwpzMsvKLPssXUSGObj2gmCtm5dnec
Message-ID: <CAEjxPJ6uw_aaUsesyNt0E8Y3zppnWkpAQ_Y_t0pe5QvoPgDwRw@mail.gmail.com>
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
> @@ -226,6 +243,34 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
policydb_t *p,
>         /* If there are no errors, and this is a new user, add the user t=
o policy */
>         if (new) {
>                 void *tmp_ptr;
> +               avrule_decl_t *decl =3D NULL;
> +               uint32_t decl_id =3D 1;
> +
> +               /*
> +                * Declare the user in the global block, as checkpolicy d=
oes
> +                * for a user statement: a SCOPE_DECL scope entry, withou=
t
> +                * which is_id_enabled() treats the user as undeclared an=
d
> +                * link_modules()/expand_module() drop it, and the block'=
s
> +                * declared bit, which module_to_cil.c reads. policydb_in=
it()
> +                * creates the global block's decl as global->branch_list=
.
> +                */
> +               if (policydb->global && policydb->global->branch_list) {
> +                       decl =3D policydb->global->branch_list;
> +                       decl_id =3D decl->decl_id;
> +               }

This also runs for POLICY_KERN, which is what libsemanage passes in. A
kernel policy has no use for the scope entry, and since the semantic
level and range are correctly not filled in there, the in-memory
policy no longer passes policydb_validate(); validate_user_datum()
sees SCOPE_DECL and requires them. Please only declare the user if
policy_type !=3D POLICY_KERN as you already do for the MLS part.

Separately, a user that the policy only requires is already in
p_users, so "new" is 0 and it stays SCOPE_REQ. With:
    optional { require { user wanted_u; } }
in the base policy, sepol_user_modify() for wanted_u returns success,
but the user is still missing after link and expand. That is the same
silent drop this patch is fixing. Can you handle that case too, or at
least document it in users.h and the commit message?


> +
> +               scope_key =3D strdup(cname);
> +               if (!scope_key)
> +                       goto omem;
> +               scope_datum =3D malloc(sizeof(*scope_datum));
> +               if (!scope_datum)
> +                       goto omem;
> +               scope_datum->scope =3D SCOPE_DECL;
> +               scope_datum->decl_ids =3D NULL;
> +               scope_datum->decl_ids_len =3D 0;
> +               if (add_i_to_a(decl_id, &scope_datum->decl_ids_len,
> +                              &scope_datum->decl_ids) =3D=3D -1)
> +                       goto omem;
>
>                 /* Ensure reverse lookup array has enough space */
>                 tmp_ptr =3D reallocarray(policydb->user_val_to_struct,
> @@ -259,6 +304,22 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
policydb_t *p,
>                 policydb->p_user_val_to_name[usrdatum->s.value - 1] =3D n=
ame;
>                 policydb->user_val_to_struct[usrdatum->s.value - 1] =3D u=
srdatum;
>                 name =3D NULL;
> +               /* policydb now owns usrdatum; prevent error path from fr=
eeing */
> +               new =3D 0;
> +
> +               /*
> +                * The user is committed; declare it. OOM here leaves the=
 user
> +                * in p_users without its scope entry or declared bit
> +                * (memory-safe but inconsistent); see users.h.
> +                */
> +               if (hashtab_insert(policydb->scope[SYM_USERS].table, scop=
e_key,
> +                                  scope_datum) < 0)
> +                       goto omem;
> +               scope_key =3D NULL;
> +               scope_datum =3D NULL;
> +               if (decl && ebitmap_set_bit(&decl->declared.scope[SYM_USE=
RS],
> +                                           usrdatum->s.value - 1, 1))
> +                       goto omem;
>
>                 /* Expand roles */
>                 if (role_set_expand(&usrdatum->roles, &usrdatum->cache,
> @@ -275,12 +336,17 @@ omem:
>         ERR(handle, "out of memory");
>
>  err:
> -       ERR(handle, "could not load %s into policy", name);
> +       ERR(handle, "could not load %s into policy", cname);
>
>         free(name);
>         free(roles);
> +       free(scope_key);
> +       if (scope_datum) {
> +               free(scope_datum->decl_ids);
> +               free(scope_datum);
> +       }
>         if (new && usrdatum) {
> -               role_set_destroy(&usrdatum->roles);
> +               user_datum_destroy(usrdatum);
>                 free(usrdatum);
>         }
>         return STATUS_ERR;
> diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-e=
xpander-users.c
> index f273db47..87ef6e6a 100644
> --- a/libsepol/tests/test-expander-users.c
> +++ b/libsepol/tests/test-expander-users.c
> @@ -23,11 +23,19 @@
>  #include "test-expander-users.h"
>  #include "helpers.h"
>
> +#include <sepol/module_to_cil.h>
> +#include <sepol/policydb/expand.h>
> +#include <sepol/policydb/link.h>
>  #include <sepol/policydb/policydb.h>
> +#include <sepol/user_record.h>
> +#include <sepol/users.h>
>  #include <CUnit/Basic.h>
> +#include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
>
>  extern policydb_t user_expanded;
> +extern int mls;
>
>  static void check_user_roles(policydb_t *p, const char *user_name,
>                              const char **role_names, int num_roles)
> @@ -75,3 +83,113 @@ void test_expander_user_mapping(void)
>
>         check_user_roles(&user_expanded, "user_check_1", roles1, 2);
>  }
> +
> +/*
> + * A user added to a base policy with sepol_user_modify() must be declar=
ed
> + * like one from a user statement: a SCOPE_DECL scope entry in the globa=
l
> + * block, so that link_modules()/expand_module() keep it, and the global
> + * block's declared bit, so that the module's CIL output includes it. On
> + * an MLS policy its semantic level and range must be set too, or the
> + * written module fails validation and expand and CIL lose them.
> + */
> +void test_user_modify_declares_user(void)
> +{
> +       sepol_policydb_t spdb;
> +       policydb_t expanded;
> +       sepol_user_t *user =3D NULL;
> +       sepol_user_key_t *key =3D NULL;
> +       user_datum_t *datum, *expanded_user;
> +       sepol_policydb_t *reread =3D NULL;
> +       void *image =3D NULL;
> +       size_t image_len =3D 0;
> +       scope_datum_t *scope;
> +       avrule_decl_t *decl;
> +       const char *roles[] =3D { "user_r" };
> +       const char *uname =3D "api_added_u";
> +       char *cil =3D NULL;
> +       size_t cil_len =3D 0;
> +       FILE *fp;
> +
> +       memset(&spdb, 0, sizeof(spdb));
> +       CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
> +                                              "test-expander",
> +                                              "user-base.conf"),
> +                             0);
> +       decl =3D spdb.p.global->branch_list;
> +
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_create(NULL, &user), 0);
> +       CU_ASSERT_EQUAL(sepol_user_set_name(NULL, user, uname), 0);
> +       CU_ASSERT_EQUAL(sepol_user_set_roles(NULL, user, roles, 1), 0);
> +       if (mls) {
> +               CU_ASSERT_EQUAL(sepol_user_set_mlslevel(NULL, user, "s0")=
, 0);
> +               CU_ASSERT_EQUAL(
> +                       sepol_user_set_mlsrange(NULL, user, "s0-s0:c0.c23=
"), 0);
> +       }
> +       CU_ASSERT_EQUAL(sepol_user_key_create(NULL, uname, &key), 0);
> +       CU_ASSERT_EQUAL(sepol_user_modify(NULL, &spdb, key, user), 0);
> +       /* Updating an existing user must leave it declared the same way.=
 */
> +       CU_ASSERT_EQUAL(sepol_user_modify(NULL, &spdb, key, user), 0);
> +       sepol_user_key_free(key);
> +       sepol_user_free(user);
> +
> +       datum =3D hashtab_search(spdb.p.p_users.table, uname);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(datum);
> +       scope =3D hashtab_search(spdb.p.scope[SYM_USERS].table, uname);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(scope);
> +       CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
> +       CU_ASSERT_EQUAL(scope->decl_ids_len, 1);
> +       CU_ASSERT_EQUAL(scope->decl_ids[0], decl->decl_id);
> +       CU_ASSERT(ebitmap_get_bit(&decl->declared.scope[SYM_USERS],
> +                                 datum->s.value - 1));
> +
> +       /*
> +        * A base module read from a .pp file has no name, and
> +        * sepol_module_policydb_to_cil() names it "base" without freeing=
 a
> +        * previous name; drop the source file name the parser set.
> +        */
> +       free(spdb.p.name);
> +       spdb.p.name =3D NULL;
> +       /* The written module must read back and validate. */
> +       CU_ASSERT_EQUAL(
> +               sepol_policydb_to_image(NULL, &spdb, &image, &image_len),=
 0);
> +       CU_ASSERT_EQUAL_FATAL(sepol_policydb_create(&reread), 0);
> +       if (sepol_policydb_from_image(NULL, image, image_len, reread)) {
> +               /* A failed read has already destroyed the policydb. */
> +               CU_FAIL("written module does not read back");
> +               free(reread);
> +       } else {
> +               sepol_policydb_free(reread);
> +       }
> +       free(image);
> +
> +       fp =3D open_memstream(&cil, &cil_len);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(fp);
> +       CU_ASSERT_EQUAL(sepol_module_policydb_to_cil(fp, &spdb.p, 0), 0);
> +       fclose(fp);
> +       CU_ASSERT_PTR_NOT_NULL(cil ? strstr(cil, "(user api_added_u)") : =
NULL);
> +       if (mls) {
> +               CU_ASSERT_PTR_NOT_NULL(
> +                       cil ? strstr(cil, "(userlevel api_added_u (s0 ))"=
) :
> +                             NULL);
> +               CU_ASSERT_PTR_NOT_NULL(
> +                       cil ? strstr(cil,
> +                                    "(userrange api_added_u ((s0 ) (s0 (=
range c0 c23))))") :
> +                             NULL);
> +       }
> +       free(cil);
> +
> +       CU_ASSERT_EQUAL_FATAL(policydb_init(&expanded), 0);
> +       CU_ASSERT_EQUAL(link_modules(NULL, &spdb.p, NULL, 0, 0), 0);
> +       CU_ASSERT_EQUAL(expand_module(NULL, &spdb.p, &expanded, 0, 0), 0)=
;
> +       expanded_user =3D hashtab_search(expanded.p_users.table, uname);
> +       CU_ASSERT_PTR_NOT_NULL(expanded_user);
> +       if (mls && expanded_user) {
> +               CU_ASSERT_NOT_EQUAL(expanded_user->exp_dfltlevel.sens, 0)=
;
> +               CU_ASSERT_NOT_EQUAL(expanded_user->exp_range.level[1].sen=
s, 0);
> +               CU_ASSERT(ebitmap_get_bit(
> +                       &expanded_user->exp_range.level[1].cat, 23));
> +       }
> +
> +       policydb_destroy(&expanded);
> +       policydb_destroy(&spdb.p);
> +}
> diff --git a/libsepol/tests/test-expander-users.h b/libsepol/tests/test-e=
xpander-users.h
> index cb12143c..fdfa1c7d 100644
> --- a/libsepol/tests/test-expander-users.h
> +++ b/libsepol/tests/test-expander-users.h
> @@ -23,5 +23,6 @@
>  #define __TEST_EXPANDER_USER_H__
>
>  void test_expander_user_mapping(void);
> +void test_user_modify_declares_user(void);
>
>  #endif
> diff --git a/libsepol/tests/test-expander.c b/libsepol/tests/test-expande=
r.c
> index 21463acb..546dd148 100644
> --- a/libsepol/tests/test-expander.c
> +++ b/libsepol/tests/test-expander.c
> @@ -342,6 +342,11 @@ int expander_add_tests(CU_pSuite suite)
>                 CU_cleanup_registry();
>                 return CU_get_error();
>         }
> +       if (NULL =3D=3D CU_add_test(suite, "user_modify_declares_user",
> +                               test_user_modify_declares_user)) {
> +               CU_cleanup_registry();
> +               return CU_get_error();
> +       }
>         if (NULL =3D=3D CU_add_test(suite, "expander_alias", test_expande=
r_alias)) {
>                 CU_cleanup_registry();
>                 return CU_get_error();
> --
> 2.56.1
>
