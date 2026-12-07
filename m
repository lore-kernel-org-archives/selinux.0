Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611073;
	b=toiskduvEeuYF1/MHekhbfFmpzmtqDXm6DSbkA4xuat9tNZ1k4r3j39i+C9AX2dbmh+v
	 4UDbBjE5+eKQypJD21ushdVr29ut9WzdR9QmGFjLhz6VVdgR3Wa0LAREX2h9uCvf8HD3S
	 YVtQst/6r80y3c5td+8sGyBUSP8GipFyRZkW3IOfVmweelIyL+wL6HEIVd8NOYqTCwGhz
	 D+g0joPm8K2/JaYH/a3Q0R4/8uRiQNyI5/85S2mGEk93bu5NF4oWb4tCI1DGnDzlfdKkM
	 cV9YpxwXCA7ryj3urGBLQGBEfBQi/Olg8bldPjyfNrCtFLu+RPwk/1X+w1JqGXFmVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5x5exlS0uILVWcJXWwRAfH/3Eo61bKKsojP7dVY6GlQ=;
	b=hFRta0s1mLsIE+3cOvGgx15yPEF2A4JWpw3qmdCscv9eZqZFcrr5Bbg2RlPQaWUX2GXW
	 BNFiurGqh0dp2jPnR0kD452QYTTKSWqNRWUEj4e4sxmVbgDLnZKmH339yeoM2jVjIuHow
	 H4WkacBcScREUZ4FN4b7fcXYDYdysbMoyLJcBxbecEjCTdjC8Y8wrt+/EaZqrpYcw59dS
	 1I4UMxvaQSGk99p/9AFGCyF8JhMkdcYjY19z/MuJRtUu3F4+zsZi4u+Vdk9EsGW7VFW+F
	 1Bpx626xks+lBde9o9YterzmlFlitlpOw0uHKlytTj9RkfXGuhFMYS/FjokKmjL2J3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="i09/x1n1";
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67016606A322
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 02:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67016606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i09/x1n1
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-7150e6da54bso3302544eaf.1
        for <selinux@vger.kernel.org>; Sun, 06 Dec 2026 18:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796611072; x=1797215872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5x5exlS0uILVWcJXWwRAfH/3Eo61bKKsojP7dVY6GlQ=;
        b=i09/x1n1lte3/R7PAMYAyqyr5TxulY6pEszHi51Xg5obid6IicVsZfe6Gnl1Or5/je
         nrpM9e/yQNjzWITqaLSs+48zMunTqAaqXJt8TKhzLfB2FaKqueSCS4lfPcunhbmtPfbQ
         QEHE3Lh5YjHQI+8f2f1jfwrYB5VPcV3f4c7RogxU3pQpDfjpSGZHm5ixP+JKelxklp9y
         MsdkiUQY3bxfSFjXtplGFmlcfyC3Q27G/D30iCGcum+oGvsHyVcsx5nIEyl2nUh8Dgot
         CDifLLJCP1qdPmPvIjM2Hpj53UYhbVm6Duon21Jd4HV4yLbfNCRrtshSwNmf8RUQ0Dlv
         fCYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611072; x=1797215872;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5x5exlS0uILVWcJXWwRAfH/3Eo61bKKsojP7dVY6GlQ=;
        b=zIkdwK14BnciUYQYGTaD9DtRdM1NEb9Jb+PBr8IUi7bPOF2UgQtjPuQ1mWMQkLZEUu
         ZNDA+RccAqq6VES9KUH3EuzK8Wo4p9pUnssn1N3h9pUcNHdDXOdN7HCU6VCLjnvbfsP2
         7uitvN9zBsYewH1QEKlVRs9me8hsSixMXgEhA8NAAVHhOebYXeT4uyY1ihoULo/PHrxN
         kR4p1Go7DvJehuZFFyFl5DZnbc9Q1eglJdm7q8pvwCxBK4W17y8ygwtRSJcK61sQqrfS
         gXcAVBSP9HxAnei+9HIQzzsXrx9Wp0cFSbO4Z5DfIS59AlFlO5+Lci2fgcMxKxdkW85C
         RVEg==
X-Gm-Message-State: APuU4Z/yBcwcsQFL3g0I0ajLbWVQAzp8nGufsXEibFU/Fa5oKpMvaMlj
	62HnZ7LGnwZTByHaEr6JJJFdSNP6cNu6GMhQxvwSn7lw9kDhzQUcBWPkuq9xnYZNna9FOIbip66
	umFZWLbRTXB6vNBB/1pkznHKpU7U9wvzyT3EkX7diNXVUSm1x1VDnSoMNIa8ppHPVDFXy1tE2tK
	BhnUY3BnSyC0HJh70CB9h0wxTNAKX5NeeS
X-Received: from oatn2-n2.prod.google.com ([2002:a05:687c:7c2:20b0:49d:c9d1:cba3])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:339b:20b0:71b:78f3:1e84
 with SMTP id 006d021491bc7-71bf20882edmr5210268eaf.45.1796611072033; Sun, 06
 Dec 2026 18:37:52 -0800 (PST)
Date: Mon,  7 Dec 2026 13:37:42 +1100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207023744.597805-1-tweek@google.com>
Subject: [PATCH userspace v2 0/2] Fix and warn on negative-only type sets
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
"{ empty_attr -foo }", or "{ foo -foo }") unaffected.

Series overview
---------------

1. libsepol: align module_to_cil type/role set handling with expand.c
   Updates cil_print_attr_strs() to match type_set_expand() and
   role_set_expand() for empty/negative-only, complemented empty, and
   star-with-negset sets, and adds CUnit regression tests.

2. checkpolicy: warn on negative-only type sets
   Emits a warning via yywarn() when a type set has no positive types
   (and no "*") alongside a non-empty negative set (taking target
   RULE_SELF / RULE_NOTSELF flags into account), with regression tests.
   yywarn() is used rather than yyerror() to avoid breaking
   existing/frozen policies on upgrade while still failing builds that
   pass -E / --werror (happy to switch to yyerror() if preferred).

Tested with `make test` across libsepol, checkpolicy, and secilc under
gcc, clang, and gcc with ASan/UBSan, as well as `make check-format`.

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
 checkpolicy/policy_define.c                   |  27 ++
 checkpolicy/tests/test_negative_typeset.sh    | 267 +++++++++++++++++
 libsepol/src/module_to_cil.c                  |  69 +++--
 libsepol/tests/libsepol-tests.c               |   2 +
 .../test-module-to-cil/typeset-comp.conf      |  24 ++
 .../policies/test-module-to-cil/typeset.conf  |  34 +++
 libsepol/tests/test-module-to-cil.c           | 268 ++++++++++++++++++
 libsepol/tests/test-module-to-cil.h           |  10 +
 9 files changed, 678 insertions(+), 24 deletions(-)
 create mode 100644 checkpolicy/tests/test_negative_typeset.sh
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset-comp=
.conf
 create mode 100644 libsepol/tests/policies/test-module-to-cil/typeset.conf
 create mode 100644 libsepol/tests/test-module-to-cil.c
 create mode 100644 libsepol/tests/test-module-to-cil.h

--=20
2.56.1.915.g69d5ec7298-goog

