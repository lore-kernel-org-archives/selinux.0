Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528290;
	b=5VkOrPtvXuO/fiTIXfK2G83Lk6bPv9jyFfwycBPU3k989t2F5QnU6qr/z9f3PKYaGH+n
	 0kF3FRoAbVm7SsGXAMWBEppel48lrtdVPff8aszatwpf7puT7uEV7A+CSK4zu20sx547W
	 MOXV45YcA4XVw+KCFE6tG1MdV2LjcEscmXYBfPnp+eSbXe1nRJrJPvSzRVGB3Hz+b3IRo
	 JJspT2WxKYrqZRv+0hq9xMJl8PsATM8oFWO+JMJlE2cdHXnUvh3iVr2A1ZmbvX559Xi4T
	 jOlKriDJlft9ycR0vup+/PnbmCiLOCcHKMOLR0EHU02Ty9kocTW2S5Mt1EqMUAxyZCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aJNj6n7+cqJi067TJW/HlVn2mjF4l4IKUvIGfWsLw7Q=;
	b=qU2DTXn7752M3Sgps4MPZh6KsX4jnbcpXIyVuVIgaSBMC8IwzYq8RFhjW+cWK5WtUy+k
	 Q809ENihEAlTBuk0vPm77ip9NfvvHVP2wB3a1n2ktwoSPKnXLK/bNDvrQlxK9ZDfdE3fK
	 BtboRTKhkWHe6aY2UkML0YMlj6QhKT04/Q3J9jES5swvAFWu7Hto2n9msECjxhGMtdNUz
	 +MN2OzxCxAFNKeAPiO2sM73Bs3lAz1Kk+9PaB2o8a6KgEr42doHEVQ12TrsPBkXNEQ2Bg
	 bNJ7GJFl7hSCV/rDsmZndI5N87fOETBCSd0tQ2zLKMNoxPseOjmOX+yN9BQYe0OJU7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFSQ1mIr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03549606A336
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 17:24:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03549606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kFSQ1mIr
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b0717952so1005706d50.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 09:24:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528289; cv=none;
        d=google.com; s=arc-20260327;
        b=DTLuHtjAp26oU2VKVZICJ7ac3ZPftNF15q+OMEXLKdZzHilQlV5rWGcY/iWVRUvbY+
         8EIDne8e66unxhBvUk3CeIU/NoHhCNonCxludgyUk9aO71XRtcmyP9vO3r4bK2e7PDtR
         GGxIhRUqwFpcFzdwZoiquPtLkxn52eNdD0lr6Fh26jx8+PDVDGw73ss0YFUGS3dyn/ts
         x2nRdQrH55nD+60wWDMT/RGNDC1hW4QaDegaMjRhMGuk8iGayGh3OdaQzdqM9M7pZRxz
         W16TXMCWR2yNW1m41FXunXhaSZIbbmTv00KVVMa/alQqQdgEzUrDV9hEtB/vJOM16iSC
         RGEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJNj6n7+cqJi067TJW/HlVn2mjF4l4IKUvIGfWsLw7Q=;
        fh=5+QJzvROxDCOLyqLZu15Mecc6E6RMVWMDE7QEnHFDSI=;
        b=j2r29PtbjAPcFLVc4Q4zlQb9uYjG17GJT4Q5rB0A+O/dlY3IZdMs22NuInVOEVPSVB
         wCIjRPJ2UWx3mFxonvmhwdj5MUXFceMOUjt9qqkC9V8Q9A+Uh68EHMmPaoSEmoeRZLzc
         wWd/bgwWTft4ND88SxTYf20Gw7UNhxqzJBx2nYLiDawqp4YmEAJffsX8J/zQ9B4zdmW9
         VI73xXQk6AfVQvq9YJVkT4gUdjFlLZWSAzQbHZ1PCiAvMJOCA71xYtlW4RkTmLuNYMif
         pdrVLyjUFkJ0Hepj0QfFU3jyyjfLIbmeFZ4V6t2a7rC+nYQQnZMdaboX/7SOFhoupdnh
         f9nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528289; x=1798133089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJNj6n7+cqJi067TJW/HlVn2mjF4l4IKUvIGfWsLw7Q=;
        b=kFSQ1mIrgrAoVnsNbKkOUzdlxsj4nLKYvSvrkdOahcohlPd90NRF/Jz+nMezr+NFBR
         itt2ecBgO3TC/uB8H09ZrkIDcVVfosqvDebxgCxgeZmQ9Oe/gY0WBf/O3yv3n6YQruZW
         PhhVV1j+OCQvOrGtejYpeQ6l8CGTqo8yCbPu+b1U6iHL5SiBAKQuFF7oNfHNX8eIg6Oy
         24131afVibrv4CAjoDxW9wSHGSvs2Zp5n4t8Mmnx6FG+6aBiHYH4p5JVlT0Xgcpj0MVw
         X32JCW3Ltzeze8CObye+WuPiKpQht/Rbej0espBl68BcIDzu33efoUpOw0bRVvEGJQwU
         CblA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528289; x=1798133089;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJNj6n7+cqJi067TJW/HlVn2mjF4l4IKUvIGfWsLw7Q=;
        b=A587Nu0M0PKw5ae8X3ybtcFkRYduP+waeU1Uwf9N+Xg3X4biHvdwyuG+8ap3jTkzZX
         n25k5al993cDyGIdE0Rn9FKmE2/zBeEO2/K5Kw7JH3nyd8JK/SzmSy1c24dIlFvy+STP
         +UxmxVN4BaUGN8/x30etRXyhw6LsBCGz+DvNqeLUtVv6zs+OZF0HJfnulF8wQhHO21Xo
         tknh7exD2oD7WfZ7ZpfZKsM/ZfbvYhkoh9qfFmJDjbr5PWYAFQJpS4oNKGPmVmVkZ+vU
         qbZpyboWRClj3aiFYrfxz/6jf4cBlnlPfB3PZP5062U3Mi6sjj0iYVtikwIP9yy7lm7T
         eMDw==
X-Gm-Message-State: AB4q+uHXD3whG/ZNaKawsWPAN009M6HRSbq36bzFa4/zHxg4x6RcQSmD
	2MtU0QY9nTs1rgIonMwiR9PDZmrq4BDYJYUnFeJLhofgpV6aHnOMrGLu7Dgotp7Li5HwwA6UsdA
	DO8uZqMVZvReEZh7J9BpP5aspUaPxouGDQ3xf
X-Gm-Gg: AZFdTZegVQ+tyZFyaMllLKis5gCKIrHSsU3OiKrPUmhfg50pKKNl0vmKK7IpGoMfD0n
	w2xolyqD1fpzY8Rp6eq3tfGe9pJEQSWG7H7RgHf7VtLxluIJks4aG5f/p39Yv5MxBNB07H5fh6o
	xTK9oxRJtkonm+xeofypUZ7ennd9tSAi/nJKgSCDC989m7IZvRzQUr7kOHipT6HCkBT45TcxRJx
	XzIgDtxh/kT+HDMYLjNcB+yOjGWu08Vn1kbTdNjm9U/WLis5f3ZkcJv1DalE6XhR7MlfCOegyI5
	eGHmpI6KFmHD/+qcpQ+axIAsWjyXitdR+UDUtWm9ClMGbqos552JOf+SHXVuk0/H4+QfCXFvjWb
	g0Pla7KLwk5i9vOHK78+60eatLB85AyiG1a1kY57NOAZ42C9pwFG9+85G0b8R/0R7rfOH78bAqu
	GGyiwGKyoxyglti4EzZwfZENcrR/mi3LcPCue/AH/o3eBG3YRRX5To+BqjndYm942tAKEzBwoya
	SZ9Ho9q0W0tEmKkcjdvyXMokF5t7Q==
X-Received: by 2002:a05:690e:4088:b0:680:b7c8:2060 with SMTP id
 956f58d0204a3-680bd376022mr781540d50.2.1797528288677; Thu, 17 Dec 2026
 09:24:48 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225507.837605-1-jjanasek@redhat.com> <20261216225507.837605-6-jjanasek@redhat.com>
In-Reply-To: <20261216225507.837605-6-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 12:24:37 -0500
X-Gm-Features: Aa3M54oxGbkuicuIj1vr5hXmMGo_s_bclyt5rq69-7Zwv0-z94vJBU9KB5jUWYI
Message-ID: <CAEjxPJ5CTTx6GZd7GtU5_TA2P6QUYg9+cxgamgHa9EA7OJ5V2A@mail.gmail.com>
Subject: Re: [PATCH userspace 5/5] libsepol: check for a class value that no
 class uses
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> policydb_validate() accepts a class value that no class uses, and a
> policy read with such a gap has no class datum for the value.
> sepol_compute_av() and its variants,
> sepol_validate_transition_reason_buffer() and sepol_string_to_av_perm()
> checked the class value against the number of classes and then used
> the class's datum, so they crashed for such a value.
> sepol_kernel_policydb_to_conf() wrote "class (null)" for it.
>
> Reject the value in the three functions, as an out-of-range one, and
> leave it out of the policy.conf.
>
> Add a test: with a class made unused the way a policy with a gap reads
> back, the three functions fail and the policy.conf has no "(null)".
>
> Signed-off-by: Jan Janasek <jjanasek@redhat.com>
> ---

> diff --git a/libsepol/src/services.c b/libsepol/src/services.c
> index fdd84078..4057751d 100644
> --- a/libsepol/src/services.c
> +++ b/libsepol/src/services.c
> @@ -1234,6 +1242,10 @@ int sepol_string_to_av_perm(sepol_security_class_t=
 tclass,
>                 return -EINVAL;
>         }
>         tclass_datum =3D policydb->class_val_to_struct[tclass - 1];
> +       if (!tclass_datum) {
> +               ERR(NULL, "unrecognized class %d", tclass);
> +               return -EINVAL;
> +       }

The check is after indexing the array. Passing a truncated version of
the same MLS binary to sepol_policydb_read() returned -1 with two
classes and no class_val_to_struct array. After sepol_set_policydb(),
sepol_string_to_av_perm(1, "PERM1", &av) and the transition-reason
call both segfaulted in separate runs. On a successfully read binary
with a real CLASS2 gap, the permission lookup returned -EINVAL as
intended. Please check that the array exists before indexing it at all
three changed service lookups, as 4/5 does for the formatter. This is
a pre-existing failed read path, not a crash on a valid class gap.


> diff --git a/libsepol/tests/test-names.c b/libsepol/tests/test-names.c
> index 88ea7f01..955f2b11 100644
> --- a/libsepol/tests/test-names.c
> +++ b/libsepol/tests/test-names.c
> @@ -271,6 +274,67 @@ static void test_names_av_to_string(void)
>         free(s);
>  }
>
> +/*
> + * A class value that no class uses, as a policy file with a gap in its =
class
> + * values reads back: the access and transition checks reject the value =
and
> + * the policy.conf writer leaves it out.
> + */
> +static void test_names_unused_class(void)
> +{
> +       policydb_t *p =3D &kern->p;
> +       class_datum_t *c =3D hashtab_search(p->p_classes.table, "CLASS2")=
;
> +       const char *ctx =3D mls ? "USER1:ROLE1:TYPE1:s0" : "USER1:ROLE1:T=
YPE1";
> +       sepol_security_id_t sid;
> +       sepol_security_class_t cls;
> +       struct sepol_av_decision avd;
> +       sepol_access_vector_t av;
> +       char *name, *reason =3D NULL, *conf =3D NULL;
> +       size_t conf_len =3D 0;
> +       sidtab_t sidtab;
> +       FILE *f;
> +
> +       CU_ASSERT_PTR_NOT_NULL_FATAL(c);
> +       cls =3D c->s.value;
> +
> +       CU_ASSERT_EQUAL_FATAL(sepol_sidtab_init(&sidtab), 0);
> +       sepol_set_sidtab(&sidtab);
> +       sepol_set_policydb(p);
> +       CU_ASSERT_EQUAL_FATAL(sepol_context_to_sid(ctx, strlen(ctx) + 1, =
&sid),
> +                             0);

The test publishes a stack SID table and a suite-owned policydb to the
process-global services. After running this one CUnit test (15/15
assertions passed) and its cleanup, a subsequent
sepol_string_to_security_class("CLASS1", &cls) produced an ASan heap
use-after-free in services.c. Please isolate the global-service
portion in a child process or restore valid service state on all
exits, including fatal assertions. This is test isolation, not a
production UAF from 5/5.
