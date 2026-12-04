Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796407127;
	b=Wk4m9Qk0ySpNU4FdZFoGb6j21ZeE+bcpa0/bTDVbdvFslO0SrgIWPimIwJicdl+x+bKu
	 643JQ81EN8z70nN+bCIJlmPxbbx5Lt+3vJmLROHqw1UUmbXRQEl8SA4KQJ8gDS2lHmJaF
	 i+kZmVz3k/RtLAbv1N6U1zeGZLktrrDM7KCPAi79NkcpHjd+NV8Pr5/4C9DSBkR3Ds+C5
	 NqftDYssawD1XbMjj4zQ1hfm2rBPTWGo67C2NW/A4kK+jQioXHsj7rFLYAiFryjXO/l10
	 LmS7+E828BA+4btSIzWuAO/3vDKPXU/ygptrCg+CHEt/hO5ftVO8ISlFYO+Md0BjLiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9UJ5ow8lRknChp6K1yWhfRSRiXIiQb4/GSnJWzn/838=;
	b=aBNrHWp3JVj6SfFmUdyCCWdwA1vW4cH1qx4BwvVEMjiZ6Wswt8mHQe+vAgilZwL5Qiz/
	 T2z6OEmmpdJBFnpOPkGaeqGJCsc2DZKiXFbsBK9tS6WS5RD1AQOLCu1960XftHHpMv9+M
	 maA5rW0Y5r31EhXxJOG7Q2+hggJvMaLlBM0V2vnEkoUAjRZjjH/ToOetHeWjbNc15tcdH
	 CvMXa80P/9Pg5RSYMW4Bw6DA0ZUv1jZu8vTaFvOY8vSfRIadUR+HVDtSgZir0eHg6yNAh
	 97jgVmV8fL0ccgXXqplLzlM/sSUT5VkioMScojJewf8+rlUvrNgMQvptXmp25gJla2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQUi6IAL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1A9F606A32C
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 17:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1A9F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQUi6IAL
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db0791748so1313477d50.1
        for <selinux@vger.kernel.org>; Fri, 04 Dec 2026 09:58:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796407126; cv=none;
        d=google.com; s=arc-20260327;
        b=H99GXAFFWx6b+ZeqWJNE0w/HI55ewWejUL+Fssy+jH4dy3ZSgkFaJpVB2jN3XTQmXn
         1NrZ9LNjXwf2PVeA/2/x0gywt85QnHZoRZQmRVFMxhHrpIpI8B+ZLyiEalwtFl/8E7uE
         nyBSwoLeO4Mck2pmoQXuSodrsxcBhuEWFPxR/LCPpCuChVjspcNUJeLbjx9d4cjdQPE9
         KgQe92tBuhJb/Wx4Tj1+7GRTVUvZeSNP723HGNT1DQAryn/wQpqqwme2oZ+be5CGEba1
         y4Mn2jdg0STxkFMkwyxJXWhHF4ZhHqgZ5rgvMyvSAILX3yXJcywNRkOFN5mNUSOQG6Lc
         lsCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9UJ5ow8lRknChp6K1yWhfRSRiXIiQb4/GSnJWzn/838=;
        fh=XCM8fo7IfM89sTn06SjGxcUqBXOhXzH4qY9c7awlrP0=;
        b=LGL5sZyEllanm7RJVRPOXCeCZUZ0zSt/6MogkDULLrh8Bp3sGL8DGSmiUk5cpHxWnR
         dv0zm2gFV32CNGQZu0hzLFLAtAwkCF6qgQfmhSKowuyYS5FSlh1PkAEabBSPafHS0He2
         KakqBpxoYC3YNJbHC0F1/2JKenSP0AxSlUapHBc0yvyU0uzsOactDdNziVHXm0EOaAm8
         Z40a6Yn7F3sGB5TxPzx0hpnPoqYb/XZ6TN9d5Ri1oN/uiFz71u6LFGR0Edlypnm+gxzV
         vHWrMCKuvi1B5kVw2ZC8xwsOQvr1l+v+ck9qrrpFDfWRTpdJrwjpWx974oCAXrVbLlhg
         8SiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407126; x=1797011926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9UJ5ow8lRknChp6K1yWhfRSRiXIiQb4/GSnJWzn/838=;
        b=WQUi6IALsRBhEyEY/tYIe/06j+WFY69qtRntJWph1NV0FujUwOjBCwTwOk4bOWQ004
         eKXf4sjJgEhEG2Tr97yUNYF+baEpafiOVZHisrd7T/cIggkUDT2Xm1ozFFP03E7eN/oo
         jMWGVMOZVe4s0cEecJwtvHz5vRRzWafhuvy1e9LthVOv0Mkx89vjYnTQJOzIL097DJ63
         t0gu7GkPcHoIb5zx1zf6kORxDNYGXTM5XvlNBI4G6RUvectGEWhkwBTcqR28o/2U42Hy
         nW+5UZUgnMLJ+6930h4G21e5l2Ws7unl0OixQ5Aw05henDl8azNFsCxfbiy9BaCjVNBc
         jSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407126; x=1797011926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UJ5ow8lRknChp6K1yWhfRSRiXIiQb4/GSnJWzn/838=;
        b=CVGyXsmOqQiYlt5RbJ7ISLFlAi8WLVvX0RyWKEFpgAoYl/lCcPo8pEnRyH2soGjFX+
         jJwwE/vxmkNU4AzND5J7q03qqQ3rpV6Ia+qZ0tKW3oih7KPlyGqyDeIfriTjXWeXEn1G
         YMSl0I8G2uDSaMZ/5ALN50GRLnz/Mx5XtVly5UsV+mO/T3G5HieCtFd4GFs7ZppGQJBP
         HqIJtK9rDleL5Jyn+CA4xVmpXaRB2HaWUQdm3a0oSjQzdQGMfjSqV0H6g0HWvsnPFCrq
         ZqBIuJtxZCj+hunKgBy93VYqQwk+bs43GPOR4znLQN7PtjX5uF4uDdVqXMqMBuLadX3r
         5Jgg==
X-Gm-Message-State: AB4q+uGmn068BVR34WqS5SUjE32vYNmYOKzfzWzLt3S7h1yYfADGVg7h
	WprxMd3ptFaMTP1YVCXQNa3cngSm8gicI5TW5F7mKTXSjDrk97lf0g+wSMB/ntST8uasCZ0sUir
	a5fe1qVj8nM8GGtaTGwZLpuHki14tjr6gPBbL
X-Gm-Gg: AZFdTZfGm9giPrj1gY5Ttc1sGM+fRZ5cZIDtXErPhAJEZpdcY6jhrRhcYE/krmeKQxe
	m4aBRe0S5H5fav7x2mr50Cuycyboyh6J64szoYHKoMP6lIpMX0sMYvbegm+GB9VjoRX9jWkzJVt
	DouQQi7Rwsm7IDjkFGWXCcYfYF4YkdkMUS+OslsZm0/bx7982FMp8OiWMFCeyYMdrgjzudGdUOZ
	6aalXb+U1960e7noFS8Fj6uUjliSg3AObLBmE9E+yX3FQWpUnj3GlXaNSdH9tnxsJYtc74RK2IS
	F2xSh9u308bGeOj30fb/52VOpPHt0M2jnGRosaaVRWvaHL7oqWkB5p6oln9HBEwPZxxMU4M4WbV
	6yFX7pL4379rWoe21yXJD4fqi1Yp7hYdmPMNPIlhShkoHRI/IyCyyU6f4C7qlmxTouoskkB05Im
	wXsA1MMl2+FPVAvvpDQnIYTp03n8k/NMmRqCq7C9bmZnl8fRzif61Xr5/Th8eml1O4LB18RdWBN
	4PYRGIJ
X-Received: by 2002:a53:a0c5:0:b0:67c:2b34:3194 with SMTP id
 956f58d0204a3-67f72423feemr1079375d50.67.1796407125367; Fri, 04 Dec 2026
 09:58:45 -0800 (PST)
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204133043.1270852-1-vmojzis@redhat.com> <20261204133043.1270852-2-vmojzis@redhat.com>
In-Reply-To: <20261204133043.1270852-2-vmojzis@redhat.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 12:58:34 -0500
X-Gm-Features: Aa3M54qF1C_nBs6egydpalNXgACrabAgObo3J23gNS_RADHTcIPYhDweM2xcWyI
Message-ID: <CAEjxPJ5ZY2pRR2QTGnGBMVCcP1CP+VaK9Si93+bD6eN+sf-1pQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] checkpolicy,libsepol: add type alias enablement
 regression tests
To: Vit Mojzis <vmojzis@redhat.com>
Cc: selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 8:34=E2=80=AFAM Vit Mojzis <vmojzis@redhat.com> wrot=
e:
>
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
>
> diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
> index a47b452d..309c7f9e 100644
> --- a/libsepol/tests/Makefile
> +++ b/libsepol/tests/Makefile
> @@ -78,4 +78,10 @@ regression/test_conditional_count: regression/test_con=
ditional_count.c $(LIBSEPO
>  test-conditional-count: regression/test_conditional_count
>         ./regression/test_conditional_count
>
> -.PHONY: all policies clean test test-conditional-count
> +# Regression test for type alias enablement in linked modular policy.
> +# Needs checkmodule, checkpolicy, semodule_package, semodule_link and
> +# semodule_expand, so it is not part of the CUnit test run.
> +test-typealias-link:
> +       ./typealias-link/run.sh

Consider wiring this into the suite that runs under
scripts/env_use_destdir so CI exercises it with the just-built tools
instead of whatever is on PATH.

> diff --git a/libsepol/tests/typealias-link/run.sh b/libsepol/tests/typeal=
ias-link/run.sh
> new file mode 100755
> index 00000000..861f1e2a
> --- /dev/null
> +++ b/libsepol/tests/typealias-link/run.sh
> @@ -0,0 +1,190 @@
> +#!/bin/sh
> +#
> +# Regression test for type alias enablement when linking modular policy.
> +#
> +# The modules in modules/ require a type alias declared by another modul=
e.
> +# is_id_enabled() must look the alias up under the primary type's value,=
 so
> +# that the requirement is met and optional blocks guarded by it stay ena=
bled.
> +#
> +# The base policy is the small MLS policy used by the checkpolicy tests.
> +#
> +set -u
> +
> +BASEDIR=3D$(dirname -- "$0")
> +ABS_BASEDIR=3D$(CDPATH=3D cd -- "${BASEDIR}" 2>/dev/null && pwd) || ABS_=
BASEDIR=3D
> +if [ -n "${ABS_BASEDIR}" ]; then
> +       BASEDIR=3D"${ABS_BASEDIR}"
> +fi
> +
> +TOP=3D$(CDPATH=3D cd -- "${BASEDIR}/../../.." && pwd)
> +
> +# Base policy from another test suite; BASE_CONF can override it.
> +BASE_CONF=3D${BASE_CONF:-${TOP}/checkpolicy/tests/policy_minimal_mls.con=
f}
> +
> +CHECKMODULE=3D${CHECKMODULE:-checkmodule}
> +CHECKPOLICY=3D${CHECKPOLICY:-checkpolicy}
> +SEMODULE_PACKAGE=3D${SEMODULE_PACKAGE:-semodule_package}
> +SEMODULE_LINK=3D${SEMODULE_LINK:-semodule_link}
> +SEMODULE_EXPAND=3D${SEMODULE_EXPAND:-semodule_expand}
> +
> +OUTDIR=3D$(mktemp -d "${TMPDIR:-/tmp}/typealias-link.XXXXXX")
> +PASS=3D0
> +FAIL=3D0
> +
> +cleanup() {
> +       rm -rf "${OUTDIR}"
> +}
> +trap cleanup EXIT
> +
> +pass()
> +{
> +       echo "=3D=3D=3D=3D $*"
> +       PASS=3D$((PASS + 1))
> +       echo ""
> +}
> +
> +fail()
> +{
> +       echo "FAIL: $*" >&2
> +       FAIL=3D$((FAIL + 1))
> +}
> +
> +fatal()
> +{
> +       echo "FAIL: $*" >&2
> +       exit 1
> +}
> +
> +show_log()
> +{
> +       [ -f "$1" ] && sed 's/^/    /' "$1"
> +}
> +
> +build()
> +{
> +       if [ ! -f "${BASE_CONF}" ]; then
> +               fatal "base policy not found: ${BASE_CONF}"
> +       fi
> +
> +       if ! "${CHECKMODULE}" -M -U allow "${BASE_CONF}" \
> +               -o "${OUTDIR}/base.mod" >"${OUTDIR}/build.log" 2>&1 ||
> +          ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/base.pp" \
> +               -m "${OUTDIR}/base.mod" >>"${OUTDIR}/build.log" 2>&1; the=
n
> +               show_log "${OUTDIR}/build.log"
> +               fatal "could not build the base policy"
> +       fi
> +
> +       for module in typealias_primary typealias_hard typealias_optional=
 \
> +                     typealias_optional_else typealias_neverallow; do
> +               if ! "${CHECKMODULE}" -M -m "${BASEDIR}/modules/${module}=
.te" \
> +                       -o "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.l=
og" 2>&1 ||
> +                  ! "${SEMODULE_PACKAGE}" -o "${OUTDIR}/${module}.pp" \
> +                       -m "${OUTDIR}/${module}.mod" >>"${OUTDIR}/build.l=
og" 2>&1; then
> +                       show_log "${OUTDIR}/build.log"
> +                       fatal "could not build module ${module}"
> +               fi
> +       done
> +}
> +
> +link()
> +{
> +       out=3D$1
> +       shift
> +       "${SEMODULE_LINK}" -o "${out}" "${OUTDIR}/base.pp" "$@" \
> +               >"${out}.log" 2>&1
> +}
> +
> +expand()
> +{
> +       "${SEMODULE_EXPAND}" "$1" "$2" >"$2.log" 2>&1
> +}
> +
> +dump()
> +{
> +       "${CHECKPOLICY}" -b -M -F -o "$2" "$1" >"$2.log" 2>&1
> +}
> +
> +# expect_line <dump> <extended regex> <message>
> +expect_line()
> +{
> +       if grep -qE -- "$2" "$1"; then
> +               pass "$3"
> +       else
> +               fail "$3"
> +       fi
> +}
> +
> +# refute_line <dump> <extended regex> <message>
> +refute_line()
> +{
> +       if grep -qE -- "$2" "$1"; then
> +               fail "$3"
> +       else
> +               pass "$3"
> +       fi
> +}
> +
> +build
> +
> +# 1. A module with a global requirement on an alias must link, even thou=
gh
> +#    the module declaring the alias comes later on the command line.
> +if link "${OUTDIR}/global.lnk" "${OUTDIR}/typealias_hard.pp" \
> +       "${OUTDIR}/typealias_primary.pp"; then
> +       pass "global requirement on a type alias was resolved"
> +else
> +       fail "global requirement on a type alias was not resolved"
> +       show_log "${OUTDIR}/global.lnk.log"
> +fi
> +
> +# 2. An optional block guarded by an alias requirement must stay enabled=
.
> +if link "${OUTDIR}/optional.lnk" "${OUTDIR}/typealias_primary.pp" \
> +       "${OUTDIR}/typealias_optional.pp" &&
> +   expand "${OUTDIR}/optional.lnk" "${OUTDIR}/optional.bin" &&
> +   dump "${OUTDIR}/optional.bin" "${OUTDIR}/optional.conf"; then
> +       expect_line "${OUTDIR}/optional.conf" '^type typealias_opt_t;' \
> +               "optional block guarded by an alias requirement was kept"
> +       expect_line "${OUTDIR}/optional.conf" '^allow typealias_opt_t ' \
> +               "rules in the alias-guarded optional block were kept"
> +else
> +       fail "optional block guarded by an alias requirement was dropped"
> +       show_log "${OUTDIR}/optional.lnk.log"
> +       show_log "${OUTDIR}/optional.bin.log"
> +       show_log "${OUTDIR}/optional.conf.log"
> +fi
> +
> +# 3. The optional branch must be taken and the else branch must not be.
> +if link "${OUTDIR}/else.lnk" "${OUTDIR}/typealias_primary.pp" \
> +       "${OUTDIR}/typealias_optional_else.pp" &&
> +   expand "${OUTDIR}/else.lnk" "${OUTDIR}/else.bin" &&
> +   dump "${OUTDIR}/else.bin" "${OUTDIR}/else.conf"; then
> +       expect_line "${OUTDIR}/else.conf" '^type typealias_optelse_t;' \
> +               "optional branch guarded by an alias requirement was kept=
"
> +       refute_line "${OUTDIR}/else.conf" '^allow typealias_else_t ' \
> +               "else branch of an alias-guarded optional block was not t=
aken"
> +else
> +       fail "optional/else policy mishandled an alias requirement"
> +       show_log "${OUTDIR}/else.lnk.log"
> +       show_log "${OUTDIR}/else.bin.log"
> +       show_log "${OUTDIR}/else.conf.log"
> +fi
> +
> +# 4. A neverallow in the alias-guarded optional block must still be enfo=
rced.
> +if ! link "${OUTDIR}/neverallow.lnk" "${OUTDIR}/typealias_primary.pp" \
> +       "${OUTDIR}/typealias_neverallow.pp"; then
> +       fail "could not link the neverallow modules"
> +       show_log "${OUTDIR}/neverallow.lnk.log"
> +elif expand "${OUTDIR}/neverallow.lnk" "${OUTDIR}/neverallow.bin"; then
> +       fail "neverallow in an alias-guarded optional block was bypassed"
> +       show_log "${OUTDIR}/neverallow.bin.log"
> +elif grep -qi 'neverallow violated' "${OUTDIR}/neverallow.bin.log"; then
> +       pass "neverallow in an alias-guarded optional block was enforced"

This matches only the no-line-info form of the assertion message; it
works today because the avrule line numbers do not survive the module
package, but matching 'violated by allow' or the "%lu neverallow
failures occurred" summary would be robust if the line info is ever
preserved.


> +else
> +       fail "neverallow expansion failed for an unrelated reason"
> +       show_log "${OUTDIR}/neverallow.bin.log"
> +fi
> +
> +echo "typealias-link: ${PASS} passed, ${FAIL} failed"
> +if [ "${FAIL}" -ne 0 ]; then
> +       exit 1
> +fi
> +exit 0
> --
> 2.56.1
>
>
