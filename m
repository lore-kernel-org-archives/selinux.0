Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391592;
	b=DarvXXD5UvkuNXBZHsvdBsM2xuplKbfnYsCKje1lkcC2GdQctNwAv6WLXiHILMW5G7Vw
	 /xZGzDsgJlS7K80/lwxWbMoT4zU5Ytdb+U0ZeadrftLi/fcI7Xj3scMl+6aPBvFrBUH3t
	 /iwwCsoUZGW/8c/ZZoaPxiAJc2Nl6qFRdMzEvi9cyJgEu9CooUA9YHbOU0c+5CsCYcU+W
	 zPp69LxbI1TI6L4C0bGLLpIB9J3jQMrRYKmadSGwSwO0G+AWXnjswQsdyyRgC0Wf9Z0EA
	 wqbqCjnSv1UH/ItWmGLlaveBhnVlfC9AWmIJRa6o9iMik6GGWCDcbJa1Qvn8lcsQpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391592;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RIHGzyp7m53439Kh9GC1IZRXGc43OC86s9XOpc1pZsw=;
	b=t3zhHHSpzSrWu+qG7Yewy3tVsfkz8/oK3KjVwrrsOScMo90Oc58nnfdxu9c33ZRXFlpD
	 ADdRPvxL+IHysqtzUlialQyKNbotVb6QbNa5cq9YKGhW0DRkJWhyWPnDRb2QErkKUjUrm
	 0iJrM6ziTQYDKR6IzUKndE+ztWuDvEpb4OUpJpkYTuOi9W7siTK/G+im8X7rRhb4uB/qh
	 7H1HXxzT0l6TQQfy0sh9IaVTHscIz8ka0fxcT8vEoFk4JDoIRr7showIPNmQ3w+xxhP6N
	 GZTmMK7aR2fLC/DHKEe/l9weodCyDfOyXuhxS/RDubNu0xY/1nPinXgQPcZ7aH7AW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TmkxyKcH;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="ZNv/TZkO";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DEBC606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 13:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DEBC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TmkxyKcH;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZNv/TZkO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796391591;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RIHGzyp7m53439Kh9GC1IZRXGc43OC86s9XOpc1pZsw=;
	b=TmkxyKcHUk7SzoUZ/Qo8iDrlbwyHHMFLOwL35akoiEBsc5vjuVK3Q4Q+BDwRXrCDQS38ER
	KTB8t1GrTdq6pxBUggKMtDQ2HUh2l1xFuJsGDusl2lsXsQD6IKau7pdiIdkKZWgveTt0WV
	B/XjiEnlP1eHLOjd4rpdgaVilOHoM+E=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-589-mu16q_bXMuKgbkmzlCN00Q-1; Fri, 4 Dec 2026 13:39:49 +0000
X-MC-Unique: mu16q_bXMuKgbkmzlCN00Q-1
X-Mimecast-MFC-AGG-ID: mu16q_bXMuKgbkmzlCN00Q_1796391588
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so10342895e9.0
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 05:39:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796391588; x=1796996388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RIHGzyp7m53439Kh9GC1IZRXGc43OC86s9XOpc1pZsw=;
        b=ZNv/TZkOOBMbrkL6YAGqBx45uYoe7XeRd2HxSOB6xzdz1hJrZpRpEYtSnWHb5vR1PN
         jJvnqgAvGvTrzyFzXs83mkJl8Pe4WX9U9v2uYXJdywnwJgOHQE8chq6g4UyGHxJ3dgka
         RqMcxdqRfKeEgvde+1+v1CSmt5r3rRUJet6bmJNdDNqPIDq52sN21KZHRs+n6rL/0UI7
         TwcgUrk0hY2rR9GueKUt8iVjNIWbUkDs5jUwIBg018+tjsEOShAqbjCMTUx5mW1cuymu
         kA/L4zDTw0zgCzDRYTIzxIZ8NUTtODjt1K4vsmFwC2s9cIcsB4D+Z1sVh6kwI2UeOqSK
         k65g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391588; x=1796996388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RIHGzyp7m53439Kh9GC1IZRXGc43OC86s9XOpc1pZsw=;
        b=XGflOhpmeInyn2kIc3U50ifV01jijsEYqsELPMlZW8jBjZokMycbSBbUN5/lPBcFDE
         lUZWeMMotwqfjdQaIDDVzQi9Ir5v1PYArpqtIFTkO3bxNU8l5rL5DnGKTrNJBjYIjWEI
         Dyazb79wvoUxoOdT6Hun7U+hCKXEVsynRCtVq/hbvLiymLjU4F7NuxwNH/gha2ovhVxP
         K4Gz+wC7bg8nASWXpOSKVL9eUL+08BICTF5AvPuQn+KgjIMbGuzLiylkF2negpMcKrCJ
         +wnSjsfEjD/pnCef+XUUDYnpkh6CYcaMKNWG1WJl4EWI/WwD/xUrjiHY9fY83lX9EDm6
         uz9w==
X-Gm-Message-State: APuU4Z88JoBBzc1eN3DBSt6qcUkfQ1F6Pb530UYV9N0LVx1kOXdzigX6
	jpVBhBZozFcp22fd7g/RWviM7YKiHz0AlaquC/HCt2fOgcAE3sFM1m/iEEE/R9qYuuTmP5VvJWO
	5wnRGPcyceTcHUPLyoE0baOBDJRq9Z/2TKHVqqETSo4wRo6j2HIcJTH0o2IwwGG/qsovBzU7rE0
	DVDwsZ6K/+efcitTQX2g9+w7LSNySk57juPTuhoAX1Dw==
X-Gm-Gg: AZFdTZfYjv0xetZHAWEcRLLatk6mIpz25DlXECIGK5i1j2U9cQNkD5WhLUn1pcz1k2x
	kZXExKKealTpZyG9HroZN3h2ZMQ2mCrWMMi0eM6wh7FYmmZp1bd6hV3RuX7iCNn9W2wKFzjUW5N
	3ehBZu3s0/0PHRAavG57ilO9MkyuICgPoHlAhi2qXuD8cFDgMVcbc6gs2tFR6j1Ce6/6qwZiRUb
	3Hro3toKZYKl+hBlyrwbIzYRilkLn6czFi7zg0pB7ay6jo4V+JVD68xgf833KW2VSSuJTdMzxwj
	ZwCPLFgMJA88cGn+ToK21EcB25vZP4nNQVm6fHjtzweGevSigTW5CAxYGHJRuxmGpGD4ynqcLoi
	aAuQczNE3O/+LkMgGxPWKPYFB9S6abQBgMjEFKwTOBqApJobhAcjwBIXqjAqgY28tcchNeA==
X-Received: by 2002:a05:600c:4688:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbecdd5278mr33090865e9.6.1796391587752;
        Fri, 04 Dec 2026 05:39:47 -0800 (PST)
X-Received: by 2002:a05:600c:4688:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbecdd5278mr33089975e9.6.1796391587025;
        Fri, 04 Dec 2026 05:39:47 -0800 (PST)
Received: from [192.168.0.153] (109-81-34-49.rct.o2.cz. [109.81.34.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm54982065e9.11.2026.12.04.05.39.45
        for <selinux@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:39:46 -0800 (PST)
Message-ID: <3e1ee6bc-ee8b-4530-9891-b561ad74dce7@redhat.com>
Date: Fri, 4 Dec 2026 14:39:45 +0100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] checkpolicy,libsepol: add type alias enablement
 regression tests
To: selinux@vger.kernel.org
References: <20261204133043.1270852-1-vmojzis@redhat.com>
 <20261204133043.1270852-2-vmojzis@redhat.com>
Content-Language: en-US
From: Vit Mojzis <vmojzis@redhat.com>
In-Reply-To: <20261204133043.1270852-2-vmojzis@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Feel free to ignore this test. I sent it mainly to demonstrate the issue 
fixed by "[PATCH 1/2] libsepol: use primary type value for aliases in 
is_id_enabled()".

Vit

On 12/4/26 14:30, Vit Mojzis wrote:
> Extend the is_id_enabled() unit test so that an alias uses a distinct
> s.value from its primary type.  The previous test always gave the alias
> the primary's value, so it did not exercise the alias lookup.
>
> Add a link-time regression test that reuses the small base policy from
> the checkpolicy tests and a set of modules that require or use a type
> alias declared by another module.  It covers four cases: a global alias
> requirement, an optional block guarded by an alias requirement, the else
> branch of such a block, and a neverallow inside it.  The policy modules
> are kept as source files under typealias-link/modules/.
>
> Signed-off-by: Vit Mojzis <vmojzis@redhat.com>
> Co-authored-by: DeepSeek V4.1 Flash
> ---
>   checkpolicy/tests/test_type_enabled.c         |   5 +-
>   libsepol/tests/Makefile                       |   8 +-
>   .../typealias-link/modules/typealias_hard.te  |  11 +
>   .../modules/typealias_neverallow.te           |  19 ++
>   .../modules/typealias_optional.te             |  17 ++
>   .../modules/typealias_optional_else.te        |  21 ++
>   .../modules/typealias_primary.te              |  12 ++
>   libsepol/tests/typealias-link/run.sh          | 190 ++++++++++++++++++
>   8 files changed, 281 insertions(+), 2 deletions(-)
>   create mode 100644 libsepol/tests/typealias-link/modules/typealias_hard.te
>   create mode 100644 libsepol/tests/typealias-link/modules/typealias_neverallow.te
>   create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional.te
>   create mode 100644 libsepol/tests/typealias-link/modules/typealias_optional_else.te
>   create mode 100644 libsepol/tests/typealias-link/modules/typealias_primary.te
>   create mode 100755 libsepol/tests/typealias-link/run.sh
>
> diff --git a/checkpolicy/tests/test_type_enabled.c b/checkpolicy/tests/test_type_enabled.c
> index c05feb13..6f867efc 100644
> --- a/checkpolicy/tests/test_type_enabled.c
> +++ b/checkpolicy/tests/test_type_enabled.c
> @@ -25,9 +25,12 @@ int main(void)
>   	assert(hashtab_insert(p.p_types.table, name, &type) == 0);
>   	p.decl_val_to_struct = index;
>   	/* Types, attributes, and aliases use the declared bitmap, not merely
> -	 * the presence of an enabled block in the mixed scope list. */
> +	 * the presence of an enabled block in the mixed scope list.  An alias
> +	 * has its own s.value while its declaration is recorded under the
> +	 * primary type's value. */
>   	for (unsigned int flavor = TYPE_TYPE; flavor <= TYPE_ALIAS; flavor++) {
>   		type.flavor = flavor;
> +		type.s.value = (flavor == TYPE_ALIAS) ? 2 : 1;
>   		for (unsigned int enabled = 0; enabled < 8; enabled++)
>   			for (unsigned int declared = 0; declared < 8;
>   			     declared++) {
> diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
> index a47b452d..309c7f9e 100644
> --- a/libsepol/tests/Makefile
> +++ b/libsepol/tests/Makefile
> @@ -78,4 +78,10 @@ regression/test_conditional_count: regression/test_conditional_count.c $(LIBSEPO
>   test-conditional-count: regression/test_conditional_count
>   	./regression/test_conditional_count
>   
> -.PHONY: all policies clean test test-conditional-count
> +# Regression test for type alias enablement in linked modular policy.
> +# Needs checkmodule, checkpolicy, semodule_package, semodule_link and
> +# semodule_expand, so it is not part of the CUnit test run.
> +test-typealias-link:
> +	./typealias-link/run.sh
> +
> +.PHONY: all policies clean test test-conditional-count test-typealias-link
> diff --git a/libsepol/tests/typealias-link/modules/typealias_hard.te b/libsepol/tests/typealias-link/modules/typealias_hard.te
> new file mode 100644
> index 00000000..9cafbc9b
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/modules/typealias_hard.te
> @@ -0,0 +1,11 @@
> +module typealias_hard 1.0;
> +
> +# A global requirement on an alias.  Without the fix this requirement is
> +# reported as unmet and semodule_link refuses to link the module, even though
> +# the alias is declared by typealias_primary.
> +require {
> +	type typealias_alias_t;
> +	class CLASS1 { PERM1 };
> +}
> +
> +allow typealias_alias_t typealias_alias_t:CLASS1 PERM1;
> diff --git a/libsepol/tests/typealias-link/modules/typealias_neverallow.te b/libsepol/tests/typealias-link/modules/typealias_neverallow.te
> new file mode 100644
> index 00000000..e0f1c645
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/modules/typealias_neverallow.te
> @@ -0,0 +1,19 @@
> +module typealias_neverallow 1.0;
> +
> +require {
> +	class CLASS1 { PERM1 };
> +}
> +
> +type typealias_nv_t;
> +
> +# This allow violates the neverallow below.  The neverallow only applies if
> +# the optional block is enabled, which it must be because the alias exists.
> +allow typealias_nv_t typealias_nv_t:CLASS1 PERM1;
> +
> +optional {
> +	require {
> +		type typealias_alias_t;
> +	}
> +
> +	neverallow typealias_nv_t self:CLASS1 PERM1;
> +}
> diff --git a/libsepol/tests/typealias-link/modules/typealias_optional.te b/libsepol/tests/typealias-link/modules/typealias_optional.te
> new file mode 100644
> index 00000000..8166cf8f
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/modules/typealias_optional.te
> @@ -0,0 +1,17 @@
> +module typealias_optional 1.0;
> +
> +require {
> +	class CLASS1 { PERM1 };
> +}
> +
> +# The alias requirement is met, so this block must stay enabled and
> +# typealias_opt_t and its rule must be present in the expanded policy.
> +optional {
> +	require {
> +		type typealias_alias_t;
> +		class CLASS1 { PERM1 };
> +	}
> +
> +	type typealias_opt_t;
> +	allow typealias_opt_t typealias_opt_t:CLASS1 PERM1;
> +}
> diff --git a/libsepol/tests/typealias-link/modules/typealias_optional_else.te b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
> new file mode 100644
> index 00000000..436479b4
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/modules/typealias_optional_else.te
> @@ -0,0 +1,21 @@
> +module typealias_optional_else 1.0;
> +
> +require {
> +	class CLASS1 { PERM1 };
> +}
> +
> +type typealias_else_t;
> +
> +# The optional requirement on the alias is met, so the optional branch must be
> +# taken and the else branch must not be.
> +optional {
> +	require {
> +		type typealias_alias_t;
> +		class CLASS1 { PERM1 };
> +	}
> +
> +	type typealias_optelse_t;
> +	allow typealias_optelse_t typealias_optelse_t:CLASS1 PERM1;
> +} else {
> +	allow typealias_else_t typealias_else_t:CLASS1 PERM1;
> +}
> diff --git a/libsepol/tests/typealias-link/modules/typealias_primary.te b/libsepol/tests/typealias-link/modules/typealias_primary.te
> new file mode 100644
> index 00000000..578f6bf7
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/modules/typealias_primary.te
> @@ -0,0 +1,12 @@
> +module typealias_primary 1.0;
> +
> +require {
> +	class CLASS1 { PERM1 };
> +}
> +
> +# The primary type and its alias.  Other modules refer to the alias, which is
> +# what the regression fails to resolve.
> +type typealias_primary_t;
> +typealias typealias_primary_t alias typealias_alias_t;
> +
> +allow typealias_primary_t typealias_primary_t:CLASS1 PERM1;
> diff --git a/libsepol/tests/typealias-link/run.sh b/libsepol/tests/typealias-link/run.sh
> new file mode 100755
> index 00000000..861f1e2a
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/run.sh
> @@ -0,0 +1,190 @@
> +#!/bin/sh
> +#
> +# Regression test for type alias enablement when linking modular policy.
> +#
> +# The modules in modules/ require a type alias declared by another module.
> +# is_id_enabled() must look the alias up under the primary type's value, so
> +# that the requirement is met and optional blocks guarded by it stay enabled.
> +#
> +# The base policy is the small MLS policy used by the checkpolicy tests.
> +#
> +set -u
> +
> +BASEDIR=$(dirname -- "$0")
> +ABS_BASEDIR=$(CDPATH= cd -- "${BASEDIR}" 2>/dev/null && pwd) || ABS_BASEDIR=
> +if [ -n "${ABS_BASEDIR}" ]; then
> +	BASEDIR="${ABS_BASEDIR}"
> +fi
> +
> +TOP=$(CDPATH= cd -- "${BASEDIR}/../../.." && pwd)
> +
> +# Base policy from another test suite; BASE_CONF can override it.
> +BASE_CONF=${BASE_CONF:-${TOP}/checkpolicy/tests/policy_minimal_mls.conf}
> +
> +CHECKMODULE=${CHECKMODULE:-checkmodule}
> +CHECKPOLICY=${CHECKPOLICY:-checkpolicy}
> +SEMODULE_PACKAGE=${SEMODULE_PACKAGE:-semodule_package}
> +SEMODULE_LINK=${SEMODULE_LINK:-semodule_link}
> +SEMODULE_EXPAND=${SEMODULE_EXPAND:-semodule_expand}
> +
> +OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/typealias-link.XXXXXX")
> +PASS=0
> +FAIL=0
> +
> +cleanup() {
> +	rm -rf "${OUTDIR}"
> +}
> +trap cleanup EXIT
> +
> +pass()
> +{
> +	echo "==== $*"
> +	PASS=$((PASS + 1))
> +	echo ""
> +}
> +
> +fail()
> +{
> +	echo "FAIL: $*" >&2
> +	FAIL=$((FAIL + 1))
> +}
> +
> +fatal()
> +{
> +	echo "FAIL: $*" >&2
> +	exit 1
> +}
> +
> +show_log()
> +{
> +	[ -f "$1" ] && sed 's/^/    /' "$1"
> +}
> +
> +build()
> +{
> +	if [ ! -f "${BASE_CONF}" ]; then
> +		fatal "base policy not found: ${BASE_CONF}"
> +	fi
> +
> +	if ! "${CHECKMODULE}" -M -U allow "${BASE_CONF}" \
> +		-o "${OUTDIR}/base.mod" >"${OUTDIR}/build.log" 2>&1 ||
> +	   ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/base.pp" \
> +		-m "${OUTDIR}/base.mod" >>"${OUTDIR}/build.log" 2>&1; then
> +		show_log "${OUTDIR}/build.log"
> +		fatal "could not build the base policy"
> +	fi
> +
> +	for module in typealias_primary typealias_hard typealias_optional \
> +		      typealias_optional_else typealias_neverallow; do
> +		if ! "${CHECKMODULE}" -M -m "${BASEDIR}/modules/${module}.te" \
> +			-o "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.log" 2>&1 ||
> +		   ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/${module}.pp" \
> +			-m "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.log" 2>&1; then
> +			show_log "${OUTDIR}/build.log"
> +			fatal "could not build module ${module}"
> +		fi
> +	done
> +}
> +
> +link()
> +{
> +	out=$1
> +	shift
> +	"${SEMODULE_LINK}" -o "${out}" "${OUTDIR}/base.pp" "$@" \
> +		>"${out}.log" 2>&1
> +}
> +
> +expand()
> +{
> +	"${SEMODULE_EXPAND}" "$1" "$2" >"$2.log" 2>&1
> +}
> +
> +dump()
> +{
> +	"${CHECKPOLICY}" -b -M -F -o "$2" "$1" >"$2.log" 2>&1
> +}
> +
> +# expect_line <dump> <extended regex> <message>
> +expect_line()
> +{
> +	if grep -qE -- "$2" "$1"; then
> +		pass "$3"
> +	else
> +		fail "$3"
> +	fi
> +}
> +
> +# refute_line <dump> <extended regex> <message>
> +refute_line()
> +{
> +	if grep -qE -- "$2" "$1"; then
> +		fail "$3"
> +	else
> +		pass "$3"
> +	fi
> +}
> +
> +build
> +
> +# 1. A module with a global requirement on an alias must link, even though
> +#    the module declaring the alias comes later on the command line.
> +if link "${OUTDIR}/global.lnk" "${OUTDIR}/typealias_hard.pp" \
> +	"${OUTDIR}/typealias_primary.pp"; then
> +	pass "global requirement on a type alias was resolved"
> +else
> +	fail "global requirement on a type alias was not resolved"
> +	show_log "${OUTDIR}/global.lnk.log"
> +fi
> +
> +# 2. An optional block guarded by an alias requirement must stay enabled.
> +if link "${OUTDIR}/optional.lnk" "${OUTDIR}/typealias_primary.pp" \
> +	"${OUTDIR}/typealias_optional.pp" &&
> +   expand "${OUTDIR}/optional.lnk" "${OUTDIR}/optional.bin" &&
> +   dump "${OUTDIR}/optional.bin" "${OUTDIR}/optional.conf"; then
> +	expect_line "${OUTDIR}/optional.conf" '^type typealias_opt_t;' \
> +		"optional block guarded by an alias requirement was kept"
> +	expect_line "${OUTDIR}/optional.conf" '^allow typealias_opt_t ' \
> +		"rules in the alias-guarded optional block were kept"
> +else
> +	fail "optional block guarded by an alias requirement was dropped"
> +	show_log "${OUTDIR}/optional.lnk.log"
> +	show_log "${OUTDIR}/optional.bin.log"
> +	show_log "${OUTDIR}/optional.conf.log"
> +fi
> +
> +# 3. The optional branch must be taken and the else branch must not be.
> +if link "${OUTDIR}/else.lnk" "${OUTDIR}/typealias_primary.pp" \
> +	"${OUTDIR}/typealias_optional_else.pp" &&
> +   expand "${OUTDIR}/else.lnk" "${OUTDIR}/else.bin" &&
> +   dump "${OUTDIR}/else.bin" "${OUTDIR}/else.conf"; then
> +	expect_line "${OUTDIR}/else.conf" '^type typealias_optelse_t;' \
> +		"optional branch guarded by an alias requirement was kept"
> +	refute_line "${OUTDIR}/else.conf" '^allow typealias_else_t ' \
> +		"else branch of an alias-guarded optional block was not taken"
> +else
> +	fail "optional/else policy mishandled an alias requirement"
> +	show_log "${OUTDIR}/else.lnk.log"
> +	show_log "${OUTDIR}/else.bin.log"
> +	show_log "${OUTDIR}/else.conf.log"
> +fi
> +
> +# 4. A neverallow in the alias-guarded optional block must still be enforced.
> +if ! link "${OUTDIR}/neverallow.lnk" "${OUTDIR}/typealias_primary.pp" \
> +	"${OUTDIR}/typealias_neverallow.pp"; then
> +	fail "could not link the neverallow modules"
> +	show_log "${OUTDIR}/neverallow.lnk.log"
> +elif expand "${OUTDIR}/neverallow.lnk" "${OUTDIR}/neverallow.bin"; then
> +	fail "neverallow in an alias-guarded optional block was bypassed"
> +	show_log "${OUTDIR}/neverallow.bin.log"
> +elif grep -qi 'neverallow violated' "${OUTDIR}/neverallow.bin.log"; then
> +	pass "neverallow in an alias-guarded optional block was enforced"
> +else
> +	fail "neverallow expansion failed for an unrelated reason"
> +	show_log "${OUTDIR}/neverallow.bin.log"
> +fi
> +
> +echo "typealias-link: ${PASS} passed, ${FAIL} failed"
> +if [ "${FAIL}" -ne 0 ]; then
> +	exit 1
> +fi
> +exit 0

-- 
Vit Mojzis
Sr. Software Engineer, Security SELinux
Red Hat, Inc.


