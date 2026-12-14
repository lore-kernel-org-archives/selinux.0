Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217191;
	b=oK5xUQJTtB02HQOKPGPl2iyQYMCtlciPYfkCnsYNOqZY8QX3n7q7oz4FspFgMWgWT/l2
	 MJcuYrFHAPLrGbwmMLvinXY+L4BZOOLHZa2bKuZuOqejsXMxUUEWDjfqQqW2HpMT1d2fP
	 HcZJbE1shKd4t0/5AdRtYDeQiMZlgfQS86AbK8czBKB+JTki/7HBiOASSrXBJTibN9Cfh
	 yCop7pt/miN4XtLWsU01qS7uRdFY/UYB2+FhZrHcI4bEKc8KZ5izjvb3GgsJJQbg/vA9p
	 K71/lLJudCZ4oXZHluREmfeN1Q151/GX8rHZ5hpPpGSuImcBz6/8JzST5UmTMDQD+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ggd6dAw+v5/hSzq+xyXoWysgQAs3ecN6+lJsS3BXd00=;
	b=4M1QOYjtWy7+ZrBbkjoRR4nMWhn5tnxIXQDVFNtuCBalXJffIVlwARfaZq7CTFgFmKa8
	 4HrXEHGOBGLbL/b4SYvmcWGLnMlyp277U+zOHQK4uDWZiiLJtiij7C2C/rOdLq7k1pI0y
	 rqHDXwMQMIUYoF46vrl4IccyeE2jSeTYdgYolUduXfE3n8CJBOmzWU5kaH9sQSgjdIxEF
	 jSRBhCEhobxG75nsbaUQAgaEhzzhHgiAOWvzJP1Cvtj86KDNiE0nqgt0pac5eQ/Wbt09M
	 gEMMB/3DVEzOZKUFdLmwuCu1HmVW9bPpNYxNlm73sry3FoC7IN2CZ28hsBm8xTRevAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUlEe0JQ;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3597D606A327
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 02:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3597D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UUlEe0JQ
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-716e232332aso3288142eaf.0
        for <selinux@vger.kernel.org>; Sun, 13 Dec 2026 18:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217190; x=1797821990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ggd6dAw+v5/hSzq+xyXoWysgQAs3ecN6+lJsS3BXd00=;
        b=UUlEe0JQ17kvvFc5AJ3SvcuXlQFU8I4TzA8OnWnd7xbPy4QPoTNoJF3cEPqxkd11o7
         bx/dT6OxcTidmn8T6V2SIRFVuOBnw21P2+oqvo6w4fUtvJJK2JlQcy7Pe2MDSqmg3yf5
         TCupHijMZHl8HNWRA0pZ+hSYeSD6RZfrZJiaInKaDPvPyi9CZ3WkFPqHu5bladI6Ycvb
         Z6iKlH6QdS9VDmO9pG5BFNEx9NisbLI+vsmNdT+1QnpljAd/V6aBFXWml2l5z6qwjvOB
         DqT8qr84DbXqcLCctReFK2YhevxfQ6oc5b/iRI9ehlm0pvO3wlfOvaEP0Q++mljIMKSD
         gdZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217190; x=1797821990;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ggd6dAw+v5/hSzq+xyXoWysgQAs3ecN6+lJsS3BXd00=;
        b=DYU9g/ZJPYHntJ4GkKPcQJlIMHUCA3SE448eJ22r6cuo07ac0D1ihkosJ1C+d8+qVA
         5pdZHR+xwcldK7sf8vsrcEp8/otCRFWWzMo5a237suUrAr3VGqbcrYus+pgRj9YGo9wt
         LogZnKyP8S1JGQNa52y0ZFyRf52bLguxYeYf1H9lPTrvosG1PUeHE8Wz13De7Y56jeYo
         PYoq+6open/9h98OforJKmMh9EdRjGb5nEttQUKVDhEfQ384Fgvmh/US+6eCPxbZvYyE
         cDUEDKiea7Go2al3j7K7q6gBOe9hJ/wcKgslgnqMYQPnITuweCpIaXDHSr21Plsz65By
         b7MA==
X-Gm-Message-State: APuU4Z/xWBRKRFx5qBZqugwEKHeekT6toy9ONwO97+ZFdjrCUh3HwXQv
	bUX4PBlzrIeMi1gmH0pulJ3aMYRdLeuSPIHhx7qFDFohy914p0aikUjBKLI8SmLCXNlNrQ4nqhZ
	XiQiBT5KXrhCTC/fBHnntQ9OBHrXSjEuIEoc0wv9N706eAOgLTcQ+xjvGQq4Cpypi/6iOUHsIkP
	vMt1YyY+4JZKdS4mlLy9P9Jv0Y6CeS4Ecb
X-Received: from iobbk17.prod.google.com ([2002:a05:6602:4011:b0:9c4:b80b:7605])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1620:b0:71b:d0b0:4d54
 with SMTP id 006d021491bc7-71c623dcc34mr5352638eaf.69.1797217189741; Sun, 13
 Dec 2026 18:59:49 -0800 (PST)
Date: Mon, 14 Dec 2026 13:59:39 +1100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214025941.767479-1-tweek@google.com>
Subject: [PATCH userspace v3 0/2] Fix and warn on negative-only type sets
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: selinux@vger.kernel.org
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	James Carter <jwcart2@gmail.com>, Petr Lautrbach <lautrbach@redhat.com>, 
	"=?UTF-8?q?Christian=20G=C3=B6ttsche?=" <cgzones@googlemail.com>, Inseob Kim <inseob@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This series addresses two related issues with negative-only type sets
such as "{ -TYPE1 }" (and "~{ -TYPE1 }"): a semantic divergence between
libsepol's expansion and CIL conversion paths, and a silent pitfall for
policy authors.

Changes since v2
----------------

- Rebased onto main (b0e245aa).
- Patch 1: unchanged.
- Patch 2: remove the check_type_set() call from define_role_types() to
  leave accumulated role-types declarations out of the warning.  Because
  role->types merges across statements in the same scope (and across
  modules' global tables when linked via link_modules()), checking after
  each statement produced order-dependent false positives (and failed
  under -E) when a negative-only statement preceded positive types, and
  "*" and "~" are already disallowed in role-types statements.  Updated
  checkpolicy/tests/test_negative_typeset.sh to expect clean builds for
  role-types declarations and added both positive-first and
  negative-first orders alongside the existing positive-first test.

Changes since v1
----------------

- Rebased onto v3.12 (c8a3d306).
- Patch 1: unchanged.
- Patch 2: pass the rule's self/notself flags into check_type_set() at
  all target-set call sites (AV rules, xperms, compute_type, and
  filename_trans) so rules such as "allow a_t { self -b_t }:file write;"
  and "neverallow a_t ~{ self -b_t }:file write;" do not emit false
  warnings or fail under -E; added test cases covering these scenarios.

1. Divergence between expand.c and module_to_cil.c
--------------------------------------------------

In SELinux policy language, "-" performs set subtraction from the
positive types listed in the same set, rather than set complement ("~").
Currently, libsepol's monolithic expansion path (expand.c) and CIL
conversion path (module_to_cil.c) disagree on how negative-only type
sets are evaluated:

- libsepol/src/expand.c:type_set_expand() computes (empty \ {TYPE1}) =3D
  empty, so the rule is a no-op.
- libsepol/src/module_to_cil.c:cil_print_attr_strs() omits the
  "(and ...)" wrapper when the positive set is empty and emits
  "(typeattributeset base_typeattr_1 (not (TYPE1 )))", treating
  "{ -TYPE1 }" as "~TYPE1" (all types except TYPE1).

Beyond causing monolithic checkpolicy and checkpolicy -C / semodule to
disagree on the same policy, this also undermines checkpolicy's ban on
complemented allow rules: checkpolicy rejects "allow ~TYPE1 ...", yet
accepts "allow { -TYPE1 } ...", which grants nothing under expand.c but
grants access to every type except TYPE1 when converted to CIL.

Two related edge cases in cil_print_attr_strs() also diverge from
expand.c: "~{ -TYPE1 }" emits "(not (not (TYPE1 )))" instead of "(all)",
and TYPE_STAR with a non-empty negset emits invalid "(all)(not (...))"
instead of "(not (...))".

2. Silent pitfall for policy authors
------------------------------------

Because "{ attr -foo }" is a common idiom in SELinux policy, authors
occasionally omit the positive set and write "{ -foo }" when they intend
the set complement "~foo" (all types other than foo).  This mistake is
easy to miss in code review and has surprising, silent consequences:

- Checkpolicy accepts "{ -foo }" without any warning or error.
- Under expand.c (and under CIL once patch 1 aligns the two paths),
  "{ -foo }" evaluates to the empty set.  In a neverallow rule (e.g.
  "neverallow { -domain } ..."), the assertion silently becomes a no-op
  and provides no protection, while still looking like a valid invariant
  to readers.
- Previously, the bug in module_to_cil.c masked the mistake whenever
  policies were checked through CIL, while monolithic checkpolicy (and
  tools built on expand.c) silently ignored the rule.
- Similarly, "~{ -foo }" silently expands to all types rather than foo.

Warning when a parsed type set has a non-empty negative set without any
positive types (and without "*") catches this mistake at compile time,
while leaving standard cases that are non-empty or legitimately expand
to an empty set (such as "{ self -foo }", "{ -self }",
"{ empty_attr -foo }", or "{ foo -foo }"), as well as accumulated
role-types declarations, unaffected.

Series overview
---------------

1. libsepol: align module_to_cil type/role set handling with expand.c
   Updates cil_print_attr_strs() to match type_set_expand() and
   role_set_expand() for empty/negative-only, complemented empty, and
   star-with-negset sets, and adds CUnit regression tests.

2. checkpolicy: warn on negative-only type sets
   Emits a warning via yywarn() when a type set has no positive types
   (and no "*") alongside a non-empty negative set (taking target
   RULE_SELF / RULE_NOTSELF flags into account, and excluding
   accumulated role-types declarations), with regression tests.
   yywarn() is used rather than yyerror() to avoid breaking
   existing/frozen policies on upgrade while still failing builds that
   pass -E / --werror (happy to switch to yyerror() if preferred).

Tested with `make test` across checkpolicy, libsepol, and secilc under
gcc, clang, and gcc with ASan/UBSan.

Minimal reproducer (expand.c vs module_to_cil.c divergence)
-----------------------------------------------------------

Given the following 11-line policy (poc.conf):

    class CLASS1
    sid kernel
    class CLASS1 { PERM1 }
    type TYPE1;
    type TYPE2;
    allow TYPE2 self:CLASS1 PERM1;
    neverallow { -TYPE1 } self:CLASS1 PERM1;
    role ROLE1;
    role ROLE1 types { TYPE1 TYPE2 };
    user USER1 roles ROLE1;
    sid kernel USER1:ROLE1:TYPE1

Before this series, compiling directly with checkpolicy (expand.c)
succeeds silently because the neverallow expands to the empty set:

    $ checkpolicy -o policy_mono.bin poc.conf
    $ echo $?
    0

Converting to CIL and compiling with secilc (module_to_cil.c) fails the
neverallow assertion because module_to_cil emitted "(not (TYPE1 ))":

    $ checkpolicy -C -o poc.cil poc.conf && \
      secilc -M false -f /dev/null -o policy_cil.bin poc.cil
    neverallow check failed at poc.cil:30 from poc.conf:7
      (neverallow base_typeattr_1 self (CLASS1 (PERM1)))
        <root>
        allow at poc.cil:27
          (allow TYPE2 self (CLASS1 (PERM1)))

    Failed to generate binary
    Failed to build policydb
    $ echo $?
    255

Thi=C3=A9baud Weksteen (2):
  libsepol: align module_to_cil type/role set handling with expand.c
  checkpolicy: warn on negative-only type sets

 checkpolicy/Makefile                          |   1 +
 checkpolicy/policy_define.c                   |  26 ++
 checkpolicy/tests/test_negative_typeset.sh    | 272 ++++++++++++++++++
 libsepol/src/module_to_cil.c                  |  69 +++--
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-module-to-cil/typeset-comp.conf      |  24 ++
 .../policies/test-module-to-cil/typeset.conf  |  34 +++
 libsepol/tests/test-module-to-cil.c           | 268 +++++++++++++++++
 libsepol/tests/test-module-to-cil.h           |  10 +
 9 files changed, 682 insertions(+), 24 deletions(-)
 create mode 100644 checkpolicy/tests/test_negative_typeset.sh
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset-comp=
.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset.conf
 create mode 100644 libsepol/tests/test-module-to-cil.c
 create mode 100644 libsepol/tests/test-module-to-cil.h

--=20
2.56.1.987.g2ec0ab4260-goog

