Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737183;
	b=PiX1pGaSUtXDOrAlvnAE9UvjLVuYcGszdd9TEPQdf8mWMd0PJvZaYEFJCB4djjL9QhlR
	 9LvF652UsxnF7hapm4v9mmraBgiYJS72FpChSTfl9pSvgnIJuu+d8/Q5qB3USeUYJpbS/
	 9RnERH5Ut33Kj0ntNg1c2VMjAj6G73S9ZWx36Wz/PBH4sQ7NIX6dq5BjGJwpy21QyRvRG
	 UDU6aab1bEB3ddrSHAi0wCcao2+fVLoF2c3AwdWilqhMYeXMxERUwLY7Tu308whcShl1d
	 Z/nwt4BpPTF9Jxjndl9tLQ+d5TZqu9/hz3SPS9NyH53Qf5C76K0PYieMda98SxHfCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYcF2IBQjjGWckJVHgafLyCUBg/AEG2pMwSogeq1sBM=;
	b=gi0R9HILaoQsJAoZ6gCcmEADIZ90Q167g47BYtOKp3etMV94ljgDlIHFsv/9afRRE3Oh
	 o8ZmeQqtZIw6feEp+YI0eR2rqwjeN7lOjBxQgMIO7afy9/nZ2V02ex7YdyzymQJMAj8vQ
	 3KFDX3EH1LLfsWavRLENCrtnx7dgFq/mDYo7aLYdYKOBrptv0j9CyIssBSwbB1ddIDyiZ
	 UvOzTi9V5ieX90A8WTOX891ezjOxv2oksMDyunb06C2Fg8c7Uh2vRa61E+raKAcItC4C1
	 UyC5Xdn8S+0reDog9KdoZs0mROM/z3lqqd6WZ5bO3dRzLEM19wd7lv/omr4ZJlNruhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgsDjpMN;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28E1606A32F
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C28E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgsDjpMN
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9497a167a6aso100357085a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737182; x=1797341982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYcF2IBQjjGWckJVHgafLyCUBg/AEG2pMwSogeq1sBM=;
        b=lgsDjpMNBCf3+i6zAVCp5QayHVYkHJS7FOWq9oVwdrLNDEnU7+5+o5fEOwMPj91XFG
         IrK1pkNCWR9uBqx4SXjYGblT4IkrbS9I4zp7Ka3zKo5/UNXlUPHXvfnf75MENQsZ8DKV
         z6XdH45IFT6AJLIsNpPfOkB1nBNLZMWK3hzDcdRuEjL0gWPmSWY5vV/F6rilmpprdYIj
         Q/WWJneBJeHBrYKMoReb10Yh2To1QuArsRiNrWC8axPYgJT/izrj1PE7CkghVP5uIP0I
         F1OBfJTLmvUjZclka6VLRsPp2EAjWeay4aIjYX88SDprVTw1rlKOZp8tXIg1XJpRlS5a
         9RQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737182; x=1797341982;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xYcF2IBQjjGWckJVHgafLyCUBg/AEG2pMwSogeq1sBM=;
        b=h+et8wtCIqvNJ3NvXkiKMtnRI/D4d3G62jxonmXRox8cwiURT9LriP8QjNN++BmISR
         0udbJ8CZHDhNYRNM6x6LW51D2sTSPlCEu+DmVzzeN0QSDMQUKlZoobKLFUkznGPebojg
         jbMh2Y5p+0SlAgkSGb+5eqnX9D7HvDmACB4cGxMc4NRg0PuWtSizTyKr2jSxjkFJS1kp
         U4A6E1dXnuLFr3bSNvtdU+lpjuW2OzVnBHMbkrkuNVV+2+0XFEjdK6vvl0C8eWu1hZr3
         iaz5XyFVd91f9St2ZNnEgwTQaedc3Fuscso590kPNhmZWKkuB69je2kGr7SKb3NuD8/H
         QxNQ==
X-Gm-Message-State: APuU4Z+Ir0vq7V8Den7gb6CgKZBUp+w/bvb9IcEyzSKQwx4nycDGK8cn
	OkSANr+4Nns3VYhnqk6/HQBlUsV1YEw5JcwbP1ZgQGHX/Uoq2XiFq6ZOhUioRfqt
X-Gm-Gg: AZFdTZdzhnVwfrjOG6v7mKHURU7k9mx7reQC2xa0z8o5gSbyGooI1ADw0MGKNihBGef
	EIN/rqrVbNEMW84dOsgZGzngpJP59a8EKmU7+MM7HZhWfi+EpUfPImsYlNVQRRPXhejjiAOnBJY
	4biSuB0LjsgG4FxJUHVekhpp+QPzKy8ASxVpgiy+DoSfO1iKyzAeWnrqFkxbSmMHLUqLB2cWu8F
	HYYvP4++SGcEVP/B51H2UibIylyPIHnpN5L+qxr5zNCawNEm9VNtmyogpkz44HC2eSk2As0F9/j
	+3O/yAe0KDSQ2i2DDKBFiss1zs9BHCzfT+pPBym6mqtronKOPe3EJE4mYWAY5Dv3f8aHRTraV7i
	mkmG2kKNtCBaAaXe8tjD7dcQtEad9OnHij81iUAVaxLTYDF9RTjYIHINEsjK0qIbR1wQkq0kbqq
	Si2SGOIVncPiTjDeDV1yRa+rFvBJGEPgHkhABNm8+U4uBeDryarGrDsasSp/6QTUmOFtXUalGbt
	8E6e5r/TgygzsdTVM69gKP7/TYfjv3m0tBmDf/m0bJ5Q3rT4Nu9orYdR0OpEUlm4vCotX5cktVJ
	7dFwIXGIKHp6xfPgJFxix246HQfxggR2rSIygB1uz08AIowIsfsHLGizE0guppOWW6FYcZQzmRU
	Q2HT0jyoYjpEUaAX7pp8M44kpLVQomnUxmrDAZHsVqYZkET1N9FXlZuxLUHqF8O8SKr4+I91Bwk
	uYRK+MeUy4o1BRURt8fX8NGg3pfrM9HGQSKHlS3gRoElBxNw==
X-Received: by 2002:a05:620a:4446:b0:949:6614:667c with SMTP id af79cd13be357-94ab45c3cadmr428252685a.11.1796737181669;
        Tue, 08 Dec 2026 05:39:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 2/7] libsepol,checkpolicy: preserve the identity of required type aliases
Date: Tue,  8 Dec 2026 08:39:22 -0500
Message-ID: <20261208133927.5978-2-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-LNFBDO9W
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

