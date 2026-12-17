Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515268;
	b=ObrGPrn6Wp2M8opNrJUysqRVa8gvFTzcmjlkY88Brvu+6bSoaU7fo/sDIHPOjtcBoLQ4
	 r8qkpC85/TZUsdoUqk5fh87U61HAGBikUuO3VHhaX7kE4ZN8YVb789xUuK6+8v0FJjOpT
	 xkHrdg0Tz0LqUzWtZZ7P5rsuet3oUSbFwUAbo0huh5tlGMl7Foj+YlIUXiyp+L5xexnKp
	 xN56wbrtEaeMnEqEEcDk6Xy81m4YGXsS+yVzX/AweKf6RgOUp1K5Dfz6FOR1dFkWZsbV1
	 Sqi+1sk7PsQtHP1jPiW1NNRGybUCeV2poo0r2FFngRpahB8cwRDO0t/846R6zvlwpaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=0pYFCXir3iGSIP1e9eTbvMsz7jjRp3q4j9bXrNPrCAo=;
	b=ta3ADejHJEfcQgpJpMrss4ZxeRgOCO3TBfA6CVjFLCYKz6xke3xH49I6vnW+TahYjaQk
	 lhgQhynnUdIeDYvbWdmVGQ33hbq28IX7CqXxol1hJ7zfhVVJtEsqhu+BzX2EezEx7+mP/
	 VMaR3V9E2XK+quroFeamofTVL+ppGrMUNbSNd2muAo/lEQmNENdAPwWhQcc/XTtssDw4w
	 XtyxN6bLY85yIlAAARiWvuRSbgi+ZpucgCvcum4JSAB1JacPcAvK2MxJoF3I80vZsFYUx
	 2ahVD+U23W0ZTjAiTXgUxKsQe3Qh8caUz8qyxEr6hUPr1jBcgou6PSWKd+4rRlBphEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eR52WRDJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E40606A31D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eR52WRDJ
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b7d0db49c8so6648747b3.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 05:47:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515267; cv=none;
        d=google.com; s=arc-20260327;
        b=n9rjXEJNPqGuLBMtzyf4WPPNVTbAI5rz2y/nS+NO2IyYYXos3HyNw1YeuO+bzqwaWW
         wTj9WcJKXN1SrctOGtLHHwrLLu6kDOZ4zmegb/oxNq9HFBDQ6MAl/MplrpWqjAVrQJcH
         JSfhqVlFC3cBDJxqPbK2JUR3hv9mFW5RGcrbnu8bWn6CSJZnoRMlAl9IJmjedffmVrST
         10/MVF+ozKc77LOtIlEmUxD0kxu3mcs6r6zlKHgKvyrmbkpLIVkEgaNxmG1n2hxGwZiC
         JLOcPLi3w9aKK5MeGycpF84T5WEIiyzGH/OXQVEDc3qaDguF6b+ANWEJNaaxNRT9ZEiV
         jMmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0pYFCXir3iGSIP1e9eTbvMsz7jjRp3q4j9bXrNPrCAo=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=BwxRbxQ5L6WRaL/PdjAqgiNc72Oho7gNcDzbqUGN4HSrnpmat1k/hImsnfKC9kRBWr
         YZ7n2yE8e8tQDkfpGN8HEJhqDB7Ot6dNMBr6CWvLTIIsCe81+VtLIDLemN60mtcp6LeH
         OpKAOpWpeo+gbgkL4qLWNZv7/xzbUGPmYJUG05FvIw5wMqU4UNg3Mj2aRUDQCVttaQeO
         00AIWn7Fh4EAPB3x5xEVKw995ihUMUJfdpmOp7QDLoqx3sExi5x+Re4a79c7YwSds6kX
         IFLudqFZKTkf+kEe07/A6yuADt95foy7p6WYh/DHDw5pzPr1QuwCuK39HF4fPU8ooKqW
         Dirw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797515267; x=1798120067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0pYFCXir3iGSIP1e9eTbvMsz7jjRp3q4j9bXrNPrCAo=;
        b=eR52WRDJMYRSsdLER2S6U/2YpQNkmOhw0aNfF+/Ryy4UmdK4pZDP3XjqS1Eq3nReGK
         CSZmsbc43+ca0vn1qyFB03zSqQZ5h+Gv7cROAIA8adSqyaJ5eAQAM5nPeXoQBMweMgDW
         sVwk8TppuwXSFfMF47uXAA1+oxO5aQ/ULjKiNN64Uf/wRkPATx5tru8j+FMzAdcwol5m
         v6Fq2egFb9Yv/IOBl315QX/c/i9Np6rp6j8RJO4ZgO4NxzQHoyEj3wQPApXrLYydexV8
         WC+9ieO5JMlyVQKH8SMOVOxgYrczRFOrz3a6nJKTHZRc3VnMv5n9p6Uy08Exq+2y4W/v
         mGpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515267; x=1798120067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0pYFCXir3iGSIP1e9eTbvMsz7jjRp3q4j9bXrNPrCAo=;
        b=0AYhkA2+VBSIvkVHLe7LfOGwrXjdn2yh7KfurqFi5Pi7e4Su0N/fZxAEmiAgBln62u
         susIzMXx9FDkoyUUrHHeTefLC3UrJaQ5xHpbPXPZ/tBa01VtoZ0TtkNLI4HYSRXIijJp
         TFzPROo9IlStM6Tn1v1IS0s3R0dPA40x1TtG8tNmyKeFz7vxFgeV9HbeZyIUCy9zzLHD
         GDahoDX+rIeAE4K5CCZMmLcWuMH3IIhEuxTXG64LZtp00PpjENFg8goh11lUQKx5e79D
         jQ2A9nnJOKFceaMioLuHER9x/vyBuKO1atwDbfBiULqOZhm9B8V6YfOT8iL2Wcx3CErC
         ejGw==
X-Gm-Message-State: AB4q+uHENBbpPtbgVfc46WKhioTxeOEn6JRRxQL6xIIYklMlNhKeeVlf
	1t3EolbpYKL5KuoJ8uASePjIgFopGQTTfvhPtm/0Y1LVs6VvwoofLlm0AAwRVq/IfBhiD/jEPEY
	FA8nvHVEvXvY8DVJetYsmxXzyjzciqjQ=
X-Gm-Gg: AZFdTZeN1zDDUGefBxYBys+pgCbN83mgSEIYuv2nH/mj8evXs7pYuJQ7vUDtEh7b0iU
	OviIofTtAfQBn7CxKfkt+xmHc3qyNTiDLDynMh04GTJPsIj4TkzeWbX+G+6oMAeIAjmUk9do+Iu
	7t5hlAsjMbWMxbab/mAvmWCuGvX9AoEMy+uaeaamUs8p7by3e4xn8wgqURKic1IKxBGdFIOqNDf
	ajZniLQEEw0v3a3KQmVLaRpJd0uMHF4Kjvsebh7jQ7VOZruypVCrFGVSZxB4n4YQMD6oXfUtFvL
	FxCMpx4J/USMSebhdOUKUgufgovt3xsWM2GHYkP2sdv+a1wcxhoyTEz1Kv7F5ISrq45ZxWMzbbc
	eHtHqUjurw5e2TdE56YsyDBsMrYqc9VEelnF9qR0IotKlBB8QvHdtXQ/TsdxWUbf8+C6kHKcHpH
	11D9cfH9dbabJN6is4qxC0TF67O9vkXNgdgKcezDMFaIJ9AK62Ip68FoSHlZtnj5m26V30t2T1E
	99cTKDp
X-Received: by 2002:a05:690c:4b88:b0:8b7:ae31:1dc8 with SMTP id
 00721157ae682-8b7d89a9348mr4480797b3.18.1797515266887; Thu, 17 Dec 2026
 05:47:46 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216225507.837605-1-jjanasek@redhat.com>
In-Reply-To: <20261216225507.837605-1-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 08:47:35 -0500
X-Gm-Features: Aa3M54q5VVBWYiCPkrDgbZyehzC25nolAQ8PGlBLuvue9eW3VrGu5kNwmVVC18k
Message-ID: <CAEjxPJ4s9Ua+5a3+GWuKPv3LYrskFryqgjabqKkgojrxks=ong@mail.gmail.com>
Subject: Re: [PATCH userspace 0/5] libsepol: fail instead of crashing on
 missing names
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org, "Christopher J . PeBenito" <pebenito@ieee.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:55=E2=80=AFPM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Hi all,
>
> Fixes to existing libsepol functions that came up in review of the
> introspection RFC, sent separately as asked for changes to existing
> code. They apply on top of "[PATCH userspace v4 0/3] libsepol:
> sepol_user_modify() fixes", and RFC v6 applies on top of them.

Sorry, I need the userspace v4 1/3 re-done and the others re-spun on
top, then I can get to these.

>
> 1: context_to_string() and context_to_record() check the name indexes
>    and the user, role, type, sensitivity and category names before
>    formatting a context. A policy read from a file always has those
>    names, but on a policydb changed or partly built in memory
>    sepol_port_iterate() and the other record functions for labeling
>    statements crashed.
> 2: user_to_record() and bool_to_record() check theirs too.
>    sepol_bool_iterate() crashed on a boolean value that no boolean
>    uses, which a policy file can have.
> 3: sepol_user_iterate() and sepol_bool_iterate() skip such unused
>    values instead of failing, and sepol_user_count() and
>    sepol_bool_count() count only the users and booleans there are.
> 4: sepol_av_to_string() checks the class value.
> 5: sepol_compute_av() and its variants,
>    sepol_validate_transition_reason_buffer() and
>    sepol_string_to_av_perm() crashed on a class value that no class
>    uses, and sepol_kernel_policydb_to_conf() wrote "class (null)".
>
> Each patch has a test that fails without it (for 1, 2, 4 and 5 it
> crashes). Every patch builds and passes the libsepol tests and make
> check-format, and the series is clean under ASan/UBSan.
>
> Thanks,
> Jan
>
> Jan Janasek (5):
>   libsepol: fail instead of crashing on a missing name in a context
>   libsepol: fail instead of crashing on a missing user, role or boolean
>     name
>   libsepol: skip unused values when iterating users and booleans
>   libsepol: check the class in sepol_av_to_string()
>   libsepol: check for a class value that no class uses
>
>  libsepol/src/booleans.c                       |  37 +-
>  libsepol/src/context.c                        |  45 +++
>  libsepol/src/kernel_to_conf.c                 |   3 +
>  libsepol/src/mls.c                            |  14 +-
>  libsepol/src/mls.h                            |   9 +
>  libsepol/src/private.h                        |  37 ++
>  libsepol/src/services.c                       |  12 +
>  libsepol/src/users.c                          |  45 ++-
>  libsepol/src/util.c                           |  18 +-
>  libsepol/tests/libsepol-tests.c               |   2 +
>  libsepol/tests/policies/test-names/names.conf |  42 +++
>  libsepol/tests/test-names.c                   | 354 ++++++++++++++++++
>  libsepol/tests/test-names.h                   |  10 +
>  13 files changed, 605 insertions(+), 23 deletions(-)
>  create mode 100644 libsepol/tests/policies/test-names/names.conf
>  create mode 100644 libsepol/tests/test-names.c
>  create mode 100644 libsepol/tests/test-names.h
>
> --
> 2.56.1
>
