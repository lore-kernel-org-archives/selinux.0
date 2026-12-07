Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611085;
	b=WNhw2o3i27mpCQ8Fkg+Z8JNcbyfvOR489dAV+fmfk4+svnxiH7B1j/J3TQx/bDH9FAlj
	 IMrUwzHHZ4J4DrnhlhziYV5KeNmjKQ8e90FOsYlY5lDtoxHwoNABai/bE6bZ2ROtDUNAE
	 TosDlpMk2w+I0yHtoyxpDxPQOuWHuvipAUESHLAV+W/Jhroo2PqVX8AsYOndX0IrpqTh4
	 j7tILL1TTe4QTfSaZ/uv0YDKO104cUYPYpPw39HDPbCaQZ6G5eVX8wlTKoL8Y80YGRVTy
	 sO5g935D7g21qqylEqvry1ijumVtiP755d8q3a5ZTHwL8T0L1lL+WuRTBdesunJ5tZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=QRalPuYXGHDnbRVNfyWRLWeRF0R8RdmSiZwp6YFErFs=;
	b=lkl5ih2wad4rjYqUjJn4RAiIZaqopeic5cI/dc+INOVxfSWZAOmnC9mwwU0X4VCc7iuB
	 IPlXP+ZaF/VoEurhz/QqMLw/POe5ss7LXz14NqVGI/0n9+t8CpZMsS85Hg2skQfGIVz2J
	 C/rWJCobquNqAI40fYw4PmlwZR3v+pQohMVM0cHSnP9nrBc6DezJEW1UIy5IKKYQ1bprG
	 xXhf150RV1rcT23xa8UgW4Wed9Dxp3p6ksheX42rG4cGvLwvIqxXlTfucHYWuV4Abehk1
	 wjL6PhovVybZGaOwtxAFJ0y0r0x8uoHDwoBfZUbCnd4Wfdrnic0DzVnnzP8vhGFJyhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tweek.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CAT5cic9;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F0A606A322
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 02:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tweek.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CAT5cic9
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-466d41a1d9aso2815270fac.0
        for <selinux@vger.kernel.org>; Sun, 06 Dec 2026 18:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796611084; x=1797215884; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QRalPuYXGHDnbRVNfyWRLWeRF0R8RdmSiZwp6YFErFs=;
        b=CAT5cic9ebPyqkAZfAfqR9Ib0FSnKBkG1gmEzpVaNAN/+TsPXgdPVPCKNrrbTpf0Ig
         vT3jXQ0CdVyePOggu7g+Xgfr3XOZ7Xpc39GUK3POFARnZkmRg+IorZ5Kf1VedoAzvdyj
         M8RoChlc8dw5cFR4f5/KBpLlpLFpRM93rJRqZqxiONm3ndun77KU8Fn1Uo8LOv//59fs
         rTuS2IvhMXbX7vJboO+S8CTqFQcfZWu69uncP0ZySRjKpr9osISTexMnop6VBwsEo2AA
         432gQ7++UM4VDG/89YPyx/8hKKWUJbD6USOo/RU8KE6FmUHLUF72OBAcqF9HmoRID6Ui
         PFCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611084; x=1797215884;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRalPuYXGHDnbRVNfyWRLWeRF0R8RdmSiZwp6YFErFs=;
        b=f5iGO51PaBqJSJ5S8BVoyAn6M5/zqGu/KBOlDUBQgs7hHRlWIiXFDdaS5aHCMDlK34
         yy0eSknzA3+XXehj9YsQQ96O1iNltKmE8OeZcPcjCHaVnRrToWs2EoMt7OSJpD4yjfsN
         3xxI9NaTNfQlLiYd+sb7iZMxG+6XfMrukLhz7tGYSbA1QtffSKHo513EhW0J0jYF4jX6
         CcQcqh7V0Xlb0XoMcjrCgBU4xLNUFcv5l/Mv7V3fUqyiQeFaXSLqJ6EX07Kz9E3KcxIs
         wGEu6v4wLBGFT3/sQtI1XJIXq2q8kpqPpIP3UIyzFadQPmj/NJ0u72v6rV8vhNd4dwch
         TLtw==
X-Gm-Message-State: AB4q+uFLaxpxua1aHeKxsODEYPxsU/YhLy8YehiCjXdHWjxIugWu/NzT
	6Z4Ib5nHsHRJlsZXKski/VWjyUIqsUXucBzpGr+HNCkquhmmMkTRhUeIQYeURuC3Hs9hpVfPQP3
	cfuYAmxjfmIbGW8QaIR5ylDdfvXL9FS6WH+f3kRJolCm+i0nLTVgqtJ49oiJFqc0KTBYQa2HWm+
	gWCxfEQRgPUpUgzpXM/mdzCVe6SHeUuGR4
X-Received: from oafe1.prod.google.com ([2002:a05:6870:9201:b0:4a7:13ab:40d9])
 (user=tweek job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6870:212:b0:47c:4f69:3f1f
 with SMTP id 586e51a60fabf-4e3d5d35507mr8156730fac.14.1796611083973; Sun, 06
 Dec 2026 18:38:03 -0800 (PST)
Date: Mon,  7 Dec 2026 13:37:44 +1100
In-Reply-To: <20261207023744.597805-1-tweek@google.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207023744.597805-1-tweek@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207023744.597805-3-tweek@google.com>
Subject: [PATCH userspace v2 2/2] checkpolicy: warn on negative-only type sets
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

Add a regression test script covering AV rules, extended permission
rules, transition rules, role-types statements, checkmodule -m, and
valid set-subtraction/complement controls (including self/notself
target sets, empty attributes, and self-canceling sets).

Signed-off-by: Thi=C3=A9baud Weksteen <tweek@google.com>
---
 checkpolicy/Makefile                       |   1 +
 checkpolicy/policy_define.c                |  27 +++
 checkpolicy/tests/test_negative_typeset.sh | 267 +++++++++++++++++++++
 3 files changed, 295 insertions(+)
 create mode 100644 checkpolicy/tests/test_negative_typeset.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 9d5b7123..9d0c69d6 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -57,6 +57,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_conditional_count.sh
 	./tests/test-type-enabled
 	sh ./tests/test_multiple_decls.sh
+	sh ./tests/test_negative_typeset.sh
=20
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 349cd355..b99666ea 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -1729,6 +1729,21 @@ oom:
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
@@ -1761,6 +1776,7 @@ static int define_compute_type_helper(int which, avru=
le_t **rule)
 		if (set_types(&avrule->stypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -1775,6 +1791,7 @@ static int define_compute_type_helper(int which, avru=
le_t **rule)
 		if (set_types(&avrule->ttypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	if (read_classes(&tclasses))
 		goto bad;
@@ -2236,6 +2253,7 @@ static int define_te_avtab_xperms_helper(int which, a=
vrule_t **rule)
 			goto out;
 		}
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -2268,6 +2286,7 @@ static int define_te_avtab_xperms_helper(int which, a=
vrule_t **rule)
 			avrule->flags |=3D RULE_NOTSELF;
 		}
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	ebitmap_init(&tclasses);
 	ret =3D read_classes(&tclasses);
@@ -2867,6 +2886,7 @@ static int define_te_avtab_helper(int which, avrule_t=
 **rule)
 			goto out;
 		}
 	}
+	check_type_set(&avrule->stypes, 0);
 	add =3D 1;
 	while ((id =3D queue_remove(id_queue))) {
 		if (strcmp(id, "self") =3D=3D 0) {
@@ -2903,6 +2923,7 @@ static int define_te_avtab_helper(int which, avrule_t=
 **rule)
 			avrule->flags |=3D RULE_NOTSELF;
 		}
 	}
+	check_type_set(&avrule->ttypes, avrule->flags);
=20
 	ret =3D read_classes(&tclasses);
 	if (ret)
@@ -3092,6 +3113,7 @@ int define_role_types(void)
 		if (set_types(&role->types, id, &add, 0))
 			return -1;
 	}
+	check_type_set(&role->types, 0);
=20
 	return 0;
 }
@@ -3330,6 +3352,7 @@ int define_role_trans(int class_specified)
 		if (set_types(&types, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&types, 0);
=20
 	if (class_specified) {
 		if (read_classes(&e_classes))
@@ -3532,6 +3555,7 @@ int define_filename_trans(void)
 		if (set_types(&stypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&stypes, 0);
=20
 	self =3D 0;
 	add =3D 1;
@@ -3548,6 +3572,7 @@ int define_filename_trans(void)
 		if (set_types(&ttypes, id, &add, 0))
 			goto bad;
 	}
+	check_type_set(&ttypes, self ? RULE_SELF : 0);
=20
 	if (read_classes(&e_tclasses))
 		goto bad;
@@ -6257,11 +6282,13 @@ int define_range_trans(int class_specified)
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
index 00000000..26204073
--- /dev/null
+++ b/checkpolicy/tests/test_negative_typeset.sh
@@ -0,0 +1,267 @@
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
+expect_conf_warn "role types negative-only" 0 \
+	"role ROLE2; role ROLE2 types { -TYPE1 };" "$WARN_EMPTY"
+
+expect_mod_warn "module allow negative-only" \
+	"allow { -TYPE1 } self:CLASS1 PERM1;" "$WARN_EMPTY"
+expect_mod_warn "module neverallow complemented negative-only" \
+	"neverallow ~{ -TYPE1 } self:CLASS1 PERM1;" "$WARN_COMP"
+expect_mod_warn "module role types negative-only" \
+	"role ROLE1 types { -TYPE1 };" "$WARN_EMPTY"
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
+expect_conf_clean "role types subtraction after positive types" 0 \
+	"role ROLE1 types { -TYPE2 };"
+expect_mod_clean "module set subtraction with positive attr" \
+	"allow { ATTR1 -TYPE1 } self:CLASS1 PERM1;"
+expect_mod_clean "module target self with negset" \
+	"allow TYPE1 { self -TYPE2 }:CLASS1 PERM1;"
+
+printf 'PASS %s negative-only type set tests\n' "$PASS"
--=20
2.56.1.915.g69d5ec7298-goog

