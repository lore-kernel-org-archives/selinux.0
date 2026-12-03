Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317709;
	b=E5zg9lGjVZCk+sjhbONlfEPH2JZ3HsGLJkQt+CN+pKidCCEiwLhDyK9xethtgbHBu4SG
	 gjTRtSjilQi/clP/ANPeusB51ChSdz+0FUFhD/oV7HNc4BKxh/5rMLWgjy6SkfVUEznZd
	 dxG9SV12ZSdgHRNDJnwvhiVXz77yX8ckDqIvnGQU9A7Ek68T/2NIBMv6p93Y/Qt9FfOOL
	 C3dSFoxkaGsIHVaNLfCLjGHpkSBCICSnMSwpLZtMbyADH+5FsQYCBsXa6J50S/1gLSm2M
	 pc+x+Yrb1v+7Gc+fq+LvVNLSqxH3wHzRc1WZQJ/SmR4pYFpCxHIVMTAoX0gQ4n+8h7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mjiMHeVFyuEiXzsDWHgdYH3f+093YdUN/hw3wCRtoNU=;
	b=5V253hMqiWu0SS2cecnN50JadnXQvq36L970uCzUJxl68wZZba8SqON6CDGitf35zCp4
	 DJPjA+Ai5g/H1sQbxXHJd4VsjH/t8fPcStxcinXMkEBRCBlfmIMOIzBCpvAtvfpIzjr6D
	 /Q7BVPIbDi0d1DVA9Ao+rsN+gP9opikjHwdO9aEhJ495zcHPR/hmytyhEwL3oXBtzT3mj
	 5988uIn4wPn7DzthDkm+GtiwF0S3bye2OAal4Vk5HWcxjXqsqMuNdw0JInst16xTjo1sP
	 aisjsqKqFDROCWmJJHWHzcrMYUcbekqeuI2q0iqNRIA9KY03Mft278R0T1Q8Z/ASVdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZUo2cFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6969B606A330
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 17:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6969B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZUo2cFw
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67df3b1ca06so16187215d50.2
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 09:08:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317708; cv=none;
        d=google.com; s=arc-20260327;
        b=pHZceqptOgkONBayWIxAMDguE8v/G2RJPdvXJeYD/69XGgqHxjMdUt25sboPQMZeOc
         IUjAnmAJyJ4iypV2r3Nj/lA0hR4M94e565XRXhY4dqGWnvrZMW0AWVIvaHi8RvUmb3T8
         1G4+37PxpY3dABVZf1arajIpaytXBur8RDjawY751/DvY6zyn4AsskGJyCWIkdn7Jzjs
         8q3N8RUtgsKhj6YOVW1wouSvAafVIhKgsqlNZdS31ZmZsCiSIWkXSc/hHzAlRiz/RVpU
         +ChuuVuhCXY1uMMM78zuTdi3MIUcNxe3C2hgNDItWSD1rqfFoC3vG3/CrpF9rc4ImnKR
         aErw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mjiMHeVFyuEiXzsDWHgdYH3f+093YdUN/hw3wCRtoNU=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=MqBYea3KFCJUSTalKFlvBagFC8V9xhup6/MlAeiDjmMV+Z8NqYS6AyBxMBWS3x8WEu
         nA3aoKR7qPrjExZmtuSxMzBnFggex4bwV35g+2Oh9RQ+54T5uNKRj0gjO/OtzJsgVtSo
         gvC1JhmYBscNHDURGLiAcsCFwkOWdv2rqvemXN5A0BJ/7r1pIr17LhG/BlT1s7qrzq5s
         KdGkCsvxYpr9vEEFsQ4rzE+vdNEzlBfMxs1AR/GH/ecu6KmZ5T0e2n39EPBQNofrzd1G
         sB/BGFRJ0Ab2+lN1v6Nk4fre20/mQfgxMRv1JLt7zQJ6c2cY+hr9W+/bVaIofyBzGTa0
         m/kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317708; x=1796922508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mjiMHeVFyuEiXzsDWHgdYH3f+093YdUN/hw3wCRtoNU=;
        b=vZUo2cFwU6uC3iK1xhm4PWsYyPr5m6omEfnYlLifjLkFNyET/PyfO5akq8mEo6a2d4
         Syjr8JpCHyhxWEVxtWeYx9jYReGN15gZRdpJgXznEVUItSTmG+GM0RKfBlHVvTpriItk
         X+TTQ969nmuNkAlkICn/KR5Ba6O7Z3/s5TK+RNnCp72LlTA4k64z17mAOmxSCEcdnZ/I
         kcLWfNjMtS7kipdCj0G1aWvu1HOn58eGh2/4zEie1J5aDFPeDlkTX7GKWUjHTabzCV8I
         hx/5lSzA3ihLHdDTU74HhcznpQ0Ba3vjULAUhFOA6o162QTUZBJee87l8m2slXGEofLr
         192g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317708; x=1796922508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mjiMHeVFyuEiXzsDWHgdYH3f+093YdUN/hw3wCRtoNU=;
        b=L+VCNWPFENCO0jpbhFkiTnTr0KrvmssnngytzifslaCZoHxGDi8F183qAsjR5ryiUQ
         R+8STox/1q5GBrgmnTwVTiW9F20MWtAhhWCLTAr6rj9hmjNi7CTwtPA0xNCoWGcTYPZa
         Np1p+HksAiA+3IgbS8+DoHq4n3b27ckYbJN8enmi8DxmROaD5k4VToTEzEWdQpkEAprU
         Mr+s9dufA1mEgZkB3ytKuRQ+vADk2dFqHLeX+vXqCfig4KTWBsT+4OtkVlum3zh1jwxr
         ol5zpqMmxKaN0Fip5Ikj+opWWjVToRKGspxyutOfCWaBlabdbl1wpV+UyBAB/0Dp9Bd3
         /plg==
X-Gm-Message-State: APuU4Z8ldwg0KJtOx20nsJuzXJ6yyHFzTnnv+P7X41wMQeLGanaTiHlF
	qQz/r+Z2O3abNGeS75gqm8MAhHyij7Gm/ymUxcOHSYswDK1lXxfubiMvsx3b1BU3ase8JUJittr
	Uc/2YgPCv/wJT38otfeP4f3X8TqfENCY08NnL
X-Gm-Gg: AZFdTZdor39hmDlSDX1B+w1pJFqjkL09Pme44W9udu2G/KsP3/4kp4fl/UNSoEJwE1J
	HQp02lbXO9V5I15IhtMb7RxSSM+okGGgL/mUje359S0qgIgjHRi8urXsXtHE0Sd/svE/ZpH9MIL
	ntDQa4iGjpfOfDujQe/rUCDykXiJZk3VoCJN9KXfALw0ZoJ0m5omGdjMI5artxwOYsxUC4CBBaZ
	Thh6/0uD3McdUdqBF9Thpq6PV8a6ISx79ZFafPUrk3m4ceiCBeiL2G3m1iZN7E1kjtdBcZVsY3z
	A0McY2fiu9ab3vLRBWHqFwk336WTxRMgmurJ3B7wsuUETDS5r4jYKSOZu+zpH0AuIym/g0CudOi
	UI5jHapR26SJ4lMxD7Y77CDPcvrYCuuJHTHX4APWmM0OPmOD2UTVXV7LUCok68iAE4RuKs/zLUW
	Mn1iHhwyZ/W/0szbHyoRO6SbMi+4zaSbv35NHj9sSpOQi0PfLOuULKNfrH4Ig=
X-Received: by 2002:a05:690e:144f:b0:67d:afae:b05f with SMTP id
 956f58d0204a3-67df43d094fmr21046944d50.22.1796317708442; Thu, 03 Dec 2026
 09:08:28 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201090207.86304-1-jjanasek@redhat.com>
In-Reply-To: <20261201090207.86304-1-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 3 Dec 2026 12:08:17 -0500
X-Gm-Features: Aa3M54qlMSzd4pS7i8X77rC8ubi9uJ5n9RQCKdtHC9y01gV1L0dQX7qT_lB2JWc
Message-ID: <CAEjxPJ4p-p5arPJ4Ems+sE17L3zXf--B_QDX0OVTm3G3_Gg74g@mail.gmail.com>
Subject: Re: [PATCH userspace] libsepol: register users created via public API
 in module scope
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 4:02=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> wr=
ote:
>
> sepol_user_modify() inserted new users into p_users but never created a
> matching scope_datum in scope[SYM_USERS]. Without that entry,
> is_id_enabled() treats the user as undeclared, so a later
> expand_module()/link_modules() pass silently drops it.
>
> Mirror the bookkeeping already done by symtab_insert() in policydb.c:
> prepare a SCOPE_DECL scope_datum with the global avrule declaration id
> before committing the user, then insert it immediately after commit
> and before role_set_expand().
>
> Also use cname (not the consumed name pointer) in the error path log,
> and document the partial-state failure modes on sepol_user_modify()
> (missing scope after commit OOM, or missing expanded role cache if
> role_set_expand() fails).
>
> Add a regression test that adds a user via sepol_user_modify(), checks
> the scope entry (SCOPE_DECL, decl_ids[0]), then link+expand and asserts
> the user survives.
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---
>  libsepol/include/sepol/users.h       | 11 +++-
>  libsepol/src/users.c                 | 50 ++++++++++++++++++-
>  libsepol/tests/test-expander-users.c | 75 ++++++++++++++++++++++++----
>  libsepol/tests/test-expander-users.h |  1 +
>  libsepol/tests/test-expander.c       |  5 ++
>  5 files changed, 131 insertions(+), 11 deletions(-)
>
> diff --git a/libsepol/include/sepol/users.h b/libsepol/include/sepol/user=
s.h
> index d1c7c5ff..4a863380 100644
> --- a/libsepol/include/sepol/users.h
> +++ b/libsepol/include/sepol/users.h
> diff --git a/libsepol/src/users.c b/libsepol/src/users.c
> index bd257dcd..00bf079d 100644
> --- a/libsepol/src/users.c
> +++ b/libsepol/src/users.c
> @@ -259,6 +289,19 @@ int sepol_user_modify(sepol_handle_t *handle, sepol_=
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
> +                * User is committed; register scope. OOM here leaves the=
 user
> +                * in p_users without a scope_datum (memory-safe but
> +                * inconsistent); see users.h.
> +                */
> +               if (hashtab_insert(policydb->scope[SYM_USERS].table, scop=
e_key,
> +                                  scope_datum) < 0)
> +                       goto omem;

Although you do document the inconsistency, the consequence is that if
this insert fails and the caller retries the identical call on the
same policydb, we will end up with a missing scope entry, preventing
serialization of the base and dropping the user on expand. Recommend
rolling back the incomplete insertion or repair the scope on retry so
that a successful retry produces a usable user record.

> diff --git a/libsepol/tests/test-expander-users.c b/libsepol/tests/test-e=
xpander-users.c
> index f273db47..8dab5e70 100644
> --- a/libsepol/tests/test-expander-users.c
> +++ b/libsepol/tests/test-expander-users.c
> @@ -75,3 +78,57 @@ void test_expander_user_mapping(void)
>
>         check_user_roles(&user_expanded, "user_check_1", roles1, 2);
>  }
> +
> +void test_user_modify_registers_scope(void)
> +{
> +       sepol_policydb_t spdb;
> +       policydb_t expanded;
> +       sepol_user_t *user =3D NULL;
> +       sepol_user_key_t *key =3D NULL;
> +       scope_datum_t *scope;
> +       const char *roles[] =3D { "user_r" };
> +       const char *uname =3D "api_added_u";
> +       uint32_t expect_decl =3D 1;
> +
> +       memset(&spdb, 0, sizeof(spdb));
> +       CU_ASSERT_EQUAL_FATAL(test_load_policy(&spdb.p, POLICY_BASE, mls,
> +                                              "test-expander",
> +                                              "user-base.conf"),
> +                             0);
> +
> +       if (spdb.p.global && spdb.p.global->branch_list)
> +               expect_decl =3D spdb.p.global->branch_list->decl_id;
> +
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_create(NULL, &user), 0);
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_set_name(NULL, user, uname), 0);
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_set_roles(NULL, user, roles, 1),=
 0);
> +       if (mls) {
> +               CU_ASSERT_EQUAL_FATAL(
> +                       sepol_user_set_mlslevel(NULL, user, "s0"), 0);
> +               CU_ASSERT_EQUAL_FATAL(
> +                       sepol_user_set_mlsrange(NULL, user, "s0"), 0);
> +       }
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_key_create(NULL, uname, &key), 0=
);
> +       CU_ASSERT_EQUAL_FATAL(sepol_user_modify(NULL, &spdb, key, user), =
0);
> +
> +       scope =3D hashtab_search(spdb.p.scope[SYM_USERS].table, uname);
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(scope);
> +       CU_ASSERT_EQUAL(scope->scope, SCOPE_DECL);
> +       CU_ASSERT_EQUAL(scope->decl_ids_len, 1);
> +       CU_ASSERT_EQUAL(scope->decl_ids[0], expect_decl);
> +
> +       CU_ASSERT_PTR_NOT_NULL(
> +               hashtab_search(spdb.p.p_users.table, uname));
> +
> +       CU_ASSERT_EQUAL_FATAL(policydb_init(&expanded), 0);
> +       CU_ASSERT_EQUAL_FATAL(link_modules(NULL, &spdb.p, NULL, 0, 0), 0)=
;
> +       CU_ASSERT_EQUAL_FATAL(expand_module(NULL, &spdb.p, &expanded, 0, =
0),
> +                             0);
> +       CU_ASSERT_PTR_NOT_NULL(
> +               hashtab_search(expanded.p_users.table, uname));

This checks the name, not the MLS data. With default s0:c0 and range
s0:c0-s0:c0.c3, modify, link, and expand all returned success, but the
expanded user's default, low, and high sensitivities were all zero and
the default lost c0. sepol_policydb_to_image() rejected both the
modified MLS base and the expanded output; the input serlalized fine.
users.c sets exp_dftlevel/exp_range, while user_copy_callback() in
expand.c read the semantic dftlevel/range. Please populate those
source-format fields and test the expanded values and image round
trip.
