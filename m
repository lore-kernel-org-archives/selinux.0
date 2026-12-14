Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217199;
	b=IGpAUDc4dNlrGJfj3zjxvAhoRevup8tp6fniNg3rlYaYR5TFP7XLNQNE/nlhsrV01grZ
	 2jY4ROPFq4tisN6h071yJMpe2a8vQbptbdJTiIY3LCUOwy9a19lO65z0L0a1R6FFywSO3
	 dYr0gqJbghC51VPuWpEDkOngESr6xyYb3172G5vWWxfg9hIL52LG1bWSvbk9JYeDr19w4
	 bLiVyHlC00qeXgR3ekTOW7o2d4JHfhESIBRBw+GEYhhOauZB9Y5e0rTQbRU7YiEAt5EFL
	 y2tlEw9Xvhi+rTM0a1+4IV6Eb5jYmAvbzq24EZj/aCjnHnZSSqgvVlaGJE87AfA70Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=mP6kYLTzMJxlHophcpIs/PXjP9xMdWPBiTs8Crae1Nk=;
	b=Cw4tMtPCyk0Xe+ex61Bh7R7LQg5W4jfz+2wWttk3s3VDhuPTLjpHciqD1IuUy/P9PVya
	 JR6vJdYDrtC5oLa00U5CB/gM8pyteGEdok008unhpHbyILRDV7BUykhqtPwXBVQsLY6Cr
	 IxIaDKLdq/Y+vH/UScLeKw5mcIg45zfcj28ODHWl5syur7abjjA0HquArQ2gV6jqzx2V8
	 r7rvZsMempqQxB7QkK2JvBQ5FHyKjEOGDfHydGqxXtbr4iJnjr+4/HrhAiBGg7MnPwqKO
	 avO0C4OEklcRTZFaoRJHEqE6/2iZ/QM+uCSHIbTk+wyb2F7gKt17Dv0Zh1babZYwJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qPIkuKNE;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CEE606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 02:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CEE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qPIkuKNE
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so2467849fac.2
        for <selinux@vger.kernel.org>; Sun, 13 Dec 2026 18:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217198; x=1797821998; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mP6kYLTzMJxlHophcpIs/PXjP9xMdWPBiTs8Crae1Nk=;
        b=qPIkuKNEeMNhvOUFy77A3Jm3ND3qM7yDCwx6WCvmD31WXHNrSfK7iYUZHQN/gpVTB/
         lcUzpLw8YVXZGBSLLSxV+4QvZW4XfIxn+5U4+lXQROisb/P50hMotS1jPyONKCVktL7F
         89uuM1JVpAB8mVR0QrXWooDiy1ep4+N0jHQK4Qh1GRPH6XXl63r0CSLFdZeYug+DRGcG
         YmXbSgD0Spi4VZ4IgKsozyN2YSidIdgWXoa97nl4vgZ7WCmJfW9tne6Am/kZyOSWuNAY
         wyKVIlQS0AGOspgJCENdF+JVEUQONj1ix+lTILfwMLcI+gFHo5FSVFfC3veh4cku9lg5
         wmOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217198; x=1797821998;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mP6kYLTzMJxlHophcpIs/PXjP9xMdWPBiTs8Crae1Nk=;
        b=avObhrr4IHwjAk+9rRUKC/9OB6qhm3MHeKREj8zrdBo5Uf9ew7hv5hM7RGdVMGBB0r
         PmyBGYDjg7XT0ELxvp2l/8n1Quh6bSsRx7xx2MRRAP8DmXIsnJjIu2ApICd2XB0gSrjb
         EXiFRa6pH05my0vBtOUNfgLR2ogYULb19SWITgeYqLen68Wq8Ak2jp5naPdTOuNOPhd+
         p8iOh1IHEG05cgMmJGhWxTpgPrVjCOwP+Lv/JxoXZY4FEFkl/yLHRiHn680sh+9c1ePW
         04ZViaInpNibkVuz+hD56rRK5W4ODrs0ZlWrEfAU35lN7vpBT/iUvPAJYGwtwhNWfL8r
         NNsA==
X-Gm-Message-State: AB4q+uG3WpZsBbR7Lvy65NkTEwStyuhph+HpCh9HazFigHPEnB+lQFrE
	0oJKTDyr8gF15QWUAnDYHMej1V5a/klEF83hrviotxASq9lFc70rseV5AD3+E8Q6Z8R95651DLu
	pyUmm3Z9vZLzVkpj+c7nuewxehaHYVo6QqAdgyJR6u3MUXUui8VbOTE1UjBllQIGeBZRpMpZBJV
	NDE3jUp1C7U8iyLZJNIZ84FX2sqrgzOdYL
X-Received: from oamj19.prod.google.com ([2002:a05:6870:a0b3:b0:4fb:ea71:3e0c])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6871:c8ea:b0:464:574:5b1
 with SMTP id 586e51a60fabf-4fe249b7b68mr5710730fac.7.1797217197883; Sun, 13
 Dec 2026 18:59:57 -0800 (PST)
Date: Mon, 14 Dec 2026 13:59:41 +1100
In-Reply-To: <20261214025941.767479-1-tweek@google.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214025941.767479-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214025941.767479-3-tweek@google.com>
Subject: [PATCH userspace v3 2/2] checkpolicy: warn on negative-only type sets
From: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>
To: selinux@vger.kernel.org
Cc: "=?UTF-8?q?Thi=C3=A9baud=20Weksteen?=" <tweek@google.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	James Carter <jwcart2@gmail.com>, Petr Lautrbach <lautrbach@redhat.com>, 
	"=?UTF-8?q?Christian=20G=C3=B6ttsche?=" <cgzones@googlemail.com>, Inseob Kim <inseob@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Policy authors sometimes write "{ -foo }" expecting set complement
("~foo"), when in fact "-" is set subtraction from the positive set in
the same expression.  Without any positive types (and without "*"),
"{ -foo }" evaluates to the empty set and "~{ -foo }" evaluates to all
types, silently turning rules such as "neverallow { -foo } ..." into
no-ops.

Emit a warning via yywarn() when a parsed type set has an empty positive
set, a non-empty negative set, and does not have TYPE_STAR set.  Using
yywarn() avoids breaking existing policies on upgrade while still
failing strict builds that pass -E / --werror.

Because the check inspects the parsed type_set_t bitmaps before
expansion and takes the rule's self/notself flags into account on target
type sets, standard cases that are non-empty or legitimately expand to
an empty set are unaffected:
- Target sets containing "self" or "-self" (e.g. "{ self -foo }",
  "{ -self -foo }", "~{ self -foo }", "{ -self }", and "~self"), where
  self/notself is recorded in the rule flags rather than ttypes.types.
- Empty attributes (e.g. "{ empty_attr -foo }"), where the positive set
  contains the attribute symbol and types may be associated in other
  files or modules.
- Self-canceling sets (e.g. "{ foo -foo }" or "{ attr -foo }" when attr
  only contains foo), which can occur via macro expansion and already
  have identical empty semantics in expand.c and module_to_cil.c.

Accumulated role-types declarations (define_role_types()) are excluded
from this warning: role->types accumulates across statements within the
same scope (and across modules' global tables when linked via
link_modules()), so a negative-only "role r types { -foo };" may precede
or supplement positive types elsewhere.  Additionally, "*" and "~" are
already disallowed in role-types statements.

Add a regression test script covering AV rules, extended permission
rules, transition rules, checkmodule -m, excluded role-types
declarations (including both statement orders), and valid
set-subtraction/complement controls (including self/notself target sets,
empty attributes, and self-canceling sets).

Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 checkpolicy/Makefile                       |   1 +
 checkpolicy/policy_define.c                |  26 ++
 checkpolicy/tests/test_negative_typeset.sh | 272 +++++++++++++++++++++
 3 files changed, 299 insertions(+)
 create mode 100644 checkpolicy/tests/test_negative_typeset.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 4b5b7f10..dce23de8 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -59,6 +59,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_multiple_decls.sh
 	sh ./tests/test_typealias_optional.sh
 	sh ./tests/test_require_alias.sh
+	sh ./tests/test_negative_typeset.sh
=20
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index b1ee5331..5a1990aa 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -1738,6 +1738,21 @@ oom:
 	return -1;
 }
=20
+static void check_type_set(const type_set_t *set, uint32_t rule_flags)
+{
+	if (rule_flags & (RULE_SELF | RULE_NOTSELF))
+		return;
+
+	if (ebitmap_is_empty(&set->types) && !ebitmap_is_empty(&set->negset) &&
+	    !(set->flags & TYPE_STAR)) {
+		if (set->flags & TYPE_COMP) {
+			yywarn("complemented type set has no positive types and matches all typ=
es");
+		} else {
+			yywarn("type set has no positive types and evaluates to the empty set")=
;
+		}
+	}
+}
+
 static int define_compute_type_helper(int which, avrule_t **rule)
 {
 	char *id;
@@ -1770,6 +1785,7 @@ static int define_compute_type_helper(int which, avru=
le_t **rule)
 		if (set_types(&avrule->stypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -1784,6 +1800,7 @@ static int define_compute_type_helper(int which, avru=
le_t **rule)
 		if (set_types(&avrule->ttypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	if (read_classes(&tclasses))
 		goto bad;
@@ -2245,6 +2262,7 @@ static int define_te_avtab_xperms_helper(int which, a=
vrule_t **rule)
 			goto out;
 		}
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -2277,6 +2295,7 @@ static int define_te_avtab_xperms_helper(int which, a=
vrule_t **rule)
 			avrule->flags |=3D RULE_NOTSELF;
 		}
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	ebitmap_init(&tclasses);
 	ret =3D read_classes(&tclasses);
@@ -2876,6 +2895,7 @@ static int define_te_avtab_helper(int which, avrule_t=
 **rule)
 			goto out;
 		}
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -2912,6 +2932,7 @@ static int define_te_avtab_helper(int which, avrule_t=
 **rule)
 			avrule->flags |=3D RULE_NOTSELF;
 		}
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	ret =3D read_classes(&tclasses);
 	if (ret)
@@ -3339,6 +3360,7 @@ int define_role_trans(int class_specified)
 		if (set_types(&types, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&types, 0);
=20
 	if (class_specified) {
 		if (read_classes(&e_classes))
@@ -3541,6 +3563,7 @@ int define_filename_trans(void)
 		if (set_types(&stypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&stypes, 0);
=20
 	self =3D 0;
 	add =3D 1;
@@ -3557,6 +3580,7 @@ int define_filename_trans(void)
 		if (set_types(&ttypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&ttypes, self ? RULE_SELF : 0);
=20
 	if (read_classes(&e_tclasses))
 		goto bad;
@@ -6266,11 +6290,13 @@ int define_range_trans(int class_specified)
 		if (set_types(&rule->stypes, id, &add, 0))
 			goto out;
 	}
+	check_type_set(&rule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (set_types(&rule->ttypes, id, &add, 0))
 			goto out;
 	}
+	check_type_set(&rule->ttypes, 0);
=20
 	if (class_specified) {
 		if (read_classes(&rule->tclasses))
diff --git a/checkpolicy/tests/test_negative_typeset.sh b/checkpolicy/tests=
/test_negative_typeset.sh
new file mode 100644
index 00000000..ef6839c2
--- /dev/null
+++ b/checkpolicy/tests/test_negative_typeset.sh
@@ -0,0 +1,272 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=3D$(CDPATH=3D cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=3D${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+CHECKMODULE=3D${CHECKMODULE:-"${BASEDIR}/../checkmodule"}
+OUTDIR=3D$(mktemp -d "${TMPDIR:-/tmp}/negative-typeset.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+WARN_EMPTY=3D"type set has no positive types and evaluates to the empty se=
t"
+WARN_COMP=3D"complemented type set has no positive types and matches all t=
ypes"
+PASS=3D0
+
+write_conf() {
+	out=3D$1
+	mls=3D$2
+	extra=3D$3
+
+	{
+		printf '%s\n' \
+			'class CLASS1' \
+			'sid kernel' \
+			'class CLASS1 { PERM1 ioctl }'
+		if [ "$mls" =3D "1" ]; then
+			printf '%s\n' \
+				'sensitivity s0;' \
+				'dominance { s0 }' \
+				'category c0;' \
+				'level s0:c0;' \
+				'mlsconstrain CLASS1 { PERM1 } l1 =3D=3D l2;'
+		fi
+		printf '%s\n' \
+			'attribute ATTR1;' \
+			'type TYPE1, ATTR1;' \
+			'type TYPE2, ATTR1;' \
+			'allow TYPE1 self:CLASS1 PERM1;' \
+			'role ROLE1;' \
+			'role ROLE1 types { TYPE1 TYPE2 };'
+		printf '%s\n' "$extra"
+		if [ "$mls" =3D "1" ]; then
+			printf '%s\n' \
+				'user USER1 roles ROLE1 level s0 range s0 - s0;' \
+				'sid kernel USER1:ROLE1:TYPE1:s0 - s0'
+		else
+			printf '%s\n' \
+				'user USER1 roles ROLE1;' \
+				'sid kernel USER1:ROLE1:TYPE1'
+		fi
+	} > "$out"
+}
+
+expect_conf_warn() {
+	desc=3D$1
+	mls=3D$2
+	rule=3D$3
+	pattern=3D$4
+
+	conf=3D"$OUTDIR/policy.conf"
+	bin=3D"$OUTDIR/policy.bin"
+	err=3D"$OUTDIR/stderr.txt"
+	opts=3D""
+	if [ "$mls" =3D "1" ]; then
+		opts=3D"-M"
+	fi
+
+	write_conf "$conf" "$mls" "$rule"
+
+	rm -f "$bin"
+	# Without -E: succeeds with a warning on stderr.
+	"$CHECKPOLICY" $opts -o "$bin" "$conf" 2> "$err"
+	if ! grep -Fq "$pattern" "$err"; then
+		echo "FAIL ($desc): expected warning '$pattern'" >&2
+		cat "$err" >&2
+		exit 1
+	fi
+
+	rm -f "$bin"
+	# With -E: fails and produces no output file.
+	if "$CHECKPOLICY" $opts -E -o "$bin" "$conf" 2> "$err"; then
+		echo "FAIL ($desc): expected failure with -E" >&2
+		exit 1
+	fi
+	if [ -f "$bin" ]; then
+		echo "FAIL ($desc): unexpected output file on -E failure" >&2
+		exit 1
+	fi
+	if ! grep -Fq "$pattern" "$err"; then
+		echo "FAIL ($desc): expected error '$pattern' with -E" >&2
+		cat "$err" >&2
+		exit 1
+	fi
+
+	PASS=3D$((PASS + 1))
+}
+
+expect_conf_clean() {
+	desc=3D$1
+	mls=3D$2
+	rule=3D$3
+
+	conf=3D"$OUTDIR/policy.conf"
+	bin=3D"$OUTDIR/policy.bin"
+	err=3D"$OUTDIR/stderr.txt"
+	opts=3D""
+	if [ "$mls" =3D "1" ]; then
+		opts=3D"-M"
+	fi
+
+	write_conf "$conf" "$mls" "$rule"
+	rm -f "$bin"
+	if ! "$CHECKPOLICY" $opts -E -o "$bin" "$conf" 2> "$err"; then
+		echo "FAIL ($desc): unexpected failure with -E" >&2
+		cat "$err" >&2
+		exit 1
+	fi
+	if [ ! -s "$bin" ]; then
+		echo "FAIL ($desc): expected non-empty output" >&2
+		exit 1
+	fi
+
+	PASS=3D$((PASS + 1))
+}
+
+expect_mod_warn() {
+	desc=3D$1
+	rule=3D$2
+	pattern=3D$3
+
+	te=3D"$OUTDIR/testmod.te"
+	mod=3D"$OUTDIR/testmod.mod"
+	err=3D"$OUTDIR/stderr.txt"
+
+	cat > "$te" <<EOF
+module testmod 1.0;
+require {
+	attribute ATTR1;
+	type TYPE1, TYPE2;
+	role ROLE1;
+	class CLASS1 { PERM1 };
+}
+$rule
+EOF
+
+	rm -f "$mod"
+	"$CHECKMODULE" -m -o "$mod" "$te" 2> "$err"
+	if ! grep -Fq "$pattern" "$err"; then
+		echo "FAIL ($desc): expected warning '$pattern'" >&2
+		cat "$err" >&2
+		exit 1
+	fi
+
+	rm -f "$mod"
+	if "$CHECKMODULE" -m -E -o "$mod" "$te" 2> "$err"; then
+		echo "FAIL ($desc): expected failure with -E" >&2
+		exit 1
+	fi
+	if [ -f "$mod" ]; then
+		echo "FAIL ($desc): unexpected output module on -E failure" >&2
+		exit 1
+	fi
+
+	PASS=3D$((PASS + 1))
+}
+
+expect_mod_clean() {
+	desc=3D$1
+	rule=3D$2
+
+	te=3D"$OUTDIR/testmod.te"
+	mod=3D"$OUTDIR/testmod.mod"
+	err=3D"$OUTDIR/stderr.txt"
+
+	cat > "$te" <<EOF
+module testmod 1.0;
+require {
+	attribute ATTR1;
+	type TYPE1, TYPE2;
+	role ROLE1;
+	class CLASS1 { PERM1 };
+}
+$rule
+EOF
+
+	rm -f "$mod"
+	if ! "$CHECKMODULE" -m -E -o "$mod" "$te" 2> "$err"; then
+		echo "FAIL ($desc): unexpected failure with -E" >&2
+		cat "$err" >&2
+		exit 1
+	fi
+
+	PASS=3D$((PASS + 1))
+}
+
+# Negative-only type sets must warn (and fail with -E).
+expect_conf_warn "neverallow source" 0 \
+	"neverallow { -TYPE1 } self:CLASS1 PERM1;" "$WARN_EMPTY"
+expect_conf_warn "allow source" 0 \
+	"allow { -TYPE1 } self:CLASS1 PERM1;" "$WARN_EMPTY"
+expect_conf_warn "allow target" 0 \
+	"allow TYPE1 { -TYPE2 }:CLASS1 PERM1;" "$WARN_EMPTY"
+expect_conf_warn "neverallow complemented" 0 \
+	"neverallow ~{ -TYPE1 } self:CLASS1 ioctl;" "$WARN_COMP"
+expect_conf_warn "neverallowxperm source" 0 \
+	"neverallowxperm { -TYPE1 } self:CLASS1 ioctl 0x1;" "$WARN_EMPTY"
+expect_conf_warn "type_transition source" 0 \
+	"type_transition { -TYPE1 } TYPE2:CLASS1 TYPE1;" "$WARN_EMPTY"
+expect_conf_warn "filename type_transition source" 0 \
+	'type_transition { -TYPE1 } TYPE2:CLASS1 TYPE1 "foo";' "$WARN_EMPTY"
+expect_conf_warn "role_transition target" 0 \
+	"role_transition ROLE1 { -TYPE1 }:CLASS1 ROLE1;" "$WARN_EMPTY"
+expect_conf_warn "range_transition source" 1 \
+	"range_transition { -TYPE1 } TYPE2:CLASS1 s0;" "$WARN_EMPTY"
+
+expect_mod_warn "module allow negative-only" \
+	"allow { -TYPE1 } self:CLASS1 PERM1;" "$WARN_EMPTY"
+expect_mod_warn "module neverallow complemented negative-only" \
+	"neverallow ~{ -TYPE1 } self:CLASS1 PERM1;" "$WARN_COMP"
+
+# Valid type sets must compile cleanly with -E.
+expect_conf_clean "set subtraction with positive attr" 0 \
+	"allow { ATTR1 -TYPE1 } self:CLASS1 PERM1;"
+expect_conf_clean "set subtraction with empty attr" 0 \
+	"attribute EMPTY_ATTR; allow { EMPTY_ATTR -TYPE1 } self:CLASS1 PERM1;"
+expect_conf_clean "self-canceling set" 0 \
+	"allow { TYPE1 -TYPE1 } self:CLASS1 PERM1;"
+expect_conf_clean "set complement" 0 \
+	"neverallow ~TYPE1 self:CLASS1 ioctl;"
+expect_conf_clean "complemented subtraction with positive attr" 0 \
+	"neverallow ~{ ATTR1 -TYPE1 } self:CLASS1 ioctl;"
+expect_conf_clean "star wildcard" 0 \
+	"neverallow * self:CLASS1 ioctl;"
+expect_conf_clean "neverallow -self" 0 \
+	"neverallow TYPE1 { -self }:CLASS1 ioctl;"
+expect_conf_clean "neverallow ~self" 0 \
+	"neverallow TYPE1 ~self:CLASS1 ioctl;"
+expect_conf_clean "allow target self with negset" 0 \
+	"allow TYPE1 { self -TYPE2 }:CLASS1 PERM1;"
+expect_conf_clean "allow target negset with self" 0 \
+	"allow TYPE1 { -TYPE2 self }:CLASS1 PERM1;"
+expect_conf_clean "allowxperm target self with negset" 0 \
+	"allowxperm TYPE1 { self -TYPE2 }:CLASS1 ioctl 0x1;"
+expect_conf_clean "neverallow target self with negset" 0 \
+	"neverallow TYPE1 { self -TYPE2 }:CLASS1 ioctl;"
+expect_conf_clean "neverallow target -self with negset" 0 \
+	"neverallow TYPE1 { -self -TYPE2 }:CLASS1 ioctl;"
+expect_conf_clean "neverallow target complemented self with negset" 0 \
+	"neverallow TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl;"
+expect_conf_clean "neverallowxperm target -self with negset" 0 \
+	"neverallowxperm TYPE1 { -self -TYPE2 }:CLASS1 ioctl 0x1;"
+expect_conf_clean "neverallowxperm target complemented self with negset" 0=
 \
+	"neverallowxperm TYPE1 ~{ self -TYPE2 }:CLASS1 ioctl 0x1;"
+expect_conf_clean "type_transition target self with negset" 0 \
+	"type_transition TYPE1 { self -TYPE2 }:CLASS1 TYPE1;"
+expect_conf_clean "filename type_transition target self with negset" 0 \
+	'type_transition TYPE1 { self -TYPE2 }:CLASS1 TYPE1 "foo";'
+# Accumulated role-types declarations are excluded from the warning.
+expect_conf_clean "role types negative-only" 0 \
+	"role ROLE2; role ROLE2 types { -TYPE1 };"
+expect_conf_clean "role types subtraction after positive types" 0 \
+	"role ROLE1 types { -TYPE2 };"
+expect_conf_clean "role types positive then negative" 0 \
+	"role ROLE2; role ROLE2 types { TYPE1 TYPE2 }; role ROLE2 types { -TYPE2 =
};"
+expect_conf_clean "role types negative then positive" 0 \
+	"role ROLE2; role ROLE2 types { -TYPE2 }; role ROLE2 types { TYPE1 TYPE2 =
};"
+expect_mod_clean "module set subtraction with positive attr" \
+	"allow { ATTR1 -TYPE1 } self:CLASS1 PERM1;"
+expect_mod_clean "module target self with negset" \
+	"allow TYPE1 { self -TYPE2 }:CLASS1 PERM1;"
+expect_mod_clean "module role types negative-only" \
+	"role ROLE1 types { -TYPE1 };"
+
+printf 'PASS %s negative-only type set tests\n' "$PASS"
--=20
2.56.1.987.g2ec0ab4260-goog

