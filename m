Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737182;
	b=mi5eVFRYvyVo4BH9nLPk9f6x9hkpaIiQmxxwxojuVzwwvR5D4BlJM8thhUYGLog48dJZ
	 6vlWxkSk6ukeLvMb/FNHxhotWOLb61tMRyf3JLaOOE7Tp6WHMRESz1nFN9mTetMayFxFJ
	 paPLNc7MlVOo8XyEZVXLzLS3D+CTrmdIT/uNO24ulEC8Vq5Jjk0bvNzIKPDxHZ8odkWYz
	 rCcCx6MQouMgeyO9xBvnql+rac/gddh4DV3eOMbzLfnY9a+ErD184WNfp37AEsUkJkWo3
	 LmUNoY+idPRn1cWiTXgyr2/ROcqHyxlo0krNBak+f068QXiXGxzu1JUNUzmd3APOkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
	b=ja21QxtWHzEcO6oRrsczlkb2GMjQaObMS2nxRLUWH3JZ4xXiMiMYqU/P6a15PuABk6Zb
	 kWyPPfhmUumheggJ6iNDS4RdWbUAICk336G5DCvd0cpgISwzjJ/3b4M8eYqCkgax6GnGj
	 m92q4fvjqVgqiNPcCTpHbEmV2aYyYhPclgHbXLOMCJBSLN1JacoHXQbWw0w+m8drtMLxj
	 zjnvYQ/p5bPzAn/A0mkleaLn9rP8gGO4gr/FMMqTWZG4zp2LPFjGlKvsVTA/tA6a6ELAY
	 Y5EObkKyYgEPeOFklKLKlntMKEhf0XPik7oMdv5E5IX5Mdvpi9Xc+TxX+4zloQM4tKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uawIgaJU;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421BD606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uawIgaJU
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-9497a167a6aso100355585a.1
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737181; x=1797341981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
        b=uawIgaJUz2lRS5562na/iwrBoJyUnhLL8ZaYoqXez/TmkuJ0KtUCnxy6xPBChsV2N0
         +FKw9s8ckyODskDYxOOqX1lGIkyQe77uY0I3MD9DQTdb/ONGqqRDQ3eJkX2hgjYnLrlr
         uDtErHHMgAeBD773KcOjSP4AOtAOoQ51SXY64qj3whzXHZIU8woidmSEzeiwx5iea99J
         xLFCMbyHiYiKUn+L4phSNsSAVcjgyPM+pYPhi5AFvuaon1MOP4nRTuMZdXrNMa9SG0vR
         5dk7G0F1lxvIc+b0/iEz1qsv5FQrElZ8VsYvDGINaBMSph+fl3ZqvfpOcm87WMC113P2
         0R3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737181; x=1797341981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXbtxGElOLzmkyrJIdve0c6G30JVLqZSqPDt5P9oQ/o=;
        b=pkNpoxXnrPx1gsR3c1FDu64H+TMf2+q4cXLLqCEtNQEDLoNGf44E9nfnP6T+pEwfRA
         vlpbFx8aC+D77eZwMrbI5but034w97ixiOegFiJ3bpLD1tpOzob3ThncADE0AfwRa6A4
         UDArg10VBj/DBHdgNmHnd30ngEeFaV1NWNBODYMjA8Z2+wEUIJiIktF7Ruj6B4qReJ7P
         Z0rPhgowZgYYJ4slCn/Qvlb3OQOxODqk8eaJ3o3VmFd5QfXQ16r4cGuZl4pUPCPIT1VC
         o3bn0uEQZ3NRosqc6V+hmxQjLXEsipJzMC+qTz2Pr+AW8cP8ZFvz/fN8BRVWSgR1oMCQ
         wT9A==
X-Gm-Message-State: APuU4Z9Z4LDWQXGKrpuBR5ZATYIP0iFkP8YvIePjcsOMBSX+yh9lerzj
	J46k5Cbc50FRh1fkH7PoyIAG2ZpRxJcybSJJ9mJ+Vq0tDn8t4sXYOttWc/cwsvLG
X-Gm-Gg: AZFdTZdH/13XkNZSkjSjcRUEv04mg8E7dWfE1EOKb31QHKvbe4IDOakTh8ZnGw+bQK7
	dBTiCoAFiA/AKux7iNWIsu7/GODpzlkRjKBhLk0BRf72HXv64gJJhbPE8F1lft1owio5lUuflXx
	CSvbkUfRRRYlspVs1Vzpe0LMX11+R9bYYTWFsV8J0kS8LhLynAW+mkxKYPymyigkzkagn6jtTGk
	DHnihym3nH6rNFpztAE1pFq/B/peRTVzVd1WG7WbvSFNtReKhn9R4kxeSQNrjE3Cqs859AJbUxe
	g1IxkAAetOXHn+Jq9hU0oYHnAHfNToi+laMLJnSEG1nqUWZEVWu8DBM3dfrTokUu/w1aTWNITTa
	VCTUZrcVWeF8dJ15NftnLLEQsFwmVT6i5swhpSJ8Myc4IAZUyJHF/T7UANr02tsYfNeymZ3zwRp
	Xi0bFK7VI7d8Q8OZojZNk5ViKIe+OjAJ3aJFsnhoCzp4N2pbukYF60bzXgYfVMd39/sQrqZqdtI
	GQjUn94leF9Z1AwIT88ue5N4OofKEBJXt+2HPog1BjIPRUAE5zCX0OTMq5ERAoFE+pkP3i/hKTI
	EjZFrhMgmPwQUmNsfcvinNXZGGMcwerlzcllMYx65XDz2qEapb/SyY7FtusliduXHm5EZUl0kzz
	vUjfNqf984dhiZmOAUSVycNUM56WBydvCFT9cj/tHDORamYndqlD9RNv7TdJeYS7rIJArIWV3+G
	5hN1LXxYfByVafIYOphMWiThOpVcvqQZE4Unt8+0TblC4AFfM9hvxCw/UAbAXAMHfioTM=
X-Received: by 2002:a05:620a:6408:b0:93e:64ac:5dfd with SMTP id af79cd13be357-94ab443cd26mr405889985a.3.1796737181061;
        Tue, 08 Dec 2026 05:39:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 1/7] libsepol,checkpolicy: do not count a typealias as a declaration of its type
Date: Tue,  8 Dec 2026 08:39:21 -0500
Message-ID: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Keep the primary type out of the block declaration bitmap when
processing an alias. Check the declaring block directly for aliases;
regular types and attributes still use the declared bitmap.

Fixes: 5db3451844f4 ("libsepol: check all declaring blocks when enabling types")
Reference: ANT-2026-TY2RQF93
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                         |  1 +
 checkpolicy/module_compiler.c                |  7 ++
 checkpolicy/tests/test_type_enabled.c        | 21 +++--
 checkpolicy/tests/test_typealias_optional.sh | 89 ++++++++++++++++++++
 libsepol/src/avrule_block.c                  | 11 ++-
 5 files changed, 123 insertions(+), 6 deletions(-)
 create mode 100644 checkpolicy/tests/test_typealias_optional.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 9d5b7123..c6460dfe 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -57,6 +57,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_conditional_count.sh
 	./tests/test-type-enabled
 	sh ./tests/test_multiple_decls.sh
+	sh ./tests/test_typealias_optional.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/module_compiler.c b/checkpolicy/module_compiler.c
index 07f2b3bd..e87b519d 100644
--- a/checkpolicy/module_compiler.c
+++ b/checkpolicy/module_compiler.c
@@ -193,6 +193,13 @@ int declare_symbol(uint32_t symbol_type, hashtab_key_t key,
 		return ret;
 	}
 
+	/* As for symtab_insert(), no dest_value means that the symbol is
+	 * not primary (i.e. an alias).  datum_value then is the value of
+	 * its primary, which is not declared here. */
+	if (dest_value == NULL) {
+		return ret;
+	}
+
 	if (ebitmap_set_bit(decl->declared.scope + symbol_type,
 			    *datum_value - 1, 1)) {
 		return -3;
diff --git a/checkpolicy/tests/test_type_enabled.c b/checkpolicy/tests/test_type_enabled.c
index c05feb13..6c3e5a99 100644
--- a/checkpolicy/tests/test_type_enabled.c
+++ b/checkpolicy/tests/test_type_enabled.c
@@ -24,10 +24,17 @@ int main(void)
 	assert(hashtab_insert(p.scope[SYM_TYPES].table, name, &scope) == 0);
 	assert(hashtab_insert(p.p_types.table, name, &type) == 0);
 	p.decl_val_to_struct = index;
-	/* Types, attributes, and aliases use the declared bitmap, not merely
-	 * the presence of an enabled block in the mixed scope list. */
-	for (unsigned int flavor = TYPE_TYPE; flavor <= TYPE_ALIAS; flavor++) {
-		type.flavor = flavor;
+	/* Types and attributes use the declared bitmap, not merely the
+	 * presence of an enabled block in the mixed scope list. Aliases are
+	 * not in the bitmap, where their value stands for their primary:
+	 * they are declared by the last block of the list. The kind after
+	 * TYPE_ALIAS is an alias that shares the value of its primary. */
+	for (unsigned int kind = TYPE_TYPE; kind <= TYPE_ALIAS + 1; kind++) {
+		const int alias = kind >= TYPE_ALIAS;
+
+		type.flavor = kind > TYPE_ALIAS ? TYPE_TYPE : kind;
+		type.primary = kind <= TYPE_ALIAS;
+		type.s.value = kind == TYPE_ALIAS ? 2 : 1;
 		for (unsigned int enabled = 0; enabled < 8; enabled++)
 			for (unsigned int declared = 0; declared < 8;
 			     declared++) {
@@ -43,12 +50,16 @@ int main(void)
 				}
 				for (unsigned int order = 0; order < 6;
 				     order++) {
+					unsigned int declaring = declared;
+
 					for (unsigned int i = 0; i < 3; i++)
 						ids[i] = orders[order][i];
+					if (alias)
+						declaring = 1U << (ids[2] - 1);
 					scope.scope = SCOPE_DECL;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) ==
-					       !!(enabled & declared));
+					       !!(enabled & declaring));
 					scope.scope = SCOPE_REQ;
 					assert(is_id_enabled(name, &p,
 							     SYM_TYPES) == 0);
diff --git a/checkpolicy/tests/test_typealias_optional.sh b/checkpolicy/tests/test_typealias_optional.sh
new file mode 100644
index 00000000..9c839aa1
--- /dev/null
+++ b/checkpolicy/tests/test_typealias_optional.sh
@@ -0,0 +1,89 @@
+#!/bin/sh
+set -eu
+
+# A typealias statement declares the alias, not the type it names. An
+# optional block that requires a type and gives it an alias must not count
+# as a declaration of that type.
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/typealias-optional.XXXXXX")
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+cat > "$tmp/prefix" <<'EOF'
+class file
+sid kernel
+class file { read write }
+type source_t;
+type ordinary_t;
+allow source_t self:file read;
+EOF
+cat > "$tmp/suffix" <<'EOF'
+role role_r;
+role role_r types { source_t ordinary_t };
+user user_u roles role_r;
+sid kernel user_u:role_r:source_t
+EOF
+
+# compile NAME: compile the statements on stdin and decompile the result
+compile() {
+    cat "$tmp/prefix" - "$tmp/suffix" > "$tmp/$1.conf"
+    "$CHECKPOLICY" -o "$tmp/$1.bin" "$tmp/$1.conf"
+    "$CHECKPOLICY" -b -F -o "$tmp/$1.out" "$tmp/$1.bin" > /dev/null
+}
+
+# check NAME EXPECTED STATEMENT...: the statements must compile to the same
+# policy as EXPECTED, which is written without optional blocks
+count=0
+check() {
+    name=$1
+    expected=$2
+    shift 2
+    printf '%s\n' "$expected" | compile expected
+    printf '%s\n' "$@" | compile "$name"
+    if ! diff -u "$tmp/expected.out" "$tmp/$name.out"; then
+        echo "FAIL $name" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+# absent_t is declared only in an optional block that is disabled
+absent='optional { require { type missing_t; } type absent_t; }'
+typealias='typealias absent_t alias absent_alias_t;'
+allow_write='allow ordinary_t self:file write;'
+allow_read='allow ordinary_t self:file read;'
+
+# Neither the block that gives absent_t an alias nor another block that
+# requires absent_t is enabled, whatever the order of the blocks.
+check absent '' \
+    "$absent" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "optional { require { type absent_t; } $allow_read }"
+check absent_last '' \
+    "optional { require { type absent_t; } $allow_read }" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "$absent"
+# The else branch of the aliasing block is taken.
+check absent_else "$allow_read" \
+    "$absent" \
+    "optional { require { type absent_t; } $typealias $allow_write }" \
+    "else { $allow_read }"
+
+# An alias of an available type is declared by its block and can be
+# required by other blocks, before and after its declaration.
+typealias='typealias ordinary_t alias ordinary_alias_t;'
+allow_write='allow ordinary_alias_t self:file write;'
+check present "$typealias $allow_write" \
+    "optional { require { type ordinary_t; } $typealias $allow_write }"
+check required_before "$typealias $allow_write" \
+    "optional { require { type ordinary_alias_t; } $allow_write }" \
+    "$typealias"
+check required_after "$typealias $allow_write" \
+    "$typealias" \
+    "optional { require { type ordinary_alias_t; } $allow_write }"
+check required_optional "$typealias $allow_write $allow_read" \
+    "optional { require { type ordinary_alias_t; } $allow_write }" \
+    "optional { require { type ordinary_t; } $typealias $allow_read }"
+
+printf 'PASS %s typealias in optional block cases\n' "$count"
diff --git a/libsepol/src/avrule_block.c b/libsepol/src/avrule_block.c
index 7293b6fc..fdb31db3 100644
--- a/libsepol/src/avrule_block.c
+++ b/libsepol/src/avrule_block.c
@@ -166,10 +166,19 @@ int is_id_enabled(const char *id, const policydb_t *p, int symbol_table)
 
 	if (symbol_table == SYM_TYPES) {
 		const type_datum_t *type = hashtab_search(p->p_types.table, id);
-		uint32_t i;
+		uint32_t i, last;
 
 		if (!type)
 			return 0;
+		/* Aliases are not in the declared bitmaps, where the value of
+		 * an alias can be the one of its primary. An alias can only
+		 * be declared once, by the last block on its scope list. */
+		if (type->flavor == TYPE_ALIAS ||
+		    (type->flavor == TYPE_TYPE && !type->primary)) {
+			last = scope->decl_ids[len - 1];
+			decl = p->decl_val_to_struct[last - 1];
+			return decl != NULL && decl->enabled;
+		}
 		/* The scope list can also contain requirements. Only an enabled
 		 * declaration can make a multiply declared type available. */
 		for (i = 0; i < len; i++) {
-- 
2.56.1

