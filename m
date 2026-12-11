Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008597;
	b=jgwoj8coS4PgbIaYY1GcNOx8sozPUNI0wXe2yDeOhKkkFEPR5hISh00bDVBkBVdwSTez
	 yB9aI4TfR7IJ7wU3mtLppQaLZ3KFk+ECgfs4PCHRy6d11TOuHNspii6lAJdbbjE7YWefW
	 mqlcpBnsjaqcCDbLiI1sLD7Qua1xcUlm3lH4o4QlTu6CC+XRaqrMXufes5SMc64a+k8Ji
	 Qk/1i4SvX55Cxb3Et4LcKNVd8ryF9uDkScASkivVhUWvksHfNVPOSelbB4PwhqeW4UJFo
	 mlWVj0Dez9sSbYRA10kUDBtXkemoK9+YJlROSZj+pVP93/Rb9QGMurX5OVU9i217JuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=TcuEq8GyDCQDK+FS9OX0NjGFByMLRJ3oSxL4zuMF2BI=;
	b=WvCMb8nURKJbm2lanfHH4Ug1l5gZmnRPz7hAvibrjtVU2kTyE2JuhYZroEk6qyLuUza5
	 hgkDy/P7/rF+iW3IPmqHkJuaBwHdACbgn15QGMlAUkfoOj0gBKcMw8yZUz04N1792C9AE
	 qWd1YAGtjI2VTMytkwzchYEll2/InmuJQZasTyGWFuyBATeEg3N8RSxX21Ih2nCOeQ/ba
	 O50ULe26XCK8VoE2Gt+k0Nygk89d0QvBwGLOkGTJ27xylIlihIiU6btBLlI5D43CxR2gT
	 /9yW14uRBMz/3uwtBAwc0euRDs739OiKevZBiFM9dz5olTC0cq/qdD1RMLPTYyVhFDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz4z3qw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BFC7606A31A
	for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 17:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BFC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz4z3qw
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db5e13b0cso1171860d50.3
        for <selinux@vger.kernel.org>; Fri, 11 Dec 2026 09:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797008596; cv=none;
        d=google.com; s=arc-20260327;
        b=C3L4EG1DD0/x6VMhcUE3rm/MPwyNwDZuyXk1jCtkGr0YxYVtHGJ3LcPAh9Clh5tS/7
         UZm0xHp0bw3CM2N3nE5WJRao59ci6EYnaBh2qNjBRK3FMHLh+xbf16yadjFOuU/rUFi5
         /lRLVYj/ueeXdZA+kqjAbFvnHwPLGrQ/XwNLqOKAtCRgnravxxV38lkvK8+KVwM7wj0l
         ONrJHDfnsc7vqUYBrSa6nWSO2uRb0cSYreLgrBxeS9Ko0bHDECmi0OdHZAOQGMcIJmQb
         luMlDnojTse46LjnEevRqDu+fhYfJbEnV/BA9yRgsK+5ODG732AHHN4sV45SU4VOFcdT
         laZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TcuEq8GyDCQDK+FS9OX0NjGFByMLRJ3oSxL4zuMF2BI=;
        fh=9TX/2lb/JaRxmHjXV2NLj47IM5V1gooFbjmurRAvFLg=;
        b=EiZCiDGmwKhRQFL7hBQfV0yk4CkdJ1D84EIFpThFoE9PGyZpM8yTvNra44jpN0DUDT
         nN/OmhtNwG8kiu1y/zKf6K5bfzfJOWJYcPe6D+6YSDLIvVPuv9WRpoG9sLyxtjovQlgR
         h9FKcjPlHDQjSAcAmF16B2KLRS0h9k2N40iIFEcyTIhcak2hdDkU0OET0DEpQ4z50lK4
         F7Sc9y7SDGOi3qicT4IRu9L4zH+NoHXGraz5Q+T7ZwrjAKktRoHxnR7R7QvR60Z7bFjv
         MLWjVDEzb+GNtmMayVH24Kkl9z7eYsyZUfmYLmfSILE3QcrB2BKQXJpGLawsqhw+BoQD
         DEtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008596; x=1797613396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TcuEq8GyDCQDK+FS9OX0NjGFByMLRJ3oSxL4zuMF2BI=;
        b=kxz4z3qwgt/mzkRsJynpfWaxZ2F6JHdvrH6w6XHOfjqqmt0dMrAJjDJ0EipYnJ+VmK
         iqCTzweiuBjzxgF3WrC0NGJwI97cc4CqzCFbly9v6CtRcOMT/B/gqURfd12xmDclPHYy
         AXZidfzVjaZIUPGmOgHfCTXhgC112F84VFASN1If2v3uLjgpGKD6GAPrvY8gU4+4CnHV
         MoA1kC/2NqHuO3HoV+JFSOc3K0P8ZbEnIw7gJf+UavaAhcjk8i7dlyPOJVuQbAf/vflQ
         PB0IzbWg0p8AcdZ3ycpvqjXxWujt93/5RTZUMhCKWJg0EUNR1TzK1IwlR4+WfCK0OtxG
         drRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008596; x=1797613396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TcuEq8GyDCQDK+FS9OX0NjGFByMLRJ3oSxL4zuMF2BI=;
        b=cTIyiX6zOE/EBeoX0QyeUYC3sC37+8ljp2waDL2gi1aLBx+S2mB2oKIsps3r3Qa/AD
         2GqopMtpaJ+erqR8zTdWqWlwoTxGBe7MXFyHGCVXwlUhkJ60H3kQaDcAd3UlMaTiI7UK
         FHsRhBzS+TAWH9uKiIV9SUR+Spbz/ib8AvyCUTyAluVNmDnZ/GDzApnInrzItZm7RC2o
         ttfmZmDoao1YnqEelYaIba/C7RRhAuFljOGp1PMQPKc9d/M+qqgg3WeiQO2u/5cYhll9
         fVqp0tHXDN0CjWS/qDMuzsZE1KB/+e0Wu6Dkn7m2uaWzmKxyjP0DDfg6Su5c+FOCB1Si
         IaeA==
X-Gm-Message-State: AB4q+uFIqQ7d1JoM+ab+0WRKan3osTY7sYg9ye4rqlddzrPwv2US5Ufa
	oNtL1T30+HB8N+1AI7JAhF2DA/wO3iWyd2No613lDyvzBkgvWtfMCSeSWEyjumCJoQK0oyIWX5P
	geDe/YUYk8kbnpiMbXAPV6fcucGXx5wA=
X-Gm-Gg: AZFdTZdbdhQhNTKPF/LoS8knbsGt014QPBQIlpePWLBHzMoZJSJfDT53GMBiCF+Teci
	IDj/wQDGMP0gCTAYxPi0lKrNreIzWhabSwjK2sFU9LF7qN0lNwXM9wfjRBjPV9MZKq6upmaUCG+
	z4cN932BsGPGQSgMUfpPuQvCBn/x5AdVpiU2UZQBrnp5vXLwkCwEKl5TkuQRQQnEF+oAYLQ9Oti
	6E9emNKXxLEdWj6HvMX2Ty7qMwWg2hpqXGEP1FENh2Uo5UwPT68Ij+QW19041j90ENcgpB9Yhr1
	73rWxw2R4y+d9sMkNhMJcygn6zd5sbEXJxvsG9X+P83M+azDHbYQ5VVN/cl9bd+Cn/hjzpM+7PL
	gO5N20+Sqs3FkOW7w/8G4QhHt9kUD5MyWwa9gvN9qA6ny7vR+s2EVIeN1E253djJNKFOaOkKFAJ
	1n6dGps6X1Pu5gOi526l/A9I/0reSd3/9lS5Lu4VHn5UHyOdTVY9en2xnhv6GxpL+MW3H6JfgDG
	rlUA6Ki
X-Received: by 2002:a05:690e:1207:b0:680:1732:22f7 with SMTP id
 956f58d0204a3-6804fee0771mr1707369d50.6.1797008596221; Fri, 11 Dec 2026
 09:03:16 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135105.905254-1-jjanasek@redhat.com>
In-Reply-To: <20261211135105.905254-1-jjanasek@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 11 Dec 2026 12:03:05 -0500
X-Gm-Features: Aa3M54pTqVUBwy9w_uF69HsX-vsr1S5DevNbcKOib_6j0bb6Cwl1Yr6TBtbVmwc
Message-ID: <CAEjxPJ7Mxs5+nzkdd2cnZX3+Lh=QpjypgJeemP_y_N0W-7JqXA@mail.gmail.com>
Subject: Re: [RFC PATCH userspace v3 00/17] libsepol: add public API for
 policy introspection
To: Jan Janasek <jjanasek@redhat.com>
Cc: selinux@vger.kernel.org, "Christopher J . PeBenito" <pebenito@ieee.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 8:51=E2=80=AFAM Jan Janasek <jjanasek@redhat.com> w=
rote:
>
> Hi all,
>
> This is v3 of the RFC series that adds a public, stable libsepol API for
> introspection of a loaded/compiled policydb (iterators and accessors
> for types, roles, users, classes/permissions, booleans, conditionals,
> AV rules, MLS/category sets, contexts, ocontexts, filename/range/role
> transitions, permissive types and policy capabilities, plus a small
> "record" layer and limited source-format mutators such as
> sepol_type_modify()).
>
> Thank you, Stephen, for the v2 review. Both defects you reported are
> fixed. Chasing them turned up the same bug class, latent, in several
> other symbol families, and showed that the v2 cover letter's claim of a
> unified iterator exhaustion model was not actually true; both are
> addressed below. Repeated self-review since then found further defects,
> mostly of my own making; they are listed under "Other defects fixed
> since v2" so that you do not have to find them. As in v2, all changes
> are folded into the introducing commits (17 patches, same topics as v2)
> so the series stays bisectable. The series is rebased onto current main
> (after the 3.12 release); it applied without conflicts.
>
> Note: the independent module-scope user-registration bug fix is still
> sent separately as a non-RFC patch and is not part of this series. It
> touches libsepol users.h/users.c, so applying both onto the same tree
> will conflict there; please take the standalone fix first and I will
> rebase this RFC afterward (or apply this series first and take a
> refreshed standalone on top).

I don't see a v2 of that bug fix anywhere as of yet.
