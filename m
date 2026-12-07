Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663620;
	b=Q00xSg95mAdl0Tq3Ml+i5ohiPjDP0Ghj5BX0skjaIB0xya6UW6DTevU6iTcjQaCgI+LK
	 DeDoEhqQakG2CmayuI9XGofcvgTWRP0Xbyf0hnhd8k7n1kjnBiIBpMr8DeOx/5rxNR5C8
	 7jWyVybJOFZH/ms29osieAuTQ0axaNfGxzi2ktRNiatG+68IgBA0BFRiPnG5fMDSTxcgj
	 sNuylEoSOhVB0iBrwQ887ea2IyK0YcZGLFt3zIOLH7cBVmlsea8d3fNIDlM+G4AHq9SgX
	 RMpyAlsq4VxG4i4hS6fSd8vjUCSGFK5AyKS8K2gbY4l+eCEwn218QlG59Brh3BCx5RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYtXhY00pbYhjdJ+e8Fb0yOLmS7i6oTRQF7EGOxf4jI=;
	b=XImYlPaF/aeaqHoQCbHdTeLWI0TtDPnWfkcR/b4n0+087Vr3R9vyceKj9FJuKHKpvYDP
	 dY0FS1jpdIfMYDeNaekMEvzPvGwLbba4thJY3LnOlGNMSCa+xft6eDQYg+ngXdhIqqFvw
	 2HgJPmh7H2x7C/SO5NAhZ3H7SscbeMmtNAuUYehtkfWyJS6ZGuqZrEi/1Wquvj64GmVUO
	 4WMmAFK/EyJ2LkY8T24MMsPNDuwsWjoUC+u0Lk6+Gt6CXNfckbJPNjhWYPPRLdlMzRt1j
	 cH32/Rn+do+o0TvtouZ1H9izCYt5yn9bZ+5oHrecS3/1A7Sg5PN4+MOs17eNA9w5XSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YK2QTGyl;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F29606A324
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F29606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YK2QTGyl
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94959217274so435906985a.0
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663619; x=1797268419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYtXhY00pbYhjdJ+e8Fb0yOLmS7i6oTRQF7EGOxf4jI=;
        b=YK2QTGyly5klqdVywmmLOOb0o92Np57157WcnA2XqBsIWV5dhb4aZuoqO3EAgUfPx4
         X/bsOMqfZymQAs8lyDupxFNj5Kh65R+2t+m1iF5Jmb8fWk9mN55qh7sWpf2jChmSiayB
         afsnmZ2/BJ3xvanFm5hm+Q2E6ffkujZIkXE8XnFq/lZU8y6oO8KcGkbHRUNTs99Zlhp2
         pcHK87MQSiEKq/gd0+irfXT2YkrhMQaxO31PF9FHtS6P3uCNAHiQrmKjJZqEXEUUcw0G
         RzCgUvW6ShHZHfWQ/K4AreRwr/1zxbtJtmquU4e1chlbkKxJBpSYb1utJBSPFj9Cp+9X
         Ficg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663619; x=1797268419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYtXhY00pbYhjdJ+e8Fb0yOLmS7i6oTRQF7EGOxf4jI=;
        b=bsPGVDCMK1CgZQj1hVPMJgLk20U/GoyyMBZbGL212PZ360Ao7X/keONcR9XX5J6Tim
         ABBvjdXeHrEp6LHLaiXItdwLV9My5Wo5M5Z9A9t9//0EKzmb36BhFIOh+qvG/6sK4aeb
         1Ims8WkkEsFFX7LNhPk1JrNBFuWusnN4vxowh1baw+mZ8/FmWF95SWILlaTgRhPuxXfM
         E315SNLRmKKcsO7mtfh+zA4Mwsfz0H5dOhzr26IM6sYP3lFkMqrKCu1GrxU3khPwemg+
         NiSVAyCYOcvaSCGFw9V6CQGK4vSm6nlyIoqMItzlBn2WQRwJTy9DZNqYLge1sTzikJqV
         EBvw==
X-Gm-Message-State: APuU4Z9SF+y/A16qjdx9iBVWnhuRIrD1HAmi20q7o0a6pZRD+H4dw7Ep
	2Aaz9KQMMvAyiKwtVHX4fChpS9Qs5wYnHDQQpeIoxKMZ+pnrrF173eX/Inc5166V
X-Gm-Gg: AZFdTZfWG+rLbf9z/awpbLXH2Gtv66qY6CjjJLmD5eWD0a261PVL6NsG8KKljkVTjAf
	csp1e+Tju0ZXPL7neXRAyDHgOi7Cq6I4DMtCaKmkRJFNWNcTNlrtnbPWOOXWqg75vMrZ5YZ3zBE
	p67KygnuzVhh4AynPBuX71ZLl6iUHXA8xBHxPxSdbI+Blz6kbc5UO/nMfE39q3aCOJHhdMl6/uc
	iEEuSSvaFSXD7V735112ckXEaRGXGusrkMLmSrGumPN7rWdNz8GHkTLvPF6bYgaCsgKSWjQL9UU
	9QTlfpYVSY+GmvJfRa8iheIbVimjVwd/EPPotd5PjGD31mtbzP9aqjqia6fX3pbf9hdMfSzV9CW
	wlJI8VEgvBBFBk925pZsOPDlugs4KRgeVujawFvxZgJIyjWMCOPfHxD4EVroSm9imJlHHcEyLSu
	GfSdYmMzMgxz/IcsQBOYk0er5GbwUUSek5rVSWOvdHM6fz2Y3Zv1lGmyJ5N2hcczkW73jpP9A+E
	IMLZRTnpgncIkEA1xRqsHAFQcYSDnJhjiOcO7ELA7ffG0x97PsU0LDfVwwi+PLcSkxSGaCIZrNf
	PlWwv8+f0vt1eU9xIqbK4gOKMwMZhXkCr5tN0wAAo2MEaKp2CxR/WfNjL6LjXWSH6pyjls4F16S
	c72JuOCsDI7/imU2s5+6EuYjUv0zPmx/Ofz+0xzDmJWZO7OQnyLMdH8NmDo7WvETYEhnflCf+S5
	mCSzpEZAeS4t35lfMgA0aVceWKRLf0ChiB8TsdI7otXD9Dfw==
X-Received: by 2002:a05:620a:6887:b0:949:744e:12f2 with SMTP id af79cd13be357-94a827bb157mr1595796285a.22.1796663617464;
        Mon, 07 Dec 2026 09:13:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4a379asm980839085a.19.2026.12.07.09.13.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:37 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 2/4] libsepol,checkpolicy: preserve the identity of required type aliases
Date: Mon,  7 Dec 2026 12:13:12 -0500
Message-ID: <20261207171314.9853-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
References: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-LNFBD09W
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |   1 +
 checkpolicy/module_compiler.c                 |  27 ++++-
 checkpolicy/policy_define.c                   |  13 ++-
 checkpolicy/tests/test_require_alias.sh       | 107 ++++++++++++++++++
 libsepol/src/link.c                           |  18 ++-
 libsepol/src/module_to_cil.c                  |   3 +-
 .../test-linker/alias-require-module.conf     |  57 ++++++++++
 libsepol/tests/test-linker.c                  |  38 +++++++
 8 files changed, 257 insertions(+), 7 deletions(-)
 create mode 100644 checkpolicy/tests/test_require_alias.sh
 create mode 100644 libsepol/tests/policies/test-linker/alias-require-module.conf

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index c6460dfe..4b5b7f10 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -58,6 +58,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	./tests/test-type-enabled
 	sh ./tests/test_multiple_decls.sh
 	sh ./tests/test_typealias_optional.sh
+	sh ./tests/test_require_alias.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/module_compiler.c b/checkpolicy/module_compiler.c
index e87b519d..e25ab1be 100644
--- a/checkpolicy/module_compiler.c
+++ b/checkpolicy/module_compiler.c
@@ -380,6 +380,27 @@ role_datum_t *declare_role(unsigned char isattr)
 	return dest_role;
 }
 
+/* A typealias statement gives the alias the value of its primary type, and
+ * a requirement is recorded by value.  Requiring such an alias outside of the
+ * scope it was declared in would thus require its primary type instead, which
+ * can be available while the alias is not.  Give the alias a value of its own,
+ * like the one add_aliases_to_type() keeps for an alias that was required
+ * before it was declared.
+ */
+static void separate_required_alias(const_hashtab_key_t id)
+{
+	type_datum_t *alias = hashtab_search(policydbp->p_types.table, id);
+
+	if (alias == NULL || alias->flavor != TYPE_TYPE || alias->primary ||
+	    !is_creation_allowed() || is_id_in_scope(SYM_TYPES, id)) {
+		return;
+	}
+
+	alias->primary = alias->s.value;
+	alias->s.value = ++policydbp->p_types.nprim;
+	alias->flavor = TYPE_ALIAS;
+}
+
 static int create_type(uint32_t scope, unsigned char isattr,
 		       type_datum_t **type)
 {
@@ -415,6 +436,8 @@ static int create_type(uint32_t scope, unsigned char isattr,
 	if (scope == SCOPE_DECL) {
 		ret = declare_symbol(SYM_TYPES, id, datum, &value, &value);
 	} else {
+		if (isattr == TYPE_TYPE)
+			separate_required_alias(id);
 		ret = require_symbol(SYM_TYPES, id, datum, &value, &value);
 	}
 
@@ -425,7 +448,9 @@ static int create_type(uint32_t scope, unsigned char isattr,
 		type_datum_destroy(datum);
 		free(datum);
 		*type = hashtab_search(policydbp->symtab[SYM_TYPES].table, id);
-		if (*type && (isattr != (*type)->flavor)) {
+		/* a required alias has the flavor TYPE_ALIAS */
+		if (*type && ((isattr == TYPE_ATTRIB) !=
+			      ((*type)->flavor == TYPE_ATTRIB))) {
 			yyerror2(
 				"Identifier %s used as both an attribute and a type",
 				id);
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 349cd355..b1ee5331 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -1310,7 +1310,16 @@ static int add_aliases_to_type(type_datum_t *type)
 {
 	char *id;
 	type_datum_t *aliasdatum = NULL;
+	uint32_t primary;
 	int ret;
+
+	/* an alias of an alias with a value of its own is an alias of the
+	 * primary type of that alias */
+	if (type->flavor == TYPE_ALIAS)
+		primary = type->primary;
+	else
+		primary = type->s.value;
+
 	while ((id = queue_remove(id_queue))) {
 		if (id_has_dot(id)) {
 			yyerror2(
@@ -1330,7 +1339,7 @@ static int add_aliases_to_type(type_datum_t *type)
 			yyerror("Out of memory!");
 			return -1;
 		}
-		aliasdatum->s.value = type->s.value;
+		aliasdatum->s.value = primary;
 
 		ret = declare_symbol(SYM_TYPES, id, aliasdatum, NULL,
 				     &aliasdatum->s.value);
@@ -1359,7 +1368,7 @@ static int add_aliases_to_type(type_datum_t *type)
 				policydbp->symtab[SYM_TYPES].table, id);
 			assert(aliasdatum);
 
-			aliasdatum->primary = type->s.value;
+			aliasdatum->primary = primary;
 			aliasdatum->flavor = TYPE_ALIAS;
 
 			free(id);
diff --git a/checkpolicy/tests/test_require_alias.sh b/checkpolicy/tests/test_require_alias.sh
new file mode 100644
index 00000000..bd9395c7
--- /dev/null
+++ b/checkpolicy/tests/test_require_alias.sh
@@ -0,0 +1,107 @@
+#!/bin/sh
+set -eu
+
+CHECKPOLICY=${CHECKPOLICY:-./checkpolicy}
+CHECKMODULE=${CHECKMODULE:-./checkmodule}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+cat > "$tmp/prefix" <<'EOF'
+class file
+sid kernel
+class file { read write }
+type primary_t;
+type other_t;
+allow other_t self:file read;
+EOF
+cat > "$tmp/suffix" <<'EOF'
+role role_r;
+role role_r types { primary_t other_t };
+user user_u roles role_r;
+sid kernel user_u:role_r:other_t
+EOF
+
+# The typealias statement in a block that is disabled, in one that is enabled
+# and in the global block, and blocks that depend on the alias.
+disabled='optional { require { type missing_t; } typealias primary_t alias alias_t; }'
+enabled='optional { require { type other_t; } typealias primary_t alias alias_t; }'
+global='typealias primary_t alias alias_t;'
+require='optional { require { type alias_t; } allow alias_t other_t:file write; }'
+again='optional { require { type alias_t; } allow alias_t self:file read; }'
+chained='optional { require { type alias_t; } typealias alias_t alias second_t; allow second_t other_t:file write; }'
+second='optional { require { type alias_t; } typealias alias_t alias second_t; }
+optional { require { type second_t; } allow second_t other_t:file write; }'
+
+compile() {
+    cat "$tmp/prefix" > "$tmp/input.conf"
+    printf '%s\n' "$@" >> "$tmp/input.conf"
+    cat "$tmp/suffix" >> "$tmp/input.conf"
+    "$CHECKPOLICY" -o "$tmp/policy.bin" "$tmp/input.conf" > /dev/null
+}
+
+# A requirement on an alias is met by the block that declares the alias and
+# not by its primary type, which is available in all of these policies.  The
+# rule of the requiring block is written for the alias and applies to the
+# primary type.
+count=0
+check() {
+    expected=$1
+    shift
+    compile "$@"
+    "$CHECKPOLICY" -b -F -o "$tmp/output.conf" "$tmp/policy.bin" > /dev/null
+    if grep -qxF 'allow primary_t other_t:file { write };' "$tmp/output.conf"; then
+        actual=enabled
+    else
+        actual=disabled
+    fi
+    if [ "$actual" != "$expected" ]; then
+        echo "block requiring an alias is $actual, expected $expected:" >&2
+        printf '%s\n' "$@" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+check disabled 'optional { require { type missing_t; } type alias_t; }' "$require"
+check disabled "$disabled" "$require"
+check enabled "$enabled" "$require"
+check enabled "$global" "$require"
+check disabled "$require" "$disabled"
+check disabled "$disabled" "$require" "$again"
+check enabled "$enabled" "$require" "$again"
+check enabled "$enabled" "$again" "$require"
+check enabled "optional { require { type other_t; } $global $require }"
+check disabled "optional { require { type missing_t; } $global $require }"
+check enabled "$require" "$enabled"
+check enabled "$require" "$global"
+check enabled "$enabled" "$chained"
+check enabled "$enabled" "$second"
+
+# An alias is still not an attribute.
+if compile "$enabled" 'optional { require { attribute alias_t; } allow alias_t other_t:file write; }' 2> "$tmp/error"; then
+    echo 'unexpected acceptance of a type alias required as an attribute' >&2
+    exit 1
+fi
+count=$((count + 1))
+
+# The CIL form of a module names the alias in the block that requires it and
+# keeps the typealias statement, also for the type with the value 1.
+cat > "$tmp/require_alias.te" <<EOF
+module require_alias 1.0;
+require { type primary_t; type other_t; class file write; }
+$enabled
+$require
+EOF
+"$CHECKMODULE" -m -C -o "$tmp/require_alias.cil" "$tmp/require_alias.te" > /dev/null
+for statement in \
+    '(typealias alias_t)' \
+    '(typealiasactual alias_t primary_t)' \
+    '(typeattributeset cil_gen_require alias_t)' \
+    '(allow alias_t other_t (file (write)))'; do
+    if ! grep -qF "$statement" "$tmp/require_alias.cil"; then
+        echo "missing from the CIL form of the module: $statement" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+done
+printf 'PASS %s required-alias compiler cases\n' "$count"
diff --git a/libsepol/src/link.c b/libsepol/src/link.c
index 270258d4..b63c883f 100644
--- a/libsepol/src/link.c
+++ b/libsepol/src/link.c
@@ -1664,9 +1664,21 @@ static int copy_scope_index(scope_index_t *src, scope_index_t *dest,
 			continue;
 		}
 		ebitmap_for_each_positive_bit(srcmap, node, j) {
-			assert(module->map[i][j] != 0);
-			if (ebitmap_set_bit(destmap, module->map[i][j] - 1,
-					    1) != 0) {
+			uint32_t value = module->map[i][j];
+
+			assert(value != 0);
+			if (i == SYM_TYPES) {
+				/* The map leads from an alias to its primary
+				 * type, but a block that requires an alias
+				 * depends on the declaration of the alias. */
+				const type_datum_t *type = hashtab_search(
+					state->base->p_types.table,
+					module->policy->p_type_val_to_name[j]);
+
+				if (type != NULL && type->flavor == TYPE_ALIAS)
+					value = type->s.value;
+			}
+			if (ebitmap_set_bit(destmap, value - 1, 1) != 0) {
 				goto cleanup;
 			}
 			if (i == SYM_CLASSES &&
diff --git a/libsepol/src/module_to_cil.c b/libsepol/src/module_to_cil.c
index 50b29b2e..0e4c56e7 100644
--- a/libsepol/src/module_to_cil.c
+++ b/libsepol/src/module_to_cil.c
@@ -320,7 +320,8 @@ static int typealiases_gather_map(char *key, void *data, void *arg)
 	uint32_t len;
 	uint32_t scope_id;
 
-	if (type->primary != 1) {
+	/* the primary of a TYPE_ALIAS style alias is a type value */
+	if (type->flavor == TYPE_ALIAS || type->primary != 1) {
 		scope = hashtab_search(pdb->scope[SYM_TYPES].table, key);
 		if (scope == NULL) {
 			return -1;
diff --git a/libsepol/tests/policies/test-linker/alias-require-module.conf b/libsepol/tests/policies/test-linker/alias-require-module.conf
new file mode 100644
index 00000000..8c4ee2dd
--- /dev/null
+++ b/libsepol/tests/policies/test-linker/alias-require-module.conf
@@ -0,0 +1,57 @@
+module alias_require 1.0;
+
+require {
+	class file { read };
+}
+
+type alias_primary_t;
+
+# Disabled: alias_missing_t is not declared anywhere.
+optional {
+	require {
+		type alias_missing_t;
+	}
+	typealias alias_primary_t alias alias_unavailable_t;
+}
+
+# Requires an alias that only the disabled block above declares.
+optional {
+	require {
+		type alias_unavailable_t;
+	}
+	type alias_unmet_t;
+	allow alias_unavailable_t self : file read;
+}
+
+# Enabled.
+optional {
+	require {
+		class file { read };
+	}
+	typealias alias_primary_t alias alias_available_t;
+}
+
+# Requires an alias that the enabled block above declares.
+optional {
+	require {
+		type alias_available_t;
+	}
+	type alias_met_t;
+	allow alias_available_t self : file read;
+}
+
+# Requires an alias that the enabled block below declares.
+optional {
+	require {
+		type alias_late_t;
+	}
+	type alias_early_t;
+	allow alias_late_t self : file read;
+}
+
+optional {
+	require {
+		class file { read };
+	}
+	typealias alias_primary_t alias alias_late_t;
+}
diff --git a/libsepol/tests/test-linker.c b/libsepol/tests/test-linker.c
index 2407d8d6..fa07d31c 100644
--- a/libsepol/tests/test-linker.c
+++ b/libsepol/tests/test-linker.c
@@ -159,6 +159,39 @@ static void test_linker_alias_clash(void)
 	policydb_destroy(&mod2);
 }
 
+/*
+ * A block that requires a type alias depends on the block that declares the
+ * alias, not just on the primary type of the alias.
+ */
+static void test_linker_alias_require(void)
+{
+	policydb_t base, mod;
+	policydb_t *mods[] = { &mod };
+	avrule_decl_t *decl;
+
+	if (test_load_policy(&base, POLICY_BASE, mls, "test-linker",
+			     "small-base.conf"))
+		CU_FAIL_FATAL("Failed to load base policy");
+	if (test_load_policy(&mod, POLICY_MOD, mls, "test-linker",
+			     "alias-require-module.conf"))
+		CU_FAIL_FATAL("Failed to load module");
+
+	CU_ASSERT_FATAL(link_modules(NULL, &base, mods, 1, 0) == 0);
+
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "alias_unmet_t");
+	CU_ASSERT_FATAL(decl != NULL);
+	CU_ASSERT(decl->enabled == 0);
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "alias_met_t");
+	CU_ASSERT_FATAL(decl != NULL);
+	CU_ASSERT(decl->enabled == 1);
+	decl = test_find_decl_by_sym(&base, SYM_TYPES, "alias_early_t");
+	CU_ASSERT_FATAL(decl != NULL);
+	CU_ASSERT(decl->enabled == 1);
+
+	policydb_destroy(&base);
+	policydb_destroy(&mod);
+}
+
 int linker_add_tests(CU_pSuite suite)
 {
 	if (NULL == CU_add_test(suite, "linker_indexes", test_linker_indexes)) {
@@ -182,5 +215,10 @@ int linker_add_tests(CU_pSuite suite)
 		CU_cleanup_registry();
 		return CU_get_error();
 	}
+	if (NULL == CU_add_test(suite, "linker_alias_require",
+				test_linker_alias_require)) {
+		CU_cleanup_registry();
+		return CU_get_error();
+	}
 	return 0;
 }
-- 
2.56.1

