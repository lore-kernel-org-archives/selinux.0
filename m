Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437746;
	b=HwMgVoigbQp5mP0ZUt+ZjRBCTY0W4LpukhSL6vstdTt8dk/ixw2mTjcT8o8i6lTAumh8
	 wgRH2LoGPMVIODgxS40bwtLxoJRxm4UeNGHsSUzI1fIGjifBTkmatcmH+rWlduFdJd+rY
	 Yr0+UQQKS+HXl3DNI+1ch57RrntpLcxpnjo7n311uB2oRC9We5aV7iAAbc/17skWyvV/k
	 Nk2d41dYfD+qOBwcVsBj2IRr4KohDVluJKQb92GyuJvjNVW/O55flcfJ+KVQntYMUQpY/
	 t5MskBtnJctGeg7URVwGnzxSzsN4APuIhjfaOSVjImy+AfMEEK3rdKgFzf35awrx8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nlpIupxCtEKb4q7FmUic3S06d8FXJu7LFW5SWC6C6DI=;
	b=1OvaStZ6DD5Bby/86cn/d28k/8K6vnkN+Sol6WKj71cFJp5tGbGdV8b4FnOgiDbQg3Em
	 FWQelf9VzRJHzRD/wR/z3d4th7USoEs5zUUXVUt+ua9p0cS8XYkJdZxwjt3l1e5WKSu0t
	 pTpZ3nAZW6WTMuh1oSblLAHsC17pXCD4bBTwNnBASdE1ZAZF2GslwhTOIeFn/WLnuKvKO
	 UdWhO+ttWcxRx8h+ZNg/OBBRQlysidvnjeVC6hq0umF4YI5ZA406XNJi/hTepYlZ5jIiR
	 5DyaaKT1DKCKVJ34XARcNL6I0JCjzZ5TTVj6WYx7t75yibDKnwEW5dD4DzJ49meUX6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkMYDjkI;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30E2606A32C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkMYDjkI
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-923f5ac8741so21027746d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437745; x=1798042545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nlpIupxCtEKb4q7FmUic3S06d8FXJu7LFW5SWC6C6DI=;
        b=nkMYDjkIiHQRXT1vSnwHzTJIfA8Q1TC01FCNo5jpzWSR03ngUBlvE+VfxNLNseqR4s
         Qyu0IBhfjxj+7bHAQmPPvOredayQ5PYfnfA97oBqZv6duvJil95akNknWo3mfRRbOqyV
         8bdnbE7ZJ763Wm8XwmQrv9Yr/pHlUrbipBRQu6vy+rlSjdpVeyb2YX43lL7dOinLGHvs
         UfHH4LiHM0YmgQEX7WJBMtgs/kjSJC3xNujVgN9TIqE5Vej6aBmlzunpjwqJuMOKJwTK
         IzwLoWU98JTkwWlNS9bsMr82K/uIE6Dp66fEdIc2o+a2QVQIHwrFTIMdWapNfUOlFlcQ
         NoYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437745; x=1798042545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nlpIupxCtEKb4q7FmUic3S06d8FXJu7LFW5SWC6C6DI=;
        b=y0wCBBQf8mZFu5yj6ZprJGXgOXXlxI+Yyukf4quFnWyo8t+MJo+Uv2ADU8HzOX31mZ
         WOyZekRTNhDf/xHr+NbDayHzdDjV1yC7+UYyTtbJ+4b9zJkfO4/+sq1gptsNxkN9o1HR
         XS/c0+xqVuQthwuX4MhtER0VMBKl5VXjzOCLZI2A6nFRblClEvViZQNaWMl1cv9dyYdm
         r7OKh8JSWI8VfMUQJk3XDPUZYd2/LS5D6NTEeCqXkl7kB0AhkNfkpIlxsk507LvUIf7q
         TvLwqF4/eakHuMBCZZ4yquGfNtEHoNfGfNVOPdXoU3OBOfW/bbEWzbZHLnL4dcwAGIwN
         YvbQ==
X-Gm-Message-State: AB4q+uEVX2B2iXGZ0FjN8TECLbA+X41xFwAOXwmoGVpry/WdD/afwllU
	yz5OnknMzwAPeomRmVoOu6inxNzBz2WSZwHftwZRlF220dmgWWzLQDUMAAkNlvBZ
X-Gm-Gg: AZFdTZfjbNkIAnX+zpYMy8sa6H3giuUja54ckqOlbtfaICdjo5DKinSXlFLarxahYoL
	Ax/uMgEpmIK0SXmdIZe7MvsyueonLuNHmHwmh1T260GfhDU6aXQYnkx3tTjLUOJTsqnwI3WmLDy
	SBCrwcjcQ5glnNWf66Sy8jRFcZwK6SPVvguhBaB9lts2gDuyjsrjfp0DT4KaSpnD9l/ueq44l2h
	pdCr+ZKWFTPf+lHUwJ6yhlUxzQME72Mgeu2tZcywh+WOhu44iz5tqDnHWuLnHPbUiefcu3L4Ph6
	ucSAK9DMBnCxjH5+FNpJXSO64VXSljOSk5mlY4YbI00DLeF5wugOTlQxeuinaPQr382qG9grhqD
	hJiDOuYiKTuUEe/aG7XWpZfzUDcvOcIPbNAhG3OYOkqOVOqsW+YJ4qYUYcULktdn9Fd2HFAMy06
	axMlz58V+7fXh+Qa5oMwX8ie9uS2MTWR0qLWfhdetQ4ERPCn/3c4gjgLd17dqkeTQ3mTUAf24tS
	OkaD1nPzN3J4JQ9QRTrwBqi3RWfOBIgGzbCCQ3g6vaj9GOV9G43mX53f+I39/thAbyOo2iz2tqs
	BUSk83ojAU1KCFBdPqKAkxwVlBiarok1Fnj0b6ynVxy4XnqdxgsWVK/XQWDO94Le662B6APV9gm
	8MSrvPTYdsMKiwUpIuv8U+vM/1OpSwFqo82qzs2xt1QoDpo3XMWZxBKo8dkyskeGWxhPoTdZ7ig
	bGzALAIQhkTb+BZuKWeLWcNT14gzhbV++BJvKq5JmmwuQoJrE0Oaiz/MvBdNAXh595Z1bQ
X-Received: by 2002:a05:6214:4886:b0:91e:b505:c2b7 with SMTP id 6a1803df08f44-9243595f8c9mr55565186d6.53.1797437744511;
        Wed, 16 Dec 2026 08:15:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 27/34] libsepol,checkpolicy: honor optional blocks for permissive and neveraudit
Date: Wed, 16 Dec 2026 11:15:02 -0500
Message-ID: <20261216161510.920406-27-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A permissive or neveraudit statement in an optional block takes effect
even if the block is disabled:

    type app_t;
    optional {
        require { type debug_tools_t; }   # declared nowhere
        permissive app_t;
        allow app_t conf_t:file write;
    }

The allow rule is dropped, but app_t is permissive in the kernel policy.
define_permissive() and define_neveraudit() set the flag on the type
datum of the policy-wide symbol table, so nothing ties it to the block.
Expansion copies the flags of every enabled type, linking ORs the flags
of a module's types into the base, and pp writes typepermissive outside
of the optional. The same policy written in CIL is not affected.

Handle these flags like bounds, see commit e6def3e7486f ("Fix problem
with bounds statements in optional blocks"): set them on the type datum
of the current avrule_decl, which is the policy-wide one only at the
global level, and when expanding copy them to the kernel policy for the
enabled decls. When linking, leave the flags of a decl's type datum on
the copied decl instead of merging them into the base type. module_to_cil
needs no change, it already writes the types of a decl inside of its
optional.

Both statements accept a type alias, which get_local_type() does not
return, so resolve it to its primary type first. As a side effect pp no
longer loses a permissive or neveraudit statement that names an alias
declared in the same module.

module_to_cil now writes a type named by such a statement in an
optional block twice as a requirement of the block, because the type
also has a datum in the decl's own symbol table now. typebounds in an
optional block has always done the same; CIL takes the union, so the
output is unchanged in effect.

Statements outside of optional blocks behave as before. So do modules
compiled by an older checkmodule, which carry the flag in the policy-wide
symbol table: they have to be recompiled to get the fix.

Add a checkpolicy test for statements at the global level and in
enabled, disabled, nested and else blocks, and a libsepol test that
links a module into a base and expands the result.

Reference: ANT-2026-7EQUYONA
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |  1 +
 checkpolicy/policy_define.c                   | 40 +++++++++-
 checkpolicy/tests/test_permissive_optional.sh | 68 +++++++++++++++++
 libsepol/src/expand.c                         | 47 ++++++++++++
 libsepol/src/link.c                           |  9 ++-
 libsepol/tests/libsepol-tests.c               |  2 +
 .../tests/policies/test-permissive/base.conf  | 51 +++++++++++++
 .../policies/test-permissive/module.conf      | 30 ++++++++
 libsepol/tests/test-permissive.c              | 75 +++++++++++++++++++
 libsepol/tests/test-permissive.h              | 10 +++
 10 files changed, 328 insertions(+), 5 deletions(-)
 create mode 100644 checkpolicy/tests/test_permissive_optional.sh
 create mode 100644 libsepol/tests/policies/test-permissive/base.conf
 create mode 100644 libsepol/tests/policies/test-permissive/module.conf
 create mode 100644 libsepol/tests/test-permissive.c
 create mode 100644 libsepol/tests/test-permissive.h

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 8583b354a59c..c26081ded1df 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -62,6 +62,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_negative_typeset.sh
 	sh ./tests/test_neverallow_notself.sh
 	sh ./tests/test_empty_complement.sh
+	sh ./tests/test_permissive_optional.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index b2a9cc50448c..d2e0bd81c339 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -213,6 +213,40 @@ cleanup:
 	return ret == 1 ? 0 : -1;
 }
 
+/*
+ * Set flags of a type on its datum of the current avrule_decl, as
+ * define_typebounds_helper() does for bounds, so that they only take
+ * effect if the enclosing optional block is enabled.
+ */
+static int set_local_type_flags(type_datum_t *t, uint32_t flags)
+{
+	char *id;
+	uint32_t value, i;
+
+	/* resolve an alias, which may be one of another alias, to its type */
+	for (i = 0; i < policydbp->p_types.nprim; i++) {
+		if (t->flavor != TYPE_ALIAS && t->primary)
+			break;
+		value = (t->flavor == TYPE_ALIAS) ? t->primary : t->s.value;
+		t = policydbp->type_val_to_struct[value - 1];
+	}
+
+	value = t->s.value;
+	id = strdup(policydbp->p_type_val_to_name[value - 1]);
+	if (!id) {
+		yyerror("Out of memory!");
+		return -1;
+	}
+	t = get_local_type(id, value, 0);
+	if (!t) {
+		yyerror("Out of memory!");
+		return -1;
+	}
+	t->flags |= flags;
+
+	return 0;
+}
+
 int define_permissive(void)
 {
 	char *type = NULL;
@@ -249,7 +283,8 @@ int define_permissive(void)
 		goto out;
 	}
 
-	t->flags |= TYPE_FLAGS_PERMISSIVE;
+	if (set_local_type_flags(t, TYPE_FLAGS_PERMISSIVE))
+		rc = -1;
 
 out:
 	free(type);
@@ -292,7 +327,8 @@ int define_neveraudit(void)
 		goto out;
 	}
 
-	t->flags |= TYPE_FLAGS_NEVERAUDIT;
+	if (set_local_type_flags(t, TYPE_FLAGS_NEVERAUDIT))
+		rc = -1;
 
 out:
 	free(type);
diff --git a/checkpolicy/tests/test_permissive_optional.sh b/checkpolicy/tests/test_permissive_optional.sh
new file mode 100644
index 000000000000..adf78aa97812
--- /dev/null
+++ b/checkpolicy/tests/test_permissive_optional.sh
@@ -0,0 +1,68 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/permissive-optional.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+enabled='require { type other_t; }'
+disabled='require { type missing_t; }'
+count=0
+
+# check EXPECTED STATEMENT...: compile a policy with the statements and
+# compare the permissive and neveraudit statements of the kernel policy.
+check() {
+    expected=$1
+    shift
+    {
+        printf '%s\n' 'class file' 'sid kernel' 'class file { read write }' \
+            'type test_t;' 'typealias test_t alias test_alias_t;' \
+            'type other_t;' 'allow test_t self:file read;'
+        printf '%s\n' "$@"
+        printf '%s\n' 'role test_r;' 'role test_r types test_t;' \
+            'user system_u roles test_r;' 'sid kernel system_u:test_r:test_t'
+    } > "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -b -F -o "$OUTDIR/kernel.conf" "$OUTDIR/policy.bin"
+    actual=$(sed -n -e '/^permissive /p' -e '/^neveraudit /p' \
+        "$OUTDIR/kernel.conf" | tr '\n' ' ')
+    if [ "$actual" != "$expected" ]; then
+        printf 'FAIL: %s\n  expected: %s\n  actual:   %s\n' "$*" \
+            "$expected" "$actual" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+for kind in permissive neveraudit; do
+    set=$kind' test_t; '
+
+    # outside of an optional block and in an enabled one the type is flagged
+    check "$set" "$kind test_t;"
+    check "$set" "$kind test_alias_t;"
+    check "$set" "optional { $enabled $kind test_t; }"
+    check "$set" "optional { $enabled $kind test_alias_t; }"
+    check "$set" "optional { $enabled optional { $enabled $kind test_t; } }"
+    check "$set" "optional { $disabled } else { $kind test_t; }"
+    check "$set" "optional { $disabled $kind test_t; }" \
+        "optional { $enabled $kind test_t; }"
+    check "$kind new_t; " "optional { $enabled type new_t; $kind new_t; }"
+
+    # a disabled optional block must not flag the type
+    check '' "optional { $disabled $kind test_t; }"
+    check '' "optional { $disabled $kind test_alias_t; }"
+    check '' "optional { $enabled optional { $disabled $kind test_t; } }"
+    check '' "optional { $enabled } else { $kind test_t; }"
+    check '' "optional { $disabled $kind test_t; }" \
+        "optional { $enabled allow test_t other_t:file read; }"
+    check '' "optional { $disabled type new_t; $kind new_t; }"
+done
+
+# both statements, of which one is in a disabled optional block
+check 'permissive test_t; ' 'permissive test_t;' \
+    "optional { $disabled neveraudit test_t; }"
+check 'neveraudit test_t; ' 'neveraudit test_t;' \
+    "optional { $disabled permissive test_t; }"
+
+printf 'PASS %s permissive and neveraudit optional cases\n' "$count"
diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 93a27c926cdd..644604f04019 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -666,6 +666,50 @@ static int type_bounds_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	return 0;
 }
 
+/*
+ * A permissive or neveraudit statement within an optional block is kept
+ * on the type datum of its avrule_decl, so like the boundaries these
+ * flags are copied for the enabled declarations only.
+ */
+static int type_flags_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
+				    void *data)
+{
+	expand_state_t *state = (expand_state_t *)data;
+	type_datum_t *type = (type_datum_t *)datum;
+	type_datum_t *dest;
+	uint32_t flags;
+
+	flags = type->flags & (TYPE_FLAGS_PERMISSIVE | TYPE_FLAGS_NEVERAUDIT);
+	if (!flags)
+		return 0;
+
+	if (!is_id_enabled((char *)key, state->base, SYM_TYPES))
+		return 0;
+
+	dest = hashtab_search(state->out->p_types.table, (char *)key);
+	if (!dest) {
+		ERR(state->handle, "Type lookup failed for %s", (char *)key);
+		return -1;
+	}
+	dest->flags |= flags;
+
+	if (flags & TYPE_FLAGS_PERMISSIVE)
+		if (ebitmap_set_bit(&state->out->permissive_map, dest->s.value,
+				    1)) {
+			ERR(state->handle, "Out of memory!");
+			return -1;
+		}
+
+	if (flags & TYPE_FLAGS_NEVERAUDIT)
+		if (ebitmap_set_bit(&state->out->neveraudit_map, dest->s.value,
+				    1)) {
+			ERR(state->handle, "Out of memory!");
+			return -1;
+		}
+
+	return 0;
+}
+
 static int role_bounds_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 				     void *data)
 {
@@ -3372,6 +3416,9 @@ int expand_module(sepol_handle_t *handle, policydb_t *base, policydb_t *out,
 		if (hashtab_map(decl->p_types.table, type_bounds_copy_callback,
 				&state))
 			goto cleanup;
+		if (hashtab_map(decl->p_types.table, type_flags_copy_callback,
+				&state))
+			goto cleanup;
 	}
 	/* Expand any attributes in each attributes' types ebitmap */
 	if (expand_attributes_in_attributes(state.handle, state.out)) {
diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index 6124a51bab34..eb776a7fdc85 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -476,8 +476,6 @@ static int type_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 			    state->cur_mod_name, id);
 			return -1;
 		}
-
-		base_type->flags |= type->flags;
 	} else {
 		if (state->verbose)
 			INFO(state->handle, "copying type %s", id);
@@ -491,7 +489,6 @@ static int type_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 			goto cleanup;
 		}
 		new_type->primary = type->primary;
-		new_type->flags = type->flags;
 		new_type->flavor = type->flavor;
 		/* for attributes, the writing of new_type->types is
 		   done in type_fix_callback() */
@@ -508,6 +505,12 @@ static int type_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 		base_type = new_type;
 	}
 
+	/* The flags of a type datum of an avrule_decl stay with that decl,
+	 * so that they only take effect if it is enabled, see
+	 * type_flags_copy_callback() in expand.c. */
+	if (state->dest_decl == NULL)
+		base_type->flags |= type->flags;
+
 	if (state->dest_decl) {
 		new_id = NULL;
 		if ((new_type = calloc(1, sizeof(*new_type))) == NULL) {
diff --git a/libsepol/tests/libsepol-tests.c b/libsepol/tests/libsepol-tests.c
index 6a794236b5c1..6a8c2904ac90 100644
--- a/libsepol/tests/libsepol-tests.c
+++ b/libsepol/tests/libsepol-tests.c
@@ -32,6 +32,7 @@
 #include "test-ocontext.h"
 #include "test-cil-blockabstract.h"
 #include "test-cil.h"
+#include "test-permissive.h"
 
 #include <CUnit/Basic.h>
 #include <CUnit/Console.h>
@@ -88,6 +89,7 @@ static bool do_tests(int interactive, int verbose)
 	DECLARE_SUITE(ocontext);
 	DECLARE_SUITE(cil_blockabstract);
 	DECLARE_SUITE(cil);
+	DECLARE_SUITE(permissive);
 
 	if (verbose)
 		CU_basic_set_mode(CU_BRM_VERBOSE);
diff --git a/libsepol/tests/policies/test-permissive/base.conf b/libsepol/tests/policies/test-permissive/base.conf
new file mode 100644
index 000000000000..0cb4a40b0f21
--- /dev/null
+++ b/libsepol/tests/policies/test-permissive/base.conf
@@ -0,0 +1,51 @@
+class process
+class file
+
+sid kernel
+
+class process { fork }
+class file { read }
+
+ifdef(`enable_mls',`
+sensitivity s0;
+dominance { s0 }
+category c0;
+level s0:c0;
+
+mlsconstrain file { read } ( h1 dom h2 );
+')
+
+type sys_isid;
+allow sys_isid self : process fork;
+
+type base_global_t;
+type base_enabled_t;
+type base_disabled_t;
+type mod_global_t;
+type mod_enabled_t;
+type mod_disabled_t;
+
+permissive base_global_t;
+neveraudit base_global_t;
+
+optional {
+	require {
+		type sys_isid;
+	}
+	permissive base_enabled_t;
+	neveraudit base_enabled_t;
+}
+
+# missing_t is declared nowhere, so this block is disabled.
+optional {
+	require {
+		type missing_t;
+	}
+	permissive base_disabled_t;
+	neveraudit base_disabled_t;
+}
+
+role sys_role;
+role sys_role types sys_isid;
+gen_user(sys_user,, sys_role, s0, s0 - s0:c0)
+sid kernel gen_context(sys_user:sys_role:sys_isid, s0)
diff --git a/libsepol/tests/policies/test-permissive/module.conf b/libsepol/tests/policies/test-permissive/module.conf
new file mode 100644
index 000000000000..2d56cce6a200
--- /dev/null
+++ b/libsepol/tests/policies/test-permissive/module.conf
@@ -0,0 +1,30 @@
+module permissive_module 1.0;
+
+require {
+	type mod_global_t;
+}
+
+type mod_decl_t;
+typealias mod_decl_t alias mod_alias_t;
+
+permissive mod_global_t;
+neveraudit mod_global_t;
+permissive mod_alias_t;
+neveraudit mod_alias_t;
+
+optional {
+	require {
+		type mod_enabled_t;
+	}
+	permissive mod_enabled_t;
+	neveraudit mod_enabled_t;
+}
+
+# missing_t is declared nowhere, so this block is disabled.
+optional {
+	require {
+		type mod_disabled_t, missing_t;
+	}
+	permissive mod_disabled_t;
+	neveraudit mod_disabled_t;
+}
diff --git a/libsepol/tests/test-permissive.c b/libsepol/tests/test-permissive.c
new file mode 100644
index 000000000000..25c9503d5046
--- /dev/null
+++ b/libsepol/tests/test-permissive.c
@@ -0,0 +1,75 @@
+#include "test-permissive.h"
+
+#include "helpers.h"
+
+#include <sepol/policydb/expand.h>
+#include <sepol/policydb/link.h>
+
+extern int mls;
+
+int permissive_test_init(void)
+{
+	return 0;
+}
+
+int permissive_test_cleanup(void)
+{
+	return 0;
+}
+
+static void check_flags(const policydb_t *p, const char *name, int expected)
+{
+	const type_datum_t *type = hashtab_search(p->p_types.table, name);
+
+	CU_ASSERT_PTR_NOT_NULL_FATAL(type);
+	CU_ASSERT_EQUAL(ebitmap_get_bit(&p->permissive_map, type->s.value),
+			expected);
+	CU_ASSERT_EQUAL(ebitmap_get_bit(&p->neveraudit_map, type->s.value),
+			expected);
+}
+
+/*
+ * A permissive or neveraudit statement takes effect outside of an optional
+ * block and in an enabled one, but not in a disabled one, whether it is in
+ * the base or in a module that is linked into it.
+ */
+static void test_permissive_optional(void)
+{
+	policydb_t base, mod, expanded;
+	policydb_t *mods[] = { &mod };
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-permissive",
+			     "base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-permissive",
+			     "module.conf"))
+		CU_FAIL_FATAL("Failed to load module");
+	if (policydb_init(&expanded))
+		CU_FAIL_FATAL("Failed to initialize policy");
+
+	CU_ASSERT_FATAL(link_modules(NULL, &base, mods, 1, 0) == 0);
+	CU_ASSERT_FATAL(expand_module(NULL, &base, &expanded, 0, 0) == 0);
+
+	check_flags(&expanded, "sys_isid", 0);
+	check_flags(&expanded, "base_global_t", 1);
+	check_flags(&expanded, "base_enabled_t", 1);
+	check_flags(&expanded, "base_disabled_t", 0);
+	check_flags(&expanded, "mod_global_t", 1);
+	check_flags(&expanded, "mod_decl_t", 1);
+	check_flags(&expanded, "mod_enabled_t", 1);
+	check_flags(&expanded, "mod_disabled_t", 0);
+
+	policydb_destroy(&expanded);
+	policydb_destroy(&mod);
+	policydb_destroy(&base);
+}
+
+int permissive_add_tests(CU_pSuite suite)
+{
+	if (NULL == CU_add_test(suite, "permissive_optional",
+				test_permissive_optional)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
+	return 0;
+}
diff --git a/libsepol/tests/test-permissive.h b/libsepol/tests/test-permissive.h
new file mode 100644
index 000000000000..f25582ce6936
--- /dev/null
+++ b/libsepol/tests/test-permissive.h
@@ -0,0 +1,10 @@
+#ifndef TEST_PERMISSIVE_H__
+#define TEST_PERMISSIVE_H__
+
+#include <CUnit/Basic.h>
+
+int permissive_test_init(void);
+int permissive_test_cleanup(void);
+int permissive_add_tests(CU_pSuite suite);
+
+#endif
-- 
2.56.1

